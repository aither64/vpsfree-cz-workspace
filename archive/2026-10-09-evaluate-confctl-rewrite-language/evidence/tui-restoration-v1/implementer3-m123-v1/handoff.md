# Deployment M1–M3 acceptance source handoff

SOURCE_READY, unstaged, on immutable413d82f. Only
internal/core/deploy_live_linux_test.go and the new
internal/core/deploy_health_live_linux_test.go are owned/written. Production
source, shared helpers, modules/configuration, index and refs are untouched.

M1 composes actual Main one-by-one deployment with two zero-timeout health
probes on the first machine: persistent failure plus success. The finite table
exercises f→c, r→c, c and a. Expected request traces/counts prove failed-only
versus all subsets, summaries precede each real choice, resize leaves a quiet
250ms prompt interval, and no next round/request begins before the answer.
Exact final codes are0/0/0/1; prior first-host effects and failure raw log are
retained, while second-host copy/activation/profile is admitted only by continue.

M2 adds INT alongside held-copy TERM and suspended activation-prompt TERM.
Copy cancellation waits inside the existing terminal interaction callback for
Main's result and requires the marked child PID to be absent before fixture
cleanup. It preserves the first-copy effect prefix and refuses later effects.
Prompt cancellation proves the prior dry child reaped, then checks sustained
quiet output during resize before signaling. Existing terminal helper still
joins Main/PTY reader and checks initial/final termios. Every existing copy,
activation and reboot table now asserts its actual expected final status. An
existing bulk transcript sets NO_COLOR and rejects ANSI SGR (cursor controls
remain permitted).

M3 bulk requires aggregate, first-success and second-running in the same
complete current frame while the second real child is held. One all-current
normal deployment checks both skip events, no copy view/child, no activation
effect and no retained log. The finite no-wait/local/carried reboot table
requires no wait view/progress; phase-marked uptime counts distinguish ordinary
query probes from reboot probes. No-wait has exactly one reboot and no further
probe; local/carried skip has no reboot effect. Local query/activation/profile
commands are disposable scripts/toplevel only, never host operations.

Executed: declared Go1.26.5 gofmt and owned whitespace passed; exactly one
compile-only invocation passed:

    go test -mod=readonly -run '^$' ./internal/core

Its exact argv/environment/CWD/native status/duration and complete separate
streams are retained in ../imp3-m123-compile-only-v1.*. No new PTY/runtime/race
case was run. Thus all new assertions about request counts, prompt quiet,
frames, child reaping, codes/effects and negative admission remain UNPROVEN
until root's committed affected-lane review and monitored execution. Prior413
passes remain their original evidence, not passes for this candidate.

Finite post-review selectors (root watcher):

    ^TestDeployLivePTYHealthChoices$
    ^TestDeployLivePTY(CopyBeforeCompletion|ActivationAndPromptBeforeCompletion|RebootBeforeCompletion|AllCurrent|RebootAbsence)$

No production/API/behavior deviation was needed. Root owns ordinary commit/
folding, review, state/portal and acceptance. No staging/commit/rebase/ref/push,
network, other-owner edit or lifecycle action was performed. Session remains
open: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
