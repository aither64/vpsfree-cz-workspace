# Linux gen-data prompt: private shared input wait and native binding

Status: design-only release for lead inspection, 2026-10-14. This brief selects no implementation or operation. The only architect write is this new tracking document. All paths below beginning `internal/` are relative to the confctl worktree/module ROOT, not `experiments/confctl-go`.

The next source work is two separately committed and reviewed capabilities: **GP-WAIT**, a small shared owned-wake/readiness unit with the explicitly accepted Basic cancellation correction; then **GP-LINUX**, the original-fd0 Linux binding for the already reviewed private gen-data prompt. Lead must assign an exact coherent base after the current exclusive LT-TERM handoff. Neither this brief nor an imported immutable object authorizes touching that owner's files. Imp3 retains Engine/CLI/registry/Process/log/public composition. All three public gen-data leaves remain unavailable.

## Authority, dependencies and evidence limits

Read the complete assignment `go-gendata-linux-prompt-design-assignment.md`, accepted prompt/warning53357B and G2C47177B briefs, prompt and G2C source reviews/dispositions, accepted Basic design/review/dispositions, applicable full workspace/local guidance and documentation/handoff skills. The three complete current lead dispositions are controlling: `go-gendata-linux-prompt-policy-disposition.md`, `go-gendata-linux-prompt-buffer-disposition.md`, and `go-gendata-linux-prompt-cleanup-disposition.md`. They accept the mask, single application, shared wait, cancellation-owned write-close, UTF8/fill-boundary and teardown/fallback differences below. Older original source findings and failures remain evidence, not permission to replay.

Use canonical `repos/confctl.git` immutable objects only:

| Input | Exact identity and responsibility |
| --- | --- |
| Original/G2P | `65e964ae0fb55a2c12cffeba5b65ad201fd15686`, tree `1d5d9d1a6b862b5b1312de0118c97b6c95ca72bd`: original gen_data.rb; actual provider/auth/G1/formatter owners |
| Private prompt | `4508c8bf8caad037d1d293517cb058ad4f4b12af`, tree `4bb54b8f449529530b59586b423d352373bd775c`, sole65e parent; accepted High-risk all-four review, no new source findings |
| Linux Basic | `0eb4fe5fe05d4af5ccc7d90e40d0e939815efd17`, tree `162f4d70f9ecb6dd5212129ca3817207c81c0537`, sole `19f531f583b093764397c03f0c01a714779f56c7` parent; accepted High-risk all-four source review, native behavior unproved |
| G2C provider bindings | `2cc777144fc3e142819b6c4980d93e68a1d0d279`; invocation-local actual provider constructor/transport/clock |
| G2C core | `6b626fb281dd4cae8d2aa22c374d6e1b8ad7b11f`, tree `d90c00592d33a557450f743a00aeb1bd77d7ec8a`; actual private runGenData |
| Warning | Accepted design/API only here. Exact reviewed error-returning warning source handoff remains a later dependency; active warning root was not inspected |
| LT-TERM/live-log | Exclusive active work, not an input. Future accepted exact handoff is required before selecting the shared-file base |

The accepted Basic check runner inherits launcher stdin. Neither explicit DEVNULL nor an observed fd0 certificate follows from that packet. Static layouts, source scripts and private callback tests do not establish ppoll/ioctl/PTY/ABI/installed io-console behavior. Existing Important G2C-H1 formatter/history obligation remains open at final assembly; do not rewrite its frozen ancestors. I2 remains blocked, full47 unaccepted, full29 not ready.

## Source sequence being bound

Original `lib/confctl/cli/gen_data.rb` constructs one cached VpsFree client, asks literal source username then protected password, authenticates with fixed lifetime/interval, and asks ordered descriptor challenges. Containers inventory follows authentication; network does not reach inventory; All uses one client/auth and completes the containers replacement before network. Existing G2C/G1/provider owners retain all of this. This adapter performs no authentication, stripping, inventory, HTTP, version discovery, file rendering or replacement.

HighLine3.1.2 `ask -> QuestionAsker#ask_once -> show_question/say -> get_response_line_mode` prints/flushes before input. Its ordinary echoed route uses `eof?` then `gets`; protected route wraps an editing loop in `raw_no_echo_mode_exec`. That outer ensure invokes restore even after entry failure. IOConsole enters with `input.echo=false`, restores with `input.echo=true`, and rescues ENOTTY in each. The accepted Go correction restores an acquired prior snapshot instead of inventing echo=true, including an attempted set that reports failure. No initial snapshot means no invented restoration.

Every protected Character calls IOConsole's `input.getch(intr:true)`; the ENOTTY rescue surrounds the WHOLE getch, then calls `input.getc` on the SAME input. `console_getch -> ttymode -> getc_call` snapshots/applies/reads/restores for each call, even when input bytes are already buffered. A character consumed before restore returns ENOTTY is lost as a result; fallback can consume a second character and return that instead. No upfront isTTY test or Basic no-fallback substitution is valid.

The exact `ttymode` source resets its first fd slot to -1 on failed mode setup. GetWriteFD of the same IO may then repeat snapshot/application to the same descriptor. Lead deliberately selects ONE stable-fd0 attempt and omits this duplicate failure-path application. Transient-failure outcome, ioctl count, timing and restore sequence can differ. This is separate from the accepted restore-after-attempt improvement.

The reviewed `ui.GenDataPrompt` stays byte-exact. It owns literal label Write/Flush, returned-line shape and reached UTF8 admission, protected editing, exact two ESC discards, one Flush after each successful nonbreaking iteration, outer Restore precedence, and protected success LF/Flush. It has no native descriptor logic or tail context override. Do not copy that loop into core.

## Exact source units and API

