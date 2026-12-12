# Live log and Process error composition source design

This brief makes the accepted private liveLog usable by the current raw logger and captured Process owners. It selects three coherent future capabilities: synchronous generation warnings, the exact corrected liveLog import, and the actual Engine/capture/CLI binding. It enables no new command. Architect0 owns only this new planning document; implementation remains exclusively with imp3 after lead acceptance and a separately supplied exact reviewed parent.

All application paths below are relative to the confctl repository and Go module ROOT, not experiments/confctl-go. Canonical source reads use /home/aither/workspace/ai/vpsfree.cz/repos/confctl.git. The immutable comparison base is MAIN 1d0458dfd64d7ba150f6805c07fa90741b2edda0, tree361e995cd5fbaa4a2ed13554dde0afb13e957659, sole parent2f61e833a160725e60e592a0651c907b537fea0d, 682 paths. Active D1–D7 and native-harness worktrees are excluded. This base is a source reference, not permission to overwrite intervening commits or an assertion about the eventual implementation head.

## Authority and acceptance boundary

The complete [assignment](go-live-log-process-error-composition-design-assignment.md), [C1–C7 disposition](go-live-log-process-error-policy-disposition.md), [C9–C12 source-order disposition](go-live-log-process-error-source-order-disposition.md), C8 Status disposition, and delivered C13/C14/C15 addenda govern this brief. C13's complete retained [message](evidence/go-live-log-process-error-policy-disposition-v1/finalization-addendum-v1/message.txt) was read. C14 preserves audited higher caller policies; C15 bounds protection to actual capture/read failures, and its complete retained noncapture-status-addendum-v1/message.txt was read. C16 accepts the concrete API/file direction and requires inert tagged-native compilation plus ordinary all-analyzer checks. Earlier questions recorded before these replies remain earlier questions, not retrospective decisions.

The complete60362B [live-terminal design](go-private-live-terminal-source-design.md), SHA0480a12d8cf204224d4bc5e429c1a88a0661e85c95fb13a9b931f6c811252a1b, and its [acceptance](evidence/go-private-live-terminal-design-acceptance-v1.json), policy, environment and membership dispositions remain frozen. That document's historical nested source-path and Basic-review-pending statements are superseded by the acceptance's explicit module-root/current-source corrections, not by editing the old brief.

Read handoffs include [liveLog review](go-private-live-log-review.md), its source assignment, A1 fix assignment and stdlib disposition, original/full owner packets, [review disposition](evidence/go-private-live-log-review-disposition-v1.json), and direct step9 correction evidence. The definitive corrected source is 3e0ca7ff68ca689c67eed02d1c8d1960ab3c3c1f, treebc60e3cb656416770b0e9dd293aa5c67e5b2e5c6, sole parent6fe98ee44564c527b419ea0067f9a8246752740a. The frozen final owner packet is /tmp/2026-10-09-evaluate-confctl-rewrite-language-live-log-a1-implementer4-v1/stdlib-continuation-v1/final-packet.md (7333B, SHAc01df785cc923610e591d15e837ab977744b66b482982a6cd0e5aedacc46315e). Its release.json and evidence/go-private-live-log-a1-direct-verification-v1/verification.json record the exact correction; no check was replayed here.

The original10 tests and production bytes remain exact. The additional deterministic test alone has //go:build go1.25. Declared Go1.26.5 runs11 with ordinary vet0; moduleGo1.23/1.24 retains the10 ungated tests. The initial ungated stdversion vet1 and failed test source remain historical. This design changes no module, toolchain, compiler, CGO, analyzer or hook policy.

The [view](go-private-live-view-design.md)/[review](go-private-live-view-review.md), [family-progress](go-private-family-progress-source-design.md)/[review](go-family-progress-review.md), [measurement review](go-family-measure-review.md), and their complete source/review packets and acceptance dispositions supply actual consumers and limits. Reviewed8caf382 view,6fe98ee bars and3c78edc measurement are already imported byte-exact on MAIN through c3348a5/e763a1e/14b180f. LT-TERM2f61e833 and GP-WAIT1d0458df are accepted private source; [terminal review](go-private-live-terminal-review.md) and [wait disposition](evidence/go-gendata-input-wait-review-disposition-v1.json) do not certify native behavior. This composition neither modifies nor imports another copy of those owners.

The accepted [C-U plan](go-public-comparison-composition-source-design.md) and [GP-LINUX composition plan](go-gendata-linux-prompt-composition-source-design.md) are future consumer/assembly obligations. Their releases remain frozen. In particular GP-LINUX71974B/689LF/SHA45ffe428d04031d88656fde482b55b4e4881fa5383a98ade23b17de39f584a52 is not revised. Gen-data warningc6 is a separate later capability; generation.Options.Warn below is a different actual owner.

## Original and current source cases

Original lib/confctl/logger.rb has one mutex around @io << str and @io.flush, then traverses readers outside that mutex. Logger.cli calls PP.pp directly under the same raw ownership and bypasses reader notification and explicit flush. Logger.close_and_unlink calls close before unlink; both can raise. This is source sequencing, not a claim that the old Go void logger already implements it.

Original LineBuffer appends borrowed text, removes each complete LF-terminated line before invoking its block, and retains the remaining suffix. LogView owns that line buffer and Feed behavior. The accepted ui.LiveView already copies chunks, serializes pending bytes, preserves split UTF8 until a complete line is reached, and drops the unterminated tail after detach. No line parser belongs in this new binding.

Pinned tty-command0.10.1 ProcessRunner.run! prints start, obtains start Time, spawns, writes input, reads both streams, waits, computes runtime, prints exit, then builds Result. Its ensure closes reached descriptors, detaches and attempts termination; Go's owned Start/Wait/group mechanism is deliberately retained instead. read_streams appends stdout or Truncator stderr before printer and optional callback, launches two threads, then joins stdout before stderr. Pretty prints one record per supplied chunk, chomp-derived text, command UUID and one LF. Current Go uses its already accepted trim-one-LF spelling and full captures; this unit does not silently replace them with arbitrary Ruby chomp/truncation/force_encoding behavior.

Crucially, ProcessRunner.read_stream rescues around BOTH readpartial and handler. Errno::EAGAIN/EINTR retry there; EOFError/EPIPE/EIO remove and close the stream. C10 deliberately does not copy that broad rescue: every Go callback failure, including those errno sentinels and io.EOF, is a failure. Actual read EOF is distinguished by origin. No source mock establishes actual syscall occurrence, Ruby thread exception order, or native parity.

MAIN logText currently discards WriteString count/error. processLogStart/Finish and metadata methods are void. Engine.Process and inputCommand replay aggregate stdout, then stderr, at finish; test-connection and SSH already log per captured chunk. testConnectionCapture buffers first, invokes a void chunk callback and discards Write errors in ReadFrom. os/exec starts copy goroutines during Start, before the caller can group.bind. Existing childGroup.cancel waits for ready. A synchronous group.cancel from that callback could therefore deadlock Start; C1 avoids it with the existing context watcher, not another runner.

Engine.Invoke constructs a scoped Engine sharing Log but not the current Engine.mu. Two mutexes for one file would not serialize the actual invocation. C4 replaces this with one explicitly shared owner. Current CLI installs final cleanup after metadata and drops close/remove errors. C5/C6/C13 move cleanup acquisition earlier and make the actual final integer status observe it.

## Coherent prerequisite and binding commits

The eventual parent H is UNBOUND. Before assignment, lead must supply H/tree/sole parent and completed independent review after intervening work. Imp3 compares every mapped preimage against H and reports material conflicts; it must not read or transplant active WIP. No source registration, worktree creation, cherry-pick, index/ref change, compilation or commit is selected by this document.

P1 is a useful independent generation-warning capability. It changes Options.Warn and every actual owning consumer/test coherently. It can stop on stderr refusal before any later warning or parse effect. It does not falsely claim propagation through the still-void intermediate logger. P2 imports exactly the three final liveLog paths, with the complete reviewed message, directly; it does not import sibling ancestors. P3 installs the actual invocation owner and error-returning Process/caller seams in one coherent binding commit. Splitting P3 into dormant second logger wiring or a broken callback-signature step would not produce an independent useful capability.

Proposed P1 message:

    generation: propagate warning output failures

    Return reached warning errors before parsing later generation records or
    selecting a current record. Adapt the actual core consumers so stderr
    failures stop before logging, without changing warning text or selection.

    The existing raw logger remains void in this prerequisite; synchronous log
    failures are supplied by the separate live-log binding capability.

P2 reuses the full reviewed3e0ca7ff message:

    core: add private synchronous live log subscriptions

    Views need raw write and flush errors before receiving borrowed log chunks.
    Add an inert write-through adapter with registration-order snapshots and
    per-reader admission, keeping callbacks outside raw and membership locks.

    Detach prevents later admission and joins callbacks already using its reader.
    Errors preserve emitted bytes and the raw count; notification order across
    writes stays unconstrained. Existing logger and Process wiring remain separate.

