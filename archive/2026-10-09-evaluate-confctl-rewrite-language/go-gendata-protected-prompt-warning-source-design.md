# Gen-data protected prompt and synchronous warning prerequisites

This design makes two private prerequisites separately implementable: the
finite gen-data prompt state machine, and immediate warning-I/O failure
propagation through the existing HaveAPI provider. It enables no command,
implements no native terminal binding and changes no assigned G2C files.
The lead accepted the bounded encoding, callback/cleanup and warning choices
below before this release. Application assignment follows full lead reading
of this complete brief; this document itself authorizes no execution.

The accepted [G2C brief](go-gendata-core-source-design.md) remains exact:
47177 bytes, SHA256
ea6793bcf864ac4d24aa107f0964cf65ffde13275784edf0340cdc0434e40af2.
Its [acceptance](evidence/go-gendata-core-source-design-acceptance-v1.json)
and four-new-file/two-commit implementation assignment are unchanged.
Imp2's root/WIP is not an input. Imp3 retains existing main Engine, CLI,
Process, logger, native descriptor, registry and public composition ownership.
All three gen-data leaves stay unavailable until their separate public gates.

## Inputs, observed source and scope

Canonical immutable confctl input is
65e964ae0fb55a2c12cffeba5b65ad201fd15686, tree
1d5d9d1a6b862b5b1312de0118c97b6c95ca72bd, sole parent
1bf325466713bfcc8614ba900339c31fb711625a, read through repos/confctl.git.
The existing provider, auth, description, Generator/file and original GenData/
Command/App owners are inputs. No current worktree/index bytes are inspected.
Reviewed C-P e3a79bf and the complete
[Basic adapter design](go-pager-basic-adapter-design.md) with its
[acceptance](evidence/go-pager-basic-design-acceptance-v1.json) are read-only
context for borrowed original fd0/shared input obligations. They do not supply
a completed reusable native prompt reader.

Actual nominated ordinary gem root:

    /nix/store/bynmn4awmv94frj6q2mphvmxggdpwih2-confctl-deps/lib/ruby/gems/3.4.0/gems/

Read HighLine3.1.2's ask/question/terminal/import/statement/template owners,
HaveAPI0.29.8 Communicator, the selected io-console0.9.4 getch/termios route,
extconf and actual notices. No gem load, Ruby/provider invocation, probe,
acquisition, native descriptor operation or check occurred. io-console bytes
match the ordinary source identity nominated by Basic; this is source
evidence, not evidence of the built extension's configured branch.

The new prompt deliberately omits all general HighLine facilities not used by
GenData: menus, completion, validators, defaults, confirmation, readline,
masking characters, limits, wrapping, paging, color, ERB and backend selection.
Auth/description validation, stripping, version comparison, expiry, HTTP,
inventory, Nix formatting and fixed-file replacement retain their existing
owners. No new input framework, process runner, global signal worker, logger,
scrubber, filesystem abstraction, credential store or dependency is selected.

## Exact source units, ownership and ordinary commit split

| Unit | Exact owned paths | Base/dependency and limits |
| --- | --- | --- |
| G2-PROMPT-P | NEW internal/ui/gendata_prompt.go, gendata_prompt_test.go, gendata_prompt.NOTICE | Isolated source assignment against immutable65e with any exact reviewed C-P dependency recorded by lead. Uses only standard-library types; no existing ui/helper edits or native implementation. |
| G2-WARNING-P | NEW internal/gendata/warning.go, warning_test.go; MODIFY only internal/gendata/vpsadmin.go and description.go | AFTER the exact reviewed G2C provider-binding/core handoff. One coherent owner commit; existing-field addition and reached warning branch are the only old-source changes. |
| Later G2-PROMPT-LINUX / public composition | Prospective new internal/core/gendata_prompt_linux.go, gendata_prompt_linux_test.go and narrow exclusive shared-input binding; any unsupported-platform owner explicitly assigned then | Imp3 or lead's explicit later exclusive handoff. No implementation in either private unit; no speculative import of active C-PROCESS bytes. |

Commit the prompt capability and warning capability separately, with their own
base, diff, source/check/hook/history receipts. They may be reviewed separately;
the warning commit may not precede or modify the frozen G2C assignment.
G2C's internal/gendata/bindings.go/tests and internal/core/gendata.go/tests
remain byte/mode exact in this warning unit. All other existing files,
including auth.go, G1, formatters, Engine/CLI/Process and ordinary constructor bodies,
remain exact except the two explicitly nominated warning edits.

No public adapter, package, generated docs, registry flag or command dispatch
belongs in these commits. Later source assignment must bind actual immutable
dependency heads and verify new-path absence; this design does not create a
branch/worktree or transfer another owner's files. Notices belong with derived
source, not in an unrelated package-wide terminal bundle.

## Original reached prompt sequence

GenData constructs/memoizes one VpsFree::Client before asking:

- "User name: " with default=nil and ordinary echo.
- "Password: " with default=nil and echo=false.
- Each reached challenge in descriptor order: label-or-name plus ": ", with
  echo equal to the negation of protected.

HighLine.import uses its default instance with the original $stdin/$stdout.
One IO object retains buffering between questions. HighLine defaults have
track_eof=true, no limit/default/readline/overwrite, whitespace=:strip, no
wrap/page and zero indentation. QuestionAsker shows the question before reading.
HighLine.say renders the template, prints a statement ending in space/tab
rather than adding LF, then flushes. Every actual GenData label ends in ": "
or the initial literal trailing space, so that is the only required prompt
print branch.

