> Historical D4 construction-order alternative. Superseded by the selected
> [supervisor readiness-grant design](design.md); retained for comparison.

# DNS publication implementation blueprint

D4, architect0; proposal only at vpsAdmin
`426c87cabd524bb37f37d9f2aa80b1eb35fcd601`. Application implementation, tests,
builds, production access, commits and deployment remain unauthorized. This
replaces D3's conceptual outline and separate-manifest proposal.

## Selected implementation

Add a `DnsServerZone::Publish` command that applies one logical zone change and
reloads one primary. The API appends one such command per generated primary as
one explicit publication group. Groups for a zone execute in construction order;
each group receives one common effective serial, used unchanged by every member
and retry. A later rollback becomes a new ordered inverse group.

Many chains remain accepted and queued for shared reverse zones. There is no
chain-lifetime DNS admission lock. The cost is explicit: a newer chain's DNS
section can wait for an older chain's backup prerequisite. Other work in the
newer chain proceeds normally. This blueprint chooses that smaller ordering
mechanism; readiness-time arbitration is not part of the first implementation.

Use **three new tables and fields on existing transaction rows**, not a second
transaction engine, runtime signing service or separate signed manifest. New
Publish parameters are covered by the existing API signature. Drain old work
before activating the new handle. Keep local canonical JSON with a publication
receipt to make retries preserve the common version.

Success means all target primaries have committed the same logical zone and
confirmed its authoritative SOA/content. During fan-out, a primary may still
serve the previous version; simultaneous reload is not promised. A failed or
uncertain member blocks the group and its successors until explicit resume.

## Database changes

Add one migration after the then-current final migration and update the core
schema. Use the repository's existing bigint ID/timestamp conventions. Serial
columns are unsigned 32-bit integers; IDs and batch numbers are unsigned bigints.
The names and state values below are the proposed implementation contract.

### `dns_publication_order`

One row: `id = 1` (primary key), `next_batch_no BIGINT UNSIGNED NOT NULL DEFAULT 1`.
The migration inserts it. Lock it only while reserving a complete forward or
inverse batch inside an existing DB transaction. Never retain it during node
execution, backups or operator waits.

### `dns_zone_publication_states`

| Column | Type / purpose |
| --- | --- |
| `id` | bigint primary key |
| `zone_name` | canonical lower-case, trailing-dot name; varchar(255), binary comparison, not null |
| `dns_zone_id` | nullable bigint; current API association, without cascade deletion |
| `head_id`, `tail_id` | nullable publication IDs; next nonterminal group and last reserved group |
| `committed_id` | nullable publication ID of the last converged content version |
| `last_serial` | nullable unsigned integer; null means no previous initialized history |
| `content_digest` | nullable binary(32), SHA-256 of canonical logical zone content |
| `initialized` | boolean, not null, default false; explicit bootstrap completed |
| `created_at`, `updated_at` | normal timestamps |

Indexes: unique `zone_name`; unique nullable `dns_zone_id`. Keep this row and its
serial/history through zone deletion. Recreating the same served name reuses the
state, after reconciling any surviving history; it is not an empty initialization.
Migration refuses ambiguous duplicate canonical names rather than silently
combining separate API zones. Historical references use restrictive retention,
never cascading deletion of publication state.

### `dns_publications`

| Column | Type / purpose |
| --- | --- |
| `id` | bigint primary key |
| `zone_state_id`, `transaction_chain_id` | not-null bigint references; owner is the flattened `dst_chain` |
| `predecessor_id` | nullable immutable publication ID, old zone tail |
| `inverse_of_id` | nullable forward publication ID; set only on an inverse |
| `batch_no`, `position` | bigint / unsigned integer; total reservation batch and within-batch order |
| `direction` | small integer: `0 forward`, `1 inverse` |
| `state` | small integer: `0 queued`, `1 active`, `2 complete`, `3 canceled`, `4 blocked` |
| `member_count` | positive unsigned integer; one member per primary |
| `candidate_serial`, `effective_serial` | nullable unsigned integers; effective value immutable after allocation |
| `base_publication_id`, `base_digest` | nullable bigint / binary(32); actual last converged version at activation |
| `content_digest` | nullable binary(32); common result digest established before publishing files |
| `blocked_transaction_id` | nullable bigint; durable failed/uncertain member cursor, also used for resume |
| `blocked_code` | nullable varchar(64), bounded error code, not raw command/log text |
| `created_at`, `updated_at`, `completed_at` | timestamps, last nullable |

