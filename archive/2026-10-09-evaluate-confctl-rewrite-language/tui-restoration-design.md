# Restore live operation views

Accepted implementation design, 2026-10-16. The user requested preservation of
Ruby's live operation concepts, full operator visibility, progress bars and
controls, then instructed “Implement the plan.” Exact Ruby appearance is not a
requirement. This document fixes the internal integration contract before source
work; it does not report implementation or verification as complete.

Baseline core is reviewed/published
`9a66641eb45e5b518232b5b6c8eca1b67311eeb3` in the existing registered
`confctl-dependencies-assembly` worktree. Configuration394 and SDK9a remain the
accepted consumer pair. Preserve their refs/worktrees and the earlier retained
b8/config375, old719/0c and author WIP. Root owns subsequent worktree/source
selection, commits, review, checks and publication. No default integration,
production operation or session lifecycle action follows from this design.

## Scope and choice

Restore all seven Ruby `LogView` call sites and the independent reboot spinner.
Generalize the existing, reached SSH live view into a compact shared renderer
and Linux session adapter, then connect the other operation owners. Use only
the selected `x/ansi`0.11.9, `x/term`0.47.0 and `x/sys`0.49.0. No new module,
framework, Unicode table, public SDK/protocol feature, state format, CLI option,
parser or keyboard shortcut is needed.

Ruby `LogView` has no input loop. Its controls are the existing confirmations,
dry-first retry/skip/abort, health continue/retry-all/retry-failed/abort, and
signals. A TUI framework would add input/raw-mode/event-loop integration without
replacing these operation contracts. Keep the existing reader and permission
owners; the shared view never reads stdin or changes termios. Basic/SystemPager
and inherited SSH remain separate owners.

The durable raw log, command capture, child status, execution order, cancellation,
join, retained-log decisions and irreversible effects remain authoritative.
This is presentation restoration, not new operation scheduling or retry policy.

## Fixed common API

Imp0 owns these types and their implementation. Other owners consume these
names; refer changes through lead before publishing alternate signatures.
These are internal Go interfaces, not an extension API or persisted schema.

```go
// internal/ui
type LiveState string

const (
    LivePending    LiveState = "pending"
    LiveRunning    LiveState = "running"
    LiveSucceeded  LiveState = "succeeded"
    LiveFailed     LiveState = "failed"
    LiveSkipped    LiveState = "skipped"
    LiveIncomplete LiveState = "incomplete"
)

type LiveRow struct {
    ID, Label, Detail string
    Current, Total    *big.Int
    State             LiveState
}

// internal/core
type liveViewSpec struct {
    Header []string
    Rows   []ui.LiveRow
    RawLog bool
}

type liveView interface {
    SetRows(...ui.LiveRow) error
    Advance(ids ...string) error
    Line(string) error
    WithPrompt(context.Context, func() error) error
    Flush(context.Context) error
    Err() error
    Failed() <-chan struct{}
    Close() error
}

func (e *Engine) openLiveView(
    ctx context.Context, stdout, stderr io.Writer,
    spec liveViewSpec, onError func(error),
) (liveView, error)
```

The pure model/render functions inside `internal/ui` are imp0's implementation
detail; operation adapters depend only on `LiveRow` and `LiveState`. Do not export
a second family abstraction, generic event bus or operation registry. Suggested
owning files are `internal/ui/live.go`, `internal/core/live_view_linux.go` and
`internal/core/live_log_tail.go`, with focused tests alongside them. Migration
of `ssh_live_linux.go` is the first reached consumer, in the same capability
unit. Existing SSH function adapters may stay small while their renderer and
resource ownership move to the common owner.

### Admission and data

- `openLiveView` returns `nil, nil` when not admitted. The family retains its
  plain-text presentation. Both original supplied streams must be actual
  terminal files and `CONFCTL_TTY` must differ from `0`; stdin need not be a TTY.
  Do not unwrap arbitrary writers or fall back to global `os.Stderr` to force
  admission. Only successful TTY admission acquires rendering resources.
- Construction renders the initial state before the operation body starts.
  Acquisition failure cleans up only acquired resources and returns an error;
  the caller does not run the body. No global console singleton or lazy
  acquisition after children have already emitted their first output.
- Header entries are logical lines. The adapter supplies operation, machine or
  group, action and full-log path as applicable. `Current=nil` means no counter;
  `Total=nil` means unknown total. A known total may be zero; no division or
  fake0/0 percentage follows. Counts remain arbitrary precision.