Original Statement creates ERB with trim_mode "%" and evaluates it in a
TemplateRenderer binding. The already accepted production narrowing writes
literal supplied label bytes, with no ERB/interpreter, token rejection,
encoding prevalidation, ANSI/control stripping or replacement. A harmless
"<%= 1 + 1 %>: " remains that text; percent-line labels are not evaluated.
This is an intentional difference, not old prompt-byte parity. Label bytes
are not credentials, but an untrusted descriptor can still contain controls;
this decision does not promise a sanitized terminal.

Echoed input uses eof? before gets. Exhausted input raises EOFError; a
nonempty final unterminated line is returned. Bare CR does not terminate gets.
HighLine does not print a second newline after ordinary echoed input.
Terminal echo, if present, is a native device effect, not an output copy made
by the Go prompt.

Protected input enters raw_no_echo_mode_exec, whose outer ensure calls
restore_mode even when entry fails. IOConsole entry sets input.echo=false;
restore sets true; both rescue ENOTTY. Each Character calls
input.getch(intr:true), rescuing ENOTTY around that entire operation and then
calling the SAME input.getc. Each getch saves/applies/reads/restores modes.
This is per-character handling, not one whole-line raw interval.

The protected line loop handles the following exact source cases:

| Character result | Source action before next iteration |
| --- | --- |
| U+0003 | Raise Interrupt; no loop flush or success newline |
| nil | Normal end with accumulated line, including empty |
| LF or CR | Normal end; consumes only this terminator |
| BS or DEL | Remove last character if present; no visible erase when echo=false |
| Ctrl-U | Clear accumulated line; no visible erase |
| ESC | Read and discard exactly TWO more Character results; no escape parser |
| Other | Append character; no character output when echo=false |

After every NONBREAKING iteration, including empty backspace, Ctrl-U and ESC,
output.flush runs once. ESC's two discards do not each flush. Their nil results
are ignored; an actual error stops the operation. After normal end only:
outer restoration, then say("\n"), meaning one LF write and flush, then answer
formatting. A read, inner restore, loop flush or outer restore failure prevents
that success newline. No cursor clear/show/repair output is added.

The provider already owns the source strip set (space, tab, LF, VT, FF, CR,
NUL). The new prompt returns successful raw answer content and never strips it
again. It performs editing only on the protected branch. A whitespace-only
answer is successful input; later auth coercion/validation belongs to auth.go.

## Private prompt API and borrowed resource contract

Use these names and signatures in package ui:

~~~go
type GenDataProtectedInput struct {
    Character func(context.Context) (string, error)
    Restore   func() error
}

type GenDataPromptIO struct {
    Writer         io.Writer
    Flush          func() error
    Line           func(context.Context) (string, error)
    BeginProtected func(context.Context) (GenDataProtectedInput, error)
}

type GenDataPrompt struct { /* private copied GenDataPromptIO */ }

func NewGenDataPrompt(ops GenDataPromptIO) *GenDataPrompt
func (p *GenDataPrompt) Ask(
    ctx context.Context, label string, protected bool,
) (string, error)

var ErrGenDataPromptInterrupted = errors.New("authentication input interrupted")
var ErrGenDataPromptEncoding = errors.New("authentication input is not valid UTF-8")
~~~

Ask is directly assignable to gendata.Prompt, without importing gendata into ui
or implementing auth there. The constructor copies callbacks only: it does
not validate labels, access streams/terminal/context, invoke callbacks or
spawn work. A non-nil context, stable borrowed resources and sequential calls
are caller preconditions. No concurrent Ask or concurrent raw-fd reader is
supported. The object has no Close and owns no long-lived goroutine or fd.

Writer is borrowed original stdout later. A prompt performs exactly one
Writer.Write of the supplied full label bytes, then Flush, before Line or
BeginProtected. No suffix, LF, formatting or interpretation is applied to a
label. This API is the finite GenData prompt sink, not a generic HighLine.say
replacement for arbitrary callers. The actual provider always supplies its
complete trailing-space label; tests can still prove raw malformed/token-like
label bytes reach Writer unchanged.

Use one Write per semantic prompt/newline operation. Return an explicit
writer error unchanged; when err=nil and n differs from requested length,
return io.ErrShortWrite. Do not retry the unwritten suffix. Already written
bytes remain. This is a callback-level write contract, not a claim about the
number of Ruby/kernel syscalls. Flush is an explicit error-returning callback
and is never replaced by Sync/fsync. A later unbuffered os.File writer can use
a no-op userspace Flush, but actual stream/flush ownership must be recorded.

Missing Writer fails before any output/input. Missing Flush fails when reached,
after successful label output. Missing Line or BeginProtected fails only at
its reached branch after label/flush; do not reject an unused branch eagerly.
Missing Character after a successful Begin is an explicit binding failure,
with any acquired Restore still called. Fixed diagnostics contain only the
missing operation, never label/input/credential bytes.

BeginProtected returns both its acquired capabilities and error. If Restore
is non-nil, Ask owns exactly one call on every path, including a partial Begin
failure. Restore takes no context: canceled invocation state must not skip
restoration. A nil Restore means no snapshot/resource was acquired; it is a
valid non-TTY binding result with Character, not permission to invent
echo=true. A callback that acquired state must return its Restore even when
entry/set fails. Character/Restore cannot escape into another goroutine.

The private owner allocates only current answer/state. Input buffering remains
with the single injected input owner. It neither creates nor closes a
bufio.Reader, duplicates fd0, changes nonblocking flags, opens /dev/tty,
installs signals nor passes stdin to a child. There is no secret transcript
or tracing hook in this API.

## Line and Character result representations

These representations are explicit so EOF cannot silently turn a failed
echoed question into a successful empty answer.

Line follows a single LF-delimited read, with its unconsumed suffix retained
by the same owner for later calls:

- A nonempty string ending at its first LF, with nil error, is one complete
  line, including LF. "\n" is a successful empty logical answer.
- A nonempty string with no LF and io.EOF is the final unterminated line.
  Ask admits its UTF-8 and returns that content with nil error.