Proposed P3 message:

    core: propagate live log failures through captured commands

    Share one invocation log owner with reverse services and notify readers
    after successful raw writes and flushes. Keep CLI metadata on the raw path.

    Stream captured chunks once and return their failures through the owned
    command cancellation context, joining existing child and copy completion.
    Keep caller-specific rescue and status rules outside that boundary.

    Observe final log close and removal failures without replacing an earlier
    body failure. Retain partial output and logs under the documented policy.

Messages describe final behavior, not branch iteration or checks; use normal commit-F and active declared hooks later. No bypass/signing/config/plugin change is implied. The new library signature and binding are separate capabilities, not superseded implementations: P1 adds immediate warning refusal, P2 adds subscription ownership, P3 consumes them. Final history review must nevertheless assess the actual complete base-to-head series independently.

### Exact owning path boundary

P1 has10 existing paths:

- internal/generation/list.go: error-returning Warn, each reached LoadBuildList warning checked.

- internal/generation/host.go: ParseHostList returns (*HostList,error); FetchHostList returns its error.

- internal/generation/list_test.go and host_test.go: refusal, prefix/order/no later effects and existing warning callback signatures.

- internal/generation/selection_test.go and unified_test.go: direct ParseHostList callers handle its actual error, no ignored success tuple.

- internal/core/generation.go: shared narrow generationWarning adapter and generationOptions.

- internal/core/compare.go: actual Compare.Builds uses the same adapter with its supplied stderr.

- internal/core/compare_test.go: actual warning fixture returns nil/error.

- internal/core/generation_test.go: owning stderr refusal and no-log-after-refusal cases.

P2 has exactly3 NEW paths listed in the import map below. They remain byte-exact through P3.

P3 has28 paths:

- Existing internal/core/engine.go, log.go, process.go, test_connection.go, process_ssh.go, ssh.go, inputs.go, generation.go, compare.go, extension.go and cli.go: precisely the owners specified in the API/caller sections.

- Existing cmd/hook-driver/main.go: observe CloseLog/reporting before os.Exit.

- Existing internal/core/cli_test.go, compare_log_test.go, generation_cli_test.go, generation_test.go, inputs_update_test.go, log_test.go, ssh_log_test.go: explicitly construct/share the one owner for each direct-Log fixture and assert returned metadata/warning errors.

- Existing internal/core/test_connection_test.go: error-returning capture fixtures and status/error layers.

- Existing internal/core/status_test.go and supervisor_test.go: preserved caller suppression and actual scoped-owner/service boundaries, without altering production Status/RPC policy.

- NEW internal/core/log_process_error_test.go: finite raw, lifecycle, shared-owner, capture, cause arbitration and actual library composition scripts.

- NEW internal/core/log_process_error_linux_test.go: separately opt-in linux && logprocessnative finite real-child/raw-file cells; not run by source-only quick selection.

- NEW internal/core/process_log_source.NOTICE: source attribution and complete pinned tty-command MIT terms.

- Existing experiments/confctl-go/package.nix: install that exact NOTICE only; no package provider/check/runtime-shell change.

- Existing experiments/confctl-go/README.md and docs/compatibility/interfaces.md: current experimental behavior, intentional differences and partial-error/cleanup limits. Lead owns the required main-agent public writing pass before commit.

Union is38 paths:32 existing and6 new. The overlapping P1/P3 generation.go, compare.go and generation_test.go changes must remain narrowly attributable. No additional application path is implicit. Existing status.go, inputs-library production, cancellation_linux.go, inherited/pager/terminal/input-wait owners, extension protocol/SDK, CLI registry/builtins, public enablement and old SSH live display remain unchanged. The future exact parent can require re-binding mapped preimages; any new owning path or material policy deviation returns to lead first.

## Generation warning prerequisite

Exact API: generation.Options.Warn func(string) error; nil remains optional and successful. ParseHostList(host, profile string, output []byte, options Options) (*HostList,error). FetchHostList signature stays unchanged and directly propagates ParseHostList failure. No second compatibility API, global warning state, panic bridge or delayed error collection.

LoadBuildList preserves configurationPath, stat/enumeration, per-name lstat/LoadBuild and rejection recording order. When its existing rejection warning returns E, return nil,E immediately: do not read the next entry, sort, inspect current, issue the newest-supported warning or publish a partially usable list. If the later no-current-link warning fails, prior enumeration/sort/current candidate work remains, but return nil,E before Current.Current and success. Earlier reads/rejections/writes to the warning sink are not rolled back.

ParseHostList retains source line split, current path, regexp, big integer/date/kernel interpretation and stable sort. An invalid-link warning returning E stops before the next line's parsing or final sort and returns nil,E. Empty input remains an empty successful list. FetchHostList still runs once, returns run errors, treats ordinary unsuccessful status as nil,nil, and parses only successful output. No downstream profile/input query follows a propagated parse warning in queryWithInputs.

A narrow method generationWarning(stderr io.Writer) func(string) error owns this generation-specific stderr-before-log sequence. It writes message+oneLF once, returns its exact error, or io.ErrShortWrite for a short-nil write; it does not flush/retry/replace stderr. Only full stderr success reaches logText(message+"\n"). P1 calls the existing void logText then returns nil. P3 returns the new logText error synchronously. generationOptions uses original os.Stderr; Compare.Builds uses its already supplied stderr. Nil Warn remains no-op in the library, not a swallowed production error.

The changed function signature is an internal Go source compatibility change; all nominated callers compile in P1. Warning text, filesystem order, rejected-record policy, dates/numbers, stable ordering, current selection and command availability remain unchanged. This is not gen-data HaveAPI warning propagation.

## One invocation log owner

Exact public-within-internal/core changes: Engine.CloseLog(success bool) error; every LogCLI/LogInputsCLI/LogInputUpdateCLI/LogInputSetCLI/LogTestConnectionCLI/LogSSHCLI/LogComparisonCLI/LogGenerationCLI method returns error. Their parameter lists and existing formatting stay unchanged. logText(string) error, processLogStart([]string) (string,time.Time,error), and processLogFinish(string,time.Time,Result) error become synchronous. processLogFinish emits ONLY its summary.

Engine replaces mu with a private logOwner *engineLog. Log *os.File remains the existing file/path reference consumed by fail diagnostics and sshLive. engineLog in log.go owns one rawMu, the exact accepted *liveLog, immutable file identity/ops and closeOnce/cached closeErr. A small private engineLogOps has Write func([]byte)(int,error), Flush func()error, Close func()error and Remove func()error. It is an invocation binding, not a filesystem interface. newEngineLog(file *os.File, ops engineLogOps) *engineLog constructs inertly and installs newLiveLog(owner.writeAndFlush) exactly once.

After os.Create succeeds, OpenLog installs both f and its owner before returning. Native ops are f.Write, an explicit no-op user-space Flush, f.Close and a closure calling os.Remove(f.Name()). Native *os.File has no buffered Go output to flush; never call Sync/fsync or introduce buffering. Existing MkdirAll0755, timestamp name, create/truncate/umask and error behavior are retained. A creation failure installs no owner or cleanup capability. OpenLog refuses to replace/reopen any acquired or closed owner; a retained pointer is not reset to make reopening possible.

A genuinely disabled Engine has both Log and logOwner nil: logText/metadata/CloseLog succeed without effects, and attachLog returns an inert successful detach. A configured file missing its owner, an owner missing its file reference, or mismatched file identity returns one fixed private error with text "log owner is unavailable" at the reached operation. No eager global validation/lazy second owner or file lookup. OpenLog's already-acquired refusal is fixed "log is already acquired". Supported callers never mutate Log after acquisition. Mismatched/manual reuse is a caller contract violation, not a recovery mode.

owner.writeAndFlush locks rawMu, calls Write once, preserves n and error, converts only short-nil to io.ErrShortWrite, and calls Flush once only on full successful Write. It releases rawMu before returning, including failure. A Flush error returns the completed write count. liveLog then takes its registration-order snapshot and notifies. There is no second raw lock in Engine or liveLog.

Metadata takes the SAME rawMu and performs exactly one raw Write of the existing fully assembled metadata record, checking n/error identically, but calls neither Flush nor liveLog.Write. Thus it notifies no reader. Metadata includes all existing PP paths and the extension command's JSON record in Main. Keep exact existing PP option/alias/parent-key order and arguments formatter; changing the route must not introduce another projector or revise D1–D7's corrected formatter.

