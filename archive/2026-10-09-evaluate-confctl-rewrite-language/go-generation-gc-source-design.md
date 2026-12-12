# Private generation GC source unit

The next coherent source unit is six new files in the existing internal/core package: a private GC coordinator, its finite worker pool, its stream/progress adapter, and their owning tests. It accepts an already selected ordered task slice and injected setup, child execution and presentation operations. It does not add an Engine method, enable a command, select machines, remove generations, open a real terminal or start a production process.

Lead accepted this file split and the owned teardown policy described below in the current assignment. The worker count policy and the two progress corrections were already accepted. The complete brief still requires lead inspection and a separate implementation assignment; this document is not source or execution authorization.

## Scope, dependency and ownership

Recommended isolated source base: ac2afe17ebc9722e3d6a02540465b5eb367ed6a1 from the canonical repos/confctl.git. Read original and inherited core context only through that immutable object. No active owner working tree or index is an input. The allowed e813d3d445cb47d00ca90757ce4991374b056216 remains the reviewed writer/reader dependency, not a reason to duplicate its generation code.

| New file | Private responsibility |
| --- | --- |
| internal/core/generation_gc.go | GC-only task/view/dependency types, reached setup and presentation order, one-task execution/summary, normal aggregate and cleanup precedence. |
| internal/core/generation_gc_workers.go | Exact integer resource calculation, FIFO admission, finite workers, completion-ordered ordinary failures, creation-ordered error observation and owned cancel/join. |
| internal/core/generation_gc_progress.go | Separate stdout/stderr byte buffers, raw line/path classification, complete-line drain order and normal tail flush. |
| internal/core/generation_gc_test.go | Scripted setup/view/execute traces, reached empty-task behavior and partial-output/error order; no duplicate caller selection policy. |
| internal/core/generation_gc_workers_test.go | Pure count and finite scheduling/ordered-join/cancellation tests. |
| internal/core/generation_gc_progress_test.go | Exact byte/chunk/path/summary/tail tests. |

All new identifiers are unexported and GC-specific. Existing Machine and Result are reused. There is no new package/module dependency, go.mod/go.sum edit, worker framework, public SDK, configuration knob or Process abstraction. The root module at this source is github.com/vpsfreecz/confctl, go 1.23; this design does not select a different compiler or tool recipe.

The isolated assignment must leave every pre-existing file unchanged, including Engine, generation.go, CLI, registry, log, Process, SSH, native UI and all generation reader/writer/remover files. Imp3 retains current C-R and later exclusive shared-core ownership. This preserves the suggested core/generation_gc{,_workers}.go home; the third new file merely gives the GC line parser its own bounded owner.

Frozen RT1 3d3a0027459489e7efc2d3b99c0e46de888054a7 owns PlanRotation and Writer.Remove. Do not reimplement their selection, roots, record deletion, timestamp or partial-state rules. R2, B1a/B1b and generic JSON are unchanged. This private runner needs no RT1 cherry-pick, production root/login provider, Nix evaluation, B1 build service, remote generation decoder or helper package. Later core composition supplies tasks only after those actual consumers have done their work.

## Accepted authority and source facts

Read the complete accepted [Stage4 design](stage4-design.md), [worker disposition](go-generation-gc-worker-disposition-design.md), [worker acceptance receipt](evidence/go-generation-gc-worker-policy-acceptance-v1.json), and [retention design](go-generation-retention-design.md). Relevant stream ownership is in the accepted [B1 core adapter design](go-build-core-adapter-design.md).

Exact input identities:

| Input | Bytes | SHA256 |
| --- | ---: | --- |
| stage4-design.md | 23000 | 59977a821544234311e1e4c8b0dd224d75545682a7db23e38cd3e14ccca6eda3 |
| go-generation-gc-worker-disposition-design.md | 27606 | 721b2da80fbc176e55d95417a0dd83248a960f838591642e828a238855bc726d |
| evidence/go-generation-gc-worker-policy-acceptance-v1.json | 1971 | 63e657de1f1dd334433ad13db723f8b8a438f5b210731970d521dc9918182d42 |
| go-generation-retention-design.md | 34051 | 7270a4c3cdb6cba64e5d24d99ec56872a96b556ae6ae2055a7d772efd7285ff7 |
| go-build-core-adapter-design.md | 37257 | f71e328b5068f3abb39c423d0f9b3213bd87a2eaf0a97412ab24ea705c586543 |

The older unresolved worker text in Stage4/retention is superseded by the exact worker acceptance. Their prospective logname/no-USER root-provider wording is also not a current nomination: accepted B1-L preserves the actual libc getlogin/USER-on-null behavior. Neither root provider is called by this private GC unit.

All application source facts here are static readings of ac2afe17ebc9722e3d6a02540465b5eb367ed6a1:

| Source owner | Contract used |
| --- | --- |
| lib/confctl/cli/generation.rb, especially 11–120 and 273–363 | Three callers, source setup/header, non-TTY/TTY task presentation, summary and aggregate ordering. |
| lib/confctl/nix.rb:19–25,306–309 | One Nix construction before header; collect_garbage returns run!.success?. |
| lib/confctl/nix_collect_garbage.rb | One literal command, per-task buffers, raw Progress, normal-only tail flush. |
| lib/confctl/{parallel_executor,std_line_buffer,line_buffer}.rb | FIFO dequeue, completion append, ordered joins; paired line drain and both unconditional final strings. |
| lib/confctl/cli/log_view.rb; lib/confctl/ui.rb | Both-stream TTY policy, console lock, live resources, normal one-second flush and stop. |
| lib/confctl/{machine_control,system_command,machine_list,machine}.rb | Existing local/SSH dispatch, ordered machines and name display. |
| internal/core/{process,log,engine,model,generation,command_registry,cli}.go | Existing result/status, runner/waiter, raw captures, Engine settings/logs and current integration boundary. |
| internal/cli/{builtins,registry}.go | Already declared flags/defaults and arbitrary-precision value ownership; no new parser. |

Useful immutable raw owners are generation.rb, 10842 bytes/SHA256 1b9afb71d123b90ae06178a022510aa3be65b316c108203a80496e72d7aed2de; nix_collect_garbage.rb, 1264 bytes/2512f7d701bc48d158494af34b3e7a57317cb3c010ba60eef21f78ed91b20afa; parallel_executor.rb, 715 bytes/dbd55c05dcd09d173fb2c67cfedf30f3e5d7ea21af9cd20729f9a15f7d74eecb; std_line_buffer.rb, 958 bytes/ac3116b31c3106e18b01d739cc05ce67d04345e4b203c9627483354713587305; and inherited process.go, 3159 bytes/3b9f3b2d355a5e2d9686fa1b1cc33ec7374ce267282cce4f66630153a73edc0c.

No Ruby/Nix/provider/child/GC/native observation was made for this brief. In particular, source reconstruction of callbacks is not byte equivalence of a real terminal or proof of remote cancellation.

## Concrete private API

The source unit implements the following narrow shape; these are package-private contracts, not public extension objects:

~~~go
type gcTask struct {
    Host    string // original ordered map key used by summaries/failures
    Machine Machine // existing effective connection machine
}

type gcExecute func(
    context.Context,
    Machine,
    []string,
    func(stdout, stderr []byte),
) (Result, error)

type gcViewSpec struct {
    Header       string // complete color-free header, without added LF
    Count        int
    FirstMachine string // first Machine.Name, empty when Count == 0
}

type gcView interface {
    Register(index int, host string) error
    Line(index int, prefixedRaw string) error
    Advance(index int) error
    Finish(index int, text string) error
    Flush(context.Context) error
    Stop() error
}

type gcDependencies struct {
    Prepare func(context.Context) (gcExecute, error)
    Open    func(context.Context, gcViewSpec) (view gcView, tty bool, err error)
}

func runGenerationGC(
    ctx context.Context,
    tasks []gcTask,
    request *big.Int,
    deps gcDependencies,
) error

func gcWorkerCount(request *big.Int, taskCount int) (int, error)
~~~

Prepare represents the one reached Nix/ConfDir/settings/SystemCommand setup; it returns the invocation's prepared execution closure. It does not execute a GC task. Open owns the selected non-TTY header write or TTY view/Multi startup. The private coordinator passes semantic strings; production color and terminal resources stay with their existing owners.

Machine values and the task slice are borrowed read-only through return. Do not collapse Host and Machine.Name: the header uses the first machine's name; task prefixes and failure aggregation use its original map key. No new hostname validation, sort, deduplication, carried-machine resolution or managed filter belongs here. No mutation of the borrowed big.Int or option value is allowed.

Open returns a view usable for the selected branch. For non-TTY only Line and Finish are used after the header; Register/Advance/Flush/Stop are not invoked. For TTY, Open starts the view and creates Multi before returning; all subsequent registrations, flush and stop are owned by the coordinator. On an Open error, Open must release anything it partially acquired before returning its unchanged primary error. It must not return an error plus resources that require an unexpressed cleanup obligation. This is a local constructor rule, not transactional GC.

GC callbacks can return errors. Invalid private dependency binding is a reached adapter error, not a new public input rule: Prepare/Open are checked at their own call point, a nil prepared Execute matters only when a task is actually entered, and an absent view after successful Open is an Open-boundary error. Do not eagerly validate unused execution callbacks, all machine targets or every UI operation before setup. A production adapter must supply all operations it can reach.

Line and Finish receive complete semantic strings with the host prefix. Non-TTY writes use Ruby puts behavior: append one LF only if the string lacks a final LF. TTY Line passes the raw prefixed text to the live-view owner, which retains its source strip/tab/display treatment; it is not written to stdout through a second path. Finish is one operation so TTY format assignment and bar.finish occur under one console lock.

