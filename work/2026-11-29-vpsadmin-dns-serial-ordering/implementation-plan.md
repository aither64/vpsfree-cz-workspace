# Implementation plan: supervisor DNS readiness grants

P1, architect0. User selected the design and requested this plan; **application
implementation, tests/builds, production changes, application commits, merge and deployment
are not authorized**. Lead owns package release/acceptance and tracking.
Current brief: [design.md](design.md). Base inspected:
`8df386afd5c32d8c03589fa4bd60f77509780a90`. A4 confirms its sole change from
`426c87c` is unrelated WebUI backup-cleanup work; A3/B3 DNS/RPC seams remain valid.

## 1. Fixed contract and executable sequence

1. API prepares contiguous primary-member Publish commands for one logical change,
   sharing a UUID, roster and signed forward/inverse intent, with **no serial**.
2. A nodectld background coordinator verifies ordinary eligibility and signed input,
   then asks supervisor for a grant before reserving a worker. Busy means pending.
3. Supervisor locks durable parent/zone state, allocates one common serial once,
   commits the grant, and replies. All primaries/retries use that grant.
4. Publish batches records, commits canonical JSON plus receipt, renders/reloads
   and verifies authoritative serving. Result and directional ACK commit together.
5. Supervisor releases only after all target ACKs agree. An inverse is a distinct
   readiness grant; partial failure retains ownership and an exact resume cursor.

Many queued parents and multiple generated primaries remain supported. At most one
active/blocked publication per zone **and per parent**; release before that parent
claims another group/zone. Enforce contiguous members/no cross-group append_to.
Nested chains use their flattened parent. Unready changes reserve nothing, so no
construction tail/predecessor, global reservation row or up-front inverse batch.
No chain-lifetime DNS admission lock and no new generic transaction/message engine.

## 2. Settled protocol and durable state

Signed Publish parameters: protocol1, policy `supervisor-publication-v1`, shared
`change_id` UUID, canonical zone/API ID, member index, complete sorted target list
`[{dns_server_zone_id,node_id}]`, and full forward/inverse operation objects.
Existing signing also binds parent/dependency/handle/node/reversibility. Require
non-null valid signatures and member/roster consistency; forbid keep-going or
irreversible Publish. Use a new mutually configured handle, never a legacy fallback.

RPC `dns_publication_acquire(change_id,direction,transaction_id,zone)` resolves
canonical prepared metadata and authenticates the member through supervisor's
`@node`, not a request node ID. Check actual chain direction/prerequisite. The
first eligible member may acquire; do not wait for all sequential members.
Replies: granted `{publication_id,serial,base_publication_id,base_digest,direction}`,
completed retained result, or pending `{retry_after_ms:1000}`. Reject identity reuse
with changed facts. No `retry:true`, held-open handler or correlation-ID dedup.

Use two new tables, following existing ID/time conventions:

| State / owning writer | Required fields and constraints |
| --- | --- |
| `dns_zone_publication_states` / supervisor | Unique canonical `zone_name`; nullable current `dns_zone_id`; unsigned `last_serial`; `committed_id`, `content_digest`, `active_id`, initialized flag/timestamps. Retain through deletion; no cascade erasing history. |
| `dns_publications` / supervisor; node records blocked effects | Unique `(change_id,direction)`; zone-state/parent IDs, roster/operation digest, member count, immutable serial/base ID/base digest, result digest, state active/complete/blocked, blocked transaction cursor/timestamps. Completed forward facts survive inverse row updates. |
| Existing transaction/parent rows / API + node | Transactions: change UUID/member index, unique pair, directional ACK publication ID/digest/time. Parent: active publication pointer. Preserve grouped input/signatures while referenced or recoverable. |

No publication row/zone reservation is created merely because a chain is queued.
Under short transactions lock parent then relevant zone consistently. Reconcile
its active publication from durable ACKs before considering another acquisition.
If another owner remains active/blocked, return pending. Otherwise persist the new
publication and both active pointers, assigning `(last_serial+1) mod 2^32` once.
Initialize a genuinely new zone at1; bootstrap existing equal histories explicitly.
Use zero at wrap and retain RFC1982 half-space limits. Stop API request-time serial
increments for grouped paths; mirror the shared allocator into public DnsZone.serial
in the same DB transaction. Observed DnsServerZone.serial remains monitoring data.

