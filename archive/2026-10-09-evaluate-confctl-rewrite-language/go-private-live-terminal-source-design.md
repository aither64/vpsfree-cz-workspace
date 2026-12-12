# Private live terminal and logger bindings

This brief makes the reviewed viewport, shared console and family bars usable by separately assigned core adapters. It selects a small private write-through logger subscription unit and a dependent Linux terminal binding unit. It does not enable a command, replace the current logger, migrate SSH presentation, execute a terminal/provider operation or assign shared main files.

The lead has accepted the three terminal choices in go-private-live-terminal-policy-disposition.md, the family environment choice in go-private-live-terminal-environment-disposition.md and logger membership in go-private-live-log-membership-disposition.md. Those decisions govern this brief: invocation-owned successful console cache; the explicit family three-request/ioctl and bounded fallback route; first resize error delivered unchanged to its outer owner; reached UTF-8 admission only at the two family environment regex operands; and stable logger membership/admission with owned quiescence. These are named port differences, not native equivalence findings.

## Dependency and source boundary

The following exact objects were read through repos/confctl.git, without entering an implementation worktree.

| Input | Exact identity and present standing |
| --- | --- |
| Original Ruby and inherited core context | ac2afe17ebc9722e3d6a02540465b5eb367ed6a1. Original LogView, Logger, LineBuffer, Ui, complete cluster/generation callers and command color policy; inherited engine/log/Process/SSH presentation are context, not proof that the new binding exists. |
| View and console | 8caf38264daf463f8d461b3616a74e29104089dc, tree f8d91b6af5bff898077dac0df2883bf26e67f12e, sole parent ac2. Seven-file private capability and assigned history accepted after all-four High-risk review, NO FINDINGS. |
| Family bars | 6fe98ee44564c527b419ea0067f9a8246752740a, tree f5cbec5cc22dce4bc46edb5cecc48a0b818f8835, parent 8caf. Seven-file private capability accepted after all-four High-risk review, NO FINDINGS. |
| Exact measurement | 3c78edc0e57dd8d24b56bc7ea966abd37be623f6, tree 1cf2d48664537693ab932dfe78842cf5307cffeb, parent e3a79bf860ea884a701d7f99cb99fbeda1903feb. Initially pending when this task began; now accepted following complete go-family-measure-review.md and evidence/go-family-measure-review-disposition-v1.json. |
| Private pager/table owner | e3a79bf860ea884a701d7f99cb99fbeda1903feb, tree 0eb04b3edeb7141522e82c523a6bfa3301c05c35. Existing pinned sanitizer/width tables remain their owner. Family measurement calls that owner, not WrapBasic. |
| Basic Linux reuse candidate | 0eb4fe5fe05d4af5ccc7d90e40d0e939815efd17, tree 162f4d70f9ecb6dd5212129ca3817207c81c0537, parent 19f531f583b093764397c03f0c01a714779f56c7. Frozen SOURCE_READY only; independent review is still a prerequisite to implementation relying on its helpers. No WIP was inspected. |

Read the complete assigned live-view/family designs, source assignments, review reports/dispositions and definitive live-view final-v2 evidence; the measurement assignment, packet, lead binding and subsequent full review/disposition; and the accepted Basic design/disposition and separate Basic assignment. Basic assignment wording predating activation does not supersede the later explicit lead handoff. None of their bytes is amended here.

Authoring this tracking record assigns no application owner. Imp3 retains exclusive Engine, CLI, registry, Process, raw logger, native/public composition and current main ownership. Lead must supply an exact accepted integration base; independent branches do not compose merely because their APIs appear compatible.

Recommend two ordinary coherent source commits, assigned separately from this design. All application paths below are relative to experiments/confctl-go/:

1. LT-LOG, two NEW files: internal/core/live_log.go and live_log_test.go. Private synchronous raw-write-through/reader attachment and quiescence. It can start from reviewed 6fe after lead assignment without waiting for Basic. It owns no filesystem logger, child, terminal or UI renderer.
2. LT-TERM, five NEW files: internal/core/live_terminal.go, live_terminal_linux.go, live_terminal_test.go, live_terminal_linux_test.go and live_terminal_source.NOTICE. The pure decision/resource owner, thin Linux operations and focused scripted composition tests form one capability. It depends on the exact reviewed Basic helper handoff plus accepted view/family/measurement source assembled by the exclusive core owner. Existing files remain exact.

These seven paths are the proposed complete private boundary. LT-TERM is Linux-only: constrain its source/tests that reference Linux-only Basic symbols accordingly, including live_terminal.go/test despite their neutral filenames. This introduces no non-Linux binding or existing platform-policy change. No new module, package dependency, compiler, pin, CGO setting, Unicode table, command framework, scheduler, terminal supervisor or generic registry is needed. No existing helper extraction is authorized. If reviewed Basic changes the named scalar/helper contracts, return that exact dependency change before implementing LT-TERM; do not copy its parser into this unit.

The two-file logger unit is independently startable. A later explicit exclusive integration must connect it to existing raw log writes and propagate errors through actual callers. The five-file terminal unit is a concrete dependent unit, not a public-readiness claim or a broad feasibility hold.

## Source facts and supported differences

The nominated ordinary dependency root is:

/nix/store/z126jpcgqyvl5fmcddksr1aczyll0f27-confctl-deps/lib/ruby/gems/3.4.0/gems/

Complete relevant owners read include tty-screen 0.8.2 screen.rb, io-console 0.9.4 console.c/extconf.rb/COPYING/BSDL, tty-progressbar 0.18.3 main/configuration/Multi/bar formatter, tty-cursor 0.7.1 and Rainbow 3.1.1 main/global/wrapper/presenter/string utilities/notices. This is static source evidence; no gem, native extension, program or configuration probe was loaded.

