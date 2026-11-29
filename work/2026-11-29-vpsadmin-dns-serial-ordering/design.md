# Selected design: supervisor readiness grants

The user selected this approach and requested an implementation plan. **Application
implementation, tests/builds, deployment and integration are not authorized.**
The executable package plan is [implementation-plan.md](implementation-plan.md).
Design owner: architect0; lead accepts package release and implementation results.

Inspected source: vpsAdmin `8df386afd5c32d8c03589fa4bd60f77509780a90`.
Implementer0's A4 checked the full interval from the earlier
`426c87cabd524bb37f37d9f2aa80b1eb35fcd601`: the sole commit changes WebUI
backup-cleanup documentation/form/test/translation files. No DNS, transaction,
supervisor, node, or applicable guidance changed. Accepted A3/B3 source references
remain valid. No new production inspection was performed.

## Fixed contract

- Many chains may remain queued on a shared forward/reverse zone. Multiple
  generated primaries remain supported; no chain-lifetime DNS admission lock.
- API-signed Publish commands share one logical `change_id`, complete target
  roster, member index and forward/inverse operations. They contain **no serial**.
- At the first member's ordinary DNS readiness, supervisor grants a durable
  publication keyed by `(change_id, direction)`, assigning the next unsigned
  RFC 1982 serial once. Every primary and retry uses that same serial.
- There is at most one active or blocked publication per zone and per parent.
  All primary members are contiguous in the parent; no cross-group branching.
  A parent releases its active publication before acquiring another group/zone.
- Grant/ACK RPC uses existing RabbitMQ request/reply. Busy returns pending promptly;
  durable DB state supplies idempotency despite duplicates, lost replies and
  supervisor restart. No RPC correlation ID or in-memory map is publication identity.
- Nodes request grants in a managed background coordinator before reserving a DNS
  worker. Neither the main loop nor a scarce worker waits on RPC or a busy zone.
- Publish commits a batched delta plus local receipt, regenerates/reloads, and
  verifies authoritative serving. Existing transaction rows receive directional
  ACKs atomically with results; supervisor releases only after all members agree.
- Forward retry reuses its committed version. A later rollback requests a separate
  inverse grant and newer common serial when ready. Partial/unknown effects retain
  blocked ownership and the exact resume cursor; generic local undo is suppressed.

This is the selected **readiness-time** design. There are no construction-order
head/tail/predecessor reservations, no global reservation singleton, no batch-rank
ordering and no up-front parent inverse batch. An older unready backup chain owns
nothing and cannot prevent a newer ready DNS group acquiring a grant. An active
failed/unavailable primary can still block its zone until recovery.

## Boundaries and current decisions

Keep two durable concepts/tables: per-zone allocation/active/converged state and
per-publication identity/result. Reuse transaction member/ACK columns, parent
active-owner pointer and canonical JSON receipts. Existing signed parameters carry
authorization; no separate manifest, runtime signer or legacy-adoption service.

Equal committed serials identify equal logical zone content at converged publication
boundaries. Temporary fan-out lag is allowed; simultaneous multi-server reload is
not promised. A receipt binds replay to the same group/base/serial/content and must
never overwrite a newer version. Missing/divergent baseline requires reconciliation.
Topology/lifecycle snapshot operations must validate their baseline instead of
using a newer serial to conceal stale content.

Process restart is covered by retained grants, ACKs and JSON receipts. Host power
loss is outside the current rename-without-fsync guarantee. BIND's independent
DNSSEC signing is a served-state verification boundary; do not claim signed serial
convergence from raw-file equality or silently bypass verification.

Chosen rollout: one-time DNS mutation freeze, legacy drain/resolution, equal-baseline
bootstrap, migration and all-executor capability verification before grouped
producers are enabled. No mixed old executor may generate these zones under the
new guarantee. Detailed ordering, recovery and tests are in the package plan.

## Evidence and retained alternatives

- [Selected approach assessment](supervisor-alternative.md) and [A3 RPC seams](supervisor-feasibility.md).
- [B3 node/transaction seams](implementation-feasibility.md), [B2 constraints](multi-primary-feasibility.md).
- [API/path inventory and history](api-investigation.md), [node recovery](node-investigation.md).
- [Earlier verification fixture inventory](verification-plan.md); selected expectations are in the implementation plan.
- [Historical D4 construction-order blueprint](design-construction-order.md), retained as a comparison, not current package instructions.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-vpsadmin-dns-serial-ordering/>
