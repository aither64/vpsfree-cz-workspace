# GC worker resource disposition

**Recommendation for lead acceptance:** keep max-concurrent-gc's existing
arbitrary signed Integer input and its nonpositive no-work behavior. For a
positive request, create at most as many GC workers as there are actual queued
GC tasks. Compare the complete integer with that task count before converting
to a native integer. Keep the default at 5.

This is an intentional resource-policy change, not Ruby thread-allocation,
failure, timing or terminal-output equivalence. It removes unused worker
creation/join and the resource failures that those unused workers can cause.
It does not reject zero/negative requests, mark unrun work successful, change
the GC target set, or import health/copy's positivity correction. Lead must
read and accept this disposition before affected execution is enabled.

This sole new brief narrows the open worker decision in
[go-generation-retention-design.md](go-generation-retention-design.md).
RT1 is frozen at reviewed 3d3a0027459489e7efc2d3b99c0e46de888054a7, with no
findings as reported by lead. Reviewed R1/B1a, R2, B1b and generic JSON remain
unchanged. Imp3 retains exclusive core/CLI/Process ownership; this document
assigns no source work and enables no public leaf. Immutable 707c563 remains
observed, unaccepted reader context, not an integration handoff.

## Inspected owners and scope of conclusions

Original source and accepted registry context were read through immutable
e813d3d445cb47d00ca90757ce4991374b056216 objects:

| Owner | Relevant contract |
| --- | --- |
| lib/confctl/cli/app.rb:458-459,486-487,506-507 | Integer flag, metavar n, default 5 for generation rm, generation rotate and collect-garbage. |
| lib/confctl/cli/generation.rb:11-120,273-363 | Target selection, confirmation, preceding removals, Nix construction, header, branch-specific queue/UI setup, normal-result collection and flush/error order. |
| lib/confctl/parallel_executor.rb:5-42 | Exact requested Thread.new loop, FIFO nonblocking queue pop, sequential joins, completion append under a mutex; no worker cap. |
| lib/confctl/cli/log_view.rb; lib/confctl/ui.rb | TTY condition, view start/stop and unconditional one-second flush when called. |
| lib/confctl/nix.rb:19-25,306-309; settings.rb; system_command.rb | Nix setup accesses before workers and conversion of completed GC status to success?. |
| lib/confctl/nix_collect_garbage.rb; std_line_buffer.rb | Per-task literal GC command, separate stream buffering/tail flush and the two already accepted progress corrections. |
| lib/confctl/machine_list.rb; machine.rb:108-117,187-188 | Ordered task set, runnable filtering, first/empty behavior and machine display name. |
| internal/cli/{registry,parser,builtins}.go; parser_test.go:96-129 | big.Int Value ownership, exact integer admission, raw invocation retention, repeated-option and default behavior. |

Reviewed private HC source is
f8c7f5f9bff46eb475fd31468e6c280d4512ac4f:
internal/health/check.go:77-89 and run.go. The completed
[HC review](go-health-hc-review.md), not just its packet, reports the bounded
no-finding review and preserves public integration limits. Its WorkerCount
rejects nonpositive values and bounds positive requests by check count; its
runner has health-specific cancellation and input-ordered reports. Neither
function nor scheduler is a GC implementation to reuse.

The accepted deploy-copy decision is in
[the current next-units brief](go-completion-next-units-design.md), “Deploy
convergence”; original copy queues are in cli/cluster.rb:569 onward.
It rejects nonpositive requests before copy/activation, because zero source
workers could let activation follow uncopied targets. This document does not
invent a reviewed Go deploy implementation or enter an owner's worktree to
find one. HC/copy provide relevant, deliberately different contracts.

All findings here are source analysis. No Ruby, Go test, Nix, GC, provider,
helper, host, signal, TTY or package process was run for this task. Existing
fixtures, Expected, normalizers and captures remain historical evidence,
without revised goldens.

## Integer admission stays with the existing registry

The three GC options have type Integer and default 5. Preserve the existing
OptionParser-compatible admission rather than using Atoi, ParseInt, a decimal
generation-selector parser or a float:

