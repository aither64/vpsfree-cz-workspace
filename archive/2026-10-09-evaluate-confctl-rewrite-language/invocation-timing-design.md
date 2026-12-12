# Invocation timing and stable live row order

## IT-F1 correction: resolve executable status before the footer

**DESIGN_READY; narrow mandatory-review remediation.** Source inspection confirms
both executable entrypoints override Main's result after its timing footer:
normal confctl selects1 on SIGINT/SIGTERM; the prototype selects130/143. Preserve
these policies and move their single decision before timing Finish/render. This
addendum supersedes only the final-status seam below; no operation, signal
delivery, admission, SDK, dependency or persistence policy changes are selected.

Imp0 owns this exact cross-package seam in internal/core/cli.go:

```go
func Main(ctx context.Context, argv []string) int
func MainWithExitPolicy(ctx context.Context, argv []string,
    resolveExit func(code int) (finalCode int, signaled bool)) (result int)
```

Main delegates with a nil resolver and retains its current direct-call behavior.
The exported spelling is solely for the two executables importing internal/core;
it is not a public extension API. MainWithExitPolicy captures start/original
stderr at entry and registers one outer finalizer before parsing or resource
acquisition. Remove the existing admission-local report defer. Admission still
only creates the optional ledger. Later operation/input/view/child joins and
CloseLog finish first under existing owners; the outer finalizer then:

1. Calls the nonnil resolver exactly once with the post-cleanup result, including
   early/excluded returns. A nil resolver keeps the result and adds no signal.
2. ORs its signaled result with the existing cancellation determination.
3. If admitted, calls finishTimingReport once with that resolved result on the
   original stderr. Otherwise emits no timing report. Return its final code.

Each cmd entrypoint retains its current signal receiver and adds only the private
helper `signalExitStatus(code int, received <-chan os.Signal) (int, bool)`. It
performs the existing single nonblocking receive: no signal returns code,false;
normal maps either accepted signal to1,true; prototype maps SIGTERM to143,true
and SIGINT to130,true. Pass a closure calling that helper to MainWithExitPolicy,
then os.Exit its return directly. Delete the old post-Main receive/remapping.
The receiver already enqueues before cancel, so signaled=true also covers the
enqueue-to-cancel interval without misclassifying an ordinary child exit130/143.
The resolver is synchronous, bounded and performs no I/O or new cancellation.
Its single snapshot is the exit decision point; there is no second decision
after rendering. No new signal owner, global, context value or lifecycle layer.

Keep finishTimingReport's existing write-error precedence: a failed write changes
an otherwise successful return to1, but cannot replace a resolved nonzero code,
including130/143. Freeze once before the write; never retry or append a correction
footer. A failed footer write cannot promise that a readable complete footer was
delivered. Log cleanup/error precedence before executable policy stays unchanged.

Imp0 is sole writer of internal/core/cli.go, owning invocation_timing*_test.go
(and cli_test.go only for a bounded helper adaptation), both cmd/confctl/main.go
and cmd/confctl-go-prototype/main.go, and their new main_test.go files. No other
owner's adapters or application algorithms need changes. The timing ledger and
finishTimingReport need no new API.

Focused quick gate in the declared environment:
`go test ./internal/core ./cmd/confctl ./cmd/confctl-go-prototype -run '^TestInvocationTiming'`.
Add TestInvocationTimingSignalExitStatus in each cmd package for empty channel,
SIGINT and SIGTERM, including prior0/nonzero status and one-consumption behavior.
Add TestInvocationTimingMainExitPolicy in core for one resolver call after
cleanup, resolved130/143 in the sole canceled footer and returned code, nil
resolver behavior, and excluded early returns with policy but no footer. Extend
the existing report-write-failure test with130/143. These quicks cover the exact
entrypoint-policy helper used by main plus its shared core boundary; they are
not evidence of real OS signal delivery. Preserve existing direct-Main tests.
Root's later real executable/product signal checks must bind both binaries and
both signals to their actual exit status and one matching post-join stderr
footer, reusing the existing held-child/input acceptance routes. No new general
harness or long check is released by this design task. Root owns source release,
ordinary correction/history, review disposition and subsequent acceptance.