Private Engine.attachLog(read func([]byte)error) (func()error,error) validates only its reached owner and delegates to owner.live.Attach. This is directly assignable to ui.LiveViewOps.AttachLogger. It does not start a view or import another line buffer. Scope callers pass it only to the actual view; there is no log replay or file tailer. The existing SSH tail implementation is not migrated by this capability.

Invoke must share precisely e.logOwner with e.Log. A narrow scopedEngine(ctx context.Context) *Engine in extension.go owns the existing literal field-copy construction, called by Invoke at the existing point after child setup. It copies the existing root/context/settings/inventory/trace/color/yes fields and the exact log pointer pair; it does not clone raw state. This legitimate construction seam allows owning tests to exercise the same scoped owner without starting an extension. It is not a global Engine factory or a new service API. Only the root invocation finalizes; scoped engines borrow and must not call CloseLog or OpenLog.

liveLog remains byte-exact: raw full success precedes snapshot; each active token is admitted under its membership lock; callback runs outside locks; detach removes/skips not-yet-admitted tokens and joins admitted callbacks. Attach after snapshot starts next Write. Different writes may notify in a different order from raw writes; no FIFO, worker, second serialization lock or total stream ordering. Reader failure stops only that traversal and returns its unchanged error with completed raw count; a later independent write is allowed. A callback must return and must not detach itself or stop its own view. No forced callback termination or generic reentrancy support.

## Capture, cause arbitration and joins

Keep the existing captured runner function, changing only its final callback type:
processWithTestConnectionLog(ctx context.Context, root string, argv []string, input []byte, chunk func([]byte) error) (Result,error).
Exported Process and RunMachine signatures stay unchanged. Engine.Process, inputCommand and testConnectionProcess use the real runner and error-returning callback; sshProcess uses the same real capture owner with its existing merged/separate pipe topology. No duplicate exec implementation, fake production runner, body worker or exported classifier.

Retain testConnectionCapture's named buffer and explicit ReaderFrom so os.File/io.Copy reaches its16KiB read loop rather than a promoted bytes.Buffer method. chunk becomes func([]byte)error; nil means capture only. Both separate streams and the single merged SSH stream use that owner, including unlogged Process's captures so actual non-EOF read failures are not silently masked by ExitError. Its state records stream identity (stdout/stderr/combined), total captured bytes, callback/write cause, and any separate non-EOF read cause. Those fields are internal and read only after joining the stream. There is no change to Result's exported fields or JSON tags.

Write buffers positive bytes FIRST. It then synchronously calls chunk on exactly the captured prefix, without retaining/reusing the borrowed slice after return. If chunk returns E, return captured n,E and notify the invocation's cancellation owner immediately; no later chunk callback/read is attempted by that stream's ReaderFrom. The bytes already captured remain in Result even if the log wrote a smaller record prefix. Raw record counts and capture counts are different units and must not be conflated: logText formats a prefix/oneLF, while capture counts the original child bytes.

ReadFrom processes positive n before the accompanying read error. It adds the actual captured count, observes Write's result, and stops on its error. If that iteration also returned a non-EOF read error R, preserve R separately as secondary, without replacing the reached callback error. With successful chunk, exact err==io.EOF completes normally; another read error returns unchanged and cancels. With zero bytes, exact EOF succeeds and any other error cancels/fails. Callback io.EOF always fails. No errors.Is errno/EOF normalization, Ruby retry, short-read refill or hidden strict UTF8 decoder is added. Read counts/causes are retained even when Wait later reports an ordinary child ExitError.

For EACH captured invocation, construct context.WithCancelCause(parent). Defer its release. The callback/read path invokes only its owned CancelCauseFunc with a small private marker containing this invocation's unique identity, origin and original error. The identity is the pointer to its actual nonzero-sized invocation owner, not an address of a zero-sized token that Go may coalesce. It never calls childGroup.cancel synchronously, cancels Engine.Context/the caller parent, or starts a new watcher. exec.CommandContext receives the owned context; its existing watcher invokes unchanged prepareChild.Cancel. Start is called once; successful Start is followed by bind, sole Wait, then group.finish. Existing copy completion is joined through Wait before Result fields/secondary causes are read.

Origin selection must inspect the direct cause marker and match its invocation token by pointer identity. Do not classify with errors.Is/errors.As or arbitrary callback-error equality. A callback may return context.Canceled itself; a parent cause may contain, wrap or even be an older invocation's marker. Neither case identifies the winner by error shape. Only THIS invocation's actual direct marker grants owned-cause precedence.

At joined completion, the cause that actually won the owned context is selected. If it is this invocation's callback/read marker, return its exact original error over derivative cancellation/exit and later parent cancellation. If caller cancellation already won, return the parent's established ctx.Err presentation, not arbitrary custom context.Cause. If no cancellation won, retain spawn/Wait infrastructure versus ordinary status distinctions. This is context arbitration, not a wall-clock total order. Two streams retain both receipts, but only the winning marker selects primary; no joined-error replacement or public secondary-error body.

Store a private immutable capture-completion receipt on Result only for the actual runner, sufficient for testConnectionStatus/sshStatus to recognize the selected owned callback/read primary on their second call. No external JSON field, exported error type, fabricated provenance for scripted Run results or persistent Engine latch. Internal helpers may share the cause selection, but must not widen it to other error layers. Caller-first still returns caller ctx.Err. A later unrelated invocation has its own token/context and is unaffected.

If a copy stops while the direct child is still writing, owned cancellation reaches the existing watcher independently of bind. The watcher may wait for ready; the callback does not. The caller can finish Start/bind, then Wait can join child and copy completion under the existing TERM/two-second-grace/KILL policy. This removes the callback-before-bind deadlock and the ordinary stopped-copy/direct-child writing stall within those ownership assumptions. It is not an unconditional deadline. Nonreturning raw/reader callbacks, inherited pipe writers, detached descendants, identity failures, unkillable tasks and ordinary child/OS limits can still prevent completion. No borrowed stream close or stronger descendant-stop guarantee is invented.

Existing cancellation_linux.go remains exact: setpgid, ready bind, captured PID/start/group identity, explicit descendant collection on cancellation, owned group signals, existing timer goroutine and done signal. group.finish closes done but does not itself provide an additional timer-worker join certificate. This task adds no new worker and claims only actual existing Wait/copy completion, not stronger child-tree or helper quiescence. Inherited commit/pager/SSH job-control owners are untouched.

## Start, chunk, finish and status boundaries

Retain literal argv, CWD/env/stdin topology and command formatting. Engine.Process start uses existing ShellJoin and nix-specific "cd <root> && nix ..."; test-connection retains its percent escaping; SSH retains sshShellJoin and CSSH's empty shellHook export spelling. inputCommand retains its start-time placement and external-CWD command spelling. No logger scope changes those argument boundaries.

Start is one log attempt. Engine.Process/inputCommand/testConnectionProcess do not gain an eager ctx check before that existing reached log boundary. SSH keeps its explicit pre-start ctx check. Start failure returns immediately before input acquisition/child Start. Borrowed log/input streams are never closed by the callback; input byte ownership and existing nil-versus-empty pipe behavior stay unchanged.

For every positive captured read, log once using the existing "[id] \t"+TrimSuffix(chunk,oneLF)+"\n" shape. Preserve command IDs and stream identity internally; do not add stdout/stderr labels to bytes. stdout/stderr remain independent concurrent captures except merged SSH, where the identical comparable writer must still cause os/exec to give both child descriptors one pipe. Read-fill boundaries and cross-stream order are unconstrained.

After selected capture/read/caller/spawn/Wait infrastructure failure, skip finish entirely. This deliberately changes Engine.Process/inputCommand's former aggregate+summary-on-error output. It preserves prior start/chunks/captured bytes/raw status and secondary causes. No final aggregate replay, synthetic successful summary, extra render or cleanup log record.

Ordinary completed exit0, nonzero or signal status reaches ONE summary using the caller's existing display-status rule. Engine/input retain their current Result.ExitCode presentation, while test-connection/SSH derive their existing numeric signal status. processLogFinish must not re-emit Stdout/Stderr. A summary Write/Flush/reader error returns unchanged with Result/status retained, before inputCommand constructs inputs.ExitError. Otherwise inputCommand converts ordinary nonzero to its existing inputs.ExitError with captured output. Command exit and logging failure are not merged.

C15 is explicit: start/finish/input acquisition errors are OUTSIDE C1. At the immediate adapter boundary their exact error is returned. If a later test-connection/SSH outer status helper sees parent cancellation, it keeps its existing ctx.Err precedence for those noncapture layers. The successful-child -> finish-summary E -> caller cancellation -> second status call case therefore returns E first and ctx.Err at that later boundary. Same for start/acquisition E. No provenance is added to protect them. Only this invocation's selected actual callback/read primary bypasses that trailing override. Unrelated scripted Run errors retain the original outer policy.

