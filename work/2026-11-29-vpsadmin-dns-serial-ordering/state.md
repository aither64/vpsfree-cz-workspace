---
lifecycle: active
---

# DNS publication implementation blueprint

Phase: D4 concrete proposal delivered for user review/takeover. No application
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

## Current recommendation

Read [design.md](design.md) D4. Add one signed Publish command per generated
primary and one construction-ordered publication group per logical zone change.
Use three new tables plus fields on existing transaction rows: reservation batch
order, canonical zone head/tail/common version, and publications/member results.
No separate manifest/runtime signer/ACK table. Ordinary depends_on remains intact;
add the zone-head predicate before scheduler LIMIT and recheck at execution.

Allocate one effective serial per group, persist it before effects, reuse it on
all primaries/retries, and advance head only after all typed ACKs. Publish batches
mutation plus reload and bounded authoritative served-state confirmation. Canonical
JSON stores receipt/content digest so a crash replay restores the same version.
A later parent rollback reserves fresh inverse groups/common successor serials.
Partial fan-out blocks with a durable failed-member cursor; dns-resume retries
that exact member/direction without resetting successful members.

Many parent chains remain queued. No usual chain-lifetime zone admission lock.
Construction ordering can delay a newer DNS tail behind older non-DNS work;
readiness-time arbitration is outside this selected first implementation. The
blueprint proposes this tradeoff; lead coverage acceptance is not user acceptance
or implementation approval. Transient fan-out lag is explicit; converged common
serial/content and fail-stop successors are the guarantee.

D4 supersedes D3's separate manifest and initial conditional single-writer local
counter. The user explicitly requires generated multi-primary support. DNSSEC
served behavior, lifecycle/topology variants and process-versus-power-loss
boundaries are explicit in D4 and must pass verification before relevant rollout.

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