- `SetRows` atomically copies/replaces the supplied snapshots. IDs are nonempty;
  first registration sets stable row order. Existing IDs retain that position.
  Reject duplicate IDs within one update. It does not implicitly finish work.
- `Advance` atomically increments each distinct existing counted row by one.
  This serves SSH completions and GC host/aggregate counts without adapter data
  races. Unknown IDs or uncounted rows are binding errors. No implicit success
  or total change. Other families use exact snapshots through `SetRows`.
- `Line` accepts a semantic display record only when `RawLog=false`; it copies
  and bounds retained data. It does not write the raw log or infer progress.
  The family supplies host/check prefixes and retains its established event
  order. Passing semantic lines into a raw-tail view is a binding error, avoiding
  duplicate display and mixed ordering claims.
- The view keeps all finite task rows, a bounded recent-line buffer and one
  bounded partial line; no unbounded event queue. Updates coalesce into frames.
  Render loops never hold a model/console lock while a child runs or a caller
  waits for input/join. Family callbacks may run concurrently.

### Errors, prompts and shutdown

All view-owned binding, file-read and output errors, including short writes,
latch the exact first error. `Err` returns it; `Failed` closes once. Neither
parent cancellation nor an ordinary prompt-body error is relabeled a view
failure. `onError`, when nonnil, is called once for that first view failure,
outside view, console and log locks. It may only latch/cancel; it must not
join, log, reenter the view or close resources. The view joins any admitted
notification before `Close` returns. It does not spawn unowned per-error work.

Operation methods return the latched error when present. Void deploy/health
callbacks use the first-error latch and the owning derived context's cancellation,
then return the exact cause after the operation has joined. Do not substitute a
result/status policy in the shared view. Existing raw/capture error precedence,
family body errors and log retention stay with their existing owners. Close
errors are surfaced using the family's existing cleanup precedence; they must
not turn a failed body into success or erase its reported status.

`WithPrompt` is called only by the sequential owning prompt adapter, outside
operation/event/console locks. Before admission it checks context/view state;
on refusal it does not invoke the prompt. On successful admission it acknowledges
that painting has stopped, drains/renders current data, leaves a stable prompt
region and releases console locks. It then invokes the original body exactly
once with its unchanged `commandLine`/buffered reader. Successful return resumes
and repaints; error/cancellation leaves a safe, nonpainting state for teardown
and returns the body error. A separate view error remains accessible via `Err`.
Resize/data notifications may accumulate as bounded state while suspended but
must never repaint the prompt. No view may start another view or pager inside
this callback. Permission, EOF/refusal, queued answers and retry policy remain
with the original prompt.

`Flush(ctx)` is an acknowledged drain/render barrier, not a sleep. It can return
context cancellation without forfeiting later cleanup. For a raw view it
captures the current file end and drains to that offset, avoiding an endless
wait on a still-running writer. `Close` is idempotent and is invoked after all
owned children and event callbacks have joined. It always attempts the final
drain to that now-stable file end, includes the final partial line, renders the
final state if the output remains usable, stops resize/timer, joins the renderer,
restores cursor state it changed and closes only acquired descriptors. Context
cancellation must not skip this sequence. Failed acquisition has the same
resource discipline. No fixed one-second delay, stdin closure, global chdir,
unjoined observer or callback after return.

GC keeps its special error policy: the shared view is not given a blanket pool
cancel callback. Each active GC execution observes `Failed` and cancels its own
derived child context through a task-owned, joined observer; pre-spawn checks
also refuse an already-failed view. A view failure reaches task results through
the existing task error path. `gcRunWorkers`/`gcJoinWorkers` retain ordered
primary-error observation and normal cancellation/admission policy. A later
worker's error must not independently become a global first-error shortcut.

### Ordered raw feed and terminal rendering

Build, activation and parallel SSH use exactly one offset-based read-only tail
of the existing checked Engine log per active view. Validate its association
with the checked owner, open the same file at its current end before phase
execution, and leave the writer descriptor/offset untouched. If reopening by
path, check the file identity against the owned file rather than following a
replacement. Logging-disabled fixtures may have an empty raw feed; an invalid
checked owner is an error. Do not create another logger or change raw bytes.

