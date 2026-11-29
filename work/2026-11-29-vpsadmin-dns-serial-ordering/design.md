# DNS serial ordering proposal

Status: D3 proposal for user review; no implementation or deployment approval.
Design owner: `architect0`. Source: vpsAdmin
`426c87cabd524bb37f37d9f2aa80b1eb35fcd601` from the canonical bare repository.
No application edits, tests, builds, production access, commits or lifecycle
operations were performed for this proposal.

## Recommendation

Preserve **multiple generated primaries and many outstanding chains per zone**.
Give each DNS change an explicit per-zone publication group: one ordered change,
one common effective serial, and the required mutation/reload steps on every
primary. All primaries apply the groups in the same order. A retry reuses that
group's serial and committed content; it must not independently bump a node's
serial. A later rollback is a new ordered publication with a newer common serial.

Recommend **construction-ordered DNS groups with a separate scheduler gate** as
the smaller implementation. Reserve each group's predecessor with a short DB
transaction when building the chain. Keep the ordinary chain dependency intact;
a DNS member becomes eligible only when its ordinary prerequisite and its
publication gate are both satisfied. Release the publication after all its
required primary mutations/reloads are acknowledged, without waiting for the
whole parent chain to finish.

This permits many chains to be accepted and queued for a shared reverse zone.
It adds no chain-lifetime zone admission lock and holds no worker/SQL lock while
waiting. Its explicit cost is **head-of-line DNS latency**: a newer chain's DNS
phase can wait behind an older group's slow backup prerequisite. The newer
chain's unrelated earlier work can still run. If avoiding that delay is required,
choose readiness-time publication claiming instead; it needs more runtime
arbitration but shares the same serial, replay and failure contracts below.

The user's latest direction resolves the previous topology choice: independent
node counters are no longer a suitable standalone recommendation. Queued-chain
concurrency and generated-primary count are separate requirements, and this
proposal preserves both. A shared counter alone is insufficient: every primary
must attach the same serial to the same content revision.

## What synchronized means

At a successfully converged publication boundary, every participating generated
primary has acknowledged the same logical zone content and effective serial.
Equal committed serials identify equal logical contents within the supported
history. During fan-out, some primaries may still serve the preceding revision;
simultaneous cross-machine reload is not promised. A secondary switching to a
lagging primary must not replace its newer version with that older revision.

A group releases its successor only after its complete mutation/reload member
set succeeds. An unavailable primary can therefore delay publication progress.
A failed or uncertain group remains blocked for reconciliation; it is not called
converged because another primary or the parent chain reports success. These are
safety and convergence guarantees, not atomic multi-server availability.

## Evidence and prior fix

Accepted bounded investigations:

- [API mutation inventory and A2 history](api-investigation.md), `implementer0`.
- [Node persistence/recovery](node-investigation.md), `implementer1`.
- [Scheduler/authentication feasibility B2](multi-primary-feasibility.md), `implementer1`.
- [Verification fixtures and commands](verification-plan.md), `implementer2`.
- [Recovered incident and scope](plan.md).

All source references here use the fixed SHA above. The only change since the
incident's inspected `e1ec33c7090c4d1cb94c0955f945c41a62604e87` is WebUI
lock/package metadata; relevant DNS code and guidance are unchanged.