- Empty string and io.EOF is exhausted echoed input: Ask returns io.EOF,
  never ("", nil), and adds no newline.
- Any non-EOF error is returned unchanged and no answer is accepted, even if
  the callback reports consumed partial bytes. Those bytes are not put back.
- A callback returning empty/nil, multiple LF-separated lines, an unterminated
  string with nil error, or data containing LF with io.EOF violates this finite
  binding contract. Return a fixed internal binding error; do not fabricate a
  line, scan ahead, repair the stream or include its contents in the error.

Use errors.Is(err, io.EOF) for EOF classification. The Line adapter itself
owns reading through a delimiter or actual exhaustion; a temporary short read
is not EOF. No bufio.Scanner token limit or arbitrary answer-length cap is
introduced. A real reader that can buffer beyond LF must keep that exact
buffer available to all later Character/Line reads.

Character returns one input-character candidate and nil error, or empty plus
io.EOF. A complete ordinary candidate is exactly one UTF-8 codepoint; native
binding also has to represent invalid/truncated byte candidates without
replacement so admission can occur at the correct owner. Data plus io.EOF or
empty plus nil are binding errors, not a success terminator. A non-EOF error
wins over any returned candidate. Do not append a partial answer on error.
An input adapter that reaches a final valid character before EOF returns that
character with nil, then EOF on the following read.

At the outer protected loop, empty/io.EOF is source nil: normal empty/partial
success. At the two ESC-discard reads, empty/io.EOF is ignored and the second
discard still happens. Non-EOF errors and malformed callback result shapes
still fail; discarded byte candidates are not UTF-8-validated or interpreted
as edits/terminators/Interrupt. Native getch itself can still deliver a signal
before a byte result; that is a different reached operation.

For a reached ordinary append, require valid UTF-8 and exactly one codepoint.
Reject invalid/truncated candidates with ErrGenDataPromptEncoding. A valid
multi-codepoint candidate is a binding error, not several secretly consumed
characters. ASCII edit/control cases are compared byte-exactly before append.
Delete one codepoint, not a grapheme cluster: a combining mark can be removed
while its base remains. Preserve all other bytes/control characters, including
NUL, TAB and a literal Ctrl-D received as data. Source-native terminal handling
may affect which bytes are delivered; this private code performs no extra
terminal normalization.

For an echoed complete/final line, validate the entire raw line only when that
successful line boundary is reached. No validation on construction, labels,
future buffered suffixes or a partial line already failing with another error.
The new answer policy is valid UTF-8 only, separately accepted for this owner.
It is not the viewport/Basic policy, no rune-width policy, and not parity with
all Ruby encodings or invalid/binary input. No replacement/transcode/retry is
permitted. Earlier output/input consumption and external effects remain.

## Prompt control flow and error precedence

Ask follows this finite order:

1. Write literal label; if successful, Flush.
2. For ordinary input, call Line once, apply the representation/encoding rules,
   return raw content/error; no Begin/Restore/final newline.
3. For protected input, call BeginProtected. Retain its Restore immediately,
   even if Begin also returned an error. On a Begin error, skip Character and
   continue only to restoration.
4. If entry succeeded, run the exact editing loop above. After each
   nonbreaking successful iteration call Flush. Returned read/flush errors,
   invalid appended input and literal Ctrl-C stop the loop immediately.
5. Call the acquired Restore exactly once. Its non-nil error supersedes any
   earlier result/error, matching the source outer ensure precedence.
   Otherwise retain the exact earlier error. Do not replace it with ctx.Err,
   aggregate unrelated errors, retry cleanup or print a diagnostic.
6. Only if the loop ended normally AND Restore succeeded (or none was acquired),
   write exactly LF and Flush. A newline write failure prevents its Flush;
   a final Flush failure returns after the LF already written. No answer is
   accepted on these failures. On success return accumulated raw content.

Prompt code has no eager or trailing context checks. It forwards ctx only to
Line, BeginProtected and Character. Writer/Flush/Restore have no cancellation
argument. A callback success on an already-canceled context remains success;
a returned callback cancellation error is a failure. If the last Character
returns normal CR/LF/EOF while context is canceled, restoration/newline/flush
still follow unless a reached callback fails. This preserves accepted
callback-access timing instead of inventing a universal cancellation rule.

| Failure/event | Returned Ask result and remaining operations |
| --- | --- |
| Label write/short write | Exact error; no Flush/input/restore |
| Initial Flush | Exact error; no input/restore |
| Echoed exhausted EOF/read/encoding | Error; no final LF or terminal call |
| Begin failure without capability | Begin error; no Character/newline/repair |
| Begin failure with Restore | Restore once; restore error wins, otherwise Begin error |
| Protected read/edit encoding/Interrupt/iteration Flush | Restore once if acquired; restore error wins; no success LF |
| Normal protected CR/LF/EOF | Restore once, LF write, Flush, raw answer |
| Restore failure after normal input | Restore error; no LF, no accepted answer |
| Final LF write/Flush | Reached error after restoration; preserve all prior bytes |
| Successful callback on canceled ctx | No synthetic error from Ask |

Native inner getch restoration is inside Character's result; outer restoration
remains Begin's capability. Ask does not suppress an already reported inner
restore error. Production must keep their ordering distinguishable in safe
test traces without recording answer contents.

Existing auth.answer remains unchanged: on ANY prompt error, if ctx.Err is
non-nil it chooses that context cause; otherwise it returns fixed
"authentication prompt failed", then Authenticate wraps AuthenticationError.
Thus Ask's exact restore/read/Interrupt error identity is not the public auth
diagnostic. The caller must not unwrap/dump an arbitrary native cause to recover
detail or latch an out-of-band error. Test Ask's precedence and provider's
existing redaction as separate boundaries. Native interruption/status/log
presentation remains a later exclusive public gate; private sentinel identity
does not establish Ruby Interrupt/GLI exit parity.