**Commit GP-WAIT** owns NEW `internal/core/input_wait_linux.go` and `input_wait_linux_test.go`, with minimal MODIFY `internal/core/pager_basic_linux.go` and `pager_basic_linux_test.go` only. It extracts the repeated pipe/notifier/readiness/byte/stop/join/owned-close sequence. Keep Basic's strict UTF8 decoder, raw mask, size/environment code, identity/termios checks, early/tail context policy and final errors.Join presentation in Basic. Preserve existing actual low-level helpers/callbacks there; select their Pipe/Poll/Byte/Wake/Close fields into the shared value rather than duplicating syscalls or moving unrelated size/termios owners. No requirement to rename the established private basicInputIdentity/native helper names in this unit.

Proposed private declarations:

```go
type inputWaitOps struct {
    Pipe  func() (*os.File, *os.File, error)
    Poll  func(*os.File, *os.File) error
    Byte  func(*bufio.Reader) (byte, error)
    Wake  func(*os.File) error
    Close func(*os.File) error
}
type inputWaitByte struct { Value byte; Err error; FromRead bool }
type inputWaitStop struct { Wake, WriteClose error }
type inputWaitClose struct { Read, Write error }

func acquireInputWait(stdin *os.File, input *bufio.Reader,
    ops inputWaitOps) (*inputWait, error)
func (w *inputWait) Start(ctx context.Context)
func (w *inputWait) Byte(ctx context.Context) inputWaitByte
func (w *inputWait) StopJoin() inputWaitStop
func (w *inputWait) CloseOwned() inputWaitClose
```

`inputWait` holds only borrowed stdin/reader, copied callbacks, acquired read/write endpoints, lifecycle flags, stop/done channels and notifier results. No decoder, termios, error renderer, signal subscription, line buffer, goroutine ID, global registry, general supervisor or shared terminal lock. All owner methods are sequential on the calling goroutine; only the one notifier executes concurrently. Start is once; cleanup is safe once and repeat calls return recorded results without repeated effects. StopJoin does not read input or wait for another caller's work.

**Commit GP-LINUX**, only after GP-WAIT's committed focused checks and independent affected-lane acceptance, owns NEW `internal/core/gendata_prompt_linux.go`, `gendata_prompt_linux_test.go`, and `gendata_prompt_linux.NOTICE`. It changes no existing ui prompt/provider/auth/G2C/G1/Engine/CLI file.

```go
type genDataPromptLinuxOps struct {
    Identity func(*os.File) (basicInputIdentity, error)
    Termios  func(*os.File, uintptr, *syscall.Termios) error
    Wait     inputWaitOps
}
func newLinuxGenDataPrompt(stdin *os.File, input *bufio.Reader,
    stdout io.Writer, flush func() error) *ui.GenDataPrompt
func newLinuxGenDataPromptWithOps(stdin *os.File, input *bufio.Reader,
    stdout io.Writer, flush func() error,
    ops genDataPromptLinuxOps) *ui.GenDataPrompt
```

The native constructor merely selects already owned native callback functions and delegates to WithOps; both are inert. They create no pipe, reader, mode snapshot, worker or native operation. WithOps supplies `ui.GenDataPromptIO{Writer:stdout, Flush:flush, Line:..., BeginProtected:...}` to actual `ui.NewGenDataPrompt`. Its `Ask` method is directly assignable as `gendata.Prompt`. Do not add a second prompt interface, error latch, context wrapper or public command. Nil streams/ops refuse lazily at the first dependent callback with a fixed diagnostic; constructing an unused adapter must not change earlier Write/Flush effects.

Keep focused unexported helpers for Line, BeginProtected, Character, UTF8 candidate grouping, exact mask transformation and guarded saved-state restoration in this one Linux file. A small prompt-local set helper returns (attempted bool, err error): it checks ctx before each TCSETS callback, marks attempted immediately before that callback, and retries only EINTR. This preserves the distinction between cancellation before the first call and a failed/partial call; Basic's existing basicSetTermios and rawAttempted policy stay unchanged. It reuses the actual Termios syscall callback, not a second syscall implementation. Native operations reuse the immutable Basic helper implementation; selecting fields of nativeBasicLinuxOps does not invoke unused Size/Env callbacks. Existing private Basic diagnostic strings remain on its reused low-level errors; provider redaction, not a diagnostic rewrite, protects public auth. No new module/pin/compiler/CGO/libc choice, syscall package dependency, portable terminal backend or non-Linux implementation is selected. Later public platform binding must reject unavailable Linux capabilities explicitly.

## Shared original input and output lifetime

The invocation owns ONE original fd0 object and ONE retained `*bufio.Reader`. Pass those exact objects through echoed username, protected password, every ordered challenge and any sequential confirmation/Basic consumer. No reset, resize, discard, second reader, hidden ReadRune replacement, duplicated fd, borrowed Close, nonblocking/deadline mutation, `/dev/tty`, stdin substitution, getenv credential source or reading goroutine.

At immutable0eb, `Engine.Compare` creates its retained `bufio.NewReader(stdin)` once; `compare` passes it to `testConnectionConfirm`. That helper's NewReader reuses a sufficiently sized *bufio.Reader. The Basic source tests exercise confirmation followed by a key from the same suffix. Later exclusive integration must retain this property, not wrap each input mode around fd0 anew. An ordinary default-sized-or-larger reader is the current confirmation reuse precondition; an artificially smaller supplied buffer needs an explicit exclusive confirmation seam if it is to be supported. Neither current public Compare nor G2C has a production native-prompt integration certified by this brief.

Borrowed stdin, reader, stdout and Flush outlive sequential Ask calls. No unrelated goroutine or child may read/reassign the original descriptor or reset/consume the buffer during an active input callback. The stable identity/lifetime precondition is material: SyscallConn.Control supplies the descriptor without File.Fd's possible mode mutation, but using it afterward is not protection against hostile concurrent close/dup/replacement. Identity checks refuse observed replacement before saved-state restoration, without restoring a new object. They do not make a process-wide fd transaction.

Pass actual original stdout for literal labels and protected success LF. For unbuffered *os.File output, explicitly bind a no-op Flush (do not call Sync/fsync). For a deliberately buffered writer, bind that exact writer's Flush and propagate its failure. Do not silently infer success from missing Flush or add buffering. The ui owner returns the original Write error, short-nil as io.ErrShortWrite, and never retries a written suffix. No secret/answer echo, progress output, cursor repair, extra newline or logging is introduced.