testConnectionStatus retains its exact missing cat diagnostic and ordinary signal/nonzero/invalid-status rules. A callback error shaped like exec.Error is not a spawn-missing-cat failure: owned-capture receipt is checked first, preserving its identity. sshStatus similarly checks actual owned capture receipt before existing caller/run/Wait/signal rules. No universal error renderer or interruption mapping is added.

## Complete caller and effect map

| Actual owner/reached consumer | Required boundary and preserved outer policy |
| --- | --- |
| logText -> liveLog -> raw/reader | Exact synchronous error, raw prefix/count retained; later independent writes allowed. Metadata bypasses readers/Flush. |
| Engine.Process -> Engine.nix | Exact selected Process error returns before fallback parsing or retry. Ordinary nonzero may still trigger the existing no-update/experimental Nix fallback. Logging errors do not become completed command failure. |
| evalSettings/Settings/evaluator.argsSettings/eval/inputJSON | Preserve existing cache/reached settings/maxJobs/showTrace owners. Propagate Process/evaluator errors at their actual boundary; do not introduce a new cache invalidation or eager check. |
| Machines/List/inputResolver/read-only inputs/selection | Existing stop-on-returned-error and file/query order remain. No broad command-framework change. |
| Status machineKeys and per-host inputsInfo | C8 explicitly preserves suppression and continuation after metadata eval failures, including a log-origin error. Downstream query goroutines still run; no persistent logging-failure latch. Initial evaluator-construction failure still returns. |
| queryWithInputs cat/realpath/profile/inputs | Returned transport/log error sets Status.Err and stops that host's remaining query. Ordinary unsuccessful uptime remains offline. generation Fetch/Parse warning refusal prevents later inputs query. Existing malformed JSON/metadata handling stays unchanged. |
| Status/generationStatuses joins | Existing one-worker-per-selected-host and complete joins, then inventory-order error selection. No new cross-host first-failure scheduler or cancellation guarantee. |
| generation.LoadBuildList/ParseHostList/FetchHostList | P1 immediate reached warning error; no partial success list. Earlier filesystem/raw/stderr effects retained. Status local build counts, ListGenerations and comparison Builds observe returned error at their existing points. |
| inputCommand -> inputgit.Mirror | Exact immediate Process/start/finish failure; ordinary completed nonzero converts only after successful summary. Mirror existing setup/log sequence stops at that returned error. |
| inputs.Update/setApplyInput | C14 preserves their reached parent ctx.Err override after deps.Run; no production inputs-library edit/classifier. Existing experimental retry only for the existing ExitError path; existing setter temp cleanup and completed replacements remain. |
| inputs.buildCommitMessage | Ordinary changelog/Mirror failures, including eligible log errors, become "(changelog unavailable: ...)" text and continuation. Existing parent ctx.Err or errors.Is context-cancellation classification aborts. A callback error satisfying that classification follows it unchanged; no relabeling. |
| comparisonRender | Header/blank failures remain outside per-role rescue. Ordinary Mirror/log-body Puts error is printed through the existing rescue and role processing may continue. comparisonCanceled retains parent/context classification. No universal comparison abortion on logging failure. |
| testConnectionProcess/runTestConnection | Immediate adapter/error/status layering above; serial next machine is not reached after returned infrastructure failure. Ordinary host failures are still collected and final public success policy is unchanged. |
| sshProcess/sshRunMachine/CSSH | Actual capture receipt preserves C1 only at selected status boundary; C15 preserves outer parent override for other layers. CSSH ordinary nonzero remains ignored. Merged capture/current env/input semantics unchanged. |
| sshParallelProgress/current sshLive | Keep firstErr under worker mutex, cancellation of its existing child scope, full worker join, and final e.Context.Err override. Current runSSH combines body with old view.finish via errors.Join and may add parent ctx.Err; do not rewrite that higher owner here. Old SSH tail/read/render/header/color/progress migration is separately assigned. |
| supervisor.handle exec.run | Exact Process error returned before replay/output-success result. Existing RPC encoding converts it at its own boundary; extension may handle it. This is not a process-wide poison bit or protocol change. |
| Invoke/Hooks | scopedEngine shares raw owner. Existing protocol/watch/Wait/WaitHandlers/cache/error/status rules remain; root final log close follows completion. No RPC schema/SDK/service expansion. |
| global Process/RunMachine and sshRootShell getent | Remain unlogged unless already called through Engine. Shared capture read failures now have the explicit C12 boundary; no automatic CLI metadata, Attach or command-log creation. Inherited runners remain separate. |
| Main/hook-driver | Metadata refusal stops body; immediate cleanup ownership prevents leak. Final close/remove/status/reporting contract below. Unavailable commands/help stay before log acquisition as currently declared. |

All production logText/metadata/capture call sites at immutable1d are covered above and in the path map. Go permits ignored returned values: compile success alone cannot certify this audit. Later source review must search actual future source for every call, closure and Engine copy, including new consumers introduced before H. A new consumer or changed required propagation returns to lead rather than silently expanding the list.

C8/C14/C15 are intentional layered policies: primitive identity is not a universal end-to-end abortion promise. Logs may contain later independent attempts after an outer caller deliberately rescues an error. There is no latching failure for a future operation to discover.

## Final ownership and cleanup

OpenLog success establishes the root-only close capability. Main changes to a named integer result and installs its defer IMMEDIATELY after success, before any metadata write. Capture original stderr once for final reporting. The existing success bool remains the success-only removal decision; metadata/body failure leaves it false. Every return path, including extension status, unavailable-body error and argument diagnostic, must preserve its existing selected status while reaching cleanup. No new command is enabled.

CloseLog(success) uses the shared owner's closeOnce. The first call freezes the supplied success choice, calls Close exactly once, and caches that exact error. Only if Close succeeded and success was true does it call Remove exactly once and cache its error. False success retains the file. Close failure never removes. Repeated calls return the same cached result without another callback, retry, reopening or secondary unlink. Keep the file pointer/path and cached result available; do not erase them or invent restoration.

Root closes only after its existing children/copies/reverse handlers and any adopted view readers have quiesced. View owners must detach/join before closing; engineLog does not scan or forcibly drain subscriptions. Scoped engines never finalize. Failed acquisition grants no cleanup. Direct fixtures using Log must supply the same explicitly constructed owner, not rely on an alternative lazy path; existing tests that close files manually for reading must avoid a second owning close and state their fixture lifetime.

Exact small shared helper API:
LogCleanupStatus(status int, cleanupErr error, stderr io.Writer) (int,error).
It is in internal/core/log.go and exported only so the actual separate cmd/hook-driver package can reuse it. With nil cleanupErr it returns unchanged status,nil and writes nothing. Otherwise preserve any nonzero status, or choose1 if zero; write exactly "log cleanup: "+cleanupErr.Error()+"\n" once to the borrowed original stderr. Return the exact diagnostic writer error, or io.ErrShortWrite for short-nil. It does not call CloseLog, log recursively, flush, retry or choose another stream. It is not a generic result/ensure framework.

Main's defer obtains cleanupErr:=e.CloseLog(success), then assigns the named result from LogCleanupStatus. The reporting error has an owning helper/test boundary; the int-only Main cannot reliably emit a second diagnostic through failed stderr and must remain nonzero without further attempts. hook-driver calls CloseLog and the same helper explicitly BEFORE os.Exit, observing its returned final code. Original cleanup cause remains separately cached on engineLog/returned by CloseLog; reporting failure does not overwrite it or enter Process/RPC JSON.

Earlier body error or unsuccessful status stays primary. A sole cleanup failure changes otherwise-successful status to1, after any already printed body output. A Remove failure follows successful Close and leaves whatever actual path effect occurred; no success/rollback inference. C13 is a named Go reporting/cleanup correction, not source Ruby ensure or late-close equality.

Current sshStdin descriptor/temp cleanup drops its own close/remove errors; inherited runner cleanup and old SSH view errors retain their actual owners. Audited OpenLog fixtures in ssh_test.go and ssh_live_linux_test.go close their test-owned file directly after completion and do not also call CloseLog; they need no second-owner construction and are not used as evidence of production CloseLog propagation. Direct-log readback closures in the edited ssh_log_test.go remain single-close or are moved to the actual root CloseLog(false) owner; never close manually and then assert a successful owning close. This task changes final LOG cleanup only. Do not silently substitute C13 for each family's Stop precedence or broaden to every file/resource close.

## Actual view use and later family boundaries

An enabled/disabled real ui.OpenLiveView receives e.attachLog directly in owning composition tests. It must observe raw-write/Flush/reader ordering, split LF/UTF8, retained suffix after FeedLine failure, detach quiescence and drop-tail. A shared scopedEngine writes through the SAME owner and membership while the root metadata write bypasses it. This demonstrates a usable actual seam, not two unrelated test logger objects. The unit wires existing production writes through liveLog immediately, but starting production views remains the separate family/public owner.

