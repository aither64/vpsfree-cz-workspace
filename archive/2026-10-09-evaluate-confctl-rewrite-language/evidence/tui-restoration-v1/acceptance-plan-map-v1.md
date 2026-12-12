# TUI acceptance map at 413d82f

PREPARATION_READY: all seven live-log families and reboot have recorded
pre-completion PTY coverage. The remaining acceptance gaps are the composed
deployment health choices, two live INT boundaries, and a few assertions on
existing/negative presentation paths. The 42 named pass events do not prove
every matrix combination. This is verification planning, not another source
review or authorization to change the frozen source.

Source: `413d82f33a0d112dc964c994434fc74cecb1e9d7`, tree
`2b76aeaad70a9bc9705121542486b815852d9fbb`. Requirements are in
[tui-restoration-design.md](../../tui-restoration-design.md#required-acceptance).
Same-session current/thread binding and retained architect0
Astra/xhigh/workspace_write roster were verified. No tests were run for this map.

## Evidence meanings

- **P**: [production-pty-v1.json](production-pty-v1.json), native 0/15.472s
  at clean 413, with equal before/after 319-row source manifests. Its
  [summary](production-pty-summary-v1.json) has 42 named passes and no named
  skips; parent tests and inert helper entrypoints are included in that count.
- **Q**: [quick-core-v3.json](quick-core-v3.json), native 0/10.304s,
  228 named pass events in its JSON stdout. Executed on the corrected working
  tree over 640, before history folding. Its nonempty 319-row before/after
  Go/module manifests equal P's exact 413 manifests. This is reuse of that
  actual selected run, not a new run on the committed head.
- **U**: [quick-ui-v2.json](quick-ui-v2.json), native 0/0.756s, whole UI
  package, with the same exact-source binding as Q.
- **S**: relevant test body inspected at 413, outside P/Q/U's executed
  selections. Current full native/race execution remains ACTIVE per lead;
  no result is inferred from partial logs or historical success.

The declared environment receipt is [environment.json](environment.json).
The immutable 640 review and direct T-F1/T-F2/T-A1 acceptance are retained in
[final-review-disposition-v1.json](final-review-disposition-v1.json).
Initial compile selection failure, failed build-fixture quicks and before-fix
regressions retain their original status; Q does not relabel them.

## Family mapping

Paths below are relative to the core repository; unqualified core tests are
under `internal/core/`.

| Requirement / Ruby owner | Actual tests and what they assert | Remaining boundary |
| --- | --- | --- |
| Build/status/deployBuild, `cluster.rb:1322` | **P** `build_presentation_linux_test.go: TestBuildPresentationProductionPTY/{build,status,deploy}` reaches Main, two distinct groups, actual child PID alive and FIFO closed, raw tokens, host/input context and combined 2/5 observed starts before release. Final code 0, two builds, later status/copy phase and log policy asserted. **Q** `TestBuildPresentationSnapshotsAndFinalOutcome`, `ManyHostHeader`, `GroupLifecycleAndFailures`, `NoEventsAndPlainFallback` cover separate build/fetch rows, huge/unknown counts, all group closes and failure admission. | Family covered at test-binary production adapter level; installed products pending. |
| Sequential copy, `cluster.rb:545` | **P** `deploy_live_linux_test.go: TestDeployLivePTYCopyBeforeCompletion/{one-by-one,interactive,failure,cancel}` observes second child held after first effect; interactive queues two answers and checks no copy before permission. **Q** `TestDeployPresentationCopyResultsAndExactSnapshots`, `NoopZeroAndIncomplete`, `FailureRefusesLaterWorkAndPrompts` cover exact path/count snapshots, local no-op, real false/error and output refusal. **S** `deploy_public_linux_test.go: TestDeployPublicRefusalUsageAndHookStatus`, `TestDeployPublicActionsAndPartialEffects` cover no later operational effects on refusal/failure. | Existing live copy cases use `--copy-only`; their absence of activation alone cannot prove deployment failure gating. Reuse the explicit normal-deploy S tests for that policy. Strengthen final-code/reaping assertions in M2. |
| Bulk copy, `cluster.rb:592` | **P** same test `/bulk`: first completed, second blocked, one bulk operation context; max concurrency is deliberately 1. **Q** exact-snapshot test changes known to unknown totals and preserves aggregate failure. **S** `internal/deploy/run_test.go: TestBulkNormalFailuresDrainInCompletionOrder`, `TestEventSerializationAndProgressOwnership`, `TestOrdersFilteringAndLazyAccess` cover concurrent workers, serialized borrowed progress and all-current early return. | P does not assert both host rows plus aggregate in the same frame. Empty/no-work production presentation is not asserted; M3 closes these narrow adapter gaps without repeating worker algorithms. |
| Activation/profile/rollback, `cluster.rb:680` | **P** `TestDeployLivePTYActivationAndPromptBeforeCompletion/{activation,profile,rollback,carried,retry,skip,abort,prompt-cancel,prompt-eof}` reaches ordinary activation, profile, carried profile and rollback-helper paths. Child-held tokens precede release; dry-first retry performs two dry activations; refusal/EOF/TERM prevents real activation. **Q** `TestDeployPresentationActivationPromptUsesExistingChoice` and `TestDeployDeliveryRollbackHandshakeAndJoin` retain choices and rollback joins. | Retry is successful dry activation followed by repeat permission, not retry after a failed real activation. M2 adds explicit final codes and real prompt resize/quiescence assertions. |
| Health, `cluster.rb:910` | **P** `health_presentation_linux_test.go: TestHealthLiveProductionStandaloneAndDeploymentBeforeChildExit/{standalone,deployment}` uses real processes and shared view, one failed attempt then success while another child remains held; observes 1/2, semantic output without raw child output, final summary and retained failure/success raw log. Deployment calls the actual `RunHealth` closure directly. **Q** `TestHealthRoundPresentationAttemptsCompletionAndIncomplete`, `RetrySubsetAndFailure`, `TestHealthPresented*` cover counts, incomplete results, text, cancellation/error precedence and exactly-once close. `TestDeployDeliveryHealthWorkerAdmissionAndRetries` runs real choice parsing and retry scopes with scripted processes/non-TTY streams. **S** `TestDeployPublicHealthFailureRetryAndLog` reaches Main retry-all non-TTY; `internal/deploy/run_test.go: TestHealthRetryIndicesScopeAndRetainedLog`, `TestHealthFailureChoicesBindingsAndMalformedReports` cover all choices. | No existing P test composes Main's health choice loop with live round teardown/reopening. M1 is required; neither an automatic retry inside a round nor the direct `RunHealth` call proves this seam. |
| Parallel SSH, `cluster.rb:1072` | **P** `ssh_live_linux_test.go: TestSSHLiveTTYStreamsCompletionProgressAndResize` observes fast output and 1/2 while slow child is held, then resize-specific log locator, final 2/2 and completion order zeta/alpha. Child verifies unchanged raw tab bytes and termios. **S** `ssh_test.go: TestSSHParallelCompletionAndAggregateGroups`, `TestSSHActualCancellationReapsAndPreservesFailure`, `TestSSHInteractiveAdapterIgnoresHostNonzero`; `process_ssh_inherited_linux_test.go: TestSSHInheritedPTYForegroundSignalsCancelReapAndRestoration` cover aggregation, explicit reaping and separate inherited-SSH behavior. | Existing inherited-SSH INT/TERM tests do not prove cancellation with an active shared view; M2 supplies that common seam once. |
| GC direct/remove/rotate, `generation.rb:307` | **P** `generation_gc_live_linux_test.go: TestGenerationGCLiveProductionTTY/{direct,remove,rotate,nonzero}` reaches Main and actual TTY factory, observes deletion token/count before FIFO release, final status/statistics, failure log and remove-before-GC order. **Q** `TestGenerationGCLiveRowsCountUnknownTotalsAndActualResults`, `ResultSignalsAndCleanupErrors`, `ConcurrentCountsSurviveHostFinishes`, `TaskAdmissionAndEndOwnActualOutcome`, `FailureCancelsOnlyActiveTaskContextsAndJoins`, `FailurePreservesExecutionAndCapturePrimary`, `TaskJoinsObserverBeforeEnd`; `TestGenerationGCOrderedJoinObservationAndPrimary`, `ParentCancellationJoinsActualCallbacks` preserve result/error ownership and ordered worker joins. | Family covered; no need for another GC worker framework or duplicate signal Cartesian matrix. Installed invocation pending. |
| Reboot, `cluster.rb:802` | **P** `TestDeployLivePTYRebootBeforeCompletion/{up,timeout,cancel}` observes waiting-up/elapsed before completion. `/up` and `/cancel` already use `--wait-online=wait` (forever), `/timeout` uses 1 second. **Q** `TestDeployRebootObservationsPreservePollsAndSleeps/{down-sequence,up,timeout,cancel,observer-error,nowait}` asserts exact polls/sleeps, remaining/elapsed snapshots, cancellation and no no-wait progress callbacks. `TestDeployDeliveryRebootWait/{nowait,lower-uptime,timeout,forever}` asserts operational semantics. **S** `internal/deploy/run_test.go: TestBulkAndSequentialRebootHealthDifferences` covers local/carried/declined skips. | No-wait/local/carried absence of a production presentation is not tested. M3 adds those negative assertions. No extra forever PTY is needed. |

## Shared matrix

| Criterion | Bound coverage / limit |
| --- | --- |
| Snapshots, zero/unknown/dynamic/huge counts, all outcome states | **U** `internal/ui/live_test.go: TestLiveSnapshotsAndAtomicUpdates`, `TestLiveCountsAndStates`; **Q** family snapshot/result tests above. |
| Unicode/graphemes, ANSI/control input, partial UTF-8/lines, bounded output | **U** `TestLivePartialUTF8ControlsAndBoundedHistory`, `TestLiveTinyResizeUnicodeAndHiddenFailures`, `TestLiveInputRichHeaderKeepsGroupCountAndLogLocator`, `TestLiveTinyFramesCountOnlyVisibleTasks`. |
| Ordered raw feed and final drain | **Q** `live_view_linux_test.go: TestLiveLogTailUsesFileOrderAndRefusesReplacement` deliberately delays first observer notification while the second completes, then verifies file-byte order; `TestLiveViewRawFinalDrainAndBindingRefusal` drains a final partial line and keeps the checked writer borrowed. **P** SSH checks raw log bytes; health/GC check that semantic display does not duplicate raw output. |
| Output error, short write, failed construction, error callback and close joins | **Q** `TestLiveViewOutputErrorsAndCancellationAreDistinct`, `TestLiveViewBindingFailureIsFirstAndNotificationJoins`, `TestLiveViewConcurrentUpdatesKeepEveryFinalTask`; **P** `TestLiveViewTTYConstructionRefusalKeepsBorrowedTerminal` checks both descriptors and termios. Family error/GC observer tests cover their derived contexts. |
| Each stream redirected; `CONFCTL_TTY=0`; plain fallback | **P** `TestSSHLiveDisabledByEitherPipeAndEnvironment`, `TestGenerationGCLiveAdmissionUsesBothOriginalStreams` exercise shared admission with original descriptors. **Q** build/health/copy plain-output tests explicitly reject escape sequences and preserve useful context; GC adapter checks exact header and streams. No need to cross each redirect with each operation. |
| `NO_COLOR` | **P** build and GC explicitly set `NO_COLOR=1`; SSH sets `Color: never`. Live rendering is colorless and U tests sanitize child escapes. Existing P assertions do not explicitly reject SGR; add that assertion to one existing color-off transcript in M2 (cursor controls remain expected). |
| Resize/tiny screens during work | **P** SSH asserts the resized/truncated log locator; copy/GC issue SIGWINCH while work is blocked. **U** exercises 1-column and 1-row through large frames. Health changes PTY size before release but does not itself assert a resized frame. Shared SSH/U coverage suffices. |
| Prompt suspension, queued input, EOF/refusal | **Q** `TestLiveViewPromptBarrierKeepsQueuedInputAndDoesNotPaint` acknowledges a resize/Flush while suspended, preserves two queued answers and refuses repaint after prompt error. **P** copy interactive queues `y\ny\n`; activation skip/abort/EOF and TERM refuse later activation. **S** `command_line_linux_test.go: TestCommandLineRetainedBufferAndEOF`, `TestCommandPromptDeployUsesCallbackContext` cover retained suffix and blocked-prompt context. |
| SIGWINCH at a real blocked prompt | **P** activation `/prompt-cancel` sends SIGWINCH immediately followed by TERM; this proves completion/restoration, not sustained no-paint suspension. Add a live prompt quiescence assertion before answering/canceling in M2. |
| INT and TERM during live work and live prompt | **P** TERM exists for copy, reboot and activation prompt. There is no INT in these live tests. Older inherited-SSH/pager signal tests are different owners. M2 adds INT at one active child and one suspended live prompt, without multiplying families. |
| Actual terminal state and joins | P's build/deploy/GC use `comparisonDeliveryFixture.terminal`, which reads helper `result.json` and asserts initial/final termios equality, Main join and PTY-reader completion. SSH asserts its own termios and joins. Q proves renderer/error-notification/GC observers join. The shared helper also performs unconditional cleanup; add explicit held-child PID disappearance before that cleanup for the chosen live cancellation case, rather than treating cleanup as proof of production reaping. |

## Smallest additions for lead disposition

1. **M1 — deployment health choices (imp2, integrated by imp3 in its owned
   deployment fixture).** Extend the existing confined Main/PTY fixture with
   two distinguishable probes, one failing. Exercise `f`, `r`, `c`, `a` in one
   finite table (or a retry-failed → retry-all → continue sequence plus abort).
   Assert failed-only versus all request counts, final status, retained failure
   log and actual earlier effects. At each `Choose [crfa]`, the prior round's
   final summary must precede the prompt, the terminal must remain quiet across
   resize while awaiting input, and the next view may begin only after the
   selected retry. Use a later-machine effect sentinel for continue/abort where
   appropriate. No copied health runner or new application injection API.
2. **M2 — strengthen existing live matrix (imp3 with imp0's shared helper
   knowledge).** Add INT counterparts to the existing held-copy and suspended
   activation-prompt TERM cases. Explicitly assert parent status 1, retained
   log/effect prefix, no later effect and child reaping before fixture cleanup;
   retain helper termios/reader joins. Strengthen the existing prompt-resize
   case with a quiet suspended interval before the answer/signal. Assert expected
   final codes in the existing deploy PTY tables: the generic terminal helper
   permits either 0 or a recorded 1, so it alone does not distinguish successful
   activation/reboot/copy from handled failure. Add an SGR-absence assertion to
   an existing NO_COLOR transcript. These are bounded table/assertion changes,
   not a second signal policy or family-by-signal matrix.
3. **M3 — presentation admission/absence (imp3).** Extend the existing confined
   deployment tests for no-wait, local and carried reboot skips: no reboot view
   or wait progress, no post-reboot probes for no-wait, and no reboot effect for
   skipped machines. Keep unrelated existing query/activation effects distinct
   from reboot probes. Reuse deterministic engine skip tests instead of
   repeating their algorithms. Strengthen `/bulk` to assert aggregate plus both
   host states in one current frame while the second child is held, and add one
   all-current/no-copy case proving no spurious copy view or child. Existing
   exact snapshot tests already cover changing totals; no extra timing matrix.

These are acceptance gaps, not new production findings. Root owns whether and
when to release these narrow test edits and bind the resulting immutable head.
No source changes were made; no production behavior or API changes are proposed.

## Pending executed acceptance

Full native/race is ACTIVE on immutable 413; S rows need its completed exact
receipt or an explicitly selected equivalent run. Product, installed and native
architecture receipts are separate: normal/prototype/docgen/filtered helpers,
licenses/closure/native-cgo contracts, actual installed CLI with the existing
confined live barriers, and hosted x86+ARM. Source-test Main/PTTY success is not
installed-package success; prior 24-case installed evidence cannot close new
live families. Preserve failed attempts and bind final source/input identities.

The configuration core-pin-only plan remains: verify unchanged extension/
protocol/root graph, retain SDK9a and site module/vendor/proxy, rebuild source/
registry/trust bindings affected by the final flake pin, and exercise the
existing shell/offline hooks/site integration. Operator walkthrough remains a
separate visibility/control acceptance step. No default merge, host operation,
publication, lifecycle closure or new SDK pin follows from PREPARATION_READY.
