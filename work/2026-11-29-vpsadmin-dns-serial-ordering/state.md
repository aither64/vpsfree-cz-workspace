---
lifecycle: active
---

# DNS publication implementation blueprint

Phase: D5 supervisor/RabbitMQ alternative delivered for user review. No application
implementation, production repair, deployment or integration authorized.
Session remains open. The incident was repaired by the user before this work.

## Phase checklist

- [x] Identity, scope, live saved roster and required guidance.
- [x] Fresh source/history investigation and package acceptance.
- [x] Preserve many queued chains and multiple synchronized generated primaries.
- [x] Concrete D4 schema/command/scheduler/recovery blueprint accepted.
- [x] User handoff records reconciled and locally checked.
- Implementation, application checks, independent final change review, deployment
  and usability verification: future work, outside proposal scope.

## Current recommendation / comparison

Read [supervisor-alternative.md](supervisor-alternative.md) D5 first for the user's
latest idea. Yes: existing nodectld RpcClient -> supervisor Node::Rpc can provide
serial-free signed-change readiness grants. API creates one signed logical
change UUID/roster/forward+inverse intent, no serial. Supervisor uses short DB
locks and unique (change,direction) results to grant L+1 exactly once, one active
publication per zone and per parent. All targets/retries reuse it; all-primary
DB result/typed ACK reconciliation releases it. Keep local JSON receipts and
blocked resume; no independent node serial bump or grant lease expiry.

D5 is recommended when avoiding D4's unready-chain/backup head-of-line latency
matters. It removes construction tail/predecessor, global reservation singleton
and up-front inverse batches. Contiguous members/release-before-next-group avoid
multi-zone hold-and-wait. It adds a managed background predispatch grant requester,
independent repoll and supervisor/broker availability dependency. Do not block
the daemon loop/DNS workers or supervisor consumers while awaiting another group.

[design.md](design.md) D4 remains unchanged as the concrete construction-order
alternative. User has asked to consider D5, not authorized implementation. No
choice has been made on the user's behalf. Both preserve many queued chains
and multiple generated primaries; common committed serial/content and explicit
transient lag/failed-primary blocking remain the guarantee.

D5 still needs DB persistence/group IDs/ACKs/receipts despite RabbitMQ transport.
A counter-only RPC fails: a delayed primary could apply A after B. D5 grants
exclusive publication permission until all members finish. Lost reply repeats
the same key; inverse is a new (change,inverse) grant; partial/unknown effects
retain active ownership and original serial until group-aware resume converges.

Lead accepted D5 proposal coverage using A3 and prior B3/D4 evidence. No tests or
production checks run. D5 deployment would require new capability-gated signed
serial-free commands, all executors updated, legacy drain/baseline transition,
plus duplicated-message/restart/broker-outage/multi-primary verification. Existing
DNSSEC and process-versus-power-loss limits remain explicit. Session stays open.

## Packages / evidence / acceptance

| Delivered artifact | Owner | Evidence / status |
| --- | --- | --- |
| [API/history](api-investigation.md) A/A2 | implementer0 | All mutation paths/serial consumers, signed inputs, prior 2025 allocation fix; accepted |
| [Node persistence](node-investigation.md) B | implementer1 | Local writes, rollback queues, restart/rename boundaries; accepted |
| [Fixture/check plan](verification-plan.md) C | implementer2 | Actual test homes/commands; earlier local-only expectations superseded by D4; accepted evidence |
| [Multi-primary feasibility](multi-primary-feasibility.md) B2 | implementer1 | Separate AND gate, signed membership, failure/cancellation constraints; accepted |
| [Implementation seams](implementation-feasibility.md) B3 | implementer1 | Exact helper/query/result/retry seams and signed-Publish simplification; accepted |
| [Implementation blueprint](design.md) D4 | architect0 | Exact schema/states/indexes, signed payload, scheduler/start/ACK, receipt, rollback/resume, graph proof, migration/files/tests; accepted for proposal coverage |

Packages owned disjoint session Markdown files. Acceptance used delivered
reports/files and targeted source samples, stopping at proof: serial/save path;
rollback queue/reload; signing and file-backed fixture; API allocator/settings/
two-primary spec; cross-chain reverse query and forward-only hook; existing append
helper and generic remote retry. Lead did not repeat owner investigations/checks.