No-self-detach and returning-callback preconditions remain explicit. Actual view reader only copies/feeds; no console lock, Stop, recursive log or child cancellation occurs inside it. On normal teardown, detach prevents new admission and joins admitted calls before pending buffer/queue/render teardown; only afterward may the root close its log. Renderer failure is still observed by Stop, not fed back as a capture callback error unless a real reached callback itself returns one. Resize error is still the unchanged first channel cause, with separate unregister/release errors. Neither becomes an automatic Process cancellation in this design.

All seven real-family outer observation sites remain due: single copy, bulk copy, activation, health checks, SSH, build and generation GC. They must observe the terminal Errors channel at admission, before/after reached operations, completion, normal Flush and after Stop/release, preserving each actual caller sequence. Copy/bulk/activation/health/SSH/build retain the accepted Stop-ensure priority; GC preserves its selected earlier primary. No Stop-only routing or arbitrary-stack interruption is certified. Bars remain synchronous with explicit GC Finish policy; no timer/meter/parser/scheduler import. Public headers/color, old SSH presentation migration, shared console/terminal lifetime and final console close are separate owners.

## Finite verification plan, not execution

No Go/Ruby/Nix/provider/test/clock/child/TTY/signal/native operation was run by this design task. Static Git reads/hashes and coordination identity reads are not semantic tests. The later implementer must bind actual command path, argv, source CWD, environment, stdin treatment, separate raw stdout/stderr, native status/duration and exact source-at-checks. Do not backdate provider observations, invent DEVNULL, use broad selectors, disable analyzers, or replace failed receipts with a later pass.

P1 planned new owning tests: TestGenerationWarningBuildRefusal, TestGenerationWarningHostRefusal, TestGenerationWarningFetchRefusal in the existing generation tests; TestGenerationWarningStderrOrder in core/generation_test.go. Use actual LoadBuildList with disposable configuration/record directories and supplied finite enumeration; first rejection refuses and a later sentinel entry must not be reached. Also fail the later newest-supported warning after earlier effects, returning nil list. ParseHostList uses a malformed first link followed by a valid/invalid sentinel line: no later warning or successful list. Nil Warn and successful warning preserve the exact existing list/number/date/order cases. Fetch uses its existing scripted runner and returns the same warning error. Core stderr scripts exercise write error, short-nil, no log after refusal and exact message bytes; P1 honestly asserts only its own stderr/error capability until P3 binds live errors.

P2 planned exact selector lists all11 names, anchored as a single alternation: TestLiveLogInertAndLazyBindings; TestLiveLogRawStagesCountAndPrefix; TestLiveLogRegistrationFirstErrorAndNextWrite; TestLiveLogSnapshotAttachAndDetachBeforeAdmission; TestLiveLogDetachQuiescesEveryAdmittedWrite; TestLiveLogDetachMembershipAndUnrelatedReader; TestLiveLogRawSerializationDoesNotImposeNotificationFIFO; TestLiveLogBorrowedArbitraryBytesAndNoClose; TestLiveLogActualDisabledViewLFAdmissionAndTailDrop; TestLiveLogActualEnabledViewComposition; TestLiveLogDetachDeterministicQuiescence. Do not weaken the Go1.25 gate or replace it with sleeps. The last test's deterministic join evidence supplements the older test, not an execution claim for Go1.23/1.24.

P3 planned pure/scripted groups in log_process_error_test.go:

1. TestLogProcessRawStages — exact zero/partial/full counts, short-nil, full+error, Flush refusal, reader refusal, arbitrary invalid bytes/NUL/empty chunk, no reader/Flush after incomplete raw write, no replay/repair.
2. TestLogProcessSharedScopedOwner — actual scopedEngine constructor plus actual liveLog/LiveView attachment; two scoped/root writers share raw serialization, metadata bypasses Flush/readers, registration/admission/quiescence remains actual. Use channel scripts and returning callbacks, no production scheduler hook.
3. TestLogProcessCaptureCountsAndOrigins — finite Reader scripts for n>0+nil, n>0+EOF, n>0+readE, zero+readE, callback io.EOF/EINTR/EAGAIN/EPIPE/EIO and short writer/error; preserve capture prefix/count, callback primary/read secondary, no later read/callback.
4. TestLogProcessCauseArbitration — owned callback first then parent; parent first with custom Cause; callback itself context.Canceled; parent cause containing/being another invocation's marker; two streams with independent secondary causes; callback before an unbound child's ready channel must return without waiting on it. Exercise the actual cause helper/context, not errors.Is classification or a fake callback queue.
5. TestLogProcessJoinedSelection — finite two-copy channel scripts retain each receipt until both joins; owned winner versus derivative Wait/ExitError; caller winner preserves ctx.Err; ordinary exit and infrastructure distinct. Pure tests prove selection/data ownership, not real os/exec Wait or signal progress.
6. TestLogProcessMetadataRefusal — each actual metadata projector returns the same error and bypasses readers; no later body callback in the small owning CLI sequence, and actual native entrypoint proof remains the separate cell below.
7. TestLogProcessFinishBoundaries — exact start/chunk/summary order, no aggregate replay, no summary after selected infrastructure failure, ordinary nonzero reaches summary, summary error precedes input ExitError; no new timing injection framework. Test deterministic record parts and existing time/ID owning seams without claiming native clock parity.
8. TestLogProcessOuterStatusLayers — actual testConnectionStatus/sshStatus with actual capture receipt; second status after later parent cancellation preserves owned capture/read E. Successful child then summary E then cancellation selects ctx.Err at second status; same for start/acquisition E and unrelated scripted Run. Missing-cat callback shape remains exact E, actual missing executable keeps old diagnostic.
9. TestLogProcessCloseOnceAndReporting — root/scoped contract, repeated/concurrent CloseLog same result/frozen first choice, Close error forbids Remove, body-failure retains, Remove error, successful remove, no acquisition/no capability, mismatch/reopen fixed errors, one original-stderr diagnostic/error/short count, chosen nonzero preserved, sole cleanup failure1.
10. TestLogProcessCallerRescueBoundaries — actual existing comparisonRender with supplied Mirror/log cause and actual inputs.BuildCommitMessage/Update source callbacks; ordinary rescue versus context classification/parent override, later sentinel effects as dictated by those callers. No production inputs change or source-parity claim.

Existing owning tests are updated only where new return signatures/explicit owner and selected streaming behavior require it. P3 generation tests must prove a successful stderr write then actual raw/Flush/reader E returns immediately and later generation parsing/query does not run. Existing test-connection/SSH captures and metadata byte assertions remain; new tests distinguish count at raw versus child boundaries. Historical Expected, fixtures, captures and normalizers stay frozen. Do not rewrite golden transcripts to conceal C2/C11 differences.

Status/evaluator and real CLI/extension/Process end-to-end tests cannot be proved by mocking their missing internal injection points. They belong to explicit opt-in native cells, using actual source and owned fixture programs; no production fake command runner/global log factory is added only to make a source-only test pass. The existing native comparison harness may supply containment ONLY after its exact independent reviewed handoff; its active WIP is not input here.

Later finite native cells in log_process_error_linux_test.go (linux && logprocessnative), each requiring separate selection and exact providers:

- N1 TestLogProcessNativeCallbackBeforeBindAndJoin: actual finite fixture child writes immediately, actual callback refuses, sole Start/bind/Wait and returning copy completion observed. Child remains writing until cancellation to expose stopped-copy progress. Preserve exact PID/start/group/cancel/status/capture records and first-failure cleanup.

- N2 TestLogProcessNativeSplitAndMergedStreams: independent stdout/stderr and existing merged SSH topology with finite distinct byte tokens, capture counts/status and no aggregate replay. Do not require an arbitrary cross-stream chunk/order.

- N3 TestLogProcessNativeRawFileAndCleanup: owned disposable real log file, actual raw Write/close/retention and rename/remove-path cases; injected Flush failures remain injected because native os.File's user-space Flush is no-op. Distinguish real disk errors from scripted callbacks; no production filesystem/GC or fsync.

- N4 TestLogProcessNativeStatusMetadataSuppression: actual Engine.Process/evaluator via finite local fixture executable under a disposable root. Refuse one reached metadata log attempt, prove exact primitive E and unchanged Status suppression/downstream admission; contrast a query failure that sets Status.Err. No real Nix evaluation/SSH endpoint or fixture regeneration.

- N5 TestLogProcessNativeEntrypointAndRPC: actual Main/hook-driver metadata refusal before body, final code after Close/Remove fault at owning helper versus actual disposable file cases, scoped reverse exec.run service failure/handling with exact current protocol. Do not claim int-only stderr reporting reliability. Fixture failure mechanisms remain test-owned; no source global override.