## Shared wait ownership and cancellation

Acquire is reached only when a consumer needs input. Validate its required Pipe/Poll/Byte/Wake/Close bindings before acquiring resources (fixed `input wait <operation> binding is unavailable` on nil), then call Pipe once. These operations are one required resource contract; constructor-level or unrelated native validation remains forbidden. No context policy is hidden in acquisition. Return the wait object with every nonnil endpoint already acquired even if Pipe returns an error; its caller must StopJoin/CloseOwned before returning. Native os.Pipe normally returns both or neither; scripted partial acquisition is still a meaningful cleanup contract. A nil endpoint with nil error is a fixed binding failure and remaining acquired endpoints close once. Bindings must return distinct, exclusively owned endpoints, neither borrowed stdin nor aliases. Reject obvious pointer equality with stdin without closing that borrowed pointer; close any other returned owned endpoint once. Reject equal read/write pointers and close that unique owned pointer once. Return a fixed ownership-binding error, do not Start. This catches malformed scripted bindings, not hidden duplicate kernel-fd aliases: stable exclusive descriptor ownership remains a precondition, not a generic ownership detector.

Start launches only the cancellation notifier and never reads stdin. It selects normal stop versus ctx.Done. A normal stop branch does not Wake or early-close. The cancellation branch calls Wake on the owned write endpoint once, records its exact error, then attempts Close on that endpoint once EVEN IF Wake failed, records that error separately, and signals done. Here one Wake means one callback invocation; the existing native callback's EINTR retry remains unchanged. Mark the close attempted before invoking Close; do not retry it on error or close a reused numeric fd.

This write-close is the accepted cancellation-only correction to Basic0eb: ordinary pipe HUP can release ppoll after a failed wake write. It changes cancellation close timing and error placement. It is not a guarantee when a broken/hostile callback fails to close and leaves the endpoint open, when native ownership is violated, or when a borrowed operation blocks contrary to readiness assumptions. No borrowed descriptor is closed to force progress.

Byte preserves the existing Basic byte readiness algorithm: check ctx at the reached call/each Poll retry; if reader.Buffered is positive, use Byte directly without Poll; otherwise Poll original stdin and owned wake-read; retry EINTR, return other Poll error unchanged; after successful Poll check ctx before Byte. The Byte callback receives the SAME retained reader, normally ReadByte, and returns its error unchanged. The shared method returns inputWaitByte: FromRead is true only if ops.Byte was reached; ctx/Poll/binding errors set it false. This small per-result origin field lets prompt distinguish actual getc read ENOTTY from Poll infrastructure ENOTTY without wrapping, joining or latching errors; Basic consumes Value/Err and ignores the tag. Candidate helpers retain this origin with a failing read until the source-versus-infrastructure decision; inner restore still supplies the overriding source result. No UTF8 decoding, error-to-success conversion, returned-Byte EINTR retry, extra read after failure, trailing ctx override or timeout occurs here. Native os.File/Go read internals and Ruby interruption differences remain later native comparisons.

StopJoin closes the owned stop channel once and joins a started notifier, even after callback failure/cancellation; a never-started scope joins nothing. Wait until Wake and cancellation WriteClose finish before accessing their recorded results, restoring terminal state or closing the read endpoint. Cancel/stop may race; either selected branch is permitted, but no callback occurs after return. CloseOwned runs only after StopJoin and any consumer restoration: read end first, then write end only if cancellation did not already attempt its close. It attempts every remaining owned close, even if the first fails. No read-end close while Poll/Byte is active.

First teardown cause for prompt is **Wake, cancellation WriteClose, normal ReadClose, normal WriteClose**, choosing the first nonnil in that fixed order, not wall-clock competition. Keep all four fields separately in tests/internal state; no logs or public cause dump. Normal/cancellation write-close are mutually exclusive. Prompt retains an existing non-ENOTTY operation/restore error unchanged over these cleanup causes; a sole cleanup failure refuses success. Basic retains its ordered errors.Join: restore, joined ctx/operation, Wake, read close, write close; cancellation WriteClose occupies the same final write-close slot while its actual attempt occurs earlier. Thus errors.Is continues to see Basic's causes; prompt does not inherit that presentation.

Basic acquisition remains identity -> snapshot -> Pipe -> raw attempt -> notifier Start. Successful/failed raw attempts retain its guarded uncanceled restore; pipe failure adds no raw attempt. Its UTF8 decoder, no-ENOTTY-fallback, context-tail errors.Join, key blanking on failure, page/cursor/size policy and existing ui.Page cancellation policy remain unchanged. New partial-Pipe cleanup is explicit. Both consumer tests must exercise the shared owner; do not substitute tests only of an isolated mock helper.

## Linux prompt callback sequence

### Echoed Line

Ask has already written/flushed the label. Validate reached original input/bindings, observe ctx at callback entry, acquire one wait, Start, then read bytes through that scope until the FIRST LF or an error. Keep every raw byte, including CR, NUL and controls. Return complete first-LF line with nil; no bytes with EOF gives empty/EOF; final nonempty unterminated bytes with EOF gives those bytes/EOF. A non-EOF error is primary even with accumulated invalid bytes. Stop/join and close all owned endpoints before returning the callback; a cleanup error overrides normal/EOF completion but not a non-EOF operation error. Do not make an additional ctx check after the final successful byte.

The existing ui line boundary validates UTF8 only for an otherwise admitted complete or final unterminated line. It keeps empty exhausted EOF an error and permits nonempty final EOF; no extra terminal query/noecho/readline/history operation or success LF. Its pure tests of generic callbacks with canceled context remain unchanged. Native Line chooses to observe context at its byte boundaries, not before Ask's label or after a completed result.

### BeginProtected: outer noecho

Ask reaches this after label Write/Flush. Callback entry checks ctx and the reached bindings, then obtains identity and TCGETS on original stdin. TCGETS ENOTTY is source's rescued nonterminal case: return a Character capability and no Restore; Character still performs its own per-call attempt/fallback. Other snapshot/identity errors return no acquired restore.

