# Kernel build-tool profiles: design and implementation brief

Status: final design recommendation, ready for lead acceptance; implementation
is not authorized. Architect0 owns this file. The lead owns plan/state, package
allocation and acceptance.

## Scope and evidence boundary

Provide a supported, generic vpsAdminOS catalogue of versioned kernel build-tool
profiles so a supported older kernel remains a viable livepatch target after the
system's nixpkgs input advances. Each kernel declares a profile. Linux 6.12.48
requires its original build tools; other kernels default to the current tools.
No old nixpkgs package set may be imported. Narrow recipes evaluated with current
`pkgs`, or exact retained immutable outputs exposed through a current-system
interface, are permitted. Kernel cache publication must include the tools, and
system closures must retain them. Retirement must cover supported boots, active
patches and recovery references.

This phase delivers a recommendation and implementation/verification plan only.
It does not edit application source, build, deploy or integrate anything. All
technical evidence comes from public repository sources: vpsAdminOS through the
canonical bare repository, and the explicitly cited tagged Nix source/manual.
No peer worktrees or private diagnostics are inputs.

Public baseline: vpsfreecz/vpsadminos `staging` at
`9e45da2f118d5a41dac891c6d70abb47ba6c4eef`, verified by SSH `git ls-remote` on
2026-12-05. The advertised `master` was
`4658d40f8ca459194b578aa30b0f9bb344cd7ee2`; this design uses staging because it
contains the current kernel and numbered-livepatch interfaces. Public source
links below are pinned to the chosen baseline. No historical output identity is
assumed from a kernel version or the date of a source commit.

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
3. Distinguish the versioned recipe/profile identifier from the concrete output
   identity. `current` can be a selection default, but must resolve to recorded
   outputs; it cannot represent a frozen toolset across nixpkgs updates.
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
7. Retention follows references, then removes unreferenced profiles. Kernel age
   and current default selection cannot establish that an old profile is unused.
   A shared profile survives removal of any one referring kernel.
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

Implement a small current-pkgs resolver with two profile kinds: current tools
and admitted immutable retained tools. Use the retained-output kind for 6.12.48.
Do not begin by porting historical GCC/binutils recipes or importing historical
nixpkgs. Narrow recipes remain a permitted future profile kind, but reproducing
version numbers under a new stdenv would not establish original output identity.

Use one catalogue field, `buildToolProfile`. An omitted field normalizes to
`current`; every normalized kernel record therefore declares its selection.
The final 6.12.48 record explicitly names its admitted original profile. The
working name `original-6.12.48-v1` denotes that admission purpose, not proven
version/output data or a kernel-version conditional in code. Other kernels may
reference the same profile when justified. Unknown names fail clearly. There
is no second nested `build.recipe/profile` selection API.

Place the registry and resolver in `os/packages/kernel-build-tools/`, exposed as
`pkgs.kernelBuildTools` by `os/overlays/packages.nix`. Keep raw registry metadata
and lazy materializers separate: catalogue names/schema can be checked offline
without realizing every retained entry. Only selected/admitted retained
instances invoke materialization. A profile definition has `schema = 1`, a
versioned identifier, kind, supported build/host system, tool-root mapping and
provenance. `current` is an alias for the current recipe adapter, not an immutable
output set. Changing retained contents requires a new profile revision.

The resolver returns a typed `kernelBuildTools` value with:

- `profileId` and a concrete `instanceId` derived from the normalized profile
  schema, platform, tool outputs and compiler metadata;
- `targetCC`, `hostCC`, `bintools`, required helper outputs and their adapter
  metadata; each execution path carries real Nix dependency context;
- a small `root` package containing a manifest and symlinks to the original tool
  outputs; it depends only on tools, never on a kernel or system toplevel;
- provenance identifying evaluated current inputs or an admitted immutable
  output manifest. Compiler version strings are descriptive, not identities.