| Exact ordinary source | Bytes | SHA256 |
| --- | ---: | --- |
| tty-screen-0.8.2/lib/tty/screen.rb | 12338 | d02841f63c0ab2653b726e1ee607ea7b497c3e3405f2ba4fdba0ad840c083fbb |
| tty-screen-0.8.2/LICENSE.txt | 1087 | 3f829af1b5c42987de01866448c83e8fc891eb79c15b5722c364aecc5ad954d7 |
| io-console-0.9.4/ext/io/console/console.c | 64952 | bfce487e9e249adcba54ee5f889b7fb526b69342014b39b47d33a804456985df |
| io-console-0.9.4/ext/io/console/extconf.rb | 2957 | 10602e7c5a0698e26e4a80879069ef73bcef24e4d6463681ff6c8c698dbbdd26 |
| io-console-0.9.4/COPYING | 2427 | 967586d538a28955ec2541910cf63c5ac345fcdea94bfb1f1705a1f6eb36bcbb |
| io-console-0.9.4/BSDL | 1291 | 36a9a6e7347214bbba599a412617204e65bff065dcbe5c46f5cb454c80de9eb0 |
| rainbow-3.1.1/lib/rainbow.rb | 298 | a82e1c84f8c927b8e66a478d8de7e52fea3ea06782a99634002f304a1f835a68 |
| rainbow-3.1.1/lib/rainbow/string_utils.rb | 525 | de887cbddfc8f1c7dffacd1da7db77dd864414f63588c0b64df88931ca70f512 |

The accepted family notice already binds tty-progressbar main SHA ffeef5f488cf8afe8de70c7becc00a78fcb1376402386877fdcfeb62f13f49ab, Multi SHA 84a0cc1f3e68197c27f64f3b0fbdf5989e4c63cbe4cc9a51d4962f35b4a4c758 and bar formatter SHA bea3664bb325b0b8c5bcf150d5ff52baed594084651c86884f037ecc70bf57f0. Reuse that owner and its notices instead of another bar port.

The viewport and bars have different size owners. LogView.fetch_size calls IO.console, then that console's winsize, otherwise 24x80; it independently substitutes positive defaults for nonpositive rows and columns. It counts header LF lines, subtracts caller reservation and keeps auto size at least 10. TTY::ProgressBar formatting calls TTY::Screen.width per reached bar format; its fixed bar cap is 80 and default output is stderr. Neither operation authorizes using Basic's size selection or sampling cadence.

io-console console_dev opens /dev/tty O_RDWR through rb_cloexec_open. Any failed open returns nil. A successfully created File is cached; the source selects ractor storage or a File constant according to configured features, invalidates a closed/non-File cache entry and retries unavailable opens. console_winsize uses GetWriteFD and propagates a failing TIOCGWINSZ. These facts do not establish the compiled extension's feature branches, exact libc syscall implementation or native equivalence.

The selected Go cache belongs to one invocation. Only a successful /dev/tty acquisition is cached; unavailability is retried on each reached Dimensions. Keep it across sequential build-group views and header-size requests in that invocation. Close exactly once after every owned view and resize callback has quiesced. That lifetime and close-error boundary deliberately differ from the retained Ruby cache. Do not open early, substitute fd0/stdout/stderr, add O_NOCTTY, use O_RDONLY or change terminal modes.

Original tty-screen tries Linux request 0x5413, then 0x40087468, then 0x5468. Each attempt evaluates stdout OR stdin OR stderr, stopping at a nonnegative ioctl return; SystemCallError rescues the whole attempt, so an error on stdout does not try stdin for that request. A successful zero-column result ends this request chain, then falls through to the next size provider. Keep the single initialized four-unsigned-short buffer across these attempts, including partial callback mutations on failed attempts.

The next original branch tests default stderr tty? and its winsize, rescuing EOPNOTSUPP only among reached native winsize errors. The full gem then tries Readline, tput, stty, environment, ANSICON and default 27x80. The accepted bounded family route intentionally omits Readline/tput/stty loading, discovery and execution, retaining the three-request native stage, stderr stage and finite environment/default rules. No-winsize dimensions, errors, command effects and timing can differ where an omitted provider would have won. No provider was proved absent.

The fourth accepted difference is family environment admission: only each reached regex operand COLUMNS and ANSICON must be valid UTF-8. Invalid operands return a safe family-specific error without their value. This is separate from the accepted bar render/measurement admission, viewport codepoint rules and Basic rules. Do not validate ignored numeric suffixes, eagerly scan environment, transcode, sanitize controls or replace invalid bytes. Ruby environment encoding/regexp behavior outside this support remains an explicit original/native comparison limit.

The accepted resize difference is cooperative error observation. One owned subscription worker calls the view callback synchronously; the first callback error is sent unchanged once to a capacity-one channel, then dispatch ends. Its selected outer family must observe that channel; it is not a renderer error, a Stop-only error or an automatic child-cancel signal. Go does not reproduce Ruby's ability to raise from main-thread Signal.trap at an arbitrary main-stack point.

## Exact private logger seam

Use one small unexported owner, not a second logger:

~~~go
type liveLogRaw func(chunk []byte) (n int, err error)
// Raw performs the existing serialized raw write followed by its flush.
// It releases raw logger synchronization before it returns.

func newLiveLog(raw liveLogRaw) *liveLog
func (l *liveLog) Write(chunk []byte) (int, error)
func (l *liveLog) Attach(reader func([]byte) error) (detach func() error, err error)
~~~

Construction only retains the callback. No open, seek, filename choice, log retention, filesystem effect, replay, polling, encoding or worker is added. The raw callback is mandatory only when Write is reached. Attach requires a nonnil reader when reached. Ordinary raw logging remains possible with no readers.

Ruby Logger.write runs raw append and flush under its mutex, then traverses readers outside that mutex. The new Write calls Raw exactly once. A raw write error returns immediately with its actual count; a successful short result becomes io.ErrShortWrite. No reader is called on raw write/flush failure, even if all bytes were already emitted before a flush error. Successful full raw write/flush precedes every reader callback. Reader error returns unchanged immediately with n equal to the completed raw byte count; later readers for that Write are not reached. Nothing retries, rolls back output, latches a global failure or changes the input chunk.

Raw's owning implementation must return the actual raw count and flush error, and must skip flush after a failed/short write. Tests script this compound boundary explicitly. This private callback is not proof that existing Engine.logText satisfies it. That function is void, ignores WriteString's error and has no reader facility at ac2. Raw serialization is supplied by that eventual existing owner, not by a second competing file lock in liveLog.

The accepted membership difference replaces Ruby's mutable-array traversal with a stable registration-order snapshot plus admission. Attach after a Write's snapshot starts receiving on the next Write and never extends that traversal; this is not a claim of Ruby concurrent-array parity. Different Writes can still notify out of raw-write order.

Attach appends a token in registration order under a short membership mutex. Each Write takes a membership snapshot after successful Raw, then for each token atomically admits the callback only if still active, increments its in-flight count, releases membership locking, invokes it synchronously, and decrements/signals completion afterward. Do not hold raw or membership locks during a reader callback. Different Writes can reach readers concurrently and their notification order can differ from raw serialization order, as with Ruby's callbacks outside the raw lock. Do not invent a global FIFO notification worker. Actual LiveView.readLogger already serializes its own pending buffer and copies borrowed chunks.

