# Stage 6 carrier-env helper proposal

Design only, for lead disposition. This refines the helper part of the
[accepted rewrite plan](go-rewrite-plan.md#api-adapters-helpers-and-ruby-free-tooling).
It covers the entire carrier-env leaf and its existing Nix packaging owner.
Application authoring, fixture preparation, original capture, checks, builds,
review, integration and deployment are not selected by this document. The
unresolved gates below prevent calling the helper implementation-ready or
compatible merely from source inspection.

The lead accepted helper-local synchronous direct-child exec/Wait with inherited
streams, cwd and environment, and a deliberate leftover-argument usage correction
conditional on original status characterization. Exact per-machine Go/toolchain
availability remains a prerequisite after the completed source inventory below;
no selected machine/compiler binding or build support has been established.
No Ruby fallback, pin bump or alternate containment mechanism was selected.
G1, S1a, I2 and the accepted installed116/M01–M10/additional15 evidence retain
their separate scopes.

## Source and evidence boundary

The [completed inventory receipt](evidence/stage6-source-inventory-acceptance-v1.json)
has SHA-256
`6684d3be5b10b39c0bc85d8773ae5dc94cf83ee0a1b3583870cf327b092eee81`.
It accepts consistency of 24 helper and 149 tooling source rows. Its 108 helper
and 15 tooling scenarios are source predictions, with no runtime outcomes.
Carrier scenarios CE01–CE15 are a subset of those 108, not accepted originals.

Completed design inputs:

| Root under /tmp/2026-10-09-evaluate-confctl-rewrite-language- | File | SHA-256 |
| --- | --- | --- |
| stage6-helper-contract-inventory-v1 | report.md | 0c408543e516983a2c12726b04cefdb874012d672998096d2f69b0793b70ad49 |
| same | source-manifest.json | 6a3218d1494650d2dab12b369244fdd3c398dc45fc8609a37bf79bbb9cc00b06 |
| same | literal-inputs.json | 14bc0d9fdf3869507b51816ab397e1bfc8898d53ffcc11ac4dbf2625b40decf5 |
| same | input-matrix.json | 6e37075b98ad306f75b7061b05956203a1c3bac8f0abc836329a6aeb435414aa |
| stage6-tooling-hook-inventory-v1 | report.md | 4ed27723ab202f9d10a90a0428d824860485812c11d19347a705e0cb42986008 |
| same | inventory.json | a25268883f4c00b855276bc38bfef52f6f8cbfa1cbb24aab98a0cb6ad27911d5 |

The source context is confctl
`e544c3dfef54fe2b58f434912b3181b4201f46a5`; individual owners below were
read and hashed. The immutable Ruby original is
`cc40679d267165aecfa569128438bb55fe910268`, materialized at
`/nix/store/687gh0mm2wkglzjadgchdnymam67jm9a-source`. Carrier helper/base
bytes match that original. This is content nomination, not compiler,
loaded-feature, installed-image or runtime attestation.

| Owning path in confctl | Spans/purpose | SHA-256 |
| --- | --- | --- |
| nix/modules/confctl/carrier/carrier-env.rb | 17–51 parser/validation; 56–77 actions and system calls | daf8a2023ac403886855629f6df2ab30e6efc7cd9b65525bd2c773d8ed53a3e2 |
| nix/modules/confctl/carrier/base.nix | 13–25 package/script; 29–43 option/installation | bf90da75a018ae2bba4458feac649391788b6eee909f0ff9afe8ef1f102cf117 |
| lib/confctl/nix.rb | 276–284 carried profile client | 77463f01726f0cfc4606defce1c7924d277643eef7cc754bc2112b4310d870c0 |
| lib/confctl/generation/host.rb | 28–32 generation deletion | ddefd6a389a89de28154f8c344c0e30d96ac1aeabaee1deabf03a4b1a4826aac |
| lib/confctl/machine.rb | profile naming | 59a774a077d2545b2bfa508e5effdc854196e74dae8085c13bd77d1a0982220e |
| lib/confctl/generation/host_list.rb | profile generations/current readers | 2c85384ed93e2a1a7eb51dec909401eaddc0d3504551f375279688d96fcbc370 |
| lib/confctl/machine_control.rb | existing local/SSH command transport | 8459dce118ea1da898bb2f69f225681db8e2237802c608c5cc94a35fed70940b |
| nix/modules/confctl/carrier/netboot/nixos.nix | existing onChange builder composition | 7bccd2c0f4b69609a2ec41e8cb2f191e145b3a66d199d259f28d2855633aa857 |
| nix/flake/mk-confctl-outputs.nix | 438–469 machine-selected pkgs | e9c99b8eb18785ac58bf3957db7d4ba5a7d691dd54d9bad93d1ec966d942e871 |
| nix/modules/system-list.nix | carrier NixOS module inclusion | 99d9cbae0b95df868e5f108efd38b261e6181af3499e9a8be862d281da5fb7ed |
| flake.nix | supported systems versus testSystems | 2bf07e2c358155ec5d709a8e17ea79dedfe61f2cc1be1dafd1253361cbe40ccd |

Pinned parser source nomination:
`/nix/store/pnyd647xzsszp5r6vicpsl7q9fsz5xyk-ruby-3.4.9/lib/ruby/3.4.0/optparse.rb`,
SHA `4f480370a8f6158d80c957d5ed381808c86285adff10de287221e3c97fa0ed90`.
Relevant owners are help/pager 1053–1075, Officious 1079–1145,
initialization 1178–1219, parsing 1692–1863 and ParseError 2203–2305.
That nomination does not prove the feature loaded in a later package. Additional
native Ruby system/spawn/exception/encoding owners, or a finite original capture,
are needed before assigning dependency-specific outcomes.

## Helper contract and smallest implementation boundary

Propose new `cmd/carrier-env/main.go` and `main_test.go`, new local
`nix/modules/confctl/carrier/package.nix`, and only the helper derivation
binding in `carrier/base.nix`. Keep the Ruby helper unchanged as source/oracle
history during this leaf. A later repository guide update may document the
accepted correction and recovery in docs/carrier.md, but no documentation
backend, hook migration or other helper implementation belongs here.

Keep the Go command self-contained in the existing standard-library root
module (currently Go 1.23), with no core/CLI/SDK import, module bump, dependency
or shared process extraction. A small private options value carries an action
enum, profile string plus presence bit, and generation string. Presence must
distinguish absent from explicitly empty. A pure parser/validation function
returns options or a typed local presentation outcome; a small workflow accepts
a function `func(program string, args []string) error` and the packaged
onChange path. The production adapter owns ordinary direct execution; tests
inject a recording function. No exported library, universal runner, parser
framework or configurable process policy is introduced.

Preserve characterized parsing termination/permutation, then validate leftovers,
missing action and missing profile in that order. Each action replaces both the
action and its opaque argument; the last
action wins even across set/delete switches. Repeated profile selects the last
value. Do not split, trim, canonicalize, numerically parse or validate generation
strings: `"5 6"` is one argv element. Explicit empty profile/generation, spaces,
leading hyphens and metacharacters must not acquire new validation merely to
make Go parsing convenient. No filesystem precheck or profile-root restriction
is added to the product; fake-only paths are verification inputs.

Once valid, exact calls are:

- Set: program `nix-env`, argv `["-p", profile, "--set", generation]`.
- Delete: program `nix-env`, argv
  `["-p", profile, "--delete-generations", generation]`.
- Only after the first call completes successfully: program equal to the
  packaged absolute onChange script, empty argument slice.

No shell concatenation is used for nix-env, and no production fixed nix-env
store path replaces inherited PATH lookup. The packaged onChange path is one
trusted executable, not a user command string. Preserve its existing Bash
shebang/body with no added `set -e`. An earlier failing command followed by a
successful final command can make the script succeed. Do not preflight its
existence before nix-env: that would move a failure before the profile effect.

The adapter creates an ordinary exec.Cmd, connects os.Stdin/os.Stdout/os.Stderr
directly, leaves Dir/Env inheritance intact, starts once and calls Wait exactly
once only after successful Start. Preserve the actual returned error; do not
fabricate child success or a numeric status from text. No pipes, output capture,
new group/session, signal handler/relay, timeout, WaitDelay, supervisor,
descendant census or cleanup algorithm belongs in this helper. The lead
expressly permits this boundary. Its signal/spawn/cancellation correspondence
still needs original evidence and is not established by the Go API shape.

Captured core.Process would alter stdio/group behavior; runInheritedCommit
contains a different Git/terminal policy. Neither is reused or broadened.
Their owners stay exact: process.go SHA
`831f2bcbe24c4987ba3d85e1b5bd2d7497bada5202dc22cf26755daaf1bdab59`,
cancellation_linux.go
`c13da67bbeb71233b4789cab7cacdcf7ebf3e0f9e7a052ed767076fc02c4be30`,
process_inherited_linux.go
`e4207bede8de180d1457019e03d53b52de5515a2c5892213efc5e908b6936292`.

Source-derived successful behavior adds no helper progress/log files or output
around inherited child streams. Missing action warns `No action specified\n`;
missing profile warns `Profile not set\n`. Source uses exit(false), requiring
original status confirmation. Failure of either system call raises the joined
command plus ` failed`; exact stderr, backtrace and exit remain a capture gate,
not permission to replace them with Go's default error text or propagate child
exit 23. A failed nix-env skips onChange. Failed onChange leaves the successful
profile update/deletion in place. No retry, rollback or compensation is added.
A fake profile marker demonstrates order/partial effects only; it cannot prove
real Nix profile atomicity or generation semantics.

## Explicit leftover-argv correction and remaining parser decisions

Lead selected a deliberate stable usage failure after separately selected
original characterization of the undefined `parser` path. Proposed complete
corrected output is stderr exactly `Too many arguments\n`, stdout exactly the
following LF-terminated text, and ordinary failure status **1**:

```text
Usage: <argv0> <options>
  -p, --profile PROFILE: Profile path
  --set GENERATION: Set profile to generation
  --delete-generations GENERATIONS: Delete generations
```

Here only `<argv0>` is substituted with the exact invocation name, without
basename conversion, quoting or path normalization. The four literal lines and
final LF are the proposed correction, not claimed original output. No child
runs. The original first diagnostic is retained; its ensuing NameError/backtrace
is retained in original evidence but deliberately not reproduced. Status 1 is
conditional on the captured ordinary original failure status matching it; a
different captured status returns to lead before source assignment. This
extra-argv presentation does not silently replace --help, unknown/missing-option
errors or any unrelated CLI leaf's arity policy.

Do not use Go flag defaults as a stand-in for OptionParser. The pinned source
has long-option completion, underscore-to-hyphen conversion, short/attached
value handling, option permutation, and an order mode selected by presence
(including empty value) of POSIXLY_CORRECT. It also installs implicit --help,
completion-bash/completion-zsh and --version routes. With tty stdout and a
nonempty RUBY_PAGER/PAGER, --help can start a pager via IO.popen and supplies
child LESS. These surfaces are dependency contracts, not explicit helper
definitions; no blanket drop or recreation is authorized. Source and finite
original observations must resolve them with lead before complete helper
acceptance. Interactive pager ownership is not supplied by the accepted
synchronous action adapter. A no-tty help pass does not close it.

Uncaught parser/runtime diagnostics may contain Ruby paths, source snippets and
version-dependent error presentation. Only the leftover path has an accepted
correction direction. Any further presentation correction needs lead disposition.
Keep malformed/invalid-encoding argv, embedded LF, system/shell fallback, missing
interpreter, child signal and inherited-signal/cancellation outcomes marked
pending; do not claim all-input parity or reproduce unsafe shell behavior as a
safe contract.

## Packaging, platform prerequisites and mixed versions

The local package proposal builds only cmd/carrier-env and installs
`bin/carrier-env`. base.nix continues to create the same Bash onChange script
and supply `confctl.carrier.onChangeCommands` (lines, default empty); it still
installs the helper only under confMachine.carrier.enable. Bind that script's
absolute store path through a private build-time Go string (for example the
local `main.onChangeCommands` linker variable), not a public CLI/env override.
No new wrapper may prepend real tools to PATH or change inherited environment.

This is a nominated package shape, not a selected buildGoModule availability
claim. The existing machine evaluator chooses each machine's nixpkgs and
evalConfig.pkgs. Root experimental Go 1.26.5 availability does not prove all
those pins have a suitable Go/buildGoModule API, target runtime or substitutes.
The completed implementer5 inventory is now delivered at
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage6-helper-go-toolchain-inventory-v1`:
report.md SHA `1608f6daa4c51067fc4cf22426ae66653b149b2d2dbb626b7440db1ec2e2f3c9`,
inventory.json SHA `195ed0c08b7f84ac65e19d684e209529fa1358db37298427248ede7a3a9f67f2`.
The [parent inspection](evidence/stage6-helper-go-toolchain-inventory-inspection-v1.json),
SHA `3fbd4426be7f0cb6945bbd5c58fff4d8fd7f7db432044d19fbee4ab9d2af142f`,
matched those complete artifacts and **67 of 74** source/object/file rows at
its current readback. Seven illustrative, UNSELECTED rows under
`/nix/store/vlq3lnsh2xij0d9blab16pq0sr09z4nl-source` returned ENOENT:
`.version`, `pkgs/top-level/all-packages.nix`, `pkgs/build-support/go/module.nix`,
`pkgs/development/compilers/go/1.26.nix`, and
`lib/systems/{default,inspect,parse}.nix`. Their delivered hashes/excerpts remain
author-time source history. Do not claim 74 current matches, infer an actor or
cause, restore/realize those paths, or add a missing-file exception to a runtime
guard. Their illustrative Go 1.26 aliases, build/target splicing, CGO defaults
and architecture mappings were never bound to a selected locked revision.

The source inventory resolves lock declarations, not evaluated package sets:
current confctl's root follows selects Nixpkgs
`8b8c811c7c2541c30382c5de7ed26be055569c60`; the site's stable/staging/production
roles resolve to `7c8764b7c7b09b34f632464276218ef9090eaa11`; site unstable is
`e7439b6b14ad3cc35d05608ebca9bce01a25f5f8`, and the site's pinned confctl
Nixpkgs dependency is `bd0ff2d3eac24699c3664d5966b9ef36f388e2ca`.
The three inspected carrier declarations (build, prg/apu, brq/apu under
cz.vpsfree/machines) use nixpkgsStable by their source role mappings; they do
not prove final evaluation/overlays or compiler selection. Later channel roles
replace earlier roles, then machine inputs.overrides wins. Carried images keep
their own underlying machine metadata; their package set is not automatically
the carrier's. stateVersion is not a Nixpkgs/compiler identity.

One evaluation system is resolved from explicit system, otherwise
builtins.currentSystem, otherwise x86_64-linux. The site's x86_64 devPkgs
variable is not passed into its mkConfctlOutputs call. The inspected pinned
vpsAdminOS flakes declare only x86_64-linux; confctl's aarch64 declaration alone
cannot prove fleet or helper support. The seven inventoried compiler files
have VERSION labels 1.24.9, 1.26.3, 1.26.5, 1.26.6, two distinct 1.26.7 paths
and 1.26.8; all read ELF machine headers are 62 (x86_64), none was executed by
that inventory, and none supplies selected-pin/bootstrap/transitive-closure or
aarch64 proof. Existing accepted experimental verification remains separate.

Two materialized Ruby carrier helpers have distinct callback bindings; one
callback invokes a Ruby netboot builder. These are file-content nominations,
not source-to-build, activation or deployment evidence. A Go carrier-env binary
would not make that callback chain or the whole carrier closure Ruby-free.
Retain the callback and keep the netboot port in its separate owner.

Before packaging source assignment, bind the exact selected Nixpkgs sources,
Go/buildGoModule declarations (at least the module's Go 1.23 plus actual helper
requirements), offline policy, build/host/target splicing, CGO/libc/ABI,
bootstrap/substitute availability and target check execution. A helper-only
standard-library package may nominate vendorHash=null and CGO_ENABLED=0 only
after its actual dependency/semantic proof; do not inherit CLI/hook wrappers or
root-wide package checks as helper dependencies. None of these choices is
selected by the delivered inventory. No guessed fallback, machine pin change
or runtime Ruby fallback is permitted.

Two source-level alternatives remain open pending that inventory: use the
machine's compatible pkgs.buildGoModule, or supply an explicitly selected
existing toolchain/package into the local package function while keeping the
machine's public configuration contract. The second is not authority to add an
input/overlay or assume closure equivalence. Return incompatibilities to lead.
There is no decision to silently choose the root toolchain for every machine.

flake.nix lists x86_64-linux and aarch64-linux; its existing testSystems covers
only x86_64-linux. Carrier modules are included for NixOS, not vpsAdminOS, by
system-list.nix. A carried vpsAdminOS image does not make the carrier helper a
vpsAdminOS-installed module. Later package verification must identify both ELF
architectures, actual interpreter/dynamic dependencies, Bash script content,
module option/enablement behavior and exact source/build association on each
supported machine pin. Cross-compilation alone does not prove target execution.
No whole-system/kernel build is required or selected for this helper brief.

Preserve both compatibility directions separately:

| Direction | Required ABI and later evidence |
| --- | --- |
| Old client → new helper | Existing PATH name carrier-env, -p PROFILE --set TOPLEVEL and -p PROFILE --delete-generations ID remain literal; opaque generation remains one argument. Exercise those argv through disposable fake tools and the packaged helper. |
| New client → old helper | Later Go deploy/generation callers must emit the same accepted argv and handle onChange failure after profile mutation. New client leaves are later work; pure argv tests here cannot certify them. |
| Existing profile/readers | Keep /nix/var/nix/profiles/confctl-ALIAS-OR-NAME with slash→colon naming, PROFILE-N-link/current targets and PROFILE/machine.json/inputs-info consumers. The helper adds no persisted format or migration. |
| Carrier → old builder | Keep the existing Bash onChange script and synchronous builder invocation. Builder failure can occur after profile change; no netboot/index/menu or builder fix belongs here. |

Replacements would enter ordinary new generations only after separate adoption
approval. Old generations legitimately keep Ruby/helper closures; do not remove
them. No synchronized fleet upgrade or public Nix option/output change is
required by this ABI proposal. Software recovery selects the previous generation
and its helper; it does not undo a profile change or restore deleted generations.
After partial failure, the operator must inspect the actual profile and onChange
result before a separately authorized rerun/recovery. No automatic retry or
promise of data rollback follows.

## Finite original characterization through existing owners

Use independently prepared source-backed original cases with the unchanged
ordinary compatibility harness; no production SSH, credentials, real profiles,
system activation, real nix-env, Nix daemon operation or network access.
Preparation is a separate assignment. The delivered CE descriptors are inert:
CE13 names on_change_exit 23 while its shown script ends exit 0; CE12 contains
both the normal exit field and an ENOENT fault nomination. Resolve those choices
explicitly in new finite fixtures (a real exit-23 fake script, an absent nix-env
alias with no fallback), keeping the delivered inventory unchanged.

Nominate the following cases, with exact later fixture bytes frozen before
original capture:

| Group | Inputs and independent observations required |
| --- | --- |
| Delivered ordinary/action set | CE01 set, CE02 delete, CE03 opaque "5 6", CE04/05 both last-action orders, CE15 profile spaces. Record exact nix-env argv, two serial requests, streams and fake profile/onChange markers. |
| Delivered validation/help | CE06 no action, CE07 no profile, CE08 leftover after valid options, CE09 implicit help, CE10 unknown option. Record complete stdout/stderr/status and zero child events; retain the original CE08 failure unchanged. |
| Delivered effect failures | CE11 nix nonzero, CE12 absent nix-env, CE13 onChange nonzero, CE14 script earlier failure/final success. Prove whether the second call ran and whether prior fake state remains. |
| Presence and values | Repeated profile; empty profile and empty generation; --set=value/-pVALUE; separate values with quotes/backslash/semicolon/dollar/space and leading hyphen; action missing its value. Bind exact argv and no shell expansion. |
| Parser ordering | Operand before options with POSIXLY_CORRECT absent and present-empty; -- terminator; both missing action/profile; unambiguous abbreviation and underscore spelling; ambiguous/unknown/missing switch. Do not infer parser acceptance from the Go implementation. |
| Dependency-only routes | Finite --help/-h and literal completion/version inputs under the selected Ruby; first no-tty with pager variables absent/empty. Tty/pager behavior needs a separate source/ownership decision, not automatic inclusion in an action capture. |
| Streams/process gaps | Two distinguishable child stdout/stderr values; explicit stdin consumed by first child then EOF at second, and first child not consuming input before second reads it. One finite self-signalling stub per selected phase, separate absent/nonexecutable onChange, and selected wait/spawn outcomes. No general signal framework. |

Keep filesystem effects below fresh disposable config roots. The harness does
not expand case argv; use relative profile values such as
`profiles/confctl-rack:node` under its fixed config CWD, with exact fake markers
and no real profile traversal. Pure ABI assertions separately retain absolute
production-profile construction. The Ruby original executable is derived only
by its existing two substitutions: pinned Ruby path and a disposable absolute
onChange script. Freeze the source/body inverse, interpreter, optparse source,
script bytes/mode, fake tool bytes and environment. No monkeypatch, rescue shim
or candidate-derived expected result is used.

Reuse the existing fixture-tool nix-env alias. A finite frozen onChange script
may execute an absolute disposable alias of that same fixture tool under the
distinct basename carrier-on-change, yielding a separately matched event; no
new fixture-tool behavior is needed. For CE14 use an explicit finite Bash script
whose false/true order and marker effects are recorded. Production onChange
bytes and these deliberately fake script bytes have different purposes and
must be labeled. Keep the same selected fake scripts/tools on both sides; real
Bash effects and source-only shell/environment predictions remain distinguishable.
The fixture tool's default stdin probe can consume one byte; it cannot prove
that a first child leaves nonempty stdin untouched. That one case instead needs
a finite frozen no-read nix-env stub (literal argv/marker only), followed by an
onChange rule with ReadStdin enabled. Preserve the stub marker as supplementary
evidence, without inventing a first fixture event. Signal fixtures are confined
to their own disposable child using existing fixture Rule.Signal, and select no
authority over arbitrary processes.

The existing harness owns ordinary case deadlines and sampled-owned-tree
cleanup. In run.go it starts a process group, installs its existing cancellation
and WaitDelay handling, then calls ownership_linux.go's sampled descendant
accounting. Preserve it unchanged. It supplies no strict private Go-observer
task/PGID/no-ctty/pidfd or actual P_ALL ECHILD proof; no such contract is borrowed.
A helper with inherited streams under this harness is still different from a
real terminal invocation. Cancellation/inherited-signal parity stays pending;
if closure would need held I2 machinery, stop that lane and return to lead.

Prospective observation argv, once every path is concretely frozen, is:

```text
COMPAT/bin/compat --observe --cases EXACT_CASE --binary ORIGINAL_HELPER --tools FIXED_TOOLS --evidence NEW_ORIGINAL_EVIDENCE
COMPAT/bin/compat --observe --cases SAME_EXACT_CASE --binary CANDIDATE_HELPER --tools SAME_FIXED_TOOLS --evidence NEW_CANDIDATE_EVIDENCE
```

These are symbolic binding recipes, not runnable selections. Use one exact
pathname per selected invocation; no broad glob or --registry/--hook-driver,
site extensions, real Git or expected-generation route. The outer environment
is explicitly cleared/bound to installed tools, fixed locale and disposable
HOME/TMPDIR, with no Ruby loader overrides or credentials. Candidate selection
also binds COMPAT_CANDIDATE_REVISION. The unchanged harness's child env is
HOME, TMPDIR, PWD, PATH, CONFCTL_TTY=0, NO_COLOR=1, PAGER="", LANG=C.UTF-8,
COMPAT_CASE, COMPAT_ROOT, COMPAT_TRACE and COMPAT_PLAN, plus only the exact
case-specific environment entries. Record actual raw argv/env/CWD and native
stdout/stderr/status for every operation.

Two launch details must be resolved before two-sided acceptance. run.go sets a
candidate SourceRevision only for a binary pathname containing
`confctl-go-prototype` (or the unrelated registry/hook route). A separately
bound fixture-only candidate launch pathname can satisfy that convention while
external provenance binds the real helper ELF/source; it is not a production
rename or a harness change. Ruby usage/backtraces embed its invoked script path;
distinct external package paths are not erased by existing root normalization.
The candidate-marker convention and an identical-argv0 arrangement must be
resolved together: an identical marker-bearing binary argument would label the
original as experimental too. No complete shared launch binding is established
by this proposal, and raw SourceRevision must not be rewritten to hide that gap.
Original-only capture can retain those bytes immediately upon later selection.
Before comparing such cases, lead must accept a concrete identical-literal
launch-path arrangement with separate immutable source/ELF evidence, or dispose
the mismatch explicitly. Do not change $0 inside the Ruby body, mask error
paths, invent equal output or add an executable-string normalizer. The approved
leftover correction is intentionally not an unchanged-Equal pass.

Reuse unchanged Load/Normalize/Equal and preserve their five cross-side
exclusions only: ConfigRoot, RunRoot, SourceRevision, Executable,
ExecutableSHA256. Freeze each exact case/FixtureSHA and declared existing
root/volatile normalization fields; retain ordinary whitespace, streams,
statuses/signals, whole file state/modes/links, ordered events and StdinMode.
Do not copy, alias, regenerate or open Expected for --observe. Validate complete
raw and normalized records independently; OBSERVED stdout alone is insufficient
because normalized WriteFile errors are not propagated by cmd/compat. Retain
trace JSON and its source-owned occurrence counters, not just a JSON glob.
Use the existing observation/correspondence route once selected, not a new
recorder/comparator framework or learned normalization.

The finite source bindings for that route are:

| Owner | SHA-256 |
| --- | --- |
| tests/compat/cmd/compat/main.go | 10027f4a7ddaf35a6726cf1615b2c17e29520ac78d7c50f4c10d566e8aed2d65 |
| tests/compat/harness/schema.go | a595877daee55255771290e7ff7f973097af84c3e6345fa1c998e9d62a8bbfb1 |
| tests/compat/harness/run.go | 0ef8bcbfeacb3de6a10f5114619ad5c84be33c32c23d9b9c148e2d2b1a85d43e |
| tests/compat/harness/normalize.go | cf781ef29a989e8624ea129aa87dc4a9ebbcaf82cd7f2484532d76d2211f01de |
| tests/compat/harness/ownership_linux.go | f2bedfdd0dcb7ab099d1f068f4f2760dd222c45f2663abf2d769b145deddf281 |
| tests/compat/cmd/fixture-tool/main.go | 2adf99b7491199f201eab2e8efb547d905a0dbaa10b1edfe4df60bf061b4e09e |
| tests/compat/tools.nix | d9d6a25da944a86bd905609d11bf265e1ee5c019b2b2c3e4cfb0f26833300ec8 |

## Focused tests and later gates

Actual-code pure tests must invoke the prospective parser/workflow, not duplicate
their formulas. Record literal call argv and ordering through the injected
function. Cover repeated options/last action, presence versus empty, opaque
generation strings, metacharacters, validation precedence and no-child exits.
Inject failure on each call and assert that nix failure skips onChange while
onChange failure retains an earlier disposable marker. Assert exact approved
extra-argv stream bytes/status and keep original-backed cases labeled separately
from synthetic expectations. Test that the private packaged script path is
passed as one executable with no appended arguments or early stat.

Review the tiny exec adapter for direct *os.File inheritance, unchanged cwd/env,
one Start/Wait and no second wait on error. Pure injected errors cannot prove
kernel signal/pipe/ownership behavior; separately selected disposable integration
must exercise the actual adapter, captured original failures and installed
package, with no real profiles. Do not use synthetic parser failures as original
observations or claim complete inherited environment equivalence from the
fixture tool's limited recorded env fields.

Before product source assignment, separately select the finite original fixture
preparation, its applicable quick/final-review gate and original observations
needed to resolve the policies above. This is independent of later product
review; no candidate implementation is needed to observe the original. After
lead accepts the resolved proposal, select source work on the four owning paths.
Protect shared process/core/CLI/site/SDK/inputs/registry,
all unrelated helpers, hooks, normal Ruby package/default, harness, fixtures,
references, pins and old packets. Record finite file/span preimages and inverses:
remove the new Go command/tests/local package and reinstate exactly the old
base.nix derivation to undo this unit. Preserve the onChange script body,
options and enablement. No migrations or application state conversion occur.

Prospective quick commands from the confctl source root are
`go test ./cmd/carrier-env -count=1` and `go vet ./cmd/carrier-env`, followed
by selected existing root/core/CLI regressions appropriate to the actual diff.
Use the declared cached experimental environment via
`nix develop --offline --no-write-lock-file .#experimental --command env GOTOOLCHAIN=local GOPROXY=off GOSUMDB=off`,
with exclusive GOCACHE/GOTMPDIR/output, fixed locale and no credential or network
inheritance. Its observed Go 1.26.5 belongs to verification; it is not a new
product toolchain requirement. Exact env/native argv/CWD and quick results are
later evidence. Building with a guessed per-machine toolchain is not permitted.

Keep the helper, bounded package integration and meaningful tests in one
coherent intended functional commit unless lead selects another boundary.
Retain existing Overcommit hooks and their effective inherited checks; Nixfmt
and RuboCop remain selected. Do not migrate hooks, enable unrelated checks,
skip signature/identity policy or bypass hook failures. Use the repository's
file-backed commit-message workflow; rationale must explain the helper port,
unchanged partial effects and explicit extra-argv correction. No generated
source/pin stream is introduced.

After intended commits and quick passes, parent selects independent mandatory
FINAL affected review at the eligible member's saved settings, before long
integration/package/candidate checks. Review covers parser compatibility,
literal argv/inherited effects, partial failure, platform/package consumers,
proportionality, integrity, history and no migrations. This design assigns no
reviewer. Separately selected longer verification uses a fresh policy watcher:
root/compat/default regressions as affected, both supported target package
builds/contents, candidate fake-tool observations against the retained independent
originals, and each mixed-version direction. Source/compiled/installed/runtime claims stay separate.
Stop and preserve first failure; do not retry automatically or introduce an
outer quiet timeout/autokill. Timing is verification evidence only.

## Acceptance and remaining decisions

This proposal is ready for lead inspection as a design, with these finite
prerequisites retained before substantive source assignment or acceptance:

1. Original observation of leftover status, then explicit acceptance of the
   complete correction above; any status discrepancy returns to lead.
2. Pinned OptionParser hidden/help/error behavior and its complete-helper
   disposition; no automatic pager/version/completion framework.
3. Original spawn/nonzero/signal and runtime diagnostic evidence, with an
   explicit decision for any further changed presentation; no shell/signal
   inference and no I2 containment expansion.
4. Exact selected per-machine Nixpkgs/Go/architecture/closure binding and lead
   selection of a supported package route. The completed inventory narrows the
   source prerequisites but does not close them or select a pin/fallback.
5. Concrete fixture, interpreter/ELF, source revision and usage-path binding
   before original/candidate correspondence, preserving unchanged normalizers.

Passing the finite fake-tool matrix proves only its accepted observations and
chosen correction. Real Nix/Git/editor/index/hooks/ctty/job-control/inherited
signals/cancellation and I2 acceptance remain blocked or separately unproved.
No new public restriction, normal-default replacement, merge, deployment,
production readiness or lifecycle action follows. Old evidence and failures
remain immutable. G1 awaits its separately delivered inventory; its held document
and both shared design files remain unchanged by this task.

The lead owns integration/tracking and a later authoritative pointer/guard
update. Portal registration remains held after the unfinished-creation refusal;
no start, repair or manual bypass is authorized. The session stays open:
[stable session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/).