The profile covers config generation as well as compilation: wrapped/unwrapped
target and build-host compilers, binutils, setup hooks and runtime closures,
and the helpers used by the selected kernel/kpatch path. The current public
builder explicitly names perl, bc, nettools, openssl, rsync, gmp, libmpc, mpfr,
gawk, zstd, python3Minimal, zlib, pahole, bison, flex, cpio, elfutils and kmod for
the 6.12 path, in addition to stdenv tools/hooks. Kpatch embeds bash/getopt and
uses make/elfutils and installed helper/plugin files. The historical admission
must identify actual effective roots; this list is a source inventory, not a
claim that a manually selected subset reproduces a historical build.

### Kernel binding

`os/packages/linux/packages.nix` resolves the profile once and passes it through
ordinary and built-in-ZFS factories into `default.nix`, `generic.nix` and
`manual-config.nix`. The configured kernel used for builtin preparation and
paired ZFS preparation receive the same relevant target/build-host tool
bindings. Current/default mode preserves the old invocation and derivation
shape; adding passthru must not change its inputs accidentally.

The final package exposes `kernelBuildTools` and additive
`passthru.kernelBuildReference` with `schema = 1`, kernel drv/out/dev, source
pin and drv/output, configuration drv/output, build/host platforms, profile
instance and compiler/binutils/build-host drv/output identities, and builtin-ZFS
mode/identity. Derive fields from the actual final selected package, including
overrides and post-config patches. The reference describes an evaluated
configured build; mark a historical reconstruction as such, never as a recorded
deployed identity. Custom kernel packages must provide a matching validated
descriptor to use profile-aware production; no version-only reconstruction.

A retained store path is not a complete Nix compiler derivation. The narrow
adapter must supply proven wrapper/setup semantics, `targetPrefix`, compiler,
libc/bintools and platform metadata required by current stdenv/buildPackages.
Use current `pkgs` to construct that adapter and bind both target and build-host
commands; do not fabricate missing cc attributes. Qualification determines
whether the smallest `overrideCC` adapter is sufficient or explicit command
bindings are needed in existing builders. A failed adapter qualification stops
historical admission, rather than broadening into an old package-set import.

### Explicit historical target selection

Add one nullable typed input, `services.live-patches.targetReference`. `null`
retains the configured-kernel path. An explicit value supplies an admitted
immutable `kernelBuildReference` and dependency-bearing original source and
preparation inputs, configuration, kernel out/dev, Module.symvers, vmlinux,
image/notes, builtin-ZFS inputs and exact tool instance. Public target records
can live in `os/packages/linux/build-references/<target-id>.nix`, resolved by a
small companion helper; configuration consumers may supply the same typed
interface. The record is data, not a second package set or a discovery service.

The reference must cover source preparation, including ordered package-layer
patches and generated inputs, either as an admitted prepared-source output or a
complete qualified preparation recipe with immutable inputs. A raw upstream
tarball plus a compiler path cannot establish which code the historical kernel
contains. Missing original config, source preparation or target artifacts blocks
admission. Do not fetch these ad hoc from running nodes in the producer.

Resolve the single existing `configuredTarget` abstraction from either the
configured package or the explicit reference. In explicit mode, the reference
governs all of the following together: batch catalogue family/native release and
module directory, `kernelTarget`, producer execution inputs, expected manifest,
image/notes used for runtime matching, and qualification plan target. It must not
be overwritten or partly recomputed from today's `boot.kernelPackage`. Thread
the same input through `mkLivepatchContext` so flake CI/capture and system
production resolve the same target. Reject ambiguous same-version variants;
selection names the exact target ID and artifact set, not just the release.

For version one, require the explicit target's native release to equal configured
`boot.kernelVersion` and validate its own modDirVersion. This still supports
same-version source/config/tool drift after a nixpkgs or configuration upgrade.
If the intended next-boot release differs, fail evaluation clearly and require
an explicitly selected old-release configuration/producer for that campaign.
Do not silently rewrite the next-boot selection or claim cross-release live
operation. After a native new-release boot, old-target modules remain subject to
ordinary runtime refusal and require explicit reselection; no force-load or
automatic adoption is introduced.