`dns_publication_ack(publication_id,transaction_id,serial,content_digest)` is a
wake-up/check request: supervisor trusts the already committed member result/ACK,
not the message alone. Atomically complete and clear both owner pointers only
when every required member has a successful directional result and matching ACK.
Skipped done=1/status=0 is not success. Reconcile/resend from committed ACK rows on
restart and during acquire, so lost ACK messages need no separate outbox service.

## 3. Node execution, inverse and recovery

A managed background coordinator owns a separate RpcClient; it fairly revisits
pending ordinary-eligible members and ACKs, independently of the transaction-table
change shortcut. Connection recovery may wait there, never in daemon main dispatch,
a DNS worker, or while holding zone/DB locks. Cache hints are disposable; durable
grant/ordinary eligibility is rechecked before effects. A race defers without
saving a terminal command result or consuming a serial. Late replies grant no
permission once durable ownership has changed.

Publish uses one local DNS-operation mutex across load/batched mutation/persistence
and both execution directions. Verify expected base or matching current receipt;
render/validate before replacing JSON, then derived zone/config. Receipt binds
change/direction/publication/base/serial/content digest. Establish/compare canonical
logical RR content digest before publication, excluding target-specific config.
A matching receipt regenerates/verifies the same version without reapplying or
incrementing; incompatible/missing/newer state blocks.

Success requires valid file commit, appropriate rndc reload and bounded local
authoritative confirmation: SOA equals assigned serial and affected RRsets match,
including deletion absence; full snapshots check old/new RRset union, settings
check SOA/NS. Default verification deadline30s, poll200ms with bounded queries.
Disabled/deleted zones verify non-serving configuration instead. A reload exit
alone is insufficient. Release the worker's mutex in ensure; daemon subsequently
commits result+ACK atomically. Supervisor holds the publication until all ACKs.

Generic local undo/hard-kill recovery must not mutate a partly published group.
Record blocked publication/cursor and fatal parent while retaining locks, signatures,
serial and receipt; do not run confirmations or normal close logic. Other ungranted
changes of the parent remain intact for possible forward resume. No timeout lease
expires ownership; no successor bypasses an unknown effect.

On ordinary parent rollback, the first eligible reverse member requests
`(original_change_id,inverse)` using the signed inverse intent, same roster and a
fresh common serial. Reuse original reverse traversal/member rows; no pre-reservation
batch. A forward-completed fact is immutable even when inverse ACKs replace member
results. Unstarted forward changes have no grants to cancel; parent direction makes
them ineligible. One-active-parent plus contiguous inverse members preserves the
same no-hold-and-wait argument across several zones.

Extend existing remote chain handling with `dns-resume` for exactly the blocked
publication/member. Validate retained identity/ownership, signatures and original
direction; reactivate without resetting serial/base, successful ACKs or done/status.
An explicit retry-selection branch uses the durable cursor and excludes ordinary
candidates for that parent until successful retry ACK clears it atomically. This
covers the first inverse member with no rolled-back successor. Generic retry/resolve
must refuse nonterminal grouped work. Incompatible receipt/state requires explicit
operator reconciliation, not force-unlock or automatic distributed compensation.

## 4. Packages, files, dependencies and acceptance

Owners are the retained team; allocation starts only after separate implementation
authorization and lead release. No work is assigned to implementer3 solely for use
of capacity. Architect maintains the selected brief; peers clarify current-package
contracts directly with saved addresses/stable IDs, escalating material changes.

| Package / owner | Files and deliverable | Release dependency / acceptance evidence |
| --- | --- | --- |
| A — API, schema, supervisor / implementer0 | One migration/core schema; new `api/models/dns_publication.rb`, `dns_zone_publication_state.rb`; Transaction/TransactionChain grouping helper; `api/models/transactions/dns_server_zone/publish.rb`; supervisor `node/rpc.rb` allowlist/service; capability/API bootstrap controls and specs. | This protocol is settled; own schema/enums and shared contract fixtures. Prove atomic duplicate grants across supervisors, sender/member checks, pending response, no serial in signed inputs, ACK reconciliation and preserved signatures. Supply exact head, migration provenance, command/results. |
| B — node/coordinator/recovery / implementer1 | `libnodectld/.../{daemon,command,rpc_client,dns_server_zone,dns_config}.rb`, `utils/dns.rb`; new publication coordinator/Publish handler; `remote_commands/chain.rb`, nodectl args, capability reporting and specs. | A's protocol/schema fixture available; disjoint code preparation can proceed after release. Prove predispatch deferral, receipt-bound replay, served checks, directional result/ACK, blocked failure and exact resume. Never implement its own serial allocator or readiness queue in workers. |
| C — real replication / implementer2 | Existing DNS machine fixture and `tests/suite/dns/`; test registration and CI selection only where affected. | Shared signed fixture and operation semantics fixed; fixture work independent of A/B source. Two generated primaries plus real secondary; prove reversed readiness, retry and source switching with serial **and** content equality. |
| D — supported docs/recovery / implementer1 after B, API facts from implementer0 | `docs/dns-serials.md`, docs index/transactions, operations upgrade/recovery pages; generic purge/retention safeguards in owning files. | Describe observed/request/allocated semantics, RPC outage and blocked recovery, legacy transition and limits; reconcile with final tests. Lead retains final user-facing wording and review-packet acceptance. |

