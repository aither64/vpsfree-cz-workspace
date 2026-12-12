# Private live view and console ownership

This brief selects a small private Go owner for the actual ConfCtl::Cli::LogView viewport and console synchronization. It is a prerequisite for later build, health, deployment and GC presentation adapters. It supplies no progress-bar implementation, production terminal binding or public command. Lead has accepted the three named port differences and the finite resize-error contract below. Source implementation requires a separate assignment after lead reads this complete release.

## Source boundary and ownership

Use immutable ac2afe17ebc9722e3d6a02540465b5eb367ed6a1 in canonical repos/confctl.git as the isolated source base. Add only:

- internal/ui/live_view.go: lifecycle, input queue, retained lines, two owned loops, logger LF buffer and injected dependencies.
- internal/ui/live_view_render.go: source size calculation, frame and text operations.
- internal/ui/live_view_console.go: one shared console mutex and lexically borrowed locked scope.
- internal/ui/live_view_test.go, live_view_render_test.go and live_view_console_test.go: focused pure/scripted checks.
- internal/ui/live_view_source.NOTICE: source attribution and the applicable complete notices.

These seven files are the entire prospective unit. Keep every existing file unchanged. The base has no internal/ui files; released C-P e3a79bf860ea884a701d7f99cb99fbeda1903feb supplies read-only comparison context and disjoint pager filenames. This unit can later coexist with it without copying pager tables or changing its API. Tiny live-view-specific strip/puts helpers may stay local to the new files; do not extract or edit C-P helpers merely to share a few expressions. Use the existing Go module and standard library. No module, compiler, platform, CGO, package or dependency override.

Imp3 retains exclusive Engine/CLI/registry/Process/log/native composition. Imp4 retains the released GC source assignment; build/health/deploy schedulers and generation owners remain unchanged. The new owner never starts, waits for, signals or cancels a child. C-A and C-before-public-B1 ordering are unaffected. Source scope is the viewport's reached operations, not all tty gems or a terminal framework.

Read basis is the immutable original lib/confctl/cli/log_view.rb, its six cluster.rb callers and generation.rb GC caller, logger.rb, line_buffer.rb and ui.rb; inherited internal/core/ssh_live_linux.go is context only. Accepted build, HC, private deployment, GC and comparison briefs retain their family-specific decisions. In particular, C-P Page/Close precedence, BasicPager wrap/width and stdout/stderr sizing are not LogView contracts.

## Actual consumers and selection

The outer cluster/GC UI predicate is ConfCtl::Ui.tty?: CONFCTL_TTY exactly "0" disables; otherwise both stdout and stderr must be TTYs. LogView adds its own output.tty? requirement; its normal output is stdout. There is no interactive-flag condition. Capture the reached predicate once in Options.Enabled; the private owner neither reads environment nor probes descriptors.

All callers use a bright "Live view" title. Their header strings already contain source color bytes and explicit newlines. The default title is "Log" only when no title was supplied; an explicitly empty title is meaningful.

| Immutable call site | View/input and source progress operations | Normal Flush |
| --- | --- | --- |
| cluster.rb single copy, around 545 | Header bright "Copying to" and host plus LF; fixed 10, reserve 0; direct "[i/n] path". Copy bar width 80; update a changed total before advance. | Never |
| cluster.rb bulk copy, around 592 | Header "Copying to N machines" plus LF; fixed 10; direct "host> [i/n] path". Multi plus host bars; total/top updates and resume, then advance. Failure format or "nothing to do" and advance remain caller-owned. | Never |
| cluster.rb activation, around 680 | Unconditional open_with_logger, even when disabled; Deploying-to header with highlighted host plus LF; auto/reserve 10. Console-protected dry/actual activation messages; no bar. | Yes, after normal body, including reached skip/no-op |
| cluster.rb health checks, around 910 | Conditional view; count/name and Full-log header; auto/reserve 10. Direct description, attempt and final-result lines. Checks bar width 80; one advance per completed check. | Yes |
| cluster.rb concurrent SSH, around 1072 | Conditional logger view; Executing header uses source Shellwords command; auto/reserve 10. Command bar width 80, advance for each returned child. Existing SSH owner stays unchanged. | Yes |
| cluster.rb build group, around 1322 | Conditional logger view; Command/Build-group/Full-log header and trailing blank line; auto/reserve 10. Building/Fetching/top bars, first positive totals and source advances. Lifetime includes retries, output evaluation, metadata and save. | Never |
| generation.rb collect_garbage, around 307 | Conditional direct view; source count/name header, including empty-count trailing space, plus LF; auto/reserve N+8. Multi/host bars; path advance and atomic format+finish. | Yes, also no-worker and ordinary-failure paths |