Open/Register/Flush/Stop are coordinator calls. Workers may call Line/Advance/Finish concurrently across tasks; view adapters must use the existing console/resource locks. A task's feeds and finalization are serialized. Do not serialize an entire multi-host child run behind the UI lock, hold the queue lock during a callback, or add a global runtime/UI lock.

The runner has no report claiming every selected task completed. Its error is either the unchanged reached infrastructure/cancellation/presentation error, the source aggregate for ordinary failures, or nil. Per-task output and actual completed Result captures retain their ordinary owners. The private worker helper may return the accumulated failed-name slice alongside an error for testing/coordination, but exceptional coordinator return never converts it into the normal aggregate. No entries or done labels are fabricated for unstarted work.

## Reached setup and normal execution order

1. An already cancelled entry context returns its cancellation error. Otherwise call Prepare once. Its failure returns before header/view/queue/GC execution. Production Prepare must preserve ConfDir then settings/max-jobs then command-wrapper construction at the original access point, even if the requested workers will be zero.
2. Construct the header from the actual supplied task count. For N>1 it is exactly "Collecting garbage on N machines". For N<=1 it is "Collecting garbage on " plus FirstMachine; N=0 retains the final space. Do not substitute "0 machines" or an empty-target error.
3. Call Open. Its production adapter formats source colors and applies Ui.tty?: CONFCTL_TTY=0 disables; otherwise both stdout and stderr must be TTYs. Source NO_COLOR/color policy stays with that owner. Non-TTY prints the header with puts. TTY opens header plus LF, bright "Live view", size auto, reserved_lines=N+8, then Multi format "Collecting garbage [:bar] :current", width80.
4. For each task in input order, TTY Register uses "host [:bar] :current", then its job enters the FIFO queue. Non-TTY just enqueues. No worker starts until all registrations/enqueues are complete. A registration failure retains the earlier header/bars, starts no GC task, skips normal flush and stops an opened TTY view.
5. At the run boundary calculate W using gcWorkerCount with the completed queue length. Do not return early for N=0 or R<=0 before the previous steps. Source executor allocation is inert metadata before queueing; the Go count calculation does not need to mimic an allocation of R idle workers there.
6. Start W owned workers, each repeatedly taking one FIFO task. Run one child per entered task with a fresh task-local progress parser and context. Ordinary status success/failure finishes that task's presentation before appending its result. All normal work drains despite ordinary failure.
7. Join workers as below. On normal joins, TTY Flush is called once, including empty work and ordinary failures. Source LogView.flush is a one-second sleep distinct from stream-tail flush; the quick adapter records this request without sleeping. Non-TTY has no view Flush.
8. After successful normal flush, if failed names exist return exactly "Gargabe collection failed on: " plus names joined by ", " in completion-append order. Keep the source spelling. Otherwise return nil. An opened TTY view is stopped exactly once on either outcome.

Context checks between reached setup/presentation phases may interrupt subsequent work; nonpositive requests alone cannot bypass any phase. Parent cancellation is not an opportunity to print an aggregate or pretend the queue completed.

Each task makes exactly one call to Execute with a fresh literal argv slice containing only "nix-collect-garbage". No --delete-old, profile flag, carrier-env command, Nix build/eval options, helper retry, remote reconnect or extra command is added. The supplied Machine is already the caller's effective machine. Execute returns only after its owned child/waiter and stream callbacks have settled.

If Execute returns nil error, it is a normally completed status. Flush that task's remaining stdout then stderr strings, including empty strings, before its summary. A success is ExitCode==0 with no signal; another completed status is ordinary false. The private test can represent a completed signalled Result, but actual native signal classification stays with the existing Process owner and later native gate.

Successful summary is "host: " plus the last raw line matching the store-path summary, or "done" if none matched. Failed summary is "host: error occurred", regardless of earlier summary text. Non-TTY Finish writes it with puts; TTY Finish sets the format and finishes the bar under the console lock. Only after Finish succeeds does the worker append nil/success or Host/failure to its completion sequence.

If Execute returns an infrastructure error, preserve its returned raw Result at the runner/log owner, skip stream-tail flush and task Finish, do not append an ordinary result, and end only that worker until the coordinator observes the error. Previously delivered complete lines remain delivered. A successful child followed by a Finish error likewise has real child effects, but no successful task-result append.

## Accepted worker arithmetic and exceptional teardown

The full requested signed Integer and default5 are unchanged. Existing CLI admission, radix/underscore grammar, option order/presence, repeated-last value and raw argv/log value remain with the registry. This private source unit neither reparses CLI text nor edits declarations.

For nonnil request and nonnegative taskCount:

~~~text
R <= 0           => W = 0
R > 0, N == 0    => W = 0
R > 0, N > 0     => W = min(R, N)
~~~