Indexes: unique `(batch_no, position)`; unique nullable `inverse_of_id`; unique
nullable `predecessor_id` (one successor in a zone's retained linear list);
`(zone_state_id, state)` and `(transaction_chain_id, direction, state)`.
Check direction/inverse association, serial range, member count and same-zone
predecessor in model/runtime validation. Parent deletion/purge must not cascade
these records away while they are referenced or needed for recovery.

### Fields on `transactions`

Add nullable `dns_publication_id BIGINT` and `dns_member_index INTEGER UNSIGNED`.
They always identify the original forward group/member, even during rollback.
Add nullable `dns_ack_publication_id BIGINT`, `dns_ack_digest BINARY(32)` and
`dns_ack_at` timestamp. These are the latest successful Publish acknowledgment;
forward completion remains durable on the group after inverse ACKs replace them.

Unique index `(dns_publication_id, dns_member_index)`; index
`dns_ack_publication_id`. Ungrouped transactions retain null values and their
existing behavior. Do not add a separate member/ACK table: each primary already
has one transaction row. Preserve grouped command input/signature rows on parent
closure, including fatal closure; generic purge/resolve must refuse to remove
records still needed by a nonterminal publication or its recovery.

## API helper and signed payload

Add `TransactionChain#append_dns_publication(zone, targets:, forward:, inverse:,
candidate_serial: nil)` in a small DNS publication helper module included by
`TransactionChain`. Use it inside the existing `fire2` preparation transaction:

```ruby
# Proposed pseudocode; not an application edit
batch = publication_batch_for(dst_chain) # lock singleton once until outer commit
state = lock_publication_state(zone.canonical_name)
raise RecoveryRequired unless state.initialized? || genuine_new_zone?(zone)
roster = targets.sort_by { |t| [t.dns_server.node_id, t.id] }
group = reserve_group(state, owner: dst_chain, batch: batch,
                      predecessor: state.tail_id, member_count: roster.length,
                      candidate_serial: candidate_serial)
roster.each_with_index do |target, index|
  append_t(Transactions::DnsServerZone::Publish, kwargs: {
    target: target, publication: group, member_index: index,
    targets: roster, forward: forward, inverse: inverse
  })
end
# Attach each saved row to (group.id, index), then verify exact contiguous roster.
# Existing confirmation NoOp comes after this block and remains outside the group.
```

The helper reserves one group per logical zone change, not per primary and not
per whole parent. Nested chains use `dst_chain.id`; the root holds one batch
context with the next position. Reject an empty target list through the existing
DB-only path. For nonempty groups, append all members contiguously; disallow
`append_to` branches crossing the group. A short singleton/zone-row lock reserves
order; no `DnsZone.lock` is held for the runtime lifetime of the parent.

Add API `Transactions::DnsServerZone::Publish` and node
`Commands::DnsServerZone::Publish`, using new numeric handle **5509**, with
`queue :dns` and `needs :dns`. Confirm 5509 remains unused when implementation
rebases; if allocated upstream, choose the next free handle in this family and
change both definitions together. Do not reinterpret a legacy handle. Each
command's existing signed parameters contain:

```json
{
  "dns_publication_protocol": 1,
  "publication_id": 101,
  "zone_state_id": 7,
  "zone_name": "12.0.192.in-addr.arpa.",
  "member_index": 0,
  "targets": [
    {"dns_server_zone_id": 11, "node_id": 3},
    {"dns_server_zone_id": 12, "node_id": 4}
  ],
  "forward_predecessor_id": 100,
  "serial_policy": "shared-rfc1982-v1",
  "inverse_policy": "same-members-at-current-tail-v1",
  "forward": {"kind": "records", "upsert": [], "delete_ids": [501]},
  "inverse": {"kind": "records", "upsert": [{"id": 501, "name": "130", "type": "PTR", "content": "a.example."}], "delete_ids": []}
}
```

Record payloads retain all current record fields; the compact example omits
optional TTL/priority. Forward/inverse operations are immutable. Member identity
is `(publication_id, member_index)`, because `fire_chained` normally signs before
its first save assigns a transaction ID. After existing signature verification,
check group/zone/member/target mapping and the original ordinary dependency.
Require a non-null valid signature for Publish; the current generic optional
signature path is insufficient for this handle. Reject keep-going/irreversible
flags for grouped Publish.

The signature delegates a narrowly defined runtime choice: one shared RFC serial
and an inverse of this forward group, same zone/member roster, appended at the
current canonical tail. The future inverse ID/predecessor/serial are not falsely
described as independently signed. Nodes have no signing key. There is no
separate manifest or adoption service in this selected drain-and-upgrade route.

Replace the five record/PTR builders' mutation-plus-reload loops:
`create_record.rb`, `update_record.rb`, `destroy_record.rb`,
`set_reverse_record.rb`, `unset_reverse_record.rb` under
`api/models/transaction_chains/dns_zone/`. Preserve their DB confirmations and
record-ID deltas. Settings and topology/lifecycle builders must use the same
helper for their logical operations; they cannot retain an unguarded write path.
Their command variants are specified under implementation packages below.

## Scheduler, start and acknowledgment

Keep `depends_on_id` unchanged. It is a single signed, chain-local dependency;
the current reverse query is unsafe if it points into another chain. Extend both
forward branches and the reverse branch of `Daemon#select_commands`, before
ORDER/LIMIT, with this additional condition:

```sql
-- p is t.dns_publication_id for forward execution;
-- for inverse execution, p.inverse_of_id = t.dns_publication_id.
existing_ordinary_eligibility
AND (
  t.dns_publication_id IS NULL
  OR (p.id = zs.head_id AND p.state IN (0, 1))
)
AND NOT EXISTS (
  SELECT 1 FROM dns_publications retry
  WHERE retry.transaction_chain_id = ch.id
    AND retry.state = 1 AND retry.blocked_transaction_id IS NOT NULL
)
```

Add a separate retry-selection UNION for the active head's exact
`blocked_transaction_id`, using that publication's direction. This branch is
exempt from the cursor exclusion, but still requires the correct parent, target
node, signature and head. It is explained under resume. Normal worker selection
continues to exclude simultaneous work from one chain. Never wait for another
group inside a worker or use a sleeping NoOp as a barrier.

`Command#execute` verifies the signature, then calls
`DnsPublication.start!(transaction, direction)` before handler effects:

```text
begin short DB transaction
  lock parent chain, zone-state row, publication (in that order)
  recheck parent direction, exact member, ordinary eligibility or explicit retry
  require publication is the zone head and state is queued/active
  if check raced: return DEFERRED, with no transaction-result update
  if queued:
    base_publication_id = zone.committed_id; base_digest = zone.content_digest
    effective_serial = choose(zone.last_serial, group.candidate_serial)
    state = active
  return immutable group ID/direction/base/serial
commit
```

Add a `Command#deferred?` result distinct from failure. `Daemon#work` removes
that finished worker without calling `c.save`. A queued group cannot be canceled
once this activation has committed: it may already have external effects.
No filesystem work, BIND call or operator wait runs inside a retryable DB block.

Serial selection uses `M = 2^32`: with trusted last serial L and valid candidate
C, choose C only if `0 < ((C-L) mod M) < 2^31`; otherwise choose `(L+1) mod M`.
Missing candidate selects the successor; reject malformed/out-of-range input.
Use zero at wrap. For genuinely new state, use the valid seed or 1. Never use
numeric max or allocate independently per target. The existing API candidate
counter must also wrap atomically if retained; `increment!` currently overflows
its unsigned column at the maximum. Observed `DnsServerZone.serial` stays a
report, not an allocator.

After successful Publish, `Command#save` writes the ordinary transaction result
and `dns_ack_*` in its existing DB transaction, then calls
`DnsPublication.acknowledge!`. Validate returned publication/serial/digest first.
All forward members must have `done=1`, successful status and matching ACK group;
inverse members require `done=2` and that inverse group. Skipped
`done=1,status=0` is never an ACK. Compare every member's digest with the common
publication digest, not just the last member's result.

When the last member acknowledges, atomically set publication complete,
`zone.committed_id`, `last_serial`, `content_digest`, and advance `head_id` along
the unique successor links. Skip only complete/canceled rows reached from the
head; keep `tail_id` as the last reserved row. If no successor exists, head is
null. Canceling a non-head never jumps over an unfinished earlier group.

Use lock order: singleton first when reserving/canceling a batch, then parent,
zone states sorted by ID, publications and member transaction rows. Ordinary
start/ACK takes the corresponding suffix without the singleton. DB deadlock
retry restarts only SQL work, never already performed file/reload work.

## Publish handler and disk receipt

Add `libnodectld/lib/nodectld/dns_publication.rb` for DB policy and
`commands/dns_server_zone/publish.rb` for execution. Refactor existing
`DnsServerZone` operations to allow a batch without per-record saves. Both
`exec` and `rollback` call the same `apply_publication(direction)` pipeline;
rollback selects the unique inverse row and the signed inverse operation.

1. Enter one daemon-wide DNS-operation mutex before loading JSON. Keep the
   existing DnsConfig mutex inside it in a consistent order. This covers forward
   and rollback workers; the forward queue's default one worker is insufficient.
2. Read the canonical JSON and receipt. It must be the expected base, or already
   this group/direction/serial. Missing, incompatible or newer local state blocks
   rather than silently rebasing or overwriting it.
3. For a new application, apply all record-ID deltas in memory, choose the shared
   serial from the claim, render to a private temporary file and validate with
   `named-checkzone`. Compute a canonical logical-content SHA-256: origin, SOA,
   TTLs, NS and normalized sorted RRs, excluding DB record IDs and per-target
   transfer/config fields. In a short DB comparison, establish the group's
   result digest if absent or require equality before publishing files.
4. Atomically replace JSON containing content plus receipt; then replace the
   derived zone/config files. Receipt shape:

```json
{"publication":{"protocol":1,"id":101,"direction":"forward",
  "base_id":100,"serial":74,"content_sha256":"<64 hex characters>"}}
```

5. Run the appropriate `rndc reload`, then verify local authoritative serving
   before returning success. For active unsigned zones, poll for at most 30
   seconds (200 ms between attempts, bounded individual queries) for authoritative
   SOA equal to the assigned serial and expected affected owner/type RRsets.
   Check deletion as absence/NODATA as appropriate, not just an existing-PTR list.
   A full snapshot checks the union of old/new RRsets; metadata changes check SOA
   and NS. Use argument-vector subprocess calls and bounded DNS queries. A reload
   exit code alone is insufficient. Timeout/wrong answers follow blocked failure.
6. Release the local mutex in the worker's ensure block as the handler returns
   group/serial/digest. The daemon subsequently saves the atomic acknowledgment;
   the DB head still excludes successors in that interval. On receipt match,
   do not reapply the delta or allocate another serial:
   regenerate the same committed files, reload and repeat served verification.

The equal-content invariant starts from an established equal baseline and the
same authorized delta. Receipt and result digest checks catch mismatched local
state before publishing the common serial. An older replay never overwrites a
successor; it resolves from durable completion evidence or blocks.

JSON-before-zone ordering handles process crashes between replacements. After
reload but before DB ACK, the same receipt handles replay. Keep tombstone JSON
and receipt through deletion; startup/re-entry must not reactivate a tombstoned
zone. Disabled/deleted zone operations verify that BIND no longer serves that
configured zone instead of waiting for a nonexistent SOA. No automatic power-loss
claim is made: the existing rename helper lacks file/directory fsync. State loss,
foreign edits or lost receipt require reconciliation before publication resumes.

DNSSEC is an explicit served-state boundary. Do not alter BIND's signed journals
or pretend the unsigned file serial equals its served signed serial. The same
served-serial success check must pass; independent signing that changes the
served serial will block instead of being declared synchronized. Establish that
behavior in DNSSEC integration before deploying to such zones. This blueprint
provides no new key/signing synchronization protocol.

## Parent rollback and failure

On the first failure that enters ordinary parent rollback, initialize DNS rollback
inside the same `Command#save` DB transaction as the direction change, before
`rollback_chain`/`fail_followers`:

```text
lock singleton reservation row first; then parent and affected zone states
cancel every parent's forward group still queued (never activated)
advance heads only from the head across terminal rows
allocate one new batch_no
for completed forward groups in reverse parent group-position order:
  find_or_create inverse_of_id = forward.id (unique)
  append inverse at that zone's current tail, with same member count
  candidate_serial = null; direction = inverse; state = queued
  use original command rows; future dispatch runs their rollback methods
set parent to its existing rollback direction; commit triggering result
```

Reserve all inverses up front, not one on reaching each member. The inverse gets
its effective serial only at its own activation, after preceding groups converge.
The original signed payload authorizes same-member inverse operations at that
tail. The inverse group has a distinct ID/base/serial/digest and its own durable
completion, while its ACKs reuse transaction rows. No new command signing or
runtime API request is needed.

On grouped Publish exception, timeout, hard-kill or unknown effect, bypass generic
immediate local rollback and automatic parent rollback. Persist the failed member,
publication `blocked`, `blocked_transaction_id`, and fatal parent without advancing
its cursor, applying confirmations, releasing resource locks or calling unmodified
`close_chain(true)`. Retain effective serial, receipt and signatures. Do the same
for inverse failure. A fatal group is not a completed predecessor. This blocked,
resumable failure preserves other queued groups of its parent. Cancel them only
when the parent actually enters rollback or is terminally abandoned, using the
serialized cancellation rule; otherwise forward resume would lose its remaining
groups. Never silently reserve inverses for an irreversible failure.

This prevents one primary independently undoing a partly published version with
the forward serial. Recovery first converges the blocked direction; a later
requested/ordinary parent rollback then uses the ordered inverse batch.

### Concrete group-aware resume

Extend the existing remote chain command with
`dns-resume <chain-id> --publication <id>`. Generic `retry` and `resolve` refuse
chains with nonterminal DNS publications. Current retry resets a suffix and
forces forward direction, so it is not reused for grouped work.

The new branch checks publication=head, blocked state, fatal parent, no live
worker for that parent, retained valid signed members and the exact failed-member
identity. Set publication back to active and parent to the publication's original
forward/rollback direction. **Keep `blocked_transaction_id` and existing done/status
fields.** Do not clear successful ACKs or change common serial/base/digest.
The target's Publish retry verifies its local receipt/base before any effect.

The scheduler's retry UNION selects exactly that cursor transaction on its node,
using publication direction; all ordinary candidates for the parent are excluded
while an active cursor exists. Do not clear the cursor on dispatch: a crash must
retry the same member. Successful `Command#save` atomically updates the failed
member's normal directional result/ACK and clears the cursor, then finalizes the
group if complete. Ordinary forward/reverse traversal resumes afterward. Failure
returns to blocked/fatal with the cursor intact. This also retries the first
inverse/last transaction, which may have no already-rolled-back successor.

The operation resumes the same authorized version, not arbitrary force-unlock or
automatic distributed compensation. It refuses incompatible local receipts,
missing signatures, a different head or lost state. Repair/reseed requires separate
operator reconciliation; a generic resolve never releases the zone head.

## Why the combined order is acyclic

The singleton is needed only because a parent can touch several zones in different
orders. Independent per-zone reservations could interleave two parents and create
opposite publication dependencies. Holding one singleton through each whole
preparation transaction makes all one parent's forward group reservations a single
batch. Nested chains share this root batch. `requires_new` can be a savepoint;
release occurs at the actual outer DB commit, not helper return.

Assign each group rank `(batch_no, position)`. Forward group positions follow
parent append order; contiguous members preserve that order. Cross-parent zone
predecessors belong to earlier reservation ranks. On rollback, first cancel
unstarted forward groups, then reserve every inverse in reverse parent traversal
order as one later batch. Completed forward groups remain terminal facts when
their command rows are undone. Thus nonterminal publication prerequisites and
within-phase parent group prerequisites point to smaller ranks; there is no cycle.

Concrete cancellation case: G1 active → G2 queued → G3 queued. Canceling G2 leaves
head=G1; G3 cannot run until G1 completes and head advancement skips G2. For a
parent that completed G1 but fails before G2, cancel G2 before appending inverse G1.
That prevents the inverse waiting for its own abandoned forward group. Enforce
contiguous groups/no cross-group `append_to` to retain this proof. Availability
of a primary and ordinary SQL deadlock retry are separate liveness concerns.

## Exact two-chain example, two generated primaries

The zone starts at common serial 73 on P1 and P2; a secondary transfers from either.
A reserves G101 with candidate 74, deleting PTR A; B reserves G102 with candidate
75, deleting PTR B. Both parent chains are queued. G101=head, G102.tail follows it.

1. B becomes DNS-ready first. Its normal prerequisite is satisfied, but G102 is
   not head. Its DNS command is not dispatched; its other earlier work can finish.
2. A becomes ready. P1 claims G101, allocating common 74, commits/serves it and
   ACKs. P2 applies that same G101/74 and ACKs. During fan-out P2 may still serve73.
3. Final ACK makes G101 complete and head=G102. B's members publish common75 on
   P1/P2. Both deletions and unrelated records are present correctly everywhere.
4. If P2 crashed after serving74 before ACK, its receipt replays G101 at74, not75.
   If P2 failed, G101 stays blocked/head; G102 never slips past it.
5. If A later rolls back after B completes, inverse(G101) is appended as G103 and
   publishes common76, restoring PTR A while retaining B's deletion on both nodes.

The earlier 75-before-74 incident is prevented by dispatch order. The allocator
still handles stale candidates after inverse publications: last75/candidate74
selects common76 once. `max(75,74)=75` would be insufficient for changed content.

## Migration, scope and changed files

Use one new migration; no guards for speculative predecessor schemas. Populate
only the singleton initially. Introduce a capability/protocol marker reported by
nodectld and consumed by API grouped preparation; absent marker means refuse new
Publish work. Upgrade all executors before enabling grouped producers. An unknown
new handle must fail explicitly; never fall back to legacy mutation/reload loops.

The selected rollout has no legacy-adoption service: freeze new DNS mutation
admission once, drain/resolve existing DNS chains, migrate, bootstrap each zone's
state from verified equal generated/served content and serial, upgrade every
writer, enable protocol1 preparation, then resume admission. A proposed
`dns-publication bootstrap` administrative task records the verified roster/base
and sets initialized; it refuses divergent copies. Fresh zone create initializes
from its signed complete snapshot. Old pending signatures are never edited.
Retain grouped signatures through closure and blocked recovery. Software downgrade
requires quiescing groups and keeping schema/receipts compatible; an old writer
must not resume against new history. This is a migration window, not normal
per-chain admission locking.

| Files / owner | Concrete change and acceptance |
| --- | --- |
| `api/db/migrate/<next>_add_dns_publications.rb`, `api/db/schema.rb`; new publication models; `api/models/transaction.rb`, `transaction_chain.rb` and DNS helper / implementer0 | Three tables/transaction columns, atomic reservation helper, signed Publish definition, membership/contiguity validation, modulo candidate allocation and capability gating. Test concurrent admitted chains, whole-batch ordering and signature binding. |
| `api/models/transaction_chains/dns_zone/{create_record,update_record,destroy_record,set_reverse_record,unset_reverse_record}.rb` / implementer0 | Replace primary mutation/reload loops with one group; preserve confirmation NoOps and intended record deltas. |
| DNS zone `update`, `create_user`, `destroy_user`; server-zone `create`/`destroy`; zone-transfer `create`/`destroy`; corresponding transaction definitions / implementer0 with architect brief | Route SOA/NS/settings and lifecycle writes through Publish operation variants and the same common-serial boundary. Keep their existing business confirmations; no ungrouped generated-zone write bypass after activation. Full-snapshot/bootstrap and changing-primary-roster cases need explicit package tests before rollout; they are required coverage, not authorization to build another subsystem. |
| `libnodectld/lib/nodectld/{daemon,command}.rb`, new `dns_publication.rb`, `commands/dns_server_zone/publish.rb`; `dns_server_zone.rb`, `utils/dns.rb`, `dns_config.rb` / implementer1 | Forward/reverse/retry gates, short start/defer, batch application/receipt/digest/served checks, atomic directional ACK, cancellation/inverse reservation and fail-stop hooks. Preserve ordinary transaction behavior outside Publish. |
| `libnodectld/lib/nodectld/remote_commands/chain.rb`; nodectl command arguments; protocol capability/reporting / implementer1 | Group-aware dns-resume, generic retry/resolve protection and old-executor refusal. Preserve original direction, head, serial and successful members. |
| API/libnodectld specs; `tests/suite/dns/`, machine fixture, test registration/selection / implementer2 | Deterministic 2-primary + real-secondary test, failure/replay/rollback and signature/eligibility coverage using existing runners. |
| `docs/dns-serials.md`, docs index/transaction and operations upgrade/recovery pages / implementer1 | Persisted/request/observed serial meanings, head-of-line tradeoff, group-aware recovery, migration and process-vs-power-loss guarantees. Rollout evidence stays in this session. |

No public API shape change is inherently required. Assess actual declarations
before deciding client generation is unnecessary. Settings/topology operation
variants retain the same group/receipt contract; implementation packages must
cover snapshot correctness and target initialization rather than treating serial
synchronization as proof of content freshness. DNSSEC served synchronization is
an explicit deployment verification limit as stated above.

## Focused verification and delivery

Use the existing Nix API/libnodectld shells and commands in
[verification-plan.md](verification-plan.md); its earlier one-primary/local-bump
expectations are superseded. Add meaningful tests at these specific boundaries:

- Prepare many same-zone parents plus nested/multi-zone groups; prove contiguous
  membership, batch ranks, head gating and cancellation of a middle/unstarted group.
- Exercise real signed Publish rows, altered group/member/roster/policy, missing
  signature, old-node capability refusal and stable input on retry.
- Real file-backed batch/replay tests at JSON, zone rename, reload and DB-ACK
  boundaries; common serial unchanged on retry, digest mismatch blocks, ordinary
  forward/rollback worker overlap cannot overwrite whole JSON.
- Atomic ACK/completion, skipped status, inverse ACK overwrite retaining forward
  completion, immediate local rollback suppression, hard-kill uncertainty and
  blocked retry cursor for both first inverse and a later member.
- Serial wrap through0, equal/stale/half-range candidate, invalid input, and API
  unsigned-counter maximum; same serial on every primary for each group.
- The exact A/B example above on two generated primaries and a real secondary,
  including primary switching, content comparison, delayed BIND loading, resume,
  later inverse, tombstone/recreate and enabled DNSSEC behavior where supported.

Complete quick specs/lint and intended commits, then mandatory independent final
review, then the focused longer VM tests under the monitor workflow. No checks
were executed while writing this blueprint. Implementation owners provide exact
heads, migrations, commands/results and recovery evidence; lead owns acceptance.
This is sufficient to start bounded implementation once authorized, with ordinary
code/test details assigned to those owners rather than returned as product questions.

Source seams: [B3 implementation feasibility](implementation-feasibility.md),
[B2 scheduling/auth](multi-primary-feasibility.md), [API/history](api-investigation.md),
[node persistence](node-investigation.md). The 2025 fix
`36e3c2dad8f1b8b7a286b844d6c46b9d5414f014` corrected allocation races, not execution
order. Source remains the fixed SHA in the opening; no new production investigation.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-vpsadmin-dns-serial-ordering/>
