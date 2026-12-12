# Faster workspace updates — implementation plan

## Authorization and decisions

User requested implementation of the accepted plan. Implement routine updates without native interruption, cooperative maintenance for required restarts, faster portal shutdown, timing/decision reporting, checks and prepared rollout. User accepts one natural-idle bootstrap for dedicated maintenance MCP support, WAIT with progress/cancel and no forced timeout, and cancellation ending at native drain. Default-branch integration remains separately approval-bound; no archive/delete/stop action is authorized.

Current user steering, 2026-10-28: “continue working, but deployment approval is withdrawn”. Development, checks, review and reviewable preparation continue. No deployment, live package/bootstrap activation or machine reservation may proceed until renewed explicit deployment approval. No deployment or machine reservation has occurred. Integration remains separately unapproved; the session stays open.

## Components and owners

Architect0 owns design.md and interface/dependency decisions. Implementer1 owns portal HTTP lifetime cancellation and shutdown spans, followed by transition timing/restart reasons. Implementer0 owns codex-web ConditionalSteer and durable ledger reconciliation. Implementer2 owns host maintenance journal/fences/status/cancel/drain/continuation after client/tool contracts settle. Implementer3 owns dedicated concurrent maintenance acknowledgement MCP support and later composition/configuration updates. Lead owns tracking, acceptance, user-facing text, independent review assignment, checks and approval-bound rollout coordination.

Primary repositories: dev-workspace and codex-web; coordination workspace composition and vpsfree-cz-configuration for matching aitherdev substrate/application rollout. Preserve exact installed runtime lineage and installed state contracts. Each project uses an initiative-owned worktree and published feature branch; no peer worktrees or branch mutations.

## Intended behavior

Material proof revision after exact-native diagnosis: paginated stock0.164 history cannot expose pending MCP or all unfinished effects. Reuse only the existing activity observer's continuously owned subscription and complete turn-start/event coverage; do not attach a maintenance observer. Freeze native application writes and retain the same portal process/connection as a finite read-only tail through cooperative writer drain/HUP/source exit. Unknown or uncovered turns wait for natural idle with progress/cancel and receive no synthetic pause/resume obligation. The old history-only proof is superseded. This changed lifetime/proof requires new committed affected review and native/VM acceptance; it does not alter the deployment-approval withdrawal.

Compatible updates preserve the exact Codex launcher/startup contract and leave active turns running. Explain every restart decision. Ordinary HTTP request contexts cancel on portal shutdown, while admitted sends retain durable ownership/outcome semantics. Record monotonic timing with one operation ID across preparation, waits, shutdown, profile/native switch and readiness.

For restart-required updates: prepare first; durable worker selects exact active retained turns and fences new work; conditional steer cannot start idle work; agents reconcile tool/child effects and park on a verified concurrent maintenance tool call with renewable readiness. Wait without exclusive package lock. Once all ready, acquire transition exclusion, freshly verify identities, drain portal/terminal writers, HUP exact direct-native PID, prove structured native admission drain, release tool calls to finish for maintenance and wait graceful exit without force. Switch/recover forward and resume only maintenance-finished obligations with unchanged stop/lifecycle intent. Preserve queues/goals/settings. Unknown sends remain pending; never blind retry.

## Compatibility, rollout and recovery

Preserve lifecycle/cluster/authority/provider/submission/retry/reporting/communication/coordination gates and immutable launch provenance. Maintenance journals publish a versioned reader/admission contract. First live package retains existing startup argv; one later accepted natural-idle cutover installs MCP startup support. No native fork. Before HUP cancel releases only owned pauses; after HUP finish/recover selected package, after possible selection recover forward target.

Prepare reviewed builds/copies before physical machine reservation. Matching aitherdev host substrate deploys through vpsfree-cz-configuration; application remains selected through user profile. Preserve workspace nested runtime override/extension graph, configuration channel ownership and exact input receipts. No system reboot for verification. Integration requires named repository/target approval. Release exact machine claim only after verified deployment plus integrated lineage; leave session open.

## Checks and documentation

Implementers own diagnosis/source/tests/docs/quick checks/commits/follow-up fixes. Use Nix shells and declared hooks. Final substantive commits and quick checks precede independent reviewer0 review; long native/systemd/profile/CI checks use fresh policy Luna watchers after review. Cover HTTP cancellation and accepted sends; active-only races; actual tool-wait readiness/lease loss/children; cancellation and user Stop; native drain/exit; worker crashes and unknown continuation; live PID/socket/turn continuity and untouched idle histories. Controlled HTTP drain regression target: under two seconds with no 30-second request-budget wait. No promise of total activation time until spans measure it.

Lasting behavior/recovery docs belong to runtime/client repositories; concrete rollout receipts/input graphs and evidence remain here. Lead applies user-facing-writing skill after technical content settles.

## Current capability decision

The bounded observer/captured-turn corrections are committed and independently reviewed at runtime55b878732f1b713173b1d22a67d86ba122f41133, with quick checks passing. This does not complete automatic restart/bootstrap safety. Actual selected-native diagnostics exposed a start-ack/pre-event idle window; inspected stock0.164 APIs do not provide a passive admission reservation, and the earlier-HUP candidate can enter interrupting shutdown across an admission-to-listener-accounting gap. That HUP interleaving is source-permitted evidence, not an executed HUP reproduction. Native/HUP/VM acceptance remains held.

The user has been asked to choose stock-upgrade investigation, bounded-native-patch investigation, or retaining the current constraints with restart-required updates blocked. No answer or new native scope is assumed. Initial natural-idle bootstrap remains required; it has not been silently replaced by stopped-only bootstrap or a weaker preservation contract. Deployment remains withdrawn, integration separately unapproved. See state.md, captured-idle-review-report.md and the service-admission/HUP-boundary dispositions in design.md.

## Moved-workspace rebase, 2026-10-29

The user requested inspection and rebase after the workspace move. Preserve upstream private Codex homes, native0.165/llm91ff and verified-idle UI timing while retaining the reviewed feature. Client rebase onto f6f4 and runtime rebase onto cc0 are committed; workspace/configuration branches had no feature commits and advanced to exact current defaults. Owner-routed host conflict resolution prepares home/provider/storage/environment/marker before startup-grant consumption. Bounded storage diagnostics and VM/private-home and tagged-version prerequisites are included. One final generated client pin selects published b193 without reverting any non-client input.

Final runtime358c64ce has seven purpose groups and exactly the prefold708 tree. Affected quick checks and retained reviewer0 final review are complete, with no Blocking/Important. Its one Advisory commit-message clarification is resolved in metadata-only finalfc7c6a05; the exact reviewed/tested tree is unchanged. Complete history/pin/migration conclusions are retained in moved-baseline-review-report.md and moved-baseline-metadata-successor.md. Prior0.164 evidence remains historical. Architect0 compared the selected0.165 recipe and found the admission/accounting/teardown interleaving remains source-permitted; no executable reproduction is claimed. Native/HUP/VM execution, deployment and integration remain held. This rebase does not authorize a fork or change the lossless preservation contract. See [current state](state.md), [baseline inventory](moved-baseline-inventory.md), [host receipt](moved-baseline-host-receipt.md) and design.md:2499 onward.