- Signed decimal, leading-zero octal, binary/hex and the already admitted
  underscore forms are accepted; the value has arbitrary precision.
- Existing tests include 010 -> 8, -010 -> -8, +0X1_A -> 26, -0b100 -> -4,
  0_10 -> 8, 1_000 -> 1000, -0 -> 0 and both signs beyond int64.
- Whitespace, fractional/exponent forms, invalid octal digits such as 08,
  0o10/0d10, malformed separators, a bare sign and missing flag values retain
  the parser's existing errors. Do not broaden syntax just because big.Int
  can accept an extra spelling.
- Both --max-concurrent-gc=VALUE and a separate VALUE work. The latter consumes
  a negative value as the flag argument. Repeated options use the last parsed
  value. Presence, first encounter, default and RawArgv stay intact.
- Options after the first positional argument or -- retain the existing
  literal-tail/handler behavior; the worker helper must not scan argv again.

Keep the full requested integer in invocation/log data. A worker count is a
derived execution value, not a rewrite of the parsed option to the task count.
Clone numeric storage only if mutation is needed; this calculation can borrow
a read-only *big.Int. There is no new numeric limit or public validator.

## What the original executor actually does

The source run method is:

~~~ruby
thread_count.times do
  threads << Thread.new { worker }
end
threads.each(&:join)
retvals
~~~

Each worker pops a queued block nonblocking, runs it, then appends its return
value under a mutex; an empty queue raises the rescued ThreadError and that
worker returns. The queue is populated completely before run is called.

For a positive R, the source attempts R thread creations even if N tasks is
zero or less than R. It does not wait for one worker to finish before creating
the next. Workers can dequeue, complete or fail while the creating loop is
still running. A thread-creation failure can therefore occur after real GC
effects; the run method has no rescue/ensure around that creation loop.
Reproducing surplus resource exhaustion is not necessary to preserve the
declared maximum number of concurrent GC processes.

For R<=0, Integer#times enters no block: no GC worker is created, no queued
block runs, no worker join occurs and the result array is empty. This means no
GC child, progress callback, per-host done/error summary or failed-host result
from the queued work. It does **not** mean the whole invocation had no effects
or that every selected host was collected.

Normal per-task outcomes and exceptions differ:

- Completed GC success returns nil from the task; completed ordinary GC
  failure prints/finishes its failed status and returns the host name. Both
  are appended after the task's output/summary and compacted after normal
  executor return. Ordinary failure does not stop other queued work.
- Failed host names follow successful result-appends, hence task completion
  order under the result mutex, not target order or worker number. Do not sort
  them or manufacture results for unrun tasks.
- A raised block exception exits that worker before its result append.
  Source joins are visited in worker-creation order, so an exception reached
  through join is not the normal false-result list or necessarily the first
  wall-clock failure. A preceding join can wait first; later joins and the
  normal result/flush path are skipped if a join raises.
- Other workers may already be active when a creation/join exception is
  raised. This source shape does not prove those remote effects stopped or
  that resource cleanup completed. The numeric policy does not authorize a
  new retry, false-success conversion or health-style fail-fast scheduler.

The Go child runner/waiter remains the existing Process owner's responsibility.
Later integration must retain distinct infrastructure errors, existing
cancellation ownership, no double wait and truthful partial effects. Do not
reuse HC's first-error cancellation/input-order result semantics merely because
its count arithmetic looks similar. Native Ruby thread/Go goroutine timing,
exception teardown and remote termination equality are not established by
this count decision or by scripted tests.

## Preserve setup and no-work observable behavior

run_gc constructs Nix **before** forming its header. Nix.initialize resolves
ConfDir and reads Settings.instance.max_jobs unless supplied; the settings
reader may evaluate settings when not already cached. It then constructs its
SystemCommand wrapper. All ordinary command selection/confirmation/log setup
and any preceding removals have already happened.