## Native Linux binding required later

This is a concrete later owner plan, not part of the private source unit.
The released C-P API injects BasicIO.Key; it does not implement a shared
original-input buffer or a protected prompt. Existing core's boolean
commitStdoutTTY collapses ioctl failures and is insufficient for distinguishing
ENOTTY from other prompt errors. Process-group/tty relay helpers for Git are
not suitable prompt readers and must not be reused as a controlling-terminal
handoff.

Later core must provide ONE invocation-owned original stdin/fd0 byte owner,
with retained buffer/cursor and original stdout. Confirmation, Basic and
gen-data bindings, where reached in the same invocation, must share it or use
an explicitly reviewed exact no-read-ahead path. No second temporary
bufio.Reader may strand bytes before password/challenge input. Basic's size,
width, encoding, raw mask and no-ENOTTY-fallback policies do not transfer.

Line supplies the specified LF/EOF result from that shared owner. Protected
entry snapshots the original fd's termios, then clears the source noecho set:
ECHO, ECHOE, ECHOK and ECHONL. Preserve every other bit. Saved prior-state
restoration replaces source's unconditional echo=true; that accepted correction
can leave an originally non-echoing terminal non-echoing. Once a snapshot was
acquired, arrange its restoration after every reached set attempt, including
set failure, because a failing application cannot certify that nothing changed.
This is the named cleanup improvement for both outer noecho entry and each
inner raw-mode attempt. Without a snapshot, do not invent a
restore. ENOTTY remains source-specific; other errors are visible.

Each Character must preserve reached getch(intr:true) mode operations even
when a byte is already buffered. The source termios path does:

- Save current mode, apply set_rawmode, read one character through that same
  IO object's buffer, then restore saved mode.
- HAVE_CFMAKERAW calls cfmakeraw and also clears ECHOE/ECHOK. The explicit
  alternative termios mask clears
  IGNBRK|BRKINT|IGNPAR|PARMRK|INPCK|ISTRIP|INLCR|IGNCR|ICRNL|IXON|IXOFF|IXANY|IMAXBEL;
  clears OPOST; clears ECHO|ECHOE|ECHOK|ECHONL|ICANON|ISIG|IEXTEN|XCASE;
  clears CSIZE|PARENB and sets CS8; VMIN=1, VTIME=0.
- intr:true then sets BRKINT, ISIG and OPOST, with VMIN=1, VTIME=0.
  Do not copy Basic's ISIG-cleared mask or make a whole-line raw interval.
  An actual terminal Ctrl-C may become a signal, unlike literal U+0003 on
  a redirected stream. Preserve ordinary inherited signal owner rather than
  installing another global handler.
- Source termios setattr uses TCSANOW and retries EINTR. No input-discarding
  TCSETSF, raw terminal timeout or fsync is selected.

The selected extconf checks termios and cfmakeraw; configured headers/native
branch were not established. The prompt does NOT choose one branch by silently
inheriting Basic's accepted explicit mask. Before production binding is accepted,
bind the actual supported configured route or return its exact missing
prerequisite for a finite disposition. No compiler/CGO/libc override or backend
acquisition is implied.

IOConsole rescues ENOTTY around the WHOLE getch. If a character was consumed
and inner restoration then fails with ENOTTY, Ruby calls getc and can consume
a SECOND character, returning that instead. Private Character models the
whole callback result only. Later native tests must expose both consumed
characters and the restoration/fallback order. Initial ioctl ENOTTY is not the
only route. An upfront isTTY branch or Basic's no-fallback behavior is wrong.
Other inner restore errors supersede read errors/success as console.c does.
Outer source restore also rescues ENOTTY; the saved-state correction preserves
that classification only for reached operations, with no invented
echo=true action after a missing initial snapshot.

For the ordinary stable fd0 object the same input fd is used throughout.
Caller must prevent concurrent close/replacement/read or foreground-terminal
ownership changes during Ask. Source checks descriptor identity before
restoration; later Go binding must not apply saved state to a replacement fd.
This is not a sandbox against hostile descriptor reuse, a process-group switch
or a claim of restoration after SIGKILL/process disappearance. Partial set/
restore failure remains visible and may leave terminal state changed. No
automatic stty/repair child or second terminal is selected.

The shared exclusive input owner needs finite cancellation of blocking reads,
not a goroutine left blocked on borrowed stdin. Reuse the later reviewed
Linux poll/owned wake-pipe primitive where actually available; no public
generic terminal API is needed. Buffered input is consumed before raw byte
read, but after reached mode application. Poll/check the original fd for
readable/hangup/error, handle remaining bytes before EOF, and keep pending
UTF-8/input suffixes in the one owner. Do not set O_NONBLOCK on borrowed/shared
descriptors, use timeout polling, allocate a second stdin reader or close stdin
to wake it.

A private wake/notifier may be owned by one actual pending input operation.
Every successful acquisition must have its own stop/join/close path; stop/join
the notifier before closing its wake endpoints, return only after owned work
has ended, and retain earlier primary/error precedence at the prompt boundary.
Context observation/resource allocation can differ from Ruby's blocking getc;
this is an explicitly named later native timing/resource gate, not private
source proof. No signal-to-context policy, wake infrastructure error precedence
beyond the callback contract, or configured syscall ABI is implemented here.
Later source review must bind those details to the existing exclusive owner
before actual descriptor/PTY selections.

## Warning API: immediate errors at the existing version boundary

HaveAPI0.29.8 Communicator#description_for parses the response, compares protocol
versions, raises on absent/incompatible major, and calls Kernel.warn on a
different same-major version immediately before returning ret[:response].
A failing warning operation therefore prevents description return and later
auth/resource/cache progress. No delayed error latch can reproduce that
boundary.

