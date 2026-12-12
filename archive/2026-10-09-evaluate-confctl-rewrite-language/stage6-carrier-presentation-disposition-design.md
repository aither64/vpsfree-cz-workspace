# Carrier-env selected presentation differences

This planning supplement records the lead's finite presentation decision. It
refines the [carrier helper proposal](stage6-carrier-env-design.md) and
[original57 observation supplement](stage6-carrier-original-observation-design.md);
their historical wording and bytes remain unchanged. The earlier unselected
parser/runtime proposals are selected only to the extent stated below. This
document assigns no source, preparation, review, build, capture or comparison.

The [presentation owner disposition](evidence/stage6-carrier-presentation-owner-disposition-v1.json)
is regular0644, 4076 bytes, SHA-256
2985fdfa91bce9e8e449ece949cd007e76722b29541d86b8f601c1f56ace1a73.
It accepts truthful invocation-relative presentation and the finite diagnostic
changes below. Complete all57 literal Equal success is no longer the acceptance
objective for those changes. Every actual comparison result remains evidence;
selected differences are intentional compatibility changes, not equivalence.

## Bound evidence and source owners

The complete decision and unchanged held documents/receipts were read or reused
after matching their complete hashes. This supplement uses the accepted
receipt's original case streams; it does not reopen any carrier, G1, member,
private audit or capture root, and does not open Expected.

| Held input | Bytes | SHA-256 |
| --- | ---: | --- |
| stage6-carrier-env-design.md | 34588 | f85ee32f36e42fa7393c3cff52809af0b5e6d6860de8361b93001b27e1afc482 |
| stage6-carrier-original-observation-design.md | 34084 | 689eedeeef683dfc8f14a747c2330bba32da34b95681de9f7a1ac88bdb4d64df |
| evidence/stage6-carrier-original-acceptance-v1.json | 596204 | eaa22a7cef20b4043c848f9916ff9fcc05da2b5f2c2acaed2c53ee5ffb491d3b |
| evidence/stage6-carrier-leftover-status-disposition-v1.json | 7780 | 87174f725ed54c70c93cb37ab5cb2ad06c7c5b529758630251a6dc614296d34a |

All four are regular0644. The original acceptance binds Ruby oracle
cc40679d267165aecfa569128438bb55fe910268, capture source context
bbde13f86ff6dae3f63c3b4de7ad5446a2907851, private fixture commit
e35ccd55be10f025263241ace1de81dccacc5561 and tree
54793fab1abcc35d445c1d45ddebb04f0c7972b2. These identities are distinct.
The parent's 1392 inventory rows, 26653 guards, 276 root rows, same-side
normalization and physical state/trace certification remain attributed to the
parent; this supplement is not another filesystem or runtime audit.

Immutable harness source is
/nix/store/cskmvrm8yia0yzknsh8k8kd7dh9mv3a1-8fjgd812bvxvj64k5bay6zpar46dj1br-source.
Its tests/compat/harness/run.go has SHA-256
0ef8bcbfeacb3de6a10f5114619ad5c84be33c32c23d9b9c148e2d2b1a85d43e;
normalize.go, including Equal, has
cf781ef29a989e8624ea129aa87dc4a9ebbcaf82cd7f2484532d76d2211f01de;
schema.go has a595877daee55255771290e7ff7f973097af84c3e6345fa1c998e9d62a8bbfb1.
The unchanged tests/compat/cmd/compat/main.go observe owner has
10027f4a7ddaf35a6726cf1615b2c17e29520ac78d7c50f4c10d566e8aed2d65.

The 81-line Ruby helper at
/nix/store/687gh0mm2wkglzjadgchdnymam67jm9a-source/nix/modules/confctl/carrier/carrier-env.rb
has SHA-256 daf8a2023ac403886855629f6df2ab30e6efc7cd9b65525bd2c773d8ed53a3e2.
Its banner18, parse37, leftover39–43, call ordering56–72 and
system_command75–77 own the relevant helper behavior. Pinned
/nix/store/pnyd647xzsszp5r6vicpsl7q9fsz5xyk-ruby-3.4.9/lib/ruby/3.4.0/optparse.rb
has SHA-256 4f480370a8f6158d80c957d5ed381808c86285adff10de287221e3c97fa0ed90.
Relevant dependency owners are help/hidden routes1053–1129,
program_name1290–1292, supplied Zsh name1044–1050 and
ParseError2216–2306. The preceding source investigation read these owners;
immutable byte bindings were rechecked here. No Ruby or harness function ran.