Check nil request/negative count as private adapter mistakes when the helper is reached. Compare the complete positive big.Int to an exact integer made from N before any narrowing. If R>=N, return N. Otherwise 0<R<N<=MaxInt proves the later Int64/int conversion safe. No float, truncation, saturation, IsInt64 rejection, minimum1, arbitrary cap or HC/copy positivity rule. Copy numeric storage only if mutation is necessary; the calculation need not mutate it.

W=0 creates/joins no workers and calls no task, but returns through normal presentation/flush/stop. It must not finish registered bars, emit per-host "done", populate failed names or call GC. A normal return in this case is not a collection certificate. Positive R>N intentionally removes surplus creations/joins and their scheduling/timing/resource-failure opportunities, including N=0. That accepted difference is not a promise that Ruby's thread failures or interleavings match Go.

The worker implementation uses a finite slice of per-worker completion slots in creation order, one FIFO admission lock/index and one mutex-protected normal-result append sequence. No worker-factory/plugin interface or abstraction shared with health/deploy is needed. Completion slots must allow workers to publish termination without waiting for the coordinator to reach that slot.

An ordinary false result does not cancel anyone. Its host is appended after its completed task presentation and the worker continues. A task infrastructure error ends only its worker, publishes that unchanged error to that worker's slot and stops that worker dequeuing. It does not immediately cancel other workers merely because it occurred earlier in wall time.

The coordinator observes worker completion slots in worker-creation/join order. A later worker error can remain unobserved while an earlier worker is still running; that earlier worker can continue consuming the queue. This is deliberately different from HC fail-fast and from completion-ordered ordinary failure names.

At the first observed infrastructure error, retain that exact error as primary, close further admission under the queue's lock, cancel the invocation-owned child context, and join every owned worker before returning. A dequeue that completed before the stop boundary is an admitted task; check cancellation again before entering Execute and skip unstarted work when cancellation is already visible. An already running callback is cancelled through its context and must still be joined. Cancellation is not a remote-stop or undo assertion.

Parent cancellation interrupts an ordered join wait as well as admission. Its primary is ctx.Err() under the current Process contract. Make observation explicit rather than sorting error timestamps: at a join observation boundary check parent cancellation first; when a slot becomes available recheck parent cancellation before adopting its error. If both are observable at that boundary, parent cancellation wins. Once any primary has been adopted, later cancellation or later-slot errors cannot replace it. An infrastructure error adopted before parent cancellation remains primary unchanged.

After either primary is adopted, drain/join all worker slots without using the cancelled context as an excuse to return early. Their Execute callbacks must have returned and have no live feeds before the view can stop or runGenerationGC can return. No additional deadline, kill escalation, remote supervisor or repair belongs here; actual child termination/wait remains Process-owned. A broken callback that ignores cancellation can delay return and is an adapter defect, not authority to detach it.

This is the lead-accepted owned teardown difference: Ruby sequential Thread#join can raise before later workers are joined; Go retains the observation order, then cancels and joins all locally owned work. Earlier effects can differ on this exceptional path. Do not claim Ruby exceptional-worker lifecycle parity or add normal tail/view flush to disguise it.

### Presentation errors and error precedence

The Execute feed callback matches the accepted no-error streaming seam. To propagate a presentation error without adding a second waiter, the task feed closure latches its first Line/Advance error and cancels only its task-local child context. It suppresses later presentation from that task, then waits for Execute to return. The latched presentation error is the task's unchanged primary instead of a derivative child-context error; no tails, Finish or normal result append follow. Other workers continue until the coordinator observes this worker's report or parent cancellation.

On normal Execute return, a tail Line/Advance error similarly ends the task before Finish/result append. On Finish error, child completion and already flushed streams remain real; task-result append has not happened. Treat these reached failures as worker infrastructure failures for ordered observation/teardown. Do not retry output or a completed child.

Precedence is defined by reached stages:

| Situation | Returned primary and remaining cleanup |
| --- | --- |
| Prepare error | Same error; no view/GC. |
| Open error | Same error; Open cleans its own partial acquisition. |
| Register/count/internal setup error after a successful TTY Open | Same error; no workers; Stop once; no normal Flush. |
| First coordinator-observed worker error | That exact error; cancel admission/children, join all workers; Stop once; no normal Flush/aggregate. |
| Parent cancellation observed first | ctx.Err(); same cancel/join/Stop; no normal Flush/aggregate. |
| All workers normal, TTY Flush error | Flush error; it occurs before aggregate construction; Stop once. |
| All workers/Flush normal, ordinary failed hosts | Exact source aggregate; Stop once. |
| Otherwise successful run, Stop error | Stop error. |
| Stop error after any primary above | Preserve the primary without wrapping/replacement; Stop's attempted effects/secondary failure stay visible to its owning adapter diagnostics. |