Consequently, R<=0 is not an early command refusal, dry-run mode, guarantee of
no Nix-related setup, or permission to skip prerequisite access/error points.
A setup error can still fail a no-work invocation. Do not infer that zero GC
callbacks implies zero child activity across the entire original CLI path.

Ui.tty? is false when CONFCTL_TTY=0, otherwise it requires both stdout and
stderr to be TTYs. Preserve that policy; the numeric helper has no terminal
detection or output API.

| Reached run_gc path | Source ordering and no-work result |
| --- | --- |
| Non-TTY, N>0 | Nix setup; header; construct executor with requested value; enqueue all machine callbacks in order; run; compact failures; raise if any. R<=0 leaves an empty result, prints no per-host summary and returns normally if setup succeeded. |
| TTY, N>0 | Nix setup; header; LogView.open/start; Multi construction; executor construction; register every per-host bar and enqueue its callback; run; compact failures; LogView.flush; aggregate-error check; view stop via open's ensure after the block. R<=0 still reaches registration/flush/stop but runs/finishes no job bar. |
| Reached run_gc, N=0 | Header uses machines.first.to_s, which is nil.to_s: the color-free text is exactly "Collecting garbage on " (trailing space). Non-TTY puts adds LF; TTY header appends LF. Source positive R still creates/joins R idle workers. The proposal uses zero; outer setup and UI order stay. |

LogView.flush is literally sleep(1). It is reached after a **normal** executor
return, including an empty result and ordinary failed-host results, before
the TTY aggregate error is raised. It is not reached after an exception from
executor.run. When enabled, the view also owns feeder/renderer threads, WINCH
handling and their stop/join behavior. Zero GC workers does not eliminate
those view resources or guarantee an instant return.

Do not synthesize a final passed/done label, finish an unrun bar, print an
extra no-work warning, or change command success solely because R<=0.
Successful no-work completion is preserved as a historical limitation, with
clear documentation. Exact renderer bytes and native view lifecycle remain
later core/UI verification, not facts observed in this task. Tests inject
view/flush events without an actual terminal, sleep or background thread.

Keep source preamble failures at their normal access point. In particular,
do not return solely on taskCount==0 or request.Sign()<=0 before the header,
view, registrations or normal-result flush. The pure count helper belongs
just before worker creation, after this setup; it does not own those steps.

## Recommended resource calculation and visible differences

Let R be the admitted request and N the actual already-built queue length:

~~~text
R <= 0             -> W = 0
R > 0 and N == 0    -> W = 0
R > 0 and N > 0     -> W = min(R, N)
~~~

N means the GC tasks actually selected for this run, after the caller's scope,
changed-host, carrier, target and collectGarbage rules. It is not the earlier
selected machine count, generation count, number of cores or a global limit.
Do not recompute or deduplicate the tasks in the numeric helper.

| Input | Source worker creations | Proposed Go GC workers | Behavioral assessment |
| --- | --- | --- | --- |
| R<=0, any N | 0 | 0 | Preserve the no-work result and outer source setup/UI effects. |
| 0<R<=N | R | R | Keep the requested logical concurrency and queue/result policy. Ruby/Go scheduling is still not identical. |
| R>N>0 | R | N | Intentional removal of surplus worker creation/join and its resource-failure opportunities. Same upper bound N on useful concurrent tasks. |
| R>0, N=0 | R | 0 | Intentional removal of all idle workers; preserve the reached run_gc preamble/normal-return/TTY flush. |

The change can make an invocation finish successfully where Ruby would fail
creating unused threads. It can also change elapsed time, scheduling,
interleaving and the point at which a resource error occurs, even for small
defaults such as R=5,N=1. Do not promise identical partial effects in such
resource-failure cases. No new duplicate task or task retry is introduced.
For normally completing callbacks, each task is still offered once in FIFO
dequeue order; concurrent starts/completions can interleave. Effective capacity
remains min(R,N), not a guaranteed number of simultaneous live children.

