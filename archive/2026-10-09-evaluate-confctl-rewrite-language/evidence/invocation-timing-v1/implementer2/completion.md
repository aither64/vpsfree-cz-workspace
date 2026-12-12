# Health invocation timing — SOURCE_READY

Owned source is frozen on retained HEAD `d9d22e5c0c51f814eb0938e90c6670dbba05a01c` / tree `e0c3c272c27c4332c904e0fdbd702cdd66c6c1bd`. Index and HEAD are unchanged. Only `health_cli.go`, `health_presentation.go` and new `health_timing_test.go` were edited by this owner; other authors' concurrent changes are retained. Existing health CLI/presentation/Linux tests remain byte-equal to preparation, including the complete/current RP-F1 rule and regressions.

Production changes are three insertions: wrap the existing confirmation `commandLine` exactly once with `e.timedPromptLine`; begin `timingHealth` immediately before `attempt.runHealth`, end immediately after its joined return, before final row updates/view Close/summary/choice. The Engine clone retains the shared ledger pointer. No reader, view, operation/retry/cooldown, cancellation/error, completed-prefix or retained-log policy change.

Authored but NOT executed:

- `TestHealthTimingRoundIncludesCooldownAndJoinedWork`: actual private command/presentation/runner composition with a fake process; failed attempt, cooldown, held successful retry and runner join; exact argv/root/input, retained-log result; ended interval and later round excluding inter-round gap.
- `TestHealthTimingErrorAndCancellationEndRound`: original executor/cancellation cause and incomplete results, no post-join timing leak.
- `TestHealthTimingInitialConfirmationKeepsQueuedInputAndErrors`: existing borrowed buffered input with invalid+queued yes, refusal, EOF, cancellation and --yes; no extra read/dispatch; retained queued tail; prompt vs health intervals.

Exact expected shared seams are now present from imp0. Suggested root assembled quick selector: `go test ./internal/core -run '^TestHealthTiming' -count=1`; owning existing health and eventual production PTY acceptance remain root-selected. No core compile/test/PTY/vet/race/runtime/Nix/build/network ran here. No index/stage/ref/commit/sign/config/lifecycle action; session OPEN.

Actual static checks in declared Go1.26.5 environment: scoped gofmt write/check0 (no formatting delta), tracked whitespace0; new-file `git diff --no-index --check /dev/null ...` native1 because no-index implies exit-code and the file is an addition, with empty stdout/stderr and no whitespace diagnostics. Original native1 and its disposition are retained; no green rerun. All exact argv/env/CWD/status/duration/raw separate streams are under this evidence root.

The initial design-SHA guard genuinely failed when the architect's root-authorized compact-duration sentence changed72066 to b571; retained as failed in `release-guard-first.*`, not reported as passed. Owned preimage/index guards had passed before that assertion. The subsequent three-line authorized patch used unchanged health seams; the full revised brief was read and root confirmed the routine update. `release-binding-v2.json` binds b571/19110B. No design deviation or current blocker.

Preimages/index: `preparation.json`. Full owned patch including untracked new test: `source.patch`, SHA256 `4b8f779d4baa90743f0d7b7df3c94aa33b59530f6b2247537275210ce1d56875`. Final hashes/modes/index/check summaries: `final.json`. Frozen postimages (0644):

- health_cli.go: `43dfd7ba2b0dd64f1e9b6fcaffdb6d2c434699c3e9374ce027a68045b75520b8`.
- health_presentation.go: `18d36f3c8560d0083f6678d3d49631b7ba2a3cb9f6cac40afb05056a73b98e25`.
- health_timing_test.go: `5e95d4fad3a1b6e154866fc2e24b9b074baf238514e9db9fa4ae4994db68b402`.

The owning three-line boundary is self-explanatory and the accepted architect brief remains authoritative; common user-facing timing documentation belongs to imp0/root. No additional product prose, module, SDK/protocol/state or migration change. Root owns assembled checks, ordinary commit/fold, independent review and monitored acceptance.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