Detach marks only its token inactive, removes it from future snapshots and waits for all admitted callbacks of that token. A snapshot taken before detachment must recheck admission before calling it. Repeated/concurrent detach waits for the same completion and returns nil; this in-memory release has no native failure source. It does not stop unrelated readers, close the raw writer or wait for unrelated writes. A detach cannot return while its admitted callback is still using a borrowed view. No callback may detach itself or call view.Stop while it is itself the reader being quiesced; the actual consumer only calls FeedLine. Caller-owned teardown happens outside callbacks and console scopes. This is the minimal concrete implementation of accepted owned detach/quiescence, not a recursive-lock framework.

Chunk bytes are borrowed only until Write returns; neither raw callback nor readers may mutate them. The owner retains no chunk. A reader retaining data must copy, as the reviewed view does. No line transformation occurs here. LiveView owns full-LF extraction/removal before FeedLine, suffix after a Feed error, and dropping the pending tail at Stop. Raw bytes survive invalid-line admission; no final tail flush or log replay is invented.

The later imp3 seam must adapt the existing raw logger once, expose Attach to requested views and return raw/flush/reader errors synchronously through actual logging call sites. Preserve raw CLI metadata behavior: original Logger.cli writes PP directly under the raw lock and does not notify readers. Do not route every existing Go logText call through the new observer merely to avoid identifying this distinction. Command-log formatting/IDs, stdout-versus-stderr tags, capture buffers and start/finish order stay with their current owners.

Current Process's void chunk callback and SSH's void logging callback cannot certify this error path. A separately reviewed minimal error-returning capture/log seam must retain sole Start/Wait, existing child cancellation/join, returned streams and family primary errors. No new runner, delayed error latch, log tailer, swallowed error, duplicate start/finish record or process policy is part of LT-LOG.

## Terminal owner and API

All proposed names are unexported internal/core names. Keep actual reviewed ui APIs unchanged.

~~~go
type liveTerminalOps struct {
    OpenConsole  func() (*os.File, error) // fixed /dev/tty O_RDWR+CLOEXEC
    CloseConsole func(*os.File) error
    Dimensions   func(*os.File) (rows, columns int, err error)
    IoctlSize    func(*os.File, uintptr, *[4]uint16) (int, error)
    IsTTY        func(*os.File) (bool, error)
    Env          func(string) (string, bool)
    NotifyResize func(chan<- os.Signal) (unregister func() error, err error)
    Now          func() time.Time
    Wait         func(context.Context, time.Duration) error
}

func newLiveTerminal(stdin, stdout, stderr *os.File,
    ops liveTerminalOps) *liveTerminal
func newLinuxLiveTerminal(stdin, stdout, stderr *os.File) *liveTerminal

func (t *liveTerminal) Console() *ui.LiveConsole
func (t *liveTerminal) UIEnabled() (bool, error)
func (t *liveTerminal) ViewEnabled(output *os.File) (bool, error)
func (t *liveTerminal) Dimensions() (int, int, bool, error)
func (t *liveTerminal) Columns() (*big.Int, error)
func (t *liveTerminal) Wait(context.Context, time.Duration) error
func (t *liveTerminal) ProgressOps(output io.Writer,
    flush func() error) ui.FamilyProgressOps
func (t *liveTerminal) NewResize() *liveResize
func (t *liveTerminal) CloseConsole() error

func (r *liveResize) Subscribe(callback func() error) (func() error, error)
func (r *liveResize) Errors() <-chan error
~~~

Constructors retain borrowed streams/functions and allocate only invocation state; they do not query a descriptor, environment, time or provider. Ordinary callback errors retain identity. Missing reached bindings return a fixed error naming only the operation, such as "live terminal dimensions is unavailable"; a query after final close returns "live terminal is closed". The two environment admission errors are exactly "family COLUMNS is not valid UTF-8" and "family ANSICON is not valid UTF-8", without values. These local diagnostics do not wrap or replace native/callback causes. Missing dependencies fail only at their reached operation. Nil supplied output/flush remains subject to the reviewed family renderer's reached checks. Production ProgressOps is called with original stderr and its explicit unbuffered flush binding; it does not choose another output from availability.

Console returns the same zero-value ui.LiveConsole for all invocation views, bars and participating messages. It creates no second mutex per view. Helpers called under a root Sync borrow the same LiveConsoleScope and use nested scope.Sync/Print/Puts. The scope never escapes or crosses goroutines; root Sync is not recursively reacquired. State locks are not held across console writes. Do not infer goroutine identity or share a process-global console registry.

A caller creates a fresh resize interval object before each source view and passes its Subscribe into ui.LiveViewOps. The invocation has at most one active view/resize worker at a time, as these actual caller flows require. Sequential group views can create new subscription intervals after release; they share the console device/cache and console lock. The view API still owns Open/Feed/Flush/Stop and its two loops. This owner is not a Page/Open wrapper with a new universal body/Close rule.

ProgressOps supplies t.Columns, ui.MeasureFamilyProgress, the reached clock closure, dynamic IsTTY for original stderr, and the supplied output/flush. It never calls a callback at construction. It must not call WrapBasic, sanitize output or cache measurements/columns. Pass ops.Now through directly, including nil, so clock absence remains a lazy reached error from the reviewed family owner; the native factory binds time.Now directly. The reviewed bar strips the monotonic component and retains wall-clock suppression and post-render access timing.

The exact basicColumnsLine, basicANSICON and basicDecimalPrefix symbols at frozen 0eb are the scalar reuse candidates. Reuse only after their accepted source handoff. Do not call basicEnvironmentSize or linuxBasicSize: their query order, context policy and encoding/error names are Basic-specific. Native borrowed-descriptor and termios helpers may be reused only where their actual contract fits; do not import Basic raw key, polling, wake pipe, buffer, cancellation or restore semantics.

### Dimensions and descriptor ownership

Dimensions serializes lazy console acquisition/query with final close using a narrow owner mutex. On no cached descriptor, call OpenConsole once. Any ordinary open error means available=false with nil Dimensions error, matching console_dev's nil result. A missing OpenConsole callback is a reached binding error, not an attempted native open. Do not cache that failure; a later reached demand tries again. The injected open operation follows os.OpenFile's ownership contract: an error transfers no usable descriptor. A nil file with no error also represents unavailable in a scripted source case; no close is invented.