Read bounded chunks in actual file order. Partial UTF-8 and partial lines can
span reads; show live partial output without waiting for child exit. Truncation
of old display history never truncates the durable log. `attachLog` is not an
ordered payload source: `live_log.go` explicitly permits concurrent notifications
out of raw-write order. Tailing needs no subscription. Do not add one merely to
reuse its name; any later wake-only use would still need its own detach/join
proof and cannot carry display ordering.

Use `x/ansi` for display columns/grapheme-aware layout and the existing terminal
libraries/borrowed-FD rules for admission and dimensions. One owner paints one
bounded region on stdout; stderr participates in eligibility and resumes its
ordinary diagnostic role outside painting. No independently positioned progress
writer may race that frame. Preserve color policy independently of TTY policy.
Treat child control/OSC/cursor sequences as display data to normalize safely;
preserve exact raw bytes in the log and capture. Do not reuse pager encoding
failure rules to reject otherwise valid arbitrary process output.

Each session owns `SIGWINCH` notification registration and cleanup. Dimensions
are rows/columns explicitly, with existing safe fallback. Resize reflows the
whole frame, including pending output, without Ruby's minimum10-row overflow.
Tiny terminals clamp to available positive dimensions. With many hosts, keep
the aggregate and active/failed context visible, show an explicit overflow
count, and retain every row for the final summary. No hidden failure or fake
completed ratio because a row is offscreen.

## Concrete family adapters

Private signatures below fix shared call boundaries. Owners may organize their
own tests/helpers, but cross-owner changes need lead coordination.

### Build, status and deployment build — imp1

Keep `buildSelected` as the execution owner. Add one wrapper:

```go
func (e *Engine) buildWithPresentation(
    hosts []string, options buildOptions, stdout, stderr io.Writer, deps buildDeps,
) (build.Outcome, error)

func (e *Engine) buildOutput(
    stdout, stderr io.Writer, cancel context.CancelFunc,
) buildPresentation

func (e *Engine) deployBuild(
    hosts []string, inv cli.Invocation, stdout, stderr io.Writer,
) ([]deploy.Target, error)
```

The wrapper owns a derived context and Engine copy, constructs `buildOutput`
with its cancel function, and calls existing `buildSelected` once. Standalone
build, build-backed status and `deployBuild` use it. Close must know the body's
outcome: change `buildPresentation.Close` to `func(error) error`; transitions
between successful groups pass nil and the final defer passes the current body
error. Preserve existing close/error precedence and partial-acquisition cleanup.
This is an internal presentation callback change, not a `build.Run` sequence
change. No other family consumes `buildPresentation`.

`GroupStart` opens a raw view with command/group index, hosts, input paths and
full-log path. Existing `build.Event` updates separate build/fetch rows and an
aggregate only when its totals justify it. These events count observed Nix
steps, not proven completed derivations; operation success follows body return.
Unknown totals show activity/counts. Preserve stderr-only progress parsing,
stdout JSON/capture and existing success-only parser remainder flush. Group
transition and all failure exits close exactly once. Plain-text output retains
existing useful context and progress. Imp1 designs and supplies the exact
`Deploy` Build closure and `deployBuild` function/signature hunk through root
to imp3. Imp3 is the sole physical writer of `deploy.go`; imp1 does not edit
that shared file. Root has relayed imp1's and imp2's exact integration hunks.

### Copy, activation, reboot — imp3

Pass `stderr io.Writer` explicitly through `deployCommand`, its Operations
dependency type, `deployOperations` and `deployOperationsWithOps`, adjacent to
the existing output argument. Production `Deploy` already receives stderr;
retain that value. No change to `internal/deploy.Deps` is needed for bulk-copy
or activation lifecycle: bind existing `WithBulkCopy`/`WithActivation`, whose
single-body-call enforcement stays intact.

Lead accepted optional private `*deployPresentation` fields on
`deployCommandDeps` and `deployProcessOps` to pass the same invocation coordinator
across these existing seams. Production creates it once using the explicit
streams; `deployCommand` decorates the operation callbacks and binds the
existing derived cancellation/error-latching path. The process adapters use
that same coordinator for view lifetime and prompt suspension. Nil preserves
the existing injected-test behavior, without acquiring a view or requiring a
new fixture coordinator. This is bounded private glue, not a global, a context
value, a public API or another operation framework. Keep the shared `liveView`
contract and operational sequencing unchanged.