A Flush is reached only after its caller's normal body, not from ensure/Stop. It is not proof that every task succeeded. GC's accepted exceptional path skips normal Flush/aggregate success, while ordinary false results still reach their normal presentation. Preserve GC's two progress corrections, worker policy and error precedence in its own adapter. Nothing here changes HC/copy concurrency or deployment action order.

Source tty-progressbar 0.18.3 bars/Multi use width 80 and their own default stderr output. This unit provides the console scope in which a later adapter can create/update/advance/resume/finish them. It does not claim a counter, a placeholder bar or the inherited SSH display is an equivalent bar port. Build/copy/health/GC semantic events stay with their existing parsers and schedulers.

## Concrete private API

The following is the intended small interface, exported only across confctl's internal packages. Names may be formatted normally by the implementer; changing its timing or ownership needs the lead.

~~~go
type LiveViewOptions struct {
    Enabled       bool
    Header        string       // raw bytes; empty has zero header lines
    Title         *string      // nil means "Log"; empty stays empty
    Auto          bool         // false selects the actual callers' fixed size 10
    ReservedLines int          // caller count, nonnegative
    Output        io.Writer    // borrowed; normally stdout
    Console       *LiveConsole // invocation-shared, also used by bar adapters
}

type LiveViewOps struct {
    Dimensions func() (rows, cols int, available bool, err error)
    Wait func(context.Context, time.Duration) error
    SubscribeResize func(func() error) (release func() error, err error)
    AttachLogger func(func([]byte) error) (detach func() error, err error)
}

func OpenLiveView(LiveViewOptions, LiveViewOps) (*LiveView, error)
func (*LiveView) FeedLine(string) error
func (*LiveView) Flush(context.Context) error
func (*LiveView) Stop() error
func (*LiveView) SyncConsole(func(*LiveConsoleScope) error) error

type LiveConsole struct { /* one private sync.Mutex */ }
type LiveConsoleScope struct { /* lexical capability; no exported fields */ }
func (*LiveConsole) Sync(func(*LiveConsoleScope) error) error
func (*LiveConsoleScope) Sync(func(*LiveConsoleScope) error) error
func (*LiveConsoleScope) Print(io.Writer, string) error
func (*LiveConsoleScope) Puts(io.Writer, string) error
~~~

Zero-value LiveConsole is usable. The caller supplies the same console object to the view and its bars/messages; there is no exported global registry. The original single invocation's Monitor protected these writes together. A scope is borrowed only until its Sync callback returns. Nested helpers use scope.Sync, which calls the helper with the same already-locked scope, rather than locking the root mutex again. It must not escape, be retained, be sent to another goroutine or be used to enter root Console.Sync recursively. Unrelated goroutines acquire the root mutex. Document and test these rules; do not infer goroutine identity or implement a recursive-mutex framework.

LiveConsole protects complete logical frame or bar/message operations, not a host action or process lifetime. Use defer to unlock on every ordinary error. State snapshots are taken under the view's separate state mutex and released before acquiring the console. Do not hold that mutex while calling a writer, Dimensions, attach/detach/release, Wait or another caller callback. Nested renderer helpers explicitly borrow the console scope.