Expose `system.build.livepatchTargetReference` for an explicitly selected target's
manifest and artifact links, rooted by the ordinary toplevel. Do not add a full
development-artifact root to unrelated default systems. Its reference to the exact
profile instance is added to the tool support union. Target artifacts and tools
have distinct roots, avoiding profile-to-kernel cycles. Merely listing a profile
in `retainedProfiles` does not select or preserve an old config/dev/vmlinux set.
Other supported recovery targets retain their existing generations or explicit
target roots; a profile root cannot substitute for them.

### Retained output materialization

Use this source-proven mechanism behind the resolver's single retained-output
adapter, after validating an admitted root path and its manifest:

```nix
retain = p: builtins.appendContext p { "${p}" = { path = true; }; };
# p is an original absolute store-root path string, not a relocated copy.
# Build pkgs.linkFarm entries with path = retain admittedRoot.path.
```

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

`mkConfiguredTarget` derives execution fields from the selected target reference;
an optional legacy toolchain argument can only assert exact equality. The
producer cross-checks source/dev/config/vmlinux/Module.symvers/compiler/binutils
and host compiler fields against that descriptor before compilation. A copied
claimed identity with changed execution fields must fail. Bind compiler/linker
and host commands through the actual supported kpatch interface, in invocation
scope; do not depend on a fallback ambient PATH, suppress version checks or add
new skipped objects to make compilation succeed.

Keep generation-1 producer normalization byte-for-byte for unchanged
absent/current/default behavior. Put new observational references in a sibling
evidence derivation so the sidecar alone does not alter the existing producer
drv/output or module identity. An explicit historical profile or other changed
tool behavior opts into producer generation 2: hash the normalized execution/tool
reference together with the existing producer preimage, retaining the existing
producerDigest → inputDigest → moduleName flow. The manifest envelope need not
change unless its structure does; do not add global null fields or rewrite old
canonical records. Qualification-only edits must preserve producer identity.

New candidates require capture and qualification. Previously released module
bytes, exact compatibility manifests and their managing generations remain
unchanged. Do not expand the existing narrow retained-artifact equivalence
exception to claim a compiler-profile change is equivalent. Importing an old
module with `livepatch-module/retained.nix` remains separate from retaining a
compiler closure. A new generation must not silently adopt a different loaded
module under the same release number.

### System support set and publication

Add `boot.kernelBuildTools.retainedProfiles`, a typed list of exact resolved
profile instances. The system support set is its union with the actual selected
kernel's profile and any explicitly selected livepatch target profile. An older
generation's `current` selection is preserved as its concrete admitted instance,
never re-resolved against today's `pkgs`. Reject
identity collisions, unsupported systems and untyped store strings; deduplicate
identical instances. Keep this effective even when livepatching is disabled.

`system.build.kernelBuildTools` contains the instance map/manifest and symlinks
to profile roots. An ordinary module adds `toplevel/kernel-build-tools` through
`system.systemBuilderCommands`. That real output reference, not passthru or
build inputs, keeps tools in every switched generation. Deployment configuration
owns the supported old-boot/active-patch/recovery union and carries it forward.
Do not install every catalogue profile on every host or recursively retain whole
old systems in their successors; retain previous managing generations separately.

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
evidence still to obtain. Profile root withdrawal is separate from kernel/source
pruning and follows the reference audit below.

## Support and retirement policy

Catalogue references preserve source definitions. A system's selected plus
explicitly retained profile set preserves actual store closures. Cache retention
preserves published immutable objects for future substitution. These are three
separate obligations; removing a catalogue entry proves none of the other two
are no longer needed.

Use the existing kernel `keepUntil` field for dated future-boot and recovery
holds. Before rolling out a switch, the deployment owner identifies the supported
boot/configuration pairs, active patch sets and managing generations, and the
recovery generations it promises to keep. It supplies their resolved profile
union in `retainedProfiles` and retains those generations themselves. There is
no automatic profile garbage collection, new support registry or indefinite-hold
field in the initial deliverable. Unknown reference coverage blocks explicit
retirement; an empty configured list is not proof of no external references.

