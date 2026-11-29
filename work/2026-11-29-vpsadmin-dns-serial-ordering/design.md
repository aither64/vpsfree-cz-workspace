# DNS serial ordering proposal

Status: proposal for user review, not an implementation or deployment approval.
Design owner: `architect0`. Source: vpsAdmin
`426c87cabd524bb37f37d9f2aa80b1eb35fcd601` from the canonical bare repository.
No application edits, tests, builds, production access, commits or lifecycle
actions were performed for this proposal.

## Recommendation and decision

Choose the effective SOA serial **when the node applies a zone change**, from
the last persisted effective serial. Keep the API-signed serial as a candidate,
not an unconditional assignment. Apply a late command's record changes even
when its candidate is old. Serialize loading, mutation, allocation and file
replacement across both forward execution and rollback.

For the incident, start at 73: the command carrying 75 deletes its records and
publishes 75; the delayed command carrying 74 still deletes its records and
publishes 76. Both deletions reach the secondary. Dropping the latter command
would leave unwanted records and is not a fix.

This is the smallest sound end-to-end route **for a zone with one generated
primary and transfer-based secondaries**, provided the recovery details below
are included. It requires an explicit topology/support decision before
implementation: the current source allows and tests multiple generated
primaries. That support has not been withdrawn by this proposal, and no current
production topology was inspected. A local guard can prevent each primary
from decreasing its own serial, but cannot ensure that equal serials on
different primaries identify equal contents.

If multiple generated primaries must retain their current role, choose the
shared publication-order alternative below. Do not present independent local
counters as a complete multi-primary fix. The choice is ready for the user:
single generated writer plus a bounded node fix, or coordinated publication
across all generated writers with greater implementation and failure-handling
cost. Neither requires holding DNS work behind an unrelated backup merely to
preserve chain creation order.

## Evidence and scope

The accepted investigations are authoritative inventories; this document adds
the recommendation and contracts rather than repeating their full matrices:

- [API and mutation inventory](api-investigation.md), `implementer0`.
- [Execution, persistence and recovery](node-investigation.md), `implementer1`.
- [Verification and compatibility plan](verification-plan.md), `implementer2`.
- [Recovered incident and authorized scope](plan.md).

All source paths/lines below refer to the fixed SHA above. The only change since
the incident's inspected `e1ec33c7090c4d1cb94c0955f945c41a62604e87` is
`426c87cab webui: update dependencies`, limited to `webui/composer.lock` and
`webui/php-packages.nix`. Relevant guidance and DNS/transaction code are unchanged.

| Finding | Source at the fixed SHA | Design consequence |
| --- | --- | --- |
| PTR deletion captures the serial before execution. | `api/models/transaction_chains/dns_zone/unset_reverse_record.rb:35-53`; `api/models/transactions/dns_server_zone/delete_records.rb:7-24` | Readiness order can differ from allocation order, as the incident demonstrates. |
| Supplied serial overrides current JSON; save emits it unchanged. | `libnodectld/lib/nodectld/dns_server_zone.rb:35-69,101-147` | The execution boundary must select an effective serial. |
| Record methods edit IDs, but each saves the entire JSON. | `dns_server_zone.rb:77-98`; `commands/dns_server_zone/update_records.rb:6-23` under `libnodectld/lib/nodectld/` | Preserve deltas, load under a shared lock and batch a command into one save. |
| Forward DNS has one worker by default; rollback has a separate concurrent queue. | `libnodectld/lib/nodectld/config.rb:82-100`; `queues.rb:150-155` | A forward worker count is not mutual exclusion. |
| Undo writes records but Reload rollback is a no-op. | `libnodectld/lib/nodectld/commands/dns_server_zone/{create_records,delete_records,update_records}.rb:16-23`; `commands/dns_server/reload.rb:14-16` | Undo needs a fresh serial and an actual reload after restoring content. |
| Create and undo-destroy replace complete prepared record snapshots; destroy deletes the serial witness. | `libnodectld/lib/nodectld/commands/dns_server_zone/create.rb:6-10`; `destroy.rb:14-19`; `dns_server_zone.rb:106-109` | Preserve the serial across removal, and do not infer stale snapshot safety from a newer SOA. |
| API request serial and observed server serial are already separate. | `api/models/dns_zone.rb:88-93`; `api/lib/vpsadmin/supervisor/node/dns_status.rb:33-46` | Keep their meanings separate; status feedback must not become an asynchronous allocator. |
| Multiple writable primaries are supported and tested. | `api/models/dns_server_zone.rb:45-77`; `api/spec/models/transaction_chains/dns_zone/create_record_spec.rb:12-55` | A secondary may switch between generated primaries; shared serial/content identity requires shared ordering. |