Check parent cancellation before starting normal Flush and before adopting the normal aggregate/success result. Flush receives the context, so later production flush can stop its own wait on cancellation without a command deadline. Once the normal outcome or an earlier error is selected, Stop runs without an already-cancelled cleanup context. Stop must attempt all its owned local resource releases/joins and report its first cleanup error. It must not conceal a live renderer/feeder by returning early after only one failed cleanup step.

The caller sees one primary error, not a newly aggregated error framework. Tests retain secondary failures in their callback trace. The production UI/log adapter retains diagnostic ownership; this unit does not write a second log. Go panic/OOM is not a manufactured ordinary child failure or a test method for resource exhaustion.

## Raw stream and progress contract

Implement a task-local byte parser rather than bufio.Scanner or a new generalized line-buffer package. It retains an independent pending buffer for each stream. Feed appends supplied nonnil stdout and stderr chunks, then repeatedly takes at most one LF-terminated stdout line and one LF-terminated stderr line. Deliver stdout first when both exist in that iteration; continue until neither has a complete line. Keep the LF in the raw line. A production stream callback may arrive with only one side nonnil; the paired case remains required for original-equivalent/scripted feeds.

Do not infer cross-stream kernel write chronology, merge the file descriptors, replay Result.Stdout/Stderr after streamed feeds, strip LF, trim spaces, cap line lengths or turn invalid UTF-8 bytes into replacement runes. Bytes must survive the parser/prefix/log path unchanged. Native encoding/display admission is not established by these byte tests.

The minimal progress value carries the raw Line and a matched Path/PathMatched result. Its rules are the source patterns:

~~~text
deleting path: ^deleting '(/nix/store/[^']+)'$
end summary:   ^\d+ store paths deleted
~~~

Use ASCII digits for the summary. It is a prefix test; do not parse its count through an integer or require invented punctuation. Preserve the entire matching summary line, including any final LF. Last matching summary from either stream wins for that task.

For the deleting pattern, Ruby $ admits the final LF retained by the buffer. Implement that fact explicitly without stripping arbitrary whitespace: exact full match after removing at most one terminal LF. CRLF leaves CR and does not match. The inner path needs the /nix/store/ prefix and at least one nonquote character after it; do not impose a Nix hash grammar, reject spaces or accept trailing non-LF text. No other line advances the path count.

Each raw event first invokes Line(index, Host+"> "+raw). In TTY mode, a matched deleting line then invokes Advance; otherwise a summary can replace end_stats. In non-TTY mode, record the summary after Line and never invoke Advance. Neither ordinary chatter nor a blank tail is a deleting path.

Finish of the stream parser is called once only after normal child completion and before task summary. It delivers both remaining strings, stdout then stderr, even when either is empty. This is existing source behavior: LineBuffer.flush returns an empty string, and Ruby empty strings are truthy. Exceptional Execute return skips it. It is unrelated to the later TTY view Flush.

Consequences which tests must preserve:

- A zero-output normal non-TTY child yields "host> \n", "host> \n", then "host: done\n". A zero-output ordinary failure has the same two prefixed empty tails followed by "host: error occurred\n".
- A complete line already delivered at LF does not remove the final empty-tail event for that stream.
- A non-LF final summary is recognized at normal tail flush, then its summary receives one output LF. A summary already ending in LF must not acquire a second LF from puts.
- Complete lines delivered before an infrastructure failure remain displayed; buffered partial tails are neither displayed nor promoted into a summary.
- No cross-task reuse of parser/end_stats and no replay from captured buffers; each task owns exactly one parser for its single actual child.

Exactly two corrections remain intentional: the original Progress lacks the line accessor used by generation.rb, and false-initialized @path passes !nil? even for nonmatches. The Go value exposes the raw line and only matched paths advance. Empty-tail delivery and puts/LF handling are preservation, not a third correction. Original failure observations and corrected expectations must remain separately labeled, never made equal with a normalizer.

## Later exclusive core handoff

The private source unit has real consumer operations but deliberately no production binding. After its committed source/quick checks/affected review, lead can hand its six files to the exclusive core owner. That handoff, C/core sequencing and accepted reader composition remain separate from this design.

### Setup, process and log prerequisite

Prepare later binds the existing Engine root/context/settings access in source order and builds the execution closure. It must not instantiate a stateless Nix path merely to avoid reached settings work. GC does not forward max-jobs, cores, show-trace, legacy NIX_PATH or build-plan flags to the child. Whatever settings resolution is reached stays at setup; no per-host re-evaluation is added.

The captured Process at ac2afe owns Start/Wait, process-group cancellation, inherited environment, root CWD and Result captures. Nil input uses its retained open pipe, not inherited fd0. No GC stdin payload is sent. Reuse those semantics; do not use the unrelated login or inherited interactive SSH route. Existing SSHArgs chooses localhost literal execution or ssh with CONFCTL_SSH_CONFIG, root user, optional port and ShellJoin of the unchanged GC argv. It is the only connection/quoting owner.

