# Kernel build-tool profiles: design and implementation brief

Status: D3 accepted; implementation authorized by the user's "proceed with
implementation of the plan" instruction. A4 maintains implementation contracts
and release/check planning here. Kernel-owned immutable definitions and automatic
unused profile source retirement remain the accepted scope. Architect0 owns this
file; implementers own application changes. The lead owns plan/state, package
allocation/acceptance, shared-file windows and independent final review.

## Scope and evidence boundary

Provide a supported, generic vpsAdminOS catalogue of versioned kernel build-tool
profiles so a supported older kernel remains a viable livepatch target after the
system's nixpkgs input advances. When adding a supported kernel, capture the
tools selected from current `pkgs` and explicitly bind that immutable instance,
configuration, preparation inputs and exact target artifacts in its definition.
Livepatching automatically consumes the selected kernel's own descriptor.
Linux 6.12.48 requires its original build tools and target artifacts; their
historical admission evidence is not yet established. Other supported kernels
also receive explicit captured instances, not a moving current-tools default.
No old nixpkgs package set may be imported. Narrow recipes evaluated with current
`pkgs`, or exact retained immutable outputs exposed through a current-system
interface, are permitted. Kernel cache publication must include the tools, and
system closures must retain them. The existing weekly retention transaction also
removes versioned profile source units that no surviving supported definition
needs. Source removal preserves immutable objects and roots required by old
boots, active patches and recovery.

D/D2/D3 delivered the accepted plan using public repository sources: vpsAdminOS
through the canonical bare repository and the cited tagged Nix source/manual.
A4 updates that design and check plan while the assigned implementers execute.
The user's implementation authorization includes feature work/checks/publication,
not repository-default integration or production deployment. No session lifecycle
or root cleanup is authorized by implementation or completion.

Public design/code/manifests require independently derived public-source/input
evidence. Sensitive user-supplied runtime observations may guide the assigned
provenance owner's private comparison, but their host/system identifiers,
diagnostic content and copied goldens must not enter this ordinary file, tracking,
commits or published manifests. Private capture stays in chat or that owner's
verified ignored and untracked local files. A public recipe evaluated now is a
reconstruction until evidence establishes its relationship to the original.

Public baseline: vpsfreecz/vpsadminos `staging` at
`9e45da2f118d5a41dac891c6d70abb47ba6c4eef`, verified by SSH `git ls-remote` on
2026-12-05. The advertised `master` was
`4658d40f8ca459194b578aa30b0f9bb344cd7ee2`; this design uses staging because it
contains the current kernel and numbered-livepatch interfaces. Public source
links below are pinned to the chosen baseline. No historical output identity is
assumed from a kernel version or the date of a source commit.

Implementation base: `81a76e5b3c39d02a03a1c32b72e84f9d842c5202` (`staging`). A4
verified that the design base is its ancestor and inspected the complete
two-file refresh (19 additions, 3 deletions): image-repository `options.nix` and
`shared.nix` add a build lock and post-run exit-status semantics. Kernel,
livepatch, retention, instructions and flake-input content is unchanged, so the
pinned public evidence below remains applicable. Worktree registration/hooks
are lead/implementer0 preparation; architect0 does not repair them.

## A4 implementation contracts and release boundary

This section fixes the initial implementation API and release conditions. It
refines the accepted design below without authorizing a package independently
of the lead's allocation. Routine implementation questions go directly between
the named owners; scope/identity/ownership changes return through the lead.

### Retained-record API v1 — F/P0

Owner: implementer0. File: `os/packages/kernel-build-tools/retained.nix`, with
focused fixtures/checks under its `tests/`. It exports:

Import arguments are `{ lib, pkgs ? null }`. Metadata-only consumers may pass
`lib` alone (or an unforced throwing `pkgs` thunk); only materialization forces
`pkgs.linkFarm` and `pkgs.stdenv.hostPlatform.system`.

- `retainStorePath :: string -> context-bearing string`, for one validated
  original top-level store root, using the accepted `appendContext` mechanism.
- `materializeRetainedRoots { record; } -> { root; roots; artifacts; }`.
  `root` is a genuine current-pkgs link-farm derivation; `roots` maps logical
  names to original context-bearing root strings; `artifacts` maps declared
  child names to paths interpolated beneath those original roots.
- Pure record validation/metadata access, with no store probes, coercion to Nix
  path literals, `readFile` of store objects, availability checks or materialization.
  `validateRetainedRecord` and `retainedRecordMetadata` return the same validated
  plain record; do not build a second accessor framework.

Plain JSON/Nix-serializable input, with `schema = 1`:

```nix
{
  schema = 1;
  id = "immutable-record-id";
  system = "x86_64-linux";
  roots = { # Logical names, original top-level store-root STRINGS.
    # tool = "<captured original store root>";
  };
  artifacts = { # Optional child mappings, never invented Nix outputs.
    # compiler = { root = "tool"; relativePath = "bin/cc"; };
  };
  closure = { # Each reachable store root -> admitted NAR/reference evidence.
    # "<store root>" = { narHash = "sha256-..."; narSize = 1; references = []; };
  };
  metadata = { }; # Kind-specific plain identity/provenance, no derivations.
}
```

The snippet is a schema sketch, not a valid admitted empty profile. Validate
required roots, closure coverage/reference edges, field types, labels and child
mapping root membership. `relativePath = ""` denotes the root itself; otherwise
require a normalized relative path with no absolute path or parent escape.
The complete closure map covers the union of reachable roots, not merely direct
outputs. Do not retain unrelated audit derivers or an old bootstrap graph.

Generic `validateRetainedRecord`/metadata projection proves plain schema,
context-free JSON compatibility and complete declared graph/path structure;
saved NAR/hash/reference values are not proof of actual bytes. Materialization
checks the selected record system against the supported current-pkgs system and
may add small build-time child-existence checks. Actual recursive content,
signature and availability verification belongs to explicit capture/admission
evidence. Do not add a full NAR scan or network verifier to every resolution or
metadata listing.

`id` is an authored immutable identifier, not proof of content. `metadata` is
opaque to generic F; profile and kernel validators own its kind-specific fields.
Store plain context-free receipt data; attach Nix context only at explicit
materialization. Capturing a record is an explicit maintainer operation over
real outputs and recursive evidence, never a hidden Nix accessor or a new
general-purpose capture subsystem required by F. Cache trust remains external.

F is sufficient to execute now after lead allocation: use harmless real local
store objects, a real link farm and synthetic out/dev/config roles to prove
pure evaluation, original referents, child mapping, recursive references,
substitution/offline/missing-child refusal and source-independent record use.
Do not compile a kernel, admit production profiles, migrate the catalogue,
invent a kernel derivation facade or depend on historical private data. F's
identity/closure results and limits are returned for lead acceptance before P0.
Known quick checks run inline; uncertain/long checks follow monitoring policy.

F is accepted at `47942225cbad8402b6c192a9d67b7e52a9ebc113` on evaluator/daemon
Nix 2.34.9. Its real public fixtures prove source-independent opaque contexts,
derivation inputs, original links/entries/requisites, lazy metadata, isolated
signed-cache recursive substitution/prepared-offline use and relevant refusals.
The focused JSONv4 reader rerun completes the reported evidence without repeating
unchanged passing cases. This establishes the generic retained-record mechanism;
compiler/stdenv adapters, historical admission and production cache durability
remain separate gates. P4a's shared-doc prerequisite is separately accepted at
`ec521202bd164eac5a1984affb2106d875b083e3`.

### Typed tool and kernel descriptors — P0/P1 boundary

P0's resolved `kernelBuildTools` has `profileId`, `toolInstanceId`, `mode`,
`record`, `root`, `cc`, `bintools`, `buildCC`, `buildBintools`, `stdenv`,
`buildPlatform` and `hostPlatform`. The compiler adapters carry actual admitted
wrapper metadata/setup semantics, including targetPrefix and bintools/libc traits;
raw strings are not compiler derivations. `toolInstanceId` is exactly the lowercase
hex result of `builtins.hashString "sha256" (builtins.toJSON validatedPlainToolRecord)`:
the complete immutable plain tool record includes schema, root graph, artifact
mappings and metadata. It is distinct from `profileId`. Changing the record
changes the instance and requires admission. Supported mode is `retained`;
`experimental-current` is explicit unadmitted/manual use only. F does not prove
these compiler/stdenv adapters; P0/P1 must qualify them.

Required tool-record artifact roles are `cc`, `bintools`, `buildCC` and
`buildBintools`. Each maps its original wrapped tool's top-level root with
`relativePath = ""`; root labels are arbitrary and native roles may alias.
This is not a four-root limit: declare separate unwrapped compiler, libc/runtime,
setup and helper roots/artifacts where needed. A version banner, closure membership
or profile label cannot replace these exact bindings.

For a genuine adapter with a new output, the settled additive binding is
`passthru.kernelBuildToolReference = { schema = 1; role; toolInstanceId; original; }`.
`role` is the corresponding artifact role; `original` is the dependency-bearing
original root obtained from that record through F. Each typed tool carries its
own binding. The adapter's real `outPath`/`drvPath` remain its own. Constructors
check role, instance hash, original value and exact string context against the
record/materialized roots, as well as adapter system/traits. This is correspondence
validation, not authentication of arbitrary passthru values: realized command
referents, setup and recursive references need the P0b proof below. Adapter
provenance never replaces original referents in released target identities.

P1a may complete its generic constructor using direct genuine original-output
equality with the required contexts for its explicitly unadmitted current-tools
fixture. It must reject a new-output adapter on that path. The retained-adapter
branch is a bounded P1 integration change only after accepted P0b evidence; do
not admit it merely because the new passthru has the right shape.

P1 owns `validateKernelBuildRecord record` and
`mkKernelBuildReference { record; retained; kernelBuildTools; }` in the kernel
definition/reference helper. The plain kernel record has:

- `schema = 1`;
- `definition = { kernelVersion; buildRevision; platform; zfsMode;
  buildToolProfile; }`, with `zfsMode` equal to `ordinary` or `builtinZfs`;
- `modDirVersion`, and `source = { rev; archiveHash; }` for declared archive
  provenance, never inferred from a prepared tree;
- `artifacts`, one generic retained-record value with original roots, child
  mappings, complete closure evidence and config/preparation metadata;
- `derivers`, an audit-only mapping from artifact root name to original drv
  string, or `null` when honestly unestablished; and `toolInstanceId`.

Do not duplicate outPath dictionaries alongside the generic artifact record.
`retained` is exactly `materializeRetainedRoots { record = record.artifacts; }`.
The constructor checks all correspondences and returns
`{ schema = 1; record; artifacts = retained.artifacts;
kernelBuildTools; root = retained.root; }`. Expose it as
`passthru.kernelBuildReference`; `passthru.kernelBuildTools` is the same typed
adapter. Require both exact toolInstanceId equality and profileId equality with
the definition, plus build/host platform and selected mode correspondence.
Missing original deriver metadata does not become a current drv or establish
historical provenance.

Bind `retained.root` structurally through the genuine link farm's existing
`entries`: exact `roots/<name>` and `artifacts/<name>` keys/values and dependency
contexts must match the validated record and supplied maps. This detects ordinary
swapped aggregates without adding a digest passthru. Pure Nix object/passthru
checks do not authenticate arbitrary spoofed values or prove the realized link
tree; actual output/requisite checks remain F and qualification evidence.

Artifact logical roles are source, config, kernel, dev, preparedSource,
preparedBuild, vmlinux, moduleSymvers, moduleLds, image and notes as required by
the selected producer/runtime path; mappings identify roots or exact children.
The schema must distinguish an original artifact from a deterministic derived
view, such as extracted notes, and qualify any mapping before claiming identity.
No new path is silently labeled original. Configuration facts used for vermagic
and other guards come from the admitted configuration, never current defaults.
P1 reports an actual required-consumer gap before changing this boundary.

The P1/P2 fixture must prove original `scripts/module.lds` and Module.symvers
through the admitted dev/prepared-build output and modDirVersion. Current code
derives/copies/compares these files; a plausible adapter dev directory cannot
replace their original referents. No new gen1 canonical identity field is needed
merely to expose the existing child mapping.

For P1a's current modular x86 native target, require source, config, kernel, dev,
preparedSource, preparedBuild, vmlinux, moduleSymvers, moduleLds, image and notes.
Require preparedSource/preparedBuild beneath the original dev output at
`lib/modules/<modDirVersion>/{source,build}`, vmlinux at `dev/vmlinux`, symvers at
`preparedBuild/Module.symvers`, moduleLds at `preparedBuild/scripts/module.lds`,
and image at `kernel/bzImage`. Public `manual-config.nix:311-333` at the refreshed
base confirms these source/build directory and vmlinux relationships; it does
not establish availability of any historical output. The original config root
can differ from `preparedBuild/.config`; their content correspondence requires
admission evidence rather than forced path equality. Cross-system mappings
remain unsupported until qualified. A builtinZfs target additionally supplies
the admitted `zfsBuiltin` preparation artifact; ordinary mode must not invent it.

The kernel artifact record requires `metadata.zfsMode` equal to the definition
and a minimal `metadata.artifactOrigins.notes` declaration: either
`{ kind = "original"; }` or
`{ kind = "derived"; fromArtifact = "vmlinux"; method = "elf-notes"; }`.
Both require an explicit notes artifact mapping. Derived notes need extraction
and content correspondence evidence outside pure validation and do not establish
original dev identity. These fields are P1-specific; F's generic metadata stays
opaque. No wider provenance framework is introduced by this grammar.

P2 consumes the selected package's constructor result for the entire target,
including image/notes guards; P3 roots its `root` and the tools' `root` through
ordinary system outputs. P2/P3 do not reconstruct data from record strings or
an independently selected version. Only `.record` is serialized as evidence;
materialized Nix objects/adapters are not JSON receipts. Actual compiler adapter
and complete package facade feasibility remain release dependencies.

### Pure source inventory v1 — P1/P4 boundary

`kernelBuildInventory = { schema = 1; definitions = [ ... ]; profiles = { ... }; }`
is plain metadata, evaluated with `lib` only. Definition rows are exactly
`{ kernelVersion; buildRevision; platform; zfsMode; ownerRoot; revisionRoot;
buildToolProfile; sourcePaths; }`. Profile entries map profile ID to
`{ ownerRoot; sourcePaths; }`. Paths are repository-relative sorted unique owned
regular files, including imported pin/source metadata and config/preparation/
receipt payloads. P1 validates complete declared revision/platform/mode coverage;
rows sort deterministically by version, numeric revision, platform and mode.
Profile keys sort lexically. No store availability or profile materialization
is part of this export.

Each definition row includes its revision `default.nix`. Variant-specific
payload paths may differ and rows within one revision may share metadata paths;
their union must exactly match all owned Git files for that revision. Reject
cross-revision/profile ownership overlap or paths outside the fixed owning root.
Each declared platform has both existing `ordinary` and `builtinZfs` modes in
this release; no partial inventory may masquerade as unsupported-mode policy.

P4 joins this declared inventory with exact Git `{ path, mode, oid }` entries,
then computes the existing D3 `inventoryDigest`/`transactionPlan`. It does not
substitute Nix store identity for source ownership. P0 owns profile-unit schema;
P1 owns definition export/strict validation; P4 owns source-plan/apply/verify/
recheck. This contract releases pure fixtures and documentation independently
of F and historical admission. Production source-deletion enable still waits
for source-independent retained-record proof and complete catalogue conversion.

### P0 capture/profile and public adapter release brief

Owner: implementer0, following accepted F and lead allocation. P0a is sufficient
now; it does not depend on historical kernel admission or P1a completion. Its
complete deliverable is immutable profile data/validation, explicit public-tool
capture, pure registry enumeration and focused checks. P0b then qualifies the
genuine native adapter using that captured public data. The split exists because
F does not establish which original wrapper traits/setup hooks current stdenv
actually needs; naming and historical data are not reasons to hold P0a.

**P0a files and API.** Own new
`os/packages/kernel-build-tools/{profile,capture}.nix`,
`tools/capture-kernel-build-tools.py`, focused tests below the existing
`kernel-build-tools/tests/` and its technical README. Consume `retained.nix`
unchanged unless a concrete defect is reported to its owner/lead. Do not edit
P1's helper, catalogue/definitions, P4's transaction or shared flake files in
this first package. Test profile units live under fixtures, not the supported
production profile directory.

`profile.nix` imports `{ lib }` and exports:

- `validateKernelBuildToolProfile profile`, returning the validated plain unit;
- `kernelBuildToolInstanceId record`, validating the tool record before applying
  the exact Nix digest above;
- `readKernelBuildToolProfiles { profilesDir; }`, returning profile ID to validated
  unit using only repository-source reads. It neither forces pkgs nor probes the
  store. Deleting a unit requires no hard-coded registry import update.

A unit's required `default.nix`, imported with `{ lib }`, returns exactly
`{ schema = 1; profileId; record; sourcePaths; }`. `record` is F's complete plain
tool record with `id == profileId`; `sourcePaths` is the sorted unique full
repository-relative regular-file ownership list, including default.nix and every
imported record/pin file. The unit is self-contained and cannot import another
profile or moving package set. In production its ownerRoot is fixed to
`os/packages/kernel-build-tools/profiles/<profileId>`; the pure inventory projects
`{ ownerRoot; sourcePaths; }`. Fixture roots are explicit test inputs, never a
production override. Unknown entries, symlinks, missing markers, labels that
disagree with directory names, unowned payload or dangling references fail.

Source ownership checks validate the complete declared regular-file unit; they
do not authenticate arbitrary Nix code or discover all imports it might execute.
Self-contained source and no mutable/foreign imports remain admission/review
invariants, backed by the captured plain record and source-independent fixture.
Use the simple generated/imported receipt pattern; no Nix AST parser or new
sandbox subsystem is required. Do not describe ownership validation alone as
proof of import independence or public provenance.

Tool-specific metadata minimally requires
`{ kind = "kernel-build-tools"; buildPlatform; hostPlatform; capture; }`.
The platforms are explicit system strings; initial admission is native
`x86_64-linux`, equal to F record.system. `capture` is plain audit data with
`{ nixpkgsRev; nixpkgsNarHash; attributes; derivers; }`: an exact public locked
input revision/hash, role-to-selected-public-attribute labels, and root-name to
actual original drv string or honestly unknown null. These are provenance
claims checked during capture/admission, not runtime roots or trust grants.
Additional declared helper/unwrapped/setup artifacts are allowed. Adapter traits
must be captured from real public values; P0a reports the bounded trait inventory
needed for P0b instead of guessing historical wrapper fields or making a partial
receipt production-admitted. P0b adds only the concrete validated trait schema it
needs, coordinated here before P1 consumes it.

`capture.nix` is an explicit maintainer expression over the exact supplied locked
current `pkgs` and selected real tools/helpers. Its interface is
`{ lib, pkgs }: { profileId; nixpkgsRev; nixpkgsNarHash; tools; helpers ? {}; }`;
each of the four required `tools` roles and each explicit helper supplies
`{ package; attribute; }`, with a genuine package and its public selection label.
It produces a JSON-compatible
capture specification: F id/system/roots/artifacts/metadata without closure.
Resolve the four required roles explicitly; build/host may share native outputs.
Capture then-current actual wrappers, declared unwrapped/runtime/setup/helper
inputs and honest derivers from genuine values. It must not import historical
pkgs, choose a moving supported default or materialize all known profiles.
`metadata.observedTraits` may record actually observed wrapper targetPrefix,
isGNU/isClang, nativeTools/nativeLibc and linked compiler/binutils/libc referents
as the bounded P0b audit inventory. Missing traits remain unknown, not invented
defaults. Retain observed linked outputs as explicit additional original roots
where available. This audit data is covered by the instance digest but is not
yet an admitted adapter trait schema or evidence of setup compatibility.
The Python operation accepts `--spec FILE --output FILE`, obtains actual recursive
NAR/hash/size/reference metadata with the installed Nix CLI, validates complete
reachable coverage and writes the plain F record atomically only on success.
The capture query uses existing local paths with substitution disabled and
compares declared original derivers honestly with available registered evidence;
missing evidence cannot become a guessed current derivation.
Do not treat input metadata as verified content or silently build/substitute a
missing root. Tool realization/preflight is an explicit preceding operation.
No cache credentials, trust grant, private diagnostic data or host/toplevel
metadata enter a specification or output. A small operation suffices; no capture
service, new database or second generic evidence framework is needed.

P0a acceptance: one public current-pkgs native capture with exact lock/input and
attribute evidence; four original wrapper bindings and complete recursive record;
deterministic instance digest; native aliasing and added helper-root coverage;
lib-only enumeration with throwing pkgs/absent-store receipts; malformed/current/
omitted profile, wrong role/system, incomplete graph and source ownership refusal.
Re-materialize the captured record from a fixture without its profile-source unit,
checking original contexts/entries and no deleted-source import. Reuse F's unchanged
generic signed-cache/offline results; do not rerun its entire batch. Pure listing
can enumerate unused valid units; dangling definition references remain invalid.
Capture is public fixture evidence, not historical kernel/profile admission.

P0a is accepted at
`68b6507bb7061d855c5ac9f925c97d549f9b42b1`. The owner reports successful real
public capture/content verification, atomic refusal and source-independent use;
the one late symlink-discovery failure was corrected by forcing regular-tree
preflight before unit import, and the affected plain-receipt checks then passed.
Capture/CLI inputs were unchanged, so their successful evidence was not rerun.
The original run's public receipt supplies the trait inventory below. This is
not compiler/setup execution evidence or historical admission.

**P0b genuine adapter, next dependency.** After P0a acceptance, implementer0 owns
`os/packages/kernel-build-tools/{default,adapter}.nix` and its focused tests.
`default.nix` imports `{ lib, pkgs }` and exposes
`resolveKernelBuildTools { profile; }`, returning the settled typed descriptor.
It consumes a complete validated profile directly; source-independent retained
records never re-import a profile ID. A catalogue lookup is a separate pure
registry selection before resolution. No argument defaults to current tools.
An experimental-current helper, if retained at all, stays outside the supported
registry and cannot satisfy supported admission/checker rules.

The sufficient P0b input grammar is now grounded in P0a's existing public record.
Consume its `metadata.observedTraits` and `metadata.observedSupportFiles` through
an adapter-specific validator; do not rewrite that record to label it qualified
or introduce another profile/adapter registry. `adapter.nix` takes
`{ lib, pkgs }: { profile; retained; }` and returns the settled typed descriptor;
`retained` is F's materialization of exactly `profile.record`. The resolver checks
that correspondence and computes the existing toolInstanceId. Qualification is
evidence for the exact record plus adapter recipe/input graph, not a boolean or
an alias that authorizes arbitrary records. `mode = "retained"` describes the
resolution mechanism; production admission is still a separate catalogue gate.

The first supported adapter branch is native GNU on x86_64-linux, with explicit
buildPlatform/hostPlatform/record.system agreement. Require these actual plain
traits for all four tool roles: string targetPrefix, nativePrefix and suffixSalt;
boolean nativeTools, nativeLibc and isGNU. For this branch targetPrefix and
nativePrefix are empty, nativeTools/nativeLibc are false, isGNU is true and the
captured suffixSalt is `x86_64_unknown_linux_gnu`. Compiler roles additionally
require `isClang = false`, their original `bintools` path and `unwrapped` path;
bintools roles require `isLLVM = false` and their original `unwrapped` path.
Unknown, missing or incompatible required traits refuse this branch. Other audit
fields are not automatically reflected into compiler passthru or treated as
qualified capabilities. Cross, Clang and native-outside-store wrappers are not
silently adapted by this proof.

Resolve the original path-valued traits through retained artifacts, never by
adding context to an unvalidated arbitrary string. The required relationships
are cc→bintools/ccUnwrapped/ccLibc/ccLibcDev and
buildCC→buildBintools/buildCCUnwrapped/buildCCLibc/buildCCLibcDev;
the bintools roles bind bintoolsUnwrapped/buildBintoolsUnwrapped respectively.
These are artifact roles; their root labels remain arbitrary and aliases are
valid. The materialized path for each linked artifact must equal the recorded
trait where present. libc/libc-dev correspondence is also checked against the
actual original wrapper support files, not inferred from a current libc attribute.
The public proof uses native aliases; do not claim independent differing host/
target tool-instance or cross qualification from that single fixture.
The first adapter branch enforces those aliases: cc and buildCC original
referents must match, as must bintools and buildBintools. Differing native pairs
refuse until separately qualified. Original setup-hook exports such as NIX_CC
and NIX_BINTOOLS must keep their original roots; do not rewrite them to the new
view derivations merely to make a smoke assertion match.

Support-file records map each wrapper role and safe relative file name beneath
its original `nix-support/` to `{ sha256; size; }`, with lowercase SHA256 hex and
nonnegative size. Require setup-hook and utils.bash for each wrapper, compiler
orig-cc and binutils orig-bintools, their orig-libc/orig-libc-dev correspondence,
and the captured flag/dynamic-linker/propagation files actually used by this
branch. Validate every declared file structurally and verify its recorded bytes
when realizing the small adapter/check. Missing or changed required support files
fail; do not recreate them with today's wrapper generator. Keep metadata listing
free of store reads. Reuse P0a's complete content/closure evidence and verify only
new adapter bindings/setup behavior; no duplicate public capture or NAR rehash is
needed just to build a view over the same original roots.

Use the smallest genuine current-pkgs adapter over captured original wrapper
outputs, preserving their executable/nix-support referents and the settled
kernelBuildToolReference binding. Derive required targetPrefix, binutils/libc,
unwrapped compiler and setup traits from the public capture, not plausible names
or version text. Expose only actually supported facets; do not fake a derivation,
drvPath/outputNames or override behavior that reconstructs using today's tools.
The resulting stdenv uses the qualified target/build compilers, but its own
current helper/setup graph is honest new adapter provenance. Record that graph
separately; frozen tools alone do not prove historical or bit-identical builds.

The concrete first candidate is a genuine small derivation linking original
wrapper bin/nix-support entries and required original payload, with the recorded
traits and per-role kernelBuildToolReference in passthru. Linked unwrapped/libc
facets needed by current consumers must also have honest dependency-bearing
representations; their original roots remain separate from any new adapter
outputs. Do not copy the full current compiler attribute set onto an old path.
Use the ordinary current-pkgs stdenv compiler replacement interface to construct
the real stdenv, and demonstrate that target/build commands use the selected
tools. Its setup machinery remains current and separately qualified. If a link
view cannot meet a real required consumer facet, return that precise limitation
instead of fabricating the facet or silently generating a replacement wrapper.