Roster kept delegated_4/codex-lb settings. Architect retains design ownership;
implementer0/1/2 completed bounded packages. Implementer3 unassigned, no artificial
fourth task. Reviewer not automatically invoked for routine investigation/design.
No application Git mutation window assigned. Capacity acknowledged before new
packages. Exact package clock totals were not retained and are not summed.

## Source and tracking

Canonical bare vpsAdmin source `repos/vpsadmin.git`, freshly fetched revision
`426c87cabd524bb37f37d9f2aa80b1eb35fcd601`. Difference from incident source
`e1ec33c7090c4d1cb94c0955f945c41a62604e87` is only WebUI dependency metadata.
Prior fix `36e3c2dad8f1b8b7a286b844d6c46b9d5414f014`, 2025-05-22, corrected stale
Ruby-instance allocation, not asynchronous application order.

No application branch/worktree or registered project heads. Portal repositories
list remains empty. Initial tracking `d78b07002`, initial proposal `6915cf0af`,
multi-primary refinement `0e41a260e`; current checkpoint is for concrete D4 user
handoff. Stage only own records under shared tracking lock, preserve unrelated
workspace master/index. No declared workspace hook framework. No shared feature
integration, branch deletion or lifecycle action authorized.

Identity reverified at each substantive continuation: dev-session current and
both environment markers exactly match thread binding. Saved live roster checked
before assigning packages; model/effort/access/provider settings unchanged.
No other-session content retained. Intermittent same-session notification races
were retried with stable IDs where needed; nonblocking A acceptance was retained
in state. No runtime/team repair or reconfiguration performed.

## Validation and next action

Session local links and whitespace checked. No application tests, builds, CI,
production queries or deployments run. Proposed commands/SQL/schema are design,
not executed validation. No claims, guests, temporary services or raw production
artifacts owned. No project docs changed in proposal phase; D4 assigns maintained
behavior/upgrade/recovery docs to implementation.

User reviews concrete blueprint and can then authorize implementation. Do not
infer implementation from this request for specifics. Future work follows
commits/quick checks, mandatory independent final review, then focused 2-primary
+ real-secondary integration under monitor workflow. Keep session active/open;
no archival/deletion/stop requested. Original recovered incident and task history
are in [plan.md](plan.md).

[Stable session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-vpsadmin-dns-serial-ordering/)

## Current user alternative: supervisor-assigned serials over RabbitMQ

User proposes removing serials from transaction payloads, having nodectld request
serials over RabbitMQ from supervisor, which must return one serial to all
primaries for a logical zone change. Evaluate fairly against D4; preserve many
queued chains, generated multi-primary and proposal-only scope. Current insight:
a durable allocation key alone does not order application; readiness-time grant
must also coordinate one active change/zone and retry/ack/failure state.

| Deliverable | Owner | Acceptance | Status |
| --- | --- | --- | --- |
| [A3 supervisor feasibility](supervisor-feasibility.md) | implementer0 | Existing RPC/DB seams, restart/duplicate/security/blocking constraints | Accepted |
| [D5 supervisor alternative](supervisor-alternative.md) | architect0 | Concrete minimal protocol/state, ordering proof, tradeoffs vs D4, recommendation | Accepted |

Capacity and live saved roster reverified; no team/provider changes. D4 remains
comparison blueprint, no rewrite requested yet. No app edits/checks/production.

A3 accepted from artifact/report and targeted RPC/client sample. Existing transport
supports this extension; durable DB logical-change idempotency is mandatory
because request ACK precedes reply and reply queues/correlation are transient.
Supervisor has multiple processes, so atomicity uses DB row locks/unique keys,
not Ruby actor order. Request outside worker/main loop; busy normal response,
bounded background re-poll. All-member-ready barrier would deadlock sequential
primary member dependencies. D5 synthesis pending, no more research needed.

D5 complete artifact readback accepted; A3 accepted through targeted current
RPC ACK-before-reply/client-retry samples. Local links/whitespace checked and
revised handoff checkpoint prepared. No further investigation needed to answer
this alternative question; concrete implementation still requires authorization.