From a successful snapshot copy ALL fields and clear only `ECHO|ECHOE|ECHOK|ECHONL`. Preserve flags, speeds, line discipline and other Cc entries. Arrange the Restore capability before the first actual TCSETS attempt. If cancellation is observed before any set attempt there is no mutation to restore; once a set call is reached, return the capability on every result, including set error/cancellation. Set uses the existing TCSETS/TCSANOW-equivalent helper behavior: retry EINTR with context checks; do not retry other errors. A set ENOTTY is source-rescued, so return the acquired capability plus nil, not an upfront permanent non-TTY cache.

Restore has no invocation context. It checks the current identity against the saved original and refuses observed replacement/closure; if stable, applies the exact saved termios with an uncanceled background context and EINTR retry. Only the reached outer TCSETS ENOTTY is rescued to nil as IOConsole.restore_mode does. Other native/identity errors return unchanged or a fixed identity-refusal diagnostic; do not classify an unrelated identity/binding error as terminal ENOTTY. No snapshot means no echo=true repair. Ask invokes the acquired Restore exactly once after normal end, iteration Flush failure, input/encoding/interrupt failure, or Begin partial error. An outer Restore error replaces the prior result/error and suppresses success LF.

### Character: inner getch and single fallback

Each invocation observes context at entry, reaches original identity/TCGETS and performs the selected attempt even when all candidate bytes are buffered. Do not cache non-TTY status or raw state between characters. If snapshot succeeds, obtain the shared wait before changing mode, then attempt raw settings; start its notifier only after successful application. The pipe resource is new Go infrastructure and has no Ruby source counterpart. If apply failed after a snapshot, stop/join any acquired wait, attempt saved-state restore with uncanceled context, then close remaining endpoints. If no set was attempted, do not invent a restore.

The selected raw transformation copies the snapshot, then:
- Iflag clears IGNBRK, BRKINT, IGNPAR, PARMRK, INPCK, ISTRIP, INLCR, IGNCR, ICRNL, IXON, IXOFF, IXANY, IMAXBEL.
- Oflag clears OPOST.
- Lflag clears ECHO, ECHOE, ECHOK, ECHONL, ICANON, ISIG, IEXTEN, XCASE.
- Cflag clears CSIZE/PARENB and sets CS8; Cc[VMIN]=1, Cc[VTIME]=0.
- `intr:true` then sets BRKINT, ISIG and OPOST. Preserve every field outside this transformation.

This is the explicit io-console alternative branch, not a claim that the installed HAVE_CFMAKERAW branch was selected. The latter calls cfmakeraw plus clears ECHOE/ECHOK and may preserve different input/local bits. Basic's admitted mask remains distinct. No VMIN/VTIME parameter API, sizing, signal-mask replacement or external stty/getch provider.

With successful raw apply, obtain one raw UTF8 candidate (below), stop/join the notifier, identity-check and restore the inner snapshot, then close remaining pipe endpoints. The inner snapshot is normally the outer noecho state. Inner restore error replaces read success/EOF/error; unlike OUTER restore, inner ENOTTY is not silently dropped. This selected source result is kept distinct from pipe/acquisition/Wake/close results.

If the selected source cause is ENOTTY (initial TCGETS, attempted apply, candidate read or inner restore), and owned teardown succeeded, rescue once by reading one candidate from the SAME reader with a fresh wait scope, no new mode attempt. This includes first candidate consumed -> inner restore ENOTTY -> second candidate consumed. Return only fallback result; never reinsert the first candidate. Initial snapshot ENOTTY has no saved restoration and no already-acquired getch pipe; fallback acquires its own scope. If apply ENOTTY is superseded by non-ENOTTY restore failure, do not fallback; if non-ENOTTY read failure is superseded by restore ENOTTY, fallback is reached.

Pipe/acquisition/ownership/Poll/Wake/Close ENOTTY is infrastructure, never a rescue selector. Byte's FromRead tag distinguishes Poll from the source read callback; cancellation returned by Byte's own checks is likewise a reached infrastructure cause, not source ENOTTY. Do not join errors and then test errors.Is(ENOTTY). A selected source ENOTTY plus teardown failure returns the first teardown cause and stops further input; no fallback scope/second consumption. This accepted extra-resource failure difference preserves known consumed bytes and outer Restore. A non-ENOTTY selected source error remains unchanged over cleanup. Source success/EOF plus cleanup failure returns cleanup. Fallback has its own ordinary/EOF-versus-cleanup selection and never recursively rescues ENOTTY. Outer Ask Restore remains final in every case.

No pipe/notifier spans Ask's loop Flush or final LF/Flush. Line owns one scope; each attempted getch which reaches wait acquisition owns one scope; reached fallback owns a fresh scope. A Pipe/acquisition error remains infrastructure even if ENOTTY, closes its partial resources and makes no raw attempt/fallback. A source snapshot error other than ENOTTY returns before any Pipe. A source error after snapshot but before attempted set performs owned cleanup without an invented termios restore. All are joined/closed before their callback returns. Outer noecho spans the whole protected edit loop and its iteration Flushes, as source does. No detached cleanup or global signal worker.

## UTF8 candidates, buffering and untouched suffix

This is a fixed UTF8/no-readconv supported input route, separately accepted from ui's reached validUTF8 admission and from Basic/view encoding policy. Ruby uses IO input/default external encoding and may perform read conversion; those routes are not implemented or certified. Its ordinary no-conversion buffer defaults8192; the existing Go default buffer4096 and OS fill timing can differ. Reuse the actual supplied reader without reset/resize. Invalid ESC-discard grouping is only source-shaped at those actual fill boundaries, not a byte-parity claim under arbitrary native chunking.

Exact Ruby3.4.9 `io_getc` first classifies the current filled rbuf. Valid character consumes its length. Initially invalid input consumes ONE byte. NEEDMORE consumes its whole initial incomplete prefix, refills, appends one byte at a time until valid/invalid/EOF and returns the accumulated string, including an offending later byte or truncated prefix. EOF alone is nil. The conversion-buffer route behaves differently; do not silently nominate it.