- N6 TestLogProcessNativeViewDetach: actual existing view/log composition with finite owned output/descriptor or selected PTY, returning callback, detach quiescence before view/log teardown. Background renderer and resize errors remain separately observed, not callback-cancellation surrogates.

Tests requiring unavailable production fault injection must use existing owning helpers for the fault contract and explicitly state which actual entrypoint path remains a native observation gap; they must not add a global factory or test-only scheduler to claim coverage. Real children run only inside newly owned fixture context with exact control/status/cleanup ownership; no launcher-terminal capture, unverified PID/group signals or descendant guarantee. Any reuse of the accepted comparison supervisor/subreaper harness requires its separately reviewed exact source and selected route; no broader harness import is hidden here.

Separately planned original source comparisons O-L1/O-L2/O-L3 exercise original Logger write/flush/cli-reader bypass, TTY::Command start/chunk/exit versus error/ensure order, and actual child/stream errno behavior in disposable contexts. They require exact pinned Ruby/library/provider/fixture handoffs and separate execution selection. Source scripts asserting callback errno behavior are not observed EINTR. One unobserved actual errno/native branch remains UNPROVED, with no retry-until-pass campaign. Source Ruby's callback errno rescue, stderr truncation and force_encoding remain named differences, not normalized away.

Quick selections later: exact P1 test names in ./internal/generation and ./internal/core; exact11 P2 names in ./internal/core; exact10 P3 names above. Also select only these four inspected metadata tests from core/log_test.go: TestInputLogArgumentsM02ObservedHeader, TestTestConnectionLogOriginalHeaderAndEncounter, TestInputLogArgumentsShortHeaders and TestInputLogArgumentsLayoutBoundaries. They use parsing, disposable regular files and metadata formatting, without launching child/provider/native-terminal work; the historical literal expected headers and their hashes stay unchanged. Each selection is a full ^(Name|Name)$ alternation in its owning package; no prefix-only test selector is implied. Use -count=1 and a finite timeout, no go test ./..., -race, siteconformance, nixliteral, listener/provider census or native tags in this source-only phase. Go compilation may compile other package tests without selecting them; do not call that execution evidence. Compile the tagged native test source without executing it: go test -c -tags logprocessnative -o <NEW-owned-receipt-dir>/logprocess-core.test ./internal/core. The output path must be absent and belong to this future check; never run the binary as part of compilation. Run ordinary all-analyzer go vet -tags logprocessnative ./internal/core as well as untagged affected core/generation vet; no stdversion disable or Go-version override. Tagged source has no TestMain, init/startup effect or default native action. The compile binary, native source and exact dependencies must be bound to the later selected execution; a successful compile/vet is not a native pass. Exact changed-Go-file gofmt/lint, staged/unit/full-range whitespace and declared normal hooks are separate planned checks. If a check unexpectedly requires a provider/native action, stop and report rather than silently expanding.

After source quick checks and ordinary commits, independent all-four High-risk review covers final bytes/APIs, actual caller graph, counts/errors/cancellation, resource lifetime and complete history/migrations/repeated streams. Then separately select finite native/original cases and provider bindings. Full module/race/platform checks, package build/check/install notices, operational original comparisons, Ruby-free normal package behavior, mixed core/extension/configuration versions and final assembly are later explicit gates. C-U required native rows remain required before public C; public C precedes B1. This design grants neither native execution nor public/source assignment.

## Licensing and exact source dependencies

Project LICENSE.txt remains the actual GPL3 source; no license rewrite or generic attribution inference. liveLog is new owner code derived from project contracts, so importing it adds no third-party notice. Existing ui/view/family/pager/live-terminal notices remain byte-exact and retain their owners. No unused display-width table or optional provider is imported.