Scope includes internal primary record creation/update/deletion, PTR changes,
zone SOA/NS settings, server membership, create/destroy restoration, retries and
rollback. External-source zones and internal secondaries continue to obtain
their zone contents and SOAs through BIND transfers. No API shape, WebUI flow,
generated client or vpsAdminOS change is proposed for the local route.

## Local route: settled behavioral contract

### Serial arithmetic and ownership

Let `M = 2^32`, `L` be the last committed effective serial, and `C` the optional
incoming candidate. For a valid candidate compute `d = (C - L) mod M`:

- If `0 < d < 2^31`, choose `C`.
- Otherwise choose `(L + 1) mod M`, including equal, stale or exactly-half-range
  candidates. The requested content change still runs.
- Without a candidate, use the same successor. Use serial zero at wrap; it is
  a valid unsigned SOA value. Reject non-integer/out-of-range supplied serials
  before changing state; do not silently truncate them.
- With no previous served history, initialize a genuinely new primary from a
  valid supplied seed. Missing state for an existing zone is a recovery error,
  not evidence of first creation.

Every generated content commit receives a newer serial under RFC 1982,
including undo and repeated identical commands. Do not optimize away no-op
retries initially: another serial is harmless and avoids an operation-receipt
subsystem. Batch all records in one command into one content commit. Pure
regeneration of an already committed JSON version retains its serial, because
it publishes identical content, not a new mutation.

The node owns the effective publication serial. `DnsZone.serial` remains the
API allocation counter/candidate, while `DnsServerZone.serial` remains the
observed BIND serial. After the incident ordering these may be 75 and 76
respectively. Do not copy delayed status into the allocator or promise equality.
Document this distinction beside the existing DNS/transaction behavior.

End-to-end wrap also needs the small API allocation correction: the current
`increment!` writes an unsigned 32-bit column and will overflow at its maximum
(`api/models/dns_zone.rb:90-92`, `api/db/schema.rb:392`). Allocate modulo `M`
atomically in the existing database transaction, preserving concurrency safety;
do not implement an unlocked Ruby read/modify/write. No column/schema change is
needed for this route. The exact locking/update expression belongs to the API
package, with concurrent allocator coverage.

RFC 1982 has no universal total ordering: participating copies must remain
less than half the serial space apart. The fallback resolves an ambiguous
*candidate against a trusted local baseline*; it does not repair replicas
already separated by half the space or arbitrary restored history.

### Exclusion, file state and rollback

Use one shared DNS-operation critical section before any zone load, spanning
batched mutation, serial selection, JSON and zone replacement, and related
config updates. A single daemon-wide mutex is the smallest adequate initial
mechanism: DNS forward work is already single-worker by default, and the mutex
also excludes rollback workers. Per-zone locks are an optional refinement,
not a required new framework. Keep one lock order: operation lock, then the
existing DnsConfig mutex; do not recursively reacquire the operation lock.
Reload/config/destruction paths must participate in the same ordering.
This supports the existing single active nodectld writer process per node.
Concurrent independent daemons/manual file writers need a separate ownership
contract; an in-memory mutex does not protect them.

Retain the existing zone JSON as canonical committed content and last serial,
with an additive deleted/tombstone marker on removal. Do not add a separate
serial service or journal. A destroy removes the served zone/config but keeps
its last serial in this record. Creation/undo-destroy on that identity must
load the witness and allocate a successor, never restore a historic snapshot's
serial. A tombstone must not be interpreted as an active zone on startup.
Keep the witness through daemon restart and ordinary destroy/recreate; pruning
it while another DNS participant can retain history is not safe.

The zone identity/witness must survive the supported source/type transitions
and configured path templates. The default JSON template is name-based
(`libnodectld/lib/nodectld/config.rb:277-280`), but custom templates can include
type/source. The implementation must preserve/move the witness under the same
operation lock or explicitly require reseeding for such a transition. Never
mistake a new pathname for a new DNS history.

Apply all record-ID deltas to the current locked JSON. Inverse record mutations
restore only their affected IDs and retain unrelated intervening changes, then
allocate another newer serial. After inverse content/config writes, perform the
appropriate zone/global BIND reload before acknowledging rollback; the existing
no-op rollback of the earlier Reload transaction is insufficient. For a disabled
zone, retain the newer state and publish it when re-enabled. Reload failure
remains an explicit failed/fatal operation under normal transaction recovery,
not a successful undo.