One invocation-owned deployment presentation coordinator holds at most one
active `liveView`. `WithBulkCopy` opens a semantic view and registers the queue
once; every Copy callback borrows that view. Sequential Copy opens/closes a
local semantic view only when no bulk view is active, after existing permission.
The raw Copy adapter records its bool/error and path-progress observations to
set truthful terminal state; `CopyFinished` alone is not success. Update host
and aggregate counters from exact `CopyProgress`, including unknown totals,
no paths, localhost no-op and failures. Preserve carrier queue/worker policy.
No nested per-worker terminal views.

`WithActivation` owns one host's complete raw-log view: dry activation and
repeat permission, activation/rollback helper, ordinary or carried profile.
Existing phase events set action/state. Activation remains sequential; a
multi-host overview does not create concurrency. Wrap `ChooseActivation` with
`WithPrompt`; plain confirm and health choices use the same suspension helper
only if a view is active. Health rounds close before their choice prompt.
Do not expand retries to failed real activation or suppress final child errors.

Use this one private reboot observation seam:

```go
type rebootProgress struct {
    State              string // reboot, waiting-down, waiting-up, up
    Elapsed, Remaining *big.Rat // Remaining nil for unlimited wait
}

func deployReboot(
    ctx context.Context, m Machine, wait deploy.WaitMode,
    ops deployProcessOps, progress func(rebootProgress) error,
) error
```

`RebootAndWait` opens a view for an admitted waiting operation and supplies the
callback; ordinary callers/tests may supply nil. Emit copied snapshots from the
existing reboot/probe loop only. The renderer animates between observations;
it never probes or owns a timeout. Elapsed/remaining calculations retain current
arbitrary-precision wait semantics. The existing uptime comparison alone proves
up; maintain whether down was observed for the phase label. NoWait, local/carried
skip, ordinary reboot-status handling, polls and sleeps remain unchanged.
Callback error returns through the existing owner before any later effect.

### Health standalone and deployment — imp2, integration by imp3

Imp2 owns a new `internal/core/health_presentation.go` and this shared function:

```go
type healthProcessFunc = func(
    context.Context, string, []string, []byte,
) (Result, error)

func (e *Engine) runHealthPresented(
    plan HealthPlan, deps health.Deps, process healthProcessFunc,
    stdout, stderr io.Writer,
) (HealthResult, error)
```

It owns one round's derived context, header/manual semantic progress, view
lifecycle and checked progress errors, calling `runHealth` exactly once. Reuse
`HealthMessages`, prior progress callback and current logging behavior. The
standalone command retains selection/initial permission and final CLI failure
decision. The deploy adapter retains round/subset choice and `RetainLog` policy.
No command-body confirmation is duplicated in `runHealthPresented`. Totals are
the admitted round's actual check count; failed attempts do not complete a bar,
and interrupted/unstarted work never passes. Finish/join the view before any
summary or retry choice. Preserve body/log-error precedence and final ordering.

Add explicit stderr to `HealthCheck` and private `healthCheck`, after stdout.
Imp2 supplies the exact `cli.go` call-site hunk to root/imp0. Imp2 delivers only
the replacement `RunHealth` closure hunk for `deploy_process.go` to imp3; it
must not edit that shared file concurrently. That closure builds the existing
plan/workers/process binding and calls `runHealthPresented`, returning its
Report and error. A retry starts a new round/view, not an overlapping one.

### Generation GC — imp5

Use the existing `gcView` interface and production `gcDependencies.Open` seam.
Change only the stream plumbing signatures as follows:

```go
func (e *Engine) generationGCDependencies(stdout, stderr io.Writer) gcDependencies
func (e *Engine) generationGCAdapter(
    stdout, stderr io.Writer, run generationGCStreamRun,
) gcDependencies
```

The TTY adapter maps `Register`, `Line`, `Advance`, `Finish`, `Flush` and `Stop`
onto the shared view; non-TTY uses existing `generationGCTextView`. A TTY view
returns true only after actual acquisition. Count deleted paths per host and
in aggregate with unknown totals; preserve progress lines and final stats.
The direct command and remove/rotate callback all pass their original stderr
to this same factory. Imp5 owns the single matching call in
`generationMutationDependencies` in `generation_mutation.go`, with no selection,
removal or retention changes. Keep GC's parser, task-local stream cancellation
and ordered worker join policy described above. Bind the view's failure signal
to each running task without leaving observer goroutines after execution.