New process_log_source.NOTICE identifies the original project Logger/LineBuffer/command sources and the actual pinned tty-command0.10.1 files used to retain command-log presentation/order. It includes the COMPLETE actual LICENSE.txt text once: MIT, Copyright(c)2016 Piotr Murach (https://piotrmurach.com), including permission/condition/disclaimer. The exact1105B pinned license SHA is in the source table. No HighLine/GPL2-only/MIT substitution or unrelated io-console terms are copied into this notice. If later code adapts another implementation, that source/licensing boundary requires its own assignment.

Package postInstall installs this source notice byte-exact under share/doc/confctl-go-prototype/process_log_source.NOTICE using the existing regular444 notice convention. It imports no live-terminal runtime feature and changes no runtimeShell/provider/registry/module dependency. Existing C-U notice-installation obligations remain separate and must be reconciled at actual H without dropping them.

The following source maps are static observations, not source execution or whole-workspace equality. All MAIN source entries are immutable1d preimages for trace/review; they must be rebound against future H before edits. The P2 map is authoritative final import content. The nine pinned TTY members were read only under C7/C9's exact nominated root; new member hashes are current observations, never invented historical acceptance. child.rb/printer.rb were absent listing names and were not read.

### Final import map

All three rows are mode100644 from exact3e0ca7ff68ca689c67eed02d1c8d1960ab3c3c1f. They are absent in immutable MAIN1d. The14 view/family source/test/NOTICE rows used by the sibling parent were compared with MAIN and match exactly; MAIN additionally has the accepted measurement/terminal/wait capabilities. This establishes the narrow import context, not compatibility of all sibling ancestors.

| Root-relative path | Git blob | Bytes | SHA256 |
| --- | --- | ---: | --- |
| internal/core/live_log.go | 1d686963da8d24a6a66e0df8da9e15acfd7f306a | 3318 | f9e6fb3f72ba8cc2294462acb4229d233c90b3b63a37410dbf0f72721d051264 |
| internal/core/live_log_test.go | 45568c75a69c376b2c961c9ca90eccd354962796 | 15538 | 9db1cd1a217487fc80b7faa9474fcd1d32199a83377ffa757d4c0e90bb859253 |
| internal/core/live_log_synctest_test.go | ab420df1eaef3a06c9a9f6ae76ff6f94187bd20e | 3122 | 4f019b0044a1661f1831c7071ee86dda9a0769a53bf33f056cf25114c574830d |

### Existing preimages and trace-only sources

The following50 rows bind immutable MAIN1d, mode100644 unless stated. P1/P3 identify the32 existing edit owners; the rest are trace-only, not additional edits. SHA256 binds full bytes in addition to the Git blob. H's actual overlapping preimages must be recorded later; no full source-from-worktree equality is asserted here.

| Root-relative path | Git blob | Mode | Bytes | SHA256 |
| --- | --- | --- | ---: | --- |
| internal/core/engine.go | 4f155f02c0fea7e6bf6402e1043188048d890b4d | 100644 | 6504 | 244026dd601f6f26b80a7617a63300644bea0ca0b59f4529f91139ed11b9cf7b |
| internal/core/log.go | 4099df668c520d418e7641d3937ee28ed487256a | 100644 | 8082 | 9637a5651a8c9b12818d6ca76270ef7367fb69fa1aa3750cdf067912725c9692 |
| internal/core/process.go | 5b5704d60d86ec682e955e4fb12c1803c285872a | 100644 | 3159 | 3b9f3b2d355a5e2d9686fa1b1cc33ec7374ce267282cce4f66630153a73edc0c |
| internal/core/test_connection.go | 800a214a041c5d31ab8f8f359e5c828d216f750a | 100644 | 6590 | 841c25330e9d79cb47c3716935a86d3aa8f92f1106eaf6efe1647b0e5fe71d83 |
| internal/core/process_ssh.go | 5983330bd8cde88c4270fc5a7cb78d56bce24552 | 100644 | 2351 | ad75f1c97dc20560c03a62da5bb83cab5250fd40c37ffd90ccb7c3ebff8ff937 |
| internal/core/ssh.go | 2b7aaaf3ee9b66b1e5350dd54c840767c7397a87 | 100644 | 13345 | 901c04a3ad550cf07c890db7fee475a6ea7ed99fbdf367a7b010ee2e09c7c8ba |
| internal/core/inputs.go | 0efffee77fbb9ed2a3ebd0da2450fea9f0243c6d | 100644 | 14312 | a029837cf7b00a909cc8e6a5b6235ee1741b7aeb88f05588c28646068576c121 |
| internal/core/generation.go | 5265a872026d259d02df7064a9325cd07fb5501f | 100644 | 10179 | ab8d28911dd64aee6a6a45ae13384fbb58430290bdc70f246b1f1681a6983a9a |
| internal/core/compare.go | 85ead4652bf0353d4d652582a78fa5504f8dbd90 | 100644 | 19295 | f70c7c6ca0f7a7a710bdfb805a2c4dadfc902462ce80c17df7352ee01224bd1c |
| internal/core/extension.go | 3521e3e914e73bcfb53c4b56c9f4392bab505cc0 | 100644 | 11633 | 4b5aae8570fd199c0d15d9062064ae60eb7f9daf5c067da6f621b024aa049cac |
| internal/core/cli.go | 74028872c9e1690ae5fc3c6094e2c78f8a8a320b | 100644 | 9735 | cf5c6c0a08e758558358b90f38a408bb80a54200d3e266a31831b8137b0cc608 |
| cmd/hook-driver/main.go | 0cc976967b2e783a0184e7ee0c4bc3f9e6ace0f8 | 100644 | 787 | 86022b30f584d7799c8e2f6fc40c3eaf1be93e75aa0343de3e77d3c7692e8391 |
| internal/generation/list.go | e4acf664b0001f0a8b2ced28b841d24aeff5398c | 100644 | 5491 | 06f3b2c54418a7efda5c8b3a89613fb574eb4e4ffa3dc3ef5db25e11428cfcc1 |
| internal/generation/host.go | 5d5bf20beb34b76428d5184dbb401dd64c02fdd8 | 100644 | 6482 | 4254841bbd79fc68018eba6431c06b233ce73ad1f2b56a20b7281e76a720aeb7 |
| internal/generation/list_test.go | c2bb96f6062ce18a709e3084187da0cfeb1e0494 | 100644 | 5907 | 771e99004d1ddeca8e68155f5ea3994cf3a718227d7f92c7e8df594cadf67301 |
| internal/generation/host_test.go | 5d7777b7653093eb1069a7b39d8f3ad4e1d9be0a | 100644 | 10487 | fdaf412677288865e9c816921822a346d5d8db35f2ac72c46dd1e5c045213e56 |
| internal/generation/selection_test.go | 2a221ba4ae3a29d6ae7a8510d3f38bd7846521f4 | 100644 | 19291 | c507362170deb131ee67617ee6cc2d36ee21a772c28723ddc9912edd466ee803 |
| internal/generation/unified_test.go | 796bb1d9c6d0ecc23e726cd0fa78e8540dab500d | 100644 | 11625 | 6a071b592787a67e49db1d2efb181336ead02f11a73013fa1c80df405cc8b417 |
| internal/core/compare_test.go | b205cdaeff645815500843086f32e5ad7276a5af | 100644 | 31290 | fcec6e908e4e53ef615979f850845b8336431f8ec24bb80f47265ce33b36ca9a |
| internal/core/compare_log_test.go | 200a73406dcecd6cbf847cdde28bc67e5b617278 | 100644 | 11406 | eeb3b9a0e1c48a4f6702db323516ae505d62f43f5b0672e0d2711f08371d07df |
| internal/core/cli_test.go | 0c7999f08e0d465e88579f2166bc84d923d9f3c1 | 100644 | 32625 | ab5d32dee2a506b3df1eee21caf70ae4dfd2d3d9522e825c93599eba4254eaf0 |
| internal/core/generation_cli_test.go | e103288d0e3949f13f56cdc70db7c8baae1faa95 | 100644 | 9868 | 8e8300a37a9e9a5c08850a5ad8b6e18af8db235cde87ce41a9da8b02485adc6c |
| internal/core/generation_test.go | 1e0d0e17a737090ccd988dfdb276a53d998605ea | 100644 | 15267 | e312c70cb7ad883214880e5982539be0120eb4e9117dcbdbd3db6dca3916946f |
| internal/core/inputs_update_test.go | 19c65235cf6259a02c8c06dc2adc5f5a6df008b9 | 100644 | 16418 | 7d40d140bcc6fd8c30a8e80234127bfba46419aa77d31b830b526688adb56ff0 |
| internal/core/log_test.go | e8f03774032ced62e43f69e4de4f63fe577b9d3b | 100644 | 9899 | 67146fdc5e91caa4c7ad9ec969308a45c5f84bc88867c9a0e14817a8324f1f84 |
| internal/core/ssh_log_test.go | 892a2ab2cbf67165dba6a41e44c38990fc8b382b | 100644 | 3556 | 91b2c04ff5a8f87e5f7cbce9ded92e96617db518856568f9c7345cfea07855f9 |
| internal/core/test_connection_test.go | ceda14a938d936a595544d81a798ee12040e5905 | 100644 | 20768 | 25d4e943bccf95efdd4a08e39c1a225fb2d19ff835d37d29819c011b7a5bc7ae |
| internal/core/status_test.go | fe3bdbf28a838091ce17c12e805b3245becd1cbe | 100644 | 8575 | e4d166f31057bf9d3f8f14a1798013f3af3a23612d2875bfbef0dbd5d9b00198 |
| internal/core/supervisor_test.go | de248397ff1dabfdfc35741c1c82a67e9fa7445d | 100644 | 4567 | b9974233b0e046e444f555ace85d3d7482b58bdba935e47ce6db7716baec0565 |
| experiments/confctl-go/README.md | 84104457a0a396f3f669a444b06b52cceccdaf5b | 100644 | 18265 | cc28f29f86fe62b9050fe980551a1a71b7a5012f093446a609adc681ac3de59b |
| docs/compatibility/interfaces.md | d1efe39720fbc639640414252e72af85ed47e27d | 100644 | 35445 | a51eeed8ef6c1b628e5cb5e8f08c23e81645ce0ed71b5335998ae29a1c03f47a |
| experiments/confctl-go/package.nix | 7d892124420597d95dc0016e5047c622a38eff30 | 100644 | 993 | 9640d740c9809357fd3138d55fe22291e0cbdfa9027c3167cbf30d935b5181dc |
| internal/core/status.go | a351a3739f8e919f7cf012874ef5409655e6a897 | 100644 | 7985 | 79af9a0d925e39e6584223e27062c3999be643f2043457fa4382d560d94b6b6e |
| internal/core/cancellation_linux.go | ccde60bc24318efa40d7f5e640e18f693dca8159 | 100644 | 2543 | c13da67bbeb71233b4789cab7cacdcf7ebf3e0f9e7a052ed767076fc02c4be30 |
| internal/core/process_inherited_linux.go | 1f64e2db4e78fc6adec921d51833ee9e471074dc | 100644 | 5517 | e4207bede8de180d1457019e03d53b52de5515a2c5892213efc5e908b6936292 |
| internal/core/process_ssh_inherited_linux.go | 83d13c96574f7124706957fc5883f566e42d85e8 | 100644 | 5728 | 241094edb6f171c9c084acf7a7cb507e58c5afaa614519da15629b7a46596372 |
| internal/core/ssh_live_linux.go | 8201f65b78018d3adcb8e392eb74dc5002c0a7ba | 100644 | 5712 | 00af0a7a9c1cf8d143df69ce5e9bbba98f8d8b746ff9e92e7a295584d6cf5a90 |
| internal/inputs/update.go | 3875f4a494ff4c25667d9cb29264429d3e04e0fa | 100644 | 4118 | 7cd1fe514b90ede7b2e6d5e4481c3e88e14fbda5dd8c85324aedf47c50647707 |
| internal/inputs/set.go | d39c76639bce3e30f522abe2a18c616564c37a2f | 100644 | 14666 | c9095eddd90f3fb9ee92e11b11239bd145c83e60ec982f2de9b949e1018664b0 |
| internal/inputs/commit_message.go | cb1ad0224cdb5fadb80630ee627ac22911881863 | 100644 | 4490 | b952cd8b0927ae9149a587fe7880117436999981cd4d1485057e4d8c0ca11c5f |
| internal/git/mirror.go | 0036ca7f730258f102d5abb2e5ac4a5c739392d2 | 100644 | 2047 | 806e211766e4096980d7705af409c02c76e761e83d620cfb137ea099ccec8e92 |
| extension/protocol.go | 68a0e3146d9ee91a64c66adbef9af09ba62d1e4e | 100644 | 8997 | fe9611afb1620a8d87602a129e9acdcad6dcf884b5064b8173b2720e918fdb6c |
| lib/confctl/logger.rb | 49ba52372751365621beea20f6a43c52c47f5dfb | 100644 | 2436 | 411807c834b088e470536b86e138b6d6949ad9a7e2fafa8d94ee5ec6af8b3217 |
| lib/confctl/line_buffer.rb | e4e90ae5028a07ae6decef1e9e3d02f3cfe49331 | 100644 | 1054 | bac856e33a19047f0500da7c829fbf48aec5889054975e8046e3582d1d17482d |
| lib/confctl/cli/log_view.rb | 649adb6439f765b33218056b0e15a0197348701f | 100644 | 6019 | a1111180c4e4925131287d8cf0fa46da6887738940bd55df63d5ea2b240773d8 |
| lib/confctl/cli/command.rb | 67837b9f27d84a68f1f6bba69fbb3fba14e8a232 | 100644 | 5264 | 3dea0727a68ee472cf170a00c4ba368121eb99351d6c5e76366b7d341f02f5d0 |
| lib/confctl/system_command.rb | 0ae6d87a5b919406a66669d5b00226e322ab50f1 | 100644 | 236 | 4695f3518c75003940dcd1ecb558247648271cfb6d61287dda34d5787ca02493 |
| LICENSE.txt | f288702d2fa16d3cdf0035b15a9fcbc552cd88e7 | 100644 | 35149 | 3972dc9744f6499f0f9b2dbf76696f2ae7ad8af9b23dde66d6af86c9dfb36986 |
| go.mod | 9fef42339dc547ac6d3398dec9094e3f6ea83dc6 | 100644 | 45 | f69c5a3766f7c5fddf6489e8c99591a86f63068a6180d2f10c11370a81659004 |
| AGENTS.md | f0efec495f70562c53c77b885c0f7cb2c87e6e02 | 100644 | 3525 | d71be2e431d8a36a23b9ddad7e7c9f09d7ff06e687e4812886b92ddc8508fa4c |

### Pinned TTY source observation

Root is exactly /nix/store/bynmn4awmv94frj6q2mphvmxggdpwih2-confctl-deps/lib/ruby/gems/3.4.0/gems/tty-command-0.10.1. Each observed file is regular0444. These bindings supplement retained nominations; they do not turn a root/member nomination into an invented historic hash receipt.

| Member | Bytes | SHA256 |
| --- | ---: | --- |
| lib/tty/command.rb | 5766 | 78964497292b918b651d56fdb44dd1e23843f562dc213539026a08c2e5f0eeea |
| lib/tty/command/cmd.rb | 3715 | 133f0b19cc661aefb360c52be0be208d3cbf5b886618f8acea6e4c7729398fce |
| lib/tty/command/process_runner.rb | 5608 | 5d63130809b415a8ddc4080a4f159ca2fc489938933a768cc69cea28339ef773 |
| lib/tty/command/exit_error.rb | 819 | fbdfe88194096b17d576ee0a4777bece343c185475089e9aa917af70ec1884de |
| lib/tty/command/truncator.rb | 2591 | c8682a19c12e840c3dce6b1db08191a4c0ed62cb92aa572e31876f0f18ed36a1 |
| lib/tty/command/child_process.rb | 5757 | 2b07c87294027065994a692128387f56c3f7e3974922377fe809ff129fa9f40b |
| lib/tty/command/printers/abstract.rb | 1201 | 298dbfb2a55bf69db817e509291752d001640e457405b10e164505ae53d380b9 |
| lib/tty/command/printers/pretty.rb | 2280 | 3830490db9cf3f16405cb0d0c35b337e6c8aa7202d1461a8dc70ea5de35747d0 |
| LICENSE.txt | 1105 | b8d735934187b61d2cc1ad437e1aa0e4caaa7e956b9489d5c9c20a46a347f3e9 |

## Compatibility, history, recovery and remaining gates

This changes internal Go callback signatures and real experimental log failure/status behavior. It changes no persistent schema, generation format, lockfile/record parser, API wire shape, extension protocol, module option, Nix pin or installed default. Logs are nontransactional text: C2 changes chunking/order/timing and C11 changes failure summaries. Existing consumers that assumed aggregate stdout-then-stderr log replay must be reviewed; unchanged historical captures must not be represented as new parity evidence. CLI metadata bytes remain unchanged while taking the original raw-only path.

Old Ruby remains the operational tool. Existing enabled experimental commands remain enabled and unavailable leaves remain unavailable. No fleet-wide coordinated upgrade is selected. Mixed versions use the unchanged protocol/records, but old experimental executables can still ignore the failures that this version reports; do not treat identical exit behavior as a mixed-version guarantee. Package/runtime-shell/C-U/public activation, gen-data production warning/prompt gates and final full29 acceptance stay separate.

Rollback to prior software cannot retract log/stderr/terminal bytes, child/host effects, completed lock replacements, warnings already printed or an already successful log removal. Failure logs can be partial even when retained. After close failure the path is retained and no second close/remove is attempted; whether the descriptor was partly closed is an actual error effect, not something this API repairs. After remove error inspect actual path state before operator action. This design supplies no automatic retry, replay, repair, rollback of body effects or persistent failure marker. Ordinary operator recovery requires separately authorized actions; no held task is reopened.

The immutable MAIN reference has16 accepted capabilities from bbde through GP-WAIT; sibling3e has8 through LTLOG, with A1 correction folded into its owning capability. Reuse their prior history conclusions only for unchanged bytes. New MAIN history must contain one exact LTLOG capability, not both old6b and corrected3e or sibling ancestor imports. P1's immediately useful warning refusal, P2's subscriber owner and P3's actual consuming binding are independent logical capabilities, not an excuse to retain redundant transition wiring. The full eventual H..final and pre-bbde/final rewrite history need their own inventories.

At later source release record each ordinary commit's actual parent/tree/message/path diff, complete final and inverse diffs, source-at-checks, final source/mode/blob map, and the whole base-to-head chronological history. Review obsolete implementations/fixups, repeated dependency/channel/input/pin/lock/generated streams, and all migration lineage, including explicit NO MIGRATIONS for this selected work if the actual series confirms it. Do not erase the old frozen branch/evidence or claim G2C-H1 closed by this design; D1–D7's real committed/reviewed assembly must supply that independent conclusion. No new migration, compatibility shim, compiler/module/provider or lock update is permitted without lead disposition.

Complete acceptance requires: exact reviewed H; P1 compile-coherent warnings; P2 exact three-file import; P3 real owner/capture/caller wiring and no ignored required error call sites; meaningful finite source tests plus tagged compile/all-analyzer checks; ordinary hooks/commits; all-four committed source/history review; separately selected and accepted native/original/provider cases; then actual package/public documentation/installation and final module/mixed/normal-tool/Ruby-free/assembly checks as selected. Design acceptance selects none of those executions. Public C remains before B1. I2 remains BLOCKED, full47 unaccepted, full29 not ready.

## Planning-only release and bounded observations

Architect0 used the documentation and handoff skills and full applicable workspace/local routes. Their generic state/portal/registration instructions do not expand this assignment: lead owns state, the portal and tracking registration. This sole complete new brief is the only selected write. No source, prototype, helper, evidence, plan, old design, Expected, fixture, normalizer, portal, index/ref or configuration mutation is authorized. No test/build/provider/native/TTY/signal/clock/child/network/acquisition, hook/trust, artifact-writer retry, merge/deploy/publication or lifecycle action occurred or follows. I2/I3/held79393 and other-owner WIP remain excluded.

The finite original controls are202 direct tracking Markdown/portal files plus11 guidance files, with lead state.md excluded. Baseline portal is76317B/0644/SHAd7c83c188843568e0e1e6cfac6963436058f0289159d41a79bf1a947e8daebb2. Pre-draft comparison matched all202 original tracking controls; two newly present lead disposition Markdown files were observed separately. Additional explicit input descriptors and final before/after results belong to the release report, without a whole-workspace or all-ref equality claim. Metadata uses native integers serialized as decimal strings, not floating-point timestamps. Concurrent differences are reported, never restored or attributed without evidence.

Retain incidental failures precisely: guessed internal/generation/generation.go, cmd/hook-driver/main_test.go and internal/core/comparison_render.go static git-show128 reads; no absent-path retry. Actual owners list.go/main.go/compare.go were separately read. child.rb/printer.rb were absent listing names, not failed reads. A roster parser incorrectly selected top-level members and failed1 after the roster command0; distinct roster.members resolution succeeded. A workspace-root dev-session current returned1/no current session; a distinct intended session-CWD current0 matched the trusted slug with both environment variables absent, resolving identity before session access. Output truncation is a viewing limitation, not a native application failure; full retained read results/slices supply the cited content. Earlier control comparison key-order mismatch was corrected fieldwise, not by rewriting a control. No hidden native streams/status or application failure is inferred.

Saved/live/native identity is architect0, thread01a12199-9e12-7fb2-9ffa-9bfff18c2b53, Astra/xhigh/design/workspace_write, intended tracking CWD, no override/fallback/delegation. Reverify before exclusive creation and delivery. Release uses one compact complete literal writer with no-follow ancestor descriptors, explicit target absence, O_EXCL|O_NOFOLLOW creation0644, complete descriptor readback, then independent full literal/bytes/LF/hash/mode verification and finite after-controls. A refusal, unexpected guard or partial write is reported before any further attempt; no retry/repair is implicit. This release does not amend any previous exclusive design or held artifact-writer failure.

Lead reads and accepts the entire released brief, then separately assigns source on a bound exact parent. Session remains open.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