After successful acquisition, cache the descriptor, query its winsize on every demand, and return the raw integer rows/cols with available=true. A winsize error propagates unchanged; it does not evict/reopen the cache, fall back to environment or return successful defaults. The reviewed viewport supplies 24/80 and positive component fallback. A header formatting caller can separately request this same IO.console owner, using only the columns and its own original fallback/truncation timing.

Only the owned /dev/tty file is closed. Original stdin/stdout/stderr are neither closed, duplicated, replaced, made nonblocking nor given new deadlines. Size queries never read input. No TCSETS, controlling-terminal association, foreground group, cursor query, terminal-mode repair or terminal output occurs in Dimensions.

CloseConsole is idempotent, marks the cache closed and attempts the one owned close once, preserving its result. It must be called only after the invoking owner has stopped/joined all views and released/quiesced their resize intervals; do not hold a console scope while doing so. A future query after close returns an explicit owner-closed error and does not reopen. No close is invented when acquisition never succeeded.

Constructor/startup or established body primary survives final descriptor-close failure; return a sole close error when no earlier result is primary. CloseConsole exposes its result separately so it cannot override the source-specific view.Stop selection. There is no successful close/terminal repair guarantee after SIGKILL or hostile concurrent descriptor mutation.

The native factory uses os.OpenFile with the literal /dev/tty and O_RDWR, close-on-exec as provided by Go's file opener. Bind console/stderr Dimensions to reviewed basicNativeSize's single TIOCGWINSZ operation, converting only its proven four-uint16 native result to int; do not call its Basic fallback wrapper. Bind TTY to reviewed basicNativeTermios with TCGETS only, preserving the separately specified errno/control distinction. No termios setter is used. The source read path establishes why O_RDONLY/O_NOCTTY from inherited sshLive is not the selected binding. Exact native CLOEXEC, ioctl layout and supported Linux architecture behavior require the later descriptor/PTY gates.

### Per-render Columns

Every reached counts bar format invokes Columns afresh, including when a subsequent dynamic TTY check disables writing. Literal status formatting does not invoke Columns. No window cache, resize-event shortcut, eager constructor sample or shared Basic height/width sample is permitted.

For the three ioctl requests, initialize [4]uint16 to zero once. Try requests 0x5413, 0x40087468, 0x5468 in order. Within one request evaluate original stdout, stdin, stderr until a nonnegative return. A SystemCallError-equivalent errno abandons that whole request and advances to the next request; other adapter errors propagate. A negative return without error, supported by the scripted interface, tries the next descriptor. Successful return ends the whole request chain: positive buffer columns returns an independent big.Int; zero columns advances to the stderr provider, without trying another ioctl request or stream.

The Linux adapter distinguishes syscall errno results from non-syscall binding errors; an unavailable borrowed file/operation must not silently become a successful size. Reuse the exact reviewed basicBorrowedFD helper where it fits to avoid File.Fd's possible blocking-mode side effect. The new request-taking ioctl helper is needed because basicNativeSize hardcodes TIOCGWINSZ. It performs only this four-short operation; it is not a generic exported ioctl API. Keep file lifetime through each syscall and do not infer fd stability against unrelated hostile replacement.

Next query original stderr's TTY status, and only when true query its winsize. A positive column succeeds. Zero columns falls through. EOPNOTSUPP falls through; any other reached winsize error propagates unchanged. TTY determination itself remains a separate descriptor operation. A failed native terminal-status ioctl is a false TTY result in the ordinary stable-open-file Linux branch; an unavailable Go file/control binding is an error, not a substituted terminal. Preserve scripted errors unchanged and validate the actual isatty/closed-file distinction in later native comparison.

Then evaluate exactly the accepted family environment wrapper. The getter is called at each source access, not snapshotted as a map at construction:

1. Read COLUMNS for the Ruby line-anchored ASCII digit regex. If present, validate only this reached regex operand as UTF-8. A fixed family error omits its value. The existing scalar regex supplies line anchors, not whole-string anchors.
2. If admitted, read LINES; its presence, including empty, prevents ROWS lookup. Otherwise read ROWS. Apply the existing ASCII decimal-prefix operation to that row value, even though width later discards rows.
3. Read COLUMNS again for its decimal-prefix value, preserving the original second ENV access. This numeric-only read is not another regex operand or another eager UTF-8 check. Parse only the source decimal prefix. Positive columns wins; otherwise continue. A getter that changes between reads retains its reached effects.
4. Read ANSICON only when reached. Validate that regex operand as UTF-8. Use the existing greedy first unanchored parentheses/x matcher, with dot not crossing LF; evaluate captured row and column numeric prefixes in source array order, then accept positive columns.
5. Otherwise return a fresh big.Int(80), the column of the original default 27x80. No view row/default policy is involved.

Missing values act as the source nil/empty numeric value at their reached conversion. ASCII sign, whitespace, one underscore between digits, first invalid suffix and arbitrary precision remain in the existing scalar owner. No native int conversion of environment dimensions is needed: the reviewed bar compares against actual text and cap80 before narrowing. Do not use the CLI Integer grammar or strings.TrimSpace as a substitute.

Finite examples include COLUMNS="0\n12": regex admission occurs, LINES/ROWS is reached, the whole-string decimal prefix is zero, then ANSICON/default follows. COLUMNS="12\njunk" selects 12; a line match later in "junk\n12" still has numeric prefix zero. LINES="" is different from missing LINES. A numeric row such as " -2_0tail\xff" reaches byte-prefix parsing without whole-value decoding. An invalid first COLUMNS operand fails before row lookup; invalid ANSICON is untouched when native or environment columns already succeeded. An invalid numeric suffix in a second COLUMNS read is not rewritten. Keep these limits distinct from Ruby's full environment encoding model.

### TTY, color, clocks and waits

UIEnabled follows ConfCtl::Ui.tty?: read CONFCTL_TTY; exact value "0" returns false before TTY queries; otherwise stdout TTY then, only if true, stderr TTY. ViewEnabled follows LogView.initialize separately: output TTY first, then UIEnabled. A family may already have called UIEnabled to choose plain versus live; do not collapse the later repeated view check. FamilyProgress's IsTTY checks only its actual default stderr on each write, including Finish's separate LF write. It does not consult a cached UIEnabled result, color flag or CONFCTL_TTY again.