This serial fix does not establish same-record conflict resolution. It preserves
the existing signed deltas/inverses and their API locking assumptions. Create
and undo-destroy snapshots require exclusive lifecycle ownership and absence
of intervening independent changes; if that cannot be established, stop for
reconciliation rather than overwrite current records with a newer SOA. Do not
silently discard a snapshot command or describe serial monotonicity as content
freshness. This is an implementation release gate for those lifecycle paths.

### Process restart and bounded recovery

Prepare/render the complete next zone before replacement so formatting failure
does not commit a partially constructed record set. Replace canonical JSON
first, then its derived zone file. The existing helper supplies atomic rename
per file, not one transaction across JSON, zone, named.conf, BIND and MariaDB.

| Interruption | Required supported recovery |
| --- | --- |
| Before JSON replacement | Previous complete state remains. Retry applies the delta under the shared lock. |
| JSON committed, zone file old/missing | On daemon startup/re-entry, reconcile active committed JSON to the derived zone file without changing its serial, then reload as appropriate before serving recovered work. Retry may subsequently apply the idempotent record delta and allocate another serial. |
| Zone/reload completed, DB result absent | Replayed signed command loads the committed baseline; it may consume another serial, but cannot decrease it. Ordinary confirmation completion remains required. No exactly-once promise. |
| Tombstone committed, config removal incomplete | Reconciliation honors the tombstone, omits/removes the active config entry and never regenerates it as live. Undo-destroy deliberately reactivates it at a newer serial. |
| Fresh create committed before config-map insertion | Transaction replay completes config registration from its signed intent. A startup scan must not invent activation of unknown files. |
| Missing/corrupt witness, old backup, foreign file edit or primary replacement | Refuse ordinary publication for existing history. Reconcile a trustworthy baseline and intended records before resuming; the API candidate alone is insufficient. |

The reconciliation is a small extension to the existing zone/config load and
command path, not a general repair daemon. It must run before concurrent DNS
work and honor disabled/deleted state. Preserve transaction failure evidence
and use existing retry/fatal handling rather than marking damaged state done.

These are **daemon/process-restart** guarantees assuming committed renames
remain on the filesystem. The pinned libosctl `regenerate_file` lacks file and
directory fsync (dependency evidence in `node-investigation.md`), so host power
loss can violate persistence order. Automatic power-loss safety is not claimed.
If required later, add and test explicit durable-write ordering before claiming
it; do not infer it from atomic rename.

Recovery after state loss/manual serial advancement needs an operator to
establish the last authoritative/secondary serials and intended records, select
a successor valid for all surviving copies within RFC bounds, restore the
witness, regenerate/reload, and verify content and SOAs before resuming. If no
common successor can be established, use a controlled replica reinitialization
procedure. No such repair is requested now; the reported incident is recovered.

## Multiple generated primaries: concrete alternative

If retaining several generated primaries is required, use a **shared per-zone
publication order**, not just a shared counter. The ordered unit is a complete
DNS mutation and its fan-out/reloads, beginning only when its parent dependency
has made it ready. Reuse the signed transaction handles, DB-backed queued work,
dependencies and acknowledgments; add a small explicit publication identity and
durable per-zone ordering state where those primitives lack it.

The proposed mechanism is:

1. Prepare immutable signed forward/inverse deltas with one publication-group
   identity and its target-primary set. At DNS readiness, atomically claim the
   zone's active publication and assign one common serial. A waiting group is
   deferred/requeued, not allowed to occupy every worker waiting on a held lock.
2. All participating primaries must start from the same established content
   baseline. Apply each publication in the same order with that exact serial;
   retain per-primary apply/reload acknowledgments. A retry of a publication
   uses its durable identity and serial, not another independent local bump.
3. Do not release the zone to the next publication until every target has
   acknowledged the current one, or a compensating publication has converged.
   During fan-out, a lagging primary has an older serial; equal serials identify
   the same canonical zone content. A secondary switching to a lagging source
   must not replace its newer version. This trades availability for coherent
   publication when a target is unavailable.
4. If the parent later rolls back after other publications, enqueue its signed
   inverse as a **new** publication with the next common serial, preserving
   unrelated deltas. If fan-out fails midway, retain the active publication;
   complete it or converge all targets to a compensating newer version before
   admitting another group. Fatal/unknown effects cannot release ownership.

Minimum durable state is a per-zone last/common serial plus active publication,
and per-publication identity/direction/targets/acknowledgments. It need not store
another full zone database: signed deltas plus an established shared baseline
can define the sequence. Restart resumes the recorded active publication;
replacement primaries must be seeded from the established common version before
joining. Distinct payloads cannot share a publication identity. Whole snapshots,
topology changes and inverse commands use the same ordering boundary.

