# Prior goal attempt: reuse assessment

Package B, implementer0, 2026-12-10. Investigation and planning only.

**Recommendation: selectively port the shared HTTP contract, compact goal view and relevant tests onto current defaults. Do not cherry-pick the old development branches as a unit.** The prior implementation supplies useful presentation and request-validation code, but its working backend is Pi-specific. It contains no implemented native Codex goal adapter.

## Identity, sensitivity and evidence boundary

`dev-session current` from this session's bound tracking directory returned `2026-12-10-codex-goals-support`; both shell identity variables were absent. Same-session roster verified implementer0's identity and architect0/implementer1 addresses. Source identity was never adopted.

Before retaining source content, ordinary sensitivity was established from the readable private `sensitive-sessions/vpsfree.cz-8a2a555cb2f65b33/` directory: the source marker was absent, its manifest omitted `sensitive: true`, and selected-package `workspace-sensitive-sessions.rb` defines marker presence as sensitivity. Architect0 independently confirmed the state-root derivation, lack of override, and both sessions' ordinary status. This report may therefore be kept in ordinary tracking.

Inspection was limited to feature files, Git history/diffs/status, selected review reports and the recorded shipping blocker. Architect0 owns original-requirement recovery; implementer1 owns current native/portal contracts. No peer files or Git metadata were written, and no builds, implementation tests, goal RPC mutations, services, lifecycle actions, branch operations or commits were performed.

## Exact revisions and file state

Source worktrees are beneath `worktrees/2026-11-23-pi-goal-completion/`. Both were clean: `git --no-optional-locks status --porcelain=v1 --untracked-files=all` produced no entries. Appendix inventories include every changed path against the recorded manifest bases, including inherited CW changes that must not be mistaken for goal work.

| Repository / boundary | Base | Head |
| --- | --- | --- |
| CW, original goal-only reviewed range | `3209aa7bf93e2c7067b07494d1b254741812d714` | `8ffec9a3769d1079a178c7fa7007f696d2476603` |
| CW, current goal-only source range | `db79231a4e5513bf439493efab75378bc7d84c04` | `408ad9f40093ff461a477852e2112acc3c499a74` |
| DW, manifest base to current source HEAD | `0abe5fe48955b1bcdc8cc368fcb27e11e0676f70` | `eb2dc238abd1cb5f2eb1cae2178343d05c4d6abd` |
| DW, UI seed commit | `c2c7e679def889ac15d68582cd25a7ae07102e05` | `2d1c597d0289860fc3b962d7e3f0c50c6597ccb8` |

Fresh read-only `git ls-remote origin refs/heads/master` matched cached default refs:

- CW: `d69f424f00757c503f34ec54aab0aa118ec137e4`.
- DW: `c014e003e6b0d91dd812ea8b65bfc9dee91d7205`.

CW's manifest still records the original `3209aa7…` base. Its current source range also includes `21d9c251297ba15e1702b58f4737d07bd1aa1d30` (durable inbox) and `db79231…` (submission initialization). Those inherited commits already belong to current default lineage and are outside salvage scope. The isolated goal commit remains six files, +698 lines. `git range-diff` between the two CW goal-only ranges shows handler formatting/context and documentation insertion-context adjustments; the added goal types, handler and tests remain the same reusable seed. This comparison is historical evidence, not current-port equivalence or readiness certification.

DW's full source delta is 32 commits, 87 files, +11,337/-262 lines. It includes substantial Pi integration and test/debug follow-ups. Its UI seed is nine files, +492/-8 lines. Current DW defaults are 176 commits beyond the old base, with changes in 45 of those 87 paths. CW defaults are 18 commits beyond its original base. These are overlap indicators, not a simulated merge or an exact conflict forecast.

## What can be reused