Accepted GC integration refinement: keep `gcView` unchanged and let the
production TTY adapter additionally implement one private optional interface
containing `Begin`, `End`, `Err` and `Failed`. `gcRunTask` detects it once; text
views and existing injected views need no dummy lifecycle methods. `Begin`
admits presentation before child execution (failure prevents spawn); each
successful admission has exactly one `End`, after the child and stream callbacks
have settled, including cancellation and other early exits. `End` receives the
actual command result and the owning task error, so success, ordinary nonzero
failure and incomplete/interrupted work are distinct; summary text remains
display data and never determines state. Each admitted active task owns and
joins its own `Failed` observer before return; it cancels only that task's
derived context. `Err`/`Failed` expose the shared view's existing first-error
latch, without a second latch or watcher framework. Preserve the existing task
error precedence and ordered pool join/admission policy; `End` cannot replace
an earlier operational error. This optional interface is narrower than extending
mandatory `gcView` across unrelated text/test implementations and adds no
operation policy or public hook API.

### Parallel SSH — imp0, first consumer

Migrate the existing raw-file tail and completion bar into the shared owner;
remove duplicate rendering/resource logic once reached migration is complete.
Pass stderr explicitly through `SSH` and its private runner; root/imp0 owns the
corresponding `cli.go` call-site change. Preserve aggregate output, per-host
status, completion ordering, explicit input handling and inherited interactive
SSH. The shared view is not installed on interactive SSH or serial command
paths merely because their descriptors are TTYs.

## File ownership and integration order

| Owner | Reserved work |
| --- | --- |
| imp0 | New shared UI/core live files, ordered tail, SSH live integration/tests, `internal/core/terminal.md` and owning public live-view explanation; central `cli.go` stream-call integration with root. |
| imp1 | Build presentation/adapter/tests and `status_cli.go`; supply the exact Deploy Build closure/`deployBuild` hunk through root to imp3, without writing `deploy.go`. |
| imp3 | Sole physical writer of `deploy.go`, plus all `deploy_process.go`, `deploy_rollback.go`, copy/activation/reboot adapters/tests; apply imp1's exact build hunk and imp2's RunHealth hunk relayed by root. |
| imp2 | New health presentation file, health CLI/tests; deliver exact shared-file hunks rather than edit `deploy_process.go` or `cli.go`. |
| imp5 | GC adapter/presentation/tests and the single generation-mutation stderr plumbing hunk; no changes to mutation policy. |
| imp4 | Product/manifest/license/filter inspection and final configuration core-pin work after release; no module updates by inference. |
| lead | Plan/state/portal, release and shared-hunk coordination, ordinary commits/hooks, history inventory, independent review, actual verification and publication. |

First land the common owner with migrated SSH, then build integration and the
remaining operational capabilities. Other owners can prepare against the fixed
contract but must not copy alternate live types or work around a missing shared
implementation. Every capability includes its reached callers and tests. Keep
each checkpoint compiling; root coordinates shared-file staging and scope.
No dependency-only prelude, unused generic UI package, separate fixup stream or
packaging-only repair tail. The earlier removed unused constructors are not a
template to restore wholesale.

Public explanation belongs with core's terminal/live-view documentation and a
discoverable existing README link, owned by imp0/lead after facts settle. Explain
the eight families, context, progress meaning, controls, fallback and full-log
access. Correct any suggestion that the earlier library replacement already
restored all live views. Session design/history is not a substitute for that
project explanation. Root applies the writing guidance to public prose.

## Required acceptance

The actual source deficit is established; no new runtime result is claimed.
Existing9a checks and earlier SSH/installed receipts keep their original scope.
The following cases are acceptance work for the released implementation.

| Ruby source owner | Required production-path coverage |
| --- | --- |
| `cluster.rb:1322 do_build_group` | Standalone build, build-backed status and deployBuild; two groups, fetch/build counters and raw output while child still runs. |
| `cluster.rb:545 copy_to_host` | Sequential copy after permission, path/total update, no-op and failure; no later activation after refusal/error. |
| `cluster.rb:592 concurrent_copy` | One common view, multiple hosts, one finished/one blocked, changed/unknown totals, failure and empty work. |
| `cluster.rb:680 deploy_to_host` | Dry-first retry/skip/abort; real activation and profile; carried profile and auto-rollback helper; prompt remains unobscured. |
| `cluster.rb:910 run_health_checks` | Standalone plus deployment; failed attempt then success, retry-all/failed, incomplete states, final summaries and retained logs. |
| `cluster.rb:1072 run_ssh_command_in_parallel` | Live raw output/completion before batch completion, original final result/aggregate ordering and inherited-SSH separation. |
| `generation.rb:307 run_gc` | Real production TTY factory for direct GC and remove/rotate's reached GC; deletion counts, final stats, failures and original worker effects. |
| `cluster.rb:802 reboot spinner` | Waiting down/up, elapsed/remaining, observed-up success, timeout/cancel and no-wait/local/carried skip paths. |