**DESIGN_READY.** The user authorized implementation. Source release belongs to
the lead. This brief supersedes conflicting timing/order proposals, including
all per-path timing proposals. Earlier presentation/lifecycle contracts remain.
Core start/recovery reference is `d9d22e5c0c51f814eb0938e90c6670dbba05a01c`;
configuration is `a2ed3abb4cb56a0ba7f341a42fa1f3f0ab319e90`. Use the existing
assembly/configuration worktrees and preserve accepted refs and user data.

Architect0 verified the exact session current slug, absent DEV_SESSION identity
variables, roster67 Astra/xhigh/workspace_write and native workspace-write with
approval never before recording this brief. No implementation or check result
is claimed here. The documentation skill and applicable guidance were read.

## Fixed boundary

Drop **all per-path timers**. Preserve Nix argv, retries, logging, parsers,
captures and transport. No activity observer, JSON logger, side channel, new
producer minimum, dependency, public SDK/protocol, persisted format or migration.
**NO MIGRATIONS.** Existing permission, input ownership, process ordering,
cancellation, first-error precedence, joins, generation effects and log cleanup
remain authoritative. Timing observes existing work; it does not schedule it.

Admit build, status, deploy, health checks, SSH remote-command mode,
test-connection and generation GC, including remove/rotate. Interactive SSH
(`len(inv.Args)==1`) and CSSH are excluded. SSH without arguments is still the
existing command-mode/error path; do not change its admission or behavior.
Help/version/parse/availability rejection and other handlers have no report.
Admission follows successful registry parsing/help/availability handling and
precedes Engine/log creation. Capture start at Main entry so the admitted
invocation's total includes earlier setup. No environment opt-out is added.

## Exact private core interfaces

Imp0 owns these definitions in `internal/core/invocation_timing.go`:

```go
type timingPhase uint8
const (
    timingEvaluation timingPhase = iota
    timingBuild
    timingCopy
    timingDeployment
    timingStatusChecks
    timingRebootWait
    timingHealth
    timingSSH
    timingConnection
    timingGC
    timingPhaseCount
)

type timingSnapshot struct {
    StartedAt, EndedAt time.Time
    Elapsed, Work, Prompt, PromptOverlap, Other time.Duration
    Phases [timingPhaseCount]time.Duration
    Seen [timingPhaseCount]bool
    ExitCode int
    Canceled, Finished bool
}

func newInvocationTiming(start time.Time, now func() time.Time) *invocationTiming
func (t *invocationTiming) Begin(phase timingPhase) func()
func (t *invocationTiming) BeginPrompt() func()
func (t *invocationTiming) Snapshot() timingSnapshot
func (t *invocationTiming) Finish(exitCode int, canceled bool) timingSnapshot
func (e *Engine) beginTiming(phase timingPhase) func()
func (e *Engine) timedPromptLine(line commandLine) commandLine
func formatTimingDuration(d time.Duration) string
func writeTimingReport(out io.Writer, s timingSnapshot) error
```

Add only private `Engine.timing *invocationTiming`. A nil receiver/ledger makes
Begin/BeginPrompt/beginTiming return a nonnil no-op end function; Snapshot and
Finish return a zero snapshot. A nil ledger makes timedPromptLine return the
original function unchanged. End functions are idempotent and concurrent-safe;
Finish freezes once, and later Begin/End cannot change the frozen result.
Use `done := e.beginTiming(timingCopy); defer done()` at a real bounded call.
No I/O or callback runs under the ledger mutex. No timer goroutine is needed.
The injectable clock defaults to time.Now. Real durations use monotonic Sub;
wall timestamps are formatted only for display. Snapshot copies its arrays.

`timedPromptLine` returns the same signature as commandLine. It begins Prompt
immediately before calling the original line(ctx), defers its end, and returns
the exact answer/error. Callers wrap the existing line once when obtained from
commandInput, after retaining the same buffered reader. Prompts already write
before calling line. Invalid-answer retries yield separate read intervals;
queued input, EOF, refusal and cancellation keep their existing semantics.
Do not time forwarded child stdin, prompt rendering or the whole WithPrompt
scope. No second reader or timing-specific cancellation source is permitted.

## Union accounting and instrumentation

At each begin/end/snapshot/finalization, accrue elapsed monotonic time once for
each phase with a positive active count. Also accrue the union of all active
work, the union of prompt reads, and their intersection. Unique internal tokens
make repeated ends harmless; nested or parallel calls in one phase never sum.
Do not subtract prompt time from independently active work.