This is a concrete route, not a released implementation brief. The bounded next
design package must settle durable schema, cooperative scheduling, group
boundaries inside nested chains, atomic acknowledgment/replay rules, lock order
for operations spanning several zones, and authenticated binding from each
signed command to the shared publication. Existing chain locks last for the
whole parent chain and cannot simply be reused as a short DNS-section lock.
Do not let all workers block on a group whose completing transaction cannot run.
New protocol fields/handles require capability ordering and draining or an
explicit compatibility lane for old pending signed work; do not edit signatures
in place. Multi-primary implementation stays blocked on this accepted brief.

The full guarantee requires matching *logical zone content* at a common
revision, not identical byte ordering. DNSSEC inline-signing may transform raw
serials/content; coordinated raw publication alone cannot assert identical
served signed state. Validate that boundary or restrict its topology explicitly.

## Alternatives and tradeoffs

| Approach | Assessment |
| --- | --- |
| Skip stale commands or clamp to the existing serial without advancing | Reject: loses intended content or publishes changed content at an equal serial, which a secondary may ignore. |
| Ordinary numeric `max`, timestamps or bigger integers | Reject: DNS is unsigned 32-bit with RFC 1982 wrap; timestamps do not establish execution order. |
| Atomic API increment only; more/fewer DNS workers; transaction-ID sorting | Insufficient: serial allocation is already separate from dependency readiness. An ineligible older command can still arrive late. |
| Lock every affected zone for the full parent chain | Can serialize new admissions if all paths participate, but a long backup blocks unrelated DNS changes; legacy pending work, rollback advancement and restore still need treatment. It is not the preferred incident fix. |
| Local effective serial, retained JSON and short shared operation lock | Recommended conditional single-writer route. Preserves old signed payloads and avoids a new distributed subsystem; requires the recovery and topology bounds above. |
| Shared DB serial without common publication order | Insufficient for multiple generated primaries: different versions can receive incomparable histories and equal serials can mask unequal records. |
| Shared per-zone publication sequence across generated primaries | Preserves multi-primary semantics when fully implemented, but needs durable fan-out/replay state, scheduler integration, ordered compensation and migration. Choose when that topology must remain. |

## Compatibility, migration and software recovery

For the local route, retain command handles and parameter bytes. The API signs
them in `api/models/transaction.rb:159-176`; node verification precedes dispatch
in `libnodectld/lib/nodectld/command.rb:32-68,491-496`. A new daemon may interpret
the verified serial as a candidate without rewriting or re-signing queued work.
No DB migration or client regeneration is expected. Actual implementation must
record a declaration-neutral API diff assessment; modulo allocation changes
behavior, not exported resources/parameters.

Legacy JSON is accepted as active canonical state with its existing serial.
Additive tombstone/state handling is local persisted-format evolution. At upgrade,
do not trust a pre-existing regressed JSON blindly: reconcile its baseline
against the intended active zone/history before enabling the new guarantee.
The recovered production incident is not evidence that every zone is aligned.

Ordered rollout proposal, for a separately authorized future operation:

1. Select writer topology and inventory its executors and existing state; prepare
   recovery backups and validate the baseline. No rollout is authorized here.
2. Upgrade every daemon that can generate the affected zones before declaring
   protection. Old API plus new daemon remains payload-compatible. Old daemons
   still regress serials even when the API has the wrap correction.
3. Introduce the API modulo correction with the unchanged payload contract;
   verify all consumers accept serial zero and unsigned maxima.
4. Verify new/old pending forward and inverse commands, normal restart, real
   primary-secondary content convergence and the DNSSEC boundary where enabled.

Mixed fixed/unfixed executors and multiple uncoordinated generated primaries do
not receive the full guarantee. Do not use an old executor as rollback recovery:
it can overwrite the witness with a stale input and delete tombstones. Reading
the additive JSON successfully is not semantic downgrade compatibility. For
software downgrade, quiesce generation, preserve canonical/witness state and
reconcile before any legacy writer resumes; retaining the patched executor is
the safer recovery choice. State loss/host power loss follows the explicit
operator recovery boundary above.

For DNSSEC, change only vpsAdmin's unsigned generated zone; do not manipulate
BIND's signed/journal files as part of this fix. Existing inline-signing support
(`libnodectld/lib/nodectld/dns_config.rb:134-137`) must be exercised for mutation,
restart and undo to establish observed/transfer serial behavior. This is a
verification gate, not a claim that JSON always equals the served signed serial.

## Proposed implementation packages and release gates