A owns replacing **all** generated-zone mutation loops: record create/update/delete,
PTR set/unset; zone update/create_user/destroy_user; server-zone create/destroy;
zone-transfer create/destroy and sibling add/remove-server updates. B provides the
matching batched operation variants: records, attributes/NS/server deltas, install,
disable/remove and restoration. Preserve business confirmations and unrelated IDs.
External-source/internal-secondary files remain transfer-owned. No legacy generated
write path may bypass grants after activation. A prepared full snapshot must match
the expected current baseline or use explicit controlled bootstrap; a newer serial
must not conceal stale replacement. Include these paths in A/B acceptance inventory.

Sequence shared changes: A lands schema/protocol fixtures first; B consumes them.
A owns migration/schema/API/spec-topic files; B owns libnodectld/nodectl/docs; C owns
VM suite/registration/CI selection. Lead schedules brief exclusive Git/index/rebase
windows; disjoint edits/checks proceed concurrently. Coordinate any common package
metadata/hook update once after source owners finish; preserve repository hooks and
unrelated work. No release depends on optional new subsystems.

## 5. Verification sequence and stopping conditions

Future commands only; enter existing API/libnodectld Nix shells. Use focused RSpec
for new publication/RPC/coordinator specs and existing DNS chain, command, zone,
remote-chain and status specs; run component RuboCop. API fixtures cover both full
and core plugin modes and exact-once existing foundation/DNS topics. Reassess actual
API declarations; internal behavior alone does not require client regeneration.

Required quick cases: duplicate/lost-reply grant; concurrent supervisors; tampered
or missing signed membership; pending without worker starvation; independent
repoll after table-scan shortcut; commit-before-ACK replay; stale reply; all-member
ACK release; inverse identity; blocked cursor for forward/first inverse; serial
wrap/zero; topology/snapshot/disable/delete and restart with retained tombstones.

After intended commits and quick checks pass: complete whole-history/migration
inventory, required independent final review, then focused longer VM verification
under the monitor workflow. C's key case starts at common73: older A waits on
backups, newer-ready B gets74 on P1/P2, then A gets75 on both. Verify both deltas
and sentinel on both primaries and real secondary; switch the secondary's source.
Add crash/reply loss, partial fan-out, broker/supervisor outage, resume and later
inverse76. Existing config/log-injection tests do not prove actual transfer.
Do not broaden to full suites without changed scope/failures justifying it.

## 6. Prepared rollout, recovery and handoff

No deployment or integration is authorized. Future sequence: prepare artifacts and
recovery backups; one-time DNS mutation freeze; drain/resolve legacy signed work;
apply schema and upgrade supervisor then every node with protocol capability;
bootstrap equal serial/content baselines; enable grouped API producers; unfreeze
and verify real primary/secondary convergence. Exact migration/activation ordering
and claims follow workspace/repository deployment procedures at execution time.
Unknown/old executors must refuse new Publish and never fall back. No legacy
adoption service or in-place signature rewrite is planned. API serial response
meaning changes to shared allocation; record declaration-neutral assessment.

Retain schema, signatures, publication facts, receipts and tombstones for recovery.
Quiesce before software downgrade; old writers cannot safely resume against new
history. Process restart reconstructs grants/ACKs/receipts. Power-loss durability
is not claimed by current rename-without-fsync. Independently signing DNSSEC zones
must pass actual served-serial verification; raw equality does not establish that
contract. Missing/divergent state is an explicit recovery stop.

Lead acceptance requires exact heads, file/path coverage, migrations/retention,
quick/review/VM evidence, durable docs and stated limits. Current plan is ready for
that review; no application work has run. Preserve the session open for user takeover.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-vpsadmin-dns-serial-ordering/>