A concrete current-stdenv adaptation is permitted for its inherited
`disallowedRequisites`: the replacement stdenv may discard Nix dependency context
from those exclusion values only, after converting each to its fully resolved
store-path string. Preserve the exact list, text, order/multiplicity and active
output check. Reject unresolved placeholders or invalid paths. Negative reference
constraints must not pull forbidden bootstrap derivations into the build graph.
Keep all positive tool/libc/setup/artifact inputs and their context unchanged;
do not clear the guard, broaden its policy or alter the shared current pkgs.
This changes the genuine adapter's provenance graph, not original tool identity.

Validate byte-identical actual exclusion values with empty contexts and inspect
the new derivation/plan before realization under the unchanged bootstrap guard.
Prove refusal with one small already-local forbidden-reference fixture using the
same transformation; never realize a missing bootstrap object to test rejection.
Use an actual excluded original only if already local, otherwise a harmless local
fixture plus equality of the real exclusion list. The stopped initial large plan
is not permission to build its dependencies. Compiler/setup proof remains unrun
until the bounded replacement succeeds through the existing check process.

A bounded trace may find an additional required public trait/helper such as
version or expand-response-params. Obtain it from the exact locked public source
and actual output, not a derivation name or historical guess. Declare any needed
root/mapping and produce a distinct fixture record/instance when its contents
change; preserve P0a's original receipt and digest. Return the concrete interface
addition to D/P1 before consuming it across packages. This is the only allowed
trait follow-up, not a new whole-toolchain investigation or recapture campaign.

The first P0b milestone is the bounded current-source consumer check and public
native adapter proof against this grammar, not another broad investigation.
Return any concrete missing required facet and the qualified original binding to
D/P1 before cross-owner integration.
Acceptance includes a tiny real C compile/link/run through the adapter stdenv,
an explicit HOSTCC compile, assembler/linker/binutils calls, targetPrefix/platform
checks, hostile ambient PATH and actual original executable/setup referents.
Inspect input/requisite evidence for original wrapped/unwrapped/runtime/helper
objects and ensure audit-only derivations do not root a historical graph.
Wrong instance/role/original/setup mapping or unsupported cross mode must fail.
No kernel or actual kpatch qualification is implied by a C smoke test. If current
setup cannot preserve a required original behavior, stop that adapter path and
return the precise gap; do not silently rewrap/recompile and label it original.

P0's overlay and `nix/flake/checks/default.nix` exports follow in an allocated
shared-file window: `pkgs.kernelBuildTools` is the resolver/helper attrset and
`lib.kernelBuildToolProfiles` is the plain profile map. Export the small
kernel-build-tools check without kernel realization or eager profile substitution.
P1 owns the combined `lib.kernelBuildInventory` composition. Lead sequences its
flake-export window with P2/P3/P4; no owner edits another's seam implicitly.
P0a's delivery released its index window; later edits and commits follow the
lead's new allocation, with no inherited window. Use required hooks and focused
quick checks; uncertain-duration realization/compilation goes through the normal
watcher. Inspect planned outputs and stop unexpected compiler/kernel bootstrap
builds instead of starting a new build campaign. Deliver exact source/input/head,
owned files, commands/results and adapter/admission limits for each acceptance.

### P1 production definition and strict-catalogue release path

For a historical-version reconstruction branch, the next prerequisite is one
bounded public recipe/capture preparation package, allocated after the responsible
owner's current package. Establish the required target/build compiler and
binutils versions from available evidence, then independently tie the proposed
public inputs to authoritative upstream sources and immutable archive/patch
hashes. Do not copy private diagnostic values into source goldens or infer an
unknown tool version from another tool's banner. The source of a historical
recipe may be read as public provenance without evaluating/importing its old
nixpkgs package set.

Prefer an exact-version attribute in the current locked pkgs; if absent, specify
one narrow current-pkgs recipe with explicit upstream source and compatible
patch/configuration inputs. Preserve the required old versions while treating
current wrappers/libc/setup/helpers as declared new candidate inputs. Supply the
exact proposed output graph, cache availability/preflight result and expected
build scope before realization. A missing output never starts a hidden rebuild;
an unexpected bootstrap graph or incompatible recipe returns a concrete blocker.
This preparation is not a full toolchain/kernel campaign. Realizing that one
candidate, capturing its actual outputs and qualifying the adapter precedes
definition B admission; its complete kernel/livepatch and isolated older-boot
checks follow the normal review/check ordering. P0b's newer public fixture remains
only an adapter proof and cannot substitute for these version constraints.

P1a's generic constructor package below is accepted. P1b's pure inventory can
proceed independently. After P0b's genuine adapter proof, implementer1 may receive the bounded production
adapter/definition package: `linux/{packages,available-kernels,default,generic,
manual-config}.nix`, new definition selection/adapter helpers, and
`os/modules/config/kernel.nix`, with existing checker/tests and exact-entry workflow
inputs. These are future owned files, not a simultaneous P1a expansion.

First implement/qualify the selected-package facade against an independently
publishable public captured target. Its own derivation is honest; original out/dev/
config/source/prepared/image/notes referents, tool instance and modDirVersion
remain the recorded tuple. A facade cannot fabricate original output/deriver
attributes or silently fall back to reconstruction. All ordinary/builtin-config,
platform and paired ZFS selections use one definition before any package is
constructed. Extend the constructor's retained-adapter branch only with P0b's
accepted original-binding/trait evidence. Missing required facets are refusals.
Public fixtures can establish shape and selection before any supported catalogue
change; they cannot establish original availability or released gen1 equivalence.

Then capture/admit each intended supported version/revision/platform/mode from
independent public evidence: explicit immutable tools, full generated config,
source and preparation inputs, original output roots/children and honest provenance.
For new builds the receipt follows the real qualified build. For an existing
published target, current evaluation or a reconstruction never fills missing
original evidence. G2 remains the actual original-artifact gate. Preserve every
existing supported entry until it is genuinely admitted or the lead resolves its
specific blocker; do not silently drop it, relabel it or install a current default.

Supported catalogue conversion, the complete pure inventory export and strict
checker activation form one atomic source change. Revision-1 facades retain
legacy metadata; definitions explicitly list all source payload and ordinary/
builtinZfs variants; immutable profile units match P0's exact schema. Freeze
published definition/profile contents and reject new omitted/current entries,
mutable shared inputs, stale descriptor/identity or unknown source ownership.
Add sibling revision selection only when an actual supported change needs it.
No revision-dependent production path is released with version-only ZFS lookups.

P1's acceptance uses existing catalogue/entry-check tests plus coherent selection,
config-drift and original-tuple fixtures; it supplies the complete pure
lib.kernelBuildInventory to P4 and selected descriptor/root to P2/P3. Check custom
overrides supply matching metadata or refuse. P4b's missing-export refusal stays
intact until this conversion is admitted. Production source retirement additionally
needs the typed retained-record independence proof and preserved roots; private
recovery results do not relax any gate. Any unavailable original receipt blocks
that catalogue conversion, while accepted generic infrastructure remains useful.

### P1c retained-adapter reference and kernel-package facade

This sufficient next package is owned by implementer1 after lead acceptance of
P1b, capacity confirmation and allocation. P0b is accepted at
`b57394fd2596bc99e9315ebcf1ff7cef68d5665d`: its guarded small plan and five-test
native proof establish the public native-alias adapter, original command/setup
bindings and preserved exclusion checks. This releases the following integration
against that adapter; it establishes no historical tool, kernel or cache admission.

Own `os/packages/linux/build-reference.nix`, its existing
`tests/build-reference.nix`, new `os/packages/linux/build-reference-package.nix`
and focused facade fixtures under `os/packages/linux/tests/build-reference/`.
Consume P0b/default/adapter, F and P1b without editing them. Do not edit production
kernel selection, catalogue/definitions, boot modules, livepatch code, flake
exports, P3 root helper or P4 transaction files. This is a complete nonproduction
reference/facade package, not activation of an incomplete catalogue migration.

Extend the constructor's retained branch to validate the actual P0b typed tools:
strict P0a tool record/profile/instance/platform/mode agreement, F root entries
and contexts, and each required tool's
`kernelBuildToolReference = { schema = 1; role; toolInstanceId; original; }`.
Original values and contexts must equal that role's recorded/materialized root.
The genuine adapter's own output/derivation remains different and honest; do not
compare its new outPath as though it were the original compiler. Check the real
stdenv's target-cc binding and the qualified native-alias scope. Unknown traits,
roles, modes, instance/root swaps or unsupported native pairs refuse. Preserve
the explicitly unadmitted experimental-current direct-output fixture branch;
it must not become a supported fallback. This extends structural correspondence
using accepted actual adapter evidence, not authentication of arbitrary passthru.

`build-reference-package.nix` imports `{ lib, pkgs }` and exports
`mkKernelPackageFromBuildReference { kernelBuildReference; definition;
nativeBuildInputs; }`. Definition is P1b's selected frozen definition metadata;
validate its version/revision/profile/source labels and selected platform/mode
against the reference. The explicit nativeBuildInputs list is supplied by the
frozen preparation specification. It has no current/default inference: each
input must be a captured original tool/preparation referent or a genuine qualified
view bound to one. An unrecorded ambient helper refuses. An explicitly empty
list in a link-only fixture makes no claim that real kernel preparation needs
no helpers; completeness is checked on actual target admission.
Membership and binding are sufficient for this preparation package, not proof
that the explicit ordered helper list is complete for a real kernel. Do not add
an unestablished preparation metadata key or helper-identity framework to P1c.
The frozen preparation specification and actual producer/input qualification
establish that later completeness and preserve changes as distinct candidates.

Return a genuine small current-pkgs derivation with its own real out/dev outputs
linking the corresponding recorded kernel trees. Its outPath, dev output and
drvPath are adapter identities; the descriptor continues to expose the original
kernel/dev/source/config/prepared/image/notes paths. Preserve existing source/
dev child relations, including Module.symvers and scripts/module.lds. Use no
kernel compilation, copied original drvPath, invented outputNames or inherited
kernel-builder override that invokes today's kernel recipe. Unsupported package
facets fail explicitly. Ordinary derivation mechanics may rebuild the small link
view; they do not authorize reconstructing the underlying kernel.

Minimum known consumer facets are version/modDirVersion from the record,
src/configfile from its original artifact mappings, the qualified stdenv,
explicit nativeBuildInputs, and the frozen definition's legacy features. Features
may be empty only when absent in that immutable definition; no mutable defaults
are consulted. Expose the unchanged reference and its tools through the agreed
passthru fields. Platform facts come from the validated record/adapter pair.

Also expose `kernel.config`, derived from the admitted full config artifact,
not merely a configfile path or current configuration. Reuse the existing
compatible plain CONFIG_* representation/reader; no new config parser framework
or hash schema is required. Existing target construction uses SMP,
PREEMPT_BUILD/PREEMPT_RT, MODULE_UNLOAD, MODVERSIONS, MODULE_SIG_FORCE and all
existing RANDSTRUCT guards before computing vermagic/signature. Validate that
these facts reflect the actual captured config. This explicit facade resolution
may read the materialized config; metadata-only inventory remains store-lazy.
A small direct readFile fold of assignments and explicit not-set comments is
appropriate without IFD or shell evaluation. Preserve the existing unset
semantics when a known boolean guard is absent from an admitted complete config;
generated configs can omit disabled or unavailable conditional symbols. Do not
require all nine names to appear or consult current defaults. Reject malformed
or conflicting explicit guard values. Config authenticity/completeness remains
the artifact-admission obligation; these parser rules do not admit truncated
configuration data or add fields to frozen identity records.

Acceptance uses the accepted public tool record/adapter and harmless genuine
kernel-shaped fixture outputs, including ordinary/builtinZfs metadata cases.
Check retained-branch success, copied-label/instance/context/facet refusal,
actual out/dev link referents and recursive roots, original descriptor path
preservation, config-guard truth, explicit helper binding and package identity
separation. Changing metadata/view paths must not rewrite a frozen gen1 tuple.
Here P1c proves that original tuple in the descriptor; it does not claim the
unmodified legacy target constructor already uses it when given the new facade.
P2 must explicitly consume the original descriptor referents before production
selection can use the facade, preserving the existing gen1 normalization.
Do not claim real kernel ABI, ZFS integration or original historical artifacts
from these fixtures. No production boot, target page or catalogue is changed.

Reuse P0b's unchanged native proof; P1c runs its own focused pure/metadata checks
and small link-view realization, not another compiler or cache capture campaign.
Inspect the planned derivations and retain the same unexpected-build refusal.
An actual previously unrepresented consumer facet is a bounded D clarification,
not permission to guess a value or silently widen the facade. Report exact
files/head/checks and remaining integration limits. P0b's commit window is already
returned; P1c gets a fresh lead window after its prior package is accepted.
P2's target/producer wiring and P3's system/module integration follow accepted
P1c evidence; the public-fixture boundary does not activate supported metadata.

### P2a descriptor consumption and P3b ordinary module roots

These are sufficient dependent integration briefs, subject to lead allocation
and fresh owner capacity. P1c is accepted at
`1c47f13281edb1de304d92c9e6025dffaabe9e22`: 27 pure and 19 experimental checks,
four native groups with 24 retained/facade assertions, genuine out/dev links,
config/helper facets and mismatch refusal. P3a is accepted at
`c03a1f5cb271380852860ea156cde5b0f36f3f7b`. Reuse their exact public receipts
and P0b adapter evidence. No recapture/compiler build or historical inference is
needed for these integrations. The packages add consumers of settled interfaces;
they do not admit a supported catalogue or enable the production inventory export.

**P2a / implementer2.** Own `os/livepatches/lib.nix`,
`os/packages/livepatch-module/` consumer code and existing focused fixtures,
`os/packages/kpatch-build/` invocation plumbing if required by that consumer,
`os/modules/services/livepatches/default.nix`, and only the livepatch-context
section of `nix/flake/outputs.nix`. Add focused tests beside the existing producer
checks, reusing P1c's public fixture interface read-only. Do not edit the P0/P1
helpers/fixtures, kernel selection/catalogue/checker, P3 module, retained-module
import semantics, release manifests or existing qualification data. Lead sequences
any later P3 outputs.nix edit after this package's context edit and commit.

Make the existing `mkConfiguredTarget`/target-build path consume
`kernel.kernelBuildReference` whenever the selected kernel has that descriptor.
Revalidate record/instance/platform/mode and facade correspondence through the
accepted P1/P0 interfaces; no independently selected profile/target parameter.
Use the descriptor's materialized original artifacts for source, config, kernel,
dev, preparedSource/preparedBuild, vmlinux, Module.symvers, scripts/module.lds,
image and notes, with selected builtinZfs preparation where applicable. In
particular, preserve original kernelOut/kernelDev and exact tool referents in
the existing generation-1 canonical target, never the facade's own out/dev/drv.
Keep original unknown derivers null/audit-only. Do not fabricate a derivation
with an original outPath merely to reuse the old normalizer.

Use the actual typed adapter/stdenv for execution, and distinguish its new output
identity from the original role binding used by target identity. Source/config/
preparation/vmlinux/symvers/module.lds must be the same selected referents used
by both preparation and identity comparison. Expected image/notes and module
guards must follow that selection too. Preserve derived-notes qualification
limits; no extracted notes path establishes an original dev tree by itself.
Frozen `kernel.config` supplies existing vermagic/signing/RANDSTRUCT guards:
absent known booleans retain existing unset semantics, explicit conflicts refuse,
and neither current defaults nor a new all-fields-presence requirement is added.
Use the facade's ordered explicit nativeBuildInputs with accepted record/view
membership. An unrecorded helper is an error; membership still does not establish
real preparation completeness. Frozen feature/mode labels cannot be overwritten.

This helper restriction covers the selected kernel's preparation inputs.
Standalone host diff/inspection tools from the explicit kpatch producer package
remain genuine producer inputs; they need not be mislabeled as original kernel
helpers. Their exact outputs, script patches and dependency graph are producer
provenance. A current host helper is not original-target evidence or permission
to replace target/build compiler roles. Changed helpers/scripts require the
later new-producer capture and identity gate.

The reference record does not contain an independent frozen feature map. P2a
checks known feature boolean shape, mode/platform and any guard correspondence
derivable from the captured config. It cannot authenticate arbitrary copied
feature labels from that record alone. Actual definition admission binds features
to the selected definition; an unchecked feature affecting target semantics
remains an admission gap. Do not invent a feature-origin metadata key or claim
that shape validation supplies that proof.

For descriptor preparation, assemble a writable work tree from captured
preparedSource and generated preparedBuild entries. Preserve the source's top
Makefile; omit only the build tree's O= forwarding top Makefile and source entry
(if present, require that link to name the captured preparedSource). Merge absent
or identical entries; unexplained differing source/build content refuses rather
than silently overwriting source. The explicitly mapped full config,
Module.symvers and scripts/module.lds are authoritative exceptions: copy them
as writable work files and compare bytes against their original referents.
Keep both original prepared inputs and the original tuple in the derivation.
Do not generic-rewrite symlinks, edit source Makefiles or follow links to mutate
immutable trees. A required escaping/writable link or unknown O= layout returns
a concrete preparation blocker. This is a declared candidate transformation,
not a new original artifact. Keep the legacy archive branch unchanged.

Small staging fixtures cover O= forwarding, exact authoritative files and
collision refusal. They do not prove actual kpatch reset/clean/reprepare behavior
on a real kernel. Builtin-ZFS preparation must use the admitted source/ZFS
correspondence without blindly applying copy-builtin twice; an unestablished
already-prepared relationship is an execution/admission gap, not a guessed mode.

Bind CC, HOSTCC and binutils at the actual supported kpatch invocation points;
inspect only the existing invocation plumbing needed to implement this binding.
Do not assume that exporting a variable makes the pinned script honor it. Keep
the real compiler wrappers/setup, targetPrefix and native build/host semantics.
Prevent ambient PATH from silently selecting another compiler/linker and retain
all current compiler, symbol, relocation, config and skipped-object refusals.
Do not disable a guard or invent helper/version traits to make the fixture pass.
An actual missing kpatch interface/facet is a bounded D blocker, not permission
to reconstruct a kernel or create another adapter framework.

I2's bounded pinned-script trace found hardcoded compiler/binutils selections and
missing HOSTCC make bindings. A descriptor-only patch to the locally copied
pinned builder is permitted within this package, leaving the generic legacy
kpatchBuild package unchanged. Guard exact expected script fragments and compute
internal KPATCH_* absolute commands from validated adapters; do not allow ambient
or caller replacement of those required bindings. Add the actual HOSTCC/HOSTLD
and binutils make bindings used by the script; basename recognition must remain
limited to supported compiler/linker roles. Preserve compiler/LD checks. Record
the patched script/input identity: the unchanged base kpatchBuild output alone
does not identify the modified execution. No new candidate is admitted here.

Preserve the current no-descriptor catalogue behavior until its separate atomic
conversion; this is pre-conversion compatibility, not a fallback for a declared
immutable definition. A present but invalid/mixed/experimental descriptor must
fail, and an admitted definition may never fall through to current tools. Service
and flake contexts use the one selected kernel object. Introduce no caller
targetReference, node-specific selection, new release ordinal or automatic load.

This package preserves the existing gen1 canonical JSON/digest for an unchanged
original tuple and keeps adapter provenance additive. It does not declare a
changed producer realization equivalent to a released module. No numbered
candidate, new gen2 preimage/schema or released artifact is created here. The
already required gen2 execution-reference normalization and actual new-candidate
capture are a later P2 admission package, once the concrete complete prepared
target and builder/helper tuple exists; production activation remains blocked on
that package when a definition changes the execution/target identity. This limit
does not invalidate the original-referent consumption and execution bindings
implemented here. Preserve the existing narrow retained-module exception.

Include every selected materialized artifact, including source/image/notes, as
an actual context-bearing producer derivation input. Passthru and plain record
strings are insufficient. Direct inputSrcs represent original top-level roots;
check child/alias values and contexts separately. An aggregate root dependency
does not prove direct inputs, and build inputs alone do not prove output GC
liveness. P3's actual output links retain that separate responsibility.
An additive observational sidecar may contain `.record` plus an explicit small
script/binding provenance projection: genuine base builder, patch/input identity
and role command/original bindings. Do not serialize whole adapter attrsets,
create another admission schema or change canonical/released identities.
Prospective patch/command inputs are declared evidence; final patched bytes are
observed only when actually produced. The sidecar proves neither execution nor
original correspondence, runtime rooting or changed-producer equivalence.

Acceptance: focused existing evaluator/producer tests show exact original gen1
tuple equality through the real P1c facade, original child/image/notes/config
selection, mode/platform/toolInstanceId consistency, and rejection of swapped
source/dev/config/preparation/tool/helper/instance values. Inspect instantiated
producer inputs and emitted invocation bindings, including HOSTCC/binutils and
hostile-PATH cases using an existing faithful harness where available. Do not
call shell mocks or derivation inspection proof of actual kpatch/kernel behavior.
Reuse accepted P0b execution evidence within its scope; actual producer/ABI and
old-boot checks remain G4. Small fixture realizations require an inspected plan
containing only expected already captured tools and tiny fixture/link outputs.
Stop unexpected compiler/kernel/bootstrapping plans; no real target build is
allocated here. Report exact test inputs, hashes, commands and unrun producer
coverage, then use a lead-granted hook/commit window.

**P3b / implementer3 — accepted.** Lead accepted
`7982c19ac346defef1ef82987f714eb7ea12b0ae` over P1c. The three owned files passed
17 module assertions and the exact tiny-output realization with actual links,
direct/recursive references, audit exclusion and livepatch-disabled behavior;
required hooks and peer-preservation reconciliation passed. This establishes
the module/fixture boundary below, not production import or cache durability.
Own new
`os/modules/config/kernel-build-tools.nix` and focused module fixtures under
`os/packages/kernel-build-tools/tests/module/`. Consume accepted roots.nix and
P1c unchanged; do not edit P2 files, root-helper schema, profile capture/adapter,
kernel selection, flake exports, CI workflow or main module import. The ordinary
module is tested explicitly now; P1 adds its production import only with atomic
admitted catalogue conversion. No feature-enable switch or alternate root API.

Define `boot.kernelBuildTools.retainedProfiles` as a typed list of complete
self-contained P0a profile units, default empty. The selected tools come only
from `boot.kernelPackage.kernelBuildReference`; require a valid retained-mode
descriptor when this module is imported. Extra profiles retain support/recovery
tools and never select a producer target. Call `mkKernelBuildRoots` for the
selected descriptor plus those units; preserve exact-instance deduplication,
same-ID collision refusal and source-independent materialization.

Expose its genuine `system.build.kernelBuildTools` and
`system.build.kernelBuildReference` outputs. Add ordinary
`system.systemBuilderCommands` links at `toplevel/kernel-build-tools` and
`toplevel/kernel-build-reference`. The actual symlinks must reference both
outputs, even with livepatching disabled. No passthru-only rooting, tool-profile
dependency on kernel/system, audit-derivation rooting, whole old-system closure
or automatic registry-wide retention. Do not mutate a live generation or GC root.

Acceptance uses the real module evaluator with P1c's accepted fixture selected
kernel and strict retained profile units. Cover selected-only, additional
profile, duplicate, collision, missing/experimental descriptor, wrong platform
and disabled-livepatch behavior. Realize a tiny test toplevel using the evaluated
ordinary builder commands, then inspect actual links and recursive references
for both selected artifacts and tools. Retain the source-removal proof already
established by P3a; do not rerun its unchanged capture/cache campaign. Clearly
label this small module fixture: it does not prove a production system build,
durable cache root, switch or CI publication. Stop any unexpected nonfixture
build before realization; use lead-owned monitoring and short Git windows.

Both packages can proceed in their disjoint paths. P1 owns the remaining atomic
selection/catalogue/module-import/strict-checker/complete-inventory conversion;
P3's flake publication and kernel CI routing follow that admitted selection and
P2's outputs.nix window. They remain unreleased here. Missing production inventory
continues to block P4 source retirement. No supported entry is dropped or silently
reconstructed to activate these helpers. No deployment occurs in P2a/P3b;
rollback retains the old selected package, released artifacts and managing
generations. Actual cache durability and B-on-old-A qualification remain explicit
later gates, independent of successful fixture integration.

### R6 public exact-version recipe and preflight prerequisite

Owner: implementer4, if lead confirms capacity after accepted P4b and allocates
this bounded prerequisite. It is independent of P1 facade/root integration:
it selects and evaluates proposed compiler packages, without using a selected
kernel descriptor or claiming old-boot compatibility. The required historical
versions remain constraints; P0b's newer fixture is not an allowed substitute.

Deliver one evidence-backed public version/source/patch selection and exact
current-locked tool recipe proposal, with derivation/cache preflight and expected
build scope before realization. Start from the already identified public target,
input/recipe evidence and required-version constraints conveyed by lead. Separate
evidence that a version is required from evidence that its upstream source and
candidate recipe are public. Do not infer the original version from today's
catalogue evaluation or claim that a public recipe proves the historical binary.
If the constraints cannot be independently corroborated, return that precise
gap rather than broadening recovery or requesting host access.

Use the current pinned pkgs' exact-version attributes where available. Otherwise
propose the smallest narrow recipe using current pkgs with immutable public
upstream source, explicit compatible patches/configure inputs and declared
wrapper/libc/binutils/helper dependencies. Inspect only the relevant compiler/
binutils recipe and authoritative source/patch references needed for that one
proposal. Reading identified historical public recipe metadata is permitted;
evaluating/importing a historical package set is not. Do not add a generic recipe
registry, multiple speculative alternatives or a full bootstrap reconstruction.

No production profiles/definitions, existing package helpers or shared files are
edited in R6. The proposal and evidence can be returned in chat; if a small Nix
preflight expression is necessary, keep it in the owner's session-local temporary
area, with no private diagnostics or copied historical store-path goldens. It is
not published or admitted merely because it evaluates. Public-input facts may
be recorded normally; private comparison inputs remain chat or verified ignored
and untracked storage only, and never enter an evaluation intended for publication.

Preflight may instantiate the exact proposed current-pkgs derivation and inspect
its output/input graph plus configured public-cache metadata. It must not realize
packages, substitute NAR contents, build a compiler/kernel, run target tests or
touch a host. State which outputs already exist, which need a build and whether
the graph is bounded; do not relax an unexpected-bootstrap guard. A recipe/type
incompatibility or missing required input stops this one proposal with its exact
blocker. Cache absence is reported build scope, not an automatic fallback build.