The observed merged test-connection callback cannot supply GC's separate buffers. Consume the accepted B1-P prerequisite once under the exclusive Process owner:

~~~go
func processWithStreams(
    ctx context.Context, root string, argv []string, input []byte,
    chunk func(stdout, stderr []byte),
) (Result, error)
~~~

Separate stdout/stderr chunks are delivered as (bytes,nil)/(nil,bytes), serialized by that owner. Existing Process delegates with nil callback; merged consumers adapt without changing their behavior. The sole runner retains complete separate captures and waits once, including on cancellation. GC's closure converts Machine through existing SSHArgs, invokes that stream seam with nil input, and returns its Result/error unchanged.

This prerequisite is not assumed implemented merely because its design is accepted. The GC implementer must not copy Process, patch it concurrently, use a fake merged stream as production, or create a second cancellation group/waiter. B1 and GC are concrete consumers of the same narrow stream-tagged seam.

Raw command logging likewise remains core-owned: Running before spawn, raw chunks exactly once during the run, Finished only for the owner's completed-status path. GC semantic prefixes/live progress do not replace raw logs. Do not call the old finish-time full-stream dumping path after already logging chunks. Shared command log keep/unlink, CLI error/status/signal mapping and CLI invocation logs remain the later core owner's responsibility. Infrastructure errors keep earlier raw bytes and log effects; no synthetic successful Finished entry.

### UI prerequisite

The private view boundary is scriptable now. Production Open/Line/Advance/Finish/Flush/Stop must later compose the existing live-view/console owner. If that reusable native owner is not yet available, it is a concrete adapter dependency, not permission for this GC unit to build another renderer.

Source live-view start owns its feeder/renderer, sizing and WINCH behavior; Line queues stripped text and the feeder converts tabs to two spaces. Advance and Finish use the shared console lock. Source normal Flush waits one second; Stop shuts down/join resources. Retain actual terminal/color/cursor/resize/flush behavior in that owner, with ordinary non-TTY writes kept separate. Private fake-view checks verify call order and semantic bytes, not renderer equality or a TTY closure claim.

### Three consumer policies

These operations belong in the later core generation owner. Input tasks to this private runner are already final and ordered.

| Consumer | Before runGenerationGC and reachability |
| --- | --- |
| collect-garbage | Select machines, apply runnable (!carried and target nonnil), refuse an empty result with "No machines to collect garbage on", confirm with the existing list/prompt, then GC. No extra managed filter. |
| generation rm | Select/confirm generations; destroy sequentially using existing unified/local/remote owners. Append changed host only after its destruction succeeds. Only remote && gc proceeds. Iterate the original selected inventory, keep changed hosts, replace carried machine by carrier, skip missing effective target, dedup by effective machine name. Call GC even when this final set is empty. |
| generation rotate | Plan remote then local removals with existing policies/RT1, confirm, destroy in plan order and append successfully changed hosts. Only remote && gc proceeds. Same effective-machine remap/target/dedup, plus literal effective buildGenerations.collectGarbage OR global hostGenerations.collectGarbage. Call GC only for a nonempty final set. |

Do not "correct" the rotation collectGarbage lookup or unify the empty cases. Earlier failed removal, declined confirmation, empty generation selection or disabled post-GC stops before the runner. R<=0 does not bypass those effects/confirmation or undo them. A localhost connection explicitly selected by existing machine policy remains its existing MachineControl branch; there is no new automatic GC on the builder.

Remote profile deletion continues to use its owning literal nix-env or carrier-env command before GC; GC itself is always nix-collect-garbage on the effective connection. No delete-current repair, roots migration, profile enumeration, retention plan, date decoder, health/copy scheduler or deployment action is added here.

## Finite implementation acceptance

This section selects future checks for a separately assigned source unit, not commands run during design. All quick cases use pure decisions or in-process scripted callbacks with at most three tasks, channel gates and a thread-safe trace. They start no subprocess and access no production filesystem/store/root. No sleeps, real terminal, signal delivery, GC, SSH, Ruby, Nix, provider or enormous pool is needed.

### Private progress tests

Use table cases with exact raw bytes and stream identity:

1. Empty success and empty ordinary failure, including both final empty tails and exact non-TTY transcript.
2. Chunk cuts before/after LF, several stdout/stderr lines in one Feed, and paired Feed ordering O1,E1,O2,E2; arbitrary chunk partitions give identical per-stream lines.
3. Partial stdout and stderr tails, one/both empty tails, terminal LF, CRLF, no final LF, embedded NUL/non-UTF8 bytes and a line over Scanner's default token size. Preserve bytes without proving a new provider encoding contract.
4. Exact deleting line, final LF, CRLF refusal, spaces in path, missing inner suffix, wrong prefix, quote/trailing text and unrelated status lines. Only genuine matches Advance.
5. Several summaries on both streams, summary as final tail, numeric text too large for a native integer, suffix text admitted by the source prefix, and no-summary fallback. Last reached raw match wins.
6. Complete line then partial line before Execute error: complete line persists, no tails/Finish. Normal nonzero still flushes tails.
7. Line or Advance error: latch exact sentinel, suppress later task presentation, task-context cancellation observed, Execute returns/joins, primary unchanged. Tail error skips Finish; Finish error skips result append. No captured-buffer replay or duplicate log.