The maintainer reviews profile/target support references weekly, alongside the
existing kernel-retention review. This is a review cadence, not a new job or
service. Actual source removal and cache-root withdrawal remain separate explicit
actions after the reference audit; unknown coverage defers removal.

Explicit profile retirement requires evidence that no remaining catalogue entry,
supported future/older boot, active patch and managing generation, or promised
recovery/qualification artifact needs the profile. Audit source selection,
deployed generation roots and cache roots separately. Remove a shared definition
only after its last reference is retired; withdraw its cache root only after the
recovery guarantee ends. Old captures cannot substitute for keeping actual
objects available. No GC or running-module operation follows automatically from
a source retirement commit.

One bounded prerequisite was found in the public retention transaction source:
`tools/kernel_retention_transaction.py:119-121` classifies livepatch documentation
other than process/template as version-owned pages, while the baseline also has
`docs/os/livepatches/security-backports.md`; navigation has the adjacent similar
assumption. The future retention package must classify this shared page/link
correctly and add a focused fixture check. This is a source-level finding, not
an executed failure reproduction, and requires no transaction redesign.

## Compatibility, migration and recovery requirements

New current-profile defaults must preserve existing current-tool behavior. A
profile-aware configuration must remain usable with older booted kernels and
with retained generations managing already loaded modules. Adding profiles must
not automatically load, replace, adopt or unload a livepatch. Existing management
refusals for unknown modules and release/lineage mismatches remain intact.

For 6.12.48, establish and publish original immutable tool closures before a
configuration claims that support. Source dates and version strings alone are
insufficient evidence. Public provenance gaps remain an explicit migration
dependency; no private diagnostics are used to fill this design.

Future deployment order is: qualify/catalogue tools and kernel inputs; publish
and verify complete cache closures; roll out configuration with automatic loading
disabled for migration qualification; verify old boot/new configuration behavior
and reversal; retain previous managing generations and recovery closures until
their references are explicitly retired. A source change does not itself require
every machine to reboot together. Any required reboot or coordinated update must
come from an observed incompatible target/ABI transition, not this catalogue.

Recovery keeps the old known-good system generation, its kernel/profile and the
generation that manages active modules. Never rebuild a missing historical
profile with current defaults during rollback. Retirement removes future source
selection only after support references are discharged; cache/GC policy must
retain the corresponding immutable closure for the promised recovery period.

## Ordered implementation packages

These are complete proposed packages, not assignments or authorization to begin.
The lead confirms capacity and allocates them after design acceptance and an
implementation request. Architect0 maintains this contract; implementers own
source, tests, technical documentation and fixes in their boundaries. All
packages use the same public baseline or a deliberately reviewed refresh.