Acceptance is a concrete reproducible proposal tied to exact public inputs and
required-version evidence, honest expected outputs/dependencies and a bounded
subsequent realization/capture/check plan; a substantiated missing-input/recipe
blocker is also a complete prerequisite result. Actual output capture, retained
adapter checks and the separate B kernel/livepatch/old-boot qualification remain
future packages. Lead owns acceptance and any later realization allocation.

### R7 single current-pkgs GNU recipe and metadata preflight

Accepted at `8ba9686add3b77ceb09bdfd7161356a0c82a1b46` over P2a
`799263537ffcab87e4c121e288d823d82c7de198`: five recipe/test/README files,
required hooks and peer reconciliation passed. The genuine seven-node local
constructor/scope checks passed.
The one standard native offline dry-run over the frozen five `drv^*` roots
exited 0 in 0.494 seconds and proposed 811 derivations, including stage0/bootstrap.
This violates both the 32-derivation ceiling and forbidden-build guard, so R7
preflight stops as a substantiated blocker before cache queries. Exit 0 means
the planner completed, not that its proposed work is acceptable. The exact
selected inputs/output set lacks an acceptable offline plan; this does not prove
the same build count online, cache absence or compiler/source incompatibility.
No realization occurred. The existing recipe/local-scope proof is retained
without source changes to hide the result; R7 is complete as a substantiated
preflight blocker, not a successful build/admission package.

Any later continuation first needs a separately allocated assessment establishing
an acceptable exact dependency plan, including configured-cache feasibility if
applicable, under unchanged trust and forbidden-build limits. That assessment,
archive/zero-fuzz patch checks, compilation, capture and actual adapter/kernel/
old-boot qualification remain unrun. This result releases no further package,
collector, cache sweep or build campaign and does not permit a wider allowlist.

This is a sufficient implementation/preflight brief for implementer4 after lead
allocation and capacity confirmation. R6 is accepted as a substantiated blocker:
the locked gcc14 is 14.4.0, binutils is 2.46, and a GCC version/src-only override
leaves the lexical BASE-VER check and other version sites wrong. R7 resolves that
specific recipe defect. It does not revisit original-target recovery or establish
which tools built an original binary. These public release choices construct a
distinct B tool instance satisfying the comparison constraint; absence of public
original correspondence does not block this explicitly new candidate.

Own only `os/packages/kernel-build-tools/recipes/gnu-compat.nix`,
`recipes/gnu-compat-sources.nix`,
`os/packages/kernel-build-tools/tests/recipes/{preflight.nix,test_recipe.py}` and
a coordinated bounded README addition. No overlay/default export, profile unit,
kernel definition, flake lock or production selector changes. Architect owns
this brief; I0 clarifies existing capture/adapter mechanics and lead owns any
later realization allocation. Source/check work is disjoint from P1/P2/P3;
README and index/commit windows are explicit lead allocations.

`gnu-compat.nix` imports `{ lib, pkgs, nixpkgsSource }` and returns genuine
`cc`, `bintools`, `buildCC`, `buildBintools`, `stdenv`, plus `unwrapped =
{ cc; bintools; }`. This is a package-construction result, not a resolved retained
profile or `kernelBuildTools` descriptor: it has no invented record, instance
hash, retained binding or admission flag. Native x86_64-linux GNU C/C++ only;
buildCC aliases cc and buildBintools aliases bintools. No caller version choice,
registry, moving input, cross, multilib, PGO or extra-language branch.

Use the already locked public nixpkgs revision
`02c2b5b48355961ddce5bb2b7d5dd1a56449ed65`, NAR hash
`sha256-3bA0YD6HvigPzB3zsjIM2Q7KxflxFDV/+CqQG3n7F08=`. The test entry imports
that explicit source with no overlays and verifies the supplied pkgs/source
correspondence. Never import/evaluate an old package set. The source file records
these independently read official immutable release inputs:

- GCC 14.3.0, `https://gcc.gnu.org/pub/gcc/releases/gcc-14.3.0/gcc-14.3.0.tar.xz`,
  SHA512 `cb4e3259640721bbd275c723fe4df53d12f9b1673afb3db274c22c6aa457865dccf2d6ea20b4fd4c591f6152e6d4b87516c402015900f06ce9d43af66d3b7a93`,
  from that release directory's `sha512.sum`.
- Binutils 2.44, `https://ftp.gnu.org/gnu/binutils/binutils-with-gold-2.44.tar.bz2`,
  SHA256 `34733ea495cc0e50e70db4e5890dec28ac41f0e14c4a165e69cf27fb99a8c4c8`,
  from `https://sourceware.org/pipermail/binutils/2025-February/139195.html`.
  The with-Gold archive is required: plain 2.44 omits Gold, while the selected
  current native recipe enables it and touches its makefile.

These are source-metadata observations, not archive-byte or signature checks.
No source archive was downloaded during design; hash verification remains the
normal fixed-output fetch gate in a separately allocated later realization.

Start with the current native gcc14 unwrapped recipe, preserving reproducible
native compilation with `profiledCompiler = false` and `--disable-bootstrap`.
Make one explicit, guarded adaptation of all identified version-sensitive
attributes: name, version, src; both embedded BASE-VER strings in postPatch
(comparison and diagnostic); the one versioned gxx include-directory configure
flag; passthru.version; meta.description and meta.identifiers.cpeParts version.
Preserve the BASE-VER check and update its expected value. Guard each replacement
by its exact old fragment/count; reject residual old recipe-version sites in
these owned fields. Do not recursively rewrite arbitrary derivation strings,
change dependency identities or merely relabel version/src.

Before applying those transformations, require the pinned recipe source shapes.
SHA256 values relative to nixpkgsSource are:

| File | SHA256 |
| --- | --- |
| `pkgs/development/compilers/gcc/default.nix` | `ad119486ecbf1d4cb1a786d0eb532e29cdd32de5847bd9a4e66138ba688de3c4` |
| `pkgs/development/compilers/gcc/versions.nix` | `c11367c7a98fe18711edcc9667697828e75a2a1f2d6cecfa85733d144bf00e91` |
| `pkgs/development/compilers/gcc/patches/default.nix` | `5d80f27d98517d67c00ef513b8f22d1757147733d0179823f6441a6bb2adba14` |
| `pkgs/development/compilers/gcc/common/configure-flags.nix` | `1b954890b4703a2131bf40699abfafbae79ce49d02dfc9a8e7b926c230b67d7c` |
| `pkgs/development/compilers/gcc/common/meta.nix` | `82cd1d4e98f0066ab844c18ee5633fd4639bde71e14269506a1c347d5c8569e2` |
| `pkgs/development/tools/misc/binutils/default.nix` | `a49cf1ae8f9e9bf0bca0bdc655ea522e75e13cf679f8170fe9e724b9f6a4f1b2` |

The inspected native GCC common builder/libgcc/dependencies/pre-configure path
adds no other patch-level version adaptation. Keep the current selected native
patches: gcc-12-no-sys-dirs, 13/no-sys-dirs-riscv,
13/mangle-NIX_STORE-in-__FILE__, ppc-musl, cfi_startproc-reorder-label-14-1 and
c++tools-dont-check-enable-default-pie. The pinned source fixes their actual
filenames/content. Do not borrow unexamined historical patches or drop a failing
patch. Preserve existing patch flags and add zero-fuzz application. Compatibility
with the current libc, including sanitizer source, is unproved; a needed extra
patch returns a concrete blocker for D instead of expanding this package.

For binutils, instantiate the same pinned current recipe directly with
`pkgs.callPackage (nixpkgsSource + "/pkgs/development/tools/misc/binutils")`.
Bind `stdenv = pkgs.stdenv` and `buildPackages = pkgs.buildPackages //
{ stdenv = pkgs.stdenv; }` explicitly, with `noSysDirs = true`, Gold enabled,
Gold-default disabled, shared libraries enabled and all-targets disabled.
All remaining constructor arguments come from this same current pkgs scope.
Then override that result's final version/src with the with-Gold input above
and retain its exact pinned eight-patch list and configuration.

This corrects the observed R7 direct-graph blocker: overriding the exported
binutils-unwrapped value retained its upstream bootstrap-stage4 constructor
stdenv/compiler. Those edges established the wrong constructor scope, not an
availability or proposed-build result. The public recipe explicitly consumes
stdenv.mkDerivation and buildPackages.stdenv.cc, so both must match the intended
current native inputs. Do not feed candidate-dependent buildStdenv into binutils:
that would create a cycle through the candidate binutils wrapper. Keep the
already-real current native stdenv here; the accepted negative-exclusion context
rule still applies only to the separate replacement stdenvs below. Do not filter
positive dependencies or add stage4 tools to an allowlist.

After lead releases the frozen source, rerun affected recipe checks and exact
root instantiation, then direct metadata inspection only. Compare exact native
stdenv and compiler derivation/output bindings and validate intended public
source/patch/configuration/output shape before recursive/cache work. Unexpected
constructor inputs stop again. No additional local/cache metadata is needed to
decide this correction; subsequent graph/cache preflight must distinguish graph
ancestry from outputs that actually need a build. No recursive/availability/build
claim was established by the stopped first direct-graph inspection.
Its plugin-api-header helper follows finalAttrs.src, so must see the new source.
The relevant version is not closed into a separate postPatch check as in GCC.
Require zero-fuzz patch application here too. Expected unwrapped GCC outputs are
out/man/info/lib/libgcc/checksum; binutils outputs are out/info/man/dev/lib.
Preflight reports actual output names/paths and stops on a conflicting shape.
These siblings are build products, not a requirement to root audit-only outputs.

Route the selected candidate binutils through both the final wrapper and the
GCC build's native target inputs. Construct the build compiler through current
`pkgs.wrapCCWith { cc = pkgs.stdenv.cc.cc; bintools = candidateBintools;
libc = pkgs.stdenv.cc.libc; ...; }`, not `pkgs.stdenv.cc.override`.
The latter was observed to retain a bootstrap-stage4 wrapper-construction scope
despite selecting the intended compiler and binutils. Construct the final compiler
with the same current wrapCCWith function, substituting only the new GCC for cc.
Construct candidateBintools through current pkgs.wrapBintoolsWith over the new
unwrapped binutils and the same current libc. All three are genuine new wrappers;
none acquires the identity of an existing original output.

For all three wrapper calls, bind the scope-sensitive arguments explicitly:
`stdenvNoCC = pkgs.stdenvNoCC`, `runtimeShell = pkgs.runtimeShell`,
`expand-response-params = pkgs.expand-response-params`,
`coreutils = pkgs.coreutils`, and `gnugrep = pkgs.gnugrep`.
Require this native branch's actual traits to match nativeTools=false,
nativeLibc=false, nativePrefix empty and noLibc=false; preserve genuine current
libc/dev, GNU traits and the derived empty targetPrefix. Do not copy entire
wrapper attrs, synthesize facets, use an old wrapper's override closure or strip
positive tool/helper contexts. The current unwrapped build compiler and these
existing current helper outputs are inputs, not new compatibility recipes.

Build and final replacement stdenvs both use `pkgs.overrideCC pkgs.stdenv`
with their respective genuine new wrappers and the existing narrow negative
exclusion normalization. Binutils itself continues to use the unchanged current
native stdenv; it cannot depend on the wrapper containing itself. The complete
intended local constructor graph is:

| Constructed node | Required constructor and positive binding |
| --- | --- |
| New unwrapped binutils | Current native stdenv/build compiler; same pinned recipe/source/patch policy. |
| Candidate binutils wrapper | Current stdenvNoCC/runtime/helpers; new binutils and current libc. |
| Build compiler wrapper | Current stdenvNoCC/runtime/helpers; existing current unwrapped compiler, candidate binutils wrapper and current libc. |
| GCC build stdenv | Current native base; build compiler wrapper; unchanged current shell/initial tools/setup plus exact negative exclusion normalization. |
| New unwrapped GCC | GCC build stdenv and corresponding native buildPackages/targetPackages views; selected candidate assembler/linker. |
| Final compiler wrapper | Current stdenvNoCC/runtime/helpers; new GCC, candidate binutils wrapper and current libc. |
| Final stdenv | Current native base; final compiler wrapper; same preserved base inputs/exclusion rule. |

The next owner correction and check is one batch across this graph, not another
single override experiment. Before running it, trace the remaining relevant
constructor argument bindings together; preserve exact before/after fields and
direct edge identities/output selections for the roots and these named helpers.
Assert actual wrapper construction stdenvs equal current stdenvNoCC (using the
derivation metadata when a facet is not exported), compiler/binutils/libc/runtime/
response-helper bindings, both replacement stdenvs' cc and positive base inputs,
and preserved ordered exclusion strings/contexts. Do not invent exported facets
to satisfy tests. Keep all source/version/patch/native-prefix/zero-fuzz guards.

After lead releases the frozen source, run one affected combined audit/root
instantiation/direct-helper inspection. Only a complete local-scope pass permits
the previously allocated recursive/cache metadata batch. An unsupported facet,
cycle or unexplained constructor binding returns a precise blocker, without an
allowlist change. Exact current helpers may themselves have historical derivation
ancestry; matching their intended identity does not establish local/cache
availability or permission to rebuild an unavailable bootstrap dependency.
No graph read in this correction establishes execution or realization.

Pass that same stdenv through the GCC recipe's explicit native buildPackages and
targetPackages views as needed; dependencies uses the latter selection for
target-build/link inputs. I4's bounded source clarification established that
the existing --with-as expression is cross-only. For this native branch, require
no pre-existing --with-as/--with-ld selector and append one explicit pair pointing
to the genuine candidate binutils wrapper's `bin/<targetPrefix>as` and
`bin/<targetPrefix>ld`. Use its actual native targetPrefix (expected empty), not
a guessed target.config prefix. Preserve dependency contexts on both paths;
preflight checks them, while actual command use remains later qualification.
Do not shallow-copy/relabel a compiler derivation's
bintools facet. The build compiler remains an already selected current compiler;
it must not depend on the new GCC being compiled. Final wrappers pair the new
GCC with the new binutils and current declared libc/setup inputs. If overrideCC
is needed, reuse the accepted P0b rule: strip context only from resolved negative
disallowedRequisites strings, preserving exact ordered exclusions and their
active check; preserve all positive tool/source contexts.

The preflight entry accepts only `nixpkgsSource` and exposes `audit` (plain
version/source/patch/configuration/output evidence) and `buildOutputs` (the exact
unwrapped packages, genuine wrappers and final stdenv). Use ordinary commands,
with the owner supplying the verified current public source path:

```sh
nix-instantiate --eval --strict --json --option allow-import-from-derivation false --option substitute false os/packages/kernel-build-tools/tests/recipes/preflight.nix --arg nixpkgsSource "$publicNixpkgsSource" -A audit
nix-instantiate --option allow-import-from-derivation false --option substitute false os/packages/kernel-build-tools/tests/recipes/preflight.nix --arg nixpkgsSource "$publicNixpkgsSource" -A buildOutputs
nix derivation show --recursive "$recipeDrv"
nix build --dry-run --no-link --offline --option allow-import-from-derivation false "$recipeDrv^*"
nix path-info --json --store "$configuredPublicCache" "$candidateOutput"
```

These commands are planned, not run results. Inspect requested/direct derivations
before recursive expansion. Metadata lookup uses only already configured public
caches and enumerated outputs, with bounded timeouts and no NAR download,
substitution, source fetch, realization or build. No trust/config changes.
Use the existing test runner for quick source-shape, version/check preservation,
output/alias/native flags and assembler/linker input assertions. A changed pin,
missing replacement fragment or unsupported platform fails closed.

**Final R7 preflight: standard planner only.** This replaces the earlier custom
version-4 collector/worklist/hash-decoding plan. That collector stopped on an
ancestor representation, before local/cache queries; no required-input or
availability blocker was established. Its temporary scripts/fixtures are only
disposable evidence, not a product deliverable. Do not extend or rerun them.
Reuse the accepted seven-node constructor proof and the existing retained graph.
The standard planner step below has now run once with the guard-stopping result
at this section's start; it is retained as the exact method, not a rerun request.
Its conditional cache stage was not reached.

Run the installed Nix planner once over these exact frozen roots, selecting all
declared outputs (`^*`, 18 selected output paths already recorded by I4):

```sh
timeout 60s nix build --dry-run --no-link --offline \
  --option allow-import-from-derivation false --option substitute false \
  --max-jobs 0 --builders '' --option fallback false \
  '/nix/store/kwnjlwmmppw5v8801n2pg7ms88282lhb-gcc-14.3.0.drv^*' \
  '/nix/store/60f51hyg7ckc1xkr9yxn86sg2mix0azr-binutils-2.44.drv^*' \
  '/nix/store/cl2pjckkb85p4adijnlalns8rgvd90k3-gcc-wrapper-14.3.0.drv^*' \
  '/nix/store/7hnrygi8i4z8w9yswcx1i5ksjq3gk3mf-binutils-wrapper-2.44.drv^*' \
  '/nix/store/nnj028q458zkvap3c4az95g1yxi9adjg-stdenv-linux.drv^*'
```

Preserve complete stdout/stderr and status. Nix owns fixed-output interpretation
and required-input planning; the 994-node historical ancestry is not the proposed
build set. A root mismatch, timeout, planner error, unresolved/dynamic required
input, or more than 32 proposed derivations (or the previously frozen smaller
ceiling) stops with that exact result. Compare actual proposed identities with
the seven-node proof and declared sources/helpers; names alone are not proof.
Any proposed bootstrap/stage0, extra compiler, kernel/libc rebuild or changed
platform/scope is a blocker, not a reason to widen the allowlist. No source,
NAR, derivation or output is fetched, substituted or realized by this check.

If the plan passes those guards, use standard metadata commands for a finite
set only: the existing 18 selected output paths plus outputs of derivations
actually reported missing. Obtain any additional concrete paths with
`nix-store --query --outputs <exact-missing-drv>`; no recursive graph dump or
custom version-4 decoding. A required path that the native tools cannot report
is a concrete blocker. Keep at most 32 distinct output paths, at most two
already configured public caches, and the previous ceilings if smaller. A set
that exceeds the bound is reported without widening it or hiding required work.

Query those concrete paths in one `nix path-info --json` batch per configured
cache, each bounded by `timeout 20s`; no recursive reference sweep. Use the same
finite paths with offline, substitution-disabled local path-info if additional
local-state labels are needed. Do not add a cache, change trust, run a resolver,
enable IFD or call copy/build without dry-run. Report missing/timeout/unknown
metadata honestly; a cache hit is only metadata for that object, not recursive
closure availability, signature/content verification or an obtainable NAR.
Keep the offline proposed-build set separate from cache-presence annotations;
do not implement a custom substitution cutoff or claim an exact online build
plan from these lookups.

Acceptance is the exact native planner set categorized as new GCC/binutils,
small wrappers/stdenvs, fixed-output source fetch work and ordinary helpers,
with finite cache annotations and explicit gaps, or an authoritative planner/
required-input/budget blocker. No specific unsupported native-planner behavior
currently justifies a custom collector. A newly demonstrated planner limitation
returns to D before extra logic. This completes R7 preflight; it does not start
realization, recapture or a further ancestry investigation.

Report exact derivation paths/input graph, known local outputs, cache metadata
availability and missing build categories/counts. Expected expensive scope is
one native GCC compilation and one binutils compilation, plus the required small
wrappers/stdenvs/fetch/helpers. Counts and availability are unrun. Stop before any
realization for bootstrap/stage0, an additional compiler build, kernel/libc
rebuild, cross/PGO/multilib, wrong assembler/linker referents, source/patch shape
drift or unresolved required input. Missing ordinary helpers are reported, not
silently installed. A cache miss is evidence for later build scope, not permission
to build. Unexpected graph or incompatibility returns one concrete blocker.

Acceptance is the implemented coherent recipe plus bounded metadata preflight,
or a substantiated incompatibility within this one proposal. Keep source-byte,
zero-fuzz patch, compiler execution, output capture/adapter and kernel/old-A boot
qualification explicitly unrun. Subsequent realization requires its own lead
allocation after this exact graph is assessed; no automatic continuation.
This package changes no selected system or supported definition, so recovery is
to retain the previous selection and leave the candidate unadmitted.

### R8 finite current-baseline availability prerequisite

Accepted read-only result: 12 of the 14 baseline outputs are registered locally.
Only the existing current GCC man/info outputs are missing; vpsAdminOS cache
metadata was absent and NixOS cache metadata was present for those exact two
paths. Each remote object declares no references and one unverified signature.
No NAR, substitution, independent signature/content proof or full-candidate plan
was obtained. The original 811-count offline result is not revised by R8.

Sufficient for lead allocation to implementer4 after capacity confirmation.
This is a read-only metadata package for the SAME R7 candidate and input pin.
Own no application, test, README, lock, profile or design source edits and no Git
index/commit window. Return one compact report and disposable session-local raw
command receipts. Reuse accepted R7 roots, seven-node scope proof and input
receipts; do not instantiate, run another planner, decode historical outputs or
extend the discarded collector. No host/private recovery, new recipe or cache.

The exact finite target set below is a direct projection of R7's already retained
input/output identities. It covers the current native stdenv/stdenvNoCC, current
build compiler and requested siblings, libc and wrapper runtime helpers. All
paths have the `/nix/store/` prefix. Query these 14 outputs only, not their drv
files, siblings absent from this table, inputs or recursive references.

| Existing current baseline role/output | Exact store basename |
| --- | --- |
| native stdenv out | `z3mnbdxh0lxamfj98s9walfx3h4yh2qp-stdenv-linux` |
| stdenvNoCC out | `y2x4lg1q7cxywr1ikxiwxshckgh4q7z4-stdenv-linux` |
| current compiler wrapper out | `1pin5ppvqb4k98yms7xw7xpwb88gilwh-gcc-wrapper-15.3.0` |
| current unwrapped compiler out | `pkb2bibhgwnnnjcngk6h95db9mjfy7k0-gcc-15.3.0` |
| current unwrapped compiler lib | `zsxcf54ml6jr2wjqh29a30lh46h166wi-gcc-15.3.0-lib` |
| current unwrapped compiler man | `xyd4l55fd082f8g121vcsi7r0d9qnk6p-gcc-15.3.0-man` |
| current unwrapped compiler info | `j02rlasd5ad1if8ldsw0d9bcng43j3wm-gcc-15.3.0-info` |
| libc out | `pagq7gjgxqbi09g0091x2cxwq2kwxyx8-glibc-2.42-103` |
| libc bin | `63q6d44vsh55d3scq8fg5lrbyxwc5x13-glibc-2.42-103-bin` |
| libc dev | `cb7d4q7zpd9mhr3mr4a32845cqj8nqdy-glibc-2.42-103-dev` |
| wrapper runtime shell out | `8favl12dxjfxwzgqq5jh53k2kjn19nn9-bash-5.3p9` |
| expand-response-params out | `nvy89h4ysv8qj12x1hh7qnz4qbyi7jlh-expand-response-params` |
| wrapper coreutils out | `p7ip75rls2g87d1yy4568djpa244c7ww-coreutils-9.11` |
| wrapper gnugrep out | `hi1zxw2mg94cwrpbq1s8bbjm1k5y3vci-gnugrep-3.12` |

Prepare one literal shell array `baselineOutputs` from that table, verified
against the unchanged receipt. Run native local validity once, then only query
its absent subset against at most two already configured public caches:

```sh
timeout 10s nix-store --check-validity --print-invalid \
  --option substitute false "${baselineOutputs[@]}"
timeout 20s nix path-info --json --store "$configuredPublicCache" \
  --option substitute false --option fallback false "${missingBaselineOutputs[@]}"
```

Skip remote commands if nothing is missing. Use the existing R7 configured-cache
identities; if not yet recorded, one bounded read of the active substituters and
require-sigs configuration establishes them, without emitting credentials.
Select no more than two existing public endpoints in configured priority order;
do not add endpoints, change keys/trust or claim an unqueried cache has no object.
At most 14 local validity checks and 28 per-object remote metadata lookups,
performed as one local batch and at most one batch per cache. Keep lower existing
budgets if applicable. Retain stdout/stderr/status; transport failures/timeouts
are unknown, not absence. No automatic retry, alternate endpoint sweep, recursive
query, content download, source fetch, store substitution, GC root or realization.

Acceptance is a 14-row local-valid/missing and cache-metadata-present/absent/
unknown result tied to exact source receipts, time and endpoints. An incomplete
native response, path/receipt mismatch, unresolved required path, invalid trust
configuration or exhausted bound stops with that precise limitation. Metadata
presence is only a possible substitution route for that exact object; local
registration and remote metadata do not prove bytes, signatures, full reference
closure availability, historical correspondence or that the 811 offline proposals
would disappear. These 14 roles are a diagnostic baseline subset, not every
current build dependency. Do not recast current GCC 15.3 as the required candidate
compiler; it is only the existing compiler that would build the new 14.3 recipe.

If an absent required baseline object has no metadata at the queried configured
caches, report that exact unresolved availability prerequisite; do not rebuild
its compiler/libc/bootstrap ancestry or start another recovery search. If every
absent baseline object has metadata, report only that this subset has a potential
cache route. Either result completes R8; no automatic continuation follows.
Before any later realization, a separately allocated native cache-aware plan
must account for the full frozen candidate input/output set and establish the
permitted bounded work without bootstrap/extra compiler/kernel/libc builds.
Actual trusted recursive object availability, archive bytes, zero-fuzz patch
application and explicit realization scope still need their own evidence.
The R7 32-derivation/forbidden-build guard is unchanged; neither these metadata
results nor broader historical ancestry may override it. Keep prior selection
and production catalogue/import/checker/inventory/export/CI unchanged.

### R9 one native cache-aware full-candidate plan

Accepted result: the one native command exited 0 in 1.497566883 seconds with
2,305 diagnostic bytes and no reported warnings/errors. It proposed nine builds
(the seven R7 nodes, declared GCC source fetch and existing nuke-refs helper)
and 26 substitutions, 48.3 MiB download / 75.4 MiB unpacked. No forbidden build
was proposed. Exact lists and provenance are retained under
`/tmp/kernel-build-r9-plan-bovjgwco/`; no contents were realized or verified.

Sufficient for lead allocation to implementer4 after fresh capacity. No project
file edits, recipe changes, re-instantiation, baseline queries, new input lookup,
custom collector or Git window. Reuse accepted R7 at
`8ba9686add3b77ceb09bdfd7161356a0c82a1b46`, its exact five root derivations and
seven-node proof, and accepted R8 cache/configuration identities. Deliver one
native planner result and compact report; raw receipts remain session-local.