Implement prompt-only candidate classification with Go's UTF8 prefix primitives and explicit source consumption, not Basic's rejecting decoder or ReadRune replacement. No copied regex/Unicode tables. If the buffer is already nonempty, capture at most four current candidate bytes with Peek limited to Buffered BEFORE consuming additional bytes. If empty, the first wait.Byte performs the one authorized ready read/fill and consumes the guaranteed first byte; combine that byte with at most three already-buffered peek bytes to reconstruct that initial fill window. This is not a second read or pushback buffer. No Peek may exceed Buffered, trigger refill or bypass the shared wait. Do not inspect/validate unrelated suffix after the first candidate.

Classify ASCII as one byte, valid multibyte as its exact length, initially invalid as one byte; valid RuneError U+FFFD remains its three original bytes. For NEEDMORE, consume only that initial incomplete window, then append one wait.Byte at a time until valid/invalid, preserving those bytes. EOF after a nonempty incomplete prefix returns that prefix with NIL error; a later Character returns empty/EOF. Other read errors return error without turning a partial candidate into success. The adapter does not reject malformed candidates; the existing Ask either discards them for ESC or rejects a reached ordinary append. It never replaces, sanitizes or resynchronizes.

| Initial filled bytes; later fill | First candidate | Remaining suffix/result |
| --- | --- | --- |
| E2 41 | E2 | 41 remains |
| E2; then41 42 | E2 41 | 42 remains |
| E2 82; then AC 58 | E2 82 AC | 58 remains |
| E2 82; then EOF | E2 82 with nil | next callback empty/EOF |
| FF 71 | FF | 71 remains |
| ED A0 80 | ED | A0 80 remain for later candidates |
| F4; then90 41 | F4 90 | 41 remains |
| EF BF BD 71 | EF BF BD | 71 remains, valid U+FFFD |
| empty then EOF | empty/EOF | no synthetic character |
| E2; then non-EOF error | error | consumed E2 is not repaired/replayed |

Keep native byte/fill/poll events and logical candidates separately in scripted traces. Candidate gathering may consume several bytes but Ask sees one callback result. It strips nothing. CR/LF stops the protected loop and preserves following LF/suffix; echoed Line retains its first LF. Escape consumes EXACTLY two more full Character callbacks, including per-character raw/restore and possible fallback; first-discard EOF does not skip the second. Discards only receive ui representation checks, not UTF8 admission/edit/Ctrl-C interpretation. On ordinary append invalid/truncated candidate fails before loop Flush; prior output and consumed bytes remain. No fabricated input oracle or Expected/normalizer change.

## Error, interruption and confidentiality layers

The prompt's primary is the first reached operational error, including a reached context error, except inner restore then outer Restore precedence and the explicit rescuable-ENOTTY cleanup rule. Do not add a final ctx.Err override to successful prompt callbacks. If a final ReadByte succeeds while canceling ctx and the candidate/line is complete, preserve success after clean teardown; if another byte is required, that next Byte observes cancellation. A non-EOF operation error is not replaced by later cancellation. Basic intentionally retains its separate final context joining.

Literal U+0003 returned by Character makes actual ui.Ask return ErrGenDataPromptInterrupted after outer Restore, with no success LF. Native intr:true ISIG can instead deliver SIGINT before a byte is returned. This unit installs no signal handler, changes no process group or signal mask, and converts no signal automatically to context cancellation. Cancellation is delivered by the existing caller context; the notifier only wakes owned waits. Actual CLI signal/status policy, foreground terminal handling and native interruption are explicit later imp3 gates.

Unchanged provider `answer` deliberately redacts every non-context prompt error to fixed `authentication prompt failed`, or chooses ctx.Err if nonnil; Authenticate wraps AuthenticationError. Thus private read/restore/encoding/Interrupt identities do not survive that boundary. Do not add latch/exception export/unwrap/log-dump to recover them. Test Ask and provider boundaries separately. Prompt failure before completed authentication forbids later inventory/generation/file effects, but previously emitted labels, consumed input and any earlier provider requests/challenges remain real.

Use synthetic labels/answers only in scripts. Error messages and test failures must not print raw credential strings, failed byte buffers, arbitrary native error chains or HTTP bodies. Returning exact private error identities is not permission to render them publicly. Buffer sharing retains credentials in Go/Ruby memory and may retain read-ahead; no secure erasure, memory-locking or forensic deletion promise. Production warning error mode, safe warning rendering and existing synchronous writer propagation remain separate exact reviewed integration gates; this task does not consume their WIP or use the old void sink as an I/O certificate.

## Finite source checks for separate implementation assignment

Quick tests run only after assigned source exists in its declared ordinary environment. Use actual released ui prompt, provider binding, G2C and G1 library owners through scripted transports/clock/input operations; no children, network/listeners, real prompts, descriptors/ioctls/poll/TTY/signals or sleeps. Private syscall callbacks use opaque *os.File identities (including distinct zero-value objects where no native method is called), finite memory readers and channels. Any real regular files are disposable G1 destinations in t.TempDir, never terminal/native input proof. Deterministic channel acknowledgements bound concurrency; an outer test timeout catches a regression and is not a production timeout policy.