Existing65e descriptionVersion already owns the supported comparison and safe
fixed warning string. Its void optional p.warn cannot propagate a synchronous
writer failure. Do not duplicate version parsing or change auth/request/cache
logic to work around that type.

Add the following in package gendata, only after reviewed G2C handoff:

~~~go
func NewVPSAdminWithWarning(
    prompt Prompt, warn func(string) error,
) (*VPSAdmin, error)

func NewVPSAdminWithWarningBindings(
    prompt Prompt,
    warn func(string) error,
    do func(*http.Request) (*http.Response, error),
    now func() time.Time,
) (*VPSAdmin, error)

func WarningTo(w io.Writer) func(string) error

type WarningError struct { cause error }
func (e *WarningError) Error() string
func (e *WarningError) Unwrap() error
~~~

Add only warnError func(string) error to VPSAdmin's existing fields.
NewVPSAdminWithWarning first rejects nil warn with a fixed
"vpsAdmin warning binding is unavailable" error and nil provider. Otherwise
call unchanged NewVPSAdmin(prompt, nil), set only warnError, return provider.
No callback, network, prompt or clock is reached in construction.

NewVPSAdminWithWarningBindings checks nil warn first; then calls the exact
reviewed NewVPSAdminWithBindings(prompt, nil, do, now). That constructor retains
its nil-do then nil-now validation and fixed production origin/request budget.
Set only warnError on successful construction. Nil warning wins over missing
transport/clock in this NEW constructor; the old constructor's behavior and
validation order remain unchanged. Do not clone HTTP/auth construction, add
origin/budget configuration, change globals or mutate a provider already in use.

At the exact existing different-same-major branch of descriptionVersion:

1. If warnError is non-nil, call it once with the unchanged fixed message.
   On error return a new WarningError immediately. On success continue
   description processing; never call legacy warn too.
2. Otherwise preserve the existing optional void warn call once, or no call
   if nil. This is legacy private/capture mode, not production write evidence.

Keep the safe literal message exactly:

    The client uses protocol v2.0 while the API server uses a different same-major version

No API-supplied version, URL, response, auth descriptor or callback error text
is interpolated. Error-returning and legacy modes are mutually exclusive by
normal construction; even a same-package synthetic value with both fields set
must select only warnError. Exact2.0 emits neither; invalid/missing/other-major
protocol refuses before either. Source repeated reached descriptions can warn
again; no once-per-invocation suppression or warning cache.

WarningError.Error returns exactly "HaveAPI protocol warning output failed".
Unwrap returns the original writer/sink cause so trusted owner tests can use
errors.Is/As. Error never formats that cause. Authenticate's existing
AuthenticationError remains outermost for auth-discovery failures, producing
"authentication failed: HaveAPI protocol warning output failed". Resource
discovery outside Authenticate returns WarningError directly through the
existing caller chain. No ctx.Err replacement at this new boundary: a sink
sentinel remains the cause even when context is canceled concurrently.

WarningTo constructs a borrowed closure with no immediate I/O. On invocation,
write message plus exactly one LF through a single w.Write call. The provider
supplies only the fixed message above; the helper adds no log prefix/color or
second version check. An explicit Write error wins; short nil returns
io.ErrShortWrite, full nil succeeds. No retry, suffix write, buffer, explicit
Flush, fsync, panic bridge, deferred latch or context check. A nil writer
returns fixed "warning output is unavailable" when reached; do not silently
skip. Required error-mode sink validation does not mean constructor-time
warning output or availability probing.

Later production binds this closure to unbuffered original stderr. A buffered
writer that reports success before a later flush failure would not meet the
synchronous production contract. That writer is neither closed nor replaced.
A broken stderr can leave partial warning bytes and still fail immediately.
How the exclusive CLI renders an error when stderr itself failed is a later
finite presentation/status gate; no stdout fallback or swallowed error is
selected here.

The existing discover sequence already checks descriptionVersion before
rawObject(response) and before returning/cache assignment. Preserve it exactly.
An auth-discovery warning failure occurs after both initial prompts and OPTIONS,
before authDescription/user/password/token state assignment and token request.
An authenticated resource-discovery failure leaves prior successful auth/token
state, but resources remains nil and no selected resource action is dispatched.
The request's deferred response-body Close has already been attempted before
it returns the parsed envelope to discover and reaches the warning. Body-close
behavior remains existing request ownership, including ignored Close errors;
do not create a competing close/cleanup policy.

For All with no container resource calls, successful empty containers can be
written/renamed before network's first resource description warning fails.
The completed first file remains. Existing Generator and core own that effect;
warning code neither touches files nor compensates/retries auth/generation.

## Composition and confidentiality

The prompt and warning owners compose without changes to frozen G2C:
a later factory passed to genDataBindings.NewClient can close over an explicit
error-returning warning sink and construct WithWarning/WithWarningBindings.
Its signature still receives the legacy void argument because G2C is unchanged;
the selected factory must document that it uses its captured error sink and
does not invoke/pretend to forward that void sink. Production should supply
nil legacy Warn for this route. No side channel carries a delayed write error.
The later exclusive adapter owns this construction and actual original streams.

Auth answers, password, challenge values, credentials/token and raw transport
or sink errors remain invocation memory only. No env credentials, shell/child
arguments, history, config/persistent cache, transcript log or provider object
dump. The prompt takes no logging callback. All tests use unmistakably synthetic
tokens/answers; failures print case IDs and phase names, not body/answer contents.
Successful data projection remains free of credentials by the existing owner.