Let W be the union of work intervals, P the union of prompt intervals and T the
whole invocation interval. `Other = T - (Work + Prompt - PromptOverlap)` using
unrounded durations. Each phase is its own union, so phase sums may exceed
Work or T. Report overlap explicitly when nonzero. For work A[0,10], B[2,8] and
prompt[4,7], the same phase is10s, prompt3s, overlap3s, total10s, Other0s.
Work includes a phase's existing internal waits/retries where specified below;
it is elapsed operational time, not CPU utilization.

| Constant / report label | Exact owning boundary |
| --- | --- |
| timingEvaluation / Evaluation | Each actual `eval` child call in buildNix.command and Engine.nix, after pre-launch admission, ending on joined run return. |
| timingBuild / Build | Each actual `build` child call in those same owners; includes work done by that Nix child, including fetching. No separate fetch or path timer. |
| timingCopy / Copy | Actual deploy Copy call through joined return, once per host. |
| timingDeployment / Deployment | Actual Activate, ActivateWithRollback, SetProfile and SetCarriedProfile calls. No enclosing deploy/WithActivation timer. |
| timingStatusChecks / Status checks | statusQuery batch through its existing wg.Wait; actual deploy QueryTarget calls through return. |
| timingRebootWait / Reboot wait | Actual RebootAndWait body, including its existing down/up waits and no-wait behavior. |
| timingHealth / Health checks | Each actual attempt.runHealth round through its runner join, including existing cooldowns; ends before view Close and retry/continue choice. |
| timingSSH / SSH commands | Each actual sshRunMachine deps.Run call through return; serial and parallel unions. |
| timingConnection / Connection tests | Each test-connection deps.Run call through return. |
| timingGC / Garbage collection | Each generationGCAdapter prepared execute/run call through return; same owner reached by direct GC and requested GC after remove/rotate. |

For child calls inside retry loops, end each attempt immediately, not a defer
that lasts until the entire loop exits. A small lexical call wrapper may defer
the end without changing arguments/results/classification. Do not derive these
intervals from buildCommand events: retriable attempts omit terminal events.
Keep those presentation events unchanged. Decode, local generation mutation,
formatting and cleanup not covered by a listed work interval remain Other.
Generation remove/rotate without GC still report their admitted total/Other;
do not invent a GC process or phase. Empty work need not create a phase row.

Ordinary Engine value clones retain the ledger pointer. GC's explicit child
Engine need not gain a pointer merely for process execution: its parent adapter
owns the timer. No changes to reverse-service scopedEngine or extension/ are
needed. Instrumentation works without an acquired TTY or presentation object.

## Final stderr report and live header

Main captures original stderr and registers one timing finalizer on admission,
before New/OpenLog. Existing later cleanup defers run first. Finish happens
after operation/view/input/child joins and log cleanup, using the final result
status. Cancellation reflects the invocation's real cancellation/returned cause,
not a routine child-context cancel used for cleanup. Do not change exit policy:
test-connection can exit0 with failed hosts, so this report describes command
status, not universal task success. Report write is outside the timed interval.

The exact uncolored footer grammar is:

```text
Timing: completed (exit 0)
  Started: <local RFC3339>
  Ended: <local RFC3339>
  Evaluation: <duration>
  ...other seen phases in enum order...
  Prompt wait: <duration>
  Prompt/work overlap: <duration>
  Other: <duration>
  Total: <duration>
```

Use `failed` for nonzero status, `canceled` when actually canceled, always with
`(exit N)`. Print only seen work phases, always Prompt wait/Other/Total, and
Prompt/work overlap only if positive. If summed phases exceed Work, append
`  Note: phase times overlap; total is wall time.` after Total. A footer ends
with one LF. Ensure it starts on a fresh line; do not replay previous stderr.
RFC3339 uses the local offset. Durations truncate only for formatting, retain
exactly three fractional second digits: `0.012s`, `1m 1.000s`, `1h 0m 1.000s`.
Live elapsed truncates to whole seconds (`0s`, `1m 1s`, `1h 0m 1s`), includes minutes whenever hours are present, and updates on the existing painter tick.
One final footer is emitted on original stderr even when either stream is
redirected or CONFCTL_TTY=0. No periodic plain-output timing is added. stdout,
JSON, child logs and normal errors/results keep their prior bytes. A report
write failure cannot mask an existing operation/cleanup error; if otherwise
successful, return the existing output-failure status1 without recursive writes.