The native binding supports the declared ordinary Linux original file streams; no synthetic io.Writer is treated as a terminal because it is writable. Scripted operations may model the stream checks without descriptors. Supported original/native closed-file, redirected-stream and alternate-terminal cases remain separately selected gates; an actual file/control error is not permission to silently select another fd.

Color is caller-owned. Ruby Rainbow's initial state considers both stdout/stderr TTY, then TERM=dumb, then CLICOLOR_FORCE=1. Command.determine_color applies explicit always/never; auto additionally disables for NO_COLOR when its source strip is nonempty. These are different controls from CONFCTL_TTY and bar output TTY. The inherited Engine.Colorize auto policy and limited code map do not establish equality (notably cyan is used by build headers). Do not duplicate a Rainbow implementation in LT-TERM. Later exclusive existing color/header owner must supply the selected bytes using its actual reviewed policy. Header/title bytes arrive already colored; the viewport's existing SGR uncolor/codepoint operation remains unchanged.

Native Now is time.Now, called only through the reviewed bar's actual requests. Do not convert the rendering gate to monotonic elapsed time, clamp backwards movement, sample a meter, add an elapsed/rate formatter or allocate a bar timer/thread. The accepted omission of unused gem timer/meter work retains its timing/allocation/resource-failure differences.

Wait is one cancelable relative timer per request, without an extra notifier goroutine or ticker. Native binding creates one time.Timer, selects timer completion versus the supplied context, stops/releases it before return, and returns the selected result. It does not consult resize errors, background renderer results or child state. For an already canceled context, return that context error without waiting; simultaneous timer/cancel readiness has no ordering/equivalence promise beyond the chosen select result. Scripted callbacks determine finite tests; they do not measure native timing.

The viewport renderer owns its context and requests immediate first iteration followed by 100ms Wait after each iteration. Stop wakes/cancels only that owned renderer wait. View.Flush always makes exactly one caller-context 1s request, even for a disabled activation view; it is not a queue/render barrier. A separate caller Flush is not canceled merely because Stop was called. Build and copy do not gain a Flush. No wait starts from construction and no delayed timer/notifier survives a returned Wait.

Native stdout/stderr use the borrowed original unbuffered os.File writers. The explicit family Flush callback is then a no-op at the user-space buffering layer; it is still called in the reviewed source order. It must not call fsync or kernel-output discard. If future composition interposes a buffer, supply its actual error-returning Flush; nil or ignored buffered flush is not equivalent. Actual Ruby buffering/syscall boundaries, EPIPE/SIGPIPE and native error behavior remain verification gates.

## Resize acquisition, error delivery and release

Each liveResize interval owns one capacity-one notification channel, one capacity-one error channel, stop/completion coordination and at most one dispatcher goroutine. It owns no child context and does not change another signal subscription. The object itself starts no work.

Subscribe is called only at the reviewed view's reached point: after initial screen and empty-frame writes, after launching feeder/renderer, before optional logger attachment. It rejects reuse of the same interval or a nil callback. Call NotifyResize with only this interval's channel. A successful acquisition must return an unregister capability. If acquisition returns a partial capability plus error, return an owned release alongside that unchanged operation error so OpenLiveView's existing failure cleanup reaches it. Never leave a partially acquired native subscription behind.

Production NotifyResize uses os/signal.Notify for SIGWINCH only. Its unregister closes admission and calls signal.Stop on that exact channel, never signal.Reset/Ignore, never WINCH DEFAULT and never closes the runtime-owned notification channel. No process-wide manager or signal worker for other signals is introduced. The process-wide nature of Go's signal machinery, pre-existing ignore state and delivery/coalescing behavior remain actual native gates.

After successful subscription, start one dispatcher. For each admitted notification invoke the actual view resize callback synchronously. A nil result permits the next notification. On the first nonnil result, enqueue that exact error once into the initially empty capacity-one error channel, without wrapping, replacing, logging or selecting a cancellation alternative that could drop it; then terminate dispatch. Close the error channel on dispatcher completion, preserving any queued error for its consumer. No second callback is attempted after the first error. If Subscribe fails before a dispatcher starts, close its error channel empty once cleanup ownership is established; return any partial release separately as above. The callback-error channel never carries acquisition or cleanup errors.

Errors exposes that receive-only channel. No other function reads or drains it. FeedLine, Flush, Dimensions, bar updates and renderer waits do not consult it. The callback still returns synchronously to its invoker, leaving old dimensions/epochs on error; publication supplies the concrete outer route. A full channel cannot arise from a second error because dispatch ends after the first. This is not an unbounded error queue or a new failure registry.

Release first prevents further callback admission, unregisters only its own notification channel, wakes its own dispatcher wait and joins the dispatcher/callback in flight. Attempt all acquired cleanup even if unregister returns an error. A callback already admitted may return an error during release; that error must still be published, never drained or converted to the release result. Return the unregister cleanup error separately. Repeated/concurrent releases wait for the same completion/result. No lock spans a caller callback, console output or a dependent join in a way that permits a Stop cycle.

The accepted view owns ordering: logger detach/quiescence, pending tail drop, queue discard/stop, wake its renderer wait, join feeder then renderer, release/quiesce resize. Its Stop returns first detach/feeder/renderer/release error unchanged. Constructor/open failure retains its operation primary after every cleanup attempt. An already-entered borrowed writer is joined; neither this native owner nor Stop can force it to return.

A resize error published during Stop is still an outer error. Stop's caller must perform the final channel check after Stop/release has quiesced dispatch before claiming normal completion. Native renderer failures remain observed at Stop only, exactly as reviewed. Do not reinterpret them as resize errors or use them to fail Feed/Flush/host work early.

## Actual caller composition and observation

The seven source sites are complete cluster.rb and generation.rb at ac2. The new binding supplies callbacks; it does not own their semantic parsers, task scheduling, stream tags, progress events, retry policy, host results or final output. A future family adapter is incomplete until its own outer flow consumes the resize channel at the stated reached boundaries.

For sequential blocking operations, cooperative observation means nonblocking channel select immediately before dispatch and immediately after return, plus a final check after view Stop. It does not interrupt an arbitrary blocked callback. At an existing asynchronous worker completion/wait loop, include the resize channel in that owner's select and inspect it before admitting another task. Do not add a second body goroutine, process runner or universal scheduler just to manufacture selectability. If an existing family API cannot expose these boundaries, its precise exclusive adapter seam remains required before enabling that family.