| Owning test group | Required meaningful assertions |
| --- | --- |
| TestInputWaitLinuxAcquire | inert-before-acquisition; one Pipe; both/none/read-only/write-only partial failures; nonnil handles retained on failure; missing endpoint/refused borrowed/equal-pointer cases; each unique acquired close once, no borrowed Close |
| TestInputWaitLinuxByte | buffered bypasses Poll; empty buffer Poll then Byte; Poll EINTR sequence; Poll error and ENOTTY origin false, Byte error and ENOTTY origin true, EOF/hangup model, canceled-before/after-ready; Byte error unchanged; no hidden read/decoder/tail context check |
| TestInputWaitLinuxStop | normal stop no Wake; cancellation Wake once then write Close once; failed Wake blocks Poll until modeled HUP from write Close; join waits for callback completion; read close only after join; close errors independent |
| TestInputWaitLinuxRaces | stop-selected and cancel-selected interleavings; no duplicate write close, stale callback or post-return effect; failed close that leaves open is explicitly outside unblock guarantee |
| Existing TestBasicLinux* | retain all twelve source groups including exact mask/size/environment, confirmation suffix, strict invalid/truncated errors, set/Poll EINTR, joined restore/read/context errors and actual ui cursor/wrap composition |
| Basic changed-boundary tests | canceled failed-Wake/HUP with no artificial Wake-releases-Poll shortcut; W-close before restore, R-close after; partial Pipe cleanup; cancellation close error in existing joined slot; no ENOTTY fallback or prompt decoder |
| TestGenDataLinuxPromptConstruction | no callback/resource access during either constructor; actual ui owner selected; literal/token/control/invalid-byte labels unchanged; Write/Flush refusal occurs before input validation/native calls |
| TestGenDataLinuxPromptLine | first LF, CRLF, bare CR finalEOF, blankLF versus emptyEOF, nonempty finalEOF, invalid/truncated reached line, non-EOF partial error; single reader suffix and exact no-extra-LF output |
| TestGenDataLinuxPromptOuter | saved all-fields noecho mask, initially echo-off preserved, no initial snapshot/ENOTTY no invented restore; set partial/error/cancel returns acquired Restore; outer restore ENOTTY rescued, other/identity errors final; restore once without canceledctx |
| TestGenDataLinuxPromptGetch | exact explicit mask plus intr:true, unrelated bits/speeds/Cc retained; every Character mode cycle even fully buffered; no duplicate application after first failure; successful/read-error/EOF restore and identity refusal |
| TestGenDataLinuxPromptFallback | initial/apply/read/inner-restore ENOTTY; first consumed then restoreENOTTY then second consumed; restore error supersedes original; fallback only once; outer Restore runs; infrastructure ENOTTY never fallback |
| TestGenDataLinuxPromptCleanup | sourceENOTTY+Wake/close failure stops fallback; precise first teardown cause; selected non-ENOTTY primary unchanged; normalEOF/success cleanup failure refuses; no notifier/pipe spans Flush, no callbacks after return |
| TestGenDataLinuxPromptCandidates | every table above with controlled initial/refill windows; valid2/3/4-byte splits, illegal leaders/overlong/surrogate/range, truncated EOF, non-EOF failure; exact unread suffix, no hidden Peek refill |
| TestGenDataLinuxPromptEditing | actual ui editing: Unicode codepoint deletion, CtrlU, literal controls, CRLF retained suffix, two ESC discards including invalid/truncated/EOF/CtrlC candidates; no eager candidate rejection |
| TestGenDataLinuxPromptCancel | cancel at callback entry, during set/Poll, between bytes, failed Wake, during read/restore; final callback success with canceledctx versus another-required-byte failure; inner/outer precedence, joined owned work |
| TestGenDataLinuxPromptComposition | actual confirmation -> Basic -> username/password/visible+protected challenge on one retained buffer; prove finite read-ahead not stranded, no second reader/reset; real prompt+released provider/G2C refusal order and successful synthetic auth flow |
| Auth/G1 boundary checks | Ask sentinel/error identity separately from safe AuthenticationError/context; no request after initial prompt refusal; no later inventory/files after auth/challenge refusal; scripted success uses actual G1 fixed files/formatter and source All partial effects, no filesystem framework |

Composition must name exact reviewed dependency commits in the implementation packet. For G2C, NewClient uses actual NewVPSAdminWithBindings and safe scripted HTTP responses/clock; it does not clone authentication or transport. A username or password failure reaches zero HTTP callbacks; challenge failure may follow already reached discovery/auth requests and forbids the next challenge submission/inventory/files. Provider redaction chooses ctx.Err even if Ask's selected error was a restore error; this is tested as an existing layer, not silently changed. No tests print supplied answers in names/failure formatting.

Finite quick selectors: GP-WAIT's new TestInputWaitLinux groups plus ALL existing TestBasicLinux groups; GP-LINUX's TestGenDataLinuxPrompt groups plus unchanged TestGenDataPrompt groups and affected private G2C composition groups. List the actual selected names in receipts so zero tests cannot count as success. Format only owned Go files; affected vet/static checks and required ordinary hooks use the declared environment, unchanged locks/default compiler/CGO/vendor. Do not invoke broad unfiltered Ruby/provider/native/module tests by implication. Each coherent commit retains exact diff/source/check/hook/history receipts. Independent all-four review assesses the shared unit and both consumers' resource/error semantics, then the prompt unit; full assembled history/G2C-H1 remains separate. No automatic review assignment arises from this planning record.

## Later native, original, package and public gates

1. After committed source review, lead separately selects finite disposable original/Ruby source comparisons with exact encoding configuration and deliberate buffer fills. Retain raw argv/CWD/status/stdout/stderr, fd/buffer ownership, synthetic inputs, byte consumption and success/error output. Original arbitrary encoding/readconv/chunking equality is expressly outside the selected route.
2. Disposable ordinary pipes/files validate original fd0 read-ahead, echoed/protected EOF distinctions, invalid-prefix/suffix traces and ENOTTY fallback. Scripted restore-ENOTTY injection exposes BOTH consumed characters and native callback order; ordinary non-TTY success alone cannot prove this failure path.
3. Owned PTY child cases validate noecho, each intr:true mask/apply/read/restore, previously echo-off saved state, CR/LF/edit/EOF/disconnect, native EINTR/readiness/HUP and notifier cancellation. Include no input arriving after cancellation and failed-Wake modeled/native limits. Observe actual terminal flags; static struct size is not ABI proof. No operator tty or borrowed descriptor destruction.
4. Prove actual supported Linux ABI/syscall behavior for declared package platforms, configured io-console termios/cfmakeraw route, Go os.File/read buffering and cancellation wake. Source inspection does not establish runtime fd0/TTY/native parity; no platform/CGO/compiler override or runtime provider acquisition follows from this design.
5. Establish actual SIGINT/foreground terminal behavior and caller status/log policy separately from literal03/private sentinel and auth redaction. Native cancellation must stop/join owned notifier before restore/close. SIGKILL/process disappearance, hostile descriptor mutation, unbounded callback and restore failure cannot guarantee restoration.
6. After exact warning API/source acceptance, exclusive imp3 composes original streams/shared reader, warning sink, inventory/settings, logs and public dispatch. Preserve current/selected maxJobs/showTrace owners and all G2C/G1 sequencing. Do not enable one gen-data leaf early merely because private Prompt passed.
7. Declared clean-shell/package/notice/installation, full actual provider/version/proxy/TLS/original and CLI exit/status/redaction checks precede public availability; mixed-version/service/full29/final history remain separately selected gates. Existing Ruby service lane stays operational. No private mocked transport or prompt test is production feasibility/readiness proof.