This bounds worker allocation by useful queued work. It is **not** a universal
resource bound: an enormous real selected task set can still be expensive,
as can the queue and UI bars. The proposal adds no arbitrary global cap,
batching, adaptive scheduler, timeout, backoff or recovery mechanism. Do not
try to validate it by allocating enormous workloads.

Preserving literal R worker allocations would retain an avoidable exhaustion
path and make every positive value require a native representability/resource
refusal policy. Rejecting nonpositive values, or rejecting R>N, would add
user-visible refusals where the source otherwise returns or does useful work.
The proposed useful-task cap is the smallest change that keeps all admitted
integer values meaningful without requiring enormous unused pools.

HC and deploy copy intentionally reject <=0 because their prior no-work paths
could claim health success or proceed to activation. GC's explicit preserved
no-work result has no analogous “all hosts collected” per-host summary. Keep
that difference documented; do not use the new helper to change HC/copy or
widen a universal WorkerCount API.

## Later implementation boundary

When lead selects the exclusive GC core unit, put the unexported decision in
new internal/core/generation_gc_workers.go with tests in
generation_gc_workers_test.go. The public generation/GC coordinator belongs
in internal/core/generation_gc.go and its scripted tests, integrated only by
the retained exclusive core owner. These are prospective paths, not a current
source assignment or a new package/framework.

Use the following narrow signature:

~~~go
func gcWorkerCount(request *big.Int, taskCount int) (int, error)
~~~

Nil request or negative taskCount is an internal adapter error, not “default
five” or successful no-work. The actual registry always supplies a numeric
default/value and taskCount is len(the completed queue). Do not turn internal
shape checks into a new public integer constraint.

Implementation sequence:

1. Check the two internal preconditions. Do not modify request.
2. Return 0 for request.Sign()<=0 or taskCount==0.
3. Build an exact comparison integer from nonnegative taskCount, for example
   new(big.Int).SetUint64(uint64(taskCount)).
4. If request>=that integer, return taskCount directly, including equality.
5. Otherwise 0<request<taskCount<=native MaxInt establishes representability.
   Only here convert request.Int64() and then int. No earlier Int64/Uint64
   conversion, IsInt64 refusal, saturation, int wrap or float64 intermediate.

The caller retains the original requested value at the executor-construction
point. It registers/enqueues every source task first, calls the helper at the
run boundary, and starts W workers through its existing owned implementation.
An internal count error must not be replaced with a fake success or minimum
worker. W=0 skips only worker creation/job execution/worker waits; continue the
normal empty-result control flow above.

Do not return one result per unrun task, preload a failure table in inventory
order, or “finish” all bars after joining. Normal result collection stays
completion-ordered. Keep source task-local end_stats and output before its
result append. A normal false result is aggregated only after the rest of
the normal queue work completes. Infrastructure errors follow the separate
existing Process/owner path; no success-tail flush or ordinary failed-host
aggregation is manufactured for an exceptional executor return.

No changes to internal/cli/{registry,parser,builtins}.go are needed for the
numeric policy itself. Later leaf integration may add owning help prose and
availability/routing under the exclusive handoff. Preserve logging of original
numeric values, current argument admission and all ordinary Process callers.
No generation reader/writer/remover, R2, B1b, decoder, public SDK, helper ABI,
Nix option or package dependency change is required.

## Caller and progress boundaries retained exactly

The worker helper applies only once the original caller reaches run_gc:

- Standalone collect-garbage uses selected runnable machines
  (!carried and target non-nil); an empty set raises
  "No machines to collect garbage on" before confirmation/run_gc, even with
  a nonpositive request. No extra managed filter or local-host GC route.
- generation rm completes confirmed sequential unified destruction and
  successful changed-host tracking first. Local removal precedes its remote
  half. Only remote && gc selects post-GC. Map carried machines to carriers,
  skip missing effective targets and deduplicate effective names in inventory
  order. It calls run_gc even if this final GC set is empty.
- generation rotate plans remote deletions before local, confirms, then
  destroys in that order. Post-GC requires remote && gc and the literal
  effective-machine buildGenerations.collectGarbage OR global
  hostGenerations.collectGarbage policy. It calls run_gc only when final
  targets remain. Do not fix that lookup as part of worker arithmetic.