Options support the actual callers' fixed 10 and auto sizes; no public arbitrary size option is introduced. ReservedLines is an internal nonnegative count, not a new CLI validation policy. Output/Console and the callbacks must be checked at their reached operation, not all eagerly. Disabled Open must not demand Dimensions, a resize subscriber, or an output writer it will not use. Wait is needed at the first reached renderer wait or Flush. AttachLogger nil means direct-feed mode, not an unavailable production logger fallback. A logger-mode caller must explicitly bind that callback.

A successful acquisition callback returns a nonnil release function. If acquisition returns an error after acquiring anything, it must also return its release handle; an error with nil release means nothing remains acquired. Each release must unregister its own callback and quiesce callbacks already in flight before returning, including on a reported cleanup error. It must not remove another reader/subscription. These are adapter obligations, not resource discovery by the view.

The constructor either returns an owned usable view or returns nil and the original operation error after attempting cleanup of every resource it acquired. No error-plus-hidden-view ownership. Borrowed writers/streams are never closed. The view is not restartable; source callers stop feeding and return their lexical console scopes before Stop completes. No reusable lifecycle or cross-invocation UI registry is introduced.

## Start, logger and normal stop

Enabled Open follows source Start in this order: fetch dimensions; initialize the screen; render the empty initial frame; start feeder; start renderer; acquire resize subscription. Only then, if requested, attach a new logger reader. Initial rendering is synchronous, so its output/error precedes thread/subscription/logger creation. Each loop can begin as soon as it is started; subscription/attach are not an artificial renderer barrier. Disabled Open skips all of Start's terminal/loop/subscription work but still reaches a requested logger attach.

The constructor copies the title value/header configuration so a caller cannot mutate them through the pointer while loops render. This is ownership, not eager title validation. Logger chunks are borrowed only during their callback. Append/copy retained bytes into the private LF buffer under a narrow reader mutex. Extract complete LF-terminated lines in order, remove each from the buffer before invoking FeedLine, and return the first FeedLine error unchanged. Keep the as-yet-undelivered suffix pending, as source LineBuffer does. A UTF8 sequence split between chunks is not rejected until a complete line is fed. Direct FeedLine does not split embedded LF.

The production logger adapter must preserve original Logger.write order: write raw log bytes and flush the real log first, then notify the reader outside the log write lock. Logger.cli's direct PP output bypasses readers. Attach does not replay old file content. Do not use SSH's file-polling path as a substitute. A reader error follows the already-written log bytes; it must not erase them or make them secret-free by claim. Logger input may contain sensitive application output, so fixtures use synthetic text only.

Stop is independently callable and returns its own result; there is no Page/body wrapper. Normal Stop:

1. Detach/quiesce the acquired logger reader, if any, attempting it once. Drop its pending unterminated tail; do not call LineBuffer.flush or Feed it.
2. Under state ownership, mark stopping and discard queued input. Wake the feeder's owned queue wait and cancel only the renderer's private wait context. No child context is cancelled.
3. Join feeder, then renderer, observing each loop's stored result in that order. Both joins are attempted even when an earlier cleanup or join result failed.
4. Release/quiesce the acquired resize subscription, if any, attempting it once. While stopping, an already-running resize callback cannot commit a new snapshot; a callback not yet begun returns without another Dimensions access.
5. Cache the Stop result for repeated Stop calls. Attempt no new terminal write, final frame, tail feed, clear screen, cursor restore/show or output flush.

The sequence retains logger-detach before view-stop and source feeder-before-renderer join. Subscription release remains after joins; stopping prevents callbacks from reviving the view during teardown. Do not hold locks across quiescence or joins. A partially acquired subscription/reader uses the same cleanup sequence for whatever exists. Failed detach does not skip joins/release. A loop in a borrowed writer is not forcibly interrupted: its writer must eventually return under the separately selected adapter contract. No timeout, detached goroutine or successful-join claim masks a blocked callback.