At a boundary, a previously established operation/worker primary is retained over a later-observed resize error unless that family's already accepted source ensure rule selects Stop instead. If resize is observed before a next operation, it is a reached presentation/body failure and prevents that next operation; do not fabricate work as completed. Races between independently delivered results have observation-order limits, not Ruby main-stack equivalence. No automatic child cancellation is supplied by the terminal owner. An existing family may cancel its own children only through its separately accepted infrastructure/parent-cancellation policy; wiring resize into such cancellation needs explicit core disposition and is not inferred here.

| Family | Source presentation and normal Flush | Required outer observation and cleanup selection |
| --- | --- | --- |
| Single copy, cluster copy_to_host | Conditional fixed10 direct-feed view; Copying bar; feed path before total/Advance; no Flush or synthetic Finish. | Check at view entry, before/after copy dispatch and at reached progress handling boundaries, then after Stop. A blocking copy with no callback can delay observation. Copy/parser/runner owns result and partial streams. Source open ensure gives Stop error precedence over body/resize error; final console close cannot replace that selected result. |
| Bulk copy, concurrent_copy | Conditional fixed10 direct-feed; sorted registration; caller owns top resume/total then child Advance and literal failed/no-work update. No Flush. | Existing copy admission/completion owner selects resize while waiting and before next admission; each reached progress boundary can return the observed cause through that owner. Join already owned work under its accepted policy, no invented remote stop. Keep known results and streams; do not finish unstarted bars. Source view ensure still selects Stop over body/resize. |
| Activation/deployment, deploy_to_host | open_with_logger even when disabled; auto/reserve10, no bar; logger attaches after Start; normal body return, including source skip, requests one Flush. | Check before/after reached dry-activate, activation, profile/carried-profile and interactive callback boundaries; check before/after normal Flush and after Stop. A resize error skips later unreached actions. Retain completed host effects. Stop has source ensure precedence; higher deploy retry/reboot/health flow stays its owner. No prompt/raw input or spinner binding is added here. |
| Health, run_health_checks | Conditional auto/reserve10 direct-feed; Checks bar advances completed checks, not attempts; normal worker completion then Flush. | HC's existing admission/retry/wait owner observes at admission and completion/wait boundaries, before/after callbacks and before/after Flush, then after Stop. Preserve accepted HC cancellation/failure ordering rather than importing GC or copy worker policy. No completion is invented for an unfinished check; the source view ensure gives Stop precedence over body/resize, selected explicitly by that caller. |
| Concurrent SSH, run_ssh_command_in_parallel | Conditional auto/reserve10 logger view; Command bar advances after a returned result; normal join then Flush; final aggregation/host output after view. | Existing SSH scheduler checks admission/completion/wait and before/after Flush; final check after Stop precedes aggregate/plain final output. Preserve sole child waits and known results. Stop error follows source ensure precedence. Replacing inherited sshLive polling/ticker/sizing/bar owner is a separately assigned migration, not a second active view. |
| Build group, do_build_group | Conditional auto/reserve10 logger view; one nix build Multi with Building/Fetching across actual retries/evaluation/save; no Flush. | Check before/after actual attempt dispatch, at progress callback boundary, before retry and later evaluation/save steps, then after group Stop before next group. Existing B1 attempt parser/Finish remains its owner. B1 Stop ensure overrides body/resize; no close error overrides that selected result. Header format_command's earlier IO.console query is a separate demand using the same cache, even when source later chooses plain output. |
| GC, run_gc | Conditional auto/reserve N+8 direct-feed Multi; only matching deleting-path events Advance; atomic literal status+Finish on actual normal child completion; no top Finish. Normal path, including R<=0, requests Flush. | GC outer owner observes resize in admission/completion wait and at raw/progress boundaries, before normal Flush and after its wait, then after Stop. Preserve first observed infrastructure/parent cause and existing owned cancel/join policy; no automatic resize-to-child-cancel wiring. On exceptional presentation return, no early normal aggregate/view success Flush or false finishes. GC retains established primary over Stop and final console close; sole Stop/close errors remain visible. Ordinary false results still drain normally absent an exceptional cause. |

The observation contract does not change the source callbacks to a new hidden fail-fast rule. A pending renderer error is not inspected at these points; only the separate native resize channel is. Direct view callbacks and bar operations return their own actual error unchanged. If the outer already has a primary and later joins/drains for ownership, retain all completed raw streams/effects and keep later errors available in bounded diagnostics without substituting them for primary.

Exact future source edits for these observation points belong to each exclusive core handoff. This private unit does not pretend that the inherited synchronous Process or private family runners already expose a wait-select slot. The later owner must show the concrete source seam, its actual error path and joins, with finite tests, before affected execution is enabled. It must not retrofit a generic runner around all commands.

GC's arbitrary signed/default5 admission, R<=0 zero workers with reached setup/header/queue/UI intact, positive min(full request, actual queue), completion-ordered ordinary failures, and accepted owned teardown remain settled. Preserve exactly its two accepted progress corrections: raw line rather than object interpolation and matching deleting-path count rather than unconditional advance. Normal stdout then stderr flush includes both remaining strings, including empty tails; exceptional execute skips it. No new progress correction, HC/copy clamp, GC selection/remote argv or retention change belongs here.

## Finite private verification

No verification below was executed by this design. Expected values come from the exact sources and accepted differences, not candidate output. Use memory writers, exact errno/sentinel callbacks, bounded channels and injected clocks/waits; no sleeps, real descriptors, timers, signals, children, Ruby/Go subprocess helpers, terminal probes or providers in the quick source tests.

LT-LOG owning tests must establish:

- No callback at construction; required raw/reader failures are reached only. Empty and arbitrary byte chunks retain exact bytes and one raw call.
- Actual scripted raw write then flush before readers; short-nil is io.ErrShortWrite; write failure skips flush/readers; full-write flush failure preserves raw bytes and skips readers.
- Registration order; Attach after a retained snapshot starts on the next Write and does not extend the current traversal; first reader failure unchanged and later reader not reached; no global error latch and no duplicate/replayed chunk.
- A controlled A/B interleave proves raw serialization belongs to the supplied callback and reader delivery is outside it; do not promise notification FIFO across writes.
- Detach before admission suppresses a snapshotted callback, detach after admission waits for it, repeated/concurrent detach joins once, unrelated reader remains active, no raw writer/borrowed stream close.
- Actual reviewed disabled and enabled LiveView attachment, split UTF-8/full LF input, raw invalid completed line followed by suffix, and pending tail drop. Raw bytes are recorded before FeedLine rejects a line. Disabled logger activation still attaches/Flushes/detaches; direct-feed families never attach.
- Reached callback context.Canceled is just that callback's returned cause; no added eager context check, retry or child cancellation. The source owner is synchronous and owns no cancel worker.