- Earlier empty generation selection, declined confirmation, failed deletion
  or disabled remote/gc returns/refuses before the pool. A zero worker value
  never bypasses confirmation or undoes earlier removal effects.

Core retains literal nix-collect-garbage dispatch through existing
Nix/MachineControl/Process and the sole waiter. Preserve separate raw stdout/
stderr, line-buffer callback order, child-status-versus-infrastructure errors
and task-local summaries. NixCollectGarbage flushes stream tails only after
execute! returns normally, including a completed nonzero result; it does not
success-flush after an exception. This is distinct from LogView.flush.

Keep exactly the two already accepted intentional GC progress corrections:
expose raw Progress.line, and count a path only when the deleting-store-path
pattern matched. Ruby initializes @path=false while path? tests !nil?, and
its callers read an absent line accessor. Preserve raw logging and the last
matching "N store paths deleted..." end_stats; other lines do not advance
the path counter. Do not infer an extra correction to worker zero behavior,
failure ordering or presentation from those two accepted fixes.

Normal failures retain completion-ordered names and the existing literal
"Gargabe collection failed on: ..." spelling. Both source branches already
collect failures; there is no missing-variable fix to add. Keep command log
retention/success-close handling with its owning core error path. A no-work
normal return is not a claim that store paths were reclaimed.

## Finite verification brief

Tests below are future source work, not execution authorized by this design.
They use the actual registry/parser, the pure count helper and scripted
callbacks/view events. No GC, Nix, Ruby, provider, SSH, helper, host, terminal,
network, package or enormous worker/process launch is needed.

### Parser and pure decision

Add a GC-specific regression using the existing registry. For each of
generation rm, generation rotate and collect-garbage, check default5,
equals/separate arguments, repeated values and original invocation logging
values without executing handlers. Cover 0,-0,-1,+5,010,+0X1_A,-0b100,0_10,
1_000 and signed values beyond int64. Keep invalid syntax expectations such
as 08,0o10,1__0,1.0,empty/whitespace and missing argument. Assert parse errors
precede any task callback and do not rewrite historical parser fixtures.

Pure gcWorkerCount table with task counts only 0,1,3:

| Request examples | N=0 | N=1 | N=3 |
| --- | --- | --- | --- |
| negative huge, -1, 0 | 0 | 0 | 0 |
| 1 | 0 | 1 | 1 |
| 2 | 0 | 1 | 2 |
| 3 | 0 | 1 | 3 |
| 5, positive beyond int64 | 0 | 1 | 3 |

Check nil/negative internal preconditions, unchanged request storage, exact
equal-bound branch and repeated calls. A beyond-int64 value is a short literal
big.Int, never an allocation instruction. The test supplies a count rather
than allocating a count-sized array for numerical edge checks. A pure native
MaxInt bound check, if useful, likewise creates no queue or workers.

### Scripted order, no-work and failure checks

Use finite tasks A,B,C and an event recorder at the existing private callback/
view boundary. Tests need no real stdout TTY, sleep, signal handler or child.

1. Non-TTY R=0 and a large negative value with tasks: setup, header, queue A/B/C,
   choose W=0, empty result, normal return. Assert zero execute/progress/
   per-host-summary events and zero worker start/wait events.
2. TTY-shaped R=0: setup, view start, Multi/register A/B/C, queue, W=0, empty
   result, view flush, view stop. Record the flush request without sleeping;
   no task bar advances, terminal done labels or task bar finishes. A forced
   setup/register failure remains an error at its original point.
3. Empty final rm GC set with R=5 and positive huge: exact trailing-space
   header, W=0, normal outer events; TTY-shaped case retains flush/stop.
   Source-derived comparison says old R idle starts become zero, explicitly.
   Do not add the standalone empty-selection error to this path.
4. Standalone empty targets fails before run_gc; rotate empty final GC targets
   never constructs its GC Nix/UI/pool; rm with disabled gc or failed removal
   never enters it. Test carrier dedup changing N independently of requested R.
   R<=0 after successful removal retains the recorded removal prefix.