For Stop alone, first nonnil result in this explicit order wins unchanged: detach, feeder join, renderer join, subscription release. Retain later cleanup failures in internal test traces; do not replace the primary with a joined/wrapped synthetic error or emit unsolicited messages. In a failed Open, the original dimension/write/subscription/attach error remains primary over all cleanup results. Normal Go shutdown cancellation of the private renderer wait is not a renderer failure. An unrelated Wait error is.

Caller-specific body/Stop precedence is deliberately separate. The later B1/source ensure adapter may allow Stop to replace its body error where its source contract requires that. GC retains an already observed worker/infrastructure/cancellation primary over Stop and reports Stop only when no such primary exists. No universal close rule is imported from C-P. Callers still own the correct order of their workers/runner joins, view Stop and error return.

## Loop errors, scheduling and cancellation

The feeder blocks on its owned queue, pops in order, checks stopping, then transforms and retains the line. The renderer attempts its first iteration immediately, checks stopping before work, and requests exactly one Wait(privateContext, 100*time.Millisecond) after each completed iteration, including an iteration with no dirty data. It checks stopping before that wait. This is a post-iteration delay, not a ticker and not elapsed-time catch-up. There is no timer owned by the caller's child runner.

Flush(ctx) performs exactly one Wait(ctx, time.Second), even for a disabled view. It returns that wait's error unchanged. It does not inspect queues, force a snapshot/render, join loops, require generation equality or extend a prior wait. Neither FeedLine nor Flush consults stored background-loop errors. They must not turn a failed renderer into a first-error fail-fast path, cancel host actions or stop the other loop.

A returned render/write/renderer-Wait error ends only that renderer and is observed by Stop when it joins the renderer. Until then the feeder may keep accepting valid lines and Flush may complete its ordinary wait. No async error observer, error channel consumed by core, or hidden poison flag changes this timing. The supported feeder's transformations are pure after Feed admission; do not add a fault-injection API or recover arbitrary Go panics to manufacture Ruby-thread parity. Keep its join position even when its normal result is nil.

This unit has no parent-context watcher. Its own renderer wait context exists solely for Stop. The family owner handles invocation cancellation, joins its own children/workers as required, and calls Stop through ordinary cleanup. This wakes only view-owned scheduler/queue waits. Flush uses the supplied context, so a caller can cancel that one wait under its already selected cancellation policy; Stop does not cancel a separately in-flight caller Flush. The owner serializes normal Flush and teardown. Callback cancellation errors retain the same operation-specific precedence as other errors. No signal delivery, remote stop, host-action undo or I2 behavior is implied.

## Size, queue and resize state

Dimensions models source IO.console/winsize only. It is called during enabled Start and each reached resize callback. If it errors, return the unchanged error; do not invent default success. If available is false, select 24x80. Otherwise independently replace rows<=0 with 24 and cols<=0 with 80. The private callback uses integer native dimensions; the later adapter owns the selected source branch and conversion.

Auto size is max(rows - rawHeaderLineCount - ReservedLines, 10). Count LF-delimited header lines including an unterminated final line; a terminal LF does not add another empty line and an empty header has zero. There is no extra subtraction for title/footer. Fixed size is10. Use safe subtraction/clamping for the actual integer input, not a new terminal-height heuristic. No stdout/stderr fallback, environment size, tput, stty, getch, pager wrap or Unicode cell-width provider belongs here.

FeedLine first verifies valid UTF8, then strips exactly ASCII NUL, TAB through CR and space from both ends. It enqueues the whole resulting string, even empty and even disabled. It does not strip NBSP or other Unicode space. The feeder replaces every remaining TAB with two spaces, appends the result, shifts oldest lines until the count is at most current_size, then advances the generation. There is no input-line maximum, retry or backpressure policy added by this unit.

A successful resize computes all dimensions/current_size locally, then commits them together under the state lock and advances the resize epoch. It does not prune retained lines. A shrink redraw immediately shows the FIRST new-size entries from the old retained list; only the next Feed's feeder update shifts old entries down to the new limit. Growth never restores already-dropped lines.