| Piece | Concrete source | Reuse and required adaptation |
| --- | --- | --- |
| Optional shared goal operation boundary | CW `conversation/backend/goal.go`, `backend/operations.go`, `goal.go`, `handler.go`, `goal_external_test.go`, `docs/reference.md` in `408ad9f…` | Reuse separate read/write grants and optional operation slots, resolved conversation/generation checks, passive GET, strict bounded POST decoding, error distinction and adapter-owned authorization. Preserve default denial for unsupported adapters. Adapt the public shape to actual native semantics before committing it. |
| Compact presentation | DW `portal/internal/web/static/goal-ui.js` (169 lines), goal markup in `templates/session.html`, seven CSS rules in `static/style.css` | Reuse zero reserved rows without a goal, one nonwrapping ellipsis row with a goal, native dialog for full text/details/actions, safe `textContent`, draft retention, disabled pending controls, aborted reads, stale-response rejection, page suspension and focus restoration. |
| Browser/HTTP tests | DW `goal_browser_test.{go,cjs}`; CW `goal_external_test.go` | Reuse cases for 360px long-text layout, keyboard/touch, no-goal composer height, literal markup, passive reads, unsupported capability, bounded/duplicate/unknown fields, stale identities and mutation conflicts where the new contract actually supports them. Update the Pi-only fixture and add the native outcome cases from the new design. |
| Mount and refresh integration pattern | DW UI commit `2d1c597…`: `server.go`, `static/app.js`, `templates/session.html` | Use as a small patch reference. Rebind requests to current backend-neutral resolution and current Codex scope/identity checks. The old mount uses the Pi-scoped request helper and lead-only checks. Its refresh follows transcript changes; native goal updates/clears can occur independently and need the current event contract. Do not add a separate polling loop without a cost assessment. |

The UI seed's changes to index/automatic-archival templates are asset-version updates, not goal behavior; regenerate only relevant current asset revisions. The shared CW commit itself adds no goal browser UI and deliberately leaves its legacy Codex adapter unsupported.

The old contract is a starting point, not a native Codex contract. It has `enabled`, actions `enable/disable/edit/pause/resume`, status `done`, optional `progress/next/reason/pendingApplication`, and an adapter-owned `changeToken`/operation-ID replay promise. Its concrete owner was the Pi private store. Native Codex uses get/set/clear and `complete`; it does not supply these presentation fields or a separate enable switch automatically.

Implementer1's current-contract findings materially limit direct reuse: native goal RPCs expose no revision/CAS/idempotency key; second-resolution timestamps do not supply one. Do not claim native CAS from the old `changeToken`, replay an uncertain native mutation using the old UI's retained operation ID, or create a second authoritative goal database merely to preserve old interfaces. Budget editing must preserve missing/null/positive semantics and configured limits. Existing set edits preserve usage and creation time, including complete-to-active changes; clear-then-set is nontransactional. Pause/clear and turn interrupt are separate operations, so Stop must address pause plus interrupt and report partial outcomes. The architect owns those decisions; companion `current-contracts.md` and `design.md` are being prepared by their assigned owners and were not yet present when this report was checked.

## Omit from the Codex port

- The Pi continuation engine, settle hook, tools, reminder allowance, private control protocol and JS worker changes in `pi-runtime/`.
- `portal/internal/pigoal/`: private exact-lead goal schema, persistence, replay/CAS and retention. Codex already owns native goal state.
- Pi goal source stamping, attachment fences, callback/receipt ordering and goal reservations in `piruntime/`, and Pi-specific `web/pi_goal.go` composition. Preserve current ordinary receipt/delivery behavior instead of copying the old `/message` interception.
- Pi package-preflight and rollback markers, borrowed retirement/worker attribution, restore/lifecycle amendments, host/profile-switch changes and predecessor refusal infrastructure. They solved Pi-state compatibility, not a prerequisite established for Codex UI.
- Scripted Pi provider campaigns, packaged lifecycle VM targets, failure collectors and diagnostic follow-up history. Their exact results do not validate native Codex goals.
- Old dependency pins, lockfiles, vendor hashes, capability injection in the test package, unrelated durable inbox/database initialization changes and stale asset revisions. Any eventual CW dependency update must target a new compatible feature head on current defaults.

This does not declare the omitted code defective or obsolete for its original Pi purpose. It is outside this Codex-focused scope.

## Review findings and why shipping remained unfinished

The old [review packet](../2026-11-23-pi-goal-completion/review.md) describes the initial DW candidate `f1689116c2b68b91e4a44e0e77e9b4ab3df8eeb0` and CW `8ffec9a…`; it is not the final source-head verdict. The source reviewer history contains the later findings and clearances:

- Initial review, 2026-11-24 09:02:55 UTC: Blocking retirement acknowledgement and retained Plan-tool startup defects; Important pending-callback Pause/Edit/Disable admission and unused secondary state paths. At 09:22:31 UTC, review of DW `914c43abaab63675f5452d2493ad27d8121172bc` cleared remaining Blocking/Important behavior findings after their remediations.
- Later Pi lifecycle/fixture findings concerned stale worker identity after unload, mutable terminal-observation equality, accepted-successor replay, original-Send completion ordering, and incorrect failure-evidence fields/URL handling. Subsequent affected-lane reports explicitly cleared them; the final DW delta clearance at 19:06:45 UTC covered `91571a4cf58a..eb2dc238abd1`.
- CW forward-port review at 19:39:10 UTC explicitly passed the complete `db79231a4e55..408ad9f40093` goal-only range with no Blocking/Important findings and no new migrations, backfills or dependency updates. Its final report says lead delivery was unconfirmed; the source report itself is present.

