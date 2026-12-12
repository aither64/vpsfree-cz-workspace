# SOURCE_READY: shared live progress polish

Base remains `cf257a53491d73b12a85be8668438f7e85636ddf`. Same-session current, absent identity environment pair and retained implementer0 Sol/xhigh/workspace_write verified; see `identity-final.json`. No stage, commit, ref, lifecycle, network, build or core runtime action.

Owned changed paths:

- `internal/ui/live.go`
- new `internal/ui/live_progress_test.go`
- `internal/core/live_view_linux.go`
- `internal/core/live_view_linux_test.go`
- `internal/core/ssh_live_linux_test.go`
- `docs/live-operations.md`

`internal/ui/live_test.go` remains unchanged. All concurrent owner files/index rows were preserved.

`FrameWithRemainder` shares one selected-index rule across rendering, alignment, hidden counts and omitted-only output. Selected rows never replay, even when clipped. Missing/clipped full locator is recovered once. Visible fields use bounded common prefix/count/track/detail geometry, blank absent fields, bar removal/tiny fallback and conditional canonical store-hash shortening. Exact values and full omitted-row paths remain unchanged.

Close derives the completed panel and remainder together, writes remainder only after successful paint, and advances off a one-row terminal even without remainder. Suspend/flush do not append it. First-error, final raw drain, prompt/resize barriers, native complete-paint suffix, tail/console cleanup and notification joins remain. The native normal suffix is still ESC[<rows>;1H ESC[2K (31 painted rows at32x160); one-row suffix is ESC[1;1H without erase, followed by LF/CR only for final paint.

Tests cover exact selected/omitted identities, full/clipped/absent locators, many failed/incomplete tasks, distinct aligned positive ratios, unknown/zero/absent/negative counters, no-detail termination, unobserved Fetching, hidden huge fields, arbitrary-precision values, Unicode/SGR safety, tiny widths and exact-fit store paths. Core assertions cover last-complete-frame Close output, partial raw drain, one-row output, canceled/refused prompts with resize, output failure/no fallback and joins. SSH preserves initial80-column full1/2, held-child/raw/result ordering, then compares known final2/2 succeeded host rows using actual32-column UI geometry; no full percentage/header replay assumption.

## Checks actually run

Declared tools/environment: `../tools.py` environment(), Go1.26.5, existing shared caches/file-only proxy; exact argv/native status/duration/raw streams are adjacent receipts.

- Full `go test ./internal/ui -count=1 -timeout=20s`: final native0, 1.616s wall /0.189s package (`ui-final-ratios`).
- Owned gofmt: native0; final gofmt list empty.
- Tracked scoped git diff whitespace: native0. All six owned files static trailing-whitespace/conflict-marker scan: native0.
- New-file no-index diff check: native1 with empty stdout/stderr, qualified as ordinary no-index difference status; independent owned whitespace scan passes.

Preserved initial native1 UI test: mixed-row test assumed registration ordering even though existing selector prioritizes running tasks. Fixed the assertion to retain that existing priority; subsequent full UI runs pass. Identity evidence recorder also initially expected a top-level members key; its native1 diagnostic is retained and the final recorder successfully reads roster.members. Neither diagnostic is a product failure.

## Handoff

`source-ready.json` contains immutable preimage blob/SHA identities, final bytes/SHA, source scope, exact check receipts and patch/inverse hashes. `owned.patch` and `owned.inverse.patch` are full-index patches; no redundant source snapshots. Source/check hold now applies.

Root will make its two announced docs wording edits, qualify changed prose hash, compile/vet the assembled core, run focused owning checks, commit/review and choose monitored native/PTY/race/installed acceptance. No core compile/test/vet, PTY, race, Go build or Nix invocation was run by this unit.

Suggested focused selector after assembled freeze: `^TestLiveView` (plus retained log-tail tests) and `^TestSSHLiveTTYStreamsCompletionProgressAndResize$`; full internal/ui remains required. Reuse existing family production Close tests and imp1's build held-child/eval selectors; no new harness.

Session stays open: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