Run the following command ONCE through the lead's sole monitored operation:

```sh
timeout --kill-after=5s 90s nix build --dry-run --no-link \
  --option allow-import-from-derivation false \
  --option substitute true \
  --option substituters 'https://cache.vpsadminos.org https://cache.nixos.org' \
  --option require-sigs true --option fallback false \
  --max-jobs 0 --builders '' \
  --option http-connections 2 --option http2 false \
  --option download-attempts 1 --option connect-timeout 5 \
  --option stalled-download-timeout 10 \
  '/nix/store/kwnjlwmmppw5v8801n2pg7ms88282lhb-gcc-14.3.0.drv^*' \
  '/nix/store/60f51hyg7ckc1xkr9yxn86sg2mix0azr-binutils-2.44.drv^*' \
  '/nix/store/cl2pjckkb85p4adijnlalns8rgvd90k3-gcc-wrapper-14.3.0.drv^*' \
  '/nix/store/7hnrygi8i4z8w9yswcx1i5ksjq3gk3mf-binutils-wrapper-2.44.drv^*' \
  '/nix/store/nnj028q458zkvap3c4az95g1yxi9adjg-stdenv-linux.drv^*'
```

All 18 declared outputs remain selected. No `--offline`: dry-run may consult
binary-cache metadata for native planning. `--dry-run` prevents realization,
NAR substitution and source downloads; disabling builds is additional protection,
not a replacement for dry-run. The two endpoints are the already configured R8
public identities; the third cache is excluded for this invocation. Existing
keys, endpoint priority and trust policy remain unchanged. These options are
invocation-local and must not be written to persistent configuration.

