# S1a original-observation supplement: test-connection

This is a design proposal for lead disposition, supplementing the accepted
[complete S1a leaf brief](stage3-design.md#s1a-complete-test-connection-leaf-design).
It resolves the finite original signal, local spawn and ASCII diagnostic
questions, and records the lead-accepted capture/logging design boundary before
application assignment. The completed supplement still requires parent inspection
and hash acceptance. It does not assign source, preparation, tests, review,
packaging, capture or comparison. The complete leaf remains the implementation
unit; selection, prompts, argv, SDK, registry and unrelated command contracts
in the owning brief remain unchanged.

Only this new document is authored. The held design.md, stage3-design.md, G1 and
carrier documents, original packets, Expected, evidence and guard dictionaries
remain immutable. Session identity and the retained ready architect0 thread
were verified against current, absent environment pair and live roster67:
Astra/xhigh/design/workspace_write. Roster revision is an observation, not a
whole-revision prerequisite. Portal registration remains held; no metadata or
lifecycle repair is selected.

## Accepted observations and their limits

The complete [original47 acceptance receipt](evidence/stage3-s1a-original-acceptance-v1.json)
is 573757 bytes, SHA256
`eb0f0c9984b90b3978e57ac174b5e11fd8b6502a39f948e00ca5fb8e02214cf0`.
It binds fixture commit `b251f347f14a2a95566518970cb1af9e42b6480f`,
product `e544c3dfef54fe2b58f434912b3181b4201f46a5`, and original
`cc40679d267165aecfa569128438bb55fe910268`. The original executable is
`/nix/store/x96jzlpaq69bkdardsn56px7czybkbs8-confctl/bin/confctl`,
SHA256 `eae4297146b9790b87f2e9935f3ea516ef5e1d047b683b64f9a57cf33c3c85de`.

Lead accepted all47 unchanged Load/Normalize/Snapshot/PreparePlan
recomputations, 183 chronological events (123 nix, 56 ssh, four cat),
182 physical counters, 19 finite unique request spellings, 1514 inventory rows,
26645 postcapture guards and nine selected refs. This supplement independently
read and hash-matched the 47 case files, 47 raw records, 47 normalized records
and 12 retained logs: 153 files. The broader inventory/guard acceptance is
attributed to the receipt; this document does not claim to have independently
rehash-audited all1514 artifacts or rerun any consumer.

Native runner51314 completed0 with47 controllers/pairs. The watcher's final
reporting wrapper then failed with TypeError concerning the unsupported
JSONEncoder `flush` argument; wrapper exit1 is separate from runner completion.
The original tool transcript retains that wrapper, with no invented separate
wrapper pipes. The obsolete preparation checker refused the now-existing
future roots. A separate phase-correct postcapture checker required the two
exact real directories while retaining all other guards/Expected/history.
Neither event caused a studied recapture. Verification durations are not
product performance evidence.

All paths in the following table are beneath
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-s1a-original-capture-v1/`
and name the complete actual `raw.json`. Corresponding case and normalized
hashes remain bound in the receipt, without copying or promoting them to Expected.

| Case directory | Raw SHA256 | Accepted result relevant here |
| --- | --- | --- |
| test-connection-local-signal-term-1930359131 | dc536e35caf88e7c1a227bfb57c77a1a8a122d89e3936d83e233cda1c691a821 | Diagnostic15; later target succeeds; CLI0 |
| test-connection-local-signal-int-4278054151 | 1b1f22ccfaa13c0669b195b12c235d714334de76606f4f284a9aad81847c38a5 | Diagnostic2; later target succeeds; CLI0 |
| test-connection-local-signal-kill-1583192045 | 1a309aa9ee25658c045f8f3bd106df6841e2260625aee1a8c569534745fbb3e4 | Diagnostic9; later target succeeds; CLI0 |
| test-connection-remote-signal-term-2167751469 | b4544f8fee09e42b71e594f65a990cbaf123c1d5106e5aff0eb9591e3a3af54b | Diagnostic15; later target succeeds; CLI0 |
| test-connection-remote-signal-int-2994541034 | 65dde1114c2b3488de6749f5c3e55fa0b9ad781c3c8d01c988272e721f671d5f | Diagnostic2; later target succeeds; CLI0 |
| test-connection-remote-signal-kill-1352747800 | eee46a1b9f7053f6673c7879ed03440cc8a8ee76cf8f6ff7023b77a8adab474c | Diagnostic9; later target succeeds; CLI0 |
| test-connection-all-255-1898965903 | c50d529191ea184a42323cb89eea1d167990b550190eba8e08befb1540c8e8cb | Two handled failures; CLI0; no retained log |
| test-connection-missing-cat-2717354291 | 493315fa9f5a4cd3c18e861f46b7f4926f4a1b52946c01a5b791b6f4de1907a6 | CLI1; log retained; no cat event or summary |
| test-connection-nonexecutable-cat-1613039942 | 49df975e9377e282af29f63d66f0e4dd2d278aa63674a3e1ab946bafd3be9d67 | Same finite diagnostic and failure shape |
| test-connection-stderr-32768-1617203414 | ca7df11700e230dff2588694fef1a2d14f31e59cd5d2a8ee4e35759632cb2def | ASCII stderr retained in full in diagnostic |
| test-connection-stderr-65536-205566255 | c08e73de0edcc76dd7c93cbbaa146acaf6219963d24650cf71ad528790e3bd44 | ASCII stderr retained in full in diagnostic |
| test-connection-stderr-65537-2336665289 | f38b52dec9541be87c92e9bd13d2fe373b5b0c68b61c5c7abc6030ab54da0f64 | First32768, exact omission marker, last32768 |
| test-connection-large-retained-log-missing-cat-760760755 | 40dc697b10eff7bfa642e242464528efd83c867ed22aa1b744d12ff74676f262 | First SSH exit7 handled; next local spawn fails; full chunk log retained |

The last case's normalized record is205346 bytes, SHA256
`732a28d5efb8db34122d73dab221829ffcea02e8019fb397fa6747bdaef4c8d1`.
Its actual regular0644 log
`config/.confctl/logs/2026-10-13--00-01-13-confctl-test-connection.log`
is67632 bytes, SHA256
`28a6da6a08b1d52498c0e5c21f66c83f70e8cbebb1386f75e65eea8e869b9e4c`.
Lines21–29 contain the SSH Running line, separate stdout
`[cb349d58] \tfinite stdout\n`, then five stderr log entries of payload
length16384/16384/16384/16384/1, Finished exit7, and the next
`[86038588] Running cat /proc/uptime\n`. There is no Finished for cat.
The stderr is32768 `P` bytes, one `M`, then32768 `S` bytes; the third
chunk begins with M. Diagnostic stdout omits M using exactly
`\n... omitting 1 bytes ...\n`; the log retains it. No final summary follows
the local spawn error. The two isolated cat-failure logs end in the same
Running-without-Finished phase; their hashes are respectively
`cec295f0dd772c150d6a9f3c63a1d9c1a5e66d78207a4ba3d593874e3db68d78`
and `40477f4c615321453324c55513f2130b5d75d1d9419cf67b676092ed555f6357`.

These are observations of the selected disposable fixtures, including their
actual shell/tool environment. They do not establish real SSH, arbitrary
signals, native encoding, invocation cancellation or universal scheduling
equivalence. Event fields describing a self-signal are not a recovered kernel
wait status: use the actual original CLI diagnostic to select15/2/9.
The combined filter case still does not independently establish every attr/
negative-filter rejection (S1A-A1); storage-sensitive ref prerequisites remain
(S1A-A2). Those limits survive this supplement.

## Source owners and the demonstrated seam

Source roots used here are:

- R: `/nix/store/687gh0mm2wkglzjadgchdnymam67jm9a-source/lib/confctl`.
- T: `/nix/store/bynmn4awmv94frj6q2mphvmxggdpwih2-confctl-deps/lib/ruby/gems/3.4.0/gems/tty-command-0.10.1/lib/tty/command`.
- G: `/nix/store/403r87cdqmfbzz9vignz8mdycivk99ls-go-1.26.5/share/go/src`.
- C: the verified confctl worktree, baseline e544, with the accepted immutable
  snapshot `/nix/store/91d63v3xas3cqqw1mr9shr0rm9df15sg-10wgv2q8s2511qib7xn6ixmbj951zj3n-source`
  as the existing package/source nomination.

| Owner | SHA256 | Relevant source boundary |
| --- | --- | --- |
| R/system_command.rb | 4695f3518c75003940dcd1ecb558247648271cfb6d61287dda34d5787ca02493 | TTY::Command output Logger.instance, color false |
| R/logger.rb | 411807c834b088e470536b86e138b6d6949ad9a7e2fafa8d94ee5ec6af8b3217 | Each write under mutex, IO write and flush; no reassembly |
| T/process_runner.rb | 5d63130809b415a8ddc4080a4f159ca2fc489938933a768cc69cea28339ef773 | run!40–60; stream callbacks127–154; readpartial165–193; waitpid196–200 |
| T/printers/pretty.rb | 3830490db9cf3f16405cb0d0c35b337e6c8aa7202d1461a8dc70ea5de35747d0 | Start14–18, chomp per chunk20–28, exit30–40, prefix/LF46–55 |
| T/truncator.rb | c8682a19c12e840c3dce6b1db08191a4c0ed62cb92aa572e31876f0f18ed36a1 | Result stderr prefix/suffix32768 and skipped-byte marker |
| T/exit_error.rb | fbdfe88194096b17d576ee0a4777bece343c185475089e9aa917af70ec1884de | Diagnostic template and strip/Nothing written |
| T/child_process.rb | 2b07c87294027065994a692128387f56c3f7e3974922377fe809ff129fa9f40b | Separate pipes; Process.spawn command-string route |
| C/internal/core/process.go | 831f2bcbe24c4987ba3d85e1b5bd2d7497bada5202dc22cf26755daaf1bdab59 | Result and Process63–106, two aggregate buffers, one Wait |
| C/internal/core/log.go | 60929ec12c368d837c2635271d940a4ba6dfc236d70ff3a3599a5890ed77106d | logText lock; processLogFinish33–52 aggregates each stream |
| C/internal/core/engine.go | 244026dd601f6f26b80a7617a63300644bea0ca0b59f4529f91139ed11b9cf7b | Engine.Process57–62, ordinary evaluator consumer |
| C/internal/core/inputs.go | a029837cf7b00a909cc8e6a5b6235ee1741b7aeb88f05588c28646068576c121 | inputCommand106–119 and shared finish consumer |
| C/internal/core/cancellation_linux.go | c13da67bbeb71233b4789cab7cacdcf7ebf3e0f9e7a052ed767076fc02c4be30 | Existing prepareChild/bind/finish and cancellation ownership |
| G/os/exec/exec.go | 0bbfd988045f66e78e7416a1a0d47016ea966c65323d2c6ca7a18cdf4b7b5df0 | writerDescriptor io.Copy; Wait922–960 |
| G/io/io.go | 3945d328a9072e4f5970b7d4bc0eb834eec29fd22889a1ed9f3fb76ad41c3274 | Copy/WriterTo/ReaderFrom dispatch and read/error order |
| G/os/file.go | 85a4adcd383c9947d6133b65ccd01e95b68ce1d07b8474b7b7aad8ca9f3b8139 | WriteTo265–294, genericWriteTo hides source WriteTo |
| G/os/zero_copy_linux.go | 6cada0ec33a15bc5be2710cf5404977d774525dc5150071d08f1e05f104c5e61 | writeTo18 onward; syscall.Conn eligibility124 onward |
| G/os/exec/lp_unix.go | 5ee781400e1f04ffea869496f161555f31d1af0ca521fb77ef16f54522808746 | Literal PATH search returns typed ErrNotFound after no executable |

These Go identities nominate the inspected Go1.26.5 Linux source route; they
are not an executed compiler or pipe attestation. Ruby source/load-path
nominations likewise do not prove arbitrary loaded-feature or patched-image
equivalence. Actual original observations remain bound to their recorded side.

TTY logs Running before spawn. Its two threads call
`readpartial(16 * 1024)`, immediately passing every positive read to Pretty.
Pretty applies chomp to that one chunk, prefixes one tab and UUID, and appends
one LF. It neither waits to make complete lines nor assembles full-size blocks.
Stdout is retained whole; stderr's diagnostic truncator is separate from the
full chunk log. After both read threads join, waitpid2 returns exitstatus or
termsig, then Pretty emits Finished. A spawn/read/wait exception skips Finished.
Ruby cleanup in ensure is source context only and is not a mechanism to port.

Current Process retains both complete buffers and exposes no read boundaries.
Current processLogFinish emits whole stdout then whole stderr. The discrepancy
cannot be repaired in a pure Result formatter, by selecting a smaller finished
substring, or by appending historical chunk-shaped lines afterwards. A read
boundary is necessary; it must be the candidate's own actual reads.

## Accepted bounded owner expansion, design only

The [stream-owner disposition](evidence/stage3-s1a-stream-owner-disposition-v1.json)
is6166 bytes, regular0644, SHA256
`5f8948f404fd0266d8f6b61398e441f095c4718b971234977ee90c558388d732`.
Lead independently inspected the pinned dispatch and TTY owners and accepted
this per-call boundary as design only. It is not source or runtime authorization.

Keep all files and interfaces from the accepted leaf brief. The only additional
production edit beyond its two private Result metadata fields is a small
per-call branch inside the existing Process owner. Add no package, public
stream API, engine-wide option, context key, mutable global or generic runner.

Retain public `Process(ctx, root, argv, input) (Result, error)` as a thin
call to one private `processWithTestConnectionLog` body with a nil
`func([]byte)` callback. Move the existing body once; do not duplicate its
process lifecycle. With nil callback, retain the exact two bytes.Buffer
assignments and every current operation/error/result path. With a non-nil
callback, replace only cmd.Stdout/cmd.Stderr writers with two distinct
leaf-private `testConnectionCapture` values pointing to those same buffers.
The private type and methods belong in the already nominated
internal/core/test_connection.go; their focused tests belong in
test_connection_test.go. The two existing metadata additions remain private:
numeric signal from the existing WaitStatus and the actual single Wait error.

Each capture value has a named, unexported buffer pointer and synchronous chunk
callback. Do not embed bytes.Buffer (which could promote a different ReadFrom),
and do not implement syscall.Conn or WriterTo. It implements io.Writer and
io.ReaderFrom. ReadFrom performs real Reader.Read calls with a fixed16384-byte
buffer. For every positive n, append those exact n bytes to its aggregate and
invoke the callback once before the next read. Process positive data before a
simultaneous error; EOF ends successfully, other errors return unchanged to
os/exec's existing copy owner. Never fill a short read, split an already read
larger block into invented reads, coalesce, line-scan, trim the aggregate, sleep,
reorder streams or replay known original lengths. Write records its one
supplied slice as one callback; production chunk sizing comes from ReadFrom.
The synchronous callback must consume bytes before buffer reuse and retain no
mutable slice alias. Each stream has its own buffer and copy goroutine.

This is reachable through the pinned ordinary os/exec mechanism:
writerDescriptor sees a non-*os.File writer, creates its existing pipe and
copy goroutine, and calls io.Copy(writer, pipeReader). The source *os.File
has WriterTo; Linux's optimized path cannot use this sink because it is not
syscall.Conn. File's genericWriteTo hides its own WriterTo and re-enters
io.Copy, which selects the sink's ReaderFrom. Merely using io.CopyBuffer or
wrapping Write alone would not establish this read bound. No explicit
StdoutPipe/StderrPipe, extra goroutine, extra pipe, second wait, custom poll,
WaitDelay, group, signal handler or cleanup algorithm is introduced.

Keep prepareChild, input=nil empty-open pipe, inherited environment/CWD,
Start, group.bind, cmd.Wait, group.finish, ProcessState interpretation and
public return behavior in their original order. Results retain all stdout
and stderr, with no new memory cap; the new working storage is two16KiB read
buffers, not a retained chunk event queue. The nil callback is the default
for every current caller, including RunMachine, Engine.Process, inputCommand,
status, evaluator and extension service. Their bodies and processLogFinish
stay byte-exact. No callback is installed in Engine or inherited by Nix calls.

The new leaf's production deps.Run keeps its accepted
`func(context.Context, string, []string, []byte) (Result, error)` signature.
Supply a bound leaf adapter, rather than bare Process. That adapter logs
Running with the leaf's existing exact Shellwords display, invokes the private
body with its per-call callback, and applies leaf error/status classification
before logging Finished. Test injection remains per call, never global.

The callback passes one formatted chunk to existing e.logText. For the
observed ASCII/no-terminator and single-LF chunks this is exactly
`[ID] \tCHOMP(CHUNK)\n`; interior LF and all other payload bytes are retained.
The prior leaf-local Ruby chomp/strip nomination is unchanged; native
String/encoding, CRLF/bare-CR and multi-chunk LF corner cases are not newly
certified by these observations. No accepted input is rejected to shrink
that domain. Existing logText locking and write-error policy remain unchanged;
Ruby logger I/O-error equivalence remains unproved, not silently fixed here.

For a completed status, the leaf may reuse unchanged processLogFinish with a
local Result copy whose Stdout/Stderr are nil and whose ExitCode is the
leaf's display status. This emits only the existing Finished format/duration.
Never mutate the actual Result or pass the aggregate streams again. A spawn,
context or classified non-exit wait failure emits no Finished. The callback
logs bytes that actually arrived before failure; it does not erase them.
Normal completed host failures still lead to eventual successful invocation
and log removal. A later invocation failure retains all earlier chunk entries.

Equal read maxima do not prove equal reads. Go and Ruby can receive short
reads or acquire the log mutex in different inter-stream order. The accepted
large log happened to show stdout first and five stderr reads; the implementation
must not force that sequence. Later unchanged whole-record comparison decides
finite correspondence. A mismatch is preserved and returned to lead, without
sleep/warmup/retry, normalization expansion, resegmentation or removal of the
retained-log case. This design can represent the observed behavior; it is not
a source proof that the next candidate will reproduce it.

There is a further unchanged limitation in the pinned Go owner: Wait can
prefer a process ExitError over a concurrent copy error. Retaining waitErr
does not reveal an error already discarded by Wait. This proposal does not
add a second error channel or claim universal read-error/drain parity. Pure
ReadFrom tests prove propagation to its caller; leaf tests prove priority for
the actual non-exit waitErr it receives. If a later observation requires a
stronger simultaneous read/exit or log-I/O contract, return that precise owner
delta before authoring it. No additional Result field or cleanup authority
is implicitly approved here.

## Finite presentation decisions

After a run, priority remains: context cancellation; returned start/process
error; typed non-*exec.ExitError waitErr; then completed status. Classify with
errors.As/errors.Is, never message matching. A typed completed *exec.ExitError
alone is handled; it is not a spawn failure. A result lacking an ordinary exit
or numeric signal after those checks cannot be invented as a successful host.

For actual signalled children, use the retained numeric WaitStatus signal
only in this leaf's diagnostic and Finished display. The six selected originals
support15/2/9 for local and remote fixtures, CLI0, one failed host followed by
the next success, and the exact existing summary. Preserve Result.ExitCode
(Go's -1 for a signal), Signal text, Command, JSON/SDK payloads, public returned
error and every other caller. Do not parse Signal text, fabricate128+signal,
or convert ordinary exit143/130/137 into signal15/2/9. Other signals and
different shell/compiler/loaded-image routes remain source nominations.

For the exact local argv `["cat", "/proc/uptime"]`, a typed *exec.Error
with Name=cat and errors.Is(Err, exec.ErrNotFound) gets the leaf-local message
`No such file or directory - cat`. Pinned PATH search returns ErrNotFound
both when no cat exists and when none is executable; the two actual originals
select that same diagnostic. CLI retains the leading log-path line and
`error: ` prefix, returns1 and stops without summary or next target.
Do not relabel every EACCES/PathError, ErrDot, working-directory failure,
missing interpreter, remote ssh error or unknown wait error as this case.
The original nonexecutable fixture is not evidence for a general permission
fallback. Other spawn errors retain invocation-failure priority and remain
finite presentation gaps where uncharacterized.

Keep complete captured stdout for diagnostics and the existing Ruby strip/
Nothing-written nomination. Only diagnostic stderr uses the finite ASCII
prefix/suffix policy: at most65536 bytes is retained whole; above it keep
first32768 and last32768 separated by
`\n... omitting N bytes ...\n`, N=length-65536. Apply strip after this
presentation, not to the raw captured bytes. The three accepted boundaries
and distinct P/M/S body establish these ASCII cases. TTY's mixture of
bytesize/byteslice/String slicing is not a proof of multibyte or arbitrary
chunk/encoding equivalence. The chunk logger receives every full byte,
including omitted diagnostic bytes; it never receives the truncated string.

The summary remains exactly
`\nResult: S successful, F failed\n\nFailed machines:\n`, followed by
`  NAME\n` in encounter order. All255 is CLI0. Target stderr alone is
not failure, and successful uptime is not printed. No public no-ctty or
no-commit restriction is added; this is captured execution within the
complete test-connection leaf.

## Implementation inverse and verification brief

The application inverse is finite and reviewable: remove the private
Process wrapper/callback branch and restore the original Process function
header/body; remove the two separately accepted private metadata additions
when reverting the whole S1a unit; remove the new leaf/sink/tests and undo
only the previously nominated dispatch, availability, header and capability
spans. That restores the exact e544 Process SHA above. No common logger,
Engine.Process, inputCommand, cancellation owner, harness or dependency edit
is needed. Implementation must provide exact forward/inverse source spans
and unchanged-body checks before claiming this boundary met. A required
change elsewhere returns to lead rather than broadening during implementation.

Focused tests are prospective, exercise the actual authored code, and keep
source predictions separate from accepted original bytes:

- Exercise capture.ReadFrom with a scripted reader returning the actual
  five-length pattern and independent literal P/M/S payloads. Assert full
  aggregate65537, five exact log entries including M, separate stdout, and
  diagnostic truncation only. Also return short reads1/7/16383, interior LF,
  one trailing LF and no terminator; assert one callback per positive read,
  no forced full blocks, no empty EOF callback, no retained alias, correct
  byte count, and positive bytes before EOF or a distinct read error.
- Exercise pinned io.Copy from an actual disposable os.File pipe reader into
  the actual sink, with a finite test-owned producer and both ends closed by
  the test. Verify ReaderFrom dispatch, no syscall.Conn forwarding, complete
  separate payloads and per-positive-read callbacks bounded by16384. Assert
  conservation and ordering within each stream, not a predetermined pipe
  partition. This introduces no production goroutine or transport owner.
  A scripted reader also records every requested read size and refuses a
  request above16384. These tests exercise dispatch and actual read code,
  not a recreated chunking formula; they do not establish Ruby pipe scheduling.
- Exercise the leaf adapter and actual log file: Running precedes run,
  callback entries precede Finished, no aggregate duplication, and Finished
  uses only a local display copy. Test one missing-cat attempt after a
  completed large-output failure; retain the log and omit its final summary
  and cat Finished. Expected chunk lines come from the hash-bound actual log,
  with only existing dynamic fields treated by their existing owner.
- Test the six numeric signal outcomes and ordinary7/255, followed by the
  next host, with independent literal diagnostics/summary from accepted
  originals. Test ordinary143/130/137 remain ordinary statuses. Inject
  cancellation together with signal/nonzero/ExitError, returned spawn error,
  non-exit wait/copy/WaitDelay error, and absent status: invocation failure
  must win, prevent a next target and omit summary. A signal-bearing Result
  must retain its original public fields and marshaled JSON.
- Test typed local cat ErrNotFound and the nonexecutable PATH case, plus
  error text lookalikes, other command names, ErrDot and permission errors
  which must not receive the local mapping. Disposable actual-code Process
  tests selected later prove single-Wait metadata propagation and old
  default results; injected statuses alone do not establish kernel behavior.
- Run actual Main with finite disposable Nix/SSH/cat tools for full header,
  evaluation-before-target order, retained/removable logs, CLI code and
  separate streams. Include accepted signal/spawn/ASCII boundaries and the
  existing complete selection/prompt matrix. Existing default Process,
  status, extension, input/log, registry and CLI tests remain regressions,
  not assurance supplied by the new sink tests.

No test runs a real SSH destination, host cat, credentials or host profile.
No source/helper fixture is an original merely because a unit test passes.
Tests must not populate Expected or replace any retained record. Do not make
the real-pipe test assert a scheduler-dependent fixed partition; that belongs
to the separately selected unchanged original/candidate comparison.

After lead accepts this supplement and assigns application source, keep one
coherent intended S1a functional unit, subject such as
`core: implement test-connection with captured command logs`, explaining
why per-read logging is required. No source split, history rewrite or hook
exception is inferred. The accepted quick environment remains the cached
experimental Go1.26.5 shell, offline, GOTOOLCHAIN=local, GOPROXY=off,
GOSUMDB=off, exclusive GOCACHE/GOTMPDIR and existing module cache. Select the
actual focused names after authoring, using the prior core/CLI test command
plus the new capture/metadata tests, and core/CLI vet. Use repository formatting
and active normal Ruby/Nix overcommit hooks; a temporary commit-message file,
wrapped informative rationale, and the normal commit policy remain required.

Quick-checked intended committed/frozen source requires independent final
review before longer operations. Parent assigns eligible retained reviewer0
Astra/xhigh/read_only, with all four affected lanes: correctness, architecture,
scope/proportionality and risk/compatibility. Review the io.Copy dispatch,
actual-read claim, typed error priorities, no duplicate logs, default-consumer
body/inverse proofs and retained limitations. Earlier I2/I3 or original-fixture
review does not certify this new Process seam. No review is selected here.

Broader root tests/vet/race, compat tests/vet, default Ruby checks, exact-head
normal/fixture package/ELF/content acceptance, installed116 and retained finite
I3 regressions are separately selected after source review. Use fresh
Luna/low watchers for long or uncertain operations. Candidate S1a capture
then uses the identical47 accepted case bytes/order/FixtureSHA and the existing
installed compat --observe route, with separately frozen exact tools/aliases,
environment, CWD, deadlines, source/package binding and fresh exclusive roots.
Reuse the originals without recapture. No new recorder/framework is needed
by this design; any necessary private preparation remains a separate assignment.

Parent must accept complete candidate raw/normalized pairs, full native outer
argv/env/CWD/stdout/stderr/status, all event/counter/state/mode provenance and
current source/config/index/doc/package guards before selecting a separate attached
comparison of the two existing records. The unchanged imported Load/Normalize/Equal
and complete same-side recomputation remain the owners. The only cross-side
identity exclusions are ConfigRoot, RunRoot, SourceRevision, Executable and
ExecutableSHA256. FixtureSHA, ordinary log whitespace/chunk lines, streams,
event argv/order/occurrence/StdinMode and complete state remain compared.
Do not substitute a TEMP comparator, expected copy, reference alias, stream
sort, truncation normalization or special large-log exception.

Stop and preserve the first controller, guard or correspondence failure;
parent disposition precedes any further attempt. Ordinary harness deadlines
and sampled-owned-tree cleanup remain the characterization owner. No borrowed
private observer TGID/task/pidfd/no-ctty/P_ALL-ECHILD guarantee, quiet-timeout
success inference, new autokill, supervisor or production containment follows.
The observed47 runner completion is not a present live-process inspection.

## Acceptance, compatibility and remaining gates

This proposal closes the design nomination for the observed signal/spawn/
ASCII diagnostic values and proposes an actual-read mechanism capable of
representing the retained log. Lead accepted the Process callback/sink design
boundary; parent acceptance of this completed supplement and a separate source
assignment are still required before implementation. The later candidate must still
establish finite correspondence, especially actual retained chunk boundaries
and inter-stream order. No scheduler, Ruby native String, multichunk LF,
encoding, ambient COLUMNS, malformed-input, log-I/O, combined read/exit-error
or arbitrary compiler/loaded-image/lifetime guarantee is manufactured.

No migration, persisted schema, dependency pin, configuration policy, SDK or
site protocol changes. Deployment/default replacement is not selected.
Recovery means retaining failed evidence/logs and the operational Ruby path;
no automatic rollback, deletion or host action is added. Installed116,
M01–M10 and additional15 remain their separately accepted finite checkpoints.
G1 and carrier proposals remain held at their accepted hashes and prerequisites.

The [I2 disposition](evidence/stage3-i2-containment-assessment-disposition-v1.json)
remains authoritative: native optional commit is blocked; supervisor/cgroup
mechanisms were declined, with no further search or signal-state repair.
Real Nix/Git/editor/index/hooks/ctty/job control/inherited signals/cancellation
acceptance is not gained here. Serial/interactive/parallel ssh, cssh and later
units remain separate. This supplement establishes no default, merge, deploy,
readiness-for-use or lifecycle milestone. Session stays open.

[Stable session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/)