5. Positive requests 1,2,5,huge on three fake tasks: W=1,2,3,3. A finite gate
   schedule proves at most W callbacks active and each queued identity offered
   once. Workers consume FIFO identities, but do not require identical wall-
   clock start/completion order from two language runtimes.
6. Force B false, C false, A true in that completion order. Confirm B/C
   task-local summaries precede their appends; aggregate is B,C after all
   normal work, with exact typo retained. W=1 gives serial task/result order.
   TTY-shaped normal failures flush the view before the aggregate error.
7. Script an exceptional task/worker wait: no fabricated ordinary false
   result, done label, normal aggregate or success-tail flush. Preserve the
   ordered-join distinction: an earlier outstanding worker can be waited
   before a later worker's exception is surfaced. Worker resource/setup
   exceptions retain prior recorded effects and do not trigger retry.
   This tests source control flow and count placement, not native thread
   allocation failure or existing Process teardown.
8. Stream/progress fixtures keep stdout/stderr separate, partial tails,
   ordinary nonzero versus exceptional return, a matching deleting-path line,
   an unrelated line and a final store-path count. Assert precisely the two
   accepted progress corrections and task-local end_stats behavior; do not
   normalize all lines into deletion events.

For positive scripted concurrency, use at most three callbacks, explicit
gates/recorded scheduling, and no real-time sleeps. Do not add a worker factory
or generic scheduler abstraction solely to inject a million-thread failure.
Count decisions and finite operation traces provide the relevant evidence.
Source resource-failure differences are documented, not “tested” by exhausting
memory or OS threads.

Known quick checks after implementation are focused tests/vet for the affected
core and CLI packages plus gofmt and existing Process/health regressions in
declared tools. Commit the coherent affected source/prose unit and obtain
independent review before any longer checks. No new test, compiler or package
command was run while writing this brief. Later actual TTY/cancellation/
package/provider gates need their own bounded watcher-owned verification;
this policy does not resolve I2 or prove remote termination. Ordinary private
source progress remains independent of those gates.

## Compatibility, prose and recovery

CLI names/default/admitted values, persisted generations, Nix options,
helper/profile protocols and package interfaces stay unchanged. No coordinated
fleet upgrade, state migration or new dependency is needed. Switching tool
versions changes idle-worker allocation for R>N; disclose that resource
difference without claiming failed allocation reproduces the same partial
effects. Neither version switch nor an error recreates deleted generations,
restores roots or reverses completed GC.

When public behavior is implemented, the exclusive owner updates the existing
GC command descriptions/help through the registry/docgen route and the
README generation/GC explanation: the value is a maximum, positive workers
are limited to actual GC tasks, and nonpositive values run none while normal
setup/confirmation and prior removals still happen. Do not call this a dry-run
option or guarantee no evaluation/UI work. Explain that a normal no-work exit
does not certify reclamation. The retention/root/rollback guide retains its
existing partial-effect and lost-closure limitations. Lead performs the main
user-facing writing pass.

Keep the distinction from HC max-jobs and deploy max-concurrent-copy explicit:
those accepted contracts reject <=0. Do not alter their owning docs or
implementation for this GC decision. Add separately labeled GC tests and
source-derived expectations; leave historical Expected/fixtures/normalizers/
captures untouched.

The next lead action is to accept or reject the concrete R<=0 preservation
plus positive min(R,N) resource policy above. On acceptance, the future
exclusive GC core assignment consumes this helper and its finite tests along
with the already accepted retention/progress/caller contracts. There is no
remaining numeric representability gap for an actual native-sized task slice.
Actual UI, child, provider and package behavior remain separately verified
integration obligations; no affected execution is enabled by authoring this
document.

Only this new tracking file is authored. Other designs, state/plan, application
source, portal, frozen owners and handle79393 stay untouched. No tracking
commit, artifact-registration retry or session lifecycle action is selected.
The session remains open.

Stable session portal:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