| Order / proposed owner | Deliverable and file ownership | Dependencies, acceptance and evidence |
| --- | --- | --- |
| F / implementer0 | Small retained-output feasibility proof in `os/packages/kernel-build-tools/tests/` and its minimal adapter. Use a disposable harmless tool/wrapper closure, not historical kernel compilation. | First gate. On the supported Nix evaluator/daemon, prove ordinary pure-flake context, drv inputSrcs, original-path link-farm references, recursive substitution and prepared-local offline use; absent child/untrusted cache must fail. Report runtime versions, exact synthetic roots and results. Stop if primitive/adapter contract fails; resolve the mechanism before wider wiring. |
| P0 / implementer0 | Registry/resolver/current recipe/retained adapter in `os/packages/kernel-build-tools/`; additive overlay export; focused new `kernel-build-tools` check exported via `nix/flake/checks/default.nix`. | F passed. Lazy name enumeration, omitted/current behavior, typed metadata, unknown/unsupported/unaligned profile rejection and exact instance identity. Preserve original paths and avoid rooting audit-only derivations. Original 6.12.48 entry remains inadmissible until its data gate passes. Deliver API/check results and resolved input graph. |
| P1 / implementer1 | `os/packages/linux/{available-kernels,packages,default,generic,manual-config}.nix`, `catalog/*.nix`, new `linux/build-references/` and reference helper; `os/modules/config/kernel.nix`; `tools/kernel-entry-check.py`, its tests and workflow input paths. | P0 interface settled. Wire all kernel/config/ZFS paths and additive final-package descriptors; validate catalogue names without forcing retained outputs. Current-default equivalence against the original factory under identical inputs; explicit reference/config/platform negatives; no fake cc derivations. P1 owns the new module import, sequencing with P3. Admit 6.12.48 declaration only after original tool/target provenance is available. |
| P2 / implementer2 | `os/livepatches/lib.nix`, `os/packages/{livepatch-module,kpatch-build}/`, `os/modules/services/livepatches/default.nix`, relevant producer fixtures; `nix/flake/outputs.nix` target-context section. | P0/P1 typed interfaces. Implement `targetReference`, one selected target for catalogue/producer/manifest/image/notes/qualification, exact execution binding, v1 preservation and explicit v2 candidate identity. Reject release mismatch and same-version ambiguous/tampered references. Preserve retained artifact contracts and scope compiler changes to intended invocations. Report canonical before/after identities and real pinned-kpatch command evidence. |
| P3 / implementer3 | New `os/modules/config/kernel-build-tools.nix`; tool and target output roots; `nix/flake/{outputs,packages}.nix` closure/export sections; `.github/workflows/kernels.yml`. | P0/P1; target root consumes P2's resolved-target export. Selected plus explicit retained instance union, real ordinary toplevel links, no cycles or whole historical build closure. Joint kernel/tool publication and cache-only consumption evidence; durable support-profile/cache-root ownership contract. P2 and P3 sequence edits to outputs.nix; P3 does not change host livepatch-ci-tools. |
| P4 / implementer4 | `os/livepatches/retention.nix`, `tools/kernel_retention_transaction.py`, `tools/kernel_retention_tests/`; `docs/os/kernel-updates.md`, `docs/os/livepatches/process.md`, `docs/os/testing.md`, linked new `docs/os/kernel-build-tools.md`, README/MkDocs entry links. | Contract above suffices for shared-page prerequisite and docs drafting; resolved P0/P1/P3 metadata required for final fixtures. Preserve registry outside deletion roots, dangling-reference refusal, unchanged retained kernel/ZFS tuples, shared/last-ref preservation, explicit regular audit/removal procedure and recovery/test-retirement obligations. Fix only the bounded security-backports page/navigation classification gap. |

F is a small implementation-time feasibility gate, not evidence already obtained.
P0's current profile and synthetic retained adapter are the smallest first
reviewable deliverable. They do not establish original 6.12.48 support. P1/P2/P3
may develop their generic behavior with fixtures while historical data admission
is blocked, because their contracts are independent of guessed original paths.
Final support claims and historical declaration/publication wait for every gate
below. Do not ship a silent current-tools fallback under the historical label.

The lead sequences shared edits and short Git mutation windows. P1 owns kernel
factory/checker changes; P4 consumes its exported reference metadata rather than
editing that schema independently. P2 finishes its `outputs.nix` context section
before P3 edits that file's publication/export section. No repository claim is
needed for feature preparation; merge/deployment require separate authorization.

## Verification and admission gates

All commands below are future check entry points, not executed results. Use the
repository Nix environment and inspect the chosen derivations before realization.
Stop an unexpected local kernel build; deliberate kernel changes or an unpublished
runner output require the normal documented exception. Complete intended changes,
quick checks and independent final change review before long integration tests.
Long/uncertain operations use the existing monitoring workflow.