Reviewer evidence: source runtime `members/reviewer0/d17a03a2634cd6e1f71cb6a2c8fd3ca95a667b79f1cf4009d1e52558837fee3c/history/2026-11-24T08-55-05-472Z_9323ad74-cefd-4d41-a377-43ea72000616.jsonl`, assistant messages at one-based lines 130, 148, 763 and 817. Reports used exported ranges and targeted worktree cross-checks; they state that the reviewer did not run commands/tests or independently recompute hashes. This package did not rerun their review.

**No known unresolved Blocking/Important review finding prevents using the isolated UI/API seeds as reference.** No prior review proves a new native adapter or current-default port correct. A nonblocking documentation advisory asked the worker README to distinguish fixture injection from negotiated candidate behavior; no final disposition for that advisory was established here, and that Pi documentation is not proposed for reuse. Final shipping-history consolidation and complete multi-repository review remained outstanding.

The [source state](../2026-11-23-pi-goal-completion/state.md) records a passing opt-in composed Pi goal/lifecycle gate at DW `eb2dc238abd1` and 19:19 UTC. Its final next action and [design](../2026-11-23-pi-goal-completion/design.md), “Default durable composer discriminator,” identify the remaining shipping blocker: the newer durable composer could submit indistinguishable fresh and recovered attempts. A unique inbox insert or native Accepted receipt did not establish fresh human goal-scope authorization. The old interception could not simply be ported to the asynchronous inbox; the notes require a bounded new origin contract before advertising capability. Current downstream pins had already advanced past the tested Pi branch, requiring a forward port and fresh default-topology evidence. Live capability stayed off, no deployment was recorded, and integration was not approved.

That establishes recorded unfinished work and the latest technical blocker. The personal/runtime reason no later work occurred is **unknown** from this bounded evidence; do not infer abandonment or a remaining failed goal-completion test.

The Pi fresh-origin blocker does not automatically require a new Codex delivery mechanism. Codex already owns native goal tools and provenance semantics; the new design must assess those directly rather than port the unfinished Pi annotation sketch.

## Port strategy, compatibility and evidence limits

Start new feature work from the freshly checked defaults above. Use the CW goal-only commit as the reviewable extraction boundary and the DW UI seed as the presentation reference, then adapt only what the accepted Codex design needs. A narrow CW cherry-pick may be a convenient mechanical starting operation later; it does not remove the need to change its Pi-shaped semantics and verify the resulting diff. Prefer selective hunks for DW because current app/template/backend contracts and performance expectations evolved substantially.

Likely integration surfaces are CW operation/capability/route registration and reference docs; DW page data, shared root/member resolution, conversation request binding, event refresh, app/template asset versions and dependency inputs. The design must distinguish shared capability absence, an empty goal, transient native unavailability and an uncertain mutation. Preserve current durable delivery, submission initialization, settings, uploads, lifecycle authority and unsupported Pi behavior. No dry-run merge or conflict reproduction was attempted.

No persisted migration is inherent in extracting the old optional CW HTTP surface or UI. Do not import the prospective Pi schema-1 goal store or `GoalContract:1` reservation marker. This does not certify native retained-state rollback or all inherited DB migrations; those remain with the native/backend compatibility brief. Mixed old/new clients must default deny unsupported operations, and any new adapter state or provenance storage would need separate design and migration analysis.

Future acceptance should cover actual native get/set/clear/status/budget behavior, permission and scope checks, external updates, uncertain outcomes without blind replay, pause/interrupt partial results, unsupported Pi, and the adapted browser layout/accessibility cases. That is a plan, not passing evidence. No old Pi VM result or source-only review substitutes for current-native integration verification.

Package B is ready for lead acceptance. No implementation or tracking commit was made; the lead owns tracking/state and the commit window. Session portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-10-codex-goals-support/

## Complete changed-file inventories

The following lists come from read-only `git diff --name-status <recorded-manifest-base> <actual-source-head>`. `A` means added, `M` modified. Both source worktree dirty-file inventories are empty, including untracked files.

### codex-web

```text
A	codex/submission_initialization_test.go
M	codex/submission_migration.go
M	conversation/assets/conversation.js
A	conversation/assets/deliveries.js
M	conversation/backend.go
A	conversation/backend/deliveries.go
A	conversation/backend/goal.go
M	conversation/backend/operations.go
A	conversation/deliveries.go
A	conversation/deliveries_test.go
A	conversation/goal.go
A	conversation/goal_external_test.go
M	conversation/handler.go
M	docs/reference.md
M	docs/submission-storage.md
M	flake.nix
M	test/conversation_browser_contract_test.cjs
A	test/deliveries_browser_contract_test.cjs
```