Literal descriptor labels go to the requested interactive stdout, but are not
newly copied into logs, error text or receipts. Public diagnostics render only
the safe outer Error string. WarningError.Unwrap is for trusted inspection;
never JSON/reflect/debug dump or print its raw writer cause. Prompt error
redaction remains auth.answer's policy, including context selection on returned
errors. No claim of forensic zeroization of Go strings, request bytes, closures
or errors is made.

No eager context check is added to core/provider construction or prompting.
A canceled callback error stops subsequent auth/inventory/files; callback
success on canceled ctx follows existing later request checks. Empty inventory
or already-completed G1 projection can still reach fixed-file effects under
the accepted source policy. Native protected-input success does not certify
warning propagation, and warning unit tests do not certify secret-safe public
logger/CLI ownership.

## Meaningful finite quick source tests

All tests below are future selections after separate source assignment.
No check has been executed for this planning record. Use real new prompt and
warning owners plus actual released provider/auth/G1 where applicable.
Injected callbacks are finite, synchronous or channel-controlled; no sleeps,
children, listeners, network, runtime provider, native fd/TTY/ioctl or signals.
A scripted transport must fail on any unexpected request, never delegate it.

### Prompt-owned tests in gendata_prompt_test.go

Use a recording memory Writer, explicit Flush counter/sentinels, finite
Line/Begin/Character scripts and Restore counter. Do not build a shared
terminal mock framework. A small script vocabulary local to this test file
suffices.

| Test group | Finite obligations |
| --- | --- |
| TestGenDataPromptConstruction | No callback/access; copied invocation bindings; no terminal requirement on echoed-only path; no output/input ownership transfer |
| TestGenDataPromptLabels | Initial labels and ordinary/protected challenge labels exact; harmless ERB-like/percent-line, ANSI, LF/control and invalid-byte labels passed unchanged; Write before Flush before input; no strip/eval/log |
| TestGenDataPromptLine | LF, blank LF, CRLF retained raw, bare CR plus final EOF, multibyte final line; empty EOF fails; partial non-EOF read error; all malformed callback-result cases; suffix remains for next question |
| TestGenDataPromptEditing | ASCII and non-ASCII append, combining-codepoint delete, BS/DEL on empty, Ctrl-U, NUL/TAB/Ctrl-D as data, CR versus LF termination, CRLF leaves LF; exact no-echo output and per-iteration Flush |
| TestGenDataPromptEscape | Exactly two discards; letters/edits/CR/LF/Ctrl-C/invalid candidates ignored; nil EOF in first/second discard still consumes both operations; non-EOF error stops before remaining work |
| TestGenDataPromptProtectedEOF | Immediate EOF produces restore then LF/Flush and empty success; accumulated EOF partial success; no treating empty echoed EOF as this branch |
| TestGenDataPromptEncoding | Echoed invalid/truncated UTF-8 fails only at line boundary; protected invalid appended candidate stops before loop Flush; invalid discarded bytes stay unvalidated; no replacement or future-buffer validation |
| TestGenDataPromptOutputFailures | Initial Write partial/error/short nil; initial Flush; each edit/append/ESC Flush; final LF Write/Flush; exact retained bytes and unreached calls |
| TestGenDataPromptRestore | Begin error before snapshot; partial Begin with Restore; missing Character after acquisition; normal/error/interrupt restore exactly once; read+restore and Begin+restore precedence; no newline on exceptions |
| TestGenDataPromptCancellation | Reached callback context sentinel versus successful callback on canceled ctx; cancel before first call still writes label/flush before callback; successful final EOF/terminator with canceled ctx still restores/newlines; no extra ctx override |
| TestGenDataPromptBorrowedInput | One finite shared byte queue for username/password/two challenges; earlier Line read-ahead remains visible to Character; no stream Close; no unrelated reader/goroutine |

Encoding tests assert fixed safe errors without formatting raw failed input.
Literal Ctrl-C tests require ErrGenDataPromptInterrupted at Ask after restore,
with no LF; they are not tests of an actual signal. Direct tests prove
Restore precedence without pretending the outer provider exposes that raw cause.
The private unit's lack of native workers is checked structurally; finite
callbacks must all return before Ask does.

### Warning-owned tests in warning_test.go

Reuse the real provider and exact G2C bindings constructor. Same-package tests
can inspect private state without new exports or origin options.

- TestVPSAdminWarningConstruction: required nil sink; nil do/now ordering in
  the new bound constructor; no sink/prompt/Do/Now callback at construction;
  fixed origin and60s request budget; fresh state; old constructor/optional
  void behavior and G2C constructor untouched.
- TestVPSAdminWarningVersion: exact2.0, different same-major including unusual
  accepted textual suffixes, missing/nonstring/other major; safe message exact;
  only one selected sink; both fields seeded still choose error mode; nil old
  sink continues; repeated actual description calls preserve multiplicity.
- TestVPSAdminWarningImmediateBoundary: actual Authenticate with scripted
  username/password and OPTIONS, error sink, no token dispatch/state install;
  resource discovery after successful auth, warning failure with resources
  still nil and no Show/List dispatch; body Close precedes the warning callback. Put malformed response-object content
  behind the same-major warning and prove the warning error wins before that
  later validation. Version match instead reaches the existing validation.
- TestVPSAdminWarningErrors: sentinel preserved by errors.Is through WarningError
  and through AuthenticationError; only safe fixed Error strings visible even
  when cause contains a synthetic secret marker; no context replacement when
  callback cancels and errors; success after cancellation follows existing
  next reached provider/request checks.
- TestWarningTo: exact fixed message+LF, one call, no Flush/Close, nil writer,
  short/zero nil result, partial/full explicit error, full success; prior bytes
  retained, no retry. Construction is inert.
