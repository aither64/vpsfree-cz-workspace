# Independent affected final review: captured-idle remedy

Reviewer0 report returned directly and saved by the lead. No reviewer file writes.

## Decision

No new Blocking, Important or Advisory findings in the assigned bounded captured-idle remedy. The separate service-admission capability blocker remains OPEN: this is not readiness for automatic restart/bootstrap and grants no native/HUP/VM execution release.

## Identity and scope

Independent affected FINAL review by reviewer0, thread `01a182cd-7ee0-74d3-b251-99627f1e5f7e`. Verified dev-session current from the bound tracking CWD returned `2026-10-28-workspace-deploy-speed`; both environment markers were absent, consistent with the trusted workspace/session binding. Live roster retained `gpt-6.1-sol / xhigh / read_only`, review purpose, ready. No settings override, source authorship or nested agents. Applied mandatory-change-review and its lane guidance, workspace procedures and runtime AGENTS. HIGH risk; affected general, architecture/repetition and risk/compatibility lanes. Unaffected original scope/history/observer/projection conclusions are retained, not independently re-reviewed here.

- Runtime base `d0e4318cb1872feb69f3109f032870c310f14bdf`; final head `55b878732f1b713173b1d22a67d86ba122f41133`, tree `86bd5d2994012b2c495e461f19e6a63a5beff494`.
- Affected diff `f7372e3f3bea6f8172f9369c866df1e49a56b680..55b878732f1b713173b1d22a67d86ba122f41133`: seven paths, +589/-30. Read the complete affected production, documentation, fixture and regression changes, adjacent proof implementation and actual consumers.
- Client remains `b7940de051e56a2d98f109bc8149544312bc21ba`, tree `39c2892dca3e7745fe7f888c04bf3ca66e633624`. No new client review.

## General and risk conclusions

1. `portal/internal/maintenance/native.go:47-171` (owning commit70448b7d) preserves the original captured SourceTurn for both parent observations and all three identity callbacks. Only a separate cleanup copy clears SourceTurn; idle proof therefore receives no current pending-item exception. Missing captured history cannot become successful idle, including under a terminal successor. The successor path enumerates bounded full turn history and checks the sampled latest record against that inventory. Metadata, latest/captured terminal evidence and complete sorted loaded membership must agree initially and finally around the existing full effect/child cleanup. Context cancellation is checked before entry and after reads/identity callbacks through the successful return. No successful internal retry, attachment, load, subscription or new native mutation was added.
2. `native_effects.go:377-440` retains completedAt in the shared history reader. Completed/failed remain native terminal variants; interrupted requires a positive recorded completion timestamp. This matches the inspected stock provenance: thread_processor.rs:6246-6259 can normalize inProgress to interrupted without supplying completedAt, whereas thread_history_projection.rs:35-75 supplies recorded terminal timestamps. The predicate is a provenance check, not a time/age heuristic. Malformed timestamps fail decoding. Existing history bounds, duplicate/status/cursor checks, independent effects and child cleanup remain in force.
3. `maintenance_control.go:694-815` carries captured SourceTurn across only the exact unchanged workspace/slug/incarnation/root/thread/member/cwd/socket tuple. Unknown loaded writers and missing/unknown latest turns block. Both cooperative terminal inventory and idle-bootstrap retained checks invoke the strengthened predicate after RequireThreadIdle. Re-inventory's fresh active participants are compared with the stored immutable participants rather than replacing them. awaitReady's natural completion at:901-933 and final drain in maintenance_cutover.go:31-70 still use the saved captured participant. The idle-bootstrap participant terminal-intent path at maintenance_control.go:611-617 now invokes the same predicate. Final-drain refusal occurs before CutoverIntent/HUPIntent; this change does not waive Stop, cancellation, Unknown-submission or recovery ownership.
4. `maintenance_native_integration_test.go:357-360,425,831-843,923-964` (c97b0790) establishes the established-active negative through genuine entry into its existing Responses handler. It neither manufactures history nor adds a watch/coverage. The negative remains bound to the exact captured turn and requires natural-idle-wait. One sync.OnceFunc releases the provider barrier on normal completion and failure cleanup before native process-group termination/wait. The same five cases and other-effect cleanup remain; post-release idle proof uses the same captured identity.