### dev-workspace

```text
M	docs/workspace-portal.md
M	flake.lock
M	flake.nix
M	libexec/workspace-host
M	libexec/workspace-session-backends.rb
M	nix/tests/session-creation.nix
A	nix/tests/session-goal-lifecycle.py
M	nix/workspace-portal.nix
M	pi-runtime/README.md
A	pi-runtime/src/goal-boundary.mjs
A	pi-runtime/src/goal-boundary.test.mjs
A	pi-runtime/src/goal-control.test.mjs
A	pi-runtime/src/goal-source.test.mjs
M	pi-runtime/src/host-bridge.mjs
A	pi-runtime/src/host-tools/goal.mjs
M	pi-runtime/src/protocol.mjs
M	pi-runtime/src/session.mjs
M	pi-runtime/test/fake-worker.mjs
M	portal/cmd/workspace-portal/pi_team_preflight.go
M	portal/cmd/workspace-portal/pi_team_preflight_test.go
M	portal/cmd/workspace-portal/pi_workflow_preflight.go
M	portal/cmd/workspace-portal/pi_workflow_preflight_test.go
M	portal/go.mod
M	portal/go.sum
A	portal/internal/pigoal/retained.go
A	portal/internal/pigoal/retained_test.go
A	portal/internal/pigoal/service.go
A	portal/internal/pigoal/service_test.go
A	portal/internal/pigoal/store.go
A	portal/internal/pigoal/store_test.go
A	portal/internal/pigoal/types.go
M	portal/internal/piruntime/adapter.go
M	portal/internal/piruntime/callbacks.go
M	portal/internal/piruntime/conversation.go
M	portal/internal/piruntime/current_runtime.go
A	portal/internal/piruntime/goal_control.go
A	portal/internal/piruntime/goal_control_test.go
A	portal/internal/piruntime/goal_lifecycle.go
A	portal/internal/piruntime/goal_reservation_test.go
A	portal/internal/piruntime/goal_retention_transition_test.go
A	portal/internal/piruntime/goal_source.go
A	portal/internal/piruntime/goal_source_test.go
M	portal/internal/piruntime/input_delivery.go
M	portal/internal/piruntime/input_delivery_test.go
M	portal/internal/piruntime/input_recovery.go
M	portal/internal/piruntime/lifecycle.go
M	portal/internal/piruntime/lifecycle_capture.go
M	portal/internal/piruntime/lifecycle_test.go
M	portal/internal/piruntime/manager.go
M	portal/internal/piruntime/p2_central_workflow_integration_test.go
M	portal/internal/piruntime/resume_successor.go
M	portal/internal/piruntime/retained_conversation_inspection.go
M	portal/internal/piruntime/retained_conversation_inspection_test.go
M	portal/internal/piruntime/runtime_records.go
M	portal/internal/piruntime/successor.go
M	portal/internal/piruntime/supervisor.go
M	portal/internal/piruntime/supervisor_test.go
M	portal/internal/piruntime/tool_policy.go
M	portal/internal/piruntime/tool_policy_test.go
M	portal/internal/piruntime/upgrade.go
M	portal/internal/piruntime/upgrade_test.go
M	portal/internal/piruntime/worker.go
M	portal/internal/piruntime/workflow_observation.go
A	portal/internal/web/goal_browser_test.cjs
A	portal/internal/web/goal_browser_test.go
A	portal/internal/web/pi_goal.go
A	portal/internal/web/pi_goal_test.go
M	portal/internal/web/pi_lifecycle.go
M	portal/internal/web/pi_native_fixture.go
M	portal/internal/web/pi_workflow_observation.go
M	portal/internal/web/pi_workflows.go
M	portal/internal/web/server.go
M	portal/internal/web/static/app.js
A	portal/internal/web/static/goal-ui.js
M	portal/internal/web/static/style.css
M	portal/internal/web/templates/automatic-archival.html
M	portal/internal/web/templates/index.html
M	portal/internal/web/templates/session.html
M	test/creation_acceptance_browser.cjs
A	test/creation_goal_failure_fragment_test.cjs
M	test/creation_model.py
A	test/pi_goal_failure_evidence.py
A	test/pi_goal_failure_evidence_test.py
A	test/support/pi_goal_candidate_driver.rb
M	test/workspace_host/profile_transition_test.rb
M	test/workspace_host/suspension_test.rb
M	test/workspace_session_backends_test.rb
```