These are future ownership recommendations using the retained roster. The lead
must accept allocation after user implementation authorization; none is released
by this proposal. Git/index/commit windows remain lead-owned. Only `architect0`
owns this design file; application implementation belongs to implementers.

| Package / proposed owner | Files and deliverable | Dependencies, acceptance and evidence |
| --- | --- | --- |
| L1 node mutation and recovery / `implementer1` | `libnodectld/lib/nodectld/dns_server_zone.rb`, `utils/dns.rb`, DNS command handlers, `dns_config.rb`, focused libnodectld specs. Implement shared exclusion, batching, allocator, retained tombstone, reconciliation and inverse reload. | Accepted local route; settled lifecycle snapshot ownership and path identity. Pass literal incident, rollback exclusion, arithmetic, tombstone and process-restart cases. Supply exact diff/head, command results and supported recovery boundary. Own substantive fixes in these files. |
| L2 API counter and writer contract / `implementer0` | `api/models/dns_zone.rb`, affected DNS model/chain specs; topology validation paths only if the user accepts single-writer enforcement. | May design/test modulo allocation independently after authorization. Topology restriction cannot ship without explicit product decision and migration treatment for existing multi-primary zones. Preserve signed payloads, validate concurrent wrap and record unchanged declared API contract. |
| L3 real transfer regression / `implementer2` | `tests/suite/dns/`, DNS machine fixture, `tests/all-tests.nix`, CI selection metadata where affected. Add one real BIND secondary and deterministic command gating. | Local runtime contract settled; independent fixture preparation can proceed without editing L1 files. Prove 75 then 76 and both deletions on both servers, supported undo/restart and wrap. Existing transfer-config/log-injection tests are insufficient. |
| L4 maintained docs and evidence / `implementer1`, after L1 | New `docs/dns-serials.md`, link from `docs/README.md`/transactions docs; upgrade/recovery material in existing operations layout. | Describe effective/requested serials, topology, failure boundaries and reusable upgrade/recovery steps. Keep rollout-specific evidence in this session. Include docs with completed implementation review. Lead retains final user-facing wording and packet acceptance. |
| M1 multi-primary brief / `architect0`, only if selected | Extend this proposal with exact DB publication schema and transaction/scheduler interfaces; allocate disjoint API/node packages afterward. | Bounded questions are the six integration points in the alternative above. Acceptance is one implementable group/retry/compensation contract plus deterministic primary-switch tests. No new broad incident investigation or production access required. |

Settled for the local route: stale deltas execute; RFC comparison and zero-wrap;
one serial per batched commit; signed inputs unchanged; global operation lock is
sufficient; canonical JSON/tombstone; fresh-serial undo and explicit reload;
process-restart rather than power-loss guarantee. Remaining release gates are
topology choice, lifecycle snapshot ownership/path continuity, and selecting the
small startup reconciliation entry point. DNSSEC transfer behavior is a required
verification gate. These are bounded implementation/design decisions, not a
reason to withhold this proposal. Unrelated design work need not block safely
independent authorized packages.

## Acceptance and checks

Use [verification-plan.md](verification-plan.md) for the complete cases and
repository-derived commands. The essential acceptance test is literal
73 → candidate 75 → candidate 74 producing effective 75 → 76 while retaining
both deletions and an unrelated sentinel. It must fail against the pinned old
implementation. Preserve the original signed bytes/signatures.

At VM level, hold the older chain staged and queue it only after the newer
chain and real secondary have reached 75. Then prove both servers reach 76 and
both records are absent, with direct authoritative queries and content comparison.
This reproduces the dependency-readiness inversion without real backup delays.
The ordinary PTR checker omits now-unlinked records and cannot prove deletion.

Quick batch: real file-backed and signed command specs, explicit RFC boundary
values, forward/rollback thread barriers, write-boundary failures, duplicate
replay, tombstone/restore, API modulo concurrency, affected status specs and
component RuboCop. Use existing Nix component shells. A passing spy-based
command spec or successful `rndc` alone does not prove persistence/replication.

After intended implementation commits and quick checks, perform required
independent final review, then the focused longer DNS lifecycle and new real
transfer/restart/wrap VM checks under the monitor workflow. Add multi-primary
switch/fan-out-failure checks only if that route is selected. Existing DNS config
and transfer-error tests remain complementary. No tests have run during this
proposal; durations and exact added test name remain implementation evidence.

Stop implementation verification when the selected supported contract is proven
at these boundaries. Report exact heads, commands/results, migration/format
provenance and unresolved limits. A proposal acceptance is not an implementation,
deployment, merge or session-lifecycle instruction.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-vpsadmin-dns-serial-ordering/>
