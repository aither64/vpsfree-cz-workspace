# Deployment live presentation source handoff

SOURCE_READY, unstaged, based on core9a66641 in the registered dependencies
assembly. All eight owned paths are listed with exact current hashes in
SOURCE_READY.json. Other owners' concurrent source is preserved.

Production deployment now passes original stderr through the private command
and operation seams. One optional invocation coordinator uses existing
WithBulkCopy/WithActivation wrappers. Bulk copy registers stable host and
aggregate rows once; sequential copy opens after permission. Counts remain
arbitrary precision and unknown totals remain unknown. Actual Copy bool/error,
not CopyFinished, sets final state; localhost is an explicit no-op. Text fallback
includes host/count/path, with no terminal control output.

Activation owns one raw-log view across dry runs/retries, existing choice input,
ordinary/rollback activation, ordinary/carried profiles. Only existing prompt
callbacks run inside WithPrompt, using their original retained reader. Shared
view errors latch/cancel then return after existing operations join. Independent
process/log causes retain precedence. All scope exits Close after body join;
pending/running work is never inferred successful from scope completion.

Reboot emits copied state/elapsed/remaining observations from its original probe
loop. It adds no SSH or sleep calls and no new retry policy. Existing uptime
comparison alone establishes up. NoWait bypasses the view/observations; existing
local/carried skips remain private-runner decisions.

The exact imp1 Deploy Build closure/deployBuild and imp2 RunHealth handoffs are
applied. No build/health/CLI shared-owner source was edited. Imp0 has applied
the two command_line_linux_test.go mechanical stderr calls separately. Existing
deploy test signatures were updated only to pass their original output and
explicit stderr.

New deterministic tests cover copied/huge/unknown/zero/dynamic counters, actual
false/error/no-op states, plain fallback, failure refusing subsequent work,
original retry/skip input, and reboot observation/effect order, timeout/cancel/
NoWait. New production-path Main PTY fixtures reuse the existing disposable
Nix/SSH/hook tools and controlling-terminal helper. They check observations
while children remain alive behind explicit release files: bulk/sequential/
interactive copy, failure/cancel; activation/profile/carried/rollback; dry retry/
skip/abort and prompt EOF/cancel/resize; reboot up/timeout/cancel. The helper
retains before/after terminal-state and owned process-group cleanup checks.

Only declared Go1.26.5 gofmt and owned whitespace were RUN and passed. Full raw
command/CWD/environment/status/duration/streams are in the root tools receipts
referenced by SOURCE_READY.json. No core compile/test/vet was run during other
owners' active edits. Root batches compile/quick tests after all source freezes.
PTY/native/race/integration acceptance remains UNRUN until committed review.
No test pass or package/adoption claim is made. No staging/commit/ref/history,
network/module/Nix or lifecycle action was performed.

Suggested quick root selection after integration:

    go test -mod=readonly -count=1 -timeout=60s \
      -run '^(TestDeployPresentation|TestDeployRebootObservations)' ./internal/core

Retain existing scripted TestDeployDelivery checks and affected vet/compile.
Post-review, nominate the uncertain-duration PTY selection to a fresh watcher:

    go test -mod=readonly -count=1 -timeout=180s -run '^TestDeployLivePTY' ./internal/core

Imp0/lead own final terminal/README product prose and shared state/portal. This
unit adds no public API, dependency, state/protocol change or migration.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