Internal UI contract, owned by imp0:

```go
type LiveTiming struct { StartedAt time.Time; Elapsed time.Duration }
func (m *LiveModel) SetTiming(t LiveTiming)
// LiveRow adds DisplayOrder int; existing methods/constructor stay unchanged.
```

A zero StartedAt disables the extra line. The live session borrows the ledger
from openLiveView's Engine; the existing paint owner samples it and supplies a
copied LiveTiming before rendering, including initial/final paint. It adds no
liveView method, input owner or timer. Place the new line immediately after
Command: `Started: <local RFC3339>  Elapsed: <compact duration>`. Then keep the
operation/group and Full log lines; Full log remains last for locator recovery.
Style only the fixed headings under existing color policy. Header() returns
the current header including timing when set, but Close still prints only
omitted task rows/missing locator, never a repeated timing/header block.

When four header rows are present, cap progress at five rows including overflow:
at80x24,23 usable rows minus4 headers minus2 borders minus5 tasks leaves12 log
slots. With fewer headers retain the prior six-task cap. Preserve tiny clipping,
no-log cases, one-row cursor safety, scrollback prelude, suspend/repaint and
resize reservation. Timing can disappear in a tiny frame; final stderr remains
complete. Prompt waits accrue while painting is suspended; the next paint uses
current elapsed. Final panel can precede final report by cleanup duration.

## Stable canonical row order

`LiveRow.DisplayOrder int` defaults to0; equal ranks retain registration order.
First registration fixes rank, and changing an existing rank is a validation
error checked before applying an update. SetRows inserts newly admitted rows in
stable rank order and rebuilds indices. Other families all keep default0.
Imp1 supplies build10, fetch20, observed30, eval40 on every respective snapshot.
Do not register observed until its current real admission condition holds.

If all rows fit, selectTaskRows returns canonical order. Under overflow it
chooses membership with existing first/failed/incomplete/running priorities,
then returns that membership in canonical order. Frame, aligned columns,
overflow and omitted-final rows share that one selection. Building, Fetching,
optional nix build, nix eval therefore stay ordered through early eval
registration, later aggregate admission, running and terminal states. Existing
success/error semantics and width-aware path shortening remain unchanged.

## Exclusive physical ownership

| Owner | Files and permitted integration |
| --- | --- |
| imp0 | New core invocation_timing.go/test and timing CLI tests; cli.go, cli_test.go, engine.go, command_line.go if needed; live_view_linux.go/tests; ssh.go and SSH owning tests; internal/ui/live.go/tests; docs/live-operations.md. Sole writer of shared definitions, Main/Engine/UI/session and footer helper. |
| imp1 | build.go, build_nix.go/tests, build_presentation.go/tests; new build_timing_linux_test.go or owning build presentation PTY file for actual Main build/status/deploy composition. No writes to status_cli.go, deploy.go or shared CLI helper. |
| imp2 | health_cli.go, health_presentation.go and their health owning tests/new health_timing_test.go. No deploy_process.go edits; deployment already reaches the same health round owner. |
| imp3 | deploy.go, deploy_process.go and own deployment timing tests. Sole writer of these files; timer at actual operation closures, prompt line wrapped once at deployCommand. No build/status PTY file edits owned by imp1. |
| imp5 | status.go, status_cli.go and own status tests; test_connection.go and own connection tests excluding cli_test.go; generation_gc_adapter.go, generation_mutation.go and own generation tests. Convert generationConfirm to an Engine method and update its three owned callers to wrap the same line. No gc worker/view interface or algorithm extension. |
| imp4 | Later scoped assertions in existing tests/delivery/installed_driver.rb and its existing helper/two real-builder cases, only as needed. No product manifests, dependencies or runtime fixture policy change for timing. |

All prompt call sites use e.timedPromptLine(line) exactly once. Build line is
imp1; health imp2; deploy imp3; status/connection/generation imp5; SSH imp0.
Engine.nix is imp0, buildNix.command imp1. Shared helper/field changes must land
before adapters; owners may prepare while held but source release is lead-owned.
Each owner updates only their own test files for deliberate footer expectations;
others send exact hunks to the physical owner. No concurrent writes to shared
test helpers. Root owns remaining test-disposition coordination, final prose,
commits/hooks/history/review, actual verification/products and final config pin.

## Footer compatibility seam