## Why a shared literal launch cannot satisfy the original bytes

For this document only, P abbreviates the literal historical path
/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage6-carrier-original-preparation-v1.
R is P/originals/carrier-env-recorded.rb. Neither abbreviation nominates a new
path or permits access/mutation of that root. The accepted R bytes are
regular0555, SHA-256
9968b4bc3f53453b433c31caa97c8b3ee4e6797710d8f4cbb36b9e67b170f7fa.

The frozen direct route sets experimental SourceRevision only when the supplied
binary string contains "confctl-go-prototype"; the unrelated hook/registry
branch does not apply. Setting COMPAT_CANDIDATE_REVISION alone does not label a
plain carrier-env binary as candidate. Its truthful value and actual compiled
source still need future binding.

RunCached passes binary directly to exec.CommandContext with case.Argv.
It does not replace Args[0]. Resolving o.Executable through EvalSymlinks changes
recorded identity, not that invocation argument. Pinned Go1.26.5 Command404–408
constructs Args[0] from name; CommandContext484–493 delegates to it. The source
owner /nix/store/403r87cdqmfbzz9vignz8mdycivk99ls-go-1.26.5/share/go/src/os/exec/exec.go
has SHA-256 0bbfd988045f66e78e7416a1a0d47016ea966c65323d2c6ca7a18cdf4b7b5df0.
That source fact selects no product compiler.

Let C be the actual future candidate invocation argument. The original help
banner contains full R because Ruby uses $0. Preserving that literal banner
with an invocation-relative candidate requires C=R. R contains no candidate
marker and remains an immutable Ruby script, so it cannot also be the distinct
truthfully marked Go candidate. CE09 alone demonstrates the contradiction.
Putting the marker in a parent directory may preserve a basename, but cannot
preserve the complete R string. No pathname disguise, wrapper, Ruby $0/env
override, hardcoded historical path, original replacement or recapture is
selected.

Normalize's declared config-root substitutions do not erase P, which is outside
the actual config root. Equal clears exactly ConfigRoot, RunRoot,
SourceRevision, Executable and ExecutableSHA256, then compares the full record.
Embedded Stdout/Stderr paths remain material. The accepted leftover correction
independently prevents all57 unchanged equality even if launch identity were
somehow shared.

## Selected messages and finite affected cases

Below, LF means one byte 0x0a. Code blocks contain literal ASCII spaces and
every displayed message ends with LF. Angle-bracket terms are the explicitly
named substitutions, never text to emit. Case IDs identify retained evidence
and verification coverage; product behavior must follow parsed conditions and
actual execution, not dispatch on those IDs.

### Normal help and version

CE09-implicit-help, CE33-permute-late-help and CE41-help-short retain
ordinary0, empty stderr, no child calls and the exact normal five-line stdout
layout, substituting only the actual literal invocation argument for <argv0>:

~~~text
Usage: <argv0> <options>
    -p, --profile PROFILE            Profile path
        --set GENERATION             Set profile to generation
        --delete-generations GENERATIONS
                                     Delete generations
~~~

The original substituted R; the candidate substitutes C. The selected material
difference is the banner's invocation text. The summary spelling, indentation,
line break before "Delete generations" and final LF remain exact. This is not
the corrective usage below.

CE42-version retains empty stdout, ordinary1 and no children. Complete stderr
is <program-name> followed by the literal ": version unknown" and LF.
Program-name follows the original File.basename(argv0, '.*') semantic policy;
do not substitute full argv0, a build version or the historical original name.
Original stderr is exactly:

~~~text
carrier-env-recorded: version unknown
~~~

With an actual invocation ending in bin/carrier-env, the selected policy yields:

~~~text
carrier-env: version unknown
~~~

The installed public basename remains carrier-env. The future fixture launch
pathname is not selected here. If its actual stem matches the original, CE42's
text may match; if not, the actual basename difference is an explicit delta.
A marker in a parent does not itself force a basename difference. Bind the
actual finite pathname before claiming either result. Unobserved filename,
encoding and --version=PKG domains do not gain parity from this policy.

### Corrective leftover usage

The already selected condition covers CE08-leftover,
CE30-permute-operand-first, CE31-order-presence-empty,
CE32-order-presence-one, CE34-order-late-help, CE35-terminator-before and
CE37-terminator-operand. Preserve ordinary1 and zero children. Stderr is exactly
"Too many arguments" plus LF. Stdout is exactly these four lines, again using
actual literal argv0 without basename conversion, quoting or normalization:

~~~text
Usage: <argv0> <options>
  -p, --profile PROFILE: Profile path
  --set GENERATION: Set profile to generation
  --delete-generations GENERATIONS: Delete generations
~~~

All seven originals instead have empty stdout and stderr containing the first
diagnostic followed by NameError, source snippet/caret, DidYouMean @optparser
and R frames41/9/81. Removing those bytes and adding corrective stdout are
intentional differences in both fields. The original observations remain exact.

### Parser failures without Ruby wrappers

The lead now selects these complete stderr strings. In this table \n denotes
one LF, not two characters. Each case keeps empty stdout, ordinary1 and zero
child calls.

| Case | Complete selected stderr |
| --- | --- |
| CE10-unknown-option | invalid option: --unknown\n |
| CE26-missing-set-value | missing argument: --set\n |
| CE27-missing-delete-value | missing argument: --delete-generations\n |
| CE28-missing-profile-value | missing argument: --profile\n |
| CE40-ambiguous-officious | ambiguous option: --*-completion\nDid you mean?  *-completion-zsh\n |
| CE45-completion-missing | missing argument: --*-completion-bash\n |

Original stderr has R+":37:in 'CarrierEnv#run': ", the message and an
OptionParser exception-class suffix, then R frames9/81. CE40 additionally has
the exact suggestion above. ParseError filters its own optparse.rb frames;
do not invent a dependency pathname in these originals. The change removes
the Ruby path/class/frame wrapper, preserving only the specified message body
and suggestion. It is a Stderr difference, not normalization.

A small helper-local parser outcome still carries the reason/offending token
and appropriate presentation. No case-ID lookup, generic OptionParser,
suggestion/error framework, default Go flag error text or error-text
classification is selected. Other missing/invalid/needless/ambiguous spellings,
suggestions and encoding cases require their existing source/observation gate.

### Failed actions without Ruby wrappers

For the twelve cases below, retain every actual inherited child stdout/stderr
byte, ordering and effect. After the failed actual call, append to stderr only
the actual program and argv joined with one ASCII space, followed by
" failed" and LF. No helper-generated stdout is added; helper status remains
ordinary1. Joining is display formatting only, never shell execution.

For CE11-nix-nonzero, CE12-nix-missing, CE48-nix-self-term,
CE49-nix-self-int and CE50-nix-self-kill, the complete appended message is:

~~~text
nix-env -p profiles/confctl-rack:node --set generations/netboot-7 failed
~~~

CE12 has no child streams/events. The other four retain their actual first
child streams/effect and suppress callback. First-call failure does not imply
absence of a first effect.

For the other seven, the failed program has no arguments; append its actual
bound absolute callback pathname followed by " failed" and LF:

| Cases | Accepted original callback binding |
| --- | --- |
| CE13-onchange-nonzero | P/scripts/exit23-on-change |
| CE51-onchange-self-term, CE52-onchange-self-int, CE53-onchange-self-kill, CE56-recorded-second-nonzero | P/scripts/recorded-on-change |
| CE54-onchange-missing | P/scripts/missing-on-change |
| CE55-onchange-nonexecutable | P/scripts/nonexecutable-on-change |

P expands to the exact path above; it is not emitted as an abbreviation.
Reusing the same accepted callback binding later retains that command text.
Any proposed different callback path returns to lead for binding/disposition;
this document does not approve an extra path substitution or new fake script.