Request envelope: one invocation, two named caches, at most two TCP connections,
HTTP/2 disabled, one download attempt per file, five-second connection and
ten-second idle timeouts, 90 seconds plus at most five seconds for termination.
The installed `nix build --help` confirms dry-run semantics; the pinned
[Nix 2.34 configuration manual](https://nix.dev/manual/nix/2.34/command-ref/conf-file.html)
documents the transport settings. They do NOT enforce a hard cumulative HTTP
request count. Do not claim that the earlier four R8 lookups bound this full
native plan. This brief uses time/connection/attempt limits, not a fabricated
total-request guarantee. If a hard cumulative count is required, the native CLI
has not supplied it here: return that tooling limitation rather than introduce
a proxy/collector or run an unbounded retry.

Keep the complete native stdout/stderr/status. Output acceptance limits are
32 proposed build derivations, 128 proposed substitution paths and 1 MiB of
combined planner diagnostics. Exceeding any limit, timeout, truncated result,
ignored-option/trust warning, unresolved/dynamic required input, transport or
planner error stops with the exact partial result; do not retry or broaden the
cache set. Use the existing monitor capture, with no custom streaming parser.
Any expected limit warning is a reason to report a blocker, not to ignore it.

Classify the native proposed build and substitution sets separately. Build
identities must match the admitted R7 recipe scope: one new required-version
GCC and binutils, the genuine small wrappers/stdenvs, declared source-fetch
derivations and accounted-for ordinary helpers. Any bootstrap/stage0, extra
compiler, kernel/libc rebuild or changed platform/scope is forbidden. Required
unknown input identity is a blocker; use existing direct proof/receipts, not a
fresh ancestry sweep. Existing compiler/libc outputs proposed for substitution
are distinguished from rebuilding them, without claiming their bytes or
recursive availability have been verified.

Acceptance is the exact proposed build/substitution lists, native totals and
reported sizes, input/cache/time identity and limitations, or one authoritative
required-input/planner/budget/trust blocker. A successful dry-run is a planning
result only. It does not import outputs, prove actual signed recursive object
availability, verify archives or zero-fuzz patch application, compile tools,
capture a profile or establish kernel/old-boot compatibility. Any later operation
must first retain this exact permissible plan and allocate explicit content,
trust/source/patch and realization checks with unchanged forbidden-build guards.
No automatic copy, build, source repair or new prerequisite follows R9 completion.
Production definitions, selection, inventory/checker/export and CI remain gated.

### R10 actual candidate tools, source checks and capture

Accepted as a reconciled feasibility failure: actual dependency acquisition and
native content/normal-trust verification passed (26 imports, 45 runtime objects),
as did both official archive digests. The changed-state offline plan contained
the exact eight remaining approved builds. Only binutils started; its first
`deterministic.patch` hunk failed under zero fuzz before any other patch or
compilation. All effects joined, none of the 23 approved output/helper paths was
valid, and no candidate link was created. The owned GCC-source link and failed
tree remain preserved. Capture and stage 4 were not run. The original brief below
records that operation's boundary; R11 separately settles its source correction.

This sufficient next package is for implementer4 after lead allocation and
capacity confirmation. I0 is available for clarification of the existing capture
and adapter test APIs; this does not allocate another implementation package.
R10 creates the actual public tool inputs needed for implementation/admission.
It is separate from long G4 kernel/livepatch/old-boot integration. Mandatory final
review still follows all intended source/data implementation and quick checks;
this prerequisite does not declare the unfinished production conversion ready.

No application, recipe, patch, test, profile registry, catalogue or lock edits.
Use accepted head `8ba9686add3b77ceb09bdfd7161356a0c82a1b46`, the pinned public
nixpkgs source and R9's exact five roots/all 18 outputs. Freeze the nine allowed
build identities and 26 substitution paths from R9's accepted native receipt;
do not reconstruct the lists from package names. Preserve its diagnostic hash
`450cba4d452ef2d2009e4acfade4aa8b33b66c6e244c508ac85dfc80a19d9a36` and source
hashes. The only additional realizations permitted below are the existing small
retained-adapter fixture outputs over the resulting new capture.

Own one session-local evidence directory for literal input lists, logs, receipts,
capture spec/record and additive candidate/source out-links. These links preserve
this session's unadmitted objects; do not change system/user profiles or existing
roots, publish objects, withdraw roots, delete failed builds or run GC. Report
every created link and store effect. No private target observations enter these
public candidate receipts. Lead owns source/check scheduling and monitored
operations; allocation releases the sequence below, with no automatic retries.

Resource limits: local daemon only, no remote builders, one job, four build cores.
Before starting, require at least 40 GiB free on each distinct store/build-scratch
filesystem and 12 GiB available memory, with no competing session-owned build.
These are availability checks, not a claimed hard memory limit; do not create a
cgroup/service or change the shared daemon to impose one. Time ceilings are
10 minutes for dependency acquisition/verification, 10 for source acquisition,
90 for candidate realization (60 per derivation, 10 minutes silent), and 10 for
capture/native adapter checks. Use monitored commands with bounded termination;
stop on exhaustion and reconcile partial effects before reporting. Never increase
limits or parallelism merely to finish a failing run.

1. **Acquire the exact prepared dependencies without building.** Use native
   `nix build --no-link --max-jobs 0 --builders '' --option fallback false
   --option require-sigs true --option allow-import-from-derivation false`
   on R9's 26 literal store output paths, with substitution enabled and only its
   two configured cache identities/current keys. This stage permits actual NAR
   import but no derivation build. Keep the two-connection/one-attempt transport
   policy; no signature bypass, new cache or fallback reconstruction. A missing,
   untrusted, hash-mismatched or newly required output stops the sequence.
   Retain complete native import results; partial imports are reported honestly.
   Use ordinary local `nix path-info --recursive --json` once on these paths,
   bounded to 256 runtime-reference objects and 2 GiB NAR size, then
   `nix store verify --recursive --offline --option substitute false` on the same
   paths. Do not pass no-trust/no-contents. Native verification uses the installed
   trust model, including signed, content-addressed and ultimately trusted local
   objects; do not misreport every object as independently signature-verified.

2. **Realize and verify the declared sources.** With those dependencies present,
   realize only
   `/nix/store/xh61iwbg6z97x9kq03yhs6xmra6bpxi1-gcc-14.3.0.tar.xz.drv^out`,
   using one local job/core, no builders/substitutes/fallback, and an owned
   source out-link. This is the one approved fixed-output fetch in R9, not a
   compiler build. Normal fixed-output verification must pass. Independently
   compare the actual GCC archive bytes with the declared SHA512 and the actual
   `/nix/store/0ww7sjjrjfwz88x10idkhk51xiz2h96b-binutils-with-gold-2.44.tar.bz2`
   bytes with the declared SHA256 in R7. Preserve the verified GCC source path
   `/nix/store/7l3pcnic7ngwk2j87a5w6pzf5qm1s7n6-gcc-14.3.0.tar.xz` and both
   digest results. No alternate source, release-signature/key campaign or hash
   replacement is allowed on failure.

3. **Run one post-acquisition native plan, then the exact candidate build.**
   Local state has now changed, so the existing offline dry-run over the same
   five `drv^*` roots must contain only the remaining subset of R9's nine builds,
   excluding the completed source fetch, and no new fetches. Expected maximum
   is eight builds; the no-bootstrap/extra-compiler/kernel/libc and original
   32-build guards remain intact. Missing dependencies or new identities stop.
   On a matching plan, realize those same roots with substitution disabled,
   `--offline --builders '' --max-jobs 1 --cores 4 --option fallback false
   --option allow-import-from-derivation false --option timeout 3600
   --option max-silent-time 600 --keep-failed`, a 90-minute outer timeout and
   owned candidate out-links. Preserve all 18 selected outputs. No keep-going.
   The unchanged derivations perform actual unpack/patch/postPatch before
   compilation. Require the exact six GCC/eight binutils patches with fuzz zero,
   no rejected/skipped/reversed patch, and the retained GCC BASE-VER check.
   Ordinary patch offsets are recorded, not silently called zero offsets.
   Do not create a second phase simulator or source-check derivation. A source,
   patch, current-libc compatibility, compiler or test failure stops here with
   the original log/failed-tree location; no patch repair, guard bypass or
   alternate recipe is included in this allocation.

4. **Capture successful new outputs and qualify the existing native adapter.**
   Generate an explicit spec through accepted `capture.nix`, selecting the
   realized recipe's genuine cc/bintools/buildCC/buildBintools and the exact
   pinned input provenance. Use `gnu-14.3.0-binutils-2.44-r1` as the new tool
   record's explicit ID, with aliases exactly as R7 defines them. This is a new
   candidate instance, never an original-A tool claim. Extra kernel-preparation
   helpers are not invented; an empty helper list claims no kernel completeness.
   Check every selected output/deriver against the frozen realization before
   running existing `tools/capture-kernel-build-tools.py --spec ... --output ...`.
   Its local-only recursive contents/NAR/reference/deriver/support-file checks
   produce the plain record and canonical toolInstanceId. No production profile
   source unit or export is written. Keep the complete actual input graph as
   separate provenance; audit derivers do not become runtime retention roots.

   Use the unchanged `tests/adapter-fixture.nix` directly. The Python runner's
   initial name-based check omits the negative-target union, so running that
   runner is not the R10 authorization boundary. Prepare one session-local
   fixture directory using its existing template substitution for the explicit
   pinned nixpkgs path, exact new record.json and unchanged
   default.nix/adapter.nix/profile.nix/retained.nix copies. Lock this fixture
   offline, then freeze its complete source/lock/record hashes. No added Nix
   exports, test edits, runner interception, monkeypatch or recreated phases.

   Every native command uses the verified Nix 2.34.9 executable/launcher and
   explicit invocation flags: offline, substitute=false, fallback=false,
   allow-import-from-derivation=false, require-sigs=true, builders empty,
   max-jobs=1 and cores=4. Use no ambient record fallback, dev-shell build,
   persistent configuration change or implicit NIX_CONFIG child-policy claim.
   Subsequent fixture reads must not update the frozen lock/source.

   Evaluate existing `#evidence` and `#refusals`, then obtain the exact drvPaths
   from `#check.drvPath`, `#badSupport.drvPath` and
   `#exclusionCheck.stdenv.drvPath`. Run ONE native offline dry-run over all three
   frozen `drvPath^out` targets together. The complete proposed union must have
   at most 16 new small derivations and no fetch/compiler/kernel build. Bind each
   identity to those actual exported constructors or their direct F/link-view
   dependencies using existing evidence and bounded nonrecursive derivation
   metadata. Verify original record roles/contexts and current fixture builder
   inputs; a matching name substring is not sufficient. Record the exact union
   and requested outputs in the normal receipt. Unknown dependencies or an
   unestablished exact binding stop stage 4, not stages 1–3. No new manifest
   framework or full historical graph inspection is needed.

   After that complete gate, build the frozen positive check drv and then each
   frozen negative drv separately under the same explicit policy. They cannot
   be built as one success-required batch: badSupport must fail for the intended
   captured setup-hook hash mismatch, and exclusionCheck.stdenv must fail for
   its deliberate forbidden original-compiler reference. An unrelated error or
   unexpected success does not satisfy a negative check. Preserve all statuses
   and exact failure diagnostics; there is no retry or repair in this package.

   The unchanged positive fixture executes target/HOSTCC/binutils and hostile-PATH
   checks. Inspect its three result files for the exact retained-native output,
   actual role bin/nix-support symlinks, original bindings and output requisites;
   compare the captured closure and exclude audit derivers as in the accepted
   test assertions. Evidence must retain exact instance/lazy-instance equality,
   ordered exclusion text/empty contexts and ten false shape-refusal results.
   These are ordinary native fixture invocations and result checks, not a claim
   that the Python test suite ran. This qualifies the changed tool instance;
   unsupported real facets/setup/bindings remain a precise feasibility blocker.

Successful acceptance supplies exact imported paths, source digest/patch-phase
evidence, nine-build subset actually executed, all 18 realized outputs, owned
links, logs/status/resource limits, the new plain capture/instance and actual
native adapter results. A concrete content/source/patch/build/capture/adapter or
resource failure is also a complete feasibility result with partial effects
reconciled. Successful tools provide inputs for a later explicit B kernel
definition/build/capture package; they establish no kernel ABI, builtin-ZFS,
kpatch/reset/reprepare, old-A boot, production cache durability or catalogue
admission. No next operation is automatically allocated by R10 completion.

### R11 binutils 2.44 patch context and batched source qualification

**Allocated to I4; source-only batch reached its bounded failure stop.**
Owner packet `be602d9e` reports both independent chains terminal and all effects
joined; final package accepted at
`af6f558ddc87cd73615105b105663b7b0a428a7e`, with its Git window reconciled and
released. The deterministic
context refresh actually applied with fuzz zero (offset -3). Binutils patches
1-6 applied; patch 7 `avr-size.patch` failed its third `binutils/size.c` hunk
(nine of ten hunks applied). Patch 8 and postPatch/install remain unrun. GCC
patch 1 applied; patch 2 `13/no-sys-dirs-riscv.patch` failed its sole
`gcc/config/riscv/linux.h` hunk. The remaining four patches and GCC
postPatch/BASE-VER/header substitutions/install remain unrun. Both failed trees
are preserved, both source outputs are unregistered, and no new output link was
created. The source-check setup-hook omission does not qualify its execution in
the real compiler build. No compiler or success-only refreshed tool plan ran.
This establishes two further patch-application blockers, not their semantic
cause; any additional repair needs a separate design/allocation. The settled
brief below records the executed package's boundaries.

This is the R7 recipe's caused compatibility fix, followed by two ordinary
source-only patch derivations and a refreshed candidate plan. It does not
authorize another compiler attempt, capture, adapter check or kernel build.

The exact pinned nixpkgs `pkgs/development/tools/misc/binutils/deterministic.patch`
has SHA256 `912815241d4f64f971b22deb456217b8288b44b2f96ae0e50289a911dbecddc8`.
Its only added statement is
`link_info.output_bfd->flags |= BFD_DETERMINISTIC_OUTPUT;`, between successful
output architecture selection and `bfd_link_hash_table_create` in `open_output`.
The verified 2.44 source retains that same location and field. Its BFD header
still defines the flag as requesting reproducible UIDs, GIDs and timestamps.
The old hunk's diagnostic context uses `%P%F:%s` / `%P%F`; 2.44 uses
`%F%P: %s` / `%F%P`, and its indentation/line position differs. No such flag
assignment is already present in the inspected `ldlang.c`.

Read-only comparison established that the retained failed-tree `ld/ldlang.c`
equals the same member of the verified with-Gold 2.44 archive byte-for-byte;
its SHA256 is `58d3b881a1345f59b73c1987b6e84df26c7d12b883b92d382710d6042452f7a8`.
The retained reject matches the original hunk. This supports a **context-only
refresh**, retaining the exact statement, insertion point and all existing
source statements. It does not establish application of any remaining patch
or runtime reproducibility. No patch application or source mutation occurred
during this design inspection.

**Owned files and interfaces.** I4 owns only these paths under
`os/packages/kernel-build-tools/`, with lead-owned README prose and Git windows:

- `recipes/gnu-compat.nix` and `recipes/gnu-compat-sources.nix`;
- new `recipes/patches/binutils-2.44-deterministic.patch`;
- `tests/recipes/preflight.nix` and `tests/recipes/test_recipe.py`;
- the existing recipe/qualification paragraph in `README.md`.

Add the original deterministic patch's path/hash to the existing pinned-file
hash map. Preserve the existing assertion of the exact upstream eight-patch
list before replacing only its first entry with the local context-refreshed
patch. The remaining seven binutils and all six GCC patches retain their exact
paths, bytes and order. The new patch names its pinned source/hash and explains
the 2.44 context refresh truthfully; do not invent an upstream commit or claim
it is an unmodified upstream patch. Use normal `a/ld/ldlang.c` and
`b/ld/ldlang.c` paths, full refreshed context/whitespace and the correct hunk
coordinates. The sole source delta remains the flag assignment and its blank
line. Preserve `-p1 --fuzz=0`; do not shrink context to hide mismatches, remove
the patch, use substitutions in lieu of it or enable fuzz/reverse/force modes.

The recipe API, versions, archive bytes/hashes, pinned nixpkgs, native platform,
Gold selection, wrapper construction, current libc, positive tool contexts,
negative exclusions and output shapes remain unchanged. Actual derivation IDs
necessarily change; old roots and receipts must never be relabeled as the new
candidate. Keep `sources.binutils.patches` as the expected original constructor
selection. Existing audit rows report the actual ordered patch paths/hashes,
using the local patch's package-relative path honestly for the first entry.
Adjust focused tests for precisely that one substitution and preserve the
other recipe/version/seven-node assertions.

**Use the pinned standard patch interface, not a simulator.** Extend the
existing `preflight.nix` with `patchChecks.binutils` and `patchChecks.gcc`, each
constructed by current `pkgs.applyPatches`. Pass the selected candidate
package's actual `src`, complete `patches`, `patchFlags`, and unchanged
`prePatch`/`postPatch` strings (empty only when absent). These are direct values
from `candidate.unwrapped.bintools` and `.cc`, not a second hand-maintained
patch series or copied phase implementation. Name the two outputs explicitly.
The pinned helper uses current `stdenvNoCC` and standard `unpackPhase`,
`patchPhase` and source-copy `installPhase`; it cannot configure or compile.
The pinned recipes have no custom unpack/patch phase or source-root hooks.
Assert that unsupported overrides have not appeared. There is one explicit
source-check-only exception for the GCC compiler-setup `preUnpack` described
below; binutils and every other unpack/root guard remain closed. Include the
GCC native postPatch in full: its shebang handling,
14.3.0 BASE-VER check and current-libc header substitutions remain intact.

**Known GCC preUnpack omission, settled during R11 metadata checks.** The
constructor's `pkgs/development/compilers/gcc/common/builder.nix` has SHA256
`ae69f480d7352c180e73ea6c03b09c237758870d3b22f80a1428ed9a193ef6e7`.
Add that file to the existing pinned-file hash map. The actual evaluated
`gcc.preUnpack` is a context-free 6409-byte string whose SHA256 is
`174c7c027f5eecd04a9abadd8632d40832db3d35bc89933ec4018ec3b2dfd876`, corroborated
by retained R7 direct metadata. Before constructing the GCC source check,
require that exact body hash and empty string context as well as the pinned
builder file. A missing, changed or context-bearing body is an input blocker.
Do not copy the hook into source, reconstruct its body, normalize it before
hashing or relax the generic hook guard for another value.

Only this GCC `applyPatches` check omits that known `preUnpack`. It prepares
compiler/linker and make flags from real wrappers, adjusts CPATH/LIBRARY_PATH,
and creates the build-top dummy include directory. It does not patch extracted
source or set a source root/unpack implementation. The selected native
prePatch/postPatch do not consume those compiler-setup variables; current
standard stdenv setup already enables `-eu` and `pipefail`. Thus the source
check needs no compiler wrappers, fake NIX_CC/NIX_BINTOOLS values, copied setup
fragment or emulated compilation environment. Preserve the actual candidate
GCC's preUnpack unchanged; its later tool build must execute the real hook.
Keep the source check's preUnpack empty and audit the omitted exact hash
explicitly. Existing focused tests check this exceptional binding, continued
absence of other unsupported hooks, and unchanged forwarded prePatch/postPatch.
This qualifies ordered patches and those forwarded hooks, not execution of
the omitted setup hook or equivalence of the full GCC build environment.

Do not inherit compilation inputs or configure/build/install phases from the
tool derivations, add ad hoc patch loops, modify the failed tree or point the
production recipe's `src` at these patched outputs. Both source checks start
from the original verified archives. The later real tool build still runs its
own unchanged standard source/patch phases. These checks qualify ordered patch
and forwarded prePatch/postPatch application under the current no-compiler
environment, not full compiler build environment equivalence. `buildOutputs`
remains the five tool roots only.
Audit/check metadata must bind the two checks to exact candidate source, ordered
patch/hash list, flags and hook strings, with current `stdenvNoCC` and no new
candidate compiler/binutils dependency. Extend the existing tests narrowly;
do not add a framework, collector or separate Python runner.

**One bounded verification batch after allocation.** Reuse the accepted R10
archive/content evidence only for identical source inputs. Run syntax/format
checks and the existing affected recipe tests, then freeze all six source files,
actual selected patch bytes, both source-check drv/output identities and the
new five candidate roots/all 18 outputs. Reuse the existing seven-node direct
scope check for the changed candidate; no historical graph sweep or cache query.
All Nix commands use the verified 2.34.9 launcher, local daemon, offline mode,
substitution/fallback/IFD disabled, required signatures and empty remote builders.

Instantiate only the existing `preflight.nix` selectors using the exact pinned
`nixpkgsSource` argument. Run one native
`nix build --dry-run --no-link --offline ... <binutils-check.drv>^out <gcc-check.drv>^out`.
The exact allowed missing-build set is those two standard source-check drvs,
with zero fetches and no compiler, wrapper, bootstrap, kernel or libc build.
Any other demanded missing input, unresolved/dynamic output, trust problem or
unestablished direct dependency is a blocker; no fallback or cache acquisition.
Do not infer required builds from historical ancestry.

After that gate, one monitored native build of those same two `^out` targets
uses `--offline --option substitute false --option fallback false
--option allow-import-from-derivation false --option require-sigs true
--builders '' --max-jobs 1 --cores 1 --option timeout 600
--option max-silent-time 120 --keep-going --keep-failed`, a 15-minute outer
limit and two session-owned output links. `--keep-going` is only to finish the
other independent source check after a failure; each standard ordered patch
phase still stops on its first failure. No compiler build or per-patch rerun
is in this operation. Require R10's fresh 40 GiB free on each distinct
store/scratch filesystem, 12 GiB available memory and no competing owned build;
keep its effective scratch/daemon/resource and partial-effect reconciliation
rules. No service/configuration/cgroup changes or automatic cleanup.

Passing evidence includes both complete logs/statuses, eight binutils and six
GCC applied patches with zero fuzz and no reversed/skipped/rejected patch,
the corrected flag appearing once at the intended location, and successful
unchanged GCC postPatch with BASE-VER 14.3.0. Record offsets accurately; they
are not fuzz. A failed chain reports its first failure plus its unattempted
tail; the independent chain may still complete. Do not repair subsequent
patches, remove guards or broaden source investigation within this package.

Only if both checks pass, run one offline dry-run over the changed five tool
roots/all 18 outputs. Freeze the exact new plan: at most the seven corresponding
candidate constructor nodes plus the already-declared ordinary `nuke-refs`
helper, with no fetch and no extra compiler/bootstrap/kernel/libc build.
Source-check outputs are separate evidence and cannot replace tool outputs.
The earlier <=32 ceiling is not permission to add identities to this narrower
changed-state plan. Unknown or additional required builds stop. No tool
realization follows automatically; lead acceptance and a separately allocated
updated R10-style tool/capture package are required.

**History, completion and recovery.** Fold this caused correction and its tests
into R7's logical recipe commit, currently
`8ba9686add3b77ceb09bdfd7161356a0c82a1b46`, under the lead's short Git window.
The branch is unpublished and has no migrations. Preserve the old head/receipts,
advance the owner's logical version/development history, and provide exact
old/new base/head plus intentional source-delta evidence and required hooks.
If later commits intervene, use the repository's isolated reconstruction and
backup-ref rules; never rewrite peers' work or leave fixup/WIP residue.
Lead applies final README prose; I4 confirms factual limits. Successful
acceptance supplies source-only patch proof, refreshed plan, exact heads and
all store/link effects; a concrete further source/patch/input blocker is also
a complete bounded result. Preserve the original R10 failed tree/source link,
new failed trees and owned evidence links without GC or withdrawal. Production
selection, records, catalogue, kernel construction, G4 and final-review order
remain unchanged and outside this package.

### R12 paired AVR-size and RISC-V patch context refreshes

Accepted at `fb96b56c270f22e7e36ed959cb2a813653e3c8b5`, R7 logical v3 over
`799263537ffcab87e4c121e288d823d82c7de198`. All eight binutils/six GCC patches
and selected postPatch/BASE-VER checks passed with fuzz zero in the two-source
batch; saved source duration 74.416522848 seconds. Two source outputs/links
remain preserved. The final offline tool plan contains exactly eight approved
builds, no fetch or forbidden builder. Final committed inputs equal the tested
snapshot; hooks and reconciliation passed, with no pending Git/store effects.
See `r12-public/{source-result,tool-plan-assessment,inputs}.json` and
`r12-public/history-recovery/reconciled.json`. No full tools/capture were run.
The original sufficient brief follows; R13 is the proposed separate successor.

**Sufficient next brief; no implementation is dispatched by this design.**
Proposed owner I4 after R11's final commit/acceptance, fresh capacity and lead
allocation. R11's current Git window remains exclusive. This package ports the
two newly identified patch contexts together, reuses both existing standard
source checks, and permits only their success-dependent tool plan. No compiler
realization, capture, new recipe, cache acquisition or production admission.

**Bounded findings and semantic decisions.** Both failures preserve their
original intended change; neither warrants removing a patch for the native
platform or weakening fuzz policy.

- Binutils `avr-size.patch` SHA256 is
  `7aed303887a8541feba008943d0331dc95dd90a309575f81b7a195650e4cba1e`.
  Its failed third hunk extends the existing help line with `-C`/`avr` and adds
  `--mcu`. The 2.44 help text additionally has `-f Ignored.` between `--totals`
  and `--common`; that unchanged line is absent from the pinned hunk's trailing
  context. Refresh this context, preserving the `-f` line and the original
  additions. Keep all other nine hunks unchanged, including the AVR device
  table, option parsing and size-report calculations. This is a context-only
  version port, not a redesign of AVR behavior. The verified archive's
  `binutils/size.c` SHA256 is
  `a9f9df677e180308c0e744dc9b9519fcbddd48e6c1dfbed6de578ab477a7fd9f`;
  the retained `size.c.orig` matches it exactly. The partially patched `size.c`
  has nine applied hunks and must not be used as a pristine generation base.
- GCC `13/no-sys-dirs-riscv.patch` SHA256 is
  `3c0c0ea14bda435516384dae76502ecd508a96f6bbc0881502fa189c3591f5e9`.
  The five-line `STARTFILE_PREFIX_SPEC` definition is unchanged, but in 14.3.0
  it follows the end of `LINK_SPEC`, not the old
  `TARGET_ASM_FILE_END file_end_indicate_exec_stack` context. Refresh surrounding
  context and coordinates; retain exactly the same deletion of the `/lib` and
  `/usr/lib` variants and replacement with `#define STARTFILE_PREFIX_SPEC ""`.
  Preserve `LINK_SPEC` and the following
  `RISCV_USE_CUSTOMISED_MULTI_LIB select_by_abi`. The verified archive member
  `gcc/config/riscv/linux.h`, SHA256
  `27c3c5238d6a4eaa944c7782ab52d9907015ff45b897c9f645e8bfca4f7601e7`,
  equals the retained failed-tree file. The intended removal of implicit host
  startup-file search directories is preserved, including for the RISC-V
  source branch; no native-irrelevance shortcut is permitted.

The assessment also read all five unattempted tail patches and their direct
target neighborhoods. The retained target files listed below equal their
corresponding verified archive members; none was altered by the preceding
successful patches. No additional context mismatch was identified in these
reads, and no tail patch change is released:

| Unattempted patch | Inspected applicability surface |
| --- | --- |
| binutils `windres-locate-gcc.patch` | `binutils/resrc.c`: `cpp_pipe = 0`, `if (dash)` and existing prefixed compiler lookup. |
| GCC `13/mangle-NIX_STORE-in-__FILE__.patch` | `gcc/file-prefix-map.cc`: remap signature, `!map` fallback with `realname`, and macro-map caller. |
| GCC `ppc-musl.patch` | `gcc/config/rs6000/sysv4.h`: complete conditional `INCLUDE_DEFAULTS_MUSL_LOCAL` block. |
| GCC `cfi_startproc-reorder-label-14-1.diff` | `libgcc/config/aarch64/lse.S`: STARTFN label and `.cfi_startproc` ordering. |
| GCC `c++tools-dont-check-enable-default-pie.patch` | `c++tools/configure` and `.ac`: option declaration/help, complete default-pie block and following host-pie block. |

For forwarded native postPatch, the verified GCC `BASE-VER` is exactly
`14.3.0\n`; top-level and c++tools configure scripts retain shell shebangs;
the inspected i386 Linux dynamic-linker definitions retain the numeric-suffix
forms consumed by the existing substitution. The two new context refreshes
do not alter these surfaces. Preserve the complete selected postPatch and
R11's exact-hash, source-check-only preUnpack omission. Binutils still has no
custom prePatch/postPatch. These are bounded source observations, not proof
that every configure script/header, forwarded hook or tail patch will succeed.
Actual ordered application, BASE-VER check and substitutions remain unrun.
No patch application, Nix/store/network query or application edit was performed
for this assessment; original R10/R11 artifacts remain untouched.

**Seven owned paths under `os/packages/kernel-build-tools/`:**

- `recipes/gnu-compat.nix` and `recipes/gnu-compat-sources.nix`;
- new `recipes/patches/binutils-2.44-avr-size.patch` and
  `recipes/patches/gcc-14.3.0-no-sys-dirs-riscv.patch`;
- existing `tests/recipes/preflight.nix` and `tests/recipes/test_recipe.py`;
- only the existing recipe/qualification paragraph in `README.md`, with lead
  main-writing and owner factual confirmation.

The existing local deterministic patch is unchanged and outside this edit set.
Copy the exact pinned patches with truthful source-pin/path/hash provenance
and a short context-port explanation. AVR's large inherited table is unchanged
upstream patch content, not new implementation. Refresh only the identified
hunk context/coordinates, keeping complete context and identical ordered
source addition/deletion lines; do not strip context, alter behavior, regenerate
configure, modify a failed tree or introduce a patch generator/framework.

Add the two original patch hashes to the existing pinned-file map. Keep both
original constructor-list assertions and replace only fixed binutils index 6
and GCC index 1 after validating their original paths; retain R11's binutils
index 0 replacement. Counts/order remain eight and six. All other patches,
including R11's first fix and all five tails, retain exact bytes and positions.
Keep the original `sources.*.patches` arrays as constructor expectations and
report actual local replacement paths/hashes honestly in the existing audit.
Use the existing test file for focused selection/provenance checks and a small
comparison establishing unchanged source +/- lines for the two context ports;
do not create a new parser, runner or evidence schema. Preserve public API,
14.3.0/2.44, pinned archives/nixpkgs, native/Gold/libc/wrappers, real positive
contexts, ordered negative constraints and all output shapes.

**One batched verification path after allocation.** Reuse R11's existing
`patchChecks.binutils` and `.gcc` with the candidate's actual complete patch
lists and unchanged forwarded hooks. Run affected syntax/format/recipe tests,
including the existing seven-node and source-check binding guards, then freeze
the seven-file snapshot, applied patch hashes, two new source-check drv/output
identities and changed five tool roots/all 18 outputs. Reuse accepted R10
content/archive evidence only where inputs are identical. Use the corrected
native metadata CLI and verified Nix 2.34.9 launcher from R11; no new CLI shim.

The R11 standard dry-run and monitored two-source-check batch are unchanged:
offline, no substitutes/fallback/IFD/remote builders, required signatures;
exactly the two selected source checks may be missing builds, with zero fetch
or compiler/wrapper/bootstrap/kernel/libc build. Unknown demanded input,
dynamic/unresolved output or trust problem stops. One job/core, 600-second
per-derivation/120-second silence limits, 15-minute outer limit, fresh 40 GiB
per distinct store/scratch filesystem and 12 GiB available memory. Preserve
effective-daemon/scratch and no-competing-owned-build checks. `--keep-going`
is allowed only across the two independent checks; each ordered patch chain
stops on its first failure. Keep failed trees and reconcile outputs/owned links.
No per-patch reruns, further repairs, custom phase loops or full tool attempts.

Success requires all eight binutils and six GCC patches applied with zero fuzz,
no rejected/reversed/skipped patch and complete forwarded native postPatch.
Record offsets honestly. Inspect resulting source for the retained `-f` help
line together with AVR options/logic, empty RISC-V `STARTFILE_PREFIX_SPEC`
with adjacent macros unchanged, and the unchanged deterministic assignment.
Record actual BASE-VER and hook results. Read-only preflight findings do not
replace this application evidence. A failure reports both independent outcomes,
the exact first failed hunk/hook and each unattempted tail, with all effects
joined; do not expand investigation/repair within the package.

Only after both source checks succeed may the one refreshed offline tool plan
run, with the same R11 seven-constructor-plus-existing-nuke-refs bound and zero
fetch/forbidden builds. New roots are new identities; no receipt relabeling.
Compiler realization/capture remains a separate future allocation. Fold these
caused ports/tests into the same R7 logical owner after the accepted R11 final
head, advance its logical history/version, retain exact old/new provenance and
required hooks under the lead's Git window. No migrations, publication,
production activation or final-review advancement. Preserve every original
failed tree/source link/import and report additive effects without cleanup.

### R13 actual R12 tools, truthful capture and native adapter feasibility

**Accepted as a reconciled feasibility failure, not tool qualification.** At
unchanged head `fb96b56c270f22e7e36ed959cb2a813653e3c8b5`, operation
`c39a986d87104f8e8020c56c290aa916` ran once for 2205.553623906 seconds by its
saved source clock. All fourteen real patches, real GCC setup/postPatch and
configure advanced. GCC then failed compiling libsanitizer's POSIX limits
unit: `sizeof(struct termio)` used an incomplete type with current glibc
2.42-103 headers. Two earlier missing `libc-ldflags-before` diagnostics were
nonterminating; setup was not clean. Client exit 1/GCC builder exit 2 and
quiescence are reconciled in `r13-public/failure-assessment.json` and
`quiescence.json`. Thirteen of 23 approved outputs are valid, including eight
of 18 selected outputs; no candidate links exist. Preserve the completed
binutils/build-wrapper/build-stdenv objects and failed tree. Capture/adapter
stages remain unrun. R14 below addresses both failures before any full retry.
The original executed brief follows.

**Sufficient brief; proposed I4 only after fresh capacity and lead allocation.**
Accepted source head is `fb96b56c270f22e7e36ed959cb2a813653e3c8b5`; no application,
recipe, patch, test, adapter, checked-in lock, profile or Git/index edits.
Own only additive `work/2026-12-05-kernel-build-toolchains/r13-public/` receipts,
spec/record, temporary direct fixture and explicitly listed links. Lead schedules
fresh exact monitored operations. Preserve any pre-existing path rather than
overwriting it. This design does not launch a compiler.

**Frozen inputs and freshness.** Reuse R10's accepted native dependency
content/normal-trust and official archive-digest evidence for the unchanged
objects. Reuse R12's actual fourteen-patch/postPatch proof and exact final
`r12-public/tool-plan-assessment.json`, bound to `inputs.json`, `frozen.sha256`
and final history reconciliation. That receipt's `selectedOutputs` is the
authoritative literal 18-output map; `builds` is the exact eight-identity ceiling.
No cache import, source fetch, archive rehash, recipe reinstantiation, repeated
source check or historical graph investigation is needed. The source-only
preUnpack omission is not proof of actual GCC compiler-setup execution.

The R12 plan remains fresh: final commit preserved its executable inputs and
derivation identities, with no known required-store-input change. Elapsed time,
commit folding or README-only differences do not justify another plan. Before
dispatch bind the final accepted head/inputs to this receipt without changing
them. An executable input, pin, role identity or native-policy mismatch stops
R13 for resolution. Only concrete evidence of relevant local-store change
justifies ONE replacement standard offline dry-run over the same frozen roots;
record the reason and require its builds to be a subset of the same eight and
zero fetches. No additional demanded identity, even below the old <=32 ceiling,
is allowed. Missing/unresolved/dynamic inputs, trust errors or unbound outputs
stop; no automatic recovery/acquisition or plan loop.

Immediately before the heavy phase, obtain fresh availability: >=40 GiB free
on each distinct store/effective-daemon-scratch filesystem, >=12 GiB
MemAvailable, and zero competing session-owned builds/unfinished effects.
Reuse the accepted effective scratch/default chain unless contrary evidence
appears; do not treat client `build-dir=null` or `/tmp` as its proof. Count a
shared filesystem once. These are availability gates, not a hard memory cap.
Use the verified Nix 2.34.9 launcher/local daemon; no service, cgroup, daemon
configuration or remote-builder changes. Resource failure blocks launch and
does not authorize lowering thresholds or unrelated resource cleanup.

**1. One actual tool build.** Select these literal roots in this order, each
with `^*`; no old R9/R10/R11 tool IDs or source-check outputs are substitutes:

```
/nix/store/bzxd503gyfppnpkms82vgdhpinjzw0zy-gcc-14.3.0.drv
/nix/store/4a1bhk69n8h4hm88vq9finhmdjncnfn4-binutils-2.44.drv
/nix/store/j49fm4bsig174ybbqgnbd2ga07wycp3j-gcc-wrapper-14.3.0.drv
/nix/store/i9pym94xlva73dnswd70z04wpsq00r3k-binutils-wrapper-2.44.drv
/nix/store/38j3h44a8dvkl53m6xpaaqz0kc4lm32k-stdenv-linux.drv
```

The other three permitted builders are only R12's build wrapper
`/nix/store/j1whryychkg938g5b86hkr02prc3151x-gcc-wrapper-15.3.0.drv`, build
stdenv `/nix/store/m91mzj9d5vc5d1zymxqzc0zwhh3pqn0f-stdenv-linux.drv`, and
`/nix/store/067s306gv3kc073xzbdzg40wj5b66a7g-nuke-refs.drv`. The 15.3 wrapper
uses the existing compiler; no additional unwrapped compiler is allowed.

Run native `nix build` once with all five `drv^*` arguments and
`--offline --option substitute false --option fallback false
--option allow-import-from-derivation false --option require-sigs true
--builders '' --max-jobs 1 --cores 4 --option timeout 3600
--option max-silent-time 600 --keep-failed --out-link <r13-public>/candidate`.
Use R10's 90-minute outer limit and bounded termination/reconciliation policy.
No keep-going, retry, bootstrap/extra compiler/kernel/libc build or fetch.
Actual tool derivations must execute their original unpack/patch/hooks,
including the real unchanged GCC preUnpack, all eight/six patches under zero
fuzz, and BASE-VER/postPatch before compiling. Do not use the patch-only
omission or replace source phases with the successful source-check outputs.
Record actual offsets and first failure; no patch/source/recipe/guard repair.

Expected additive links in `r13-public/` are `candidate` and
`candidate-{checksum,info,lib,libgcc,man}` for GCC; `candidate-1` and
`candidate-1-{dev,info,lib,man}` for binutils; `candidate-2` and
`candidate-2-{info,man}` for cc; `candidate-3` and `candidate-3-{info,man}` for
bintools; and `candidate-4` for stdenv. Freeze their literal targets from the
18-output receipt before launch and report the actual link inventory. On
success require all 18 exact outputs; on failure reconcile only the approved
root/helper outputs and actual owned links/failed trees, including partial
success. Do not withdraw existing roots or manufacture missing outputs.

**2. Success-only capture.** Use the accepted `capture.nix` and existing
`tools/capture-kernel-build-tools.py --spec ... --output ...` API locally with
the realized candidate's genuine cc/bintools/buildCC/buildBintools and the
unchanged pinned provenance. First match selected outputs/known derivers to
the frozen realization. Spec evaluation through that existing API is allowed
and must resolve those same identities; it is not a new recipe/preflight pass.
Use the still-uncreated explicit record ID
`gnu-14.3.0-binutils-2.44-r1`; native build-role aliases remain cc/bintools.
The resulting canonical toolInstanceId comes from this actual new capture,
never an old receipt or original-A identity. Preserve the capture's existing
recursive content/NAR/reference/deriver/support evidence and R12 construction
provenance; audit derivers remain audit-only. Do not invent kernel-preparation
helpers or imply completeness from an empty helper list. No registry/export.
Capture or interface mismatch is a complete feasibility blocker, not permission
to extend schema, source or helper discovery.

The unchanged capture CLI's `subprocess.run` inherits its invocation environment.
For this read-only capture call only, preserve existing `NIX_CONFIG` verbatim
and append a newline plus these supported settings in the invocation-local
environment: `substitute = false`, `substituters =`, `fallback = false`,
`allow-import-from-derivation = false`, `require-sigs = true`, `builders =`,
`max-jobs = 1`, `cores = 4` (one setting per line). Do not print or save the
inherited configuration or change keys, daemon settings or persistent files.
Use the verified launcher/PATH for both `nix` and `nix-store`; no executable
shim, interception or source edit. This is the ordinary inherited-environment
policy seam, scoped to the unchanged child argv already inspected.

Do not invent an `offline` configuration setting: capture's path-info child
already uses explicit `--offline --option substituters ''`; its other Nix
children are local `nix-store --check-validity`, `--query --deriver` and
`--verify-path`. These operations neither instantiate nor realize/substitute
objects. The per-call explicit-argv requirement below applies to the direct
fixture; it does not require adding unsupported policy arguments to these
fixed read-only capture commands. A changed child command/inheritance contract,
ignored-setting diagnostic, missing content or verification failure stops.
Record the literal appended policy and existing command/exit evidence, not the
ambient configuration. This does not claim that `--verify-path` independently
verifies signatures; retain R10's native trust/content scope and distinguish
the new locally built outputs.

**3. Success-only direct native fixture.** Reuse the settled R10 stage-4 seam
exactly: one unchanged `adapter-fixture.nix` template with pinned nixpkgs, new
record and unchanged default/adapter/profile/retained copies in an owned
temporary fixture; offline lock then freeze all source/lock/record hashes.
Use explicit verified Nix invocation policy on every call: offline,
substitute=false, fallback=false, IFD=false, require-sigs=true, builders empty,
max-jobs=1/cores=4, with no frozen-lock update or ambient record fallback.
Capture plus direct fixture has a 10-minute total outer budget; no extension
or repair when a required facet is unsupported.

Evaluate existing `#evidence`/`#refusals` and freeze `#check.drvPath`,
`#badSupport.drvPath`, `#exclusionCheck.stdenv.drvPath`. ONE offline dry-run
over their complete three-target `^out` union must propose <=16 small exact
bound identities and no fetch/compiler/bootstrap/kernel/libc build. Use the
existing evidence and bounded nonrecursive derivation metadata to bind actual
exports/F/link views, original roles/contexts and builder inputs; package-name
substrings alone are insufficient. Any unknown demanded input stops. This
new-record fixture plan is necessary and distinct from repeating R12's tool
plan. No new runner, phase simulation, source interception or monkeypatch.

Only after that union gate, build the frozen positive check with owned
`r13-public/adapter-check` link, then each negative separately with no out-link.
Require actual C/HOSTCC/binutils/hostile-PATH checks and exact three
`retained-native\n` result files, genuine role bin/support links and bindings,
captured closure inclusion/audit-deriver exclusion, instance/lazy equality,
ordered exclusion text with empty contexts and ten false shape refusals.
badSupport must fail specifically for setup-hook hash mismatch;
exclusionCheck.stdenv specifically for its forbidden original compiler
reference. Unrelated failures or unexpected success do not pass. Report direct
native fixture verification, never Python-suite execution. No new fixture,
test or adapter edits on failure.

**Acceptance and recovery.** Success supplies exact head/input/operation
receipts, actual build phases and statuses, all 18 outputs and additive links,
new capture/instance, complete fixture union and positive/negative evidence.
A first resource/input/source/setup/patch/compiler/capture/fixture failure is
also a complete feasibility outcome once partial outputs/links/failed trees
and client/builder/daemon effects are reconciled. A client timeout/exit alone
does not prove daemon quiescence. Stop later stages and preserve evidence;
no retries, repairs, shared-daemon intervention or limit increases. Retain all
prior R10/R11 failed trees, R12 source outputs/links and existing source/import
objects. No cleanup, GC, root withdrawal, service or session lifecycle action.

No kernel, kpatch, ZFS, original-A boot/G4, production selection/catalogue/
admission, CI, publication or deployment claim/action. R13 creates actual public
tool inputs for later intended implementation, not historical correspondence
or kernel ABI qualification. It changes no application source/history and does
not trigger early final review. Full intended branch review remains after
intended source/data implementation, commits and quick checks, before long G4.

### R14 GCC termio compatibility and real setup check

**Sufficient next brief; proposed I4 after fresh capacity and lead allocation.**
Base is accepted `fb96b56c270f22e7e36ed959cb2a813653e3c8b5`. This is one caused
recipe correction plus a bounded source/setup/two-object check and success-only
updated tool plan. It does not release a full compiler retry or capture. D has
performed only bounded source/evidence reads; application, checks and store
operations below are unrun. Lead retains allocation, README prose, monitors,
acceptance and the exclusive Git window; state/plan remain lead-owned.

**Semantic decision and provenance.** The verified GCC 14.3 archive's
`libsanitizer/sanitizer_common/sanitizer_platform_limits_posix.cpp` has SHA256
`0592b30376a77ce47b904f78a20815e00408c1d5f7e05cde3a0d0e1ce6facc65`;
its `sanitizer_platform_limits_linux.cpp` has SHA256
`33668b297e4b4c592a89442c9858874283abf763418ab1c3bbe14541322818e1`.
Both equal their retained failed-tree counterparts. These are provenance
comparisons, not permission to use the failed source tree as production input.
The original verified archive remains the recipe/source-check input.

Current libc `sys/ioctl.h` reaches `bits/ioctl-types.h`, which retains
`winsize` but no longer declares `termio`; `termio.h` is absent. The frozen
kernel UAPI `asm/termios.h` reaches `asm-generic/termios.h`, which still defines
legacy `termio` and the ioctl ABI. Adding it to the POSIX unit would collide
with the libc termios/winsize headers. GCC already dedicates its Linux limits
unit to precisely these conflicting kernel headers. Append one local patch
that removes only the `struct_termio_sz` definition and its now-empty immediate
guard from the POSIX unit, includes `<asm/termios.h>` in the Linux unit under
`SANITIZER_GLIBC || SANITIZER_ANDROID`, and defines the same unsigned variable
inside `namespace __sanitizer` under that same guard, within existing
`SANITIZER_LINUX`. Its initializer remains `sizeof(struct termio)` and obtains
the real kernel type; do not copy an ABI struct or hard-code its size.

Keep the extern declaration and TCGETA/TCSETA/TCSETAF/TCSETAW interceptor entries,
their read/write sizes, termios/winsize definitions and every other source
statement unchanged. The bounded assessment covered those declarations and
uses, both units' include surfaces and the current libc/UAPI headers together.
The two whole-unit compilations below cover their remaining layout assertions
and ioctl constants, not just a synthetic replacement expression. This is a
local compatibility patch for the supported native x86_64 recipe, not a claimed
upstream commit/backport or qualification of other platforms. Public GCC
release-source comparison did not establish an upstream identity for this move.
Preserve notices, meaningful normal diff context and `-p1 --fuzz=0`.

The separate setup diagnostic comes from pinned `common/builder.nix` reading
optional `nix-support/libc-ldflags-before` for both build and target roles using
`$(< file || true)`. The redirection emits an error before `true` tolerates it.
The genuine current native bintools wrapper creates required libc support
files but not this optional one; its own `add-flags.sh` guards the optional
read with `-e`. Actual R13 support files bind the intended libc/libc-dev and
dynamic linker. This is an optional-file handling defect, not evidence that a
different libc or fake wrapper is required; retain the historical diagnostics.

In `gccBase.overrideAttrs`, guard the original pinned builder file and original
context-free 6409-byte preUnpack body/hash
`174c7c027f5eecd04a9abadd8632d40832db3d35bc89933ec4018ec3b2dfd876`, then use
existing `replaceOnce` to change only the optional command substitution to
`$(if [[ -e "${!curBintools}/nix-support/libc-ldflags-before" ]]; then cat "${!curBintools}/nix-support/libc-ldflags-before"; fi)`
(escape shell interpolation correctly in Nix). Preserve the required read,
role loop, token order and all remaining hook bytes. A readable present file
supplies its flags according to the wrapper contract; absent optional input
supplies none. The selected native wrapper has no such file, so its effective
flags remain unchanged; do not infer tested present-file behavior. Do not mask a
present-file error, redirect diagnostics away, fabricate support files, modify
wrappers or omit the real hook. Keep its original hash as the **base-body**
guard; audit/freeze the resulting actual hook separately.

**Six owned paths under `os/packages/kernel-build-tools/`:**

- `recipes/gnu-compat.nix` and `recipes/gnu-compat-sources.nix`;
- new `recipes/patches/gcc-14.3.0-libsanitizer-termio.patch`;
- existing `tests/recipes/preflight.nix` and `tests/recipes/test_recipe.py`;
- the coordinated recipe/qualification paragraph in `README.md`.

Keep the expected original six-patch constructor selection and its guards.
The actual selected series is the existing six, including the unchanged R12
RISC-V port, followed by this seventh patch. All eight binutils patches and
the three existing local ports remain byte-for-byte unchanged. No version,
archive/hash, nixpkgs pin, libc, Gold, language/feature, positive dependency,
negative exclusion, wrapper scope or candidate API/output-shape change.
Update only affected metadata assertions and source-check bindings; no new
runner, collector, adapter/schema or framework. Additive public receipts and
scratch belong in `r14-public/`; only the new source-check outlink
`r14-public/gcc-source-check` is allocated. Do not overwrite an existing path.

**One standard source/setup check replaces the GCC omission.** Keep the
binutils `applyPatches` check unchanged and reuse R12/R13 passing evidence at
its identical identity; do not rebuild it. For GCC, use the actual corrected
`gcc.overrideAttrs` with an honest source-check name, one `out` output,
`outputLib = "out"`, and exactly
`phases = [ "unpackPhase" "patchPhase" "installPhase" ]`. The small install
phase copies the patched source directory to `out`, as the existing standard
source-copy check does; it must not invoke GCC installation hooks. Inherit the
actual build stdenv/dependencies, preUnpack, prePatch, postPatch, archive,
ordered patches and zero-fuzz flags. Do not copy their implementation or point
the compiler's `src` at the check output. Configure/build/fixup/installCheck and
their hooks do not run. Retain the guards against unsupported unpack/patch/root
overrides. The original hook hash guard now belongs before the recipe's exact
transformation; the check must equal the actual transformed hook, not omit it.

This explicitly supersedes R11's GCC-only noCC/omitted-hook check. It uses
already-completed R13 build tools to exercise the real setup contract. Its
check-local RPATH output destination differs from the real GCC lib output;
report that limit, not full build-environment equivalence. Audit exact phases,
outputLib, stdenv, dependencies and hook equality. The source-copy phase may
print the build/target EXTRA_FLAGS and EXTRA_LDFLAGS for a small public receipt;
require exact frozen libc/header/wrapper referents and no optional-file
diagnostic or other setup failure. No generic environment dump.

After syntax/format and affected existing metadata tests, freeze the six files,
actual seven GCC patches, resulting hook, check drv/output and changed candidate
identities. Use the existing native selectors and seven-node audit with the
verified Nix 2.34.9 launcher/pin. No source fetch, archive rehash, cache query or
recursive ancestry inspection. One standard offline dry-run of this check's
`drv^out` must propose only that source-check derivation and zero fetches;
even a previously completed helper becoming missing is a blocker, not repair
authority. Required unresolved/dynamic/trust inputs or any compiler/bootstrap/
kernel/libc/extra builder stop. Then one monitored standard Nix build of that
same `^out` uses R11's offline/no-substitute/no-fallback/no-IFD/require-sigs/
empty-builders policy, one job/one core, timeout 600, silent limit 120,
15-minute outer limit, keep-failed and the named outlink. No keep-going/retry.
Require fresh >=40 GiB on each distinct store/effective scratch filesystem,
>=12 GiB MemAvailable and zero own competing builds; retain the proven daemon
scratch chain and reconciliation rules, no cgroup/service/configuration change.

Pass means actual setup plus all seven GCC patches and full forwarded postPatch
complete, BASE-VER is 14.3.0, no fuzz/reject/reversal/skip, and the precise termio
move is present with all four ioctl users preserved. Record offsets as offsets.
First failure stops this chain and later checks; no patch repair or full build.

**Focused conventional compilation, after the source/setup check passes.**
Let `F=/nix/var/nix/builds/nix-2556819-3212000885/build`. Use its existing
`build/gcc/xgcc` and `cc1plus` solely as retained diagnostic tools, never as
candidate outputs or admission inputs. Compile exactly the two affected real
translation units using the direct PIC commands at lines 13756 and 13774 of
R13 `tool-build.stderr` (SHA256
`6ef270e84b8612df0092818dedce79a68c0ee009e96a352bfe687be7b2313d40`). This
avoids rebuilding GCC to reach the failed interface. Do not run make/libtool
or any executable from a generated repair inside the failed tree.

Freeze a two-command argv receipt with only these mechanical relocations:
`/build/build` becomes `F/build`; original source-tree paths become the freshly
qualified GCC source-check output; relative generated include paths resolve
against `F/build/x86_64-unknown-linux-gnu/libsanitizer/sanitizer_common`.
Resolve every relative `-I`, `-isystem`, forced include, `-B` and `-L` input
explicitly. Run from fresh session scratch with `-o`, `-MF` and TMPDIR there;
retain dependency-generation flags and harmless `-MT` target spelling. No write
may target F or the store. Preserve the original language, PIC, target,
optimization, diagnostics, sanitizer definitions, header order, libc paths,
forced include and feature flags; do not add `-include`, substitute a compiler
or remove flags to obtain a pass. Keep even link-only options from the captured
compile argv; their old GCC RPATH is inert for `-c`, not a new output binding.

Read/hash the two retained compiler executables and exact generated headers/
assembler/spec inputs needed by those commands during owner preparation; no
tree scan, recapture or repair. Use the saved CPATH
`/nix/store/ssqngilym71i37kf95y5ziczrmc4kwss-zlib-1.3.2-dev/include` and
LIBRARY_PATH `/nix/store/z40ci0k5kkb1b9w7hb3lnabr8h6dmjsj-zlib-1.3.2/lib`,
NIX_STORE `/nix/store`, and an explicit tool PATH; remove unrelated ambient
compiler/include injection variables. All standard libc inputs remain R13's
`cb7d4q7zpd9mhr3mr4a32845cqj8nqdy` dev and
`pagq7gjgxqbi09g0091x2cxwq2kwxyx8` lib outputs. If the retained compiler or
generated-header interface cannot run read-only after these relocations,
report that precise focused-input blocker; no fallback/full rebuild.

Run the two compilations sequentially, at most 300 seconds each and ten minutes
combined, under one fresh monitored batch; stop at first failure. Expected work
is two objects, not a library or compiler. Reuse the fresh resource gate unless
an intervening competing operation changes it. Then use the already-completed
binutils `nm -C --defined-only` on the two objects to establish exactly one
defined `__sanitizer::struct_termio_sz`, now in the Linux object, and the
unchanged POSIX termios/winsize and four ioctl globals. No runtime execution,
sanitizer library link or ABI qualification is claimed. Missing inputs,
warnings newly caused by the patch, type/include failures, timeout or unknown
effects stop; preserve scratch and evidence rather than revising the commands.

**Success-only plan, history and recovery.** Only after both checks pass may
one native offline dry-run select the changed five tool roots/all 18 outputs.
Freeze new GCC/final-wrapper/final-stdenv identities and retain identical
binutils/bintools/build-wrapper/build-stdenv/nuke-refs identities and passing
R13 scope. Expected missing set is exactly those three changed constructors
(or a proven local subset), zero fetches; no extra compiler/bootstrap/kernel/
libc build. A broader plan, unknown identity or trust/unresolved input stops;
the old <=32 limit does not widen this three-build contract. No realization
follows this plan. No repeat R10 imports/source hashes or unchanged checks.

Fold this caused fix/check change into R7 logical v4 under the lead's short
Git window, preserving the fb96 old head, parent `799263537...`, original
R10-R13 receipts and intentional old/new delta. Branch remains unpublished;
no migrations, fixup residue, peer edits or hook bypass. Supply six-path
inventory, exact old/new blobs/heads, commands/input maps/results and limits;
lead writes README final prose and I4 confirms facts. A concrete first failure
with exact unrun tail and reconciled effects is also a complete bounded result.
Preserve every old failed tree, source/link/import and completed output, plus
new check output/link/scratch; no cleanup, GC or root withdrawal.

Full tool retry/capture needs separate acceptance and allocation using the new
plan; the failed-tree compiler can never replace that build. No registry,
profile, selection, admission, kernel/kpatch/ZFS/old-A/G4, CI, publication,
deployment or lifecycle action. Full intended branch review remains after
intended source/data implementation, commits and quick checks, before long G4.

### P1a provenance and descriptor-fixture brief

Owner: implementer1, after lead allocation/capacity confirmation. This is the
first bounded P1 deliverable, not release of production catalogue conversion or
the retained kernel facade. It has two sequenced parts:

1. **Provenance inventory, independent of F.** Read the user-authorized retained
   runtime material without changing it or its roots. Compare the source,
   configuration/preparation, original kernel out/dev/child artifacts and tool
   identity/provenance needed by the settled descriptor. Establish which values
   have an independently reproducible public source/input/derivation/capture
   chain and which remain unknown. A private observation can guide comparison;
   copying it into a public record, or merely finding the same string, is not
   public derivation evidence. Keep private exact values and comparison evidence
   in chat or this owner's verified ignored and untracked files only. Verify
   both conditions before each new capture destination; otherwise keep it in
   chat. No edits to the source closure, roots, runtime, peer files or public
   manifests. Do not import an old nixpkgs package set or launch a kernel build.
2. **Generic descriptor validator/fixture, after F is accepted.** Own new
   `os/packages/linux/build-reference.nix` and
   `os/packages/linux/tests/build-reference.nix` (plus only private fixtures
   beneath `os/packages/linux/tests/build-reference/` if needed). Import with
   `{ lib }` and the agreed explicit constructor inputs; metadata checks must
   not force `pkgs` or a store. Implement `validateKernelBuildRecord` and
   `mkKernelBuildReference` exactly as above, consuming F's retained validation
   and materialized shape without modifying F files. Use harmless generated
   public fixtures and genuine materialization from accepted F for positive
   cases; deliberately malformed plain records for refusal cases. Keep fixtures
   free of values copied from private diagnostics.

The initial fixture proves shape and identity propagation, not a Linux build or
real compiler-wrapper equivalence. Cover: definition/version/revision/mode and
platform mismatches; exact profile versus toolInstanceId distinction; missing or
changed artifact mappings; audit-only unknown deriver handling; declared source
archive provenance distinct from prepared-tree identity; original dev children
including Module.symvers/module.lds; current defaults incapable of replacing
recorded artifact referents. The constructor must reject a mismatched supplied
`retained` map or typed adapter under a copied record. Preserve original v1
target tuples in fixture comparisons; serialize only the plain record.

Do not fabricate compiler derivations to make the positive fixture pass. Where
an actual P0 adapter is not yet available, use an existing real current-pkgs
compiler solely as an explicitly unadmitted fixture value and keep the test's
claim limited to correspondence validation. Real retained compiler/facade
qualification remains a later P0/P1 gate. P2/P3 can consume the accepted fixture
interface without treating it as historical support evidence.

Checks: formatting plus the focused pure evaluation through the declared Nix
environment, then F's small materialized fixture under ordinary monitoring
rules if needed. No whole-system evaluation/realization, kernel compilation,
deployment or production cache write is included. Before any uncertain-duration
command, follow the monitoring ownership rule. Tests produce exact public
base/head/command/result evidence; private comparisons remain separate.

Deliver the provenance result as public facts with immutable source references
and abstract admission gaps, with sensitive detail only in the permitted private
channel/location. A useful negative result is an exact list of missing evidence,
not an invented historical record. Deliver the generic code/fixture with owned
files, API assertions, check results and remaining adapter limitations. Report
at the first sufficient inventory/fixture boundary; do not broaden into a
historical rebuild campaign or take over P0/P2/P3. Lead accepts this package and
allocates the next P1 stage. Git/index/commit actions require its separate short
window after F and P4a as scheduled; disjoint reads/design need no such window.

### Independent P1b definition inventory and P3a root composition

These are complete preparation packages using the settled records, independent
of P0b's compiler invocation proof and historical admission. Lead allocation and
capacity confirmation are required; neither package turns on a production path.

**P1b / implementer1: pure definition loading, selection and inventory.** After
accepted P1a/R5, own new `os/packages/linux/definition-inventory.nix` and focused
fixtures/checks under `os/packages/linux/tests/definition-inventory/`. Consume
P0a's pure profile validator/discovery unchanged. No production definitions,
catalogue edits, module/flake export, strict-checker activation or P0 files belong
to this package. This prepares the currently missing real inventory implementation;
its later export still waits for atomic admitted catalogue conversion.

Import `{ lib }` and export:

- `readKernelBuildDefinitions { definitionsDir; }`: a version → positive numeric
  revision → validated plain definition map from regular `default.nix` markers;
- `selectKernelBuildDefinition { definitions; kernelVersion; buildRevision ? 1;
  platform; zfsMode; }`: `{ definition; variant; }` for exactly that sibling and
  declared mode; no latest/current/default-platform substitution;
- `mkKernelBuildInventory { catalogVersions; definitionsDir; profilesDir; }`:
  the exact existing schema-1 inventory, joining all definition rows with P0a's
  complete profile map, never only the selected revision/mode.

Keep the catalogue-compatible definition fields and variants shown below. The
definition marker owns one explicit `sourcePaths` list for its complete revision
payload; project that list into each variant inventory row. This conservative
projection fits the settled per-row schema and whole-version retirement: every
mode references the complete frozen revision unit. No per-variant ownership
language or additional registry is needed. The list includes marker, imported
source/pin/patch files and every config/preparation/receipt file. Legacy source/
ZFS fields are preserved as metadata, not reinterpreted by the selector.

Definition markers do not add a top-level schema field; match the illustration.
Schema 1 remains on the existing inventory/profile/retained/kernel-record
boundaries. Retain the existing optional catalogue fields `features`,
`structuredExtraConfig` and `postConfigPatches` with their existing types and
semantics, frozen within the revision; reject unknown keys and facade-only
`dateAdded`/`keepUntil`. Any file-valued legacy patch entry is owned by the
revision and included in sourcePaths, with no mutable shared-source exemption.

Variant payloads may be local Nix paths or context-free repository-relative
strings already present in sourcePaths. After regular-file/containment checks,
normalize them and file-valued patch entries to the exact repository-relative
strings in the plain map. No absolute checkout path or Nix path value survives
metadata export. String inputs use this canonical spelling, not ambiguous bases
or parent escapes. A later production consumer explicitly resolves those source
paths against its source checkout; this is unrelated to target-store admission.

Before marker import, preflight regular file/directory kinds and ownership
boundaries; after import validate embedded version/revision against the path,
exact declared payload coverage and required variant file locations inside that
revision. Every catalogue version needs revision 1; include all sibling revisions
and both ordinary/builtinZfs modes for each declared supported platform. Unknown
version units, missing/duplicate markers, unsupported platform/mode, missing/current
profile or dangling profile reference fail. Produce deterministic schema-1 rows,
repo-relative source paths and no pkgs/store materialization. Exact Git mode/OID
binding remains P4's authority. Arbitrary Nix import purity is still the reviewed
source invariant, not an AST-authentication claim.

Fixtures use synthetic source trees and plain absent-store receipts, never
invented historical values. Cover default revision 1 versus explicit sibling,
all-revision/mode inventory despite selecting only one, shared profiles, stable
ownership projection/order, payload/marker/label/profile refusals and lib-only
evaluation with no available target outputs. The helper validates source metadata
and ownership, not config semantics or receipt-to-binary admission; P1a and actual
capture/qualification retain those gates. Use existing Nix/Python test patterns
and report exact inputs/results; no compiler/kernel realization or new harness.

**P3a / implementer3: selected/retained root composition.** Own only new
`os/packages/kernel-build-tools/roots.nix` and focused fixtures/checks under
`os/packages/kernel-build-tools/tests/roots/`. This file ownership is disjoint
from I0's default/adapter/profile/capture files and README. Consume F/P0a/P1a
interfaces unchanged; do not edit the production module/import, toplevel, flake,
workflow or shared documentation yet.

`roots.nix` imports `{ lib, pkgs }` and exports
`mkKernelBuildRoots { kernelBuildReference; retainedProfiles ? []; }` returning
`{ kernelBuildTools; kernelBuildReference; }` for the eventual two system.build
outputs. Input kernelBuildReference is the selected constructor result; each
retained profile is one complete self-contained P0a profile unit, not an ID lookup.
Check profile/instance/record/root correspondence for the fields being rooted,
using actual F entries/contexts. This helper makes no new compiler or admission
decision and never constructs a kernel descriptor from raw path strings.

For selected `mode = "retained"`, require the P0a tool-record metadata/hash
validation and `record.id == tools.profileId` without inventing a sourcePaths
unit for that already selected descriptor. The accepted P1a fixture's explicit
`experimental-current` branch may instead use its generic F record/full-record
hash and independently indexed profileId; validate the descriptor, definition
profileId and exact root/artifact contexts. That branch roots an unadmitted
experiment and cannot satisfy supported-catalogue admission. Unknown modes
refuse. All retainedProfiles entries remain strict complete P0a units; fixture
leniency never applies to retained mode or collision checks.

Output kernelBuildTools is a genuine small link farm containing the selected
tools' actual root plus F-materialized retained-profile roots, and a small plain
profileId/toolInstanceId index. Do not copy audit derivers or a whole historical
graph into that runtime index. Deduplicate identical records/instances; a reused
profile ID with different contents or mismatched instance/root refuses. Output
kernelBuildReference is the selected descriptor's actual artifact root, kept
separate from tools. Do not re-import a profile source directory, reference the
kernel/system from a profile, or make livepatch enablement control these roots.

Use genuine harmless F/P1 fixture objects for selected artifacts/tools and two
retained records. Check exact original references, duplicate/collision/mismatched
root refusal, separate artifact/tool bundles and continued composition after a
fixture profile source is absent. Reuse unchanged single-record F/P0a evidence;
the new check concerns the union and its actual output references, not another
cache/closure-capture campaign. Source-independent composition is not durable
toplevel rooting: ordinary module links, CI publication and cache durability
remain later P3 integration gates. No live roots, store/cache objects or system
generations are removed by these tests.

P1b and P3a may edit their disjoint files once allocated; they stage/commit only
in separate lead windows around P0b. Product documentation and shared exports
remain with their existing owners. P2's actual execution wiring stays dependent
on the qualified adapter and selected-package facade: original identity paths
must be kept distinct from executable adapter paths and the real native inputs.
Do not add a competing target constructor or placeholder normalization layer
merely to keep P2 busy. Accepted direct-output fixtures can be reused when that
dependency is ready, without claiming they prove the retained execution path.

### P4b pure-inventory transaction package

Owner: implementer4, after lead allocation. P4a's shared-document prerequisite is
accepted separately. P4b is sufficiently independent of the running F checks:
the complete source-inventory schema, ownership roots, plan ordering and refusal
semantics are settled above and in D3 below. It consumes plain source metadata,
not materialized tools or historical kernel data.

Owned files are `tools/kernel-retention.py`,
`tools/kernel_retention_transaction.py`, the existing
`tools/kernel_retention_tests/`, and
`.github/workflows/scripts/kernel-retention-{prepare,publish}.sh`. Technical
retirement/recovery documentation may be updated in P4-owned kernel-update and
kernel-build-tools documentation. Preserve unrelated application files. The
production Nix inventory implementation remains P0/P1-owned; the eventual
`lib.kernelBuildInventory` flake export and entry-check routing change require
their ordinary shared-file sequencing. Do not take those dependencies over.

Implement the complete plan/apply/verify/recheck path against the exact
`kernelBuildInventory` v1 contract, using existing fixture injection and
disposable Git repositories. The transaction snapshot gains the validated
inventory plus its exact Git path/mode/blob-OID ownership digest; its source-aware
apply/verify/recheck path requires this complete object. Missing, unsupported or
partial inventory fails before mutation. Do not synthesize empty definitions or
profiles, assume revision 1 only, bypass full validation, silently downgrade to a
legacy kernel-only writer or add a temporary production-enable flag. Standalone
kernel eligibility reporting may keep its documented kernel-only interface;
it must not be presented as a complete profile transaction.

The production read seam is the pure `lib.kernelBuildInventory` value from the
exact candidate/base source under the ordinary snapshot evaluator. P4b can
implement that required read and fixtures now; absent export is an explicit
integration dependency, not a reason to admit a fallback. End-to-end production
source cleanup remains unreleased until P0/P1 supply and validate the real export,
the supported catalogue is converted atomically, and source-independent retained
record materialization is proved. This does not block verifying the transaction
logic with complete synthetic source trees.

Use one pure source-plan helper across apply, verification and fresh recheck:
retain `report.eligible` as kernel keys, add the settled canonical transactionPlan,
and remove profiles only in the optional single terminal step after sorted kernel
steps. Precompute/validate all steps before a write. Generalize prepare's no-work
gate and verify_tree's nonempty-series gate to the complete transaction, so
profile-only candidates take the existing docs/qualification/bundle/exact-check/
freshness/fast-forward path. Reject extra or mismatched changes and keep
intermediate orphans valid but never dangling references. A fixed source-base
inventory and newer kernel-usage evidence must reproduce the exact full plan;
stale or changed proof aborts without an in-place retry.

Acceptance includes the complete G1/D3 fixture matrix: shared/held/nondefault
revision references; last-user and pre-existing orphan deletion; kernel-only,
profile-only, combined and true-no-op transactions; unknown/missing ownership,
unsafe modes/paths or source/proof/plan changes; exact intermediate/final commit
chain/tree; changed/expired usage evidence, moved tip and wrong exact candidate
check; profile-first restoration and byte-identical surviving referents/manifests.
Profile-only runs preserve all kernel/ZFS/output/qualification data. Fixtures may
mock external GitHub/usage calls through the existing harness, never run the real
workflow or contact production. Keep P4a's shared-doc preservation checks.

Run the existing offline unittest suite and required formatting/hooks; preserve
exact base/head/commands/results and scope limitations. Any uncertain-duration
batch retains the normal watcher ownership. No real candidate ref/dispatch/push
to staging, cache/store deletion, root withdrawal, deployment or private runtime
inspection is part of this package. Feature commits/pushes follow lead-owned
windows and ordinary policy. F and P1a remain disjoint, and the lead sequences
all index/commit operations. Report for acceptance when the fixture-backed
transaction path is complete; leave production-export/admission integration
delegated with its explicit blocker rather than taking over P0/P1/P3.

### Initial safe release and shared mutation windows

| Package / owner | Sufficient now | Dependency before dependent work |
| --- | --- | --- |
| F / implementer0 | Accepted retained API and real fixture proof at the exact head above. | Public native compiler adapters and production/historical admission remain separate. |
| P0a / implementer0 | Accepted public capture/profile registry and pure validator at the head above. | No historical or adapter qualification inferred. |
| P0b / implementer0 | Accepted native-alias adapter and real compile/binding/guard proof at `b57394fd2596bc99e9315ebcf1ff7cef68d5665d`. | Scoped to the exact public fixture/input; no historical or kernel qualification. |
| P1a / implementer1 | Accepted generic descriptor helper/fixture at `e707f670066e845547fac115717d9d536468e359`; direct genuine-output correspondence has explicit limits. | Real retained kernel facade/production catalogue conversion waits for P0b and admitted target evidence. |
| P1b / implementer1 | Accepted pure loader/selector/inventory at `a2620daf3139424d868319a7da93011074297cf9`. | Production export remains part of atomic admitted catalogue conversion. |
| P1c / implementer1 | Accepted retained constructor/facade at `1c47f13281edb1de304d92c9e6025dffaabe9e22`, with pure/experimental and actual retained/facade checks. | Releases bounded P2a/P3b consumption; no production/historical admission inferred. |
| R6 / implementer4 | Accepted concrete current-version/closed-over-recipe blocker; no candidate instantiation. | Original correspondence remains unproved; R7 is the distinct-new-candidate prerequisite. |
| R7 / implementer4 | Accepted `8ba9686add3b77ceb09bdfd7161356a0c82a1b46`: local seven-node proof; standard offline plan proposed 811 derivations including bootstrap. | Complete substantiated preflight blocker; no cache/realization or admission claim. |
| R8 / implementer4 | Accepted read-only baseline result: 12 local outputs; two missing compiler docs have NixOS cache metadata. | Diagnostic subset only; no full-candidate/recursive/signature/content or realization proof. |
| R9 / implementer4 | Accepted one native plan: nine allowed builds and 26 substitutions, exact frozen roots. | Planning only; no source/patch/content/realization/capture proof. |
| R10 / implementer4 | Accepted reconciled first deterministic.patch failure on verified binutils 2.44; dependency trust/content and both archive digests passed. | Remaining patches/compiler/capture/adapter unrun; preserved effects, no repair or retry allocated. |
| R11 / implementer4 | Accepted `af6f558ddc87cd73615105b105663b7b0a428a7e`: deterministic refresh passed; source-only batch exposed AVR-size/RISC-V context failures. | Effects/Git window reconciled; original failed trees retained. |
| R12 / implementer4 | Accepted `fb96b56c270f22e7e36ed959cb2a813653e3c8b5`: all fourteen patches/postPatch passed; exact eight-build/zero-fetch tool plan frozen. | Source outputs/links preserved, Git window released; actual tools/capture not run. |
| R13 / implementer4 | Accepted reconciled failure at unchanged fb96: all real patches/hooks advanced; libsanitizer termio compile failed, two nonterminating optional-support diagnostics retained. | 13/23 approved outputs valid, no links; failed tree preserved, all effects joined. Capture/adapter unrun. |
| R14 / proposed implementer4 | Sufficient paired GCC termio/setup correction, actual-hook source check, two retained-compiler object checks and success-only three-build plan. | Ready for lead allocation after fresh capacity; six paths, no full compiler retry/capture or production/G4 activation. |
| P3a / implementer3 | Accepted root composition at `c03a1f5cb271380852860ea156cde5b0f36f3f7b`, including actual small output references. | Production system/cache durability remains unproved. |
| P4 prerequisite / implementer4 | Accepted exact shared security-backports docs/navigation classification fix and focused fixture at the head above. | Preserve it in source-retirement integration. |
| P4b / implementer4 | Accepted fixture-backed transaction at `eff046cff8417a4b1b9ed56742006d94a7d12ec1`. | Actual production export/catalogue conversion and retained-record independence proof gate source-cleanup admission; missing metadata fails closed. |
| P2a / implementer2 | Sufficient original-descriptor target/producer-consumer integration and focused fixture brief above. | Lead allocation/fresh capacity; actual new producer identity/capture and supported activation remain later admission. |
| P3b / implementer3 | Accepted strict module and actual tiny-output proof at `7982c19ac346defef1ef82987f714eb7ea12b0ae`. | Production module import/catalogue and CI publication remain atomic-admission dependencies; no further package allocated by acceptance. |

Source edits may proceed concurrently only within owned disjoint files. The lead
owns short index/commit/rebase windows. Reported package delivery returns its
window; later source work and commits require the lead's current allocation.
No package inherits an earlier window from this design's ordering.
P1 owns the kernel module import/checker, P0 the overlay/check export.
P2 finishes the target-context section of `nix/flake/outputs.nix` before P3's
closure/export edit of that file. P4's entry-check path routing follows P1's
checker-input changes. Shared generated outputs/fixtures require an explicit
lead window; no repository claim is used for these feature-work steps.

## Public facts established by the architect

| Fact | Source at the baseline |
| --- | --- |
| The catalogue is per-version Nix files; stable is 6.12.120 and unstable 6.18.49. | [available-kernels.nix](https://github.com/vpsfreecz/vpsadminos/blob/9e45da2f118d5a41dac891c6d70abb47ba6c4eef/os/packages/linux/available-kernels.nix) |
| The 6.12.48 record has source/ZFS pins and dateAdded, but no build-tool profile. | [catalog/6.12.48.nix](https://github.com/vpsfreecz/vpsadminos/blob/9e45da2f118d5a41dac891c6d70abb47ba6c4eef/os/packages/linux/catalog/6.12.48.nix) |
| Kernel construction has separate ordinary and built-in-ZFS paths; configuration also uses a kernel for configuring builtins. All must receive the same intended profile. | [linux/packages.nix](https://github.com/vpsfreecz/vpsadminos/blob/9e45da2f118d5a41dac891c6d70abb47ba6c4eef/os/packages/linux/packages.nix), [config/kernel.nix](https://github.com/vpsfreecz/vpsadminos/blob/9e45da2f118d5a41dac891c6d70abb47ba6c4eef/os/modules/config/kernel.nix) |
| The numbered producer currently obtains the compiler from the final configured kernel, and the builder prepends it to PATH. Other build helpers still arrive separately. | [services/livepatches/default.nix](https://github.com/vpsfreecz/vpsadminos/blob/9e45da2f118d5a41dac891c6d70abb47ba6c4eef/os/modules/services/livepatches/default.nix#L27), [livepatch-module/default.nix](https://github.com/vpsfreecz/vpsadminos/blob/9e45da2f118d5a41dac891c6d70abb47ba6c4eef/os/packages/livepatch-module/default.nix#L96) |
| The public livepatch contract distinguishes configured producer identity from compatibility with a previously booted kernel. Matching releases alone do not prove compatibility. | [process: configured kernel](https://github.com/vpsfreecz/vpsadminos/blob/9e45da2f118d5a41dac891c6d70abb47ba6c4eef/docs/os/livepatches/process.md#configured-kernel-and-running-boot) |
| A changed configured producer requires capture and applicable qualification; an older boot/newer configuration needs an explicit switch/load/reverse test. | [process: dependencies](https://github.com/vpsfreecz/vpsadminos/blob/9e45da2f118d5a41dac891c6d70abb47ba6c4eef/docs/os/livepatches/process.md#dependency-and-rebuild-decisions), [older-boot procedure](https://github.com/vpsfreecz/vpsadminos/blob/9e45da2f118d5a41dac891c6d70abb47ba6c4eef/docs/os/livepatches/process.md#verify-an-older-boot-with-newer-userspace) |
| Kernel CI already exposes per-kernel system closures and includes development outputs for consumers. Numbered patch capture separately publishes exact recursive producer closures and verifies signed cache availability. | [kernel updates: verification](https://github.com/vpsfreecz/vpsadminos/blob/9e45da2f118d5a41dac891c6d70abb47ba6c4eef/docs/os/kernel-updates.md#verify-the-selected-product), [process: capture](https://github.com/vpsfreecz/vpsadminos/blob/9e45da2f118d5a41dac891c6d70abb47ba6c4eef/docs/os/livepatches/process.md#capture-and-qualification) |
| Existing retention protects selectors, public reports of kernels in use, minimum age and explicit keep-until holds. Public docs acknowledge that machines outside the reported population and future boots require an explicit hold. | [kernel updates: retention](https://github.com/vpsfreecz/vpsadminos/blob/9e45da2f118d5a41dac891c6d70abb47ba6c4eef/docs/os/kernel-updates.md#operate-weekly-kernel-retention) |

## Settled architectural boundaries

1. Keep one catalogue in vpsAdminOS. Configuration repositories consume its
   ordinary Nix interface; they do not carry a second old package set or a
   machine-specific compiler exception.
2. A profile identifies build behavior, not just a GCC version. It covers the
   compiler wrapper and compiler, linker/binutils, required host-build tools and
   their runtime dependencies. The inventory below comes from the real kernel
   and livepatch paths; historical admission supplies the exact original roots.
3. Supported catalogue definitions explicitly bind immutable tool instances and
   complete configuration/preparation inputs. `current` is an explicit manual
   or experimental opt-in only; absent/current fields fail the supported-entry
   checker. A compiler version or recipe revision does not freeze its outputs.
4. Preserve both kernel identity and tool identity in producer evidence. A
   profile label or compiler version is not proof that a configured kernel is
   identical to a historical boot. The existing older-boot qualification
   requirement remains.
5. Tools must have real Nix dependency references in a supported system output.
   A passthru attribute, build-only input or context-free JSON path alone is not
   a system GC root. Reuse the existing toplevel and CI closure mechanisms.
6. Exact retained executables must keep their original recursive store closure.
   Restoring an executable NAR at a fresh `$out` is insufficient when wrappers
   and runtimes embed absolute paths. Missing originals must fail visibly;
   silently substituting current tools would violate the 6.12.48 requirement.
7. Automatic source retirement follows the complete surviving definition graph,
   including nondefault revisions, platforms and ZFS modes. A shared profile stays
   until its last source user is retired. Cache/store-root withdrawal remains a
   separate operation governed by runtime and recovery references.
8. Use existing catalogue checks, capture/qualification and retention planning.
   This feature does not need a new fleet inventory service, deployment manager,
   package-set abstraction or on-node compiler selection protocol.

## Independent investigation packages

All five packages are read-only and independently released by the lead. Initial
evidence stays in same-session messages. Each report supplies immutable public
source references, facts/proposals separately, an API/check recommendation and
remaining unknowns. The initial bound is roughly ten key source files and twelve
material evidence facts per package, with public ancestors only when necessary
and their exact revisions recorded. No builds or realization are part of these
packages. All can clarify with architect0 and the named adjacent owners.

| Package / owner | Deliverable and source boundary | Dependencies / acceptance |
| --- | --- | --- |
| I0 / implementer0 | Tool recipes and catalogue: Linux builders, kpatch package, effective flake input and relevant public historical source. Recommend the smallest complete profile and current-pkgs recipe versus retained-output approach. | Independent. Identify what public history establishes about 6.12.48 originals and what it cannot prove. Resolve actual dependency-bearing retained-output interface; clarify with I1/I2/I3. |
| I1 / implementer1 | Kernel/reference identity: kernel catalogue, ordinary/builtin builders, kernel module, entry checker. Recommend declaration, passthru/reference schema and assertions. | Independent. Distinguish configured target and historical boot; cover both ZFS modes and custom package overrides. Clarify with I0/I2/I3. |
| I2 / implementer2 | Livepatch producer: numbered/legacy builders, target normalization, retained compatibility artifacts and checks. Recommend consistent tool selection, identity changes and fail-closed mismatch rules. | Independent. Preserve current target/lineage semantics and separate newly built modules from retained module artifacts. Clarify with I0/I1. |
| I3 / implementer3 | System closure/cache: flake outputs, kernel workflow, kernel/livepatch module retention, CI tool preparation. Recommend exact publication/rooting integration. | Independent. Prove where runtime references arise; define cache-only checks and identify missing cache evidence without executing builds. Clarify with I0/I1/I4. |
| I4 / implementer4 | Retirement, migration and qualification: retention planner/transaction, workflows and kernel/livepatch/test documentation. Recommend support/reference-aware policy and rollout matrix. | Independent. Cover supported boots, active patches and recovery; preserve existing safety, avoid a new inventory subsystem. Clarify with I1/I3. |

## Recommended API and implementation

Yes: the kernel definition can own all the information, and livepatching can
inherit it automatically. Treat adding a kernel as an admission step that fixes
the then-current tools, complete configuration/preparation inputs and resulting
artifact identities. Later application nixpkgs updates consume that recorded
definition. There is one kernel selection, with no livepatch-specific target
selector or per-machine historical-tool exception.

### Immutable kernel definitions and configuration changes

Keep `catalog/<version>.nix` and `boot.kernelVersion`. The catalogue file is a
pure revision-1 facade: keep `dateAdded`/`keepUntil` there and project existing
top-level source/ZFS fields plus the new build fields from
`os/packages/linux/definitions/<version>/1/`. Importing catalogue metadata needs
only `lib`, not `pkgs`, store access or realization. Each immutable definition
explicitly has `buildRevision`, `buildToolProfile` and the supported platform/ZFS
mode inputs and artifact sidecars. No absent-field or moving-current fallback
is allowed for supported catalogue entries.

Prefer a new kernel release for deliberate source/configuration/tool changes.
When a same-release change is necessary, add an immutable sibling revision and
select it with optional `boot.kernelBuildRevision`; the default stays `1`, with
no `latest` pointer. Preserve revision 1 while any supported boot, patch or
recovery path needs it. `buildRevision` is distinct from Linux version,
modDirVersion and livepatch release ordinal: do not append it to those strings.
The selected definition ID includes release, build revision, build/host platform
and ZFS mode. A catalogue change cannot mutate a published definition in place.
Retention dates may change without changing that definition.

Freeze the full generated `.config` for each supported platform and ordinary
versus builtin-ZFS mode. Also pin the source/archive, ordered package patches,
common configuration fragments/generator inputs, post-config patches and ZFS
source/preparation inputs that produced it. Prefer full configs in version-owned
files plus hashed admitted output paths; replayed fragments are provenance, not
permission to regenerate against future defaults. If an immutable recipe is used
instead of a checked-in full config, it must close over all generator/fragments
and relevant defaults and verify the resulting full config hash before use.
Never import a mutable shared common-config file into an admitted definition.

Illustrative `definitions/6.12.999/1/default.nix` shape (hypothetical version and
profile, not 6.12.48 admission data):

```nix
{ lib }:
let
  source = import ./source.nix; # Exact Linux/ZFS pins and package patches.
in {
  kernelVersion = "6.12.999"; # Illustrative; matches the version directory.
  inherit (source) rev sha256 zfs;
  buildRevision = 1;
  buildToolProfile = "gnu-example-capture-v1"; # Immutable admitted instance.
  sourcePaths = map (name: "os/packages/linux/definitions/6.12.999/1/${name}") [
    "artifacts/builtin-zfs.nix"
    "artifacts/ordinary.nix"
    "config/builtin-zfs.config"
    "config/ordinary.config"
    "default.nix"
    "preparation/builtin-zfs.nix"
    "preparation/ordinary.nix"
    "source.nix"
  ];
  variants."x86_64-linux" = {
    ordinary = {
      config = ./config/ordinary.config;
      preparation = ./preparation/ordinary.nix;
      artifacts = ./artifacts/ordinary.nix; # Generated exact-output receipt.
    };
    builtinZfs = {
      config = ./config/builtin-zfs.config;
      preparation = ./preparation/builtin-zfs.nix;
      artifacts = ./artifacts/builtin-zfs.nix;
    };
  };
}
```

The explicit owned payload inventory includes the imported `source.nix`, its
pin metadata and any declared package-patch files, as well as both modes' config,
preparation and artifact-receipt files. Imported metadata is not an unowned
exception to validation.

These are the existing build modes, not a general variant registry. Initially
admit only proven supported platforms (the public flake exposes x86_64-linux).
Do not silently apply one platform's compiler/config/artifacts to another.
All kernel, builtin-config and paired ZFS user/builtin/external paths consume
one resolved definition; remaining version-only lookups must not mix revisions.

Normal machine configuration remains simple after the definition is admitted:

```nix
{
  boot.kernelVersion = "6.12.48";
  # boot.kernelBuildRevision = 1; # Implicit, stable default.
  services.live-patches.enable = true;
  # The selected kernel supplies tools, config, target artifacts and guards.
}
```

There is no second tool/target choice in `services.live-patches`. Intentional
custom `boot.kernelPackage` overrides are different targets: they must provide
matching complete metadata/artifacts and qualification, or numbered livepatch
production refuses them. A config/source override cannot keep a stale admitted
descriptor. Manual `current` tools may remain available outside the supported
catalogue as explicit experimental opt-in, with no historical-support claim.

### Tool capture and current-pkgs resolver

On kernel addition, select tools from the exact current `pkgs` input and capture
their concrete instance. Use one explicit `buildToolProfile` reference to
`os/packages/kernel-build-tools/`, exposed as `pkgs.kernelBuildTools`. Reuse an
existing instance when its complete selected tools/metadata match; otherwise
add a versioned immutable record. The operational admission process records
the actual effective lock/revision and platform, not the label of a channel.
This applies to every supported kernel, not just 6.12.48.

Each immutable versioned profile owns one directory under
`os/packages/kernel-build-tools/profiles/<profile-id>/`, with a required regular
`default.nix` record and only its private manifest/metadata files. The lazy
registry discovers these validated units. Shared resolver, capture/adapter,
recipe, tests and experimental `current` code live outside `profiles/`; they are
never automatic profile-retirement candidates. Records are self-contained and
do not import another profile unit; shared implementation is outside the owned
units. This gives deletion a precise file boundary without editing a second
registration list.

Pinning `gcc15`, a GCC version or a recipe revision alone leaves wrapper, linker,
libc/runtimes, setup hooks, helper versions, build flags and transitive inputs
free to change. A current-pkgs narrow recipe is acceptable for constructing a
candidate, but only its captured immutable outputs establish the published
tool instance. No old nixpkgs package set is imported. The special historical
admission problem for 6.12.48 is missing original evidence, not special compiler
selection logic in the product.

The resolver returns typed `kernelBuildTools`: `profileId`, concrete `toolInstanceId`,
target/host compiler and bintools roots, helper roots and admitted adapter
metadata, plus a small rooted manifest/link farm. Keep raw metadata and lazy
materializers separate so offline catalogue checks do not substitute all profiles.
`current` is not a valid supported profile and omission is an error. A new
retained content set requires a new profile revision.

The captured set includes wrapped/unwrapped target and host compilers, binutils,
setup hooks, runtimes and helpers actually used for config/kernel/preparation.
The public 6.12 builder explicitly names perl, bc, nettools, openssl, rsync, gmp,
libmpc, mpfr, gawk, zstd, python3Minimal, zlib, pahole, bison, flex, cpio, elfutils
and kmod, besides stdenv tools/hooks. Kpatch embeds bash/getopt and uses
make/elfutils and installed helpers/plugins. This source inventory is not proof
that a manually selected subset matches a historical build.

### Recorded artifacts versus reconstruction

Each admitted definition has a generated immutable sidecar tying its input graph
to the exact recorded kernel out/dev, source/prepared-source, configuration,
Module.symvers, vmlinux, image/notes, builtin-config and relevant ZFS artifacts,
and the tool instance. Store whole-object roots with NAR hash/size/reference
evidence; record child files such as vmlinux beneath their actual roots. Record
original derivation provenance where established, and distinguish captured
published evidence from a reconstructed candidate. Signed bytes alone establish
content identity, not which source/config/tool graph produced them.

Its normalized `kernelBuildReference` has `schema = 1`, the definition ID,
platform/mode, native release/modDirVersion, tool instance, exact original object
roots/child-file paths and recorded source/config/preparation provenance. Audit
derivation IDs and the consumer adapter's own drv identity remain separate from
original artifact identity. Do not recalculate the recorded descriptor from a
future current-pkgs reconstruction.

Keep this sidecar outside original output bytes and old canonical producer
identity. It is generated evidence, not hand-authored guessed store paths or
goldens recomputed to bless a changed target. The target's runtime closure does
not automatically retain its build-time source/config/tools: root those inputs
explicitly and retain the evidence tying them together.

Normal supported selection consumes the admitted original artifacts through the
selected-kernel interface. A narrow current-pkgs adapter supplies the kernel
package interface needed by consumers and `passthru.kernelBuildReference` plus
`kernelBuildTools`. It must preserve the original artifact referents. If the
package interface requires a derivation, use a genuine small link/wrapper
derivation with its own honest drv identity; do not fabricate `type = derivation`,
original drvPath/output names or override behavior. Its new wrapper paths are
not new kernel build identities: canonical targeting and image/notes evidence
use the admitted original referents, validated against the adapter links.
The adapter's exact package/dev/config/platform/metadata contract is a bounded
F/P1 feasibility gate. Reject unverifiable facets or unavailable originals.

Reconstruction is an explicit maintainer operation, separate from normal
selection. Pinning tools/config does not freeze current builder code, stdenv
hooks, helpers or source preparation and does not guarantee bit-identical output.
A reconstruction cannot silently replace original A with newly rebuilt B while
keeping A's definition. Only verification against the complete original artifact
set and provenance contract can establish recovery of A. Otherwise allocate a
new definition revision, capture it and qualify its candidate; preserve A while
supported. A failed substitution must not fall through to a current-builder
reconstruction.

An original `.drv` is a useful recovery map and provenance source, not a mandatory
artifact in this interface. Known original derivers remain audit data; unknown
ones remain null. Independent original artifact/closure and input-provenance
evidence can establish a recorded reference without the historical derivation
file. Conversely a derivation name or file alone does not supply missing outputs,
their recursive availability or a qualified compiler adapter.

Distinguish recovery of A from compatibility of a new candidate B with boot A.
The public livepatch process already permits a newly configured target's patch
to be qualified on an older running build (`process.md:268-291,343-361,581-596`
at the public design baseline). When original recovery is unavailable, an
explicitly reconstructed new definition revision may capture its own complete
source/config/preparation/tools/artifacts and generate a distinct livepatch
candidate. That candidate may support the older boot only after affected-code/
ABI review, complete emitted-closure inspection and actual older-boot load,
operation, convergence and supported reversal qualification. Matching version,
successful compilation/loading alone or a fresh boot into B is insufficient.
No original-identity claim follows from successful compatibility qualification.

All configured producer/manifest/image/notes inputs still come from B's one
selected definition. Do not mix A's image with B's development output under a
copied receipt, weaken symbol-version/relocation/semantic checks, force loading
or adopt an unknown older module. Preserve A and its managing generation and
the exact released gen1 artifacts and narrow retained-equivalence contract.
This route uses existing definition/revision and qualification boundaries; it
adds no livepatch-specific selector or schema. Use supplied original boot
artifacts in an isolated qualification guest when available; access to the
user's running host is not an inherent prerequisite. Public catalogue inputs
still need independent publishable derivation evidence. These are alternative
admission plans, not proof that any particular recovered artifact set can boot a
qualification guest or that a reconstruction is compatible.

The historical-version candidate must use the required original compiler/tool
versions. If their exact old wrapped outputs are unavailable, a bounded recipe
using current pkgs to construct those versions is a new candidate tool instance;
its wrapper, libc, helpers and setup must be captured and qualified honestly.
The current-tools public adapter fixture does not authorize choosing its newer
compiler version for the historical candidate. Do not import an old nixpkgs
package set or promise that version equality reproduces the original build.

For livepatch preparation or explicit reconstruction, a retained compiler path
alone is not a complete cc derivation. The current-pkgs adapter needs admitted
wrapper/setup semantics, `targetPrefix`, libc/bintools and build/host metadata.
Qualify a small `overrideCC` adapter or explicit bindings on the actual existing
builders; never invent missing metadata or import an old package set to bypass
failure. No source/config artifacts are fetched ad hoc from running machines.

For adding a new kernel, the sequence is: build/inspect the candidate with the
then-current inputs; capture tools, full configs, preparation and target outputs;
qualify and publish their complete closures; admit the immutable definition.
Subsequent application nixpkgs upgrades resolve the same recorded referents.
Historical entries require the same evidence; a newly reconstructed revision 1
is not proof of the originally deployed 6.12.48 build.

### Retained output materialization

Use this source-proven mechanism behind the resolver's single retained-output
adapter, after validating an admitted root path and its manifest:

```nix
retain = p: builtins.appendContext p { "${p}" = { path = true; }; };
# p is an original absolute store-root path string, not a relocated copy.
# Build pkgs.linkFarm entries with path = retain admittedRoot.path.
```

Use the same mechanism for separately rooted target artifacts. Attach opaque
context to each top-level store object, then derive child paths beneath it;
`...-linux-dev/vmlinux` is not a separate store root or invented output.

In public Nix 2.34.9,
[appendContext](https://github.com/NixOS/nix/blob/2.34.9/src/libexpr/primops/context.cc#L259)
validates a store-path key, calls `ensurePath` unless read-only mode is active,
and adds opaque store dependency context. There is no pure-evaluation or
experimental-feature gate on that primitive. Opaque contexts become derivation
[inputSrcs](https://github.com/NixOS/nix/blob/2.34.9/src/libexpr/primops.cc#L1729).
The link farm's actual symlinks preserve original paths and runtime references;
its consumer root then retains their recursive closure. Do not copy executable
NAR contents into a new output directory.

This is a tagged-source-confirmed interface, not a stable-manual guarantee for
every Nix release. Qualify it against each supported evaluator/daemon version
before offering retained profiles. Pure evaluation may perform substitution
because of `ensurePath`; it is not an offline promise. A cold offline store fails
when a selected original is absent; a complete verified local closure supports
offline use. Offline catalogue enumeration must not force this path.

The daemon must already authorize the configured cache and trust its signing
key. Keep `require-sigs = true` for input-addressed originals; a flake cannot
grant its own cache trust. Do not use `trusted = true`, bypass signatures or
import old nixpkgs on failure. See the Nix 2.34
[configuration manual](https://nix.dev/manual/nix/2.34/command-ref/conf-file.html)
for pure-eval, substituters/trusted-substituters, trusted-public-keys,
require-sigs, substitute and fallback. Failure to obtain a retained opaque root
is a support/admission failure; this interface supplies no rebuild fallback.

The admitted manifest records exact original tool outputs, NAR hashes/sizes,
references, platform/compiler metadata and public provenance sufficient to bind
them to the supported historical build. Verify recursive metadata, signatures
and actual NAR availability for every referenced child. Root narinfo/HEAD checks
alone are insufficient. Derivation identities used only for audit remain
metadata; do not attach derivation/all-output context and accidentally retain
the complete old source/bootstrap/build graph. Required executable/runtime and
target artifacts have separate explicit roots.

### Livepatch production and released identities

`mkConfiguredTarget` consumes `boot.kernelPackage.kernelBuildReference`, derived
from the one selected immutable definition and mode. That definition governs
catalogue family/native release/modDirVersion, source/config/dev/symvers/vmlinux,
compiler/helper execution, kernelTarget/producer/manifest, expected image/notes
used for runtime matching and qualification planning. Flake `mkLivepatchContext`
selects the same kernel definition through the normal system interface. No
livepatch-only target input exists. Reject ambiguous variants and stale or mixed
receipts; version-only catalogue filtering does not prove exact-target identity.

The producer validates execution fields against recorded referents before
compilation. Bind target/host compilers and binutils via the actual supported
kpatch interface, in invocation scope. Do not rely on ambient PATH fallback,
suppress compiler checks or add skipped objects to make a candidate pass.
Changing a builder/kpatch/helper graph can create a new livepatch candidate even
against an unchanged kernel target and requires its own capture/qualification.

Preserve generation-1 canonical normalization and exact released artifacts when
adding observational metadata for an unchanged recorded target. A sibling
evidence derivation and passthru must not rebuild those originals or add fields
to their hashed JSON. The new kernel-definition adapter has separate provenance;
do not hash its wrapper paths as if they were the original kernel paths. If the
producer recipe itself changes, treat its realization as changed and qualify it;
do not assert old drv equality from unchanged metadata.

A newly admitted definition/build revision that changes target or tool behavior
uses producer generation 2: hash the normalized recorded execution/tool reference
with the existing producer preimage, retaining producerDigest → inputDigest →
moduleName. New target identity is not a new numbered release ordinal. Keep the
manifest envelope unless its reader contract actually changes; no global schema
migration or null fields. Qualification-only edits preserve producer identity.

New candidates require capture and qualification. Previously released module
bytes, exact compatibility manifests and their managing generations remain
unchanged. Do not expand the existing narrow retained-artifact equivalence
exception to claim a compiler-profile change is equivalent. Importing an old
module with `livepatch-module/retained.nix` remains separate from retaining a
compiler closure. A new generation must not silently adopt a different loaded
module under the same release number.

Initially each context selects one build revision per kernel version. Keep
existing revision-1 package names. Only if multiple same-release revisions are
actually supported simultaneously, add bounded `-rN` output/context keys and
qualification definition IDs; version/release-only maps must not collapse them.
Do not introduce a general variant registry now. Runtime load/refusal semantics
stay intact: switching the selected kernel definition does not adopt loaded
modules, and a different native release needs its ordinary selected-kernel
configuration and qualification. No per-machine override or force-load bridges
a running old target to an incompatible next-boot definition.

### System support set and publication

Add `boot.kernelBuildTools.retainedProfiles`, a typed list of exact resolved
profile instances. The system support set is its union with the actual selected
kernel definition's immutable profile. The list retains additional support and
recovery tools; it does not select a different producer target. Reject
identity collisions, unsupported systems and untyped store strings; deduplicate
identical instances. Keep this effective even when livepatching is disabled.

A retained record must be exported as self-contained exact capture data, with
original store-root identities and the metadata needed by the generic resolver.
It must not import a retired profile directory or resolve a profile name through
the future source registry. Its provenance profile ID is descriptive when all
required data is embedded, not a missing source lookup. Prove this pure-flake
materialization and root preservation before enabling automatic source cleanup;
it is a future API/check requirement, not evidence already established. Within
the supported source tree, an unresolved/imported profile dependency remains a
source reference and blocks its removal. Downstream users that still need the
source definition must retain its owning kernel through the documented hold.

`system.build.kernelBuildTools` contains the instance map/manifest and symlinks
to profile roots. An ordinary module adds `toplevel/kernel-build-tools` through
`system.systemBuilderCommands`. That real output reference, not passthru or
build inputs, keeps tools in every switched generation. Deployment configuration
owns the supported old-boot/active-patch/recovery union and carries it forward.
Do not install every catalogue profile on every host or recursively retain whole
old systems in their successors; retain previous managing generations separately.

Expose `system.build.kernelBuildReference` for the selected admitted definition's
artifact manifest/links and include it in the ordinary toplevel. This separately
roots original source/preparation/config/dev and other required target artifacts;
tools alone cannot preserve them. Profiles depend only on tools, never kernels
or system toplevels, preventing cycles. Other supported recovery definitions
retain their generations or explicit artifact/cache roots. Do not root the whole
historical derivation/bootstrap graph merely to keep audit provenance.

Reuse per-kernel CI toplevels: the ordinary link makes the existing recursive
copy publish tools with the kernel. Preserve kernel dev and builtin-config dev
links, and add workflow path triggers for the new registry/module. Host
`livepatch-ci-tools` remains unrelated to kernel compiler profiles.

Before support is admitted, the cache owner must establish a durable GC-root
policy for every supported exact profile instance, independent of expiring
branch/kernel CI generations. Use the existing cache profile/root mechanism,
with a support-root namespace and owner-controlled reference updates; no new
retention service. A branch push or successful copy alone does not establish
durability. The exact cache-host root-expiry contract is operational admission
evidence still to obtain. Profile root withdrawal is separate from automatic
source pruning and follows the runtime/recovery audit below.

## Automatic source retirement and retained objects

Run profile source retirement inside the existing weekly kernel-retention
workflow and its existing write gate. No new job, approval ceremony or fleet
inventory is needed. The workflow retains its existing read-only/report mode;
when writes are enabled, a valid checked plan automatically removes unused
immutable profile source units, including profile-only runs.

### Reference authority and candidate computation

The source authority is the complete offline inventory of supported immutable
definitions in the selected public source tree. Enumerate every regular
`definitions/<kernel-version>/<build-revision>/` definition and all its declared
platform/ZFS-mode references, including nonselected revisions. Catalogue/definition
ownership must be complete: reject unknown files, missing expected definition
records, invalid labels, missing modes, unresolved imports and unknown/dangling
profile IDs before planning. Do not select only stable/unstable, revision 1 or
the current host's mode. This phase retires kernel versions and all their owned
definitions together; it adds no independent build-revision pruning policy.

Use the existing D2 directory-import shape: each revision has a required regular
`default.nix`, whose `kernelVersion` and positive `buildRevision` match its path.
The definition declares all owned source paths, including imported `source.nix`
and pin/package-patch metadata, configs, preparation inputs and artifact receipts.
Ownership covers that marker and these explicit payload files, not arbitrary
extra files.
The profile record likewise declares its private payload paths. Match the pure
declared inventory to Git's complete path/mode/blob-OID inventory and reject
symlinks, submodules, unknown entries or undeclared payloads. Version roots must
correspond to the catalogue; nondefault revisions are supported until their
owning version is retired.

The pure metadata export supplies profile ownership paths and a flat mapping of
definition ID/platform/mode to exact profile ID. It does not force materialization
or fetch cache objects. Existing kernel eligibility remains authoritative for
which kernels may retire: stable/unstable, in-use reports, date windows and
`keepUntil` keep their existing semantics. Apply that proposed kernel retirement
set to the complete definition graph, then calculate:

`unusedProfiles = ownedImmutableProfiles − referencedProfiles(survivingDefinitions)`

The additive source inventory has schema 1: sorted definition rows
`{ kernelVersion, buildRevision, platform, zfsMode, ownerRoot, revisionRoot,
buildToolProfile, sourcePaths }`, plus profile-ID-to-owned-file entries. Hash the
canonical rows and Git path/mode/blob inventory. A definition-level profile ID
is projected into each declared mode; do not infer references with an arbitrary
recursive attribute search. Keep this data beside the existing retention
metadata export rather than adding a second registry.

A profile shared by any surviving definition stays. A profile whose last user
is removed by this batch is deleted after the kernel commits. A pre-existing
orphan is eligible even when no kernel retires. There is no separate profile
age threshold: reachability is the source criterion. Empty/malformed reference
coverage is not evidence of no users; invalid metadata fails planning. A valid
complete inventory with no users is the ordinary orphan case. Static support
code and experimental current tools are outside the candidate universe.

Use the existing owning-kernel `keepUntil` hold when a future supported boot,
build or recovery operation still needs that source definition in the current
catalogue; it also retains all that version's revisions and profiles. An already
built generation, active patch or archived recovery capture can instead keep its
exact immutable artifacts under the root contract without keeping those source
files in the newest revision. No independent profile-source hold is needed for
this contract. Source-dependent consumers must retain their owning definition;
an undeclared source dependency is invalid, not a reason to require a manual
audit before every automatic cleanup.

Automatic cleanup is admitted only after the generic retained-record interface
has proven it can materialize and root exact original objects without importing
the deleted profile unit. Until that prerequisite passes, do not enable profile
source deletion. Once proven, this is a normal API guarantee and automated check,
not a per-run request for fleet evidence. Runtime/cache reference coverage still
governs object/root removal separately.

### One transaction, including profile-only runs

1. On one exact source base, validate the full inventory and collect the existing
   fresh public kernel-usage evidence. Compute kernel retirements, the surviving
   definition/reference inventory and the exact unused-profile set/owned paths.
   Bind the complete plan, inventory and expected tree changes in transaction
   evidence; do not identify work solely by kernel count.
2. Keep the existing deterministic sorted per-kernel commits. Each removes the
   version's catalogue/owned tests/livepatch material and all its immutable
   definition revisions. Preserve profiles during these commits. Intermediate
   entry checks reject dangling references but permit an orphan pending cleanup.
3. If unused profiles exist, append exactly one deterministic terminal commit,
   `os: prune unused kernel build-tool profiles`, deleting their sorted owned
   source units and nothing else. It follows all kernel commits. When the kernel
   set is empty it is the sole commit. When both sets are empty the run is a
   genuine no-op; a kernel-only run needs no empty terminal commit.
4. Verify each kernel commit under its existing ownership rules and the terminal
   commit under the exact profile deletion whitelist. The final tree must equal
   the complete kernel-plus-profile plan. Check all surviving definitions,
   original referents/manifests, kernel/ZFS tuples, selectors, registrations and
   qualification identities remain unchanged. Reject extra paths or omitted
   candidates, dangling refs and unexpected source edits.
5. Preserve candidate-ref publication, exact candidate entry-check workflow,
   base/candidate/tree/proof validation and fast-forward publication. After the
   exact candidate passes, collect the existing newer usage sample, replan from
   the original base and compare the entire kernel/profile/reference/path plan
   as well as existing row-count and branch-tip conditions. Do not replan from
   the already-pruned candidate. A changed tip, new user/reference, changed plan,
   stale evidence or missing exact candidate success aborts publication; it does
   not retry on a new base in place.

Profile-only runs use that same validation/publication path. They do not bypass
the existing usage-sample freshness policy simply because no kernel is eligible;
this keeps one small transaction contract. The implementation must generalize
the current nonempty-kernel assumptions in prepare and `verify_tree`, not build
a second publisher. Final candidate validation must include profile/definition
inputs in the exact entry-check workflow's coverage.

R3's public source evidence at the pinned baseline identifies the exact changes:
`kernel-retention-prepare.sh:25` exits on an empty kernel `eligible` list, and
`kernel_retention_transaction.py:184-185` rejects an empty kernel series.
Generalize both to a nonempty complete transaction. Preserve `report.eligible`
as kernel-only for compatibility and add a canonical
`transactionPlan = { kernelRetirements, profileRetirements, inventoryDigest,
orderedSteps }`; each step includes its exact subject and owned paths. Reuse one
pure source-plan function in apply/verify/recheck. The existing standalone kernel
`plan --catalog` mode is not a complete profile plan without source inventory.

`verify_tree` must prove exactly the sorted kernel commit count plus the optional
single terminal commit, one-parent ancestry and each cumulative tree, rejecting
reordered, squashed, extra, missing or empty terminal commits even when the final
tree matches. The existing evidence hash already binds candidate SHA/tree;
include the complete source plan/inventory in it. Recheck validates that fixed
base inventory/proof and combines it with newer kernel eligibility; it does not
need a second live source inventory or evaluator in the publisher. Preparation
still performs exact candidate verification, strict docs and qualification
discovery/bundling for profile-only work. The exact candidate checker gains the
definition/profile input paths and full graph validation. These are source-backed
integration points, not executed results.

For example, definitions K1/r1 and K2/r1 share P, K2/r2 uses Q, and O is an old
orphan. Retiring K1 deletes O in the terminal profile commit while retaining P
and Q for K2, including its nonselected r2. A later batch retiring K2 deletes
P and Q after the K2 commit. With no kernel retirement, O alone is pruned in a
profile-only transaction. Resolver/current support code is untouched in all cases.

### Cache boundary and recovery

Source deletion never runs Nix GC, deletes cache objects, alters remote cache
profiles, removes generation roots, unloads patches or changes machines. Every
published closure and its original manifest/referents stays unchanged. Existing
system generations and self-contained retained records keep the exact tools and
target objects available under their promised runtime/recovery support contract.
Do not treat absence from the newest source registry as permission to expire
those roots.

Continue the weekly maintainer review of runtime/recovery references alongside
the workflow's source-pruning report. Cache-root withdrawal remains a distinct
owner operation only after supported boots, active patch/managing generations
and recovery requirements end; unknown coverage defers that withdrawal. This
review does not gate otherwise valid automatic source cleanup.

Recovery restores dependencies before users: disable new retention writes and
reconcile existing publishers as in the current kernel recovery procedure, then
revert the terminal profile-prune commit before the relevant kernel retirement
commits, or make one exact reviewed restoration from their original base. Restore
the kernel definitions, profile units, configs/preparation/receipts and existing
owned tests/livepatch material together. A profile-only cleanup reverts only its
terminal commit. Reverting the terminal commit may temporarily restore extra
orphans; entry checks must allow that. Verify exact restored referents and
catalogue/checks, add the existing owning-kernel hold when continued source
support is intended, and verify cache availability before resuming use. Never
regenerate original receipts or substitute current tools during restoration.

One bounded prerequisite was found in the public retention transaction source:
`tools/kernel_retention_transaction.py:119-121` classifies livepatch documentation
other than process/template as version-owned pages, while the baseline also has
`docs/os/livepatches/security-backports.md`; navigation has the adjacent similar
assumption. The future retention package must classify this shared page/link
correctly and add a focused fixture check. This is a source-level finding, not
an executed failure reproduction, and requires no transaction redesign.

## Compatibility, migration and recovery requirements

Migrating existing definitions must preserve admitted recorded artifacts and
existing canonical identities. A profile-aware configuration remains usable with
older booted kernels and retained generations managing already loaded modules.
Adding profiles must not automatically load, replace, adopt or unload a livepatch. Existing management
refusals for unknown modules and release/lineage mismatches remain intact.

For 6.12.48, establish and publish original immutable tool/config/preparation and
target closures before a configuration claims that support. Source dates and
version strings alone are insufficient evidence. Public provenance gaps remain
an explicit migration dependency; no private diagnostics are used to fill this design.

Future deployment order is: capture and qualify immutable kernel definitions; publish
and verify complete cache closures; roll out configuration with automatic loading
disabled for migration qualification; verify old boot/new configuration behavior
and reversal; retain previous managing generations and recovery closures until
their references are explicitly retired. A source change does not itself require
every machine to reboot together. Any required reboot or coordinated update must
come from an observed incompatible target/ABI transition, not this catalogue.

Recovery keeps the old known-good system generation, its kernel/profile and the
generation that manages active modules. Never rebuild a missing historical
profile with current defaults during rollback. Automatic source retirement uses
the surviving supported definition graph; it does not discharge runtime/recovery
references. Cache/GC policy must retain the corresponding immutable closure for
the promised recovery period.

## Ordered implementation packages

These are complete implementation package briefs. The user authorized the plan;
the lead confirms capacity and allocates each sufficient release under A4 above.
Architect0 maintains this contract; implementers own
source, tests, technical documentation and fixes in their boundaries. All
packages use the same public baseline or a deliberately reviewed refresh.

| Order / proposed owner | Deliverable and file ownership | Dependencies, acceptance and evidence |
| --- | --- | --- |
| F / implementer0 | Small original-path retention proof in `os/packages/kernel-build-tools/tests/` and minimal genuine wrapper/link adapter. Use harmless tool and synthetic out/dev/config roots, not a kernel build. | First gate. Prove supported pure-flake context, original referents, drv inputSrcs, recursive substitution and prepared-local offline use; absent child/untrusted cache fails. Adapter provenance must remain distinct from recorded artifacts. P1 later proves the actual kernel package consumer contract. Stop if primitive/adapter contract fails; report runtime versions and exact evidence. |
| P0 / implementer0 | P0a immutable profile validator/discovery and explicit public capture; P0b genuine current-pkgs tool/stdenv adapters in `os/packages/kernel-build-tools/`; sequenced overlay/check exports. | F accepted; sufficient P0a/P0b briefs above govern the split. Native compile/setup proof precedes P1 retained-adapter integration. Reject omitted/current supported profiles, preserve original bindings and avoid audit-derivation roots. Historical admission remains G2. |
| P1 / implementer1 | `os/packages/linux/{available-kernels,packages,default,generic,manual-config}.nix`, `catalog/*.nix`, new `linux/definitions/<version>/1/` and definition/retained-package adapter; `os/modules/config/kernel.nix`; kernel-entry checker/tests/workflow inputs. | P0 interface. Pure revision-1 facade; explicit profile/full-config/preparation/artifact captures; coherent final kernel/builtin-config/all paired ZFS paths and platform modes. Genuine package interface exposes exact original referents and descriptor; no fabricated drv/override behavior. Reject changed published definitions and silent reconstruction. Add explicit sibling revision selection only when needed. P1 owns module import; G2 gates historical migration. |
| P2 / implementer2 | `os/livepatches/lib.nix`, `os/packages/{livepatch-module,kpatch-build}/`, `os/modules/services/livepatches/default.nix`, producer fixtures; `nix/flake/outputs.nix` context section. | P0/P1. Livepatch automatically inherits actual selected kernel definition for production, guards and plan; no new target option. Validate exact command/artifact binding, unchanged gen1 canonical identity, new-definition candidate identity and incompatible custom override refusal. Preserve retained artifact contracts. Prove adapter paths do not replace original target referents. |
| P3 / implementer3 | New `os/modules/config/kernel-build-tools.nix`; ordinary tool/definition roots; `nix/flake/{outputs,packages}.nix` closure/export sections; `.github/workflows/kernels.yml`. | P0/P1 definition/root interface, coordinated P2 context. Root selected kernel artifacts/tools plus explicit retained support profiles; no cycles or whole historical graph. Kernel addition publishes captured originals together; normal CI consumes them. Durable root and cache-only evidence. Sequence outputs.nix edits with P2; extend rN naming only for actual simultaneous same-release support. |
| P4 / implementer4 | `os/livepatches/retention.nix`, `tools/kernel-retention.py`, `tools/kernel_retention_transaction.py`, `tools/kernel_retention_tests/`, `.github/workflows/scripts/kernel-retention-{prepare,publish}.sh`, relevant retention/entry-check workflow routing; kernel-update/livepatch/testing docs and new kernel-build-tools guide/entry links. | Consume P0/P1's pure full source inventory; P0/P3 retained-record independence proof gates automatic source cleanup admission. Extend the existing transaction with sorted kernel commits then optional exact terminal profile prune, including profile-only/no-op cases; recheck complete plan on original base and preserve exact candidate/FF protections. Verify surviving profiles/definitions/original referents and kernel/ZFS tuples, restore profiles before kernels, and preserve the cache boundary. Keep shared docs/nav prerequisite and support/test retirement obligations. |

F is a small implementation-time feasibility gate, not evidence already obtained.
P0's immutable capture interface and synthetic retained adapter are the smallest first
reviewable deliverable. They do not establish original 6.12.48 support. P1/P2/P3
may develop their generic behavior with fixtures while historical data admission
is blocked, because their contracts are independent of guessed original paths.
Final support claims and historical declaration/publication wait for every gate
below. Do not ship a silent current-tools fallback under the historical label.

Convert supported entries and enable strict catalogue validation together. An
unadmitted historical entry cannot acquire support merely because its fields
were filled from today's evaluator. Generic fixture-based infrastructure may be
delivered first, but the supported-catalogue migration remains blocked on missing
original admission data. Do not keep a permissive absent/current migration
fallback as normal supported behavior.

The lead sequences shared edits and short Git mutation windows. P1 owns kernel
factory/checker changes; P4 consumes its exported reference metadata rather than
editing that schema independently. P0 owns immutable profile-unit boundaries and
retained-record export/materialization; P1 owns complete definition inventory and
strict catalogue graph validation; P4 owns the plan/apply/verify/recheck and
publication integration. Sequence P4's entry-check workflow routing change after
P1's checker input changes. P2 finishes its `outputs.nix` context section
before P3 edits that file's publication/export section. No repository claim is
needed for feature preparation; merge/deployment require separate authorization.

## Verification and admission gates

Commands below are planned check entry points, not results. Actual execution
evidence belongs to owner reports and session state. Use the
repository Nix environment and inspect the chosen derivations before realization.
Stop an unexpected local kernel build; deliberate kernel changes or an unpublished
runner output require the normal documented exception. Complete intended changes,
quick checks and independent final change review before long integration tests.
Long/uncertain operations use the existing monitoring workflow.

**G0: supported-Nix retention and adapter feasibility.** F/P0 prove the
appendContext/linkFarm mechanism on the supported evaluator/daemon, including
`builtins.getContext`, instantiated inputSrcs and actual output requisites. Record
the tested Nix version; the tagged 2.34.9 source sample is not a runtime test.
Resolve the exact compiler-wrapper metadata/setup behavior needed by P1/P2.
P1 verifies the genuine retained-kernel package adapter on existing consumers:
out/dev/config/image/notes/nativeBuildInputs/platform metadata all refer to the
admitted definition, while wrapper drv/output identity remains honest and
separate. No fabricated output names or implicit overrides launch reconstruction.
P0/P3 also prove that a self-contained typed retained record still materializes
and roots the exact original tool closure after its profile source unit is
absent from an isolated fixture. It must not import that directory, resolve a
removed name, drop string context or fall back to current tools. If this fails,
retain affected source units and leave automatic profile cleanup disabled until
the API is corrected; no live-store or cache deletion is part of this test.
Use the existing synthetic producer fixture with marker tools and hostile ambient
PATH for invocation checks. Inspect the pinned real kpatch source and demonstrate
the actual invocation/mismatch contract with the smallest faithful existing
target. If no such harness exists, use one authorized cache-backed target build;
do not create a new fake-kernel framework or claim a shell mock proves kpatch.

**G1: quick contract/equivalence checks.** P0 introduces
`nix build .#checks.x86_64-linux.kernel-build-tools` for small synthetic checks,
and `nix eval --json .#lib.kernelBuildToolProfiles` for lazy metadata enumeration.
Neither entry point may compile a kernel or force every retained profile. P1
extends `python3 tools/test-kernel-entry-check.py` and the existing catalogue
checker; P4 runs the documented offline suite:

```sh
python3 -B -m unittest discover -s tools/kernel_retention_tests -v
```

Use the existing livepatch evaluation/qualification checks after checking their
input graph; add focused cases rather than a second test framework. Check:

- Catalogue checks reject a new/changed supported entry with omitted/current
  profile, incomplete mode config/preparation/receipt or mutable shared imports.
  Editing shared common config, current helpers or application nixpkgs leaves
  admitted references unchanged. A genuine deliberate definition change requires
  a new release/revision, leaving old definitions selectable while supported.
- Adding only sidecar/passthru metadata preserves old canonical gen1 identities
  and original artifact bytes. Wrapper identities are not substituted into them.
  Qualification-only edits preserve producer identities; an actual producer
  recipe change is a new realization requiring evidence, not declared equal.
- Source/config/dev/vmlinux/symvers/image/notes and target/host compiler/binutils
  changes under a copied identity are rejected. Same release and compiler version
  with different outputs does not pass. Automatic selection resolves one exact
  kernel-owned descriptor throughout service, flake, guards and qualification.
  Rebuilt B cannot replace admitted A by relabeling its receipt.
- Stable/unstable/explicit selection, both ZFS modes, builtin preparation and
  custom package overrides receive coherent bindings or fail. Sibling revision
  selection, if introduced, changes all coupled paths together and never changes
  modDirVersion/release ordinal. Invalid or stale custom descriptors fail.
- Selected target plus two retained instances deduplicates correctly; collisions,
  raw strings and moving aliases in retained entries fail. Tools survive a switch
  with livepatching disabled. No profile→kernel/system cycle or audit-derivation
  context expands the runtime closure.
- Source retirement uses every surviving revision/platform/mode. Shared users,
  nondefault siblings and owning-kernel holds retain profiles byte-for-byte;
  last-user cleanup removes only the newly orphaned owned units in the terminal
  commit. Pre-existing orphans are pruned even with zero kernel retirements.
  Resolver/experimental-current code and shared documentation remain unchanged.
- P4's existing offline fixtures cover kernel-only, profile-only, combined and
  true-no-op plans; zero-kernel nonempty preparation/bundle/exact-check/recheck/
  mocked-publish paths; and valid intermediate orphan states with no dangling
  references. Whole-series restoration returns the original tree; restoring a
  kernel alone fails until required profile units have been restored first.
- Invalid/missing markers or payloads, mismatched labels, unknown files, unsafe
  Git modes, dangling refs, source-OID/plan/proof changes, reordered/squashed/
  extra/empty commits and stale/newly-in-use kernel evidence fail. Existing
  moved-tip, exact-candidate-SHA, expiry and ambiguous-push checks also cover
  profile-only runs. The final tree/ordered steps must equal the complete plan.
- Profile-only changes preserve all kernel/definition/output/qualification data;
  combined changes preserve surviving exact referents/manifests, kernel/ZFS
  tuples, tests and qualification registrations. Retain the focused shared
  security-backports docs/nav fixture and supported-transition test obligations.

Run formatting/hooks and build the changed public docs with `make doc` as part of
the implementation package, with commands/results tied to exact source heads.

**G2: definition capture/admission, including original 6.12.48.** For a new
kernel, record then-current locked pkgs/tools, full generated configuration for
each supported platform/mode, immutable source/preparation and actual qualified
outputs before admitting the definition. Obtain independently publishable evidence
for the original tool roots and complete target reference, source/preparation and
configuration input graph, wrapper metadata/platform, NAR hashes/references and
original build provenance. The source catalogue, release string, date and public
GCC comment do not supply this. The effective baseline OS nixpkgs input is
`root.inputs.nixpkgs -> nixpkgs_2`, revision
`02c2b5b48355961ddce5bb2b7d5dd1a56449ed65`; that current input is not proof of the
original build. Do not guess missing historical paths or claim a reconstruction
is a recorded boot. If the required immutable artifacts/provenance cannot be
obtained, stop original-identity admission for that historical instance and
report the exact missing data; generic infrastructure does not satisfy this
gate. The separately identified reconstructed-candidate/older-boot compatibility
route above remains available, with required old tool versions and its own
complete artifact, semantic and runtime qualification gates.

**G3: publication and durable availability.** After reviewed implementation,
publish the admitted 6.12.48 and a newly captured ordinary supported definition.
The existing per-kernel CI builds the system wrapper, including
`ci-toplevel-kernel-6_12_48`, from admitted originals; it must not compile a
replacement kernel on a cache miss. Initial candidate compilation is the
separate authorized admission step. Include dev/builtin-config-dev, tool and
definition-artifact roots. Inspect `nix-store --query --references` and `--requisites` for the realized
bundle and toplevel. Verify original tool/target roots and recursive closure,
not metadata strings or build-input graphs alone. Scope cache-only consumption
to the published profile/target bundles: the toplevel's own builder has
`allowSubstitutes = false` and must not be used as proof that no build is needed.

Use `nix copy --from CACHE --to EMPTY_STORE EXACT_BUNDLE_PATH` into a fresh
isolated store to verify every original object is actually obtainable without
building; inspect signatures, NAR metadata and recursive references. If using
`nix build` for an installable bundle, use `--max-jobs 0 --builders ''
--option fallback false` to exclude local and remote rebuilds. Smoke tools only
inside an execution environment whose original `/nix/store` paths resolve to
that isolated store. Missing child NAR/runtime/interpreter or bad trust/hash
fails admission. Record the cache owner's durable supported-instance root and
expiry/removal contract; temporary CI generation roots alone fail this gate.
Profile source retirement must not alter those object/root contracts. The
retirement fixture checks the source command path introduces no cache deletion,
store/generation GC or root withdrawal; it does not claim that public source
inspection proves actual cache durability.

**G4: actual producer and rolling compatibility.** P2 owns capture/inspection and
P4 owns qualification planning; the lead allocates execution after their previous
packages are accepted. Capture the changed/new 6.12.48 candidate against its
automatically selected admitted definition, including vmlinux, nfsd.ko and
auth_rpcgss.ko targets, and an affected ordinary captured-profile candidate.
Preserve existing exact gen1 artifacts; do not relabel them v2 just for metadata.
Reuse unchanged evidence only within its
proven exact input/realization scope. Changed producers run the existing four
generic profiles on real AMD and Intel/KVM (eight rows), declared fix oracles and
root-to-tip/tip-to-root coverage. Retain the exact old-boot/configured-target/tool
instance pair in campaign evidence; profile IDs alone do not prove the pairing.

Boot the admitted older kernel, switch to new nixpkgs/userspace/final configuration
with `loadOnSwitch=false`, and verify unchanged patch state and boot-generation
module links. Cover native state and previously active modules. Explicitly load,
converge, run operation/health checks and reverse to native; reject wrong releases,
missing/mismatched tools/artifacts and unknown modules normally. Verify returning
to a matching managing generation permits supported newest-first removal; a
configuration rollback alone does not unload modules. Preserve persisted-state
and paired-ZFS compatibility and do not enable pool features. A fresh boot into
the newly configured kernel does not replace this test.

The supported-runtime/input refresh matrix covers the current NixOS 26.05 input
and the planned NixOS 26.11 input. Before checks, record the exact candidate
`flake.lock`, effective nixpkgs revision/hash and evaluator/daemon versions for
each row; a moving channel name is not a test identity. Refresh application
nixpkgs to that pinned 26.11 candidate in isolation and repeat identity checks:
immutable admitted tool/config/preparation/target references remain exact without
per-machine overrides. A new kernel addition captures tools from pinned 26.11;
definitions admitted at 26.05 keep those captured instances, and older historical
definitions keep their own proven originals. This does not assign a 26.05 origin
to the unproven 6.12.48 build. Change shared configuration/defaults in the fixture
too and prove old full configs stay fixed.
Exercise explicit reconstruction drift refusal and deliberate new-revision
admission separately. Manual experimental current tools may change but provide
no supported compatibility proof. Qualify affected candidates before claiming
older-boot support. A failure stops that claim and returns to the owning package;
do not weaken guards, force transitions or relabel artifacts to obtain a pass.

## Accepted design and implementation dependencies

I0–I4 and R3 are the accepted public-source evidence. D2 follows the user's revised
requirement: every supported kernel owns a captured immutable profile, config,
preparation and exact target; livepatching inherits that selection automatically.
The lead accepted this definition/revision boundary. D3 replaces manual-only
profile source removal with reachability-based automatic cleanup in the existing
weekly transaction, including profile-only runs. Cache/store-root withdrawal
remains separate. The earlier moving-current catalogue, per-machine livepatch
target selector and manual-source-cleanup policy are superseded, not parallel
normal paths. No private source evidence was used or retained.

The investigation ran source reads and public-ref/source checks only. It ran no
Nix evaluation, compiler/build, cache probe, test, deployment or integration.
D2 reused that evidence with bounded I0/I1/I2 clarification and design edits only;
it added no independent source investigation or execution check.
D3 used R3's bounded public integration report and design-only clarification;
its transaction, retained-record and restoration checks were unrun at design
acceptance. Subsequent implementation evidence is tracked in owner reports/state.
The user subsequently authorized implementation. A4 verified the narrow baseline
refresh and recorded the concrete retained/kernel/inventory interfaces and safe
release boundaries above. F is accepted as recorded above; its evidence does not
remove the separate adapter or original-artifact gates. Supported-runtime adapter qualification, original
6.12.48 artifact/provenance admission, cache-root durability and real old-boot
qualification remain explicit gates until corresponding owner evidence is
accepted. Generic fixture-based work proceeds independently where stated; no
supported fallback or historical admission is inferred from that progress.
Architect0 has edited this design only, with no application edits/index/commits.

The lead allocates executing packages and accepts their results. Final independent
reviewer0 review follows all intended source/docs commits and quick checks,
before long integration tests; planning alone does not trigger earlier review.
Repository-default integration and deployment remain separately unauthorized.
The session stays open. Stable session page:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-05-kernel-build-toolchains/