## Compatibility, documentation, deployment and recovery

No protocol/schema/database/persistent credential format/cache/global configuration/fleet transition is introduced by these private units. No package change, installer, public command, service behavior, default/merge/deployment or native probe is selected here. Older Ruby remains the operational entrypoint; the isolated new capabilities are reversible before public adoption. Existing source notices and licenses remain with their owners.

Named differences that later operator/maintainer prose must retain: literal labels instead of HighLine ERB evaluation; reached validUTF8/codepoint editing instead of all Ruby encodings; selected UTF8 no-readconv grouping at the unchanged Go fill boundary; saved prior noecho state and restore-after-attempt instead of restore-true/failure omission; one stable-fd0 setup instead of duplicate failure-path setup; explicit alternative raw mask rather than inferred compiled cfmakeraw; per-operation owned wake resources/cancellation timing, including Basic W-close correction; cleanup failure refusing otherwise-rescuable fallback; Go caller-context cancellation rather than Ruby arbitrary-stack Interrupt. These are distinct from Basic sizing/wrapping, live view and family width policy.

Keep concise ownership/failure comments and the owning NOTICE with source; later public prompt/encoding/cancellation/status/package documentation belongs in confctl's relevant docs, with operator recovery in its operational guidance. This tracking record is not a public support contract. Lead owns state/portal/indexing updates; architect does not mutate them.

Rollback cannot undo printed labels/LF, terminal driver echo, consumed or buffered credential bytes, issued auth tokens/requests, earlier G1 fixed-file replacements or failed termios restore. The adapter makes its acquired restore attempts, preserves earlier effects and refuses subsequent owned input on selected failure; it does not repair a terminal, revoke credentials, clear logs/memory, rerun authentication or recreate source input. Partial restore may leave modes changed. Any operational recovery is separate explicit work, not a stty/helper child or delayed cleanup hidden here.

## Source identities and notice ownership

Nominated ordinary gem root (source reads only):
`/nix/store/bynmn4awmv94frj6q2mphvmxggdpwih2-confctl-deps/lib/ruby/gems/3.4.0/gems/`.
The following regular0444 complete sources were read and hash-bound; no gem/provider program was loaded.

| Relative owner | Bytes | SHA256 |
| --- | ---: | --- |
| highline-3.1.2/lib/highline.rb | 20198 | 2111ceed021e752789f0ea5f4e730163b3fefa73318309a35f8d8b46cf3f309f |
| highline-3.1.2/lib/highline/question.rb | 23525 | 9409fb5962fa7db68595aaa98703f105096a41ebbcd8cd63c7f215b973f6c4e3 |
| highline-3.1.2/lib/highline/question_asker.rb | 4116 | ec6e6032763decc4415f2c0d9f9beaf11b4dbb18a703abc3f73167941c049f38 |
| highline-3.1.2/lib/highline/terminal.rb | 5179 | 92f994608dc26fb5ba979abb574e58729afb63c9bba2c60e6f572e3613f4145f |
| highline-3.1.2/lib/highline/terminal/io_console.rb | 857 | 97921b20d0fef5578a2090aa69e8a366f4fe9cb4efa1e277df02500376bd36b2 |
| highline-3.1.2/lib/highline/import.rb | 1452 | ab2fda9060dc467ee799ca722f6c59c00573edd26d1bf075f66affa319d1f79b |
| highline-3.1.2/lib/highline/statement.rb | 2283 | ef3a4c0a2ce0730296209c9b899c6317dfe9bef0688da2c7aab3fcf8e37d19ba |
| highline-3.1.2/lib/highline/template_renderer.rb | 1739 | 44802317a20c37eeb06f821c8e0b358c7a09645dbcb61ef1b50504a1a5bb0baa |
| highline-3.1.2/LICENSE | 343 | 8e670e1046455408f49d443b3d2d6e284273b1fd93de4d6217dd090807e4d77e |
| highline-3.1.2/highline.gemspec | 1347 | 6f44c5e5a4e20b037c698e537862e7605d70fb53120f77c5f77f0edf49c74874 |
| io-console-0.9.4/ext/io/console/console.c | 64952 | bfce487e9e249adcba54ee5f889b7fb526b69342014b39b47d33a804456985df |
| io-console-0.9.4/ext/io/console/extconf.rb | 2957 | 10602e7c5a0698e26e4a80879069ef73bcef24e4d6463681ff6c8c698dbbdd26 |
| io-console-0.9.4/COPYING | 2427 | 967586d538a28955ec2541910cf63c5ac345fcdea94bfb1f1705a1f6eb36bcbb |
| io-console-0.9.4/BSDL | 1291 | 36a9a6e7347214bbba599a412617204e65bff065dcbe5c46f5cb454c80de9eb0 |

Exact Ruby3.4.9 ordinary archive `/nix/store/h459yblgc82az0vy3brjh5wc1452f8fw-ruby-3.4.9.tar.gz`: regular0444,22456968B, SHA256 `7bb4d4f5e807cc27251d14d9d6086d182c5b25875191e44ab15b709cd7a7dd9c`. It was already acquired by the parent under the prior fixed-source selection. This task verified the complete descriptor bytes and read only nominated/direct members in memory; no extraction, acquisition, loading or execution.