LT-TERM owning tests must establish:

- Construction/ProgressOps/NewResize do not call native/env/clock callbacks; one shared LiveConsole across actual view/bar/message operations, nested lexical scopes, blocked writer exclusion and no scope escape.
- First Dimensions unavailable open, retry then successful cache; successful cache reused across two views and independent header/view/resize samples; zero components returned for the view's fallback; winsize error unchanged and cache retained. Verify one owned final close only after callback/Stop joins, no borrowed close, sole close error and earlier-primary precedence.
- Exact three-request and descriptor order. stdout errno skips stdin/stderr for that attempt; first negative/no-error can reach stdin; a successful zero width prevents later requests; a generic adapter error is not swallowed as SystemCallError. Reuse the same buffer across failed attempts. No mocked count is mistaken for real ioctl evidence.
- Stderr TTY false skips its winsize; EOPNOTSUPP/zero falls through; other winsize error fails. Positive native width leaves Env untouched, including invalid env values.
- Exact repeated COLUMNS getter and row getter order, line-anchor cases, present-empty LINES versus missing, signed/underscore/huge row prefixes, ANSICON greedy first match, non-LF dot and default80. Validate only reached regex operands, with safe errors and byte-preserved ignored numeric suffixes. No int overflow or source-wide parser duplication.
- UIEnabled versus ViewEnabled short-circuit/repeated samples; CONFCTL_TTY="0" suppresses only its reached rule. Dynamic stderr TTY toggles between bar main write and Finish LF; Columns/Measure still run at their source stage before the output check.
- Actual ui.MeasureFamilyProgress and actual FamilyProgress give independent literal output for finite ASCII/control/ANSI/combining/CJK cases. Assert exact callback access order, top-before-child partial state, cap80 and post-output measurement. Existing measurement tests own exhaustive pinned mapping examples; do not regenerate tables or goldens.
- Native clock/wait closures are constructed but not invoked by quick tests. Supply finite times to show equal/backwards wall-clock gate, Finish bypass and post-render timing; script one100ms renderer Wait and one1s Flush, including disabled Flush and no build/copy Flush. Stop cancels only its own wait and joins the entered writer.
- Resize partial notify acquisition with its release, no worker on failed subscribe, success starts only one worker; a scripted notification invokes the actual view callback. First callback error is unchanged in Errors exactly once, old dimensions/epochs retained, no second callback, no Feed/Flush poison and no renderer error.
- Release during an admitted callback waits, stops later admission, unregisters once, does not drain a concurrently published error, joins on cleanup error, and never resets another subscription. A second independent scripted subscriber remains untouched. All test goroutines are joined; channels provide deterministic barriers rather than timing sleeps.
- Full finite caller traces for all seven rows: normal/false/body/resize/Stop/final-close cases, before/after observation boundaries, no premature next action, exact source Flush selection, no false bar completion, unchanged raw partial output. Test these as adapter obligations, not claims that production family wiring already exists.

A future implementer selects the exact known-quick test-name list before launch, limited to new LiveLog/LiveTerminal/LiveResize tests and the already reviewed pure ui viewport/family/measurement dependencies. Use actual owning libraries through callbacks. Do not run unfiltered core tests, native SSH/input fixtures or a huge workload because package compilation succeeds. Format only owned new files, run affected vet and staged/unit/whole assigned-range whitespace checks under declared tools/default CGO and ordinary hooks. Preserve actual failure preimages, argv/CWD/environment and separate raw streams/statuses; no rerun by changing expectations or providers.

After quick checks, ordinary coherent commits and complete all-four independent review must cover each unit, final assembled dependency diff, source ownership, concurrency/error traces and bounded history/migration conclusions. No review is launched by this planning record. Long/race/full-module/native work needs a separate lead selection and applicable watcher procedure.

## Later native, package and public gates

The smallest actual Linux validation set, selected later in a disposable descriptor/PTY harness with one owner of children and terminal state, is finite:

1. Real controlling terminal versus no controlling terminal, ordinary open failures and cached descriptor lifetime; fd0/stdout/stderr redirected to different pipes/PTYs; repeated IO.console/header/view demand, zero rows/columns and reached ioctl failure. Compare original Ruby operations and new binding from identical seeded descriptor states. Source configured IO.console/libc branches and CLOEXEC need evidence, not a path-stat claim.
2. Family three-request syscall order/rescue versus positive/zero winsize and redirected stdout. Compare ordinary valid winsize with original, then explicitly characterize no-winsize cells where omitted Readline/tput/stty changes behavior. Do not execute omitted providers as a fallback in the candidate. Source environment encoding and the named reached UTF-8 limits receive finite original cases.
3. SIGWINCH delivery before/after subscription, coalesced burst, first callback error, release during callback and other subscriber survival. Observe actual outer family propagation and final queued-error check; establish no post-release callback. No universal async-main-stack or process-wide signal equivalence claim.
4. Raw logger write/flush failure and reader error with a disposable sink; attach/detach during chunks and file descriptor lifetime. Prove no replay/tail polling, no post-detach reader, retained partial raw bytes, and actual error propagation through the selected Process/family owner.
5. Original/Go stdout/stderr bytes, Ruby buffering versus unbuffered Go writes, dynamic TTY/color and EPIPE/SIGPIPE behavior. Use bounded headers/lines/bar events, not a real build/deploy/GC/host. Interleaved console operations must use the same actual LiveConsole.
6. Native timer/cancel and Stop/write blocking behavior, without claiming physical timing equality from scripted waits. A blocked borrowed write may prevent quiescence; no descriptor closure or host-stop guarantee is invented to force a result.

Package closure must retain the existing declared compiler/platform/CGO policy, fixed source/notice data and actual complete module dependencies. No Ruby runtime, tput/stty/Readline, new helper binary or runtime Unicode provider is introduced by the selected Go route. This does not remove any currently declared package dependency or authorize a package change. Validate the later declared package and clean-shell/mixed/original contexts separately.