The earlier fix was
[`36e3c2dad8f1b8b7a286b844d6c46b9d5414f014`](https://github.com/vpsfreecz/vpsadmin/commit/36e3c2dad8f1b8b7a286b844d6c46b9d5414f014),
“api: fix race when incrementing DNS zone serial” (2025-05-22). It rereads the
incremented DB value and passes it explicitly to all five record/PTR chains,
correcting stale Ruby-instance allocation. It did not change node execution
order: correctly captured 74 and 75 can still arrive as 75 followed by 74.

| Source at the fixed SHA | Consequence |
| --- | --- |
| `api/models/transaction_chains/dns_zone/unset_reverse_record.rb:35-53`; `api/models/transactions/dns_server_zone/delete_records.rb:7-24` | Serial and delta are prepared before asynchronous DNS execution. |
| `libnodectld/lib/nodectld/dns_server_zone.rb:35-69,77-147` | Supplied serial overrides JSON; individual record changes rewrite whole JSON and zone files. Batch a group's content mutation and protect load through persistence. |
| `api/spec/models/transaction_chains/dns_zone/create_record_spec.rb:12-55`; `api/models/dns_server_zone.rb:45-77` | Multiple generated primaries are supported; secondaries can select different primary sources. |
| `api/models/transaction_chain.rb:138-164,383-400` | Nested chains flatten into the parent; group boundaries cannot be inferred from a nested chain's completion. |
| `libnodectld/lib/nodectld/daemon.rb:213-274` | Ordinary eligibility has one predecessor; rollback traversal assumes chain-local edges. Never repurpose `depends_on_id` as a cross-chain DNS fence. |
| `libnodectld/lib/nodectld/command.rb:137-164,244-255` | Rollback overwrites command result state; skipped commands can be `done=1,status=0`. A durable publication outcome is needed. |
| `libnodectld/lib/nodectld/command.rb:505-575`; `commands/dns_server/reload.rb:14-16` | Exec failure normally invokes immediate local undo, while Reload rollback is a no-op. Grouped DNS requires explicit failure and inverse-publication hooks. |

Scope covers all generated-zone record/PTR deltas, SOA/NS/settings changes,
server membership and lifecycle restoration, not just PTR deletion. External
zones and transfer-based secondaries remain BIND-owned. Same-record conflict
resolution and arbitrary stale whole-snapshot freshness are not established
merely by serial ordering; preserve intended deltas and existing authorization,
and reject unsafe lifecycle replacement until its ownership is established.

## Two scheduling choices

| Choice | Exact ordering and tradeoff |
| --- | --- |
| **Construction order — recommended minimum** | Append each per-zone group to a durable predecessor/tail within ordinary atomic chain preparation. Eligibility is the existing chain prerequisite AND that group's DNS gate. Later chains remain queued, but their DNS tails wait for earlier reserved groups, including groups delayed by backups. Ordering is explicit before dispatch; no readiness race chooses a winner. |
| **Readiness-time claim — lower DNS latency, more runtime logic** | Prepare signed group membership without fixing the predecessor. Once its ordinary prerequisite is ready, a short serialized claim selects the next group, predecessor and common serial. Busy groups are deferred before worker dispatch. Later-ready/earlier-created groups may publish after newer chains. Requires durable active ownership, claim/cancel races and scheduling fairness; it does not remove replay, membership or failure state. |

Both choices use the common publication contract below. Neither blocks API
admission for the parent chain's lifetime. Construction order is the smallest
sound starting point if its latency is acceptable; readiness-time claiming is
an explicit alternative, not a silent promise of the recommended option.

For the exact incident, construction order holds the newer 75 group until the
older 74 group is eligible and finishes: all primaries publish 74, then 75.
With readiness ordering, the 75 group may finish first; the delayed candidate
74 group then publishes 76 **on every primary**, retaining both deletions.
The scalar example is 73 / candidate 75 / candidate 74 → 75 / 76, allocated
once per publication, not separately on each node.

## Minimal common publication contract

### Reuse and additions

Reuse atomic API chain preparation, original signed command bytes, existing
mutation/reload handlers and transaction rows, node DB transactions, and normal
queued execution. Keep original `depends_on_id` edges unchanged. Add a separate
DNS eligibility predicate before bounded selection/dispatch; filtering only
after LIMIT or waiting in a NoOp/worker can starve the work that releases a gate.
No readiness-time signing service or general distributed transaction engine is
proposed.

The additional durable information is bounded: a per-zone ordering tail/current
common serial; publication identity, direction, predecessor, immutable member
and target authorization, assigned effective serial, and an outcome distinguishing
unstarted, active, completed, canceled-unstarted and blocked. Exact table/column
names are implementation decisions. Retain a completed forward outcome even
when its original command rows later become rollback results.

Use existing exact member rows as active acknowledgment evidence where safe:
all required mutation and reload members must have the expected direction and
successful status. `done=1` alone and a successful final reload are insufficient.
Record group completion atomically with final result handling. Existing on-save
hooks run only for forward success; add a direction-aware finalization boundary
for inverse publications. Do not duplicate every command flag in a new subsystem
when its authoritative row already supplies the needed evidence.

### One serial and content version

Allocate the common serial exactly once when the group obtains permission to
publish, then persist it before node effects. Let `L` be the last common serial,
`M = 2^32`, and `C` a valid supplied candidate. Use `C` only when
`0 < ((C - L) mod M) < 2^31`; otherwise use `(L + 1) mod M`. Missing candidate
also selects the successor; reject malformed/out-of-range values before effects.
Use zero at wrap. Equal, stale and half-range candidates do not discard deltas.
`max(current,incoming)` would reuse a serial for changed content and is wrong.

Every target must use the same assigned serial for the same publication.
A node with incompatible predecessor state blocks rather than silently choosing
a different serial. Retrying a committed publication is not a new content
publication and must not consume another serial. A new inverse or later change
gets a new group and advancing common serial. RFC 1982 requires participating
history to remain within half the serial space; arbitrary divergent backups
cannot be repaired by ordinary numeric comparison.

Each primary starts from an established equal logical baseline and applies the
same authorized logical delta in group order. Persist a node receipt atomically
with its canonical zone JSON: publication/direction identity, effective serial,
and content identity. A canonical logical-content digest can verify predecessor
and result consistency; define it over zone data, excluding target-specific
transfer configuration. The exact receipt/digest format is a bounded implementation
gate, not a second zone database. Validate before publication so an incompatible
local baseline cannot publish different records under the assigned serial.

On replay of the current committed group, regenerate/reload that same committed
version without reapplying the delta. Before its first commit, apply the delta
only to the expected predecessor. An older replay must never overwrite a newer
committed version; resolve it from durable completion evidence or block. These
rules close the crash-before-DB-ack gap that a shared counter alone leaves open.

`DnsZone.serial` can remain a request-time candidate, while the new publication
state owns the effective common serial and `DnsServerZone.serial` reports BIND's
observed value. Do not feed asynchronous status back into the allocator. If the
request counter remains, fix its unsigned-32-bit overflow atomically as well
(`api/models/dns_zone.rb:88-93`, `api/db/schema.rb:392`); node wrap handling alone
does not fix API construction at the maximum. Document these distinct meanings.

### Rollback and partial fan-out

A complete publication can release its successor before its parent finishes.
If that parent later rolls back, append a new ordered inverse group using the
authorized inverse delta, the current common predecessor and a newer common
serial. Restore affected IDs while retaining unrelated changes, then reload all
targets and acknowledge the inverse. Never restore the original serial.

On parent failure, first cancel only its **provably unstarted** forward groups,
serialized with claim/allocation and direction change. Otherwise a parent that
finished G1 but never reached later reserved G2 could append inverse(G1) behind
G2 and wait forever: the rollbacking parent can no longer execute G2 forward.
Claimed, partially applied or uncertain groups are not clean cancellations.

Grouped DNS failures must intercept the generic immediate local rollback and
subsequent chain rollback. After partial/uncertain fan-out, mark the publication
blocked and preserve its serial, receipts and authorization; do not undo one
primary independently, reuse the forward serial for inverse content, or release
later groups. An inverse failure likewise stays blocked. Existing keep-going,
fatal closure or skipped-follower statuses do not establish publication success.

The minimal policy is **fail-stop with explicit reconciliation**, not automatic
multi-server compensation. Recovery determines each target's committed/served
version, resumes the same authorized forward publication where valid or prepares
an authorized newer common compensation, and verifies convergence before release.
The remaining parent rollback then uses ordered inverse publications. An unknown
effect is never resolved by deleting a gate or marking its predecessor done.

### Local persistence and restart

Keep the existing per-node canonical JSON, extended with the publication receipt,
and retain a deleted/tombstone witness across destroy/restore. Batch a group's
record changes into one content commit. A shared local operation mutex must
cover load, mutation and persistence across forward and rollback queues; the
single forward DNS worker is insufficient. This is local execution exclusion,
not ownership of a zone through a long parent chain.

Render before committing; replace canonical JSON first, then the derived zone
file. After a process crash between them, reconcile that committed JSON/receipt
to its derived file and reload the same group/serial. After reload but before DB
ack, the receipt allows replay acknowledgment without another content version.
Startup/re-entry honors disabled/tombstoned state and must not reactivate a zone
whose config removal was interrupted. A create interrupted before config-map
insertion can finish through its authorized replay.

Destroy/undo and configured path/type changes must preserve group/serial identity;
missing/corrupt witnesses and restoring older backups require explicit baseline
reconciliation, not initialization from an old API candidate. Lifecycle snapshots
need exclusive ownership and validated baseline before replacement. A new primary
must be seeded from the current common version before joining the frozen target
set; membership changes themselves use the publication ordering boundary.

These are daemon/process-restart guarantees assuming committed renames survive.
The pinned libosctl helper lacks file/directory fsync, so automatic host-power-loss
safety is not claimed. After state loss or manual edits, block publication and
reconcile intended content and surviving serial history; reinitialize replicas
in a controlled way if no common RFC-valid successor can be established. No
production repair is requested here: the original incident is already recovered.

## Authentication, migration and mixed versions

A shared DB row is not an independent signature for a newly chosen serial.
Use a prepare-time **signed immutable publication manifest** binding group/zone,
exact original input digests and transaction/target identities, authorized
forward/inverse intent, and explicit delegation of serial allocation to the
trusted DB publication mechanism. Keep original signed input bytes unchanged.
Verify manifest membership, direction and allocated group before effects.
Require the promised signature explicitly; the current generic verifier permits
missing signatures. The runtime serial is authorized by delegation under the
stated DB trust model, not individually signed by a new runtime signing service.

Retain publication authorization independently of original transaction signature
columns: `command.rb:219-226` clears those even on fatal parent closure. Do not
identify groups by a shared serial, parent ID or zone name alone. Nested groups
and inverse work need their explicit identity.

Old pending commands lack this authorization/group mapping. The smallest upgrade
route is an explicit mutation-admission freeze, drain/resolve legacy chains,
reconcile equal primary baselines, install schema and all capable executors, then
enable grouped generation and resume admission. This is a one-time migration
window, not normal per-chain locking. Old execution during the drain still has
the old defect; validate/reconcile convergence before enabling the guarantee.
If waiting for long legacy chains is unacceptable, a separately implemented
adoption path can authorize exact existing bytes/member mappings in a new signed
manifest. Do not silently regroup by candidate serial or rewrite old signatures.

New grouped work must not reach an old daemon that can ignore the gate. Use a
capability gate/new command handle or equivalent explicit refusal, deployed before
enabling grouped preparation. Mixed versions may read unaffected state, but no
unfixed executor may write participating zones under the new guarantee. Software
downgrade requires quiescing publication and retaining compatible executor/schema
and recovery records; old-daemon readability is not semantic safety. Define the
new DB migration and retention/rollback path before implementation release.

No exported API change is inherently required; inspect the actual implementation
diff before declaring client generation unnecessary. This replaces the earlier
node-only proposal's no-migration/payload-compatibility assumption: the selected
multi-primary route needs shared persisted state and authenticated grouping.

DNSSEC inline signing is a separate served-state verification boundary. Preserve
BIND's signed/journal ownership; raw generated-zone equality alone does not prove
identical served signed serials across independently signing primaries. Validate
existing supported DNSSEC topology/rollover, or document its explicit operational
constraint before claiming that part of synchronized publication. No new DNSSEC
subsystem is proposed.

## Rejected shortcuts

| Approach | Why it does not meet the selected requirements |
| --- | --- |
| Drop stale commands or keep `max(current,incoming)` | Loses requested changes or assigns changed content an equal serial. |
| Independent local successor counters | Stops local regression but retry/order differences can leave primaries with unequal serial/content histories. Earlier single-writer recommendation is superseded. |
| Shared counter without group order/receipt | Does not bind every primary to the same content version or make retries safe. |
| Usual zone lock for the whole parent chain | Blocks admission for shared reverse zones through unrelated slow work; many queued chains are required. |
| Reuse ordinary cross-chain `depends_on_id`, worker count or ID sorting | Loses an ordinary prerequisite or breaks rollback assumptions; eligible-ID sorting cannot order unready older work. |
| Treat any terminal/failed predecessor as complete | Can release successors after skipped, partially applied or unknown effects. |

## Future packages and bounded release gates

No implementation is authorized. Lead acceptance/allocation is required before
these packages start; architect owns only this design, implementers own application
edits. Keep overlapping schema/command hooks and Git mutation windows sequenced.

| Package / proposed owner | Deliverable and files | Dependencies, acceptance and evidence |
| --- | --- | --- |
| D3 follow-through / `architect0` | Settle group boundary/combined-graph proof, manifest/receipt contract, cancellation/finalization hooks and migration activation; update this brief. | Use accepted B2, no renewed incident investigation. Exact table names are not a product decision; construction latency versus readiness remains the meaningful scheduling choice. |
| API/group preparation / `implementer0` | DNS chain builders and transaction definitions, publication models/migration/core schema, signer/manifest path, API specs and applicable capability gate. | Settled shared contract. Many same-zone chains admitted, stable ordered members, atomic tail/unsigned allocation, signed membership and no ordinary dependency rewrite. Supply exact heads, migration provenance and focused checks. |
| Node scheduling/replay/failure / `implementer1` | `libnodectld` daemon eligibility, DB/result hooks, command failure boundaries, DNS handlers, zone/config persistence and specs. | Same contract and API identity fixture. Prove common serial, receipt-bound replay, both-direction acknowledgments, blocked partial fan-out and canceled-unstarted handling. Own recovery docs with this behavior. |
| Replication acceptance / `implementer2` | DNS VM fixture/suite, test registration and CI selection where affected. | Two real generated primaries plus a real secondary. Force reordered readiness, node retry/partial failure and primary switching; assert serials and complete records. Fixture work can be independent once protocol fixtures are fixed. |

Remaining implementation proof gates: acyclicity of ordinary plus publication
edges (including multi-zone/nested parents); exact mutation/reload membership;
atomic claim/cancel and parent-direction change; node receipt/content identity;
group-aware failure/inverse finalization; capability/manifest retention and legacy
drain/adoption; lifecycle bootstrap/path continuity; DNSSEC served-state behavior.
These are bounded integration questions, not authority to implement a general
transaction framework. Stop proposal work here; the mechanism and latency tradeoff
are concrete enough for the user to select the next step.

Maintained behavior/serial explanations belong in a linked `docs/dns-serials.md`;
reusable migration/recovery instructions belong in the project's operations docs.
Keep rollout-specific revisions/results in this session. Completed implementation,
including docs, follows ordinary commits, quick checks, independent final review
and then longer verification; proposal-only evidence does not trigger that review.

## Acceptance and verification plan

Reuse the fixture/command knowledge in [verification-plan.md](verification-plan.md)
and B2's scheduler cases. Its earlier node-local scheduling/numeric expectations
are superseded by this D3 contract; do not accept a one-primary test as sufficient.
No tests have been run for any proposal stage.

- Admit older and newer chains concurrently for the same reverse zone. Hold the
  older group's ordinary prerequisite unready. Under construction ordering, prove
  newer non-DNS work can proceed but its DNS group cannot publish; release the
  older group and verify common 74 then 75 on both primaries and the real secondary.
  Both deletions and an unrelated sentinel must be correct, not merely equal SOAs.
- Test common allocator 73 / candidates 75 then 74 → 75 / 76, wrap through zero,
  equal/half-range/invalid candidates and API maximum. If readiness ordering is
  selected, exercise that literal publication inversion across all three servers.
- Crash one primary after JSON, zone-file or reload but before DB result. Replay
  must use the same group/serial/content while the other primary does not bump.
  Switch the secondary's source between primaries and compare authoritative data.
- Fail after only one primary has applied a group. Assert blocked publication,
  no automatic local inverse, no successor release, and explicit recovery to a
  common authorized version. Exercise a later parent rollback as a new group,
  fresh common serial and reloads, preserving unrelated record changes.
- Cover skipped `done=1,status=0` members, keep-going failures, forward-completion
  persistence after inverse row updates, canceled-unstarted G2 before inverse G1,
  simultaneous claim/cancel, multi-zone graph ordering and both worker directions.
- Verify signed manifest tampering/missing signature/member substitution, legacy
  drain or separately authorized adoption, old-node refusal, tombstone/recreate,
  baseline loss and DNSSEC cases within the stated support boundary.

Quick checks use existing Nix API/libnodectld shells, focused real-file and
signed-command specs, scheduler/result-hook cases and component RuboCop; tests
must cover actual boundaries, not only spies or helper arithmetic. API model and
supervisor specs use existing foundation-topic coverage; assess actual declarations
before any generated-client work. Add/update CI selection only where files/tests
require it.

After completed implementation commits, quick checks and independent review,
run the focused real multi-primary/secondary VM cases and existing relevant DNS
lifecycle regressions under the monitor workflow. Report exact heads, migration
and dependency evidence, commands/results and remaining limits. Passing `rndc`,
chain success, injected transfer logs or equal serials without content comparison
is insufficient. No merge, deployment or session lifecycle action is implied.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-vpsadmin-dns-serial-ordering/>