The originals have variant-script header77/system_command, a RuntimeError
suffix and Ruby frames. First-call errors use R with frames67/nix_env,
57/run_set,51/run,9/run,81/main. Callback errors use frames71/on_change_commands,
58/run_set,51/run,9/run,81/main; their script variants are
carrier-env-exit23.rb for CE13, carrier-env-missing.rb for CE54,
carrier-env-nonexecutable.rb for CE55, and carrier-env-recorded.rb otherwise,
all under P/originals. Those source frames are removed deliberately, not
recreated in Go or silently ignored by comparison.

Missing/nonexecutable callback errors still occur after successful first
effects. No early callback stat, retry, rollback, errno substitution or
child-exit propagation to23/128+signal is added. CE13's Bash exit23 and CE14's
false/marker/true semantics remain as observed; failed onChange leaves the
profile changed. TERM/INT/KILL fixture event exit0 is pre-signal rule metadata,
not native child success or reconstructed wait status. Unobserved
spawn/interpreter/shell/wait/signal outcomes remain unresolved.

## All57 comparison and later parent reconciliation

The receipt contains 28 original cases with full helper paths in streams:
three help cases, seven leftovers, six parser errors and twelve action errors.
CE42 adds one basename-only case. The other28 stream rows do not contain those
invocation bytes; that finite census supplies no candidate equality prediction.
CE43's Bash output contains only the visible option strings. CE44 supplies
carrier-env:_carrier_env explicitly, so its #compdef text is argument-owned;
do not classify it as an implicit argv0 mismatch or change it. Actual CE46/47
stdin, CE47's sole callback event and supplementary NUL argv/completion markers
remain exact; no first event is fabricated.

Later parent inspection can use the existing records and disposition without
a new verifier, schema, normalization mode or expected-output file:

1. Bind all57 unchanged case bytes/FixtureSHA and original raw/normalized
   identities from the accepted receipt. Bind the actual candidate source,
   executable bytes, supplied binary C, resolved executable, callback variant,
   fixed tools, argv, env and CWD in the separately selected envelope. Check
   truthful SourceRevision through the existing marker rule. The marker path
   and actual argv0 must be observed, not assumed from package metadata.
2. Accept complete actual candidate raw/normalized pairs through the existing
   same-side validation owners, with identity fields retained on each side.
   Keep source predictions, authored message tests and actual output separate.
   Do not synthesize stdout/stderr from traces, requested rules or this table.
3. Separately select the existing attached two-record comparison for all57,
   using unchanged Load/Normalize/Equal and precisely the five identity
   exclusions. Keep every genuine result, mismatch field, native status and
   raw output. No reduced subset, reference promotion, copied/aliased Expected,
   custom comparator or sanitized second Equal is introduced.
4. For each reported presentation difference, parent inspects the complete
   actual material field against this decision and its unchanged case:
   help has only actual C in the otherwise fixed five-line layout; version
   uses the actual basename/suffix policy; leftovers match both exact streams;
   parser errors match the six complete strings; runtime errors preserve the
   actual inherited streams then append the actual failed program/argv message.
   Source/binary callback binding, actual events/state and native records
   corroborate the attempted call; an event alone does not prove native status
   or authorize rebuilding the raw output.
5. Record the exact approved observed bytes/field differences alongside the
   unchanged comparison result through normal parent disposition. A selected
   mismatch remains a mismatch, not an Equal pass. Any other changed byte,
   field, ordering, status, stream prefix, mode, link, state, argv, FixtureSHA
   or StdinMode remains unresolved. The decision permits no blanket acceptance
   of a whole Stderr field merely because that case is listed.

The exact candidate paths and emitted bytes are future evidence, not a
postimage asserted by this document. No candidate capture or comparison result
exists by virtue of accepting these templates. Complete state, ordinary
whitespace, causal chronology, stream bytes and existing exclusions remain
unchanged. The parent's existing first controller/guard/comparison failure
stop-and-preserve policy remains; accepting a presentation policy does not
authorize automatic retry, continuation beyond a selected operation, quiet
timeout, signals or cleanup changes. A later parent selection must make any
all57 comparison operation and its reporting boundary explicit.

