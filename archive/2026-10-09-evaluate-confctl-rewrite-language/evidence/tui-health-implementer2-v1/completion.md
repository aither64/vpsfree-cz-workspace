# Health live presentation

SOURCE_READY, owned health source only, no staging/commit/ref action. Files:

- internal/core/health_presentation.go (new common round owner/model)
- internal/core/health_cli.go (explicit stderr; reuse common presentation)
- internal/core/health_cli_test.go (matching explicit-stream test callers)
- internal/core/health_presentation_test.go (new deterministic tests)
- internal/core/health_presentation_linux_test.go (new actual-path PTY tests)

One runHealthPresented call owns a derived context, semantic RawLog=false view,
header, existing serialized event lines/logging, prior callback, per-check
attempt/result states and a round completion counter. Failed attempts do not
advance completion; interrupted/unstarted rows remain incomplete. RetainLog,
runner retries/cooldowns/joins, standalone confirmation/failure decision and
ordered summaries remain with their existing owners. View close follows joined
runner/callbacks and precedes summary or deployment retry choice. Presentation
errors cancel the round and retain their cause; body and cleanup/summary errors
remain observable. No raw child tail in health; durable process logging stays.

Shared cli/RunHealth integration is in integration-hunks.md and was sent to
root promptly. Imp3's RunHealth adaptation was observed applied; cli.go stays
imp0-owned. No writes outside the five health paths and this evidence root.

Completed: declared Go1.26.5 gofmt, empty gofmt-list and owning whitespace all0.
static-checks.json contains actual commands/streams/source hashes. Core compile,
vet and tests deliberately NOT RUN while concurrent owners edit; root batches
assembly checks after all SOURCE_READY. No runtime/PTY or acceptance claim.

Suggested first deterministic root checks:
`go test ./internal/core -run '^(TestHealthRoundPresentation|TestHealthPresented|TestHealthCLISelectionConfirmationAndReturnPolicy|TestHealthCLINoChecksAndInvalidWorkersBeforeEffects|TestHealthCLIRetrySuccessRetainsLog|TestHealthCLIOutputFailureBeforeCommands)' -count=1`
plus owning core vet/compile in the selected batch. These avoid the new PTY tests.

After committed independent review, select
`TestHealthLiveProductionStandaloneAndDeploymentBeforeChildExit` through a fresh
watcher. The existing PTY helpers launch actual HealthCheck and deployment's
production RunHealth/deployProcess closure. Two real local test-child commands
provide failed-attempt/retry, one finished/one blocked, progress before release,
resize, semantic-only display, final status and retained raw failure/success
log assertions. These test bodies are authored, not executed. No host effects.
Existing health actual-process/CLI/retry/partial-result tests remain in place.

No dependency/module/SDK/protocol/state/migration change or design deviation.
Project live-view prose remains imp0/lead-owned. Same current/native/live saved
implementer2 Sol/xhigh/workspace_write identity verified before source; root
DESIGN_READY released implementation. Session remains open:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
