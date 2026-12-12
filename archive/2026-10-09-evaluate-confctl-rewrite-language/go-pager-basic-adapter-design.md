# Linux BasicPager adapter

This closes the concrete native-adapter design gap in
[go-comparison-core-design.md](go-comparison-core-design.md). The accepted
44,312-byte C design stays exact. Its shell decision is now settled by lead:
production SystemPager probe/live command uses the declared pkgs.runtimeShell,
literal shell,-c,unchanged selected/fallback command; an unbound source adapter
fails lazily without guessing /bin/sh or SHELL. That shell is not used by this
proposed Basic adapter. Also, diff's zero-Git assertion means no comparison
Mirror.Setup/Log: enabled pager GitConfig discovery still occurs.

Recommend the bounded Linux port below. It retains the actual pinned ANSI,
width/grapheme and Basic cursor owners. Three explicit choices require lead
disposition before the affected application assignment: the non-ASCII wrapping/
encoding contract, the finite no-winsize sizing route, and the defined raw
terminal/cancellation policy. They are recommendations, not accepted behavior
or runtime observations. Private C-P work and other command families continue.

## Small source boundary and dependencies

Imp5 currently owns isolated private C-P preparation/source through its normal
handoff. Imp3 retains exclusive core/CLI/Process ownership. Lead assigns any
additional files and coordinates their committed dependency; this design does
not give one owner access to the other's WIP. Do not edit current generation,
B1, inherited Git, SSH or captured Process implementations as part of private
wrapping. No public flag, SDK, hook, Nix option or new Go module is needed.

| Owner unit | Files and responsibility |
| --- | --- |
| C-P Basic text | New internal/ui/pager_wrap.go, pager_unicode_tables.go and corresponding focused tests; extend only C-P's owned pager_basic.go/tests at its immutable handoff. Exact selected ANSI/width/grapheme/wrap algorithms and private numeric cursor integration. |
| Table source | internal/ui/testdata/pager-source/ with the two original data files and a bounded one-time conversion script; internal/ui/pager_source.NOTICE. Generated Go tables are checked in, not built at application startup or package build. |
| C-BASIC-LINUX | New internal/core/pager_basic_linux.go and pager_basic_linux_test.go. Bind C-P's size/wrap/key callbacks using existing syscall/descriptor utilities where sufficient. No program runner is needed for the recommended sizing route. |
| Core composition | Later exclusive C adapter binds original stdin/stdout/stderr and invocation context, preserving shared input buffering across confirmation and Basic key reads. No registry enablement in this private prerequisite. |
| Packaging/prose | Later lead-assigned composition installs the notice with existing package notices; no new binary, library, dependency pin, compiler, CGO override or normal package switch. C's separate shell binding remains its owner. |

The exact shared callback names wait for C-P's committed handoff, not a read of
its working files. Required semantics are concrete and small:

~~~go
type BasicSize struct { Rows, Columns *big.Int }
type BasicIO struct {
    Size func(context.Context) (BasicSize, error)
    Wrap func(text string, columns *big.Int) (string, error)
    Key  func(context.Context) (string, error)
}
// Construct once at reached Basic selection, then use the existing cursor.
~~~

Size is called twice in source order: height is Size().Rows, then width is a
new Size().Columns. Do not replace those samples with one cached result or
resize during paging. The default-prompt height calculation and each line wrap
share Wrap. Key is called only at a reached page break, after its prompt.
Keep values private, copied when stored, and free of shared mutable big.Int
aliases. If C-P's initial injected types use int, the exact narrow prerequisite
is changing those private size/cursor counters to preserve arbitrary values,
not clamping or adding a public dimension limit.

Rows can be zero/negative through environment and source prompt subtraction.
Columns are positive when admitted by native Size. Wrap retains the source
width0 passthrough for direct tests. Large width compares against actual text
length/width before any safe native conversion; a huge row count does not
allocate a screen or worker pool. Keep source arithmetic and count lines using
big.Int where necessary. Native winsize values fit uint16; that does not
justify narrowing environment values.

## Source actually read and what it establishes

Ordinary nominated root:
 /nix/store/z126jpcgqyvl5fmcddksr1aczyll0f27-confctl-deps/lib/ruby/gems/3.4.0/gems/