SubscribeResize receives func() error. The callback synchronously returns a Dimensions error unchanged to its invoker, leaving the old dimensions, size and epochs unchanged. It is not a renderer failure and must not poison Feed/Flush or cancel anything. Concurrent callbacks serialize dimension-read/commit ordering through a narrow resize gate, without holding the state or console lock across Dimensions. Stop marks stopping and later quiesces the subscription; a result arriving after stopping cannot commit. The adapter may not discard callback errors. How production native signal delivery surfaces them remains an explicit unresolved later adapter gate; it is not certified by this private contract.

Snapshot retained lines and dimensions coherently. Maintain monotonic generation/resize epochs and consume only the epochs covered by the frame; a feed/resize arriving during console writes remains dirty for the next iteration. Use private exact counters (for example math/big.Int with copied snapshot values) rather than unchecked counter wrap. No general event bus is needed. Resize dirty causes one clear-screen before its scoped frame; a plain feed causes only scoped rendering. On a render error the loop ends without retry.

This serialization and owned unregister/quiesce replace source's unsynchronized resized flag and unconditional Signal.trap('WINCH','DEFAULT'). They are the accepted named race/teardown timing difference, not a proof of source native scheduling equality.

## Exact text and output operations

Use literal source Linux cursor bytes:

| Operation | Bytes |
| --- | --- |
| clear screen | "\x1b[2J" |
| home | "\x1b[H" |
| clear line | "\x1b[2K\x1b[1G" |
| save position | "\x1b7" |
| restore position | "\x1b8" |

Print writes its exact bytes. Puts appends one LF only when absent; empty means one LF. Respect writer errors and partial output. If a writer reports a short count without an error, return io.ErrShortWrite, with no replay. Preserve the following logical write sequence rather than precomputing a complete frame and validating later fields before their source access. Native syscall write coalescing is not claimed.

Init holds a console scope for rows separate blank Puts operations, clear screen, home. It then releases that scope; Start separately acquires a scope for the initial unscoped empty frame. A frame writes:

1. For each raw header line, clear line then Print the exact line, retaining its LF if present. An unterminated last header stays unterminated; header bytes are not UTF8-validated or trimmed.
2. Clear line, then compute and Puts the title bar.
3. For each current_size slot: clear line, then Puts its fitted line or an empty string.
4. Clear line, Puts "<" plus max(cols-1,1) dashes, then one blank Puts.

A normal scoped render holds one scope across save, home, frame, restore. Resize additionally prints clear-screen before that scoped sequence under the same outer scope. If any reached operation errors, stop there. Restore is an ordinary final write, not an ensure on a failed frame. Never add hide/show cursor, alternate screen or a final screen repair.

Title-bar computation first validates the title's UTF8 at THIS reached point, after header and title clear-line writes. Remove only Rainbow's SGR pattern ESC "[" [0-9;]* "m" when counting title characters; keep the original title bytes in output. Count Unicode codepoints, not graphemes/cells. Output original title, one space, max(cols-uncoloredCodepointCount-2,1) dashes, then ">". Other CSI/OSC sequences are not stripped.

fit_line uses width=max(cols-4,1). If the codepoint length is >=width, take indices0..width INCLUSIVE (up to width+1 codepoints) and append "..."; otherwise keep it unchanged. Thus at cols8, "abcd" becomes "abcd...", "abcde" becomes "abcde...", and "abcdef" becomes "abcde...". ANSI escape characters remain counted; combining marks are separate; wide characters still count as one. Do not apply Strings.wrap, display_width, grapheme tables or a rune-width approximation.

Valid UTF8/codepoint operations are the accepted encoding narrowing. Invalid direct/logger line errors synchronously at Feed before queue insertion; invalid title errors only at reached title-bar computation. Header remains raw bytes. A disabled invalid title is never examined; an invalid line is still rejected when fed to a disabled view. No replacement character, transcoding, locale fallback or all-Ruby-encoding claim. Existing raw logs and already-written header/cursor bytes remain even when later text is rejected.

