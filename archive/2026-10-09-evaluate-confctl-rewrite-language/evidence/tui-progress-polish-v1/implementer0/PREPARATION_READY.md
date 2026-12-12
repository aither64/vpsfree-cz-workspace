# Progress polish: imp0 preparation

PREPARATION_READY; application source held. Bound session/current and native thread01a12199-a322-7fe3-bc48-3c33792f0421 match, DEV_SESSION variables absent; roster67 retains Sol/xhigh/implementation/workspace_write. Owning source is clean at cf257a53491d73b12a85be8668438f7e85636ddf. Read prior Ruby presentation contract; new progress-polish document was not yet present at inspection. No source edits/checks/runtime.

Existing selection happens only in taskLines, while summary separately prints Header plus all Summary(0) rows. FrameWithRemainder should expose the single selected-row result to final paint/append, so a clipped selected task never reappears merely to satisfy an old complete-summary expectation. Preserve final complete panel, then append only omitted stable-order tasks and complete locator if clipped. Architect owns exact API/width/hash algorithm; no alternate API proposed.

Owning adaptations required after release: TestLiveViewConcurrentUpdatesKeepEveryFinalTask must distinguish rows actually selected in final panel from omitted full rows (old all80 complete labels once is invalid); TestLiveViewReservationPreservesPreludeAndCompletePaintBoundary directly invokes summary and must assert the new omitted-only policy. docs/live-operations.md promises every full task and must instead describe final panel plus omitted rows/complete locator.

Other-family mechanical seams (do not edit):
- health_presentation_test.go:106 and health_presentation_linux_test.go:170 assume contiguous Health checks [. Installed installed_driver.rb:255,261,518,531 assumes Building [ / Fetching [ and exactly one separator before the counter. Field padding requires matching the unchanged label, variable spaces and unchanged state/counter, not new labels or loosened liveness.
- deploy_live_linux_test.go:203-204 assumes All hosts [running / first [succeeded] / second [running; :377 host+[; :445 node [running. Replace only separator assumptions with anchored/escaped label plus spaces and exact state while retaining token/probe/effect boundaries.
- GC prefix/regex observations generation_gc_live_test.go:181 and generation_gc_live_linux_test.go:121 already tolerate later padding and preserve label/count semantics; final Summary tests may need omitted-versus-selected scope.
- build_presentation_linux_test.go:117 preserves Building/Fetching/nix build and 2/5 independently and should remain meaningful. Preserve those labels/state words; no false mandatory substring invented by the renderer.
- SSH owning test ssh_live_linux_test.go:183 assumes full Command/SSH header survives32-column final teardown. Verify full invocation/operation in the initial80-column live frame before resize; after resize require clipped32-column final header in the last complete30-row paint, not a replayed full header. Keep original aggregate/result order and raw log assertions; appended complete Full log locator alone is permitted when clipped. Existing native suffix locates completion; no new marker/parser framework.

Await exact new brief/root SOURCE_RELEASE; no application/index/ref/process/lifecycle/other-owner action.