Read Strings.wrap and its directly called ANSI/grapheme/display-width owners,
their loaded data and license files; tty-pager/basic.rb; tty-screen/screen.rb;
and the selected io-console0.9.4 console.c/extconf.rb. Gemfile.lock already read
at immutable707 names io-console0.9.4 and reline0.7.0. This is selection/source
evidence, not a loaded-extension observation. No gem, Ruby, compiler, Nix,
tput, stty, getch, ioctl or terminal operation was run.

Source versions deliberately differ: unicode_utils1.4.0 declares Unicode6.2.0;
unicode-display_width2.6.0 declares Unicode16.0.0. Strings.wrap calls the
class DisplayWidth.of with default ambiguous=1, empty overrides and no emoji
option. Do not turn a modern grapheme library, Go unicode tables, wcwidth,
terminal autodetection or emoji-aware width into an alleged equivalent.

The two data resources are small enough for a private static port: grapheme
data is 134,316 bytes of six hex code-point characters plus one hex property,
19,188 source entries; display width is a 1,743-byte gzip resource containing
10,988 bytes of inert Ruby Marshal table data. Reading/decompressing these
bytes is source inspection, not executing their Ruby loader. No table
conversion/output file was produced in this task.

The directly selected io-console0.9.4 source is available; generated
ext/io/console/extconf.h and Makefile are not in that ordinary gem directory.
extconf tests termios and cfmakeraw. The actual configured HAVE_CFMAKERAW branch
and installed native-extension equivalence therefore remain unproved.
Ruby3.4.9's already supplied ordinary archive console source was initially
read, but it is not substituted for the selected 0.9.4 source. No absent source
was fetched and no installed extension was loaded. An attempted readline gem
path was absent; this does not establish whether the pinned Ruby load path can
provide Readline. The recommendation removes that optional branch explicitly,
rather than treating absence of that one file as provider proof.

## Wrap and table implementation

Port Strings.wrap's actual algorithm into private functions, preserving its
line/word/ANSI stack and string insertion behavior. The purpose is the Basic
fallback only. Do not expose a general Unicode API, parser, configurable
grapheme version, width override map or emoji policy.

1. Preserve LF-based Ruby String#lines splitting, including retained LF and
   empty-string/no-lines distinction. The unused LINE_BREAK/LINE_BREAKS constants
   do not authorize changing the split to universal CR/CRLF normalization.
   CRLF is one grapheme in the pinned grapheme rules, but byte endings remain
   unchanged unless the source wrap algorithm itself changes them.

