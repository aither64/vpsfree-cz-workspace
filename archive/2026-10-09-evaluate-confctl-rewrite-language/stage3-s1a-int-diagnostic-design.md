# S1a INT diagnostic: existing Result propagation

This design nominates one private diagnostic observation of the accepted
test-connection-remote-signal-int case. It supplements the
[complete leaf](stage3-design.md#s1a-complete-test-connection-leaf-design) and
[original-observation supplement](stage3-s1a-observation-design.md).
It does not repair the failed comparison or assign implementation, preparation,
checks, review, build, capture or comparison. Parent inspection and acceptance
of this document precede any private adjunct assignment.

The [lead disposition](evidence/stage3-s1a-int-mismatch-owner-disposition-v1.json)
is regular0644,3268 bytes, SHA256
33cd16dc20af9fac4b9d48cdf9bb620193a0db253dffcf93ef5ac99d44c001d7.
It selects the existing Result/deps.Run seam as sufficient for this FIRST
observation. No production change or additional Process.Wait instrumentation
is selected. Ordinary0 with nil waitErr has no available raw WaitStatus through
that seam; absence must remain explicit.

Session current, absent DEV_SESSION environment pair, trusted workspace binding,
native architect0 thread01a12199-9e12-7fb2-9ffa-9bfff18c2b53 and live ready
Astra/xhigh/design/workspace_write settings were verified for this work.
Roster revision is only an observation. Only this new document is authored;
the six held design documents and every old packet/dictionary remain exact.
Portal registration stays held. This planning supplement selects no review
or lifecycle operation.

## Evidence and the question this observation can answer

The completed receipts remain the acceptance owners:

| Receipt | Bytes | SHA256 |
| --- | ---: | --- |
| [Correct original-tools package](evidence/stage3-s1a-original-tools-package-acceptance-v1.json) | 46614 | bb610e426e964ebf5b318cc9d712012c3973df2b31d75886890c9249296d131e |
| [Candidate47 capture](evidence/stage3-s1a-candidate-acceptance-v1.json) | 1038297 | 45b8c0e36d608ee80c44ac987f0b2b000e055267c0a8c8d60d053b37ccaaad66 |
| [Actual47 comparison result](evidence/stage3-s1a-two-record-comparison-result-v1.json) | 31875 | fd011ccda7b22b7c50465eacbf2fce505a64f5358ce12b3e6169b2e169b2576b |

These were fully read during the accepted source assessment. Parent certifies
47 controllers0,94 records,183 actual events,182 counters,12 retained logs,
1514 candidate and1514 original inventory rows, and26653 current guard rows.
This design does not claim another independent full census. Actual attached
comparison processed all47:46 matched; remote INT differed only in Stdout.
Native exit1 and11.026084365 seconds are verification evidence, not performance.

The immutable case is
/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-s1a-original-preparation-v1/cases/test-connection-remote-signal-int.json.
Its complete bytes and FixtureSHA256 are
b6a4bcd5ebc532fa654ca524991b572666bb24846df5d5f6f64439f89a44dfc8.
The original pair is beneath
/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-s1a-original-capture-v1/test-connection-remote-signal-int-2994541034;
the candidate pair is beneath
/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-s1a-candidate-capture-v1/test-connection-remote-signal-int-1683818984.

| Complete record | SHA256 |
| --- | --- |
| Original raw.json | 65dde1114c2b3488de6749f5c3e55fa0b9ad781c3c8d01c988272e721f671d5f |
| Original normalized.json | d93e53c6980b1d25df487f7371f1583e9c5c9cd837fef12232587a0227215619 |
| Candidate raw.json | 20af5e136b8630c9ded8122424818303b6861b83ce3a74a83dc363b91f7b3dec |
| Candidate normalized.json | f451230070304e7af65b40cddecaa352aa542ebb9c459c5e380079abc452e161 |

The assessment fully read/hash-matched these records. Original stdout300 bytes
reports status2 and one success/one failure; candidate stdout50 bytes reports
two successes/zero failures. Both CLI exits are0, both stderr streams empty,
both actual traces include the signalled request and subsequent target, and
neither invocation retains a log. The12 other logs matching supplies no missing
status/log for this case.

Fixture-tool writes its INT/exit0 event before unchecked Kill(self,SIGINT),
then returns event.Exit and main calls os.Exit. That event is pre-signal rule
metadata. TTY's result2 comes from exitstatus || termsig of its waited command;
ordinary2 and termsig2 are not distinguished by the old diagnostic. No proven
race, ignored signal, Kill errno, inherited disposition or historical raw
WaitStatus follows. Current product classification is correct for actual
ordinary0. Numeric signal2 or ordinary exit2 should be a handled failure2;
caseID, fixture Signal text and event exit must never override actual Result.

The proposed observation asks what the actual Go leaf receives from its
unchanged captured-process adapter and what the unchanged classifier/leaf then
does with that Result. It cannot recover the old child's native status or
prove why two old executions differed. An observation of status2 with the
expected diagnostic is inconclusive about the historical mismatch; an actual
ordinary0 is retained as success, not relabeled a failure or remediation.

## Exact source and smallest private unit

Product baseline is bbde13f86ff6dae3f63c3b4de7ad5446a2907851, parent e544,
with accepted607-file source image and the accepted two-test-owner Bash
portability remediation. A Git head alone is not the full byte binding.
The completed package's actual local source image is:

/nix/store/cskmvrm8yia0yzknsh8k8kd7dh9mv3a1-8fjgd812bvxvj64k5bay6zpar46dj1br-source

Its nomination comes from the accepted original-tools package derivation;
the seven source owners below were independently hash-matched to that image
and the released current source rows where applicable. Source607 is the
protected source universe, not a claim that the proposed compile snapshot
copies every repository artifact.

| Source owner relative to that image | SHA256 |
| --- | --- |
| internal/core/process.go | 3b9f3b2d355a5e2d9686fa1b1cc33ec7374ce267282cce4f66630153a73edc0c |
| internal/core/test_connection.go | 92c6fbaf34d6beaa713e2743fb3e140880c08d8da7efa6efa05d672b34323829 |
| internal/core/test_connection_test.go | 5ea634f7bba28baf5eb463e1705b5fa236fe65d986d5bffe6398ee9c568e9f4b |
| internal/core/engine.go | 244026dd601f6f26b80a7617a63300644bea0ca0b59f4529f91139ed11b9cf7b |
| internal/core/cli.go | 9c435f9f0d53377c3a3034b6e0dd42b11a99a7249df3084b2fd238a3806f4fcc |
| internal/core/log.go | 9637a5651a8c9b12818d6ca76270ef7367fb69fa1aa3750cdf067912725c9692 |
| go.mod | f69c5a3766f7c5fddf6489e8c99591a86f63068a6180d2f10c11370a81659004 |

The only authored Go file is prospective
source/internal/core/s1a_int_diagnostic_test.go, package core.
It contains a bounded TestMain entry, private recording helpers and focused
pure tests. Existing production and test files remain byte-exact.
No Process field, signature, Wait statement, default consumer, module,
serializer, application command, SDK or public flag changes.

Parent preparation constructs a NEW private compile snapshot: unchanged go.mod;
all existing .go files directly in internal/core, internal/cli, internal/git,
internal/inputs and extension; the existing ordered_lock.NOTICE/LICENSE and
applicable repository/hook instruction/configuration files. Preserve relative
paths and bind the exact finite copied list from source607 before copying.
This includes the real current core tests and their compile dependencies.
No blanket repository copy, Expected, tests/compat reference tree or testdata
copy is needed for the selected pure adjunct tests. No go:embed or existing
TestMain/init declaration was found in these nominated Go directories during
the static read; parent must recheck the accepted exact list. No existing
unselected tests run. A newly needed non-Go resource, dependency, TestMain
conflict or additional source owner returns before widening.

The root module remains github.com/vpsfreecz/confctl, go1.23, with no new
require/replace/go.work. The adjunct does not import the separate compat
module: installed compat owns fixture initialization and launch. This avoids
a private normalization/plan implementation and avoids application go.mod
adaptation. Parent records copied modes separately from source-image modes;
a source-byte match is not a whole-tree/stat/Git-index equality claim.

Prospective absolute roots, all NOMINATIONS rather than current absence claims:

| Name | Literal path |
| --- | --- |
| P | /tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-s1a-int-diagnostic-probe-v1 |
| A | /tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-s1a-int-diagnostic-preparation-v1 |
| B | /tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-s1a-int-diagnostic-build-v1 |
| E | /tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-s1a-int-diagnostic-capture-v1 |
| O | /tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-s1a-int-diagnostic-outer-v1 |

P/source is the compile module. B/bin/confctl-go-prototype-int-diagnostic.test
is the newly built test executable. A is parent-owned preparation/guard
metadata; B owns exclusive caches, build/check evidence and ELF; E is the
initially empty harness evidence parent; O owns the single attached native
operation's outer evidence. Parent must establish absence including dangling
symlinks, ownership and real directory boundaries before creating any of them.
All old P/A/B/E/O/Q roots remain immutable and unused as destinations.

Implementation inverse is deletion of the one added private _test.go from
the bounded private snapshot; it restores every copied source byte. This is
an inverse nomination only. It is not permission to remove the private root,
delete artifacts, alter shared Git or perform session cleanup.

## Entry route, full leaf and explicit startup differences

Compile with go test -c. The new TestMain intercepts exactly the raw argument
vector ["test-connection","-y"] BEFORE m.Run/flag parsing. That branch calls
one diagnostic entry and exits with its result. It must not call m.Run,
testing.T, a subprocess test, another copy of itself or core.Main. Thus
installed compat can execute the test binary directly with the original
unchanged case argv; no executable wrapper or rewritten case is needed.

The normal quick-test branch accepts the explicit Go -test.* invocation
produced by the selected quick command and calls m.Run once. An unexpected
non-test invocation refuses before any fixture child. A missing diagnostic
environment with the exact leaf argv also refuses. Keep this routing local
to the private test binary, with pure routing tests. Do not add TestMain to
the product or another package.

For the exact diagnostic branch:

1. Validate the fixed argv, original case nomination, real harness-created
   run-root relationships and complete declared child environment before the
   first tool. Validate COMPAT_CASE as the unchanged installed harness's
   serialized case, not as the original pretty JSON. Both accepted copies of
   that serialized case.json have SHA256
   b3d3e1118f3bd535a11dca720c24eab081c87a29cf0760469c775d5d6d34246d.
   The original source case hash stays b6a4bcd5...; do not confuse the two.
   Validation reads/hashes bytes and identities only; it does not open Expected
   or implement Load/plan/rule matching. The parent separately binds the exact
   original case passed to compat.
2. Use cli.BuiltinRegistry().ParseGlobals and Parse on the complete original
   argv; check availability and the exact TestConnectionHandler, no help,
   yes=true, no operands. Do not construct an Invocation by hand.
3. Call core.New with context.Background in the harness-supplied config CWD.
   Set Color from parsed globals and Yes/ShowTrace from the actual invocation
   exactly as the current Main leaf setup does. Leave Inventory and
   SettingsCache nil. Call OpenLog("test-connection") and
   LogTestConnectionCLI(inv). Do not seed machines or settings from a fixture
   decoder or from either old observation.
4. Invoke e.runTestConnection(inv, os.Stdin, the recording output writer,
   testConnectionDeps{Run: recordingRun}). recordingRun delegates exactly once
   to e.testConnectionProcess for each actual leaf call, captures metadata,
   then returns the original Result value and original error unchanged.
5. Finish the existing log lifetime with CloseLog(leafErr == nil), as for this
   leaf in Main. Do not add log retention for a successful invocation or
   remove a failed log. Record final leaf error/output and write the side
   diagnostic. Any adjunct guard/write/close failure makes this diagnostic
   operation incomplete; retain the actual output and partial artifact.
   A leaf invocation error remains a diagnostic failure, with no synthetic
   successful summary or subsequent target.

This calls the real selection, filtering, ordered machine iteration, target
argument construction, sink and captured process. Machines(false) with nil
caches runs source-derived rules0,1,2 in order: settings/max-jobs auto,
settings/max-jobs7, then impure machinesJson build/max-jobs7. It then calls
rule3 for signal.example and rule4 for later.example. All five rules are
nominated to execute; none is deliberately omitted. Rule bodies, timeout
flags, fixture stdout/stderr, occurrence1 and empty-open stdin stay exact.
Only the two target calls cross deps.Run; the three Nix results are observed
through their actual traces, not invented Result rows. A pre-target failure
can leave later rules unexecuted; preserve that fact and reject completion.

The private test startup, imported test packages and TestMain are different
from the installed executable. The branch omits cmd/confctl-go-prototype/main.go's
Notify/cancel/outer130/143 logic and core.Main's registry discovery, generic
dispatch and error/help wrapper. No signal handler is installed or repaired
to imitate them. The exact branch uses the real builtin parser and leaf setup,
but does not certify those omitted paths. Its core.New/evaluation path is
executed, not mocked; no Nix preamble is deliberately skipped. Unexpected
leaf errors are recorded with their actual type/text and a diagnostic failure
exit rather than reproducing Main's unexecuted generic error presentation.
The installed candidate, original and this private test image are three
distinct identities. No output from this test replaces either comparison side.

## Recording contract at the accepted seam

Keep an invocation-local slice of target records; no global hook or registry.
For each recordingRun call, copy the literal argv and nil/non-nil input state
before delegation. Forward context, root, argv and input unchanged. After the
one actual e.testConnectionProcess call returns, snapshot:

- one-based target ordinal, literal argv, root, exact input bytes and nil flag;
- Result.ExitCode, private numeric signal, public Signal text and Command;
- full separate Stdout/Stderr as owned byte copies, with no strip/truncation,
  whitespace changes or stream merging;
- runErr and Result.waitErr independently: null versus present, actual dynamic
  type, actual text, errors.As classification for *exec.ExitError, plus
  errors.Is flags for context canceled/deadline and exec.ErrWaitDelay;
- ctx.Err() at this point, and the actual return pair from the existing pure
  testConnectionStatus(ctx, argv, r, runErr): numeric status only when its
  error is nil, otherwise null plus typed classification error.

Do not replace runErr with the classification error. Return r,runErr unchanged
to the leaf, including original stream slices/private error object identity.
Only the side record owns copies. The classifier is evaluated for observation;
the leaf still performs its own unchanged call. Background context does not
supply invocation-cancellation coverage. Error text is evidence, never a
classification or acceptance predicate.

If errors.As(waitErr, &exitErr) succeeds AND exitErr.ProcessState is nonnil,
inspect its actual Sys() once. Only an actual syscall.WaitStatus assertion
sets raw_wait_status.available=true and records its numeric value plus
Exited/Signaled, ExitStatus/Signal and related ordinary state fields.
Otherwise set available=false, value=null and an explicit reason such as
no-exit-error, absent-process-state or non-wait-status-system-value.
Nil waitErr with ExitCode0 MUST be unavailable; do not infer raw zero bits
from public fields. Distinguish an ordinary exit2 from termsig2 when actual
available state permits it. No second Wait, waitpid, process query, signal
lookup or Status constructed from case rules/text.

Capture the leaf's actual output bytes with a small writer that forwards
each Write unchanged to os.Stdout and retains only the successfully written
bytes and any write error. Record the full leaf stdout, write sequence and
final leaf error. Nominate a separate summary field only as the unchanged
suffix actually beginning with the leaf's fixed LF+"Result: " write, including
subsequent Failed machines lines; retain null if absent. This is display
extraction for the side record, not a new status decision. Preserve the full
raw bytes so an extraction error cannot conceal output. No invented count,
forced failure, formatted replacement summary or normalization is allowed.
Record any short/output-write error separately and refuse acceptance even if
the product leaf ignored the writer's returned error.

Use one exclusive regular0600 side file:
HARNESS_RUN_ROOT/int-diagnostic.json, outside config, trace and request-plan.
Derive HARNESS_RUN_ROOT only from the validated COMPAT_ROOT/config and other
existing harness path relationships under E; never from a process/PID lookup.
Open it O_CREATE|O_EXCL|O_WRONLY|O_NOFOLLOW before the first tool, hold the
descriptor, and encode the final finite private record once after the leaf.
No directory creation by the adjunct outside its existing log owner.
An empty/partial side file on failure remains evidence and is not accepted.

Use standard encoding/json and byte-slice base64 for lossless diagnostic
streams. The small private record names its purpose, baseline bbde, original
FixtureSHA, actual argv/environment/CWD, target rows, output/summary, final
errors and a completion flag. This is a private adjunct result, not a harness
Observation schema extension. Parent binds its exact full bytes/hash/mode to
the freshly built executable/source/commit; no self-referential commit hash
is embedded into the file being committed. No side record is written into
raw.json, normalized.json, a trace event or an Expected file.

## Unchanged fixture initialization and ownership

The installed controller is
/nix/store/4hnlqddzap2zalbjfcq6jdfcpk05w4hr-confctl-compat-tools-0.1.0/bin/compat,
SHA256 bf9dfb94e9cd511d15f4310253337eab256306db6da1cd491855bec589de0eee.
This is the accepted controller nomination, distinct from which fixture-tool
it launches. The sole tools directory remains
/nix/store/is6f59d03q32hnq10rp5y9dzhy8a0fy4-confctl-compat-tools-0.1.0/bin.
Its fixture-tool is2850264B0555, SHA256
eb97fa6a82ec45cb493259a1058e251fcb8d17bf197f18c97e528f4ee544cfbb.
Bind the actual nix/ssh links and complete selected tool inventory; no tool
copy, new alias, shell wrapper or substitute newer4hn fixture is introduced.

The unchanged controller --observe calls harness.Load on the exact case path,
Run/WriteFiles for the disposable config and case.json, PreparePlan for the
request files, Snapshot before/after, and Normalize for its record. Its
--observe branch does not open c.Expected. Relevant unchanged owner hashes:

| Relative to tests/compat | SHA256 |
| --- | --- |
| cmd/compat/main.go | 10027f4a7ddaf35a6726cf1615b2c17e29520ac78d7c50f4c10d566e8aed2d65 |
| harness/schema.go | a595877daee55255771290e7ff7f973097af84c3e6345fa1c998e9d62a8bbfb1 |
| harness/run.go | 0ef8bcbfeacb3de6a10f5114619ad5c84be33c32c23d9b9c148e2d2b1a85d43e |
| harness/plan.go | 0c623b576977548a28acfd9d7b9920d4d1d56517ed1db07af4e21235c2354fc7 |
| harness/ownership_linux.go | f2bedfdd0dcb7ab099d1f068f4f2760dd222c45f2663abf2d769b145deddf281 |
| harness/normalize.go | cf781ef29a989e8624ea129aa87dc4a9ebbcaf82cd7f2484532d76d2211f01de |
| cmd/fixture-tool/main.go | 2adf99b7491199f201eab2e8efb547d905a0dbaa10b1edfe4df60bf061b4e09e |

The three existing request-plan files are ordinary0644 and root-independent:
nix.json959B SHA1da855bb2e094c1d256cbe7713c0521ef2deb16898d0930696b6a64239faeda5;
ssh-8fe564ba53b4325752cd7bcaef5bebf987fe42c227e76d6cb299fc649c7aa311.json248B
SHAa1b8ac0d7ff1cf07b7bf4d2e2f54cc4be55a4af844b8fb3036cbcc0cea5f786f;
ssh-e93db5c3a01017fc0921635dc940e460a13d412575f566fa54fc8e37d25335d6.json293B
SHAb6f5bec8fa41a646229cf4538d5bfb9eba132bdaf978111b89518a0ec290ca77.
Parent binds fresh generated bytes to these accepted nominations; do not
copy a plan over the harness's output or create it with another serializer.

The expected finite complete trace inventory is five actual PID.json events,
plus the existing request identity counters with basenames:
210d3790ac996b42cd312a5ad1e69aadcd73858ec8b0ce9c65598fdb438479dc,
3a675ab65087f8f87c11ea60f19682333de95ceb0c5ac50ccd844ed4f0471f68,
4061b1923ef7232170f00f7d6989ea60fd87518421ccfc04470b6a0a550aa970,
92e55fa5d5fdaa7899f3522273238c2e617e86756a1995ca7872b8ce8c49e43e,
cd4727238b2bb23ff68f8fd12039cd78d8a963aef42619656800328a629d6072,
each with literal .count suffix, regular0600 and byte0x31.
Counter bytes have SHA6b86b273ff34fce19d6b804eff5a3f5747ada4eaa22f1d49c01e52ddb7875b4b.
Actual event PID/time values must be retained; old filenames are never replayed.
Parent checks the whole finite directory, chronology, rule indices0..4,
all literal argv/streams/CWD/environment/StdinMode and occurrence, not merely
a JSON glob or requested signal. This is the existing finite provenance check,
not a new fixture/inventory framework.

Run owns its30-second case deadline, actual launch/one wait, sampled owned-tree
tracking,250ms TERM/KILL escalation and500ms WaitDelay path. Its existing
finish can refuse leftover descendants/cleanup failure. The private leaf
still calls current prepareChild/bind/Wait/finish through Process. The adjunct
adds no deadline, new cancellation context, goroutine, wait, signal, polling,
PID handling or cleanup policy. Parent must not infer complete lifetime
containment from ordinary harness success. No TGID/task/no-ctty/pidfd/final
P_ALL-ECHILD contract is borrowed. Capture timeout/cleanup refusal is a failed
operation, not a diagnostic success.

## Preparation, commands and source freeze

Parent owns A and freezes the exact copy list, one new adjunct, module,
compiler/stdlib, tool aliases, case/serialized-case/plan nominations, docs,
configuration472/scoped11, current literal indexes and selected seven core/two
configuration refs. Preserve the old26653-row dictionary as historical; create
a distinct current envelope, with no active member-root traversal or stale
future-absence substitutions. The specifically released source-freeze-final.json
may supply old rows, not root-membership or closure claims for its still-open
authoring root. All other canonical refs are observations, not a blanket
stability predicate. No active G1/carrier/member root access.

P must contain one coherent private committed adjunct unit with exact source
provenance, test rationale and no copied .git or unrelated untracked content.
Suggested subject: "diagnostic: record test-connection result propagation".
Use the normal repository instructions and active declared hooks; commit
messages use a temporary file and git commit -F,80-column body. No hook bypass,
source-history rewrite, product commit or shared index change is implied.
Parent freezes the intended commit/tree, actual files/modes and separate
build-output identities; reverse removal of the one adjunct must reproduce
the nominated source subset exactly.

The pinned toolchain is
/nix/store/403r87cdqmfbzz9vignz8mdycivk99ls-go-1.26.5/bin/go.
Its link resolves to ../share/go/bin/go, whose bytes hash to
fa2a1305b160516f8170e74b076d475ca01ef8de3428b4c9c586c796d10529ed.
Bind the target bytes/type/mode, Go tool directory and selected stdlib source
in the future preflight; version strings alone are insufficient.

For quick/build commands, use CWD P/source and a cleared environment with
these exact nominations (P/B macros expand only to the literal paths above):

    HOME=B/home
    TMPDIR=B/tmp
    GOTMPDIR=B/tmp
    GOCACHE=B/gocache
    GOPATH=B/gopath
    GOMODCACHE=B/gomodcache
    GOTOOLCHAIN=local
    GOPROXY=off
    GOSUMDB=off
    GOENV=off
    GOWORK=off
    GOFLAGS=
    GOOS=linux
    GOARCH=amd64
    GOAMD64=v1
    CGO_ENABLED=1
    LANG=C.UTF-8
    LC_ALL=C.UTF-8
    PATH=/nix/store/403r87cdqmfbzz9vignz8mdycivk99ls-go-1.26.5/bin:/nix/store/kpw5lyh32ysqswlxhdhh9hgfqdkcm7rh-coreutils-full-9.11/bin:/nix/store/1sr8rmx4v0v994lkbzhwc1f0qr1gxxs9-bash-5.3p9/bin

Every cache/output directory is exclusive to B; no shared cache writer.
Root go.mod has no external module requirements. The nominated source/test
closure uses no import C; CGO_ENABLED=1 retains the accepted product setting.
No C compiler/toolchain change is selected: if this exact compile graph needs
an undeclared compiler or missing dependency, stop before adding tools or
falling back to CGO0/network. No Nix evaluation or package build is required
for this private Go test image. Private -buildvcs=false/-trimpath do not change
product flags or assert byte equality with the installed ELF.

Prospective quick/build argv, each separately recorded and selected later:

    GO test -buildvcs=false -trimpath -run '^TestS1aINTDiagnostic(PassThrough|Metadata|Absence|Output|Routing)$' -count=1 ./internal/core
    GO vet ./internal/core
    GO test -c -buildvcs=false -trimpath -o B/bin/confctl-go-prototype-int-diagnostic.test ./internal/core
    GO version -m B/bin/confctl-go-prototype-int-diagnostic.test

GO expands to the absolute pinned executable above. Formatting uses its
gofmt on only the new adjunct before commit. Pure tests must never select
the diagnostic leaf branch. Compile-only -c does not execute TestMain.
Do not run ./... or any old subprocess/CLI tests under this assignment.
Record actual full commands/env/CWD/stdout/stderr/native status and final
ELF/source bytes; buildinfo supplements hashes rather than replacing them.

The diagnostic binary name deliberately contains confctl-go-prototype so
unchanged Run labels it through its existing candidate source marker.
For the later operation, COMPAT_CANDIDATE_REVISION is the exact accepted
PRIVATE adjunct commit, not bbde. The side record and parent envelope retain
bbde as the product-source baseline. No raw marker is rewritten after capture.

## Focused tests and affected final review

The five nominated pure tests exercise the actual adjunct helpers:

- PassThrough: one delegated call, exact context/root/argv/nil input; original
  Result slices/private errors and returned error identity are forwarded
  unchanged while side copies remain independent. Two ordered calls prove
  ordinals and literal target arguments without launching either child.
- Metadata: synthetic ordinary0/2/130 and numeric signal2, typed ExitError,
  non-exit copy error, WaitDelay, returned invocation error and canceled context
  retain error-priority/status distinctions through actual testConnectionStatus.
  Labels explicitly say synthetic; none becomes an original or native outcome.
- Absence: nil waitErr/ordinary0, ExitError with nil ProcessState and other
  error types always record unavailable/null. Test the pure WaitStatus-field
  decoder with explicitly synthetic raw values, including ordinary2 versus
  signal2, without presenting those values as obtained from ProcessState.
  A real available ProcessState is exercised only if the selected later
  observation actually yields it; there is no quick child solely to get one.
- Output: full byte/whitespace/base64 conservation, exact forwarded writes,
  no reconstructed summary, absent summary and short/error writes; exclusive
  disposable side file, pre-existing/symlink refusal, encode/close failures
  and incomplete record refusal. These are finite private files, not original
  traces or Expected.
- Routing: exact leaf argv requires the frozen fixture bindings; pure -test.*
  route goes to tests; extra/non-test argv and missing bindings refuse before
  the supplied fake delegate. Guard validation never invokes a real process.

Pure checks may inject a fake delegate into the recording helper; the actual
diagnostic branch MUST hard-bind e.testConnectionProcess. No runtime flag
selects a fake result and no extra general execution interface is introduced.
Tests must not call Run/compat/SSH/cat/Go subprocesses, alter signal state or
open Expected. No test asserts that a rule requesting INT must terminate by INT.

After quick checks, intended private commit/freeze and parent preflight,
mandatory FINAL review precedes the longer/native diagnostic selection.
Parent assigns eligible retained reviewer0, currently ready Astra/xhigh/
review/read_only, without overrides, and revalidates eligibility. The four
affected lanes cover correctness, architecture, scope/proportionality and
risk/compatibility: exact pass-through/absence, TestMain route, real owner use,
side-path/type confinement, source/tool identity, honest source markers and
limits. This is a new private verification unit; prior product FINAL and
Bash step9 closure remain valid but do not certify it. No review is selected
by this document. Any new mechanism or instrumentation returns for design
disposition and affected review; it is not a step9 wording fix.

## One later attached operation and acceptance

Only after reviewed source/build/guard acceptance may the parent separately
select ONE installed compat invocation for the original case. It uses the
same --observe route, no registry/hook/site/realGit flags:

    /nix/store/4hnlqddzap2zalbjfcq6jdfcpk05w4hr-confctl-compat-tools-0.1.0/bin/compat
      --observe
      --cases /tmp/2026-10-09-evaluate-confctl-rewrite-language-stage3-s1a-original-preparation-v1/cases/test-connection-remote-signal-int.json
      --binary B/bin/confctl-go-prototype-int-diagnostic.test
      --tools /nix/store/is6f59d03q32hnq10rp5y9dzhy8a0fy4-confctl-compat-tools-0.1.0/bin
      --evidence E

CWD is P/source. Outer stdin is DEVNULL. Cleared outer env is exactly PATH
equal to the accepted coreutils-full9.11:python3.13.15:Bash5.3p9 path sequence
below, HOME=O/home, TMPDIR=O/tmp, LANG=C.UTF-8 and
COMPAT_CANDIDATE_REVISION=the frozen private adjunct commit:

/nix/store/kpw5lyh32ysqswlxhdhh9hgfqdkcm7rh-coreutils-full-9.11/bin:/nix/store/jy00n3jp5xj8s40n1fbldmkcr5n7avxc-python3-3.13.15/bin:/nix/store/1sr8rmx4v0v994lkbzhwc1f0qr1gxxs9-bash-5.3p9/bin

Run supplies the child environment itself: HOME,RUN_ROOT/home;
TMPDIR,RUN_ROOT/tmp; PWD and COMPAT_ROOT,RUN_ROOT/config; PATH,is6/bin;
CONFCTL_TTY=0, NO_COLOR=1, PAGER empty, LANG=C.UTF-8; COMPAT_CASE,
COMPAT_TRACE and COMPAT_PLAN at its actual created paths. The case env is
empty. There are no credential, agent, real-tool, extension, COLUMNS, signal,
GODEBUG or diagnostic-control env additions. Bind actual env rather than
claiming the private test passed through the installed package wrapper.
The harness supplies EOF to test-binary stdin from c.Stdin; actual target
Process input remains nil and creates the existing empty-open pipe.

Parent owns the exact operation record, fresh O/E absence/creation and
pre/postguard evidence. A fresh policy watcher may launch/monitor the attached
native operation after a separate assignment; retain actual native handle,
raw outer stdout/stderr and completion/status. Use the existing ordinary
attached recording route, no detached Popen, background retry, quiet timeout
or unselected autokill. No new recorder program is required by this design.
If the available transport cannot retain the complete attached evidence,
return before launch rather than adding a recorder/supervisor.

Require all of the following for acceptance of this finite DIAGNOSTIC:

- Parent source/ELF/Go/tool/case and current guard preflight passes; unchanged
  old originals/candidate/comparison and all held docs remain hash-bound.
- Actual controller completion and actual private-binary exit are separately
  recorded. OBSERVED alone is insufficient: normalized WriteFile errors are
  not propagated and ordinary child exit1 can coexist with controller0.
  Require completed regular raw/normalized records, full side record and
  their unique path/hash binding; do not infer success from transcript text.
- Exactly one fresh harness run root, source marker bound to private commit,
  exact original FixtureSHA and unchanged case/plan content; real CWD/env/argv,
  full raw streams and complete before/after state/modes/links. Parent can
  separately select its already accepted read-only same-side recomputation
  route; no Run, Equal or original recapture is hidden in that acceptance.
- Five genuine chronological events and five physical counters with the
  inventory above, full raw payloads and stdin modes; two target Result rows
  whose argv/order match the actual leaf calls and events. No status is learned
  from those events. Every unused rule/early failure is reported, never filled.
- The side record preserves actual Result/error/status/summary, states all
  unavailable raw statuses, and has no material change to the leaf's returned
  values/output. For a present ExitError state, typed raw fields must agree
  with that actual object. For ordinary0/nil error, raw status remains null.
- All final artifacts and outer native invocation/stdout/stderr/status,
  log disposition, side-file mode/type and complete capture inventory are
  retained. All preselected protection rows pass postreadback. File sampling
  and hashes are not an atomic snapshot or process-liveness attestation.

Stop/preserve the first guard/controller/adjunct completion error. No automatic
retry, fixture repair, case alteration, Expectation learning or selection of
another case. An ordinary0 or2 reported honestly is data, not a reason to retry.
A passing adjunct correctness gate does not assert47/47 equality. The genuine
46/1 result, including all old bytes and failed comparison status, remains.

## Decision limits and recovery

There is no unresolved choice about adding raw status for ordinary0: it is
unavailable, and extra Process.Wait instrumentation is expressly unselected.
Pending parent bindings are the private snapshot list/commit, executable hash,
exact current guard envelope and actual transport/operation selection; no
unmeasured identity is supplied here. Missing compiler/resource, source-seam
conflict or unsupported outer recording returns before expansion.

If the diagnostic shows ordinary0 and correct success presentation, it
supports propagation in this new test context, not the cause of the old
difference. Signal2 or ordinary2 with correct failure likewise leaves
historical non-reproduction inconclusive. A genuine Result-to-leaf
classification discrepancy can justify a later bounded source disposition.
Kill errno, inherited disposition, deeper native status, shell routing or
instrumented runtime evidence would require a NEW returned design and
selection. No source, fixture, normalizer or evidence change follows
automatically from either outcome.

No schema migration, public restriction, CLI/SDK/site/default change, package
replacement, deployment or mixed-version operation is selected. Recovery is
preservation of the private failure and operational Ruby, not automatic
cleanup or replacement of a comparison side. Installed116/M01-M10/additional15
remain their finite accepted checkpoints; complete S1a correspondence remains
unaccepted. I2 real optional commit, terminal/job-control/inherited-signal/
cancellation guarantees stay BLOCKED; no containment search is reopened.
Ruby remains operational, benchmark canceled, portal held and session open.

[Stable session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/)