- TestVPSAdminWarningPromptComposition: use actual ui.GenDataPrompt.Ask as the
  provider callback with memory/scripted bindings; user/password/ordered
  protected and unprotected challenges, exactly one provider strip, prompt
  error stops Do, error-mode warning stops later auth/resources. No actual
  credentials or network. Test Ask Interrupt/restore errors separately from
  provider-safe AuthenticationError/context result.
- TestVPSAdminWarningAllResidue: actual Generator.All with empty containers,
  real temporary destinations and a finite actual provider; first file
  completes, resource warning for network then fails. Compare full tree/bytes/
  modes/sibling absence or residue and no network list. No new filesystem API
  and no edits to G1 tests/helpers. Root and every referent are disposable.

The warning commit can import ui from same-package tests once the prompt
commit is an explicit reviewed dependency. If capabilities are assigned in
separate isolated branches, run their individual owning tests first; the
composition test enters only with the ordinary recorded dependency join.
Do not silently depend on unreviewed WIP or copy prompt logic into warnings.
Lead can select the prompt commit as the warning branch's second reviewed
dependency alongside G2C. That keeps the four warning paths exact and makes
the composition test a real consumer.

Retain focused existing G2P auth/description/version/expiry/redaction cases,
G2C bindings/core cases and G1 file/formatter tests. No unfiltered gendata suite
or go test ./... shortcut: listener/provider tests are separately selected.
Choose actual test names from the resulting source before running. Known
quick selected checks/gofmt/vet/whitespace precede ordinary committed all-four
review under the normal declared toolchain and hooks. No toolchain/CGO/vendor/
pin override, hook bypass or failure-packet replacement.

Review general correctness, architecture/repetition, proportionality/scope and
risk/compatibility, with complete base-to-head history and exact allowed-file
diffs. The provider owner edits are not disguised as G2C new-file-only work.
These source capabilities have no schema/data migration. Planning alone
does not assign a reviewer or authorize implementation/check execution.

## Separately selected original, descriptor and public gates

These finite gates are later work; pure/scripted success is not native/public
readiness or I2/full47/full29 closure.

1. Exact-source comparison with selected pinned HighLine/HaveAPI, synthetic
   labels and credentials only: compare event order, raw separate stdout/
   stderr, errors, consumed input and retained effects for echoed LF/final/
   empty EOF; protected edits/ESC/CRLF/partial EOF; and synchronous warning
   failure. Use independent original observations, retain intentional literal
   ERB/UTF8/saved-state differences without normalizing mismatches away.
2. Later descriptor/pump source unit: actual shared retained original fd0,
   explicit Line/Character result contract, scripted get/set/read/poll/wake/
   join/close operations and finite failures. Validate stale/changed-fd refusal
   without touching a replacement; bind configured termios route and its
   differences from Basic before choosing a production native implementation.
3. Disposable Linux pipe/regular-file contexts: username/password/challenges
   concatenated on one stream, read-ahead retained, ENOTTY-to-getc, blank and
   unterminated EOF, invalid/truncated/control candidates and a synthetic
   partial I/O failure. Compare actual separate streams and status/consumption;
   ordinary redirected input is not a success inferred from isTTY.
4. Disposable PTY only after separate ownership/monitor selection: seed prior
   echo on/off and unusual flags; observe each getch(intr:true) raw interval,
   normal CR/LF/edit/EOF/disconnect, and saved prior state afterwards. Test
   source restore-true difference explicitly. Expose consumed-character then
   restore-ENOTTY then getc's second consumption using a controlled operation
   seam, plus actual supported native cases; do not mutate an operator tty.
5. Finite native cancellation/interruption: original fd context cancellation
   while blocked/between UTF-8 bytes/after input, actual SIGINT with intr:true,
   literal Ctrl-C on a pipe, partial apply and restoration failures. All owned
   wake/notifier resources joined; no borrowed close, no delayed operations.
   Source/public status and diagnostics must be dispositioned separately from
   Ask's sentinel and unchanged provider redaction.
6. Actual stderr/stdout binding: unbuffered warning, broken/short writer
   propagation, prompt flush and restoration order, safe outer errors and
   command log lifetime. Public stderr-error reporting cannot dump an unwrapped
   cause or silently fall back to stdout. Reached application/provider status,
   not an invented universal I/O policy, determines final CLI behavior.
7. Exclusive imp3 core integration: invoke actual prompt/error-warning factory
   with invocation context/original descriptors, auth before inventory,
   no inventory on network, one client for All, existing options/formatter/file
   owners. Registry stays unavailable until protected-input, warning, actual
   provider/version/proxy, native, log/confidentiality and package gates close.
8. Declared production package/clean environment: selected source/native
   configuration, original input ownership, installed notices and Ruby-free
   operational closure. No helper binary/module, shell/program fallback,
   compiler change or pin substitution follows from this design. The accepted
   G2P loopback evidence retains its original limited scope.

For every later selected cell retain exact source/package/argv/input identity,
raw status and separate streams, finite callback trace and complete disposable
effects. Secret-shaped inputs are fabricated and not dumped in routine
failure output. Stop on an actual failure, preserve it, report to lead; no
repair/retry/acquisition, broader suite or change to historical Expected/
fixtures/normalizers. Long or uncertain checks require the established fresh
watcher selection. Shared native/process/terminal ownership remains exclusive.

## Licenses, compatibility, documentation and recovery

HighLine LICENSE offers the user's choice of GPLv2 or Ruby software license;
highline.gemspec explicitly selects "Ruby". The prompt port selects the
Ruby-license option. Its NEW gendata_prompt.NOTICE must retain the complete
actual HighLine license grant/reference, James Edward Gray II and Greg Brown
attribution, the 2005/2006 Gray Productions source notices, source/version/
paths and an explicit account of the narrow translated/changed behavior.
Include the complete Ruby software-license conditions with their actual
source attribution; the already available io-console COPYING supplies those
conditions, not an invented MIT grant. Do not import GPL2-only terms into the
GPLv3 project or strip the upstream notices. Preserve the project LICENSE.