## Named differences and limits

Lead accepted, bounded to this owner:

1. Cleanup of partial Start/attach and Stop attempts every acquired release and both joins, wakes only owned waits, and retains the operation primary on constructor failure. Original start/attach precede the source ensure and can leak; its first failing cleanup/join can skip later cleanup. There is still queue discard, no final render/repair and no undo of earlier output.
2. Coherent snapshots/monotonic dirty epochs and an owned resize unregister/quiesce contract replace the source flag race and unconditional WINCH DEFAULT. Shrink retention, immediate iteration and post-iteration waits remain.
3. Valid UTF8/codepoint admission and exact reached invalid-line/title errors narrow Ruby's encoding surface without replacement or eager title validation.

The accepted finite resize-error callback is specified above. Production native delivery remains unresolved. Background-loop failures remain Stop-observed, not a fourth fail-fast correction. No Ruby thread diagnostic/report_on_exception equivalence or Go runtime panic behavior is promised by these callbacks; later finite native comparison must identify relevant diagnostics without turning them into a new action-cancellation policy.

## Finite quick acceptance after a separate source assignment

All tests here use memory writers, finite channels and scripted callbacks. Coordinate goroutines with explicit gates/done channels; no sleeps, elapsed-time assertions, native descriptors, signals, children, ioctl or terminal operations. Test against source-derived byte/trace expectations, not goldens learned from the new implementation.