Keep original missing-accessor/path?-bug expectations distinct from these accepted corrected traces. Do not edit historical fixtures, Expected, normalizers or captures to turn the difference into a match.

### Pure arithmetic and parser boundary

gcWorkerCount covers R=-huge,-1,-0,0,1,2,3,5,+huge with N=0,1,3; nil request, negative count, equal bound and unchanged request storage. A huge decimal literal is only a big.Int value. A native MaxInt numeric-bound case may be tested without creating that many tasks. No allocation-exhaustion test.

A new owning test may call the existing CLI registry/parser without invoking a handler to retain all three GC option defaults/admission/raw value behavior: equals/separate arguments, repeated-last, 010, +0X1_A, -0b100, 0_10, 1_000 and beyond-int64 signs; invalid 08, 0o10, malformed separators, fractional/exponent text, whitespace and missing value. Do not edit shared parser tests or rebuild a parser just to cover this private helper. The source unit's six-file boundary is sufficient.

### Coordinator and finite worker traces

| Case | Required observation |
| --- | --- |
| Prepare fails | Error unchanged; no Open/register/execute, including R=0. |
| Non-TTY R=0 or negative, N=3 | Prepare/header/queue reached; no Execute/Line/Finish/worker wait; normal return. |
| TTY R=0, N=3 | Open/Multi, A/B/C registration, no task events, one normal Flush then Stop. |
| Reached N=0 with R=5 or huge | Exact trailing-space header; W=0; TTY Flush/Stop still reached. No standalone empty refusal injected. |
| Register B fails | A registered, B failure, C not registered; zero Execute; Stop once, no normal Flush. |
| R=1,2,5,huge with A/B/C | W=1,2,3,3; FIFO admission; each task offered at most once, active calls never exceed W, no allocation for R itself. |
| Forced B false,C false,A success | Task summaries before result appends; aggregate B,C in that forced completion-append order, no sorting; normal TTY Flush before aggregate/Stop. |
| Early task normal false | Its worker continues; later tasks drain and ordinary failures aggregate only after all normal joins. |
| Later worker reports error while earlier worker is gated | No global cancellation merely on publication; earlier worker may continue. Use the production private join slots to prove creation-order observation without assigning arbitrary goroutine IDs to tasks. |
| First observed worker error | Same sentinel primary; admission closes, active task contexts cancel, all callbacks/workers join before Stop/return; no tails from exceptional child, no normal Flush or aggregate. |
| Parent cancellation before observation | Parent error primary; zero further dequeue after stop boundary; join every entered callback; secondary worker/context/Stop errors cannot replace it. |
| Worker error observed then parent cancellation | Original worker sentinel remains primary. |
| Cancellation and next worker error already visible at an observation boundary | Defined parent-priority rule; no flaky select-race expectation. |
| UI task failure and derivative Execute cancellation | Latched UI sentinel wins within its worker; other workers stop only under accepted coordinator observation/parent cancellation. |
| Normal TTY Flush error | Flush error before aggregate; Stop still once. |
| Stop fails after aggregate/infra error, then otherwise-successful Stop failure | Preserve earlier primary in the first cases; return Stop error only without a primary. |

Use channel handshakes to control meaningful completion/observation events. Tests should exercise the same private worker/join code used by runGenerationGC; do not add a test-only worker factory or infer worker creation order from nondeterministic first task assignment. Where a lower-level ordered-join test uses prefilled worker completion slots, pair it with full finite pool tests proving actual cancel/join ownership.

After runGenerationGC returns, prove every entered fake Execute callback has returned, no callback can still feed a stopped view, and every task is either not entered, normally finished, or stopped with a recorded error. Do not equate queued with collected. Test the no-work nil result without any host done label. These traces preserve actual event prefixes on failures; they must not merely assert one final error string.

### Separate integration checks

The isolated source unit can prove supplied-task/header/setup order, worker/progress/presentation behavior and unchanged shared source. It cannot prove actual selection, confirmation, logs, SSH argv, TTY or persisted removal wiring.

After exclusive core composition, add quick scripted consumer tests for standalone empty refusal, rm empty reached-GC, rotate empty skipped-GC, successful deletion prefixes before no-work GC, failed deletion stopping GC, carrier dedup and exact collectGarbage policy. Use reviewed RT1 and explicit temporary generation/root locations for any persisted tree composition. Faking nix alone cannot protect original absolute GC roots; no production-root default may leak into these tests. Capture complete before/after disposable state and raw argv/env/CWD/status/streams through the owning runner adapter.

