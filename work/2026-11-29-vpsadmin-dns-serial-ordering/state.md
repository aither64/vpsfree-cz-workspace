---
lifecycle: active
---

# Supervisor DNS readiness grants — implementation plan

Phase: requested implementation plan delivered for user review/takeover.
The user selected supervisor/RabbitMQ readiness grants and asked for a plan.
Application implementation/checks/builds, production actions, integration and
deployment remain unauthorized. Original incident was repaired by the user.
Session stays open; no lifecycle action requested.

## Phase checklist

- [x] Verify identity, saved roster/access/settings and required guidance.
- [x] Investigate source/history, RPC feasibility and multi-primary constraints.
- [x] Select supervisor readiness grants per user direction.
- [x] Write selected design and concrete staged implementation plan.
- [x] Lead coverage acceptance and handoff/link/whitespace checks.
- Implementation, quick checks, independent final change review, longer tests,
  deployment and usability verification: future phases, not started.

## Read first / selected plan

- [implementation-plan.md](implementation-plan.md): authoritative executable
  package sequence, files/owners/dependencies/acceptance/checks/rollout/recovery.
- [design.md](design.md): selected brief and invariants.
- [supervisor-alternative.md](supervisor-alternative.md): accepted rationale and
  comparison. [design-construction-order.md](design-construction-order.md) is
  historical D4, superseded for selected execution.

Signed commands contain shared change UUID, primary roster and forward/inverse
intent, no serial. Supervisor's short DB transaction grants L+1 once per
(change,direction), one active/blocked publication per zone and parent. Many
chains remain queued; unready chains reserve nothing. All primaries/retries use
the common grant, committed JSON receipt and matching directional DB ACKs.
Grant/ACK RPC uses existing transport; predispatch background coordination avoids
main-loop/worker/consumer blocking and has independent pending repoll. No
construction tail/global reservation/up-front inverse batch. Inverse is a new
readiness grant; partial failure retains serial/ownership/cursor for exact resume.

## Future implementation packages (not released)

| Package | Proposed owner | Dependency / acceptance |
| --- | --- | --- |
| A API/schema/supervisor | implementer0 | Two durable concepts/tables, signed grouping, atomic grants, member validation/ACK reconciliation, capability/bootstrap and all API mutation callers; protocol fixtures first |
| B node/coordinator/recovery | implementer1 | A's protocol/schema fixtures; nonblocking preflight, Publish receipt/served checks, result ACK and exact forward/inverse resume |
| C real replication | implementer2 | Shared protocol/operation fixture; 2 generated primaries + real secondary, reversed readiness, loss/restart/partial failure/source switch |
| D durable docs/recovery | implementer1 after B | API facts from implementer0; supported serial semantics, migration/recovery/limits linked in project docs |

Disjoint edits/fixtures/checks may proceed after authorization; lead sequences
schema/protocol shared dependencies and Git/index/commit windows. No artificial
fourth task for implementer3. Architect retains design, peers clarify current
packages directly; material deviations through lead. No work released by plan.

## Accepted planning packages / evidence

| Artifact/package | Owner | Acceptance |
| --- | --- | --- |
| [API/history](api-investigation.md) A/A2 | implementer0 | Paths/consumers/signing, prior allocation fix; accepted |
| [Node](node-investigation.md) B | implementer1 | Writes/queues/undo/restart; accepted |
| [Check fixtures](verification-plan.md) C | implementer2 | Actual existing commands/homes; selected plan supersedes local-only expectations |
| [B2](multi-primary-feasibility.md), [B3](implementation-feasibility.md) | implementer1 | Scheduler/result/auth/retry seams; accepted |
| [RPC feasibility](supervisor-feasibility.md) A3 | implementer0 | Existing RPC, duplicates/restart/auth/preflight; accepted |
| [Supervisor assessment](supervisor-alternative.md) D5 | architect0 | Minimal readiness-grant protocol and comparison; accepted |
| A4 source drift report | implementer0 | Report-only, no new file; relevant source/guidance unchanged; accepted |
| P1 selected design + implementation plan | architect0 | Complete coverage read and accepted; plan198 lines, selected brief77 lines |

Acceptance used reports/files plus targeted source samples, stopping at proof:
serial/save; queues/reload undo; signing/file fixture; allocator/settings/two-primary
spec; reverse SQL/result hook; append/remote retry; RPC ACK-before-reply/client
retry; A4 interval diffstat. No duplicated investigations/application checks.
Roster retained delegated_4/codex-lb, saved models/efforts/access. Capacity
acknowledged for packages; implementer3 unassigned, reviewer not invoked for
routine planning. Timing totals unavailable/not summed.

## Source and tracking

Fresh fetched plan baseline: vpsAdmin
8df386afd5c32d8c03589fa4bd60f77509780a90 in canonical repos/vpsadmin.git.
A4 inspected interval from426c87cabd524bb37f37d9f2aa80b1eb35fcd601: exactly one
WebUI backup-cleanup commit/four unrelated files; relevant DNS/API/RPC/node and
routed guidance unchanged. Prior fixed source links remain valid. No project
branch/worktree or registered head; manifest repositories list stays empty.

Prior tracking: d78b07002 initial plan,6915cf0af initial proposal,0e41a260e
multi-primary refinement,37909c73b D4 specifics,0a8b4a6be D5 alternative. Current
checkpoint preserves the user-requested selected implementation plan. Stage only
owned session records under shared tracking lock; preserve unrelated master/index.
Workspace declares no hook framework. No feature integration or lifecycle action.
Identity verified by current plus both environment markers matching thread binding;
live roster checked per substantive package, settings/provider unchanged. No
other-session content retained. Nonblocking assignment lock/steer races did not
change team/runtime state; delivered results retained and accepted in records.

## Checks, rollout boundary and next

Local session links/whitespace checked; no application tests/builds/CI/production
queries/deployment executed. Future quick checks precede committed independent
final review, then bounded real multi-primary/secondary tests under monitor.
Mandatory review is not triggered by routine proposal/planning records themselves.

Future activation is prepared only: one-time mutation freeze, legacy drain,
schema/supervisor/all-node capability update, equal-baseline bootstrap, enable
new producers, unfreeze and verify. No old writer may bypass grants. Preserve
schema/auth/ACK/receipts/tombstones; no automatic grant expiry after unknown effects.
DNSSEC served-state tests and power-loss/state-loss limits remain explicit.
No claims, guests, services or raw production artifacts owned. Project docs
are assigned to implementation; none changed during planning.

Next action belongs to user: review the plan and give direction for implementation.
Do not infer that authorization from the plan request. Keep session active/open.
Original incident/request history remains in [plan.md](plan.md).

[Stable session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-vpsadmin-dns-serial-ordering/)