| Check | Required finite expectations |
| --- | --- |
| Selection/disabled | Disabled reaches no Dimensions/subscription/output/loops, but logger attach/detach and one requested 1s Flush still occur. Feed strip/admission still occurs. Invalid title remains unreached. Direct mode never attaches. |
| Startup transcript | Small supplied dimensions: each init blank, clear/home, unscoped empty frame, feeder/renderer start, subscription, logger attach. Initial writer/title error prevents later acquisitions; exact prior bytes remain. |
| Header/puts | Empty, final LF, consecutive LF, unterminated final line and arbitrary invalid header bytes. Count and Print bytes match; empty Puts adds LF, final LF is not doubled. |
| Fit/title | cols1/4/8/80; below/equal/above inclusive cutoff; long title; empty/default title; SGR including ESC[m; malformed SGR and OSC; ANSI line bytes; combining/CJK/emoji codepoints. Exact dashes and LF. |
| Feed/queue | ASCII NUL/space/TAB/CR edges, NBSP retained, internal LF retained, interior TAB→two spaces, empty input, input ordering and oldest-line pruning. Invalid UTF8 has no queue effect and returns at Feed. |
| Logger | Multiple lines per chunk; line split across chunks including split UTF8; no old-log replay; LF retained until Feed strip; raw-write/flush precedes reader. An invalid complete line preserves earlier feeds and raw log, leaves later suffix pending; detach drops incomplete tail. |
| Scheduling | Immediate renderer iteration, no output when clean,100ms requested only after iteration; no ticker/catch-up. Flush requests 1s once without draining/requiring render, including disabled views. Separate build/copy composition fixture requests no Flush. |
| Resize | Absent/zero/negative components independently fallback24/80; auto minimum10 and raw header count; shrink first-entries quirk, next-feed prune, later growth. Resize during blocked writer remains pending and causes a later clear/redraw. |
| Resize error | Dimensions sentinel returns unchanged to invoker, state/epochs unchanged, no error stored for Stop, Feed/Flush still ordinary. Release quiesces an in-flight callback and no post-stop commit occurs. |
| Console | One shared console excludes interleaving of complete view/bar/message operations. Lexical nested scope completes without deadlock; unrelated goroutine waits for scope release. No callback holds state across writer/gate. |
| Partial construction | Init error; subscription error with acquired release; attach error with acquired detach and partial buffer. Every acquired cleanup attempted, both started loops joined, original construction error wins, no final cursor bytes. No fake goroutine-start-failure API. |
| Deferred background error | Renderer write/Wait sentinel ends renderer only. Valid Feed and ordinary Flush still succeed until Stop; simulated host callback continues. Stop returns the renderer sentinel at its join position. No new host cancellation or automatic flush. |
| Stop/precedence | Pending queue discarded, feeder wakes, renderer-owned wait cancels; detach error still allows both joins and resize release. First detach/join/release error by specified order wins unchanged; second Stop repeats result without effects. Borrowed writer is not closed. |
| Partial writes | Error after chosen header/clear/title/body/save bytes preserves exact prefix; short nil-error write gives io.ErrShortWrite; no retry, restore-on-error or final render. |
| Family error policy | Small scripted B1 ensure selector and GC primary-preserving selector use separate body/Stop results; no Page import. GC normal Flush versus exceptional skip, no-worker view and direct raw-LF feed remain its own adapter tests. |
| Cancellation | Caller stops after its own cancellation handling; only the owned renderer wait/queue are woken and both loops joined. Flush context cancellation returns at that wait. No parent context/child cancellation issued by the view. |

Tests may inspect private state in package ui rather than export test hooks, counters, loop launchers or a scheduler. Race checks use the same finite gates. Assert no events remain after quiescent detach/release/Stop return. Background feeder-only execution need not gain an artificial error source merely to exercise a generic branch.

Prospective quick commands, when separately assigned and using the repository's declared tool environment: focused go test ./internal/ui, go vet ./internal/ui and gofmt checks on the seven owned files; a bounded race invocation if its duration is known quick. After affected committed review, a fresh policy watcher owns any longer/uncertain race/package/native comparison. No checks ran for this design, and planning them authorizes none.

## Later adapters, native gates and owning prose

The exclusive core handoff supplies: reached TTY/color predicates; stdout and stderr borrowed writers; one console shared with the actual family bar adapter; Logger.write reader registration and quiescence; a timer-backed Wait; IO.console-equivalent dimensions; and one owned resize subscription. Core retains native descriptor ownership, child streams/logging and invocation cancellation. The view never opens /dev/tty or changes termios/signals.

The concrete remaining native question is how the selected IO.console/dimensions branch and signal receiver surface errors, including an error in a WINCH callback. The callback cannot silently swallow that error or relabel it as Stop-only. Production binding needs a separately accepted delivery policy backed by finite original/native cases; this private source unit remains startable without selecting it. It also cannot borrow BasicPager's stdout/stderr dimension path just because that adapter already exists.

Later selected finite comparisons should cover: a controlled valid console size and positive-component fallback; no controlling console; separately redirected output/error with CONFCTL_TTY=0; actual header/frame bytes; one grow and shrink event; resize while output is delayed; invalid title/line examples labelled as intentional changes; normal stop and partial startup failure; logger reader attach/write/detach; renderer error observed at stop; and borrowed-descriptor ownership. Use disposable PTYs and fake children only when explicitly authorized. No production GC/build/deploy/helper/host action, held I2/I3 root or handle79393. Preserve separate stdout/stderr, status, reached errors and byte order rather than normalizing away mismatches.

Actual progress-bar adapters are separate source work with their own finite rendering/width 80/color/default-stderr tests. The new GC gcView is a real first consumer: FeedLine for Line, lexical console operations for Advance and atomic format+finish, Flush and Stop directly. Register/Multi construction belongs to the family adapter. Build's one view spans actual retries and emits no copied one-second delay. HC/deploy reuse this owner without moving scheduler/health/copy semantics into it. Existing SSH migration requires an explicit owner handoff; no rewrite is part of this prerequisite.

No persisted record, protocol, package name, module option or host state changes. Old/new binaries may coexist without a state migration or coordinated fleet update. The visible compatibility changes are the three named viewport policies, partial output on reached errors and source-specific Stop precedence. Software rollback changes future rendering only; it cannot retract log/terminal bytes or reverse build/copy/activation/GC effects that already occurred. This owner offers no screen repair command or operation retry.

When public adapters are implemented, add the durable viewport/encoding/cleanup constraints to the existing confctl documentation entry point and relevant command/logging guide, with a short README link if needed. Explain CONFCTL_TTY=0 through the actual family predicate, full raw-log retention, and that Flush is a delay rather than proof of drained output. Main lead retains the user-facing writing pass. Do not edit manual/generated docs, docs backend, package recipe or the current tracking controls as part of this design release.

## Source identities, notices and release boundary

Immutable source read via canonical Git objects:

| ac2 source | Bytes | SHA256 |
| --- | ---: | --- |
| lib/confctl/cli/log_view.rb | 6019 | a1111180c4e4925131287d8cf0fa46da6887738940bd55df63d5ea2b240773d8 |
| lib/confctl/cli/cluster.rb | 44137 | acf225bdc994db2c8eea77cf06a1f97824a27183f2b689a4745a24038ffb7a92 |
| lib/confctl/cli/generation.rb | 10842 | 1b9afb71d123b90ae06178a022510aa3be65b316c108203a80496e72d7aed2de |
| lib/confctl/logger.rb | 2436 | 411807c834b088e470536b86e138b6d6949ad9a7e2fafa8d94ee5ec6af8b3217 |
| lib/confctl/line_buffer.rb | 1054 | bac856e33a19047f0500da7c829fbf48aec5889054975e8046e3582d1d17482d |
| lib/confctl/ui.rb | 393 | e46d98fbf2bcb230928c598d1e8f3d1bf43092cfd05ada224d42f0c94cfc5225 |
| internal/core/ssh_live_linux.go | 5712 | 00af0a7a9c1cf8d143df69ce5e9bbba98f8d8b746ff9e92e7a295584d6cf5a90 |

Ordinary nominated dependency source root is /nix/store/z126jpcgqyvl5fmcddksr1aczyll0f27-confctl-deps/lib/ruby/gems/3.4.0/gems/. Full direct owners/notices read, without acquisition or execution:

| Relative owner | Bytes | SHA256 |
| --- | ---: | --- |
| rainbow-3.1.1/lib/rainbow/string_utils.rb | 525 | de887cbddfc8f1c7dffacd1da7db77dd864414f63588c0b64df88931ca70f512 |
| rainbow-3.1.1/LICENSE | 1051 | a02553249a5fd0a57263ebc80bdd2cd366f5db751cac99587bee775c3c968a5b |
| tty-cursor-0.7.1/lib/tty/cursor.rb | 4429 | e46502161f8e58ca11b634b260fd8ba1a27ff18e655e70f4d5a89d8ccc028b19 |
| tty-cursor-0.7.1/LICENSE.txt | 1069 | 24c5f47e1ea3b05f0e71912fd54d6fe0658f4d7ab094f548d77d8f8e42ea7212 |

Confctl's gemspec declares GPL-3.0-only; retain the project LICENSE.txt and source attribution. The new live_view_source.NOTICE should name these exact adapted owners and include the complete MIT notices from Rainbow (Marcin Kulik) and tty-cursor (2015 Piotr Murach), including permission and warranty text. No C-P Unicode tables or tty-progressbar implementation are copied by this unit. A later bar port must carry its own applicable notices.

Release is the sole absent tracking insertion go-private-live-view-design.md. The initial finite guard covered 127 existing controls, explicitly excluding concurrent lead-owned state.md; they still matched before authoring. Reconfirm absence/type, use exclusive nofollow creation and whole-byte readback, and report actual final bytes/mode/SHA256 plus the post-write control result separately. Do not claim state unchanged or restore another owner's work. No tracking commit, artifact registration, portal/lifecycle action or review assignment accompanies this planning record.

Startable next unit after lead acceptance is precisely the seven new private ui files on the nominated immutable base, with injected pure/scripted dependencies. There is no remaining private policy disposition. Production dimensions/signal-error delivery, real logger/native ownership, actual bars and family/core/public composition remain named later gates, not reasons to substitute another viewport or claim full29/native readiness.