| Actual archive member | Bytes | Whole-member SHA256 |
| --- | ---: | --- |
| ruby-3.4.9/io.c | 435072 | 60eeab9d9ca2649d834065aa8fefbabab98d001e8c88f89627f864474285a92e |
| ruby-3.4.9/enc/utf_8.c | 17101 | fee81280950388d535ee1edd49c309108b43d409dd9037fa34fee4ddf23d56b3 |
| ruby-3.4.9/encoding.c | 49313 | 82bdefde91c404a808b6139367990c2f933d352886b7bc037abc3cde813ea827 |
| ruby-3.4.9/include/ruby/internal/encoding/encoding.h | 36768 | fa701126c2ada0bc2de8f75fea024e8af0d0d579aeb5b9e6c2f905b771f6d537 |
| ruby-3.4.9/LEGAL | 43176 | a2021e52d5d6adf7e3f45aab9d2b860ce03cdf6153776853e11d5668193eecfd |
| ruby-3.4.9/COPYING | 2427 | 967586d538a28955ec2541910cf63c5ac345fcdea94bfb1f1705a1f6eb36bcbb |
| ruby-3.4.9/BSDL | 1291 | 36a9a6e7347214bbba599a412617204e65bff065dcbe5c46f5cb454c80de9eb0 |

Archive full-byte identities do not mean an unrelated whole Ruby backend census: interpretation was limited to io_getc4728-4832, rb_io_getc5016-5027, direct buffer/input-encoding/read helpers, rb_enc_precise_mbclen and direct UTF8 classification, plus applicable license owners. The ordinary io-console source/extconf prove the conditional configuration branches, not which compiled branch runs. Ruby io.c's read conversion/scheduler/timeout/platform variants are explicitly outside this bounded route.

The new `gendata_prompt_linux.NOTICE` must accompany GP-LINUX's implementation, not be written by this design task. Attribute io-console0.9.4 `set_noecho/set_rawmode/ttymode/console_getch` and Ruby3.4.9 `io_getc` semantics with exact origin/version and named modifications. Select the actual **2-clause BSDL option** from io-console/Ruby COPYING, retain complete BSDL copyright/conditions/disclaimer verbatim, including Yukihiro Matsumoto1993-2013 and io.c's original1993-2007 Yukihiro,2000 Network Applied Communication Laboratory, Inc., and2000 Information-technology Promotion Agency, Japan notices. For the source-derived candidate logic, include the complete enc/utf_8.c K.Kosako2002-2007 notice/conditions/disclaimer and the applicable LEGAL Onigmo K.Kosako2002-2009/K.Takata2011-2014 notice/conditions/disclaimer. Use standard-library UTF8 classification rather than copying the tables; retain those source acknowledgements and assess any further copied content. No claim that all Ruby files share one license.

Existing `internal/ui/gendata_prompt.NOTICE` remains byte-exact: HighLine's **Ruby-license option**, James Edward Gray II/Greg Brown and Gray Productions copyrights, complete referenced terms. Do not relabel it MIT or import GPL2-only terms. HaveAPI's existing MIT attribution remains with provider; no provider implementation is copied here. Basic reuse remains in the same confctl source project. The surrounding confctl GPL license is unchanged. Package notice installation/availability is a later explicit gate, not a source-comment assertion.

## Release boundary

Only this absent tracking file is authored. Preserve all original designs/receipts/Expected/fixtures/normalizers/application/source/package/state/plan/portal/other-owner roots. No current WIP, held I2/I3/79393, runtime/provider/process/TTY/network/clock/signal/test/build/source mutation, commit, registration or lifecycle action. Session remains open.

Author identity is retained architect0 thread `01a12199-9e12-7fb2-9ffa-9bfff18c2b53`, native turn `01a13a78-c917-7a53-93b8-0be48c8ae8d3`, saved/live/native GPT-6 Astra/xhigh/design/workspace_write, approval never, no override/fallback/delegation. Both DEV_SESSION identity variables were absent. Lead separately reported an initial roster delivery query failure with its original reason unavailable, then distinct exact roster resolution0; this task does not reconstruct that missing reason or convert the failure into a success. The continuation's workspace-root `dev-session current` returned1, "error: no current dev session found"; this failed lookup is retained. The orchestration mistakenly proceeded to the assigned assignment/policy text read after that failure, with no write/source/native action. Substantive access stopped; the same command from the thread-bound session directory returned0 and exact slug, resolving identity without an override. Do not rewrite that failure as a successful root lookup.

The finite initial baseline contains178 existing controls with whole bytes/SHA/mode/inode/native-integer mtime_ns; state.md is deliberately excluded as concurrent lead-owned. Mid-task all178 matched and target remained absent. A separate final guidance comparison observed concurrent lifecycle.md and verification.md additions routing queued-work/reservation operations to coordination guidance; the complete changed procedures were reread. No such queue/lifecycle/package/merge/deploy operation is selected here. This observation is outside the178 tracking-control equality scope; no guidance was restored or edited. Final baseline/input guards and exclusive creation/readback results are reported separately with exact scopes; no general all-state/ref/worktree claim. Python parses saved JSON integer metadata directly; a JS-number projection is not timestamp equality evidence. New lead dispositions are additional input guards, not retroactively baseline members.

The writer must be a single compact complete literal submission: verify ancestors/absence including dangling symlink; create O_EXCL|O_NOFOLLOW, mode0644; write whole bytes, compare complete descriptor readback and mode, then independent complete literal/hash/readback. Large control baselines stay in separate read-only invocations. A refusal preserves the actual process/transport distinction and stops further attempts pending lead selection. No helper/evidence/temp source output or artifact-writer retry. The earlier live-terminal os7 refusal/size correction and successful distinct writer remain frozen historical records, not this task's result.

Lead reads the complete release, records acceptance and selects an exact separate implementation assignment. No implementation/native/public operation is authorized by describing these checks.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