Meaningful later actual-code tests should invoke the helper's parser,
presentation and workflow: verify distinct five-/four-line layouts, actual
argv0 in different parent paths, version stem behavior for the bound ASCII
names, six complete parser strings, and failed first/second call ordering with
literal joined messages and unchanged effects. They are candidate-contract
tests where output intentionally differs from Ruby, not manufactured original
observations. Preserve existing no-child and argument/presence/last-action
coverage. Do not broaden unobserved suggestions, filenames or native errors
from synthetic checks. The owning brief's quick checks, hooks, intended
coherent commit and mandatory independent FINAL gate before longer work remain
prospective, separately selected; this supplement runs or assigns none.

## Compatibility, ownership and unresolved gates

The coherent prospective unit remains cmd/carrier-env/main.go,
cmd/carrier-env/main_test.go, nix/modules/confctl/carrier/package.nix and the
bounded helper derivation in nix/modules/confctl/carrier/base.nix. Keep the
helper-local synchronous inherited-stdio/CWD/env Start/one-Wait owner. This
presentation decision adds no captured Process dependency, shared process
framework, supervisor, signal relay or I2 mechanism.

Old-client/new-helper and later new-client/old-helper compatibility still
require carrier-env, literal profile/set/delete-generation argv, opaque values,
last-action behavior, the same sequential nix-env/onChange effects and existing
profile readers. The installed name, option/default/enablement, Bash callback
body and absolute private callback binding remain owned as before. The Ruby
netboot callback is retained. No persisted-format change, migration or
coordinated fleet update follows from the presentation delta.

Operators and scripts consuming diagnostic text will see material differences:
actual invocation names replace historical fixture names; leftover errors gain
corrective stdout; parser and failed-command errors lose Ruby exception names,
source snippets where applicable and stack frames. Their approved semantic
messages, streams and ordinary statuses remain as specified. Do not advertise
byte-identical diagnostics or promise that consumers parsing Ruby wrappers
remain compatible. Document these finite differences with the later owning
source change; no broader diagnostic cleanup is selected.

Operational Ruby and old generations remain available. A later separately
approved software rollback selects the earlier helper/generation and restores
its Ruby presentation; it does not reverse a profile mutation, recreate deleted
generations or compensate failed onChange. Recovery must inspect actual effects
before a separately authorized action. No retry or deployment is selected here.

The [existing package and launch prerequisites](stage6-carrier-original-observation-design.md#package-prerequisites-and-unchanged-compatibility-owner)
remain open: effective machine/raw selected source/compiler/bootstrap/closure,
dependency floor, CGO/ABI, x86_64/aarch64 and actual target availability, plus
truthful marker/executable/callback/environment binding. Rendered source and
cached experimental Go do not choose a supported machine toolchain. No
vendorHash, CGO, compiler, pin, fallback, Ruby fallback or source-only split is
selected, and this supplement does not repeat or supersede the package inventory.

Hidden launch surfaces still require disposition where unobserved: pager/TTY
help, --version=PKG, other completion names/values, unusual parser/filename/
encoding/spawn/shell/wait/signal behavior and native lifetime/cancellation.
These are evidence and assignment prerequisites, not new public input
restrictions. Existing ordinary harness deadline and sampled-owned cleanup
stay separate from production execution; no strict no-ctty/TGID/pidfd/
P_ALL ECHILD or universal-drain guarantee is borrowed.

There is no remaining policy choice for the finite message templates selected
by the bound receipt. Concrete candidate launch/callback bindings, unobserved
domains and package support still return to the lead before source assignment.
Parent must inspect this supplement and owns every future guard envelope and
assignment. Frozen dictionaries, originals, receipts and all held documents
remain historical and byte-exact.

This is one new planning document only. No source/runtime/review/package
readiness, default replacement, merge, deploy, portal or lifecycle action
follows. Ruby remains operational; benchmark canceled; I2 BLOCKED; session open.

[Stable session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/).