**G0: supported-Nix mechanism and compiler adapter.** F/P0 prove the
appendContext/linkFarm mechanism on the supported evaluator/daemon, including
`builtins.getContext`, instantiated inputSrcs and actual output requisites. Record
the tested Nix version; the tagged 2.34.9 source sample is not a runtime test.
Resolve the exact compiler-wrapper metadata/setup behavior needed by P1/P2.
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

- Same inputs plus absent/current profile preserve ordinary factory and v1
  target/producer/module/manifest identities. A sibling evidence sidecar does
  not alter the original producer drv/output; qualification-only edits preserve
  those identities too.
- Source/config/dev/vmlinux/symvers/image/notes and target/host compiler/binutils
  changes under a copied identity are rejected. Same release and compiler version
  with different outputs does not pass. Explicit v2 selection resolves its exact
  reference throughout both service and flake paths, never current config guards.
- Stable/unstable/explicit selection, both ZFS modes, builtin preparation and
  custom package overrides receive the intended bindings. Explicit old-target
  release mismatch fails with the documented reselection requirement.
- Selected target plus two retained instances deduplicates correctly; collisions,
  raw strings and moving aliases in retained entries fail. Tools survive a switch
  with livepatching disabled. No profile→kernel/system cycle or audit-derivation
  context expands the runtime closure.
- Shared-profile and last-catalogue-reference pruning retain definitions; dangling
  references fail; retained kernel/ZFS tuples stay unchanged; shared
  security-backports documentation/navigation survives. Supported transition tests
  keep their own retirement evidence requirements.

Run formatting/hooks and build the changed public docs with `make doc` as part of
the implementation package, with commands/results tied to exact source heads.

**G2: original 6.12.48 data admission.** Obtain independently publishable evidence
for the original tool roots and complete target reference, source/preparation and
configuration input graph, wrapper metadata/platform, NAR hashes/references and
original build provenance. The source catalogue, release string, date and public
GCC comment do not supply this. The effective baseline OS nixpkgs input is
`root.inputs.nixpkgs -> nixpkgs_2`, revision
`02c2b5b48355961ddce5bb2b7d5dd1a56449ed65`; that current input is not proof of the
original build. Do not guess missing historical paths or claim a reconstruction
is a recorded boot. If the required immutable artifacts/provenance cannot be
obtained, stop historical support admission and report the exact missing data;
generic infrastructure does not satisfy this gate.

**G3: publication and durable availability.** After reviewed implementation,
the existing kernel CI builds the exact `ci-toplevel-kernel-6_12_48` and selected
current-profile output, including dev/builtin-config-dev, tool and explicit target
roots. Inspect `nix-store --query --references` and `--requisites` for the realized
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

**G4: actual producer and rolling compatibility.** P2 owns capture/inspection and
P4 owns qualification planning; the lead allocates execution after their previous
packages are accepted. Capture one exact v2 6.12.48 candidate against the admitted
reference, including its vmlinux, nfsd.ko and auth_rpcgss.ko targets, and the
affected current-profile candidate. Reuse unchanged evidence only within its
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
immutable admitted tool and target references remain exact; current-profile
outputs may change deliberately. Qualify affected candidates before claiming
older-boot support. A failure stops that claim and returns to the owning package;
do not weaken guards, force transitions or relabel artifacts to obtain a pass.

## Design completion and remaining dependencies

I0–I4 are accepted public-source investigations. The lead accepted the explicit
target-reference boundary and the conservative retirement model. Names, file
ownership, dependencies, current/default compatibility, historical selection and
publication/retirement behavior are settled sufficiently for the plan. No private
source evidence was used or retained.

The investigation ran source reads and public-ref/source checks only. It ran no
Nix evaluation, compiler/build, cache probe, test, deployment or integration.
Supported-runtime adapter qualification, original 6.12.48 artifact/provenance
admission, cache-root durability and real old-boot qualification remain explicit
future gates. They prevent a support claim, not completion of this design-only
deliverable. No source branch, index operation or commit was made by architect0.

The next action is lead acceptance of this recommendation and plan. Implementation
requires a later instruction; the session remains open. Stable session page:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-05-kernel-build-toolchains/