`connectionCLI` in cli_test.go returns actual stderr; numerous admitted-command
tests currently expect old empty/error suffixes. Imp0 adds one test-only exact
splitter, `splitTimingFooter(stderr string) (body, footer string, err error)`,
which recognizes only a complete terminal block with the grammar above,
validates timestamps, nonnegative durations, allowed unique phase order,
required fields and status syntax, and rejects malformed/duplicate suffixes.
It must not remove arbitrary lines containing Timing. Retain raw stderr in the
helper result separately from body and parsed footer; old effect/error tests
may use body, while explicit admission/redirect/error/cancel tests require the
raw footer exactly once with matching exit status. Excluded commands require
no footer. Never normalize stdout or hide production timing with environment.
Other subprocess helpers reuse that same splitter where their owners need it.

Normal/prototype package checks run go test ./..., reaching these core helpers.
The separate tests/compat harness captures and compares legacy stderr, including
its RunInstalled/compat-real entrypoint; its own process tests use synthetic
test children. The new appendix is an accepted candidate presentation deviation,
not Ruby stderr equality. No blanket normalization, old oracle rewrite or
tests/compat source changes are authorized. Root dispositions any reached
comparison failure explicitly. Existing installed delivery uses its own driver;
retain raw results and add narrow assertions rather than dropping stderr.

## Quick and longer acceptance

Within the declared repository environment, owners run focused deterministic
tests for their new helpers/adapters. New tests use prefixes InvocationTiming,
BuildTiming, HealthTiming, DeployTiming, StatusTiming, ConnectionTiming and
GenerationTiming; explicit PTY cases are held for the post-review gate. Run full
internal/ui tests, all-package compile-only (`go test ./... -run '^$'`),
`go vet ./...`, gofmt/whitespace and normal hooks. No source checks ran as part
of this design-record task.

Required quick assertions: same-phase parallel/nested unions; prompt overlap
without subtraction; zero/duplicate/end-after-finish behavior; monotonic durations
despite wall offset changes; residual before rounding; exact footer syntax and
write-error priority; admitted/excluded handler coverage; original stdout and
Nix argv/log/capture/retry bytes; status query accounting with explicit generation;
all-fit/overflow order including early eval then aggregate; five-task/twelve-log
layout at80x24; tiny/no-log/color/resize/Close remainder invariants. Adapter tests
prove real call start/end and existing result/error identity, not counts or
display strings used as a clock. Prompt tests retain queued input/EOF/cancel.

After all intended changes are committed and quicks pass, mandatory independent
review assesses final source and complete consolidated history, including the
deliberate stderr appendix and NO MIGRATIONS. Only then run actual held-build
then held-eval PTYs for build/status/deploy: observe increasing invocation
elapsed while the real child is still alive, stable canonical rows, preserved
completed build outcomes during eval, and one final stderr footer after joins.
Use a fake-clock ledger test to prove prompt/work overlap accounting. Current
public bulk-copy and health rounds join before their choices, and SSH confirmation
precedes children; no supported simultaneous work/prompt seam is established.
The existing actual held-prompt PTY covers suspension, queued input/cancellation
and the same invocation's elapsed catch-up after repaint. Do not invent concurrent
host work, a harness or operation policy to force overlap into that PTY. Exercise
actual redirected stderr separately and reuse existing family signal/INT/TERM/
resize/terminal-state/log-order regressions. Avoid an exhaustive Cartesian matrix
or duplicate execution harness.

Root selects fresh monitored full native/race, platform CI, ordinary/prototype/
fixture/products and installed gates on exact final source. Existing two real
builder cases retain their barriers and effects; imp4 adds timing/header/footer
assertions if necessary. Old d9/a2 acceptance is only baseline evidence. Preserve
failures; no synthetic frame or final-only token proves pre-completion activity.

## Delivery and recovery

No public extension/module input changes are intended. Root updates only the
configuration's final core flake pin after final acceptance, retaining SDK9a and
site go.mod/go.sum/vendor/proxy on exact unchanged binding proof. Refresh actual
package/registry/trust evidence; preserve unrelated channels/inputs and existing
worktrees. Return those worktrees to exact tested published heads for user use.
Retain d9/a2 rollback availability; prior state remains readable both ways.
No default merge, host/production deployment, session lifecycle action or new
worktree is selected. There is no unresolved product preference. Session OPEN.