Quick deterministic tests cover model snapshots and stable row identities,
unknown/zero/dynamic/huge counts, success/failed/incomplete/no-op states, Unicode
and ANSI/control input, partial lines/UTF-8, bounded large output, tiny/large
resize, short/erroring writers, failed construction, prompt suspension, queued
answers and exactly-once teardown. Include a file-order test with observer
notifications deliberately out of order: visible raw feed follows file offsets
and raw log bytes/capture results remain unchanged. Preserve all existing
process/log/permission/effect trace tests, including GC ordered-error tests.

Real PTY acceptance must reach public production adapters, not only injected
view fakes. A disposable local Nix/SSH/control child emits a unique line and
progress token, then blocks on an explicit release barrier. The parent observes
the correct context and updated screen while the barrier is closed and the
child is alive, then releases it and checks final status. This is required for
each live family; a transcript collected only after exit does not pass. Reuse
the existing PTY helper and disposable installed fixture owners; do not build a
generic harness or contact real hosts.

The common PTY matrix covers `SIGWINCH` during output and prompts, tiny
dimensions, each output independently redirected, `CONFCTL_TTY=0`, color-off,
queued answers, EOF/refusal, INT/TERM during child work and blocked prompts,
failure/retained effects, readable final output and no leaked child/renderer/
observer. Verify actual initial/final terminal state despite not intentionally
changing raw mode. Existing numerical parent/forwarded-child exit behavior is
preserved; do not reopen the signal policy. Non-TTY tests require useful plain
output and no terminal control sequences. Machine-consumed streams remain exact.

Run owning focused tests, format, compile and vet before committed independent
review. Review includes architecture/duplication, source completeness, lifecycle
and all seven call sites plus reboot, and complete branch history with NO
MIGRATIONS. Only then run root's monitored race, native x86+ARM, normal/prototype/
docgen/helper products and installed CLI acceptance. Expand existing checks for
these cases; do not infer new family success from the old24-case receipt or
earlier packages. Preserve failures and exact source/input bindings.

## Downstream, compatibility and recovery

Prefer a normal configuration **core flake pin update only**. Retain
`github.com/vpsfreecz/confctl v1.0.1-0.20261016133431-9a66641eb45e` in site
`extensions/go.mod`, its exact sums, vendor/proxy hashes and current license
installation. This follows actual source ownership:

- `mkConfigDevShell` selects core/checker from `self`, but accepts the site's
  module source/proxy separately through `hookGoModules`.
- Hook descriptors bind that module's exact manifest presence/hashes and its
  supplied immutable proxy; they do not compare the SDK revision to `self.rev`.
- The registry binds ten configuration paths and the site executable, without
  requiring identical SDK/core commits.

Before adopting, bind all five `extension/` files, the protocol implementation,
root module graph and site manifests to the accepted9a content. The TUI scope
must not change them. If a concrete incompatible dependency/API change becomes
necessary, refer it through lead; do not silently repin the SDK. No need for a
new public Go module acquisition merely because private core source changed.

Generate the final core pin through the existing owning command, preserving
unrelated channel/input/follows nodes. `flake.lock` belongs to the registry's
bound paths, so the source/registry and new tools/checker identities can change
even with identical SDK files. Rebuild/review the resulting bindings and use
normal explicit trust; do not transplant a stale registry. Retain dependency
hashes only with exact content binding, not a claim that every old store output
is unchanged. Verify new core plus existing site commands/protocol, shell and
offline hooks. Product outputs rebuild with source and retain notices, closure,
native/cgo/helper contracts.

No stored state, migration, wire protocol, remote command, host/node update or
rolling-upgrade coordination is introduced. Existing refs preserve rollback and
operator testing availability. Root owns later ordinary feature publication and
final history/pin consolidation; merge and production activation still require
their existing explicit direction. DESIGN_READY does not mean implemented,
reviewed or accepted in a PTY.