2. Strings::ANSI::CSI is ESC, not ESC+"["; RESET is ESC+"[0m". Use exactly:
   (\[)?\033(\[)?[;?\d]*[\dA-Za-z]([\];])?
   for sanitize; the Ruby-only-ANSI test is a line-anchored one-or-more match.
   Implement that finite regex in Go with explicit ASCII digits and Ruby line
   anchor behavior, not an anchored whole-string approximation. Only the called
   sanitize/only_ansi operations are needed. Do not sanitize OSC, all terminal
   controls or every CSI variant; do not introduce a general ANSI library.
   Source matcher oddities, including partial escapes and optional surrounding
   brackets/semicolon, are observable inputs for tests.

3. Preserve unicode_utils' ordered break rules: CR×LF; break around controls;
   Hangul L/LV/V/LVT/T combinations; adjacent regional indicators stay together
   without the newer pair-parity rule; Extend and SpacingMark attach; Prepend
   attaches to the following item. All other boundaries break. The 6.2 map
   supplies properties; missing code points are the default other property.
   Do not add current emoji-ZWJ or Indic conjunct rules. Source's retained c0
   variable does not require extra state beyond previous property.

4. Preserve DisplayWidth.of exactly for its called default mode. ASCII fast
   width calculation removes NUL, ENQ, BEL, BS, LF, VT, FF, CR, SO and SI from
   the length, then subtracts the count of BS and clamps the final sum to zero.
   TAB still counts1 here. ESC counts1 unless the ANSI sanitizer removed it.
   For non-ASCII input use the pinned effective code-point table, with the
   source >15 && <161 shortcut, FIRST_4096/index behavior, nil→1 and A→1.
   Sum signed widths then clamp the whole result, not each code point.
   Do not add emoji-width subtraction; it is not called by Strings.wrap.

5. Port the word/line thresholds, the source "hyphenate" branch (which inserts
   no hyphen), and total_length==text_length trigger literally. Width of the
   full line and each grapheme is computed by the same sanitize/width owner.
   ANSI stack entries record the source display-width offset, while Ruby
   String#insert uses character positions. Preserve that distinction.
   A position outside a string is an error, not permission to clamp the index.
   Use UTF-8 character boundaries for the proposed supported encoding below,
   retaining bytes. Negative insertion -1 appends and -2 inserts before the
   last character. Reset detection, reversed insertion and stack replacement
   follow source; do not repair duplicate/lost ANSI sequences.

The tables are generated once from exact existing bytes. The bounded conversion
takes only these two named hashes, applies their actual loaders' semantics and
emits sorted nonoverlapping inclusive ranges of effective property/width.
For grapheme input, consume all seven-byte records and apply last-value-wins
before sorting/coalescing; do not assume that raw records are globally sorted.
For width input, decode only the fixed inert table token shapes needed by this
named data (arrays, nil, integer, symbol/reference forms); reject any other
shape/trailing content. This is a maintainer data conversion, not a runtime
Marshal implementation or a package dependency. Retain raw resources, exact
input hashes, Unicode/gem versions and the converter with the generated table.
No Ruby invocation is required by normal Go tests/builds.

Validate the generated structure independently: source hashes, exhaustive
effective data mapping equality for the finite stored table/ranges, explicit
default gaps and boundaries, signed values and source padding. Then use a small
set of original-source value/byte examples to test consumer semantics. Comparing
two calls through the same Go table/wrapper is not independent evidence.
No general Unicode-engine conformance census or upstream update is required.
Copy the licenses/notices from the inspected owners into the private notice
and install it alongside existing notices. Keep Unicode versions fixed until
an intentional future behavior change; Go's compiler Unicode version must not
silently replace these tables.

## Proposed bounded printability and encoding difference

Exact Ruby behavior also depends on text.scan(/[[:print:]]/), String encoding
tags, regexp encoding and String#insert/index operations. Those are not defined
by the two gem data tables. Reproducing arbitrary Ruby encodings/provider
regex behavior would turn this fallback into a much larger string subsystem.
Do not use unicode.IsPrint and assert equality.

Recommend this explicit private Basic contract for lead approval:

- Width0 returns the input unchanged before decoding, as Strings.wrap does.
- For positive width, ASCII strings retain the exact source printable-count
  guard: count bytes 0x20..0x7e; if that count is less than columns, return the
  original string unchanged. Include printable bytes inside escape sequences,
  as the Ruby scan does, rather than stripping ANSI first.
- Valid non-ASCII UTF-8 strings skip only that printable-count early return and
  run the pinned algorithm/table path above. They do not use rune-count width
  or new grapheme rules. No normalization, replacement characters or locale
  transcoding is introduced.
- Invalid UTF-8 on a reached positive-width wrap returns a specific internal
  Basic encoding error. No content is silently dropped/replaced and no entire
  comparison is prevalidated. Earlier remote queries, Git/cache effects and
  earlier emitted chunks remain. The same UTF-8/ASCII policy applies to a
  reached native Key read below. Other Null/System pager paths are unchanged.

Concrete source-derived before/after example:
at width80, input ESC+"[31m"+"é" is short under Ruby's printable scan, so the
original returns its bytes without a closing reset. The proposed non-ASCII
path performs the original formatter and emits ESC+"[31m"+"é"+ESC+"[0m".
Its terminal style now ends at the wrapped result. Short ASCII colored text
keeps the original bypass. Other short non-ASCII strings containing control/
ANSI combinations can likewise take a path Ruby previously bypassed.
This is a real formatting difference, not an optimization or runtime-equality
claim. Invalid/binary or non-UTF8-locale strings may previously have passed
through or failed differently; the proposed reached error is a named narrowing.
A configured SystemPager remains available for normal arbitrary byte output;
do not switch pager kinds automatically after the error.

Record these differences in tests and owning comparison documentation if
accepted. If lead requires full fast-path/encoding equality instead, the exact
additional prerequisite is a selected printable-property/encoding contract
for this original Ruby provider. Do not broaden source acquisition or infer
it from width tables. That choice does not stop the already specified C-P
cursor, fixed-table conversion or ordinary ASCII/source algorithm unit.

## Source dimensions and recommended Linux fallback

tty-screen0.8.2 evaluates separate size calls for height and width. Its source
order is Java, Windows, ioctl, IO-console, Readline, tput, stty, environment,
ANSICON, default [27,80]. Java/Windows branches are not the Linux MRI target.
The native ioctl branch tries request constants 0x5413,0x40087468,0x5468.
For each, the source stdout→stdin→stderr OR expression is rescued as a whole:
ordinary stdout success short-circuits; ordinary stdout syscall error skips
the remaining fds for that request. It is not a reliable "first valid standard
stream" search. A successful ioctl with zero columns ends that request chain,
then fails size admission.

IO-console fallback checks its output (default stderr) is a TTY, then calls
that output's winsize. Selected console.c uses GetWriteFD and TIOCGWINSZ,
returning rows/cols. Source catches EOPNOTSUPP and LoadError here; other reached
winsize errors propagate. Source Readline may provide a different size; tput
runs lines then cols with captured stdout/inherited stderr, and stty runs size.
Their presence tests/status/parsing/side effects are not just aliases for
ioctl. Environment follows them, not precedes them.

Recommend one concrete Linux native route:

1. Try native syscall.TIOCGWINSZ on the original stdout fd. If it succeeds and
   columns>0, return its row/column values without clamping rows. An ordinary
   syscall error or zero columns continues; cancellation stops.
2. Check original stderr TTY using the existing TCGETS helper. If true, try
   TIOCGWINSZ on that fd. Positive columns succeeds; zero columns continues.
   EOPNOTSUPP continues. Other reached winsize errors fail as the source
   IO-console branch does. Do not open /dev/tty, substitute fd0 or choose a
   different output. Reuse Linux syscall types/constants; no libc/cgo boundary.
3. Apply the source environment and ANSICON rules below, then [27,80].
   No Readline load/call, tput/stty child, or foreign-OS ioctl request is made.

This preserves ordinary stdout/stderr valid-winsize dimensions and error
timing at the two selected native reads; it deliberately omits native request
attempts and optional provider/command branches. In no-winsize contexts Ruby
could obtain dimensions from Readline/tput/stty, produce their stderr/effects,
block/fail there, or admit different text. The proposed route reaches the
environment/default instead. It is a concrete operator-visible behavior choice,
not proof that those old branches were unavailable. Report the exact resulting
page-size differences in finite tests. Do not expand into a terminal backend
census to avoid choosing this bounded policy.

Environment rules remain the source's narrow operations, implemented locally
for these dimensions rather than through the CLI Integer parser:

- COLUMNS must match Ruby's line-anchored ASCII digit run ^[0-9]+$ and its
  whole-string decimal-prefix to_i value must be positive. Ruby line anchors
  can match a line within a multi-line value; retain that distinction.
- Rows uses LINES if present (even ""), otherwise ROWS; to_i's absent/invalid
  prefix is0 and a signed decimal prefix is accepted. No positive-row guard.
- ANSICON uses the first unanchored greedy \((.*)x(.*)\) match, with dot not
  spanning LF; columns=first captured decimal prefix, rows=second. Require
  positive columns only. Do not reinterpret this as WIDTHxHEIGHT validation
  with both strictly positive.
- Preserve source decimal-prefix conversion, including source underscore/
  sign/whitespace stopping rules, with finite original scalar cases before
  claiming those environment cases. It is a small private conversion function,
  not an export/change to generation or registry parsers. Use big.Int for the
  result; do not call strconv.Atoi on an unchecked arbitrary environment value.
  Invalid raw environment encoding is included in the explicit encoding
  limitation; do not make it a global CLI validation.

The cursor still handles zero/negative rows and prompt subtraction as source.
No universal screen cap, native narrowing or terminal-size allocation follows.
Width/height calls can observe a resize/environment change between them, as
source; scripted tests should demonstrate that rather than cache it away.

## Getch: fd0, raw interval and cleanup

basic.rb requires io/console before using input.getch, and normal input is
$stdin. With the selected gem, IO has getch even when fd0 is redirected.
The source therefore attempts raw terminal handling and can fail on a pipe/
regular file; it does not automatically fall back to getc based on isatty.
The getc fallback is for an injected input object that lacks the method.
Do not promote that branch into a production fd0 fallback.

console_getch (no keywords) calls ttymode(io,getc_call,io,set_rawmode,NULL);
getc_call invokes the same IO object's getc. Termios is saved, raw mode is
applied, one character is read, then saved state is restored even after a read
exception. For the normal stdin object read/write fd refer to the same fd;
the broader separate-write-IO handling is not a needed Go API.
console.c checks descriptor identity before restoration. A failed restoration
can supersede a successful read or earlier read error.

Recommend a small callback owning only one reached key read:

- Use the actual invocation stdin *os.File and the same retained input buffer
  used by comparison confirmations. No /dev/tty, replacement stdin, fd0 close,
  dup-and-set-nonblock, global terminal object or second read goroutine.
  Drain already buffered bytes first; do not discard confirmation read-ahead.
  Current Engine.Confirm's temporary bufio.Reader cannot be assumed to satisfy
  this: the later exclusive C core owner must retain its comparison input
  reader or use exact no-read-ahead confirmation reads. Other command families'
  confirmation behavior is not changed by this adapter.
- Read original termios through existing Linux ioctl helper. Failure, including
  ENOTTY for redirected fd0, is a reached error before reading a key. No fallback
  to raw byte reads from a pipe. Do not raw-mode a different controlling tty.
- Apply one explicit Linux cfmakeraw-style mask plus io-console's ECHOE/ECHOK
  clearing: clear IGNBRK,BRKINT,PARMRK,ISTRIP,INLCR,IGNCR,ICRNL,IXON in iflag;
  OPOST in oflag; ECHO,ECHONL,ICANON,ISIG,IEXTEN,ECHOE,ECHOK in lflag;
  clear CSIZE/PARENB then set CS8; set VMIN=1,VTIME=0. Preserve other bits.
  Use TCSETS/TCSANOW-equivalent behavior, retry EINTR for setting as source.
  No TCSETSF input discard, VTIME deadline or "intr:true" policy.
- This is a proposed explicit raw policy, not proof of selected libc's
  cfmakeraw. The source no-cfmakeraw branch additionally clears flags such as
  IGNPAR,INPCK,IXOFF,IXANY,IMAXBEL and XCASE. Missing configured-header evidence
  is not permission to guess that branch or silently override CGO. Finite
  selected original/native termios comparisons must characterize these bits.
- Consume exactly one UTF-8 character using the shared input-byte owner.
  ASCII q/Q yields Page's quit result after restoration; any other complete
  character continues. Return/CR is not a special additional confirmation.
  Ctrl-C/Ctrl-Z bytes while ISIG is clear are ordinary input bytes, not injected
  process signals. Preserve existing externally delivered cancellation.
  EOF is an error, not successful quit. Invalid/truncated UTF-8 is the named
  proposed reached encoding error; do not consume a later complete key to
  repair it. Buffered bytes after this one character remain for later prompts.
- Restore the exact saved termios on that same borrowed fd in a defer/ensure
  on success, EOF, encoding/read/poll failure or cancellation. It is not a
  terminal handoff: never call tcsetpgrp, allocate a session, use the Git relay
  or restore another fd. The caller must keep borrowed fd identity stable for
  the invocation. If it was closed/replaced, return an ownership error instead
  of applying state to a replacement. This is not a sandbox against hostile
  concurrent descriptor/terminal mutation.
- Restore errors are visible and take cleanup precedence over ordinary read
  results; retain the canceled/read error as diagnostic context without
  claiming successful restoration. Existing invocation cancellation remains
  distinguishable and stops later work. No software path promises restoration
  after SIGKILL or process disappearance. Saved state restoration cannot undo
  bytes already consumed or output already shown.

The smallest cancelable blocking-read adapter is a private Linux poll/ppoll
loop on fd0 plus one key-read-owned wake pipe. After the successful termios
snapshot, create that pipe before applying raw mode; creation failure returns
without changing terminal state. Start its one context notifier after raw-mode
application, and always stop/join it before closing its descriptors. It writes
that pipe on cancellation; normal key completion signals/join-stops it,
closes only owned pipe ends and leaves no delayed writes. Read stdin only when
poll says readable/hangup/error or the shared reader has buffered bytes.
Retry EINTR while checking context; a hangup with readable bytes consumes the
remaining character before EOF. Avoid FD_SETSIZE/select limitations and avoid
spinning timeouts. No native input deadline, hidden goroutine blocked on stdin,
extra worker pool, nonblocking flag change or process runner is needed.
The pure operation seam scripts termios get/set, poll, byte read, wake and
close; actual syscall/cancellation tests are later selected native checks.

This cancellation path wakes a Go context wait that Ruby's ordinary blocking
getc need not observe identically. The policy retains the project's explicit
cancelability and makes its local cleanup visible; it is an intentional native
scheduling/resource difference requiring lead acceptance, not source-equivalent
timing: wake-pipe/notifier setup may fail where Ruby would have blocked in getc.
Such infrastructure failure is visible, never converted into a key or quit.

## Cursor integration remains source-preserving

C-P continues to own BasicPager's existing algorithm. This adapter supplies
operations at its reached points; it does not correct its cursor behavior:

- Construct height then width; wrap DEFAULT_PROMPT(100) to determine prompt
  height and subtract it from rows. Start page1 and lines_left as calculated.
- Page break is lines_left==0, not <=0. Retain leftover/debit/remaining-content
  behavior even when it would be more convenient to reflow or loop repeatedly.
- Empty Puts input has zero String#lines entries: Basic does not automatically
  print the Null/System blank LF. Preserve this variant-specific behavior.
- Keep prompt bytes, Puts versus Write behavior, ANSI reset quirks, and source
  no explicit resize/flush policy. No scan token limit or whole-comparison
  buffering. A reached wrap/key error retains prior chunks/effects.
- q/Q becomes private PagerClosed, swallowed only by Page after its Close/reset.
  EOF/type/encoding/IO/restore/cancellation errors are not successful early quit.
  No automatic fallback to System/Null after an error. Close resets only the
  private cursor/leftover; native Key restoration already belongs to that read.

## Finite checks and evidence labels

No checks below are executed by this design. Source interpretation, scripted
Go checks, injected original-method observations, actual native PTY transcripts
and package checks remain separate. Never alter historical fixtures/Expected/
normalizers/captures or turn a synthetic expected string into observed Ruby
output. Add new owner tests and distinctly labeled comparison inputs.

| Tier/case set | Exact finite assertions |
| --- | --- |
| Source table conversion | Two named input hashes; whole-loader consumption and unsupported token refusal; last-value-wins then range sorting; generated nonoverlap/default gaps; width ambiguity/default/signed/padding and all stored effective mappings. Finite table verification, not unrelated engine conformance. |
| Width/grapheme pure | ASCII controls NUL/BS/TAB/LF/ESC, negative total clamp, U+00A1 ambiguous1, a combining sequence, CJK wide character, Hangul composition, CRLF, three regional indicators (old nonpairing rule), ZWJ sequence under old rules; boundary/default code points from exact tables. Assert values and byte clusters directly. |
| Wrap pure | Source ASCII examples, width0, equal/short/long widths, space boundaries/long word/no inserted hyphen, LF/CRLF/empty input; exact SGR/reset/multiple-code/partial-escape matching and source character-index error. Add the non-ASCII short-color old/new exception fixture separately. No fitting the original oracle. |
| Encoding | Valid UTF-8/ASCII byte preservation; invalid/truncated UTF-8 only at reached positive wrap/key; width0 raw passthrough; prior emitted chunks/queries retained; Null/System unaffected. Non-UTF8 original locale behavior is a declared limit, not a passing case. |
| Size scripted | Stdout positive winsize wins; stdout zero/failure then stderr TTY positive; stderr nonTTY, EOPNOTSUPP and other error; env→ANSICON→27x80; two calls can differ. Assert omitted Readline/tput/stty/foreign request effects as changed expectations if approved. |
| Environment scripted/original scalar | LINES present empty versus absent/ROWS; negative/zero/huge rows; positive huge columns bounded before conversion; +sign/whitespace/underscores/trailing text in to_i fields; line-anchored columns with LF; greedy ANSICON. Exact source cases for finite prefix edges, no new Integer grammar assumption. |
| Key scripted | Source raw bit mask from unusual seeded flags; save/apply/read/restore order; q/Q/other/multibyte/CR/Ctrl bytes; shared buffered confirmation suffix; no extra key consumption; EOF, invalid sequence, ENOTTY, set failure, read failure, restore failure; cleanup and no borrowed fd close. |
| Cancellation scripted | Cancel before raw, while poll waits, between bytes, after read and during cleanup; one wake notifier, join/owned closes; no detached reader/no later pages; error precedence and actual restore attempt. |
| Cursor composition | Prompt100 sizing, zero/negative row/source leftover quirks, exact Puts("") distinction, q after earlier lines, encoding/key error residue; no added pagination fix. |

Quick implementation checks: focused go test/vet for internal/ui and affected
internal/core with declared existing Go tools, gofmt of owned Go files, retained
C-P and ordinary SSH/process/confirmation regressions for any factored helper.
Keep the normal Go package build free of Ruby, Python table generation and
new dependencies. The one-time conversion is a separately logged source-data
authoring step, not a runtime test. Obtain committed affected independent review
before longer/native/package verification; this design itself assigns no review.

Later optional original-source comparisons use exact immutable Ruby owners
and named pinned gems with private IO/dimension adapters. Compare scalar
table/ANSI/wrap examples and Basic byte/event traces; explicitly label the
proposal's intentional differences rather than normalize them away. Verify
actual source version before calling a native extension selected. No external
network, host roots or real machine queries are needed.

Later native Linux verification is finite and disposable, selected by lead:

1. Private PTY with known dimensions and ordinary valid winsize: original/new
   height/width, prompt/page/one-key transcript; separate stdout/stderr fds and
   controlled fd0. Compare complete raw streams, return/error and consumed
   input, not just displayed screenshots.
2. Finite no-winsize cells: stdout zero columns/failing fd, stderr valid versus
   nonTTY/zero; controlled environment and fake command-operation traces for
   old Readline/tput/stty branches. Measure actual original dimensions only
   when that specific provider/PTY context is selected. Changed new absence
   of those branches is reported as the accepted policy, if approved.
3. Termios before/inside/after a reached key read with seeded unusual flags;
   selected actual io-console branch/libc result versus the chosen explicit
   mask. q, other ASCII, multibyte, EOF/disconnect and cancellation. No program
   reads an operator terminal or changes a production terminal.
4. Redirected input with output/error TTY: verify reached getch failure and no
   fd0 read; controls remain intact. Shared buffered input after comparison
   confirmation is exercised, including several input characters already queued.
5. Pure wrap fixture bytes through a private PTY including ANSI/combining/wide
   characters. Distinguish exact pinned algorithm behavior from the admitted
   fast-path exception and the terminal emulator's visual width.
6. Opt-in packaged Go CLI with private PATH omitting system pager candidates,
   Ruby absent, verified notices and inherited descriptor composition. No
   package switch, production invocation or public CLI availability follows
   a source-only check.

Long or uncertain checks use the normal fresh verification watcher after
committed review. Failure stops the affected claim and retains raw result;
it does not select source acquisition, retry, another provider or a new module.

## Compatibility, operator effect and handoff

This changes no files/profiles/roots/records/protocols. Normal System/Null
behavior and C's accepted shell boundary stay under their owners.
Basic remains reachable when enabled paging finds no system executable.
It continues to show content and page prompts; it is not removed or silently
replaced with rune-count wrapping/unpaged output. Source fixed-table quirks
remain intentionally stable across compiler updates.

If approved, document three visible limits with comparison behavior in
docs/flake-inputs.md and the existing experimental compatibility documentation:
Basic accepts UTF-8/ASCII with the stated short-colored-non-ASCII behavior;
without usable native dimensions it uses environment/ANSICON/default rather
than Readline/tput/stty; raw key input requires the actual stdin terminal and
has explicit cancellation/cleanup. Do not promise arbitrary Ruby-encoding
parity or restoration after SIGKILL. Main lead owns final user-facing wording.

Rollback restores the previous tool/configuration pair without a state
migration; it cannot undo printed text, consumed keys or previous comparison
queries/cache changes. Native errors restore saved termios where possible and
return the error; do not run a repair program, touch another job's foreground
group or clean user files.

Startable private unit after lead disposition is C-P's pinned table/ANSI/wrap
port plus scripted Basic integration; later C-BASIC-LINUX belongs to the
exclusive core owner after the actual reader/C handoff. Required joins are
private big-number dimensions, exact Wrap error propagation and a retained
comparison input-byte owner. Native/provider/package evidence is separately
selected before public C closure, which remains before public B1. No source
readiness hold is based on an undefined investigation: the recommendations
above are complete finite alternatives to provider-wide parity, with concrete
checks and operator differences.

## Source identities and release controls

All rows below are regular0444 in the nominated ordinary gem root:

| Relative file | Bytes | SHA256 |
| --- | ---: | --- |
| strings-0.2.1/lib/strings/wrap.rb | 4984 | 26d37b82eeebf31805971c7e0ec359a02db1e7a56159159729908d16dccdb329 |
| strings-ansi-0.2.0/lib/strings/ansi.rb | 1500 | 43ee01b295bd6ca2649635cd21112853f2c2b420ea8993a3cc5855e50eb075ad |
| unicode_utils-1.4.0/lib/unicode_utils/each_grapheme.rb | 2595 | fd553367ea498df588b4bff43d094e0af006e7f63282493a1200f14195c48c4f |
| unicode_utils-1.4.0/lib/unicode_utils/read_cdata.rb | 7541 | 98e785223ed97e72c408cd764d6811d4a34d950eaa4296c0bc786de8259252b5 |
| unicode_utils-1.4.0/cdata/grapheme_break_property | 134316 | 260905cffb67055bcaafdf5c32b7e0a347e3be581a57c0c3c9121f65fd3dbd87 |
| unicode-display_width-2.6.0/lib/unicode/display_width.rb | 3520 | 085f29d27411e35053d4ece5991fd6e5cbfedb283666e66699a0f7ff6dc1bcd3 |
| unicode-display_width-2.6.0/lib/unicode/display_width/constants.rb | 278 | 382857f800db78680937a618e7058f48fdec01ded195958fccb6640edce26d1c |
| unicode-display_width-2.6.0/lib/unicode/display_width/index.rb | 807 | 5cadf0b2d1bab425b504ef8556385d06e0084f29e22caa18b2a928806b1ed437 |
| unicode-display_width-2.6.0/data/display_width.marshal.gz | 1743 | 7a49a487a92ae5fd07e236efd3c970c49edca7f87cf168f705f1a6aa31e354a5 |
| tty-screen-0.8.2/lib/tty/screen.rb | 12338 | d02841f63c0ab2653b726e1ee607ea7b497c3e3405f2ba4fdba0ad840c083fbb |
| tty-pager-0.14.0/lib/tty/pager/basic.rb | 5183 | b8d0eb70266769fe868dbda0b8be47152c8a65dd105d88bcd0d705c04e3f7597 |
| io-console-0.9.4/ext/io/console/console.c | 64952 | bfce487e9e249adcba54ee5f889b7fb526b69342014b39b47d33a804456985df |
| io-console-0.9.4/ext/io/console/extconf.rb | 2957 | 10602e7c5a0698e26e4a80879069ef73bcef24e4d6463681ff6c8c698dbbdd26 |

Width source decompressed-byte identity is 10,988B/
ec39283a27a3f589d34a908ee1dfbbca50f9fd9a9b94d962a992c20de308ca4d.
The root licenses read are Strings/ANSI/Pager MIT, unicode_utils BSD,
display_width MIT and io-console COPYING/BSDL. Keep their actual notices with
derived source; do not use this summary instead of license text.

Same-session current/native0 and both absent DEV_SESSION variables matched the
trusted binding. Live root/member remained the saved architect0
Astra/xhigh/design/workspace_write, with no override/delegation.
Applicable complete guidance/skills were reused only after unchanged complete
byte checks; the accepted C source brief was retained/read in full. Prior
current/held designs, including C and D-P, are protected by before/after guards.

The sole authorized insertion is go-pager-basic-adapter-design.md, after full
absence check and exclusive/no-follow creation, regular0644, full literal
readback and exact byte/hash release to lead. No state/plan/portal/Expected/
fixture/normalizer/application/provider/runtime/review/registration/commit/
lifecycle change is selected. No owner WIP, held roots or handle79393 access.
Session remains open.

Stable portal:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