Before public use, imp3 must receive exact reviewed dependency imports, bind original streams and one invocation console/cache, actual clock/wait/TTY/width callbacks, logger raw errors/readers, and each family's observation/cleanup policy. Remove the old SSH presentation duplication only in its explicit family migration. Public Engine/CLI/registry availability and C-before-public-B1 ordering remain separate; this brief closes none of I2, full47 or full29 readiness.

## Notices, compatibility and recovery

LT-LOG adapts project Logger/LineBuffer interaction under the existing confctl GPL-3.0-only license. It does not copy another logger library. LT-TERM's new live_terminal_source.NOTICE must record the exact source versions/hashes and complete tty-screen MIT notice (Piotr Murach, 2014). For adapted io-console logic, use its actual supplied 2-clause BSDL option: retain the complete Copyright (C) 1993-2013 Yukihiro Matsumoto notice, both redistribution conditions and full disclaimer, with a pointer to the COPYING choice. Do not assume MIT or import GPL2-only terms.

Keep existing live_view_source.NOTICE (Rainbow/tty-cursor), family_progress_source.NOTICE and pager_source.NOTICE exact. The new owner does not copy their algorithms/tables; their licenses stay with those owners and must be installed together by later package composition. If the exclusive color binding adapts Rainbow later, its source/license obligation belongs to that actual changed owner.

There is no new persistent format, schema, migration, API/daemon protocol, configuration option, namespace or coordinated fleet update. Ruby remains the operational tool. Private source addition can be reverted without state conversion. The selected terminal/encoding/provider differences become operator-visible only when the relevant public adapter is separately enabled.

Later owning project prose belongs in experiments/confctl-go/README.md for current availability/gates, the command manual for public UI/CONFCTL_TTY/color/size behavior, and focused confctl operational documentation for logs, partial effects and recovery if public composition makes it useful. Explain distinct viewport/bar/Basic size policies, omitted optional family providers, reached encoding limits, cooperative resize observation and error/partial-output behavior in user terms. Lead retains the main writing pass; this task edits none of those files.

Stopping or rolling back software cannot retract terminal/log bytes, recreate a discarded pending log tail, undo already completed build/profile/deploy/GC effects, or remotely stop a host action already dispatched. Do not claim transaction rollback, successful cursor restoration or a safe terminal after every external failure. This size/resize owner does not change termios; future unrelated protected-prompt/Basic raw owners retain their own cleanup contracts. After an error, preserve diagnostic raw streams and known completed effects; do not replay work, repair a terminal, reread old logs or retry a provider automatically.

## Evidence scope and handoff

This is source/design planning only. Full source reads and finite file/hash guards are not runtime tests. Native session identity was reverified against current from the bound tracking directory, both absent DEV_SESSION identity variables, the trusted workspace binding, own native session/turn and live architect0 roster: gpt-6-astra, xhigh, design, workspace_write. No override, fallback or delegation was used.

An initial dev-session current from workspace root returned no current session; the required intended-directory current returned the exact bound slug before new session-file access. A guessed io-console LICENSE.txt read returned native1; the nominated ordinary directory identified actual COPYING/BSDL, both read completely. These are retained read/identity outcomes, not repaired acquisition or provider failures. No source acquisition occurred.

The first design-creation dispatch was rejected before process creation with "Failed to create unified exec process: Argument list too long (os error 7)". No writer ran, no target existed afterward and no native exit status or OS stdout/stderr is invented. The exact original request remains in the native turn and lterm:release-script store: 101,284 characters by direct inspection. The initial report's 155,865 figure was a reporting error, corrected separately to lead; it is not a reconstructed request size. Lead's complete go-private-live-terminal-release-continuation.md authorizes one distinct shorter literal-only creation with the large finite guards kept in separate reads. The held dev-session artifact writer is untouched.

The definitive live-view release used final-v2 manifest212186B SHA2d9545d8091f0c1ae3e3a45268507d4c49c9a517545f1d884eed9055321bca75, release2917B SHAc228dd542d526cdfe13e07ac060d55998d3c943cbd2e668d1890738b5e4e0b45 and readback839B SHA5db2122bd35f02d5cb073ab7b83ffd3fe2b6485441b8550e85eabef589a137ae. Its historical open-stream manifest mismatch stays historical; its reviewer/lead performed the full679-row binding. This architect read the definitive evidence, not reran source checks or re-certified an owner worktree.

Measurement's complete review now binds 3c and its two-capability history, with all four historical recorder failures retained. Basic's frozen candidate remains review-pending at this release. No success from either packet is extrapolated to this new adapter or to native execution.

The initial finite guard covers 170 existing tracking/design/evidence controls and excludes concurrent lead state.md. The pre-release native comparison matched 169 and found only a concurrent portal.yml delta: initial 75619B/SHA e7d96844760691fe0576dc6f0b6f065de4bcdd2c7045e3d18f03c26df6fd88a8, observed 75855B/SHA 187c12614b8fa08cd1ffb54a445b6a35327858da03683f35da1d315f34e579ba, both0644. This task did not write that file. Lead confirmed the exact delta as authorized ordinary confctl-gendata-warning registration at accepted G2C6b626fb, citing evidence/go-gendata-warning-worktree-creation-v1/status.json; that status is the lead's report, not a registration/check executed here. Five additional parent-supplied disposition/review inputs receive their own guard. Preserve native integer timestamps separately from any JavaScript-number display; compare original raw JSON through native integer decoding. The release reports actual before/after matches and any concurrent portal delta separately. Do not restore concurrent parent changes or claim all session state unchanged. Parent-authored disposition/review additions during this task are inputs, not this task's writes.

Only go-private-live-terminal-source-design.md is created after absence/ancestor checks with O_EXCL/O_NOFOLLOW, mode0644, complete literal readback and independent whole-byte/hash reread. No state, plan, portal, evidence, prior design, application, fixture, Expected, normalizer, package, hook, registration or lifecycle write is part of this release. Held I2/I3/79393 and other-owner WIP remain excluded. No commit, automatic review, artifact-writer retry, native/provider/TTY/signal/clock/child/network/host operation or public transition was selected.

The exact next startable capability is LT-LOG's two new private files and focused owning tests after lead reads/accepts this brief and separately assigns source. LT-TERM's five new files follow exact reviewed Basic helper handoff plus accepted view/family/measurement composition. Remaining actual API work is the exclusive raw logger/Process error-returning seam, per-family resize observation and cleanup points, original-stream/color/header binding and old SSH presentation migration. Those are named later source gates, followed by finite native/package/public checks. No further private policy decision from the three complete lead disposition records is pending here.

Session remains open.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