The selected io-console COPYING/BSDL are read and recorded below. No C/native
implementation is copied by the injected prompt unit. If later Linux code
adapts console.c, retain its actual Ruby/2-clause BSD option and complete
applicable copyright/license with that owner, and install notices through a
separately selected package handoff. Do not call static source reading a native
runtime dependency.

HaveAPI0.29.8 LICENSE.txt is MIT, copyright2014 Jakub Skokan. Warning code
reuses the already-owned version/message/auth boundary; it does not copy
Communicator or implement another client. Existing notices stay. If later
code copies substantive upstream implementation, its owning notice must retain
the complete MIT copyright/permission/disclaimer; do not hide it in a generic
unattributed terminal NOTICE.

The private additions change no public CLI availability, on-disk data shape,
API wire schema, extension service, default package, database or fleet config.
Future old/new gen-data still use the same fixed data files. No coordinated
fleet upgrade is needed for these private capabilities. Accepted prompt
differences are literal labels/no ERB, reached UTF8 answer admission and saved
prior-state restoration/partial-apply cleanup. Native cancellation/configured
mask/status differences stay explicit gates; none is silently borrowed from
pager/view. Error-returning warning mode intentionally adds the previously
missing immediate failure route while preserving legacy optional void mode.

Returning to an earlier executable cannot undo bytes printed/consumed, a
successful auth/token issue or a completed first G1 file replacement. Prompt
code does not repair terminal state after a failed restore, revoke credentials,
restore files, close borrowed streams or rerun automatically. On ordinary
failure it performs only its acquired restoration attempt; external recovery
requires an explicit operator decision under the owning context. No SIGKILL/
hostile-descriptor/secure-erasure guarantee.

Keep private API/error/order comments and source-derived tests with the two
owners. Once public behavior exists, update experiments/confctl-go/README.md
and the project's normal command docs/README, and explain prompt/warning/
file recovery and supported differences in docs/compatibility/commands.md and
interfaces.md. The registry owns later help/docgen availability. Lead retains
the main user-facing writing pass. This design edits none of those files.

## Exact source identities and release controls

Immutable65e owner hashes:

| Path | Bytes | SHA256 |
| --- | ---: | --- |
| lib/confctl/cli/gen_data.rb | 2624 | 6839adcd3aaeab7174a0d5fd59576546a5a7a8ace9612b797e9aaff320d8c087 |
| internal/gendata/vpsadmin.go | 20105 | 0501a146de5ae595ecdba59213118fb45cf4964daec1cc4ebbf98adc7d294447 |
| internal/gendata/auth.go | 22050 | 25e8352d6baf20fb18c58ee52bf9cb380133297e614c17fe66c543a614236caf |
| internal/gendata/description.go | 5654 | cd8f36617653e157afe5059aed84e15174893da5d2475a2441bef04a4efcc2cb |
| internal/gendata/files.go | 3069 | 0948cf1c23e7439c60b6117d953fb81902a5f7fee93200d7fd9dd16ac363ccba |

Regular0444 nominated ordinary gem files:

| Relative path | Bytes | SHA256 |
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
| haveapi-client-0.29.8/lib/haveapi/client/communicator.rb | 6605 | 36c7b54a33fad062cc6c0fc5e552067414f7966a1981aa02edcdd8bd5dd2aaaf |
| haveapi-client-0.29.8/LICENSE.txt | 1079 | 971f13a4efb0e2f27ccf2bcf13001b4befc3e334b85b553ea7f8706e863b9b4b |

Same-session current/native/live retained identity verified:
2026-10-09-evaluate-confctl-rewrite-language,
workspace /home/aither/workspace/ai/vpsfree.cz,
architect0 thread01a12199-9e12-7fb2-9ffa-9bfff18c2b53,
gpt-6-astra/xhigh/design/workspace_write. Both session environment variables
were absent; trusted thread binding and current slug agree. Full applicable
workspace/local routed guidance and documentation/handoff skills were read/
reverified. No override, delegation, other-owner WIP or heldI2/I3/79393 access.

Sole authorized write is this absent-to-complete tracking insertion, with
exclusive O_EXCL/O_NOFOLLOW creation, regular0644, complete literal readback,
byte count and SHA256 delivered separately. No tracking commit or independent
review is selected for this planning record. No application source/tests, application/runtime command,
provider, native, acquisition, registration, portal, lifecycle, deployment or
other tracking writes were performed.

Finite baseline comprises149 existing top-level Markdown/portal/named acceptance
controls, excluding concurrent lead state.md. Before creation148 matched exactly
in bytes/hash/mode/native integer mtime/inode. portal.yml separately changed
from75151B/SHA777e55a65204e77083197f7078cdbcbc1adc2b70763ae0fe6413d2532162fbde
to75385B/SHA85bd48982d662a81cfaa764803b5f5886811bdc07d9c3bac6a6828091881df46,
both0644. This task neither wrote nor restored it; lead was notified of the
concurrent observation. Lead confirmed this as the authorized ordinary
confctl-family-measure registration at reviewed e3a79bf, recorded in
evidence/go-family-measure-worktree-creation-v1 and
evidence/go-prompt-warning-concurrent-portal-registration-v1.json.
No portal action by this task follows. Final controls/readback are reported at release.
Do not infer149 unchanged or equality over lead state from that comparison.

After lead acceptance the startable private work is the three-new-file prompt
capability. The warning capability follows exact reviewed G2C and prompt
handoffs, with its two new/two narrow modified files and real composition
tests. Native input pump/termios/original comparisons and exclusive public
warning/error/log/package wiring are concrete later gates. They do not prevent
ordinary private source progress or enable public leaves prematurely.
Session remains open.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
