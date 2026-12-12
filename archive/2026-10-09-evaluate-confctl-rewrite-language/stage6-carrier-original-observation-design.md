# Carrier-env: accepted original57 observations and remaining design decisions

This is a design-only supplement to the [carrier helper proposal](stage6-carrier-env-design.md#helper-contract-and-smallest-implementation-boundary), held at
SHA-256 f85ee32f36e42fa7393c3cff52809af0b5e6d6860de8361b93001b27e1afc482.
It reconciles completed original evidence without editing that proposal or
authorizing application work. The four-owner unit remains cmd/carrier-env/main.go,
cmd/carrier-env/main_test.go, nix/modules/confctl/carrier/package.nix and the
bounded helper derivation in carrier/base.nix.

The accepted original57 corpus now establishes the finite outcomes below.
The previously nominated leftover correction is selected by the lead. Further
parser/runtime presentation corrections are **proposals requiring lead
disposition**. The candidate launch-path mismatch and selected-machine package
prerequisites remain open. This supplement does not make the unit ready for
source assignment, candidate comparison or production use.

## Evidence, provenance and what was read

The complete [original acceptance](evidence/stage6-carrier-original-acceptance-v1.json)
is regular0644, 596204 bytes, SHA-256
eaa22a7cef20b4043c848f9916ff9fcc05da2b5f2c2acaed2c53ee5ffb491d3b.
Its current source envelope at capture is
bbde13f86ff6dae3f63c3b4de7ad5446a2907851; the Ruby oracle is
cc40679d267165aecfa569128438bb55fe910268. The accepted private fixture root is
commit e35ccd55be10f025263241ace1de81dccacc5561, tree
54793fab1abcc35d445c1d45ddebb04f0c7972b2. These are distinct identities.

In this supplement, P denotes the literal completed preparation root
/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage6-carrier-original-preparation-v1.
The completed capture, outer and native roots are respectively
/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage6-carrier-original-capture-v1,
/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage6-carrier-original-outer-v1
and /tmp/2026-10-09-evaluate-confctl-rewrite-language-stage6-carrier-original-native-v1.
P and the separate -audit-v1 root are not those output roots. Abbreviations in
this document do not change literal recorded paths.

All 57 original case files, all 57 actual raw/normalized pairs, captured case
objects, the complete acceptance receipt and the required source owners were
read. The 114 pair files and 57 captured case files matched their receipt
hashes/sizes/regular0644 modes at this readback. All 57 original case files were
regular0444 and their complete-byte SHA-256 matched the corresponding raw
FixtureSHA256. No studied Load/Normalize/Equal, runtime or capture was run here.
The parent's wider certification remains attributed to the parent: 1392
capture/outer/native inventory rows, 26653 current guards, 276 carrier root
rows, eight audit payloads, complete physical trace/state membership, unchanged
same-side normalization and regenerated plans. This is not a second full audit
of those guards or of any active remediation root.

The accepted runner completed native exit 0; its 57 observe controllers
completed 0 independently of helper results. Helpers returned 0 in 28 cases and
1 in 29. There are 59 actual events (33 nix-env, 26 carrier-on-change), 59
physical counters and 15 distinct counter preimages. Five nominated callback
rules were unexecuted: CE11, CE12, CE48, CE49 and CE50. Do not promote those
rules to events. Native timings are verification evidence only.

The parent's complete maps in the acceptance receipt remain the authority for
every case pathname, raw/normalized hash, literal stream, mode, link and trace.
Original evidence is not Expected, a candidate output or compiled equivalence.
The older preparation metadata's unexecuted/pending wording describes that
earlier phase; it is not edited or retrospectively changed.

Additional fixed sources and receipts:

| Owner | SHA-256 |
| --- | --- |
| P/source-bindings.json | fd072db714fa1a78dccf84fed2cac7c72193862d716f7674aed30e5b4e1ab5f8 |
| P/prepared-argv.json | 34588f86326b506f11b7d610f15e1dca9b8d033781fa706e8f149a2a217f2970 |
| P/original-inverse.json | 527a404fb930d1e1cbf39d9bbeb48d0e413d4275bceb92f0065a254595cf1e60 |
| P/manifest.json | 94290b1ca5f6f527c99aacbbd5e4005f2f83271a7f3daaf2f52551a5c3e08bf4 |
| Immutable carrier-env.rb, all 81 lines | daf8a2023ac403886855629f6df2ab30e6efc7cd9b65525bd2c773d8ed53a3e2 |
| Immutable carrier/base.nix | bf90da75a018ae2bba4458feac649391788b6eee909f0ff9afe8ef1f102cf117 |
| Pinned Ruby 3.4.9 optparse.rb | 4f480370a8f6158d80c957d5ed381808c86285adff10de287221e3c97fa0ed90 |
| tests/compat/harness/run.go | 0ef8bcbfeacb3de6a10f5114619ad5c84be33c32c23d9b9c148e2d2b1a85d43e |
| tests/compat/harness/normalize.go, including Equal | cf781ef29a989e8624ea129aa87dc4a9ebbcaf82cd7f2484532d76d2211f01de |
| tests/compat/cmd/compat/main.go | 10027f4a7ddaf35a6726cf1615b2c17e29520ac78d7c50f4c10d566e8aed2d65 |
| [Leftover disposition](evidence/stage6-carrier-leftover-status-disposition-v1.json), 7780 bytes | 87174f725ed54c70c93cb37ab5cb2ad06c7c5b529758630251a6dc614296d34a |

The original source is under
/nix/store/687gh0mm2wkglzjadgchdnymam67jm9a-source.
The parser is
/nix/store/pnyd647xzsszp5r6vicpsl7q9fsz5xyk-ruby-3.4.9/lib/ruby/3.4.0/optparse.rb.
Its relevant owners are required arguments 737–748; summary layout 607–639;
completion matching 440–492 and 1949–1957; hidden routes 1036–1129;
initialization 1178–1195; program_name 1290–1292; parsing 1706–1797 and
1828–1857; completion output 1978–2005; ParseError 2216–2306. Its complete bytes
were read. Native Ruby exception/encoding/shell behavior outside the observed
cases is not established by that source nomination.

All five original variants preserve the 81-line helper except its two existing
Ruby/callback substitutions. They are regular0555:

| File under P/originals | SHA-256 |
| --- | --- |
| carrier-env-recorded.rb | 9968b4bc3f53453b433c31caa97c8b3ee4e6797710d8f4cbb36b9e67b170f7fa |
| carrier-env-exit23.rb | e8e4765668d41f796d9107b75e7493199fc0c3b5571289b9a3d4767dcbc9c1ee |
| carrier-env-earlier-fail-final-success.rb | 1e25416f563bd719870c8003578f86ec05286d4c4ea0a1ee58da079a12a4cd63 |
| carrier-env-missing.rb | 1544ecc66fe8a3ccc9cfee4b2c8829fd06488f4ca7c00ea48d07f7119d429756 |
| carrier-env-nonexecutable.rb | f55340173ff566713d583edd12b301856855e66ad1901187f9912207afba8681 |

The actual invocation names are material. They cannot be replaced by the names
above, a basename or a candidate path while claiming literal correspondence.

## Reconciled parser and validation boundary

Retain the small helper-local options/outcome model from the proposal: action,
opaque generation, profile plus presence, and typed presentation outcome.
A helper-local scanner over the fixed action/hidden option vocabulary is
sufficient for the characterized forms. It must accept argv0 and the
presence of POSIXLY_CORRECT separately from argv. No generic OptionParser
library, public parser API, Go flag default policy or case-ID dispatch is
proposed.

Process options before helper validation. Required values consume the attached
value or the next argv element, including an empty or leading-hyphen string.
Do not reinterpret a required value as another switch. Each action replaces
both action and generation; the last profile replaces its predecessor.
Long-option underscore conversion applies to the option spelling, never to
its value. Preserve the existing source's exact-match-before-completion order;
the bounded ASCII option vocabulary can reuse a local name-matching function
for parsing and completion. Ruby's completion regexp extends word runs and
allows case-insensitive long matching; a naive case-sensitive startsWith
implementation is not a source-equivalent generalization of CE38. Unobserved
spellings remain source predictions until separately characterized.

With POSIXLY_CORRECT absent, collect non-options while continuing option
parsing. With it present, including empty, stop at the first non-option.
A consumed bare -- terminates option parsing; later tokens are operands.
An encountered immediate help/completion/version outcome returns before
leftover/action/profile validation. Otherwise validate leftovers first, then
missing action, then absent profile. These rules preserve CE33 versus CE34;
CE30–32 alone would not distinguish permutation because all three eventually
fail on leftovers.

The following table covers the complete 57-case observation set. P0 means the
literal relative profile profiles/confctl-rack:node, G0 means
generations/netboot-7; these are explanatory abbreviations only.

| Cases | Actual original observation and proposed preservation |
| --- | --- |
| CE01–03 | Set G0, delete "6", delete "5 6": status0, two sequential calls, opaque generation remains one argv element. |
| CE04–05 | Set then delete selects delete; delete then set selects set. Only the selected action's nix-env request occurs, then callback. |
| CE06, CE29 | Missing action, including both absent: stderr "No action specified\n", stdout empty, status1, no events, unchanged state. |
| CE07 | Action with absent profile: stderr "Profile not set\n", stdout empty, status1, no events. |
| CE08, CE30–32, CE34–35, CE37 | Seven leftover cases: original NameError path, status1, no children. Only the separately selected correction below replaces these bytes. |
| CE09, CE33, CE41 | --help, absent-POSIX operand then --help, and -h: identical five-line original help, status0, no events/state change. |
| CE10 | --unknown: OptionParser::InvalidOption, status1, stdout empty, no children. Presentation proposal below is not selected. |
| CE11–12 | Nix exit23 or missing executable: helper1; no callback. CE11 retains its fake first effect; CE12 leaves state unchanged. |
| CE13–14 | Real disposable Bash exit23 yields helper1 after both effects; false/marker/true yields helper0. Details below. |
| CE15–16 | Spaces remain literal; repeated -p selects the last profile, with no added validation. |
| CE17–19, CE57 | Explicit empty profile, empty set value, both attached empty values, and empty delete value all reach the two calls and return0 under these fake rules. Absence is distinct from empty. |
| CE20–21 | -pVALUE, --set=VALUE, --profile=VALUE and --delete-generations=5 6 preserve the attached value as one operand. |
| CE22–23 | Quote, backslash, semicolon, dollar and space in generation/profile reach nix-env literally; no shell expansion. |
| CE24–25 | Separate -opaque generation and -profiles/opaque profile are required values, not unknown options; two calls/status0. |
| CE26–28 | Missing --set, --delete-generations or --profile value raises MissingArgument before helper validation; status1/no children. |
| CE36 | Valid options followed by a final -- leave no operands; normal two-call/status0 action. |
| CE38–39 | --prof/--se and --delete_generations select the corresponding ordinary options and calls/status0. |
| CE40 | --*-completion is ambiguous, status1/no children, including an actual DidYouMean line. |
| CE42 | --version: stdout empty, stderr "carrier-env-recorded: version unknown\n", status1/no children. This is not a version-success route. |
| CE43–44 | Literal Bash and Zsh completion requests print the exact finite text below; status0/no children/files. |
| CE45 | --*-completion-bash without its required value raises MissingArgument; status1/no children. |
| CE46–47 | Shared inherited stdin: first explicit read then EOF, or first no-read stub then full callback read; status0. No helper buffering/replay. |
| CE48–50 | Nix self-TERM/INT/KILL: helper1, first effects retained, callback suppressed. Event exit0 is pre-signal rule metadata. |
| CE51–53 | Callback self-TERM/INT/KILL: helper1 after first effect and callback's recorded effect. |
| CE54–55 | Missing or nonexecutable callback: helper1 after first effect, no callback event/body effect. |
| CE56 | Recorded callback exit23: helper1 after both fake effects; both events retained. |

This matrix establishes neither every legal OptionParser input nor every native
Ruby failure. It supplies concrete tests for the complete leaf's ordinary
model without adding a public restriction to the helper.

## Selected leftover correction and preserved hidden outputs

The lead's [leftover disposition](evidence/stage6-carrier-leftover-status-disposition-v1.json)
closes the original-status prerequisite. CE08/30/31/32/34/35/37 all have stdout
empty, stderr beginning "Too many arguments\n" followed by the actual
NameError/source snippet/backtrace, ordinary status1, and zero child events.
The complete old bytes remain in the receipt and raw pairs.

The selected prospective replacement is **only** these seven cases' applicable
leftover condition: ordinary1, no children, stderr exactly
"Too many arguments\n", and stdout exactly four LF-terminated lines:

~~~text
Usage: <argv0> <options>
  -p, --profile PROFILE: Profile path
  --set GENERATION: Set profile to generation
  --delete-generations GENERATIONS: Delete generations
~~~

Only <argv0> is substituted by the actual invocation name, without basename,
quoting or path normalization. This is a deliberate material difference, not
an Equal success or permission to alter originals. The rule applies to the
leftover condition, not to a hard-coded CE list.

The normal non-TTY help proposal preserves the observed distinct five-line
layout. It must not reuse the four-line corrective usage:

~~~text
Usage: <argv0> <options>
    -p, --profile PROFILE            Profile path
        --set GENERATION             Set profile to generation
        --delete-generations GENERATIONS
                                     Delete generations
~~~

For CE09/33/41, <argv0> is the complete P/originals/carrier-env-recorded.rb
path, expanded literally. The actual stdout has final LF; stderr is empty,
status0. A local fixed help formatter over this unchanging option vocabulary
can produce it without a general pretty-printer. The invocation-name issue
below still prevents claiming candidate equality.

For bare --version, preserve ordinary1, empty stdout and the source-derived
program-name diagnostic. The observed name is carrier-env-recorded because
program_name uses File.basename($0, '.*'); the custom help banner uses full
$0. Do not print a new Go build version or use full argv0 in this diagnostic.
The finite ASCII original path supports stripping its final .rb suffix, not
a claim about every Ruby filename/encoding. A helper-local program-name
function needs focused source-derived basename/suffix tests. The optional
--version=PKG route loads optparse/version and is unobserved here; mapping it
silently to bare --version would be another policy change.

CE43 argv is the single literal --*-completion-bash=--. Its complete stdout is:

~~~text
--profile
--set
--delete-generations
~~~

CE44 argv is the single literal --*-completion-zsh=carrier-env:_carrier_env.
Its complete stdout is:

~~~text
#compdef carrier-env:_carrier_env

typeset -A opt_args
local context state line

_arguments -s -S \
  "-p[Profile path]" \
  "--profile[Profile path]" \
  "--set[Set profile to generation]" \
  "--delete-generations[Delete generations]" \
  '*:file:_files' && return 0
~~~

Both end in LF, with empty stderr, ordinary0 and no files or child events.
The Zsh name:file is output text; no completion file was created. Propose
small private completion functions over the declared visible options in
declaration order, excluding hidden options from those outputs. Preserve
required versus optional completion argument handling. Other completion words,
omitted/empty Zsh names and package-version requests need their finite source
and observation gate; do not claim the two literals cover those domains or
replace them with an arbitrary completion framework.

Pager/TTY behavior is separate. Every selected case has tty=false,
RUBY_PAGER="" and harness PAGER="". optparse.rb 1053–1070 can use IO.popen and
modify child LESS for real tty help with a pager. The ordinary synchronous
action adapter does not establish that route. No silent pager omission, pager
launch, new process owner or no-TTY product contract is selected.

## Proposed uncaught-diagnostic policy: disposition still required

Only leftover presentation has lead approval. For the other finite errors,
recommend retaining the original semantic message, stream and ordinary status
while removing Ruby exception-class/frame/line-number presentation. This is
a proposed deliberate change, not an implementation instruction or presumed
compatibility exception. It avoids emitting fictitious Ruby execution frames
from Go. Before source assignment the lead must accept or reject these exact
additional differences; no default Go flag/exec error text is substituted.

For the finite parser errors, propose empty stdout, ordinary1, no children and
these complete stderr bytes (shown with literal LF escapes):

| Actual case | Proposed complete stderr |
| --- | --- |
| CE10 | invalid option: --unknown\n |
| CE26 | missing argument: --set\n |
| CE27 | missing argument: --delete-generations\n |
| CE28 | missing argument: --profile\n |
| CE40 | ambiguous option: --*-completion\nDid you mean?  *-completion-zsh\n |
| CE45 | missing argument: --*-completion-bash\n |

The actual originals instead begin with the full script path and
":37:in 'CarrierEnv#run': ", retain the appropriate
OptionParser::InvalidOption/MissingArgument/AmbiguousOption suffix, and include
Ruby frames at lines 9 and 81. CE40 also retains the exact suggestion shown
above. Every removal is material. The proposal preserves CE40's observed
suggestion but does not select a general DidYouMean implementation: new
misspellings/suggestions require a bounded return, not guessed edit-distance
behavior, silently dropped hints or a case-ID/output lookup.

Represent parser outcomes by helper-local reason/offending-token/presentation
data produced by the scanner. Do not classify errors by matching diagnostic
text. Unknown, missing and ambiguous outcomes must precede action execution;
their status does not become 2, 64 or a child's exit. Other error classes such
as needless/invalid arguments are not observations in this corpus. Their
source reachability must be resolved before claiming a complete parser port.

For failed action execution, propose preserving all inherited child stdout and
stderr, then appending exactly the display command plus " failed\n" to stderr;
helper ordinary1 and no helper-generated stdout. The display command is
program plus argv joined by one ASCII space, matching carrier-env.rb 77.
This joining is only diagnostic formatting, never execution through a shell.
Do not quote, trim, split or redact operand bytes in that proposed message.
For the selected failed first calls it is:

~~~text
nix-env -p profiles/confctl-rack:node --set generations/netboot-7 failed
~~~

For the selected failed second calls it is the literal absolute
P/scripts/{exit23,recorded,missing,nonexecutable}-on-change pathname plus
" failed\n", with braces expanded to the appropriate actual path.
Do not stat the callback before the successful first call.

Affected originals are CE11–13 and CE48–56. They contain RuntimeError headers
with actual variant script path, line77/method name and frames at
67/57 or 71/58, then 51/9/81. The proposal removes those wrappers/frames,
retaining inherited child streams and the command-specific message.
CE12 and CE54/55 are observed as the same helper RuntimeError family, not
"exec: ... not found" or errno diagnostics. The proposed text applies after
the actual Start/Wait failure; it does not infer successful launch from an
attempt or propagate 23/128+signal. An unexpected wait error, interpreter
failure, shell fallback or concurrent signal/wait outcome remains outside
these finite observations and returns for disposition.

These proposals leave known full-record differences. If rejected, diagnostic
correspondence remains unresolved; do not manufacture Ruby backtraces or mark
the unit compatible. The unchanged Equal must still report actual differences,
including any selected deliberate correction. Future acceptance may separately
record a lead-approved correction, but must never relabel a full-record
mismatch as an unchanged Equal pass.

## Sequential effects, inherited input and process ownership

The original action contract remains literal and sequential:

~~~text
nix-env ["-p", profile, "--set", generation]
or
nix-env ["-p", profile, "--delete-generations", generation]
then, only after success:
absolute-private-onChange-path []
~~~

Keep direct inherited stdin/stdout/stderr, CWD and environment. Do not add stdin
probing, buffering, replay, capture, stream coalescing, tool PATH injection,
public callback selection or an early callback stat. No retry, rollback,
compensation or profile-root restriction follows from fake fixtures.

The permitted Go adapter remains one ordinary helper-local exec.Cmd with the
three inherited *os.File descriptors, default inherited Dir/Env, one Start and
one actual Wait after successful Start. Preserve the actual error for local
classification. No new group/session, signal relay, timeout, wait loop,
supervisor or cleanup owner; no reuse or broadening of core.Process or
runInheritedCommit. The pure workflow depends only on
func(program string, args []string) error plus its private callback path.

CE11's first fixture writes its profile marker before returning23; the helper
fails and never invokes callback. CE12's missing nix-env produces no event
and neither effect. Thus "first failure" does not imply "no first effect."
CE48–50 likewise retain the pre-signal profile marker and suppress callback.

CE13 uses the actual Bash script P/scripts/exit23-on-change (SHA
18d7f1692a6e17e87e698611a13b13c4584716c170889c39850edd0dcafb43cf).
It writes "on-change-before-exit23\n", emits its separate stdout/stderr lines
and exits23. The helper returns1 after the first profile marker and callback
marker remain. Its trace has only the nix-env fixture event; do not invent a
fixture event for the real Bash callback.

CE14 uses P/scripts/earlier-fail-final-success-on-change (SHA
343301b7243062d9ef00a440174a2d8eff463230dc3f0dd783be6f8438d925f1):
write before-false marker, stderr line, false, append after-false marker,
stdout line, true. Actual helper0, only the nix-env trace event, and the
complete callback file is
"on-change-before-false\non-change-after-false\n". Preserve the Bash script
without adding set -e. A successful helper does not mean every shell command
inside onChange succeeded.

CE56's recorded callback instead writes its fixture effect and returns23;
both events and effects remain, helper1. CE54's absent callback and CE55's
regular0444 nonexecutable callback fail only after the profile effect; neither
callback body runs. The recorded callback wrapper SHA is
61402c3a95002db0dfef7ff39dcf54763e8cd8743778b13f1171f99592ecf75b;
the nonexecutable body SHA is
79f42e26998f78868277d628d9fffb72dc8bafe0c505ef5a870299873f492f3d.
Its hypothetical marker is absent from the accepted after-state.

CE46 stdin is exactly "carrier-stdin\n". The first event records the complete
input with StdinMode read-explicit-input-to-eof; the callback event has empty
stdin with the same explicit-read mode. CE47 stdin is
"carrier-stdin-not-consumed\n". Its first executable is the regular0555 no-read
Bash stub P/tools/no-read/nix-env (SHA
8689b10e458e3cf4ed82fa1a6f2f9c91f16d2518caac4bfc76d6442ef9438f3f).
There is **only one actual trace event**, the callback receiving that complete
input with read-explicit-input-to-eof. The supplementary first-call files are
regular0644 and contain exactly:

~~~text
supplementary/nix-env-argv.bin:
-p\0profiles/confctl-rack:node\0--set\0generations/netboot-7\0
supplementary/nix-env-complete.txt:
nix-env-finished-without-reading-stdin\n
~~~

Here \0 denotes a NUL byte and \n denotes LF; the first file has no added LF.
The initial profile marker remains "before-profile\n" in CE47. Supplementary
markers corroborate that finite stub, not a fabricated first event or universal
stdin ownership. Actual modes/state and all StdinMode fields remain compared.

CE48–53 signal fields TERM/INT/KILL accompany event exit0 because the fixture
records its selected exit value before self-signalling. The accepted helper
ordinary1 and skipped/retained effects are observations. They do not prove
child success, a numeric wait status, inherited signal handling, real terminal
behavior or cancellation support. No shell128+signal reconstruction is needed
or authorized.

The unchanged ordinary harness owns its process group, case deadline,
TERM/250ms-KILL/WaitDelay500ms behavior and sampled-owned-tree finish. It is
separate from production helper execution. Its completion does not supply
strict private-observer TGID/task/no-ctty/pidfd/P_ALL ECHILD or universal drain
proof. I2 remains BLOCKED and is not reopened.

## Candidate marker and immutable invocation-path mismatch

The unchanged RunCached source marks a candidate when its supplied binary
pathname contains "confctl-go-prototype"; the unrelated hook/registry condition
does not apply. It sets SourceRevision to
"experimental-working-tree:" plus the outer COMPAT_CANDIDATE_REVISION. It later
records resolved Executable and the bytes read from that binary path. A plain
bin/carrier-env argument would be falsely labeled with OracleRevision by that
convention, even when it is a Go ELF. Do not accept that provenance.

A future fixture-only marker-bearing pathname bound to the actual candidate
ELF can satisfy the candidate-marker condition without renaming the production
bin/carrier-env or changing the harness. It must bind link/target, ELF bytes,
source, compiled callback variant and actual launch. This is a nomination only,
not path creation or candidate selection.

That alone does **not** solve output correspondence:

- CE09/33/41 embed the original complete Ruby script path in their help banner.
  A marker-bearing candidate invocation using its actual argv0 has different
  material stdout.
- CE42 uses the original basename without .rb; a different candidate basename
  changes material stderr even though both report ordinary1.
- CE10/26–28/40/45 and the action errors carry Ruby source paths/frames.
  The additional diagnostic proposals intentionally differ even if a basename
  were made identical.
- The selected leftover correction already differs in streams independently
  of invocation-path equality.

The original P paths are immutable and contain no candidate marker. Replacing
them with an ELF, recapturing under another path, rewriting Ruby $0, hardcoding
its path in Go output, postprocessing SourceRevision or introducing an
executable-path/whitespace normalizer is not a permitted solution. This
supplement nominates no argv0-rewriting wrapper or loader that disguises the
running program. Under the currently frozen ordinary harness/direct-launch
arrangement, a shared literal path is therefore **unresolved**. There is no
claim of a complete feasible unchanged all57 Equal launch arrangement.

Return the path-sensitive cases and further presentation choices to the lead
before any comparison selection. Cases whose outputs do not depend on
invocation identity can still be nominated for later exact comparison under a
truthful marker route; none has been captured or compared here. Do not infer
that a subset pass would close the complete helper, or quietly exclude the
path-sensitive cases from the retained corpus.

The five cross-side exclusions stay exactly ConfigRoot, RunRoot,
SourceRevision, Executable and ExecutableSHA256. They do not erase those
strings when embedded in stdout/stderr. FixtureSHA, whole state/modes/links,
ordinary whitespace, event order/argv/streams and StdinMode remain exact.
Existing root substitution replaces the actual config root only in declared
fields; P is outside it. Same-side raw-to-normalized validation retains all
identity fields before any cross-side Equal. No copied/aliased/regenerated
Expected, self-comparison or reference learning is permitted.

## Package prerequisites and unchanged compatibility owner

Keep the helper-local package using each evaluated carrier machine's pkgs as
the source-grounded owner recommendation. Preserve bin/carrier-env, the existing
Bash callback body and absolute private binding, the lines/default-empty option
and carrier enablement. Actual helper imports, Go/API floor, dependency closure,
CGO/ABI, compiler/bootstrap/target tuple and offline availability still need
binding before the four-owner application/package unit can be assigned.

The [selected recipe inspection](evidence/stage6-selected-go-recipes-inspection-v1.json),
SHA 4072375da6e24df795419ba5c1a8f634ecdd315597f72d1bb4dbe286c7ab6ae4,
accepts source nominations only. Its report SHA is
0eb5787fb237eaf6da34f789ca9590bc86915110a72810875c71417a3ffbc67a and manifest SHA
b8bee3698b67273ad8ab73538dec706db57c1b7dceadd6bac631f004b62dc287.
All 18 raw retrievals failed DNS. The 18 rendered paths/11 web artifacts do not
bind raw source/blob/NAR, evaluated package sets or compiler/bootstrap closures.

The declared site/core/pinned-confctl contexts nominate Go 1.26.8/1.26.5/1.26.3
respectively; they are not interchangeable machine selections. The prior
67/74 receipt's seven illustrative ENOENT rows remain historical. No compiler,
pin, fallback, vendorHash or CGO setting is selected here. Cached experimental
Go is a verification environment, not proof of machine package support.
x86_64/aarch64 build and actual target execution remain separate obligations.
The Ruby netboot callback remains; this leaf cannot make the whole carrier
Ruby-free.

Do not silently split application-only authoring from the blocked packaging
owner. Any proposed source-only helper unit must first return to lead as a
change to the coherent four-owner boundary. Keep old-client/new-helper and
later new-client/old-helper ABI checks, literal profile/generation arguments
and existing profile readers. There is no persisted-format change or migration.
Software rollback does not undo an already changed profile or deleted
generations; failed onChange remains a partial-effect condition.

## Prospective verification and disposition sequence

No checks, builds, source authoring, capture, comparison or reviewer assignment
are selected by this supplement.

After the lead resolves the pending policies/package boundary, focused
actual-code tests should exercise the helper's own scanner and workflow,
with independent literal expectations grounded in the original case files:

1. All ordinary action/presence/repetition/attached/opaque/leading-hyphen forms;
   exact call argv, sequential order and no early callback validation.
2. POSIXLY_CORRECT absent versus present-empty/one, operand permutation,
   immediate late help, terminators and validation priority; zero calls for
   every parse/validation/hidden-route outcome.
3. Exact five-line help versus selected four-line leftover usage; version's
   program-name distinction; the actual Bash/Zsh output bytes and missing or
   ambiguous completion. Keep still-unobserved parser domains explicit.
4. The selected leftover bytes/status and, only if separately accepted, each
   additional diagnostic policy above. These are authored correction tests,
   not assertions that Ruby produced the replacement.
5. Inject first/second ordinary errors into the real workflow, preserving
   prior disposable marker effects and callback suppression. Verify display
   joining never becomes shell execution and the actual callback path remains
   private and unsplit. Pure injected errors are not native process proof.

The unchanged accepted brief supplies later helper-only test/vet commands,
isolated offline verification environment, coherent functional commit and
repository hook requirements. No command is run here. After intended committed
source and quick passes, the parent selects mandatory independent final
affected review at the eligible retained review member's actual saved settings,
before longer package/candidate verification. No model override or new reviewer
is inferred.

Later actual adapter/package checks must use disposable fake tools and complete
raw argv/env/CWD/stdio/native status evidence. Reuse the accepted 57 original
case bytes, original pairs, fixed callback/tool variants and FixtureSHA, without
recapturing the originals. Bind any new candidate envelope to the real current
source/package/docs; historical guards and original dictionaries remain exact.
The parent accepts complete candidates before separately selecting an attached
two-existing-record comparison through unchanged Load/Normalize/Equal. Retain
every actual mismatch; corrections and remaining path differences are separately
disposed, never normalized away. Stop/preserve first failure; no automatic retry
or new cleanup/quiet-timeout policy. Complete raw/normalized records must be
read back; OBSERVED text alone is insufficient.

The source/helper unit is still unassigned here. Pending lead decisions are the
additional diagnostic presentation, path-sensitive comparison disposition,
unobserved dependency surfaces and exact selected-machine package prerequisites.
Original57 acceptance, the selected leftover correction and this design
reconciliation do not close those gates.

Real Nix/profile atomicity, real Git/editor/index/hooks, terminal/pager,
job control, inherited signals/cancellation, unusual spawn/shell/encoding and
I2 remain unproved or BLOCKED as applicable. No public input restriction,
default replacement, merge, deployment, readiness or lifecycle change follows.
Ruby remains operational. All five held design documents and all old packets,
failures, evidence and dictionaries remain byte-exact. The lead owns acceptance,
tracking and any future guard envelope; portal registration remains held.

[Stable session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/).