The same later handoff checks original option/log values, command availability before any effect, literal child argv, SSHArgs rather than another quoting layer, separate raw stream logging once, nonzero versus spawn/wait failure, Process cancellation and unchanged ordinary other-family callers. Focused tests use fake children only after that separate selection; the current private six-file quick tests use none.

Optional finite original comparison uses immutable Ruby owner methods with explicit fake Nix/MachineControl and fake view adapters, retaining separate original failure traces for the two progress defects. It is labeled an adapter comparison, not untouched packaged-CLI evidence. Any new oracle patch is explicit and separate, never a changed historical Expected value. No new Ruby/provider acquisition is needed to finish this source brief.

Quick commands selected later by the source owner are the focused new GC tests, relevant existing core/CLI regressions, affected-package vet and gofmt under declared project tools. Obtain committed affected review before longer checks. Race, full-module, package and native/PTY checks of uncertain duration use the normal fresh watcher procedure when selected. This planning record triggers no independent review itself.

Later native gates remain finite and separate: stdout/stderr TTY combinations and CONFCTL_TTY=0, source color behavior, actual live-view sizing/WINCH/cleanup, empty-tail rendering, ordinary failure/early cancellation with fake children, captured Process signal/wait semantics, and package composition under declared tools. Native tests may use a disposable PTY and fake GC executable only on explicit selection. They must not invoke real nix-collect-garbage, expose host GC roots, assert remote termination, use held I2/I3 roots or handle79393, or expand into fleet/benchmark acceptance. No claim that all29/full G2 is ready follows from the private tests.

## Compatibility, prose, recovery and release

The private unit changes no persisted generation format, root namespace, profile command, helper/public name, Nix option, package or default CLI availability. Existing old/new records and per-machine protocols continue through their reviewed owners. No coordinated fleet upgrade, schema migration or new shared lock is introduced. Simultaneous mutating clients remain unsupported under the existing contract.

Three behavior categories must remain distinct in implementation prose and tests:

- Source preservation: admitted signed/default worker value, nonpositive no-work result with reached setup/UI, callback/tail bytes, ordinary status/failure aggregation, caller policy and prior irreversible effects.
- Already accepted corrections/resource policy: raw line access, matched deleting-path count, and positive useful-task worker bound with explicit surplus-allocation/timing/resource-failure differences.
- Newly accepted teardown: creation-order error observation, then owned cancellation/join, primary preservation and UI cleanup before return. This can alter exceptional partial effects compared with Ruby; it does not promise remote-stop equality or retry.

A cancellation/error is not rollback. Earlier generation removals and completed GC remain; bytes already printed/logged remain. Locally joining SSH does not certify that remote GC stopped. Reinstalling the previous CLI cannot recreate deleted generations, lost roots or reclaimed store paths. Operators must inspect known partial effects and surviving profiles/roots before deliberately choosing any later action. This unit performs no repair, reattachment, automatic retry or post-error GC. Moving a checkout retains the existing namespace implications of the root owner.

When public wiring is implemented, update the existing README "Rotate build generations"/generation explanation, the owning command help/descriptions through the registry/docgen route, and the existing docs/swpins-to-flakes.md recovery discussion where retained roots/closures matter. State that max-concurrent-gc is a maximum; nonpositive runs none without becoming a dry-run or skipping preceding removals/setup. Explain ordinary failed-host aggregation versus infrastructure/cancellation partial completion and the two progress fixes. Add focused compatibility notes to the existing docs/compatibility ownership when public leaves become available. Main lead retains the user-facing writing pass; this private assignment must not edit those shared prose files concurrently.

The startable unit is precisely the six new files above on the nominated immutable base, with scripted dependencies and no public route. No material source design decision remains open after lead's acceptance of the file split and teardown. Remaining production API work is explicit: exclusive B1-P tagged-stream/log composition, source setup binding, actual view adapter, and caller/CLI/registry integration after C-R/C and reader handoff. Those later gates do not prevent a separately assigned private source unit, and this design does not authorize starting it.

For this authoring unit, dev-session current returned the bound session with native status0; both DEV_SESSION identity variables were absent. Live roster revision67 bound architect0 at 01a12199-9e12-7fb2-9ffa-9bfff18c2b53 to the same workspace/root thread, ready with saved gpt-6-astra/xhigh/design/workspace_write. No overrides or delegation were used. Workspace/local routed guidance and documentation/handoff procedures were read; narrower task ownership leaves state, plan and portal with lead.

Only this formerly absent tracking file is created, using exclusive no-follow creation and full byte readback. Release reports exact bytes/LFs/mode/SHA256 and finite prior-control comparisons separately; integer timestamps are compared as decimal strings. State is deliberately excluded because it is lead-owned and may change concurrently. No existing design/receipt/application/fixture/Expected/capture is written, no tracking commit/portal registration/lifecycle action is selected, and the session remains open.

Stable session portal:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