## Architecture, repetition and proportionality

The demonstrated pre-event false-idle defect justifies this bounded correction. The preserved diagnostic acknowledged the captured turn before VerifyIdle accepted empty history with a live context and before provider entry; the new deterministic regression refuses that exact premise without internally retrying until publication. The implementation extends the existing adapter and shared bounded turn reader, with a small exact-tuple inventory helper. It introduces no service, scheduler, recovery framework, parser, state format or public proof API. Most growth is targeted regressions. Reusing the strengthened predicate at host consumers avoids a second definition of captured-idle eligibility. The owning docs/workspace-updates.md:40-49 records both positive-terminal requirements and the passive/non-atomic limit. No further optional subsystem is needed for this remedy.

## Regression and verification limits

I inspected the adapter matrix/context tests and the real fake-native Unix/websocket host-consumer regressions. They cover missing captured evidence before later publication, terminal variants/timestamps, successor pagination and ambiguity, metadata/loaded disagreement, transitions during cleanup, effects/children, cancellation, both inventory modes and final-drain refusal with unchanged SourceTurn and no cutover/HUP intent.

I ran no tests/builds/native commands. Existing author logs/status show affected maintenance/command units and races passed (4.149s,1.246s,10.643s,3.990s). The provider-entry quick batch passed in27.558507s: actual setup smoke and race each ran one test (package0.138s/1.317s); the0.049s tagged invocation was COMPILE ONLY with no tests. The earlier invalid host-test mode failure remains diagnosed in the receipt. The setup smoke does not exercise the revised native provider-entry premise or its native teardown. No revised selected-native case, HUP behavior or VM acceptance has run; none is inferred from these checks or tree equality.

## History, pins and migration conclusion

I independently confirmed exact final HEAD/tree, clean runtime worktree/index, unchanged d0 base and full-tree equality with prefold `f3dcdbfb051864ad7b621467fb4d887af16587c6`. The fixture hash is `b946bc5cd42848ae7ce9404a90270947a2719200e020c6be2177eb719510b458`. The complete final own series remains seven purpose groups:

bad9d57b HTTP;7ce7fae6 one final client pin;9f1b22c9 diagnostics;70448b7d core;7872df6d UI;c97b0790 native fixture;55b87873 VM/CI. Runtime correction55fa6b47 and fixture correctionf3dcdbfb are folded into their owners rather than retained as obsolete followups. UI/VM and other unaffected content remain unchanged. No redundant repeated-pin stream was introduced; flake.lock, flake.nix, nix/workspace-portal.nix, portal/go.mod and portal/go.sum have zero affected delta. Client/public API and selected native graph are unchanged.

No new migrations. No SQL/native/submission migration, intermediate maintenance-format compatibility shim or new rollback path was added. The initial private schema1 and final readers remain introduced together; the supplied disposable-intermediate-state provenance is unchanged. Earlier supported predecessor/ancestry and mixed-version conclusions remain applicable. This delta conservatively refuses uncertain passive evidence instead of authorizing an older/newer native combination through inference; it does not establish overall rollback/restart safety beyond the retained contract.

## Unresolved overall boundary, explicitly not waived

Two matching passive samples do not exclude an acknowledged task before its start event or an unpublished successor, nor fence native queue/goal admission. Existing host writer joins/EX do not supply that native barrier. The earlier-HUP candidate remains rejected: the inspected source permits an admission-permit to listener-running-count gap, after which shutdown can choose teardown and abort unfinished work. That is a source-backed permitted interleaving, not an executed HUP experiment. The bounded predicate corrects known-captured false-idle acceptance; it does not make general loaded-idle cutover safe.

Original automatic restart/bootstrap remains BLOCKED pending the user's native-constraint direction and adequate capability disposition. No overall readiness, residual-risk waiver, execution release, deployment or integration approval follows this report. Deployment remains withdrawn, integration unapproved, and the session remains open.

Report returned directly for the lead to save as captured-idle-review-report.md; no report/source writes or lifecycle/reservation actions performed.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-28-workspace-deploy-speed/
