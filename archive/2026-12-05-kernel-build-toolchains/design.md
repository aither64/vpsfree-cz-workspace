# Per-kernel pinned nixpkgs: implementation plan

Status: **implementation authorized** by the user's “ok, proceed with
implementation” after acceptance of this plan. Lead allocates the packages below;
this document does not launch them. Architect0 edits design only. The planning
checkpoint performed no code changes, Nix evaluation/acquisition, tests or builds.
Lead fetched Git history to establish the fresh baseline below.

Fresh baseline: vpsAdminOS `origin/staging` at
`2681f3ff7f03a18070532bc50b5630d7a5b582fc`, branch
`2026-12-05-kernel-build-toolchains-pinned-nixpkgs`, worktree
`worktrees/2026-12-05-kernel-build-toolchains/vpsadminos-pinned-nixpkgs`.
It contains none of the earlier feature commits. The previous design is preserved
byte-for-byte in [retained-tools-design.md](retained-tools-design.md), solely as
historical rationale. This plan has no dependency on its raw artifacts or tools.
Lead owns allocation, plan/state, review and integration/deployment decisions;
architect0 owns this design. Old-work cleanup is separately owned by I4.

## Outcome and boundaries

Each supported kernel build selects one immutable nixpkgs source, its Linux
source/configuration/patch inputs, and its paired ZFS inputs. That package set
provides the ordinary kernel, configuration, external-module and livepatch build
tools. Updating the OS flake's nixpkgs must not silently rebuild that kernel with
a different compiler. The rest of the OS, its module system and runtime tools
continue to use the current OS nixpkgs.

Keep `boot.kernelVersion` as the kernel selector. Add
`boot.kernelBuildRevision`, a positive integer defaulting to **1**. Selecting a
revision selects the complete build definition; there is no independent compiler,
nixpkgs, or livepatch-target option. Adding revision 2 never changes revision 1 or
its default. Stable/unstable version selectors keep their existing meaning.

Use native package sets and derivations. Do not revive tool capture, profiles,
NAR identity records, retained facades, custom GCC/binutils recipes or the old
admission framework. Existing livepatch artifact inspection/capture remains part
of that product's release process; it is not toolchain capture. No kernel version
upgrade, payload change, runtime-manager rewrite, deployment or private historical
recovery is included merely by adopting this plan.

## Definition and resolution

Keep one `catalog/<version>.nix` ownership unit and its existing retention dates.
Move its build-affecting data into numbered `builds` entries. Illustrative shape
only; implementation must use verified real values, never placeholders:

```nix
{ lib }: {
  dateAdded = "YYYY-MM-DD"; # Existing date is preserved.
  builds."1" = {
    nixpkgs = { rev = "<full public commit>"; narHash = "sha256-<tree hash>"; };
    recipe = "v1";
    rev = "<Linux commit>";
    sha256 = "<Linux archive-byte hash>";
    zfs = { rev = "<ZFS commit>"; sha256 = "<existing source hash>"; };
    # Existing features, structuredExtraConfig, package/post-config patches.
  };
}
```

A small `os/packages/linux/nixpkgs.nix` helper resolves the fixed GitHub commit
with `builtins.fetchTarball` and the supplied unpacked-tree hash, then imports it
for `x86_64-linux`, with explicit configuration and overlays, empty by default.
Any required build policy identified during migration is a fixed recipe input;
the current OS overlay stack is never inherited. No channel,
NIX_PATH, host environment, `follows`, moving revision or fallback to current pkgs.
Use the pinned set's own `lib`, `stdenv`, `buildPackages`, `callPackage` and
`linuxPackagesFor` inside the build boundary. Deduplicate lazily within the
existing package constructor by the exact revision/hash/system tuple; Nix handles
source and store deduplication. No independent pin registry or flake input per
kernel is needed. A conflicting hash for the same revision is an error.

Catalogue enumeration and the existing offline entry checker remain data-only:
listing definitions or testing retention must not fetch/import any pinned set.
Only constructing a selected kernel resolves its pin. Keep hash meanings clear:
nixpkgs uses an unpacked-tree hash; Linux's existing fetchurl uses archive bytes.

Pinning nixpkgs alone does not freeze local recipe/configuration changes. Treat
the existing Linux builder/configuration helpers, kernel-side ZFS recipe and
their local patch inputs as recipe v1 after migration. Keep their build-affecting
content stable for retained v1 definitions. If a later revision needs changed
behavior, preserve v1 and add a
new ordinary recipe version with the affected files; do not duplicate every
kernel's recipe now. The entry checker protects referenced recipe files and
existing build entries against in-place changes. Shared orchestration may change
only with checks proving that retained build derivations are unchanged. Existing
kernel-specific patches must be explicit inputs of their owning build revision,
not an independently changing lookup. This is source versioning, not a new
recipe framework.

## Integration with existing interfaces

| Owner/interface | Planned change |
| --- | --- |
| `os/packages/linux/available-kernels.nix`, `catalog/*.nix` | Preserve version selectors/dates; expose complete numbered build definitions. |
| `os/packages/linux/packages.nix` and new `nixpkgs.nix` | Resolve one selected definition and construct kernel, builtins-config kernel and kernel-side ZFS through its package set. Retain the current generator interfaces where practical. |
| `os/packages/linux/{default,generic,manual-config,common-config}.nix`, `generate-config.pl`, local patches | Establish immutable recipe-v1 inputs. Pass revision-owned patches/configuration explicitly; keep native Nix compiler/dependency handling. No tool substitution layer. |
| `os/modules/config/kernel.nix` | Add revision selection; use the resolved set for `linuxPackagesFor` and external modules. Expose the selected build package set internally/read-only for consumers. Keep runtime modprobe, activation and OS module evaluation current. |
| `os/packages/zfs/default.nix` and its calls | Build built-in/external ZFS with kernel pkgs and the selected ZFS source. Build ZFS userspace with current OS pkgs from the same paired source revision; preserve its existing modes. |
| `os/modules/services/livepatches/default.nix`, `os/packages/{kpatch-build,livepatch-module}/default.nix` | Construct kpatch, the producer stdenv and target-building helpers through the kernel's package set. Derive target from the actual selected kernel. Runtime manager, service and inspection/reporting UI remain current. |
| `nix/flake/outputs.nix` livepatch context and `nix/flake/packages.nix` | Reuse that same selection path. Keep existing version-only outputs as revision-1 aliases; add revision-qualified build outputs for later revisions. |
| `os/configs/kernel-dev-qemu.nix`, local kernel/ZFS development helpers | Adapt changed catalogue access. Explicit development overrides use a declared selected build environment and remain unqualified development products. |

A small passthru/internal value can carry the actual selected package set and
build revision to consumers. It must not be a serialized tool descriptor or an
operator-configurable second pin. Consume the selected kernel's real stdenv,
config/dev/source and module dependencies, including compiler plugins, generated
headers, objtool, pahole, make and binutils where required. `PATH` precedence alone
is not proof: check the real kernel and kpatch make invocations. Any targeted
plumbing correction stays in the existing recipe/producer and gets its focused
check; do not import the previous branch's adapter implementation.

An arbitrary `boot.kernelPackage` override must not silently pair a different
kernel with catalogue tools. Preserve supported native overrides that carry the
same package-set binding; refuse unsupported livepatch/module combinations with
a concrete explanation. This does not claim that a developer override is the
qualified catalogue build.

ZFS is the main current-userspace boundary: source and module ABI remain paired,
while current userspace libraries and utilities may change. Test built-in and
external modes, initrd/module loading, import/export, mount and basic pool I/O.
Do not enable new pool features. Changes to `zfsDebug`, configuration, platform
or other existing build options are distinct configurations requiring applicable
qualification; a build-revision label does not erase them.

The existing eBPF package separately generates BTF headers, BPF objects and
skeletons, then builds a userspace loader. Route its kernel-facing compile tools
through the selected package set without moving service/runtime userspace to old
pkgs; keep the loader current. The small parameter boundary belongs in
`os/packages/ebpf-livepatch/default.nix` and its service call. Validate the
skeleton/libbpf interface rather than assuming old/new versions interoperate.
Unsupported required package APIs are compatibility blockers, not permission to
mix arbitrary current tools into the pinned build environment.

## Migration and compatibility gate

First inventory the seven baseline catalogue entries using public repository
history and their supported release documentation. Identify the source/config
recipe and nixpkgs pin for the build being preserved. The fresh baseline lock
selects `root.inputs.nixpkgs -> nixpkgs_2`, revision
`64ac961a07ffd23b52f06ae9f6e6fc84dad7906e`, tree hash
`sha256-ZFSdGT2a6iMRkmZY7tVc6Tuxuh2+udijk/COzwU+9Uo=`. That is a known
baseline input, **not proof** that it built every deployed kernel.

Migrate a proven existing build as revision 1 and retain its exact pin and
recipe. Before accepting a transparent conversion, compare actual derivation
inputs/outputs with the supported pre-conversion definition, including builtins
configuration and both ZFS modes. Isolating overlays can itself change a build:
the current OS overlay changes util-linux, which is embedded in ZFS kernel-side
paths. Any required native build policy must be explicit and versioned at the
kernel boundary, not inherited from the whole mutable OS overlay stack.

If the original pin is unknown, do not stamp today's pin onto that old identity
or fill a placeholder. Keep the old deployed generation available for boot and
managing its loaded modules. Preserving an old binary does not recover its pin.

**Accepted bootstrap policy:** for such entries, revision 1 is the first
explicitly pinned baseline, to be newly qualified. Lead selected this recommended
policy under the user's implementation approval. It freezes the known
fresh-baseline pin/recipe without claiming historical reproduction; old-boot
qualification and the transition/reboot policy remain release requirements. Once established, that
revision 1 remains immutable/default and later changes use revision 2 onward.
Do not invent a missing revision 1 just to introduce revision 2. Unknown history
does not block generic implementation or require permission for every entry.
An unavoidable requirement to reproduce an unknown historical build goes to lead
as a specific limitation, without fabricated provenance.

For every proposed pin/recipe change, acceptance is more than compilation:

1. Existing revision definitions and their kernel/config/module derivations stay
   unchanged. The new revision has deliberate new identities; no receipt or
   published livepatch artifact is relabeled.
2. Kernel configuration, generated headers, release/vermagic, symbol versions,
   relevant code and ABI, built-in ZFS and external modules are compared. A
   difference is explained and tested; neither equal version strings nor matching
   compiler labels establish compatibility.
3. The new kernel boots with current userspace and its supported modules/ZFS.
   Livepatch artifacts pass the existing complete ELF/closure checks, normal
   load/convergence/reversal and required release profiles.
4. For the supported old-boot/new-configuration path, boot the actual older
   generation, switch with `loadOnSwitch=false`, verify unchanged livepatch state
   and booted module links, then explicitly load/test/reverse the new configured
   set. Use the existing process; do not force module loads or transitions.

The livepatch target always follows the configured kernel/revision. An OS-only
update with that same definition must preserve kernel build inputs; runtime
userspace can change. If a new revision changes a module artifact, qualify it on
the intended older boot before rollout. Retain the generation that owns any
already-loaded module: a newer manager must not adopt/unload unknown identities.
Keep existing boot/switch loading defaults and failure behavior. `modDirVersion`
and public release numbering remain X.Y.Z / X.Y.Z.N; build revision is separate
configuration/CI metadata, not a new uname format or independent runtime target.

## Cache, source lifetime, CI and retirement

Extend existing kernel CI, not a separate tool pipeline. Its current matrix
covers kernel versions, links kernel dev and builtins-config dev into the cached
system, copies the closure and roots it with `push-ci-generation`. Extend the
matrix to retained `(version, buildRevision)` definitions, preserving revision-1
output aliases. Cover both advertised ZFS modes in validation. Update triggers
for package resolution, recipe/config, ZFS, module wiring and shared flake inputs;
current triggers limited to `os/packages/linux/**` would miss some changes.

Keep the selected nixpkgs source and ordinary kernel/config/dev/build-environment
inputs available through normal derivation references and CI roots. Publish the
kernel outputs **and required build inputs/source closures**, using standard Nix
closure/copy facilities and the existing signed cache/profile mechanism. A
runtime closure alone does not retain every compiler or source input. Verify the
exact required artifacts are available under normal signature/content rules and
that the selected rebuild plan can use the retained inputs. Do not claim a
revision+hash guarantees URL longevity or a full bootstrap rebuild. No new NAR
record format, custom dependency planner or tool profile is needed. Extend the
existing CI cache output's links with the selected pin source and required native
build inputs; inspect its native closure/plan before publishing it.

Extend `tools/kernel-entry-check.py` and its existing tests for pin format,
positive revision keys, required revision 1, missing/unknown fields, immutable
existing build definitions and referenced recipe/patch content. Date/selector
checks remain. Update entry-check workflow path filters with the new imports.
Catalogue checking remains offline and does not instantiate packages.

Extend `tools/kernel_retention_transaction.py`, `os/livepatches/retention.nix`
and existing transaction tests to compare **all retained revisions**, their
kernel/ZFS tuples, generated CI outputs and livepatch registrations. The fleet
feed identifies X.Y.Z (optionally its livepatch ordinal), not build revisions.
Therefore keep every revision/pin while that kernel version is retained; do not
retire an older revision merely because it is not the default. Removing the
last owning version removes its inline pin data and any now-unreferenced recipe
source, using the existing last-owner transaction rules. Shared pins/recipes stay
while another definition needs them. Preserve age/hold/default/in-use/freshness,
exact-check and fast-forward guards. This is source retirement, not authority to
remove deployed generations or cache roots still needed for rollback. Restore
retired definition and shared recipe inputs together through the existing revert
procedure. No new fleet inventory or lifecycle cleanup mechanism.

Update `docs/os/kernel-updates.md`, the relevant configured-target and dependency
sections of `docs/os/livepatches/process.md`, and the repository update-kernel
skill. Document pin acquisition/hash type, revision changes, unsupported pins,
current-userspace boundary, old-boot qualification, cache retention and rollback.
Keep the README a short pointer and preserve published release facts.

## Ordered implementation packages

These are proposed packages, not assignments. Lead selects available owners and
sequences shared files/Git windows; no implementer starts from this plan alone.

| Package / owner role | Scope and dependencies | Acceptance |
| --- | --- | --- |
| A — kernel implementation owner | Public migration inventory; catalogue shape, small pin resolver, current kernel constructor/module wiring, revision-owned recipe/config/patch inputs; entry checker/tests. Own Linux package paths, kernel.nix and checker files. | Lazy data-only catalogue, coherent native package set, revision 1 unchanged/default, invalid combinations refused; migration unknowns explicit. No fake production pin. |
| B — consumer implementation owner, after A API settles | ZFS external/builtin versus current userspace, native livepatch/kpatch callers and flake context, eBPF compile/loader boundary, development caller compatibility. Own consumer paths; coordinate outputs.nix with C. | Actual selected kernel/environment used throughout; current runtime userspace retained; existing producer/runtime refusal checks pass without a second target knob. |
| C — CI/retention implementation owner, after A/B bindings settle | Revision-qualified outputs and normal input retention, existing CI/cache/retirement transactions and tests, maintained documentation/skill changes. Own workflow/retention/test/docs paths; lead final prose. | All retained definitions covered; last-owner cleanup preserves shared inputs and old revisions; existing cache and retention safeguards remain. |
| D — qualification owner, after intended source/data commits, quick checks and independent final review | One bounded exact-input pilot, then the required kernel/mode/old-boot and livepatch matrix using existing workflows. No new feature mechanism. | Qualified migration/new revisions and cache durability, or a precise failed compatibility boundary; no automatic integration/deployment. |

A-C form one coherent conversion; do not ship a partially converted catalogue
or consumer path. Packages can use disjoint preparatory edits, but cross-cutting
contracts and shared mutations are sequenced. Keep logical commits reviewable;
fold caused fixes into their owners, preserve unrelated history, use required
hooks. No database or runtime-state migration is planned.

## Future verification and release

Checks below require the owning implementation/verification allocation.

- **Quick:** existing Python catalogue/retention tests, Nix formatting and affected
  producer/module checks; small native evaluation of stable/unstable and explicit
  revisions under current OS pkgs. Compare two current OS package-set inputs
  with the same kernel pin: kernel/config/ZFS-kernel derivations stay identical,
  while userspace may change. Check invalid/missing pins, hash conflicts,
  revision edits, unsupported overrides and last-owner retirement. Reuse existing
  test locations; add a small Linux package evaluation test, not a harness.
- **Evaluation/plan gate:** resolve only the finite chosen public pins, then run
  native eval/dry-run with IFD disabled and explicit client/store/configuration.
  No floating fallback or implicit source fetch hidden in a quick check. Give
  each initial evaluation/plan a 60-second bound; report unavailable inputs or
  old-nixpkgs/current-Nix API errors. Planned lightweight checks may not start a
  kernel/compiler. Unexpected bootstrap, compiler or libc builds stop for scope
  diagnosis; source/cache acquisition is deliberate and bounded in the execution
  brief, not a metadata-only package chain.
- **After final review:** start with the livepatch-bearing 6.12.113 definition and
  its supported old-boot path, then stable 6.12.120 and unstable 6.18.49 plus the
  remaining retained catalogue/mode coverage. Use actual selected identities;
  the pilot does not qualify every pin. Reuse unchanged passing derivations.
  Keep kernel CI's existing 480-minute job ceiling and livepatch workflow row
  limits; first pilot uses one build job/four cores, fresh 40 GiB free on each
  distinct store/scratch filesystem and 12 GiB available memory. Those are
  launch gates, not hard memory limits. Monitor uncertain-duration work; stop
  the dependent chain at a real failure and diagnose at its smallest interface.
  Independent matrix rows keep the existing workflow's failure policy.

The old nixpkgs revisions' ability to evaluate under the supported new Nix,
source availability, signed-cache coverage, old recipe API compatibility and
ZFS userspace interoperability are unverified facts, not reasons to build a
compatibility framework in advance. Missing authoritative historical pins are
the main migration limitation; the accepted bootstrap policy does not claim
transparent reproduction of those deployed builds.

Independent final review follows completion of intended source/data/docs,
commits and quick checks, before long integration. No automatic review of this
planning document is requested. Later integration into the named target and
production deployment require their separate explicit approvals. Rollback keeps
the old definition/pin, boot generation and livepatch-owning manager available;
configuration rollback does not reverse livepatch state or ZFS pool upgrades.
The session remains open.

## Package A — sufficient implementation brief

**Ready for lead allocation to implementer0.** B owner is implementer1; C owner
is implementer3. A starts from the fresh baseline above and owns the core through
checks, caused fixes and its logical commit. No old branch/cherry-pick is input.

**Files.** A owns `os/packages/linux/{available-kernels,packages,default,nixpkgs}.nix`
(the last is new), `catalog/*.nix`, `os/modules/config/kernel.nix`,
`tools/kernel-entry-check.py`, `tools/test-kernel-entry-check.py`, and a small
`tools/test-kernel-builds.nix` evaluation fixture. `generic.nix`, `manual-config.nix`
and `os/packages/zfs/default.nix` are A-owned only for necessary native plumbing;
keep existing algorithms/configuration/patch bytes. B reads these files and
reports any needed core change to A. A does not edit flake, CI, retention or
consumer files. Shared Git/index operations use lead's exclusive owner windows.

**Data contract.** `availableKernels.kernels.<version>` becomes exactly
`{ dateAdded; keepUntil?; builds; }`; selector names stay unchanged. `builds` is
nonempty, includes `"1"`, and uses canonical positive decimal keys. Each build
requires `nixpkgs = { rev; narHash; }`, `recipe = "v1"`, existing Linux `rev` and
`sha256`, and `zfs = { rev; sha256; patches?; }`. Optional existing fields are
`features`, `structuredExtraConfig`, `postConfigPatches`; add `kernelPatches` for
explicit revision-owned native kernel patch records (name/path and the existing
optional extraConfig/features). Default collections are empty. Preserve dates,
Linux/ZFS pins, configuration values, patch bytes and order in migration.
Nixpkgs rev is a full 40-hex public commit and narHash a valid SHA-256 SRI tree
hash. Reject unknown fields, wrong types, malformed revisions and conflicting
hashes for one nixpkgs commit. Keep Linux/ZFS archive-hash semantics unchanged.

**Stable APIs for A/B/C.** `packages.nix` exports `getKernelBuild selection`;
selection is `{ kernelVersion; kernelBuildRevision ? 1; }`, with a version string
as shorthand for revision 1. It returns a lazy native value:
`{ kernelVersion; revision; definition; pkgs; nixpkgsSource; }`.
`definition` is the selected build entry, `pkgs` its real imported package set,
`nixpkgsSource` the fixed fetched tree. Missing version/revision is an explicit
error, never fallback. `kernels` remains the data catalogue. Existing
`genKernelPackage` and `genZfsUserPackage` take this selection/string;
`genKernelPackageWithZfsBuiltin` adds optional `kernelBuildRevision` to its
existing argument set. `genZfsBuiltinPackage kernel` consumes the configuration
kernel's binding. Attach the same native value as `kernel.kernelBuild` through
passthru on both kernel variants; this is ordinary Nix wiring, not a serialized
record or qualification certificate.

`boot.kernelBuildRevision` is `types.ints.positive`, default 1.
`boot.kernelBuild` is internal/read-only `types.raw`, obtained from the actual
`boot.kernelPackage.kernelBuild`. Validate its version/revision against selection;
unsupported custom kernels need a clear missing-binding error. A binds standard
kernels; B adapts existing development helpers without asserting qualification.
Construct configuration/kernel/builtin ZFS with selected `pkgs.callPackage` and
external modules with selected `pkgs.linuxPackagesFor actualKernel`. ZFS userspace
uses current OS pkgs and the selected paired ZFS source. Preserve existing
postConfigPatches separation from the builtins-configuration kernel. Do not put
build revision into uname/modDirVersion or the livepatch ordinal.

Lead accepted one necessary v1 mode correction: always pass
`baseFeatures // { zfsBuiltin = true; }` for the built-in variant. The old 6.12
branch passed a module merge marker to a plain attrset API. Keep original
catalogue config/patch values unchanged; record the resulting configuration/
derivation difference and qualify actual built-in versus external modes. This
does not preserve or claim the old computed artifact identity.

**Resolver and recipe v1.** Resolve only the chosen immutable GitHub nixpkgs
commit with `builtins.fetchTarball`/the declared tree hash; import native
`x86_64-linux`, `config = { }; overlays = [ ];`. Bootstrap deliberately removes
the mutable OS overlays; any identity change remains subject to qualification.
No host environment, registry or current-pkgs fallback. Lazily share identical
revision/hash/system/recipe imports within the constructor. Enumeration/checker
imports only data and the small lib.kernel values, never this resolver.

Keep v1's existing source layout: `default.nix`, `generic.nix`,
`manual-config.nix`, `common-config.nix`, `generate-config.pl`, their local patch
files and the kernel-side ZFS recipe. No recipe-directory copy or generic
registry. `recipe = "v1"` selects this known implementation; reject other values
until a deliberate new recipe exists. `default.nix` uses the pinned package's
bridge patch plus the selected entry's explicit kernelPatches; it no longer
implicitly selects mutable per-version patches. Preserve existing private patch
ownership paths; migrate any current lookup into its build entry.

Extend the existing snapshot checker with an explicit small v1 source-file set
and referenced local patch paths, comparing Git blob content/modes. No dependency
crawler or stored hash ledger. For versions/revisions present on both sides,
reject build-field or referenced-source changes; adding a revision is allowed.
Existing date rules remain. Deleting a complete version in the existing retirement
transaction is allowed; recipe deletion is allowed only after its last owner.
Preserve last-owner and restoration behavior, not an exemption for mutating a
surviving revision. For migration only, allow a legacy base entry to become the
new shape with identical original fields under builds.1 plus its explicit
pin/recipe/patch binding. Runtime catalogue accepts only the new shape; no dual
production loader. Folding unpublished caused fixes remains normal logical
history repair, not permission to change released v1 inputs.

**Migration work within A.** One bounded inventory of the seven existing entries,
their public committed release documentation and relevant local Git history.
A commit date alone does not establish a deployed build pin. Use substantiated
public pins where available; otherwise use the exact fresh lock pin/hash already
listed above and label it a new bootstrap baseline in the migration notes.
Do not hunt private deployments/old runtime artifacts or block source work on
unknowns. Record the seven decisions concisely for C's documentation, including
any known overlay/recipe change; no provenance database or new status schema.

**Checks and limits.** Extend the existing Python snapshot tests, including
legacy-to-new migration, revision addition, attempted in-place repin/config/patch
mutation, missing revision 1, same-rev/hash conflict, malformed fields, full-version
retirement/shared-owner retention, and staged-versus-unstaged behavior. Format
owned Nix files. The small native eval fixture checks all seven selections,
revision-1 shorthand, actual stdenv/package-set/module binding, and refusal cases;
compare kernel/config/kernel-ZFS drv identities under two OS-pkgs inputs with the
same build definition. It builds nothing and is not a replacement evaluator.

Pin acquisition is a declared source-only step for at most the distinct pins
selected from these seven entries: immutable public nixpkgs trees only, at most
7 trees/2 GiB aggregate/120 seconds per tree, no package realization. Reuse an
already available exact tree; no cache sweep or fetch of Linux/ZFS archives.
After acquisition, native eval/dry-run uses explicit installed Nix/store, offline,
IFD=false, empty builders, no substitution, 60 seconds per command and 1 MiB
captured diagnostic limit. One related evaluation batch and one exact selected
kernel/config/module dry-run batch suffice. Refuse truncation, unresolved input,
unexpected compiler/libc/bootstrap scope; report expected kernel builds without
starting them. Stop the dependent batch on failure; diagnose its interface and
rerun only affected checks after correction. Any required realization, broader
network acquisition or expensive check needs subsequent lead/monitor allocation.

**Acceptance/recovery.** Deliver source/check results, chosen pins and honest
migration notes, exact base/head/owned files and native identity comparison,
remaining qualification gaps and required hooks. No kernel compilation, livepatch
execution, cache publication, deployment or retirement runs in A. Preserve old
boot generations, branch/refs and failed evidence; revert the new conversion as
a unit if rejected. B can implement against these names now in disjoint files;
C can implement data-only revision/retention logic now. Their combined eval waits
for A's real exports; no fake package set or placeholder pin fills that dependency.

Post-review R2 source-reporting clarification: `kernelBuild` names the selected
environment/definition, not the original source of an arbitrary local override.
`version.nix` uses actual `boot.kernelPackage`; compare its `.src` with only the
lazy ordinary `genKernelPackage` source for the configured version/revision.
Both must be derivations with equal drvPath and selected output identity. Report
the validated binding's Linux revision only on equality; local paths/strings or
different sources report null. This reports source commit, not kernel artifact
equivalence. No new metadata facet, realized-source read or kernel build is needed.

## Package B — sufficient consumer brief

**Ready for lead allocation to implementer1, independently of A's final checks.**
Use A's settled `boot.kernelBuild` / `kernel.kernelBuild` value. No edit to A's
catalogue, kernel module, recipe or ZFS files; send required core corrections to
I0. C alone writes `nix/flake/outputs.nix`. B owns:
`os/modules/services/{livepatches,ebpf-livepatch}/default.nix`,
`os/packages/{kpatch-build,livepatch-module,ebpf-livepatch}/default.nix`,
`os/configs/{kernel-dev,proxy-exec,tracing-tools}-qemu.nix`,
`os/lib/dev/local-kernel-package.nix` and its
existing local-dev caller where needed, plus affected existing consumer fixtures
and small `tools/test-kernel-consumers.nix`. Do not edit release payloads,
registered compatibility artifacts, runtime state protocols or C's CI files.

Use `kernelPkgs = config.boot.kernelBuild.pkgs` for kpatch construction, the
ordinary livepatch producer and its actual compiler/binutils/native helpers;
keep current `pkgs` for the manager, services, retained-artifact reader and runtime
inspection utilities. Cover both generic additive and existing scalar producer
paths: the latter closes over module-level pkgs as well as its stdenv argument,
so changing only callPackage is insufficient. Preserve kpatch source and its
six patches, ELF checks, release semantics and configured-target identity inputs.
Check actual command construction for CC/HOSTCC/LD and kpatch's internal tool
selection; correct only necessary native plumbing, without a tool wrapper layer.
Target selection always derives from actual configured kernel/config/dev/source;
no second version, pin, revision or target knob. Preserve old-boot/new-config
runtime acceptance behavior, unknown-module refusal and loading defaults.

For eBPF add one explicit `kernelBuildPkgs` package argument (service supplies
`boot.kernelBuild.pkgs`; direct caller may default from `kernel.kernelBuild.pkgs`).
Use it for BTF/header generation, BPF compilation, its libbpf headers and skeleton
generation. Keep loader stdenv/libbpf/elfutils/zlib and service tools from current
OS pkgs. Existing package result names stay `vmlinux_h`, `bpfObjs`, `loader`.
Treat skeleton/current-libbpf compatibility as a real test boundary, not a reason
to move the loader/runtime to the old set. Missing required old-package APIs are
reported, never silently replaced with current build tools.

Fresh source snapshots actually compiled in the selected catalogue environment
carry its truthful native binding and remain unqualified development overrides.
Support an exact catalogue version and selected build revision; an unmatched
Makefile version/branch fails explicitly instead of falling back or relabeling.
The existing prebuilt-stage format contains no original compiler/pin. Lead
accepted a precise overall missing-original-build-binding error for that path:
it cannot supply `boot.kernelBuild`. Newly running modules_prepare with pinned
tools does not establish the imported image's build identity. Retain the stage
helpers/files, without new flags/schema or invented provenance. A owns the core
binding error; B owns the development caller explanation. Report any concrete
larger continuity requirement before proposing a different mechanism.
ZFS mode plumbing is A's implementation: B checks consumers see the selected
paired source/kernel dependencies and current userspace; no duplicate ZFS recipe.

Send C this exact flake change intent: inside `mkLivepatchContext.planFor`, obtain
`kernelBuild = livepatchSystem.config.boot.kernelBuild` and construct kpatch from
`kernelBuild.pkgs.callPackage`; keep planning/runtime lib and actual
`mkConfiguredTarget` inputs unchanged. Existing release-named exports remain
revision-1 defaults. Nondefault build revisions are selected through the ordinary
system/module option and later qualified explicitly, never by rewriting published
payloads or adding a livepatch target option. C applies this small edit and B
checks its resulting source/consumer equality; B never writes outputs.nix.

Checks: affected existing fast producer/service/ELF tests, formatting and one
native evaluation batch on real A packages for generic and eBPF dependency
boundaries, both ZFS modes, revision propagation and unsupported overrides.
Lead accepted the inactive scalar exception: the baseline has no legacy payload
owner and patchVersion is zero, so guarded source/command-construction inspection
and an explicit unexecuted scalar gap suffice for quick acceptance. Do not add a
test-only availablePatches injection, synthetic owner or payload. A future real
scalar owner requires its actual check; this establishes no generated, compiled
or runtime scalar proof. All other native checks above remain required.
Use existing private fixtures only for refusal/runtime tests; they cannot prove
actual compiler execution or cross-version ABI. Reuse A's acquired exact pins;
no new pin/source/cache acquisition. Native commands use A's offline/IFD=false/
no-substitution/no-build policy, 60s/1MiB each. No kernel, kpatch, eBPF or compiler
realization here; record those as D qualification gaps. Stop on a required input
or scope failure and return its exact interface, without changing tests to hide it.
Deliver owned files/head/checks and C edit intent/result; preserve old generations,
artifacts and recovery evidence. Lead sequences Git windows and final acceptance.

### B current correction — target-scoped compatibility (sufficient)

**Accepted by lead; implementer1 owns this correction inside B before its logical
commit.** Extend B's paths with `os/livepatches/lib.nix`,
`os/packages/livepatch-module/tests/eval.nix`,
`os/modules/services/livepatches/tests/{default.nix,test_config.py}` as needed,
`tools/test-kernel-consumers.nix`, and relevant livepatch process documentation
under lead's final prose pass. A core/ZFS recipe and C flake files remain exclusive.
No edit to payloads, `batches/6.12.113/1/compatibility.nix`, artifact hashes, runtime
mutation code/protocol, default enable/loading policy or schemas.

B native3 correctly refused the actual manager: the published release-1 record
binds canonical `lp_612113_1_c7a5b8bcc826` and target
`configured-6-12-113-94a59bbed3e8` to retained `lp_612113_1_4e10860a4326`, with
only exact filter-object builder-pair equivalence. Native4's positive binding
and expected-refusal evidence remains valid for the pre-correction source. This
correction changes applicability, never the meaning of that old exact pair.

**API and validation order.** Keep public
`normalizeCompatibility { batch; declaration; }` strict: direct calls with any
canonical/manifest mismatch must still fail. Only `normalizeCatalog` selects
compatibility by `entry.canonical.targetId == batch.kernelTarget.id`. Before
selection, force validation of the whole declaration, including off-target
entries. Refactor the existing validator internally rather than duplicating it.
A private validation mode may defer ONLY (1) equality of the four canonical
fields to the current batch and (2) equality of reconstructed current-batch
retainedManifest to artifact.manifestSha256. Every existing envelope/field/type,
SHA/build-ID, store/NAR path/size, accepted-boot, version/ordinal/module path,
equivalence-scope and duplicate check stays active for all entries before filtering.
Use existing validId rules explicitly for canonical.targetId. Check canonical
moduleName against the existing release/ordinal/inputDigest-derived naming rule;
these syntactic properties were previously implicit in equality to the batch.
No tryEval/catch-to-empty, malformed-entry filtering or new external mode option.

After full structural validation, retain exact target matches and pass those
through the strict normalizer, with all current-batch/manifest checks enabled.
Do not export a manifest reconstructed from a different target for an omitted
entry. Off-target validation checks metadata structure/internal bindings, not
artifact content or its original batch's semantic equivalence; unchanged old
source plus the old-target positive checks preserve that separate authority.
If the real bootstrap targetId is the recorded target but another canonical
field differs, STOP and report: applicability cannot fix that case. No broader
same-target exception or widening of the release-1 equivalence scope is allowed.

**Required affected checks.** Extend existing producer/service eval fixtures in
one batch: matching old pair unchanged; genuinely different target selects zero
old variants and its own canonical module; same-target module/input/manifest
mismatches and retained-manifest mismatch still fail. Mutate OFF-target schema,
field sets/types, target/name grammar, hashes/build IDs, store/NAR/path/size,
accepted boots, equivalence/release and duplicate module/producer cases: each
must fail before filtering. Keep direct strict-normalizer wrong-target refusal.
Use an existing manager runtime test to prove an unknown loaded old identity is
reported/refused without module or marker mutation; do not teach it adoption.
The retained old manager/generation still owns those loaded artifacts.
Use the existing test_config.py interface with actual manager source and rendered
consumer JSON, private filesystem/command fixtures and the focused new method;
no new test_manager.py invocation mode or fixture realization is needed. This is
runtime refusal logic coverage, not an actual older-boot transition result.

Update only the now-affected real consumer check: force both-mode bootstrap
manager/config/monitor drv data successfully, verify new canonical target/module
identity and absence of old compatibility variants/acceptedBoots. Record new
versus recorded target IDs, not inferred equivalence. Run the two still-unrun
producer/service evals with these added cases, affected native consumer eval and
appropriate existing runtime tests; reuse passing native4 dependency and rendered
script audit evidence where inputs are unchanged. Existing bounded offline,
IFD=false/no-substitution/no-build policy and lead monitor ownership apply;
fixture evaluation is not kernel/module realization. Formatting/hooks follow B's
normal commit window. No repeated unaffected audit or first suite for confidence.

C requires no data/root/retention semantic rewrite: old declaration/source stays
owned by 6.12.113; whole-version retirement rules remain. Its selected bootstrap
CI closures no longer include an inapplicable legacy artifact, while existing
old generation/cache roots are untouched. C reruns only the previously blocked
real manager/system/qualification/retention tuple evaluations as allocated,
checking canonical-only selected runtime metadata and unchanged surviving source
ownership. Do not remove old roots or rewrite C's emitted data to bypass a failure.

Acceptance clears source evaluation, not artifact/boot qualification. Preserve old
files/records and evidence; revert the B-owned logical correction if rejected.
On any malformed declaration, same-target mismatch, unexpected runtime mutation,
input/plan/resource failure or unrelated source change, stop the dependent check
and report its exact boundary. No default disable, old loaded-artifact adoption,
new registry, compatibility publication or automatic long build follows.

Existing `mkConfiguredTarget`/`normalizeBatches`, native release outputs and
`discover.sh` -> `capture.sh` -> `verify.sh` remain the later fresh-artifact path.
Capture builds and records the new realization; it neither updates old metadata
nor publishes it. After intended A/B/C commits and quick checks, independent final
review precedes D's long qualification. Cache copy/root/signature publication and
production activation each retain separate authorization. Until actual artifact
and intended older-boot checks pass, the new baseline remains unqualified.

## Package C — sufficient CI, retention and documentation brief

**Ready for lead allocation to implementer3.** A's data/API contracts are fixed;
C can write data/retention/output enumeration before A's final checks. C alone
owns `nix/flake/{outputs,packages}.nix`, `.github/workflows/kernels.yml`,
`kernel-entry-check.yml`, `kernel-retention.yml` and their existing retention
scripts where affected, `tools/kernel-retention.py`,
`tools/kernel_retention_transaction.py`, `tools/kernel_retention_tests/`,
`os/livepatches/retention.nix`, and relevant kernel/livepatch docs/update-kernel
skill. Lead owns final reader-facing prose. No A checker/recipe or B consumer
edits; apply B's bounded outputs.nix intent above within C's sole window.

Keep `lib.kernelVersions` and revision-1 package names compatible. Add data-only
`lib.kernelBuilds`, a deterministically sorted list of
`{ kernelVersion; kernelBuildRevision; }` for every catalogue build.
Canonical cache outputs are `ci-toplevel-kernel-X_Y_Z-rN` (built-in ZFS) and
`ci-toplevel-kernel-X_Y_Z-rN-external-zfs`; old `ci-toplevel-kernel-X_Y_Z` aliases
revision 1 built-in. Construct each system with both selection options and its
explicit ZFS mode. CI enumerates the list and both modes, reusing existing jobs,
timeouts, signed cache copy and push-ci-generation. New profile names include
version/revision/mode so revisions do not overwrite each other's root names;
existing unqualified profile generations are not deleted by this change.

Extend the existing cache-toplevel module's links, not a new tool profile:
selected nixpkgs tree, real kernel/config/dev and paired ZFS source outputs,
and actual kernel/config/ZFS derivations' stdenv/native/build/module inputs.
Include selected native kpatch, its source and direct inputs when
`services.live-patches.enable` is true (the current CI default). This retains
inputs for the selected enabled configuration, without inferring capability from
`features.livepatch`, which is an identity marker, or evaluating generated config.
Include the actual stdenv alongside its compiler/binutils. Use ordinary derivation
attrs and closure references; no recursive JSON
collector, record ledger or independent compiler recipe. Evaluate the finite
root list, deduplicate native paths and inspect its standard native plan/closure.
Runtime closure alone is insufficient; report any required build input that is
not covered instead of claiming complete future bootstrap availability. Keep
rooted inputs while their kernel version remains supported. Actual copying,
root publication or proof of cache durability belongs to D/release, not C checks.

In the existing write-enabled retention preparation, after flake input acquisition
and before any full snapshot, add one source-only native eval over unique
`builds.*.nixpkgs` pairs from the exact base catalogue. Force only the existing
resolver's `.source` to strings; leave `.pkgs` unforced. Inline pins are not flake
inputs, so flake archive alone does not prepare them. Use fixed hashes, IFD=false,
no lock writes/substitutions/builders, with a 10-minute total command timeout under
the existing workflow deadline. Targets are only that finite base catalogue;
retirement's candidate is a subset and must introduce no pin. No separate cache
sweep, candidate acquisition or package build. Any source/hash/timeout failure
stops preparation before mutation; full snapshots remain offline and unchanged.
Read-only retention planning stays data-only without this pin acquisition.
This changes the future workflow, not C's local acquisition authority; reuse A's
already acquired baseline tree for current checks.

**Current development input lifetime.** The exact `64ac961…` nixpkgs source
(`qakji…` store tree) was available for accepted A evaluation 919 and later
reported absent by bounded I0/I1 filesystem reads. The cause is unknown; do not
attribute it to GC or invalidate the earlier evaluation's actual scope. B/C
source-dependent evaluation is paused until the same tree is present and rooted.
Lead allocated I0 one reacquisition under the original 120-second/2-GiB source-only
limit and a fresh monitor. Reuse the exact immutable rev/hash; then apply ordinary
`nix-store --add-root <absolute work/<slug>/pinned-nixpkgs-source-64ac> --indirect
--realise <exact fetched source path> --option substitute false` to the already
valid source, without package builds. The source path comes from that fixed fetch
result; no guessed path, alternate pin or broader store search. Report native
completion and the root's exact referent before releasing B/C evaluation.
An absent/invalid source at the rooting step stops the dependent work, rather
than triggering package realization or an automatic retry. Keep this one owned
indirect root while development requires the input. Earlier cleanup authorization
does not authorize removing it. No generic root service, system-GC change or
lifecycle action is introduced. This temporary availability proof does not
establish CI cache durability or production qualification.

I0's completed restoration report records the same `qakji…`/`64ac961…` source,
190,465,166 bytes, reused offline without network or package build. Native Nix
2.34.9 via the daemon completed the ordinary indirect root operation with exit 0,
substitution disabled and empty builders. The owned root is
`work/2026-12-05-kernel-build-toolchains/pinned-nixpkgs-source-64ac`; temporary
receipt `/tmp/kernel-package-A-source-restored.json`. B/C source-dependent
evaluation is unblocked; unchanged A proofs need no repeat. Preserve the root
until future explicit cleanup. The earlier disappearance's cause remains unknown;
this result proves present input retention, not historical reproducibility,
cache publication, boot compatibility or qualification. I0 separately reports
all seven bootstrap selections and native binding/identity checks passing; the
selected four-derivation plan was still unlaunched at that report.

Retention stays version-based because the public feed cannot distinguish build
revisions. Keep every revision of a retained version. Extend existing snapshots'
`tuples` to version -> revision -> both mode tuples, including configuration-kernel
identity, and compare all survivors. Compute expected removed CI names from the
old catalogue's revision/mode set, including revision-1 aliases. Preserve existing
fleet age/holds/defaults/in-use/freshness, exact-diff and fast-forward guards.
Retiring a version removes its catalogue and existing owned test/patch/livepatch
units; shared inputs disappear only with their last owner. Inline pins need no
new registry cleanup. Do not delete the active v1 recipe while any v1 owner exists
or change a surviving revision to make a retirement pass. Coordinate A's checker
with these normal whole-version retirement and source restoration transactions.
No automatic deletion of deployed generations, rollback cache roots or fleets.

Update workflow path filters to cover all actual imported recipe/ZFS/consumer/
flake/checker inputs. Preserve triggers/failure policy. For touched workflows,
check each imported action's latest official version once (20-second metadata
lookup bound), using the newest compatible ref or recording why the existing ref
must remain, as workspace policy requires. No unrelated CI redesign. Document actual bootstrap decisions
from I0, the root lock mapping, accepted built-in feature correction, immutable
revision updates, current userspace split, cache/input lifetime, retirement and
old-boot qualification/rollback in existing docs/skill. No historical claims or
qualification status are inferred from source migration.

Checks: existing retention CLI/transaction tests updated for multiple revisions,
shared pins, both modes, aliases and last-owner removal; existing offline catalogue
checks consume A's checker unchanged. Add affected output enumeration/selection
assertions in existing fixtures, and format owned files. Use A's exact acquired
pins and native bounded eval policy; no CI dispatch, remote feed/cache sweep,
publication, retirement transaction on the real branch or package realization.
Integration enumeration with real A/B exports waits for those files; pure data
fixtures need not wait. Report exact scope/results/head and any missing input,
including unchanged passing evidence reused. Lead owns prose acceptance/Git
windows. A-C source/data/docs and quick checks complete before independent final
review; only then does a separately allocated D run long qualification.

## Package D1 — bounded real qualification pilot

**D1 parked after local capture failure and an exact-set breach; no continuation.**
The bounded B correction and next-release conditions are recorded below. Entry
requires the intended A/B/C source/data/docs committed, all affected quick checks
passing (including B target applicability and C real retained tuples), a clean
exact head and completed independent final review. Follow any review findings
before long work. Owner prepares the exact command/input packet and lead assigns
monitor or fallback command ownership; no integration, production
deployment/activation, cache upload or lifecycle authority follows. D1 owns
execution/evidence and its explicit outlinks,
not application edits or compatibility/payload/recipe repair.

**Frozen selection.** Native x86_64-linux, `boot.kernelVersion = "6.12.113"`,
`boot.kernelBuildRevision = 1`, recipe v1, zfsDebug=false and the actual final
reviewed configuration. Known authored inputs are:

| Input | Exact source |
| --- | --- |
| Kernel nixpkgs | `64ac961a07ffd23b52f06ae9f6e6fc84dad7906e`, tree `sha256-ZFSdGT2a6iMRkmZY7tVc6Tuxuh2+udijk/COzwU+9Uo=` |
| Linux | `1dfea587406b7dd79973831d1677fb2418e5e9aa`, archive `sha256-IvyBosmZkpWxAK4Bz0sQ+RBwUQZwN+GtBxwjBY1lAdQ=` |
| ZFS | `481845fca6ae3f61ca2262c1a5693a58ae364650`, archive `sha256-/zeZH5EJYa0zaNcbMUoeHp6UnHNAMUrjgok/VgWI88A=`, existing zfs235-free-account patch |
| Kpatch | `bea635fbbeb11c5f0f5c0d4ffce34c2e9d2e8a6a`, source `sha256-bVoNNtzNGCd1+8RmxDeLPr/6g4KdYmDFuCmJYET5AIU=`, existing six patches and reviewed native tool plumbing |

Bind all local recipe/config/patch/module/producer bytes to that reviewed head.
The final exact drv/output/target IDs must come from its native evaluation; old A/B
or former retained-tools IDs are not launch inputs. Reuse unchanged passing checks
only with their exact input identity; preserve the rooted nixpkgs tree and verify
its presence, without repeating its unchanged acquisition/hash experiment.

**One finite operation sequence.**

1. Evaluate native external and built-in kernel/config/ZFS output selections and
   default built-in release producers on the final head (IFD=false, explicit
   installed Nix/client/store, 60s/1MiB per eval). Use existing getKernelBuild/
   vpsadminosSystem/package outputs, not the test fixture's runtime-varied pkgs.
   Run one cache-aware native dry-run for the exact union, with current trusted
   keys/require-sigs, at most the two already configured public caches, no fallback
   builders, 90s/8MiB plan limit. Freeze build and substitution sets separately.
   At most 32 non-fixed-output builds, only the two intended kernel modes,
   configurations, paired ZFS, kpatch, the six selected livepatch producers and
   their explicitly identified ordinary helpers. Any extra unwrapped compiler,
   libc/bootstrap, other kernel, unresolved/dynamic input, trust warning, truncated
   plan or over-budget set stops before realization; do not widen the guard.
2. Acquire only that plan's exact required cached paths and declared fixed source
   outputs, with native signature/hash enforcement. Cache-only preparation uses
   max-jobs=0; expected source fetch derivations are separately named. Bound new
   source archive input to 2 GiB and 10 minutes total, cached downloads to 8 GiB
   compressed/16 GiB unpacked and 20 minutes total. These are batch stopping
   budgets, not a claim that arbitrary Nix network requests have a cumulative
   hard byte quota. No cache sweep, alternate URL/pin, trust change or substitution
   of an equivalent rebuild. An unmet source/cache budget is a blocker. Reconcile
   actual effects and reuse already valid inputs; no full ancestry reconstruction.
3. Refresh resources immediately before heavy work: at least 40 GiB free on each
   distinct store/scratch filesystem, 12 GiB MemAvailable, no other owned heavy
   build, and the same reviewed input set. Use one job/four cores, empty builders,
   offline/no substitution for actual approved builds, one 480-minute total heavy
   phase ceiling. Run external kernel/config plus its ZFS module first as the
   control; then the actual built-in configuration/ZFS/kernel. Both are intended
   distinct products, not proof of each other's ABI. Use normal source/patch/build
   phases and root successful exact outputs under owned D1 outlinks. Stop dependent
   work at first real failure; no patch repair, retry or full-system build merely
   to obtain a kernel output. Record actual config/generated headers/release,
   symvers, ELF build evidence and external-module vermagic/signature checks.
4. Use ordinary discovery for `--kernel-version 6.12.113`, then
   `tools/livepatch/capture.sh` and `verify.sh` on the same final head. The existing
   catalogue/guest configuration selects all six contiguous releases; use that
   exact set, not a synthetic prefix or removed release. Freeze exactly six
   producer attrs and expected target IDs before capture. Their actual builds
   stay inside the same one-job/four-core/offline/no-substitution/480-minute heavy
   envelope, including scripts' inherited native child policy. Capture once,
   using invocation-local NIX_CONFIG that preserves unrelated settings and sets
   empty substituters/builders, substitute=false, fallback=false, IFD=false,
   require-sigs=true, max-jobs=1 and
   cores=4 where an existing script lacks per-call flags; no executable shim or
   system configuration change. Require owner proof that the selected native
   Nix/daemon honors that invocation policy before launching the script.
   Require full manifest/ELF/changed-object/closure checks, and reuse those exact
   producers. Do not copy to a remote cache or publish a profile. No implication
   that previously unqualified release 6 is now production-ready.
5. Run exactly ONE existing generic lifecycle row for that captured set, selected
   by `profileId = "set/vendor-lifecycle"` and the genuinely available supported
   runner class (prefer existing Intel/KVM). Take its literal rowId from the
   generated plan. Use `run-profile.sh --row-id ...` and the existing VM template;
   no reduced profile, vendor spoof, synthetic oracle or new runner. Before launch,
   inspect the native test prebuild plan: it must reuse the captured producer and
   pinned kernel identities. A distinct kernel/compiler/producer or required
   cache publication is a stop, not an automatic expansion. Existing current OS
   test closure acquisition must be explicitly listed in the owner packet within
   the same download ceilings; no implicit network/build escape via prebuild.
   One isolated qualification guest may exercise load/reverse within its allocated
   test; production/old deployed machines remain untouched. Existing row deadline
   is 360 minutes (350-minute test ceiling); guest RAM/CPU follow the existing
   template. Refresh host resources and verify the actual required runner before
   launch. Run normal verify.sh on its one result; do not aggregate it as full
   matrix/release success. Retain every unrun row as unrun.

**Accepted one-time exact-set exception.** Lead accepted the saved native plan for
head `b064abcf0387d6f23e3a52fa86f0b036871cf6b1`, bound to
`/tmp/kernel-D1-b064-1kgyadrl/assessment.json`, SHA256
`23d7f22c710200367ab32a6d2c1624a53a4d477e336a621999e187bb7f9317f3`.
Its exact identities remain in that packet's `identities.json`, `plan.json` and
`planned-derivations.stdout`: 33 non-FOD builds, the one named kpatch source FOD
above, and 29 substitution paths (native estimate 8.0 MiB download / 24.3 MiB
unpacked). The 33 comprise one built-in kernel, two configurations, two ZFS,
six producers, 18 producer text helpers, one kpatch, and three ordinary helpers
(`builder.pl`, `python3.13-env`, `installkernel`). All fit the original semantic
D1 selection. The 13 selected roots comprise 12 needing builds and the external
kernel already available according to that native plan; this is not realization
or availability proof for a later launch.

The original 32-build guard correctly stopped the package before acquisition or
realization and remains the general ceiling. Preserve that stopped result and
the terminal Python `KeyError` from the saved JSON's schema-4 wrapper/basename
keys; its offline diagnosis did not repeat the successful native plan. This
exception admits only the exact saved set, without reclassification, omission,
phase splitting, extra identities/categories or changed roots, head or trust.
Any changed set returns to the lead guard. Every source/download, resource,
time, offline and forbidden-build limit above remains unchanged; do not repeat
the native plan without a changed-input reason. Earlier resource measurements
are not fresh heavy-launch proof.

**CI hold released by lead.** Kernel-entry quick CI, final review and focused
checks passed; no quick prerequisite remains. Documentation CI failed in unchanged
OS dev-shell Python rich tests before MkDocs, not evidence of a D1 source/pin
failure. Remaining automatic CI runs are long observations under the existing
watcher and do not block heavy realization. I0 freezes the sufficient acquisition
and heavy-work packet within the admitted pilot and exact-set limits; no
self-launch, changed-root or repair authority follows. Lead assigns monitor or
fallback command ownership; parent fallback may own D1 if needed. Fresh resource
gates and all failure, budget and scope stops above remain in force, with no
lifecycle, default-branch integration, deployment or cache-publication authority.

**Capture diagnostic continuation; CI-cause hold conditionally released by lead.** A later
CI capture failed at release-1 producer `ly9…`, exit 1. Its full job exposed only
the final 25 orphan-warning/finalization lines and its artifact contained only
the plan. The exact local Nix log was unavailable; the one authoritative cache
log query returned exit 0 with zero bytes. Those interfaces do not establish the
cause. Preserve this unresolved CI failure independently of any local result;
local success neither explains it nor waives it.

After the admitted kernel/native-policy/ELF/module prerequisites pass, use the
existing capture once under lead launch ownership on the same head, six producer
attrs/IDs and budget. Retained owner inspection establishes that capture runs
`nix build --no-link --print-out-paths ".#${producer_attr}"`, inherits NIX_CONFIG
and passes stderr through without a local tail/filter. Append
`keep-build-log = true` to the already frozen invocation-local policy, preserving
all other settings and existing log-size limits. Save complete raw capture stdout
and stderr to the existing D1 evidence area, without tailing/truncation; keep the
corrected native-warning guard and existing failure/resource/deadline stops.
No shim, new log client, source edit or separate producer prebuild is needed.

On the first failure, stop later producers/capture/row work and join owned work.
Use the existing native `nix log` once for the exact failed producer or admitted
dependency named by the native error, with the selected local daemon, offline
policy and empty substituters. Save its full output and exit status separately
from capture stderr, within 60 seconds and the original total deadline. No
remote log lookup or acquisition follows. Capture's `mapfile` process substitution
does not propagate the native child exit status: record the actual capture exit
and output-cardinality refusal, not an invented child status. A successful empty
log read is missing evidence, not proof of success. Missing/truncated native logs
or an ignored retention setting stop this diagnostic route; report the precise
existing-interface limitation instead of retrying or adding instrumentation.

Reuse already completed outputs. Keep the exact-set exception, original clock,
fresh-resource gates and trust/offline rules; this is the local first capture
attempt, not a CI rerun. Actual local success requires all six existing capture
and verification checks. It does not release the unexplained CI finding or add
publication, deployment, old-boot adoption or repair authority. Lead owns the
monitor/fallback launch; this conditional release launches nothing itself.

**Older-boot boundary.** The current public release-1 declaration names the old
`4k5kg0…` kernel image, its image/notes hashes and source/nixpkgs revisions. It does
not supply a complete bootable system generation/initrd/module tree/old owning
manager. No generic lifecycle row substitutes an older boot; the existing process
requires booting that real generation, switching to the new configuration with
loadOnSwitch=false, unchanged livepatch state/booted links, then explicit qualified
load/reverse. D1 does not reconstruct historical packages or attach a new binding
to the old staged image. If an exact complete old generation is already available
through a supplied authoritative public/current-session locator, report it for a
separate bounded transition allocation; otherwise report that precise missing
input. This does not block the independent build/capture/fresh-boot pilot, but
old-boot migration qualification remains incomplete. No automatic reboot/removal
or adoption of loaded old modules is permitted.

**Outputs, effects and stops.** Owner records the reviewed head, native client/
store/policy, selected source hashes, both-mode exact kernel/config/ZFS outputs,
six producer paths, canonical plan/capture/evidence, one row result and resource/
time/exit information in existing session evidence. Use explicit ordinary owned
outlinks for external kernel/ZFS, built-in kernel and captured producers; keep
root references while later qualification needs them. Preserve the existing
source root, old generations/records/roots and failed trees. Join the command and
its builders on failure/timeout, report partial valid outputs and any uncertainty;
no automatic cleanup, new service/cgroup or daemon change. Any failed source,
patch/config/build, ELF/closure, platform/state/transition/oracle/health check stops
its dependent phase. Report unsupported facets rather than a repair campaign.

D1 success means actual two-mode build/ABI evidence, six exact built-in artifacts
and one fresh-boot lifecycle row, with its precise limits. It does not qualify
external-mode livepatch artifacts, the full vendor/targeted/aging matrix, older
boots, production publication or deployment. Those remain later D scope and need
separate execution allocation/appropriate activation approval. Source changes
required by D1 failures return to their logical owner and the applicable review
cycle; no unreviewed compatibility fix is made during verification.

### D1 failure disposition and narrow B correction brief

**Stopped evidence.** On published head
`b064abcf0387d6f23e3a52fa86f0b036871cf6b1`, local release-1 capture failed after
the original/patched make calls: kpatch found no `changed_objs` and exited 1.
I0 retained the full 86,751,477-byte producer log, SHA256
`432d0021779f079dfe16815d7819c413ad29a2c66094262602889216e214beef`.
The selected absolute GCC command reached `kpatch-cc`, whose compiler recognition
tests the whole command against basename-oriented gcc/clang patterns. Execution
still occurs, but the object-recording branch is skipped. This establishes a B
tool-interface defect, not a kernel/payload/patch-application failure. The linker
recognition has the same path-handling defect; it is a related fix surface, not
an independently demonstrated cause of this failure. Prior CI failure remains
unexplained. All producer outputs are absent; owned work is joined per I0.
Lead accepted I0's parked assessment
`/tmp/kernel-D1-b064-1kgyadrl/capture-failure-assessment.json`, SHA256
`6bc74d8023613cf49fa4a3dfc0f86561c53ca73a31772046e7e9b823b4e623a6`;
approximately 169 minutes remained on the original clock at that assessment.

**Owner and source boundary.** Proposed I1, only after lead accepts the assessment,
confirms capacity and allocates the logical B correction. Own
`os/packages/kpatch-build/default.nix`, one small package-local regression script
`os/packages/kpatch-build/test-kpatch-cc.sh`, and affected assertions in existing
`tools/test-kernel-consumers.nix`. Lead retains prose/Git windows. No edits to
kernel/Linux/ZFS/nixpkgs pins, config, payloads, published compatibility records,
capture/CI scripts or other owners' files.

In the existing preimage-guarded postPatch plumbing, classify only the basename
of `TOOLCHAINCMD` (`${TOOLCHAINCMD##*/}`) at the gcc/clang and ld/ld.lld recognition
sites. Preserve the existing regexes, branch exclusions and all arguments.
Keep `TOOLCHAINCMD` and both `exec` sites unchanged: execute the exact selected
absolute tool, with no basename execution, PATH fallback, symlink canonicalizer,
extra wrapper or tool-version widening. Fail source preparation if the expected
sites no longer match. Keep all six existing patch bytes/order and source hash;
this repairs the B absolute-tool plumbing rather than adding an upstream claim.

**Focused acceptance.** Use the package's ordinary check phase to invoke the
small shell regression script against its actual prepared `kpatch-cc`, not a
copied recognition function. With temporary object files and recording executable
stubs, exercise absolute gcc/clang and prefixed forms, ld/ld.lld and prefixed
forms, ordinary basename invocation, an unrecognized tool, an existing excluded
object and the unset-temporary-directory passthrough. Assert `changed_objs` and
original-object copying, linker module copying/vmlinux flag handling, preserved
argument boundaries/exit status, and exact execution despite a same-name PATH
decoy. These are unit-level command-boundary checks, not compiler or ELF proof.
Keep the fixture seconds-long (30-second bound), with no compiler/kernel/network
work or new test framework. Check shell syntax and affected Nix formatting/
consumer bindings; reuse unrelated passing checks. Package source preparation
and any native package realization require their own finite owner packet and
lead launch allocation; do not smuggle a build into the shell check.

**Review and identity.** Commit intended correction/tests under B's logical
ownership, preserving old published-head evidence and ordinary history-recovery
rules: retain an exact b064 backup before folding the caused fix into B under
lead's exclusive Git window. Independent affected-change review follows quick
checks and precedes any long qualification. Its code/test lane covers all four
recognition sites, unchanged exact execution, real-script fixture/check wiring
and selected native bindings; its history lane covers the revised B owner and
old/new range provenance. Reuse unchanged A/C and unaffected review/check proof.
Changed kpatch and producer derivation/output identities must be treated as new;
old logs/roots retain their original labels. Preserve
kernel/config/ZFS successes only with exact derivation, selected output and input
reuse proof; source-tree equivalence alone is insufficient. No automatic
recapture, new canonical publication, loaded-old-module adoption or deadline
reset follows the fix or review.

**Separate exact-set breach.** Capture reported 20 native build starts, including
12 derivation IDs outside the admitted 34-build set (bin/Python helper chain).
The one-time 33 non-FOD plus one FOD exception does not cover them. Matching the
six selected roots does not prove that the realized dependency set was admitted.
I0's final `/tmp/kernel-D1-b064-1kgyadrl/capture-build-set-diff.json`, SHA256
`53952702ec3df0e5746e3530f3863162575eb776f5eab65f5dde2eec9f6f0c1d`, retains
all 34 saved builds, 29 substitution paths, 20 actual starts (8 inside/12 outside)
and partial states. All 20 came from the first producer invocation, excluding a
separate helper command as the explanation. Helpers started without a separately
reported failure before the producer was reached; their current output validity
was not independently queried. Do not promote that observation to validity proof.

Whether dependencies were omitted or formerly available inputs were rebuilt
remains unestablished. The saved substitutions include bin and pyelftools paths,
and the extra starts include similarly named derivations; names alone cannot
bind their outputs or establish availability at capture. The concrete missing
evidence is an exact drv-to-output mapping linked to the acquisition receipts and
contemporaneous pre-capture availability. I0 owns this input-lifetime/plan boundary;
no new investigation is assigned here. Lead may accept the historical uncertainty
explicitly rather than require unrecoverable evidence. No fresh native plan,
graph query, disappearance/GC assertion or broader cause claim is authorized.

Before a later release, lead must accept that scope disposition and a finite
plan bound to the actual final corrected head and entry command, including its
ordinary helpers and already-valid inputs whose rebuilding would change scope.
Require exact native
planned identities and output selections, ordinary retention of approved inputs,
and a current offline plan comparison immediately before realization; absent
inputs or an additional proposed build stop, without reclassification or cap widening.
The existing operation guard must also stop on an actual native build start
outside the admitted exact identities and report effects already begun; this
detects a breach and is not proof that no unapproved work started.
That future check needs separate allocation, not an unchanged-plan repeat now.
All D1 continuation stays stopped. Keep the original deadline, successful
outputs, failed trees, roots and the unknown cause of earlier store disappearance;
expiry becomes a reported limit, never an implicit new budget.

### ZFS send/receive CI failure — bounded initial-view investigation brief

**Evidence and decision.** Original run `47575046820`, attempt 1, b064 artifact
`15965794430` is retained under `/tmp/kernel-P-CI-artifact-15965794430/`.
Only its `os-test-zfs__send-recv-6327caac/{test-runner,machine-shell}.log` members
were assessed here. The first example copied the independent s0 payload,
synced, snapshotted and passed live-file paths/sizes/SHA256/cmp. Its first
snapshot verifier returned `paths []`, expected seven files plus `nested`;
all eight examples failed at this boundary, before any send. This establishes
an initial snapshot-view failure, not stream corruption, data loss or an
unrelated-environment explanation. Static evidence is insufficient for a fix.

**Current P2 boundary.** Lead accepted exact-f824 run `47610748258`, attempt 1:
111 passing tests and only `zfs/send-recv` failing, again all eight examples at
the initial empty snapshot view before send. Artifact `15982773359` and I1's
assessment are retained under `/tmp/kernel-P2-user-status-bk1s7tjn`; no duplicate
artifact read is required. Boot-modes and opensuse device-units explicitly passed.
Reuse that actual-head boot-mode proof; do not rerun both modes locally for
confidence. This corroborates the current failure boundary, not its historical
cause. The local scope is now snapshot-only.

`tests/suite/zfs/send-recv.py:verify` enumerates with `Path.rglob("*")` before
opening files; it does not report a direct directory-read errno or establish
the snapshot mount. Empty enumeration alone cannot distinguish an inaccessible
or absent root from a genuinely empty view. `send-recv.nix` does not record
the live path's actual backing dataset or snapshot mount state. The ZFS recipe
substitutes an absolute util-linux mount/umount into `zfs_ctldir.c` for both
kernel modes, then copies configured source for built-in integration. The OS
provides current-userspace ZFS via `system.fsPackages`/systemPackages. These are
the relevant existing interfaces; the logs prove neither helper availability
nor the reason snapshot access failed. Hidden `snapdir` is not grounds to
weaken the oracle or force visibility/mounting as a speculative remedy.

**Owner/scope.** I0 prepares the snapshot-only metadata packet under lead's
current allocation; acquisition/preparation and guest execution remain separate
lead launch decisions. I1's B correction and I4's device context remain separate.
Owning test paths are
`tests/suite/zfs/send-recv.nix` and `send-recv.py`. Related read-only interfaces
are `os/packages/zfs/default.nix`, the kernel's existing built-in source wiring
and `os/modules/tasks/filesystems/zfs/default.nix`. No production/test fix is
settled, and no edits are allocated by this brief. Preserve payload manifests,
all path/symlink/size/hash/cmp assertions, atime discipline and later transfer/
block-pointer checks. No extra source pin, external-mode workaround, sleeps,
retry loop, explicit snapshot mount or reduced expected path set.

**Metadata and admission.** Allow five minutes for the fresh exact snapshot
testJson and actual runner/source-prerequisite plan only. Its root set excludes
the external-mode guest; old combined prebuild plans cannot authorize it. Use
the actual registered `all-tests` machine/kernel/initrd/toplevel/script exports;
no raw OS-config export, reconstructed module frontend or observation API is
required. Freeze the actual unchanged runner executable, source and invocation
inputs. Retain the successful f824/smqy captured-source evidence only for that
same input route: raw runtime source outPath/NAR must equal the committed input,
and existing captured Git sourcePath/revision/dirty state must describe it.
Registered testJson and runtime invocation must use those same effective source,
selection and configuration inputs; different bindings or missing proof stop.
Do not manually fill source metadata or infer equality from matching labels.
Runtime-only provider/config/release/security observations use the existing guest
evidence path before accepting the focused view result, not a new metadata API.

**Corrected metadata-first order.** The 8d45/5518 attempts are accepted parked,
with cache deadline `1796559227.5845468` expired and no cache/build/guest work.
I0's `/tmp/kernel-zfs-invalid-input-assessment-f824-v2ot63lo/assessment.json`
(reported SHA prefix `19aec927`) found 27 recipe objects and `send-recv.py`
missing before the same target was instantiated. Five other missing non-drv
paths came only from the old 5080-path `--include-outputs` availability snapshot;
their execution relevance was unproved. Preserve this failure, with no cause/GC
claim or requirement to reconstruct historical availability. A new finite packet
requires lead allocation and bounds; it does not reset old clocks.

Validate held smqy/f824, captured Git/source info, actual runner and true base
evaluation inputs first. Then perform ordinary offline/no-build instantiation
of the same existing `snapshot-root.nix`, asserting the full saved m0ia/hq23
identities and retaining them with native `nix-instantiate --add-root --indirect`.
This establishes the recipe/local-fixture closure before subsequent checks;
never use `nix-store --realise` on a `.drv` to retain it. Next use ordinary native
`--query --requisites` for current metadata/source references and current validity/
retention. `--include-outputs` may describe currently available outputs; it is
neither an exhaustive execution-prerequisite list nor a historical equality gate.
Use the exact three-root native plan and selected input/output bindings to
distinguish valid retained inputs, the 13 admitted cache targets and outputs of
the 29 admitted builds. Required local metadata/source must exist after
instantiation; future admitted outputs need not exist before their own stage.
No custom recursive planner or transitive exclusion audit is needed.

Assess the fresh exact three-root native plan before any cache copy/package
build, including roles/digests/direct selected bindings against the accepted
29 ordinary builds and 13 fetch paths. Fewer pending entries require exact current
validity accounting; no arbitrary omissions, new identities or changed bindings.
Before heavy work, cache inputs must be valid, verified and retained, with a
fresh offline plan within the remaining admitted builds. The ceiling stays at
32 ordinary builds, with no kernel/config/header/compiler/libc/bootstrap/kpatch/
producer or external ZFS
module compilation. A known module-copy aggregator may qualify only from its
inspected builder/input role, not its name or a blanket module exception. Freeze
exact build/substitution/output identities; assume no CI/cache availability.
Preparation needs lead's finite packet and original trust, resource and native
build-start guards, with ordinary input retention and an immediate offline plan
comparison before realization. Missing inputs or any unadmitted start stop and
preserve begun effects. This neither widens the cap nor restarts old allocations.

**Snapshot resource mapping, for a newly admitted packet only.** Retained
`/tmp/kernel-zfs-snapshot-plan-f824-rbxwmje2/snapshot-rendered-config.json`
contains one machine: `memory=8192` MiB, `cpus=4`, topology 4/1/1,
`sharedFileSystems={}` and `extraQemuOptions=[]`. Its retained runtime binding
reports rendered-config equality. OsVm adds the internal vmSharedDir, whose host
files live under the runner's state directory. `qemu_virtiofs_options` creates
one shared memory backend sized from `config.memory`, with hardcoded
`mem-path=/dev/shm`; no additional backend is selected here. `--state-dir`
relocates file contents, not this RAM backing. Overriding it requires guest
configuration changes and is outside this package; no alternative env is assumed.

For this exact 29-ordinary-build/13-fetch, no-compile preparation, check the known
store/output and packet state/disk filesystems against the admitted cache/NAR
caps and declared guest disks, including the 10-GiB tank disk holding the two
512-MiB fixture files inside the guest. The 40-GiB check may remain as extra margin on known
paths; the retained reading was about 195 GiB free. It is not a user limit, Nix
requirement, measured temporary peak or proof of capacity on every filesystem.
Ordinary Nix scratch allocation/error reporting is authoritative. Loaded daemon
build-dir proof and a separate scratch-filesystem threshold are not prerequisites;
stop privileged/config-provenance inquiries. A genuine allocation/resource error
stops dependent work, joins owned effects and retains diagnostics. Preserve the
exact admission, current input/trust checks, native build-start guard, finite
deadlines and log limits; do not broaden work on allocation failure.

Before guest launch require `/dev/shm` free space of at least 12 GiB
(12,884,901,888 bytes). This is the declared 8 GiB guest RAM
plus an explicit 4 GiB engineering margin, not a measured peak. Keep
MemAvailable at least 12 GiB, four guest cores, one owned heavy operation, fresh
phase-specific resource checks and no overlapping guest/build. The selected
configuration must still match; a new memory/backend/guest requirement stops.
No swap, mount/backend/global-env change, other-process cleanup or resource
overcommit is authorized. Normal debug teardown joins the owned QEMU/virtiofs
processes and releases their runtime backing; its non-destructive mode preserves
debug files/disks, without authorizing extra cleanup. Preserve the old ab097/
37ad/af04 40-GiB-SHM failure and clock exactly as parked; this revision neither
passes nor retries that packet. Lead allocates any fresh finite launch packet.
The recorded administrative-access refusal also remains evidence, but no longer
blocks ordinary admitted execution. Old failed packets and clocks are not reset.

**One future focused check.** After intended fixes are committed, affected quick
checks and independent review pass, lead may launch the existing runner's
`debug zfs/send-recv` interface, using its unchanged prebuilt entrypoint and
external state directory where the shell wrapper would write into immutable
source. Use one actual guest and execute
the owning test's existing first-example setup through its first s0 verifier
(9-to-12 ashifts, same two 512-MiB backing files and independent fixture), without
calling the whole `test_script`, sending a stream or starting another variant.
Bind the final head and actual selected stable kernel/revision/ZFS/userspace
inputs; D1's 6.12.113 outputs cannot substitute for this test's stable selection.
Use the real existing with-tank machine, not a local filesystem simulation.

Before the next launch, I0 batches all invoked guest identity/setup, REPL,
result and normal-teardown constants against actual owning source, rendered test
and recipe evidence. The security evidence path is
`/etc/vpsadminos/security-evidence.json`. Preserve actual existing interfaces;
do not discover one typo per guest run or add a raw-config frontend/adapter.

Before first snapshot-path access, save dataset mountpoint/mounted/canmount/
snapdir properties, exact snapshot existence, live-path backing mount and the
relevant `/proc/self/mountinfo` entries. Then run the unchanged live and snapshot
verifiers once, preserving their original result. On failure, take one direct
`os.scandir` of the exact snapshot root with explicit errno reporting, and one
known-file read/byte comparison; retain each status separately. Compare mountinfo
and bounded kernel diagnostics before/after this access. Inspect only the exact
embedded mount executable and its configured ZFS helper if their identities are
available from the selected prepared source; do not guess paths. Label any
post-failure access that triggers mounting; it cannot erase the original result.

Expected guest work is minutes: cap this phase at 10 minutes with the existing
60-second command limits. Freeze a finite prebuild/resource/monitor packet before
launch; no implicit kernel/compiler build, source acquisition or unreviewed
helper repair. Any needed preparation returns to lead for explicit scope.
Report either a precise errno/helper/dataset/verifier boundary or the remaining
unresolved facet. A passing initial view proves only that view, never two-hop
integrity; report and stop before the matrix. Any resulting source correction
needs its own accepted owner scope, quick checks and affected review. Retain the
original CI failure and all observations; do not claim historical cause from a
fresh success. D1 remains parked with both blockers and its original clock;
old prebuild and metadata failures/clocks also remain parked, without reset.
This brief grants no D1 continuation or guest launch.

**Callback/helper follow-up — sufficient observation brief, not allocated.**
Lead accepted the actual 194f result in
`/tmp/kernel-zfs-firstview-assessment-f824-su06xp_0/assessment.json`:
f824/smqy, built-in 6.12.120 and ZFS 2.3.5-1, live verification passed,
first s0 verification failed with no enumerated paths, then the separately
recorded scandir/open returned ELOOP. Snapshot/dataset identity was correct;
no snapshot mount or dmesg change was observed. Preserve that failure. It
proves neither the helper invocation nor stream corruption or historical cause.

The exact selected raw ZFS source is readable at
`/nix/store/gfbfdram71x5imp44590b04pc0wch182-source`, the `src` of
`/nix/store/iqgq8xag0bw01b734bh89g035hmcdfgm-zfs-builtin-2.3-vpsadminos-6.12.120.drv`.
Its only listed patch changes `dnode_sync.c`. The selected kernel recipe
`/nix/store/rr9p73s2w9hd9sslfifac16rwp3cf59c-linux-6.12.120.drv` names readable
`/nix/store/cmm7hchgbbhckfgci7zn1lrnl5fg9cyq-51d3bf4c5324ac7d915770e82bba230dcd67959d.tar.gz`.
These were filesystem/source reads, not native validity checks or realization.
No source acquisition is needed for this brief. Unavailable gdwp prepared
built-in source and the 96-byte qa4 output remain distinct from these inputs.

The owning boundary is `module/os/linux/zfs/zpl_ctldir.c:169` and
`zfs_ctldir.c:1176–1370`, then Linux `fs/namei.c:follow_automount`,
`kernel/umh.c:call_usermodehelper` and `kernel/exit.c:kernel_wait`:

- The ZFS dentry automount callback calls `zfsctl_snapshot_mount`; error zero
  returns NULL to VFS because userspace should already have attached the mount.
  Without that attachment VFS can retry until its 40-traversal limit returns
  ELOOP. Pending-mount waiters share the recorded mount result.
- ZFS invokes `call_usermodehelper(..., UMH_WAIT_PROC)` with an empty environment.
  iqg's substitution preserves argv length and `-i`; the expected executable is
  `/nix/store/kcihriicx768wp1g5mn06rnqjylidj46-util-linux-2.42.4-bin/bin/mount`.
  Exact util-linux source `sys-utils/mount.c` makes `-i` disable external mount
  helpers. Thus installed `mount.zfs` alone does not establish this path. The
  substituted literal is recipe evidence, still not compiled/runtime proof.
- UMH may return a negative setup/exec error or an encoded child status. ZFS
  tests `error & (MOUNT_BUSY << 8)` with `MOUNT_BUSY=0x80`: a nonzero result maps
  to zero for VFS retry; other nonzero results map to EISDIR. Negative errors
  such as -ENOENT also satisfy this bit test. Raw zero with no `follow_down_one`
  mount is another zero-return path. These are source-supported possibilities,
  not the observed cause. Debug-message gating means unchanged dmesg excludes
  none of them. Selected config disables STATIC_USERMODEHELPER redirection.

**One next observation.** I0 owns preparation/evidence after lead allocation
and capacity confirmation. Use the same genuine with-tank guest and first
setup/live/s0 prefix, adding only one bounded trace around the unchanged first
s0 verifier. Existing selected config rr7 enables KPROBE_EVENTS and
HAVE_FUNCTION_ARG_ACCESS_API; actual f824 `os/modules/config/runit.nix:174–178`
mounts tracefs at `/sys/kernel/tracing`. The exact kernel's
`Documentation/trace/{kprobetrace,ftrace}.rst` documents entry/return probes,
event PID filtering and private instances. Use `+0($arg1):string` for the
executable path and `$retval:s32` for the return. I0's selected-parser review
of `kernel/trace/trace_probe.c` corrected the earlier `$arg1:string` literal:
direct ARG-to-string storage is rejected with BAD_STRING/-EINVAL; zero-offset
dereference reads the C string at the argument address, not an extra pointer.
This is a static parser finding; the prior attempt retained no probe-format or
kernel error_log evidence, so do not claim a captured BAD_STRING diagnostic.
No external tracing package, BPF program or kernel build is needed.

Before touching the snapshot path, confirm the existing guest tracefs interface
and register only a uniquely named entry/return event pair for
`call_usermodehelper`. Record executable path, wait mode and signed raw return;
associate entry/return with the verifier PID. Use one private instance, enable
only these events, and filter to the shell PID that execs the unchanged Python
verifier. Check the accepted event formats before enabling. Keep a small finite
buffer (at most 256 KiB per each of four CPUs) and at most 2 MiB raw trace output;
disable recording immediately after the verifier. Save the original verifier
status, paired trace records, missed-probe/overrun accounting and existing
before/after mountinfo. No extra snapshot-path access is needed in this follow-up.
Absent tracefs/symbol, denied registration, malformed/missing strings, unmatched
events, missed returns or overwritten/truncated output are explicit observation
gaps; stop without mounting tracefs, changing security settings or substituting
another tracer. Do not clear global events/buffers. Remove only this packet's
events/instance after disabling them, and use normal guest teardown.

Acceptance is a complete first-access trace distinguishing negative UMH failure,
positive child status (including the busy bit), zero without an attached mount,
or no observed helper call. The last case alone does not prove which earlier
callback path ran. A negative result does not by itself identify a missing
executable versus interpreter or another launch failure. A passing instrumented
view cannot explain or erase 194f or CI. Return the exact boundary to lead/I0
before any fix; no product edit is justified yet. Existing 10-minute guest and
60-second command limits, 8-GiB/four-core resource mapping, current source/runtime
equality, trust, at-most-32 ordinary/no-compile admission and native start guard
remain unchanged. No retry, warmup, manual snapshot mount, sends or matrix;
old D1/expired packets remain parked. Any later source proposal belongs to the
owning ZFS recipe/source package and needs its own accepted scope, quick checks
and affected independent review before qualification.

**Current persistent-debug clarification (I0's selected-source assessment).**
The latest first-command EINVAL occurred before the probe-definition write:
selected CPython 3.13.18 `Modules/_io/fileio.c:499–505` seeks to end when opening
in append mode and suppresses only ESPIPE; selected `kprobe_events_ops.llseek`
uses `seq_lseek`, which rejects SEEK_END with EINVAL. Empty kernel `error_log`
is therefore expected and does not establish an unprobeable UMH symbol. This
transport failure is separate from the independently invalid bare
`$arg1:string`; retain `+0($arg1):string`. Use the ordinary non-seeking append
interface, shell `printf >> kprobe_events` or `os.open` with
`O_WRONLY|O_APPEND|O_CLOEXEC` followed by `os.write`, under I0's assigned execution.
I0 also reports the exact selected bzImage contains the expected kcih absolute
mount literal; actual invocation/return remains unproved. The user-directed
single persistent public debug VM supersedes repeated one-shot boots; the
earlier teardown/guest-lifetime wording is not an instruction to stop that VM.
Lead owns current command sequencing, beginning with the public argv/environment
and direct program/path check. This clarification allocates no new probe, boot,
wrapper, source fix or deadline reset; all prior failures remain retained.

**Runtime-proven cause and minimal closure correction — sufficient, awaiting
lead allocation.** In the persistent exact-f824 guest, lead reports the compiled
`/nix/store/kcihriicx768wp1g5mn06rnqjylidj46-util-linux-2.42.4-bin/bin/mount`
is absent. The retained machine-shell log contains 80 `root_umh_entry` records
and 80 matching returns with that path, `wait=2`, and `raw_ret=-2` (ENOENT):
160 records for 80 calls. The unchanged verifier performs multiple pathname
walks; the per-walk VFS ceiling explains ELOOP, not the aggregate call count.
The verifier then reported empty enumeration/ELOOP.
Together with the selected source's negative-error busy-bit handling this
establishes the missing-helper/retry cause. No sends occurred; the original
failure, intact live data/snapshot and trace remain evidence. This proves the
local failure mechanism, not the contents of the previously unavailable CI log.

The proposed I0 implementation scope is `os/modules/config/kernel.nix` plus the
affected existing fixtures `tools/test-kernel-builds.nix` and
`tools/test-kernel-consumers.nix`; no application edit is allocated yet. Add the
built-in helper to the existing system runtime-closure interface:
`system.extraDependencies = lib.optional zfsBuiltin kernelBuild.pkgs.util-linux;`.
Here `kernelBuild` is the module's existing binding from the actual
`boot.kernelPackage.kernelBuild`, not current OS `pkgs` or a separately resolved
catalogue entry. The supported built-in constructor obtains its ZFS recipe from
that same pinned set, including the exact util-linux used in the substitution.
Record a short owning comment: an embedded helper in a compressed built-in
kernel needs explicit runtime retention. This handles both mount and umount
and their transitive executable dependencies without adding either to PATH.

The system layer is sufficient: `system/activation/top-level.nix` already writes
`system.extraDependencies` into the output's `extra-dependencies` file, creating
real runtime references. External ZFS already writes its selected util-linux
into `$out/nix-support/extra-refs`; leave that path unchanged. Do not retain the
entire built-in source/dev/compiler closure or add a new option/passthru/schema.
No pin, source, recipe, kernel configuration, helper literal or kernel/module byte
change is intended. A custom constructor embedding a different helper cannot
be certified merely by a kernelBuild label; any concrete supported exception
must return to the owner rather than select ambient tools.

**Focused acceptance.** Update both small module-fixture envelopes for the
existing `system.extraDependencies` option. In the existing native checks prove
the built-in system retains exactly the helper output selected by its actual
kernel binding, including the current kcih bin path. Exercise the existing
different OS-util-linux view so an accidental `pkgs.util-linux` selection fails;
check both modes and preserve existing revision/refusal checks. Compare retained
kernel/config/built-in-source/external-ZFS derivation identities: all must remain
unchanged. The final system/test derivations may change. After intended commits,
quick checks and affected independent review, ordinary bounded preparation must
prove the corrected system output's actual closure contains that exact helper
and its dependencies. Evaluation or host availability alone is insufficient.
Refresh only the affected exact plan/retention evidence; an old admitted set
does not authorize new system outputs or downloads, and compilation still stops.

Keep the persistent VM live. After separately admitted provisioning, use it for
the unchanged live/s0 integrity verifier against the same loaded kernel, with
the exact helper executable available and UMH returning success/attaching the
snapshot. Preserve the prior failure and label this as a post-fix observation;
no manual mount, PATH substitution, sends or matrix. A helper copied into the
old guest is causal confirmation, not proof it arrived through the corrected
system closure or that a new system generation booted. Pair runtime evidence
with the final reviewed system's real closure and exact unchanged kernel/input
proof; report the actual loaded generation. This brief allocates neither a
reboot nor copying, rebuilding, activation or a new guest lifetime.

**Error handling and history.** Keep negative-errno hardening separate. It is a
real error-reporting defect, but fixing the busy-bit predicate cannot supply the
missing helper. A ZFS source change would alter kernel/module identities and
require its own supported-build revision/qualification decision, focused
negative/busy/success cases and source review. Do not mix that work into this
closure-only correction or modify an immutable recipe silently. Fold the caused
closure fix and fixtures into the existing A kernel-selection/runtime-binding
logical owner under lead's Git window; preserve old f824 evidence and history
backups. Review the changed module, focused tests and folded history before long
checks, reusing unaffected review lanes. No catalogue revision bump is needed
if the required unchanged derivation identities are proven; any difference
stops that conclusion. No deployment, integration or cache publication is implied.

## Memory-bounded preparation inside `--prebuild` — selected static-budget brief

**Scope and evidence.** This is a separate test-runner correction at inspected
head `4a38476ce07d714c0543c18ab5451b5f0a7e0ad8`, not part of the reviewed ZFS
helper-closure fix. Its implementation base is staging
`281e8cf0263119590c931325f65b04a5ac1ebe5f`, in a new clean feature worktree/branch
allocated by lead. A read-only comparison establishes byte equality between
these heads for test-runner, libosctl, osvm, runner packages/dev shell, applicable
AGENTS/hooks, preparation docs and relevant CI workflows/actions. The inspected
`nix/flake/packages.nix` difference only changes kernel-CI outputs/aliases; its
test-runner package entry is unchanged. The brief therefore applies directly to
staging without cherry-picking or depending on any 4a384 feature changes.
Lead assigns one implementer after accepting this brief.
Only the preparation pass selected by `--prebuild` changes. Ordinary discovery,
selection, test evaluation/execution, retries and VM scheduling remain unchanged.
No implementation, native evaluation, build, runner mutation or CI rerun was
performed for this design.

I1's authoritative assessment is
`/tmp/kernel-4a384-CI-OOM-assessment-m6jl_xyj/assessment.json`, SHA256
`80fb6e22e689fe89eda642b2ed61f130a4d4c3979da28917d3c78d2cf13800a7`.
Exact-head CI `47691228415/1`, test job `146221173136`, gh-runner2, exited 137
at 21:07:09.197 UTC while preparing 112 tests, before any guest results.
The matching runner cgroup reached its 96-GiB limit: killed `nix-build`
PID 621755 held about 82.90 GiB total RSS (82.725 GiB anonymous), while seven
sqfstar processes held about 10.77 GiB combined. Ruby/bash were also killed.
This establishes a runner-container memory OOM with a dominant Nix client and
concurrent builders, not physical-host OOM or one derivation needing 83 GiB.
The logs do not distinguish evaluator allocations from other client graph state
or identify the seven builders' derivations. Do not invent that attribution.

**Current path and resource contract.** `test-runner.sh` builds/execs the source
runner. `Cli::Command.run` holds the existing captured RepositorySource;
`Command#test` selects scripts through `TestScriptList`/`TestList` metadata
evaluation and applies filters, then creates the existing ResourcePool. In
`Prebuild#open`, scripts are grouped by their test identity (path, testArgs,
templateArgs); one request per identity enters one `NixCli#build_test_batch`.
That invokes `nix-build evaluate-tests.nix --argstr mode testBatch
--argstr selectedTestsJson ... --out-link ... --max-jobs J`, with the existing
source/system/test-config arguments and captured configuration environment.
The helper resolves all selected test JSONs and `writeText`/`toJSON` retains
their string contexts in one manifest derivation, requiring the whole selected
evaluation and image closure before that client can finish. Local builder job
limits do not limit this evaluation breadth. Native single-test resolution,
registered/template fallback and JSON contexts must remain unchanged.

`NixCli#local_max_jobs` reads `nix config show --json`; `auto` resolves through
the existing CPU detector. Preparation already computes
`J = min(inherited local max-jobs, floor(U / E))`, with usable startup memory
`U` from ResourcePool and existing estimate `E = --prebuild-memory-per-job-mib`
(default 8192 MiB). U bounds MemAvailable/cgroup headroom by assigned capacity
and any explicit `--max-memory-mib`, then subtracts the existing reserve
(default 8192 MiB). Existing v2 ancestor/v1 detection and explicit fallback stay;
runtime overcommit does not apply. This is a startup admission estimate, not
an RSS cap or a reservation against unrelated workloads. Do not add a resource
detector, per-derivation estimate or background monitor.

The failed run logged assigned 98304 MiB, available 97547, reserve 8192,
U=89355, E=8192, inherited max-jobs=42 and J=10. Contemporary CPU count is 42;
the incident's per-builder cores setting is unknown and remains unchanged.
`ci.yml` uses `self-hosted`, preparation enabled by default, `--jobs auto` for
native CI (one runtime job for full ZTS), and no RAM/CPU/cores setting. The
normal full-CI job/step bounds are 360/350 minutes; selected suites retain their
existing bounds. Livepatch ordinary-CI also uses `--prebuild --jobs auto`.
The workflow does not promise every runner is 96 GiB/42 CPUs. Existing docs assume
one worker job per container; this correction supplies no global reservation.

**Selected correction.** Lead selected a fixed evaluator budget of 2048 MiB per
selected configuration, with resource-derived slice width. This is more than
twice the incident's aggregate approximately 758 MiB/configuration, rounded
upward to a whole GiB. Keep builder J separate: first compute hard width
`W = floor(C / 2048)`, where C is usable MiB freshly sampled before each
instantiation. Apply only this bounded final-tail rule: if
`remaining <= floor(5 * W / 4)`, take all remaining configurations; otherwise
take W. This avoids an extra evaluation for a small final tail without
reordering or balancing earlier slices. With unchanged capacity, N=11/W=10
uses one batch of 11; N=87/W=43 uses 43 + 44; N=112/W=43 still uses
43 + 43 + 26. The incident's C=89355 MiB therefore still needs three
evaluations rather than the twelve required by fixed width J=10. The
budget is an evidence-informed conservative heuristic, not a measured maximum
for each test or protection against every heterogeneous heavy configuration.
A single heavy test or slice may still fail; no automatic retry/bisection.

Use integer division throughout. After refusing W=0, take remaining when it is
at most W; otherwise coalesce exactly when `remaining - W <= W.div(4)`, and
take W if that comparison fails. This implements the inclusive threshold
without floating point, `5 * W` or a potentially overflowing threshold sum.
W=1, 2 or 3 admits no extra item; W=4 first permits a fifth. At the maximum
25% spill, usable memory per selected configuration remains at least
1638.4 MiB (2048/1.25), over 2.16 times the observed aggregate 758 MiB, plus
the existing separate reserve. This margin is a rationale, not a memory cap.
Recompute W and the final-tail decision from the next fresh sample; do not
predict later capacity, reshuffle requests or change builder J. The unknown
memory/remote-only singleton fallback never spills.
I0 reconciles the current implementation, focused tests and preparation docs
with this rule before the package's commit window proceeds.

Reuse ResourcePool's existing effective host/cgroup/explicit memory detector
for a **preparation-only fresh sample** before every instantiate and realize.
C is current MemAvailable/cgroup headroom bounded by current assigned capacity
and explicit maximum, minus the existing reserve, with no overcommit. Preserve
the existing explicit-cap fallback when headroom cannot be detected. Do not
mutate runtime's startup/monotonic capacity state. Before realization compute
`J = min(inherited local max-jobs, floor(C / E))`, retaining the existing
`--prebuild-memory-per-job-mib` E (default 8192 MiB). The evaluator's 2048-MiB
budget is internal and independent of that build-job option. No new CLI knob,
per-derivation estimator, memory measurement or background sampler is needed.

Retain first-occurrence selection order and identity grouping, consuming
consecutive slices without cost-based reordering. Multiple selected scripts or
machines from one test stay together. For the same selection/resource samples,
boundaries are deterministic; changing headroom changes only slice boundaries,
not order or coverage. CPU/cores settings and runtime `--jobs` remain unchanged.
Do not introduce a fixed runner-specific count cap or evaluate/build pipeline.

**Rejected adaptive route.** Lead rejected GNU-time peak-RSS calibration after
the focused ownership evidence exposed a bounded-group-timeout/root-unwind
contradiction: waiting for the wrapper does not establish evaluator exit, and
unwinding roots after the timeout could release inputs while that evaluator
still runs. Meeting the stronger guarantee would require disproportionate
supervisor/root-lifecycle machinery. Retain that focused experiment as
investigation evidence and rationale, not product code or a new acceptance
framework. No GNU time dependency, metric files, measured wrapper, extended
process-group supervision, native wait4 API or new root framework is in the
selected implementation. Use the existing direct evaluator process and its
ordinary Process.wait2 status/cancellation path.

Within each slice, reuse the existing `testBatch` expression and arguments:

1. Direct `nix-instantiate --add-root <drv-root> --indirect` produces its
   single manifest derivation. Preserve inherited evaluation/cache policy and
   pass J to any builds evaluation itself legitimately requires. Do not introduce
   an IFD-policy change. Retain the actual derivation through existing GcRoot.
2. Wait for successful instantiation and process exit; resolve/validate its
   root as exactly one store `.drv`. Then ordinary
   `nix-store --realise <that-drv> --add-root <output-root> --indirect
   --max-jobs J` builds/substitutes the same manifest and referenced outputs.
   No reevaluation, manual dependency graph or reconstructed output list.
3. Retain the successful output root and validate that slice's manifest against
   exactly its requested identities. Only after realization/validation finishes
   may the next slice instantiate. The temporary drv root can then leave its
   existing scope; every successful output root remains held through runtime.

Thus the large evaluator exits before that slice's normal realization, and
the next evaluation never overlaps the prior realization. Instantiating the
entire suite first would keep the unbounded evaluation that this correction
addresses. Merely reducing max-jobs would leave the dominant whole-suite client
footprint unbounded. Sequential `nix-build` slices would bound breadth but still
retain each evaluator during its builds; the ordinary instantiate/realize split
also removes that avoidable overlap. A single unusually heavy test, IFD or graph
can still exhaust memory: fail visibly, without automatic split/retry or claims
of a hard memory guarantee.

**Edge cases and compatibility.** Known C<2048 MiB refuses instantiation in all
modes instead of forcing width one. For inherited max-jobs > 0, preserve the
unknown-memory refusal (explicit usable `--max-memory-mib` is the fallback) and
refuse C<E for local realization; never promote calculated zero to one local
job. `--jobs`, including
explicit `--jobs 1` or `auto`, remains exclusively the existing runtime scheduler
setting; do not cap preparation by it or alter Nix cores/CPU parallelism.
For inherited max-jobs=0 retain remote-only/substitution policy and max-jobs=0.
Use the resource-derived width and bounded final-tail rule when C is known;
unknown headroom is a logged singleton fallback with no spill. The known C<2048 refusal
still applies because evaluation is local even with remote-only builds.
Remote memory remains outside local sizing. Empty selection still yields the
existing empty configuration map without preparation or capacity failure.

The complete selected identity set and original selection.json stay unchanged.
Append numbered slice/stage headers, capacity/hard-width/actual-count/jobs,
identities and success or
exit/signal to the existing build.log; retain native stdout/stderr without
tailing. The existing CI `**/*.log` upload already includes it. Each slice must
have exact manifest membership, valid configurations/scripts and unchanged
JSON paths compared with single resolution. Accumulate all validated configs
and require the full identity union before yielding once to the existing
Executor. No output/test may be skipped because it is cached or shares inputs;
Nix handles reuse. Keep all manifest roots through every attempt and worker/VM
cleanup using existing GcRoot block lifetimes; do not overwrite a prior slice's
root or add a new root registry/lifecycle framework.

At 4a384, Prebuild already loads manifests and passes the full configs map as
`prepared_configs` to Executor; runtime/retries already use it without Nix.
Preserve exactly that contract. This change introduces neither new normal-path
manifest reuse nor another evaluation pass. `--no-prebuild`, `debug`, metadata
discovery/filtering, ordinary `testJson`, disk reset, runtime order/randomization,
result classification and configured attempts stay unchanged. Current CLI and
manifest schemas remain; document the separate evaluator budget and existing
build-job estimate in the preparation docs, without a new flag.
Older repositories' registered test exports and
template/configuration interfaces remain supported; old runners keep their old
behavior until updated. No workflow caller or runner service change is required.

Any instantiate/realize/manifest failure stops preparation immediately, starts
no later slice or selected VM, and preserves diagnostics. It remains an
infrastructure failure regardless of expectFailure/stop-on-failure flags.
Preserve the actual stage exit/signal in the existing error, without converting
it to a script result or changing the CLI failure convention. No automatic
retry or fallback to per-test execution; an explicit rerun uses normal valid
Nix outputs. Signal forwarding/reaping applies to the currently owned client
process group in either stage, using the existing direct-client path;
all held roots unwind only after owned work has joined. Never kill unrelated
shared-daemon work. Successful roots outlive
runtime cleanup; SIGKILL recovery continues to use the existing stale-root rule.

**Files and checks.** Current implementation owner: I0; routine
design peer architect0, original failure-evidence peer I1. Production scope is
`test-runner/lib/test-runner/{prebuild,nix_cli,resource_pool}.rb`; ResourcePool
adds only a fresh preparation sample without changing runtime capacity semantics.
Reuse GcRoot without redesign. Owning docs are `docs/os/testing.md` preparation
section and `test-runner/man/man1/test-runner.1.md`. No package/development-shell,
GNU time dependency, gem/version/native-library or CLI-option change is required.
Do not edit Executor, TestList/TestScriptList/TestConfig, the Nix test framework,
CI workflows, helper-closure fix, or runner service configuration.

Extend existing `prebuild_spec.rb`, `nix_cli_spec.rb`, `prebuild_nix_spec.rb`,
`resource_pool_spec.rb` and
the affected `cli/command_spec.rb` checks, rather than adding a harness. Cover
2048-MiB boundary/growth/shrink/remainder slices and the final-tail threshold:
just below/equal/above its integer value (W=10: remaining 11/12/13), W=1/2/3/4,
known C<2048, the 11/10, 87/43 and 112/43 examples, and unknown-memory singleton
no-spill behavior. Test fresh capacity changes between slices with exact ordered
identity union and every output root retained through runtime cleanup. Preserve
independently computed builder jobs, runtime-state isolation, duplicate scripts and
argument/template identities, exact set union, current unknown/low/remote-zero
rules, unchanged cores/runtime jobs, two sequential process stages and no
next-slice overlap. Check first/later-stage failures and cancellation, all
successful roots held through later preparation and runtime exceptions, no
Executor/fresh disk action before complete validation, missing/duplicate/unexpected
manifest IDs, and lossless exit/signal/log reporting. Exercise the existing
direct-client path with tiny owned fixtures for success, explicit nonzero
including 137, self-signalling termination, INT cancellation, TERM and HUP;
reap that direct evaluator/realizer before root release and preserve existing
cancellation behavior. Remove adaptive metric/wrapper-specific implementation
and product tests from this package; retain their evidence as the rejection
rationale. Extend the existing small
native Nix fixture to compare sliced and unsliced JSON/output identities and
contexts, then exercise instantiate/root/realize on its tiny writeText outputs;
no VM/kernel build is needed for these focused checks. Use the repository's
declared test-runner shell/RSpec route and required hooks. Run affected specs
first, then the existing runner suite once after final source changes.

Independent review follows intended commits and quick checks, before an admitted
larger preparation check. Review the prebuild-only boundary, root/signal lifetime,
complete-set behavior and history. This is its own logical test-runner change,
not a fold into A/ZFS. After review, one affected original-size preparation on a
variable-resource runner should record configured width/jobs, completed slices,
full coverage, memory outcome and unchanged subsequent test behavior through
existing logs. Reuse prior unrelated kernel/helper evidence. A passing small
fixture cannot certify the 112-test memory peak; a further OOM returns its exact
slice/stage evidence, without automatic retries or new estimators. Lead owns
that future allocation and CI disposition. Lead selected the static route;
no adaptive/fallback decision remains. This brief grants no build, rerun or deployment.

**Standalone history/integration.** The user explicitly approved integration of
only this completed and verified prebuild fix into vpsadminos staging. Keep the
kernel/ZFS pinned-nixpkgs work on its existing branch. Implement one logical
test-runner commit (including its tests and docs) on the clean
staging-based branch; fold caused repairs into that owner. No kernel catalogue,
livepatch, ZFS helper or pin changes, no imports from the feature head, and no
unrelated gem/lock refresh. Verify the entire staging-base-to-final-head file
list/history before review and integration, including no migration changes.
All focused checks and the runner suite run from
that isolated worktree. Independent review covers its exact final commit and
standalone diff after quick checks; later larger preparation validates the
staging-based runner, not a binary built from the kernel feature worktree.
The 4a384 OOM is evidence for the design, not a prerequisite feature commit.
Lead performs any fresh staging/rebase/equivalence checks, approved fast-forward
integration with required hooks/claim and remote verification under the ordinary
Git procedure after implementation/verification. Integration approval does not
authorize deployment, runner mutation or session lifecycle actions.

## Staging refresh and nonloading kernel validation — accepted bounded brief

**Scope and evidence.** Architect0 read exact feature Git objects at
`4a38476ce07d714c0543c18ab5451b5f0a7e0ad8`, old base
`2681f3ff7f03a18070532bc50b5630d7a5b582fc`, and I4's freshly fetched staging
`e5c0b2c82c4da0de069ba481c630f1f88f1a492b`. I4 owns isolated replay, source
reconciliation and targeted verification. This brief authorizes no architect
source edit, acquisition/build, host access, module operation or deployment.
The user intends to deploy themselves; old D1 remains parked. Direct settled
clarifications to I4: `bd93437c-64c1-4ca3-a101-457781b81309` and
`6cc73597-9bee-43a4-bdb9-6dcda08cb412`.

**Reconciliation, sufficient for I4.** Staging introduced 6.12.121 at `5464ed3`
under ambient `64ac`, then `0ba59ba` changed its still-unpinned construction to
the current root nixpkgs input. Migrate only this new entry to `builds."1"`,
recipe `v1`, with `3c1b4aef12b6d7161428c0a4caf721a9ebc69277` and
`sha256-OLXAYm7X3o5DT6GcQrD/RzZ5EzR1gPrAja/KVTvVoYI=` from staging's actual
`root.inputs.nixpkgs` lock. Preserve date `2026-12-06`, Linux
`06c6191d104083b0d667f12bc3b7e9df20f2c397`, its archive hash, ZFS
`481845fca6ae3f61ca2262c1a5693a58ae364650`, its hash/patch order and all existing
configuration inputs. This is a new immutable baseline, not a reconstruction
claim for historical 6.12.121 binaries. Preserve the seven existing immutable
`64ac` definitions, stable selector 6.12.121, unstable 6.18.49, staging's
6.12.113 release 7, mixed-version livepatch guidance, added CPU-view test
registration, and integrated prebuild/affinity changes. Do not restore an old
catalogue wholesale or label this a purely patch-equivalent rebase.

Affected files are the incoming `catalog/6.12.121.nix`, catalogue selector,
`tools/test-kernel-builds.nix`, `tools/test-kernel-consumers.nix`, applicable
parity/service fixtures and existing kernel/livepatch documentation. Core
fixtures must separate ambient package inputs from each selected pinned set;
their former all-pins-equal-one-source assertion is obsolete. Derive default
expectations from stable; keep explicit historical-target checks explicit.
Acceptance covers both pin cohorts' kernel/config/compiler/ZFS identities,
ambient-override isolation and pinned builtin helper closure. A positive actual
6.12.48 projection must bind revision 1/64ac to release 6.12.48.1, ordinal 1,
payload revision 2 and its real manifest/producer inputs. New 6.12.121 has no
numbered batch; do not fabricate one. Preserve exact-target registrations and
the existing matching/off-target compatibility-declaration fixtures.

Use the existing core/consumer native metadata checks, kernel-entry/retention
checks, applicable ZFS parity checks, and service/config/manager fixtures.
Manager regressions already cover static identity refusal before insertion,
wrong release, unknown loaded identities and booted-module-tree/link ownership.
Keep `test_boot_image_path_bytes_and_notes_do_not_gate_a_valid_stack`: different
boot image bytes/notes alone are deliberately not admission failure. No extra
6.12.48 `tryEval` failure is required; a missing API/input must not masquerade
as a compatibility negative. Verify registered test metadata and preservation
of staging prebuild behavior without changing normal runner semantics. Native
checks remain within I4/lead's admitted offline/local-input scope; unavailable
inputs stop, with no implied kernel/producer realization. After intended commits
and quick checks, independent affected code/test and complete-history review
remains mandatory before longer checks. Targeted verification does not waive
that rule. Preserve old-head evidence and record semantic resolutions; no
kernel-feature default integration is granted by this brief.

**Kernel's own validation: no nonloading API.** The selected 6.12.48 source is
Linux `5bbd15d9e42bca0ca4a8d102f5ea95cc71803e44`, locally available as Git objects.
That is catalogue evidence, not proof of backuper2's actual running build.
[`finit_module`](https://github.com/vpsfreecz/linux/blob/5bbd15d9e42bca0ca4a8d102f5ea95cc71803e44/kernel/module/main.c#L3225)
accepts only ignore-modversions, ignore-vermagic and compressed-file flags;
unknown bits return `EINVAL`. `init_module` has no flags argument. Neither has
a validate-only mode. The ignore flags weaken validation and are not an answer.
The loader checks ELF/architecture, signatures and policy, vermagic, configured
symbol CRCs, symbol availability and relocations, allocates/registers module
state, and then calls `do_init_module`. These stages are not exposed as one
read-only transaction.

[`klp_enable_patch`](https://github.com/vpsfreecz/linux/blob/5bbd15d9e42bca0ca4a8d102f5ea95cc71803e44/kernel/livepatch/core.c#L1077)
checks livepatch state compatibility, resolves target functions/symbol positions,
initializes patch objects, runs pre-patch callbacks, registers ftrace handlers
and starts the transition. Runtime conflicts, allocation failures, callback
refusals and task convergence cannot be certified by inspecting a `.ko`.
The branch's release-level callback additionally checks the actual predecessor
state/release and can return `ESTALE`; 6.12.48.1 expects unpatched 6.12.48 before
its transition and publishes 6.12.48.1 afterwards. A successful load still does
not establish payload semantic safety or successful operation/reversal.

[`modprobe --dry-run`](https://github.com/kmod-project/kmod/blob/master/man/modprobe.8.scd)
does not insert/delete modules or execute install/remove commands: it describes
userspace resolution, without asking the kernel to validate the module.
Loading an ostensibly disabled livepatch still inserts a module and executes
initialization; omitting enable would omit decisive livepatch checks. This
selected [kpatch initialization hook](https://github.com/dynup/kpatch/blob/bea635fbbeb11c5f0f5c0d4ffce34c2e9d2e8a6a/kmod/patch/livepatch-patch-hook.c#L579)
calls `klp_enable_patch()` during `module_init` and exposes no disabled-load
parameter. Disabling via sysfs after insertion is already a livepatch operation.
There is no supported equivalent to the requested kernel check without loading.

Read-only inspection can establish narrower facts: exact artifact hashes,
manifest/inspection/closure consistency, ELF fields and declared imports/CRCs.
Matching vermagic is insufficient; the selected kernel's
[`same_magic`](https://github.com/vpsfreecz/linux/blob/5bbd15d9e42bca0ca4a8d102f5ea95cc71803e44/kernel/module/version.c#L79)
even ignores its release component when module CRCs are present. Actual CRCs
need a trustworthy corresponding kernel/module build; symbol visibility alone
does not prove ABI, relocation or ftrace compatibility. Signer strings are not
cryptographic acceptance by the running kernel's keyrings/lockdown policy.
Build-ID is build-identity evidence, not proof of semantic compatibility; different
build-ID alone is not kernel rejection. Missing legacy boot provenance is
**unknown**, never evidence that the new pin reproduced or fixed that build.
The earlier backuper2 rejection's exact diagnostic remains unknown here; neither
the rebase nor these observations proves that incompatibility resolved.

**Current command and generation boundaries.** There is no `check` verb.
`live-patches status --json` / `list --json` are inventory, not loadability tests;
status can report an inconsistency without a collection-error exit.
`live-patches blockers 1 --json` first calls `Batch.identity`: compares expected
manifest bytes, requires successful closure evidence and additive invocation,
hashes the exact module against inspection/name and any frozen variant hashes;
accepted loaded variants additionally require owned marker/build-ID evidence.
It then observes state/boot ID and scans tasks only for an existing transition.
No transition yields no task scan, not proof of future convergence or kernel
acceptance. Identity/argument refusal exits 1, partial observation exits 2,
complete observation exits 0. `Batch.identity`, read-only stack/state checks and
booted module-tree resolution could support an optional prerequisite command,
but cannot supply the requested kernel dry run. User steering explicitly centers
kernel validation: no userspace checker implementation or expanded design is
allocated. Any future such command must label pass as prerequisites only and
report unavailable evidence as unknown/nonzero, without changing current load
policy or treating different boot bytes as automatic incompatibility.

Numbered selection uses configured `boot.kernelVersion` and actual selected
kernel `modDirVersion`, not the live `uname`. A generation configured for 6.12.121
does not acquire 6.12.48.1 because an old 6.12.48 kernel still runs. For the user's
intended 48 route, this is a **configuration example only, not applied**:

```nix
boot.kernelVersion = "6.12.48";
boot.kernelBuildRevision = 1;
services.live-patches = {
  enable = true;
  loadOnBoot = false;
  loadOnSwitch = false;
};
```

Keep the intended ZFS mode and other kernel settings; revision 1 is the new
pinned baseline, not a promise of identity with the legacy running kernel.
The command ordinal is `1`, not `6.12.48.1`. `/run/booted-system` records the
boot generation and supplies its native module tree; `/run/current-system`
selects current userspace and desired configuration. Switching generations does
not replace the running kernel. Read-only `uname -r`, `readlink -f` on these two
paths, `modinfo` on the exact artifact and `modprobe --show-modversions` are
available diagnostic interfaces, not an instruction to run them here.

At 4a384, defaults are `loadOnBoot=true`, `loadOnSwitch=false`. With enable true,
the hooks make one `live-patches load` attempt at boot or during `test`/`switch`
respectively; failures log without aborting activation. The runit service is
`sleep inf`, `onChange=ignore`: restart does not load/unload. Both options false
retain the manager/modules while keeping loading manual; disabling `enable`
does not serve that purpose. `switch-to-configuration boot` only updates the
bootloader; `dry-activate` does not activate userspace or load patches. There is
no per-invocation skip-livepatch flag in the inspected switch interface. Current
host policy is uninspected, so defaults are not evidence of its actual options.
Preserve the generation owning any loaded stack: disabling hooks or rolling
userspace back never unloads a patch, and unknown identities remain refused.

### R6: three incoming CPU-affinity catalogue consumers

**Sufficient correction brief; owner I4, logical package A.** Reviewer0 found
active flat `.rev` consumers at inspected final
`e2cdd4b6cc1fec4b9f9e426bb109d1db1b539fdd`. Limit the source correction to
`tests/suite/kernel/cpu-view/cgroups-v2.nix` and
`tests/kernel-specific/{6.12.113,6.12.120}/suite/kernel/cpu-view/short-affinity.nix`.
The existing owning API is `getKernelBuild { kernelVersion; kernelBuildRevision; }`
in `os/packages/linux/packages.nix`; its source revision is `definition.rev`.
For these data-only consumers, use the same validated catalogue lookup directly:

```nix
kernelBuildRevision = 1;
kernel = availableKernels.kernels.${kernelVersion}.builds.${toString kernelBuildRevision};
```

Keep `${kernel.rev}` interpolation in the short scripts, now referring to that
build definition. Their existing forced exact `boot.kernelVersion` remains;
bind `boot.kernelBuildRevision = lib.mkForce kernelBuildRevision` alongside it.
For cgroups-v2 use the stable/unstable selector versions with the same build-key
lookup for each `nativeAffinity.*.rev`; bind that revision in both machines'
`extraConfig` (a small new extraConfig on cgv2, extension of existing stable
extraConfig). Preserve existing unstable/stable version precedence: do not add
new forced version overrides or change foreign-capture eligibility. Revision 1
is the existing selected default, not a new pin or kernel identity. An unsupported
or mismatched foreign version/source must still fail the existing version/source
oracle; do not make expectations follow the runtime observation.

No package-set import is needed just to read a source revision, and no flat
compatibility alias or new helper/API is needed. `make-test.nix` supplies the
test function with pkgs/arguments, not evaluated raw guest boot config. Do not
reconstruct that frontend. The actual OS module already requires the kernel's
build binding to match selected version/revision. `os/modules/misc/version.nix`
reports `boot.kernelBuild.definition.rev` only when actual kernel source drv/path
matches the selected source, otherwise null. Preserve those runtime evidence
assertions and all probe/mask/integrity/livepatch behavior, including the 113
release 1–7 and 120 release 1 expectations.

**Focused acceptance.** From the corrected exact head, I4's admitted offline
metadata check must force the full rendered scripts and rendered machine kernel
paths/toplevels through the existing `tests/all-tests.nix` registrations for:

- `kernel/cpu-view/cgroups-v2` (its named cpu-view-cgroups-v2 script and both
  cgv2/unstable 6.18.49 and stable 6.12.121 machines);
- `kernel/cpu-view/short-affinity` (6.12.113, default script);
- `kernel/cpu-view/short-affinity@6.12.120` (template instance, default script).

Require each rendered expected source literal to equal its selected catalogue
build-1 revision; retain version assertions and compare the rendered machine
kernel path to the same selection's kernel. This catches lazy interpolation
failures that a derivation-name/listing check misses. Preserve all three registered
cases and their machine/release settings. Unavailable input or missing API is a
check gap, never evidence of a valid refusal. No test-JSON realization, VM,
kernel/probe build, acquisition or full-suite run is required. Fold the caused
repair into A with required hooks/quick checks, then return the changed consumer
lane and history to independent review under lead sequencing. No unrelated
rebase, livepatch checker or backuper2 action follows. Direct I4 clarification:
`e9a3e491-830a-4b13-8ead-26a6e958a20b`; architect performed source reads only.

### RSpec shared stable-metadata helper: declared lib and build-1 selection

**Sufficient brief; I4 owns correction in logical A.** Exact source inspected:
`a06e206f90cc0215c01bf6ab6e8a569930f51708`. I1's original-run assessment at
`/tmp/kernel-rebased-publication-btd4xo8u/RSpec-47856381060-attempt1/assessment.json`
is the authority for 26 failures among 434 examples, all entering
`evaluate_stable_metadata` at spec line 151. Logged first failure is unavailable
`<nixpkgs/lib>` when catalogue deep validation forces the structured DAMON
configuration. The helper's removed flat `selected.rev/sha256/zfs` accesses and
the adjacent stale wrapper-source expectation are additional source-established
defects, not separately executed CI failures. No OOM/host claim or duplicate
log investigation follows.

Edit only `test-runner/spec/test_runner/nfs_cancellation_kernel_release_spec.rb`:
inside `evaluate_stable_metadata`, derive the library path with
`File.join(ENV.fetch('TEST_RUNNER_NIXPKGS_PATH'), 'lib')`, then import its
JSON-quoted value through `builtins.toPath`. The current declared test-runner
shell already exports `${pkgs.path}` at `nix/flake/dev-shells.nix:297`, and the
RSpec driver enters that shell; neighboring native specs use the same required
environment variable. No ambient search path, global shell/workflow change,
mock lib, fallback, resolver or framework is needed. A missing declared path
remains an explicit failure.

Select `available.kernels.${available.stableKernelVersion}.builds."1"`. Keep the
dynamic stable version and the same release/source/archive/ZFS tuple fields.
This matches the existing production `tests/suite/osctl/nfs-cancellation.nix`,
which already selects stable build 1 and forces that version/revision on its
machine. In the immediate canonical-object expectation (old line 744), update
the expected lookup fragment to `.builds."1"` and assert the existing forced
build revision alongside the forced version. Preserve the non-hardcoded-source
assertions and all release, NFS, cleanup, ordering and diagnostic behavior.
No production wrapper, pin, machine identity, C or B change is required.

**Checks and disposition.** I4 runs the helper's native metadata projection
with `NIX_PATH` empty, then the existing focused spec under the current declared
test-runner environment:
`env NIX_PATH= bundle exec rspec -I test-runner/spec test-runner/spec/test_runner/nfs_cancellation_kernel_release_spec.rb`.
The helper's `Open3.capture3` may explicitly pass `{ 'NIX_PATH' => '' }` to keep
that regression condition local and permanent. Require successful real catalogue
evaluation/tuple and the focused examples; do not skip the failed examples or
replace their oracle. Existing small C-helper checks within this spec remain
part of its meaning. No VM, kernel, producer or full-suite build is allocated.
Missing source inputs may be restored only at exact existing declared pins and
hashes. Fold the caused catalogue-consumer repair into A with its truthful next
version, required hooks/quick checks and affected independent review under lead
sequencing; preserve original CI failure evidence. Direct I4 clarification:
`95a565a9-961f-4977-9e4f-3f2b1d6208e0`. Architect performed source inspection and
this design edit only; no native evaluation, CI, host or backuper2 action.

### Livepatch activation fixture: wait for initial pool import completion

**Accepted bounded brief; I4 owns one separate test-fix commit.** Inspected
canonical `0f70e2847290567198dd855986de7e4db5b8b3e9`, based on staging e5c0.
I1's original-run assessment is
`/tmp/kernel-nfs-corrected-publication-l3lhwzk_/CI-47864256441-attempt1/assessment.json`,
SHA256 `fde2fb275156da5e2c7a6485c1b9af1b21838502aa6c1a486a4ed7810d47fc7c`.
Main CI had 113 passes and sole `system/livepatch-activation` failure: both_on's
first live activation attempted pool export while initial `pool_import` held
the manipulation lock. It failed before activation/second recorder call.
Import overlapped that command; the exact osup classification/sub-operation
remains unproved. No OOM or livepatch-loader defect is established, and D did
not duplicate CI/artifact/host reads.

**Existing readiness contract.** `wait_for_osctl_pool('tank')` alone is not an
import-completion barrier. It checks state `active`, which `Pool#setup` publishes
at `osctld/lib/osctld/pool.rb:325` before `Commands::Pool::Import` finishes its
manipulation block (import.rb:90–119). The existing public
`wait_for_service('pool-tank')` calls `sv check`; the pool is a one-shot service
whose default check tests `/run/service/pool-tank/done`. Runit writes that marker
after the service body. `os/modules/tasks/filesystems/zfs/pool-service.nix`
synchronously executes pool install/import and fails on command error;
`Commands::Pool::Install` synchronously calls Import, which releases the lock
before returning. Initial daemon import-all also skips a configured pool service
until its done marker exists. Thus this service barrier covers initial import
completion in these booting fixture guests; follow it with the active-pool wait.
It does not promise exclusion of arbitrary later pool operations. Existing
`tests/suite/system/install.nix:363` uses the same service readiness interface.

**One-file correction.** In
`tests/suite/system/livepatch-activation.nix`, retain the three existing starts
and append this setup inside `before(:context)`, before any example:

```ruby
[machine, boot_off, both_on].each do |target|
  target.wait_for_service('pool-tank')
  target.wait_for_osctl_pool('tank')
end
```

Preserve all machine configurations, recorder bytes, mode/count/call assertions,
booted-system checks, service restart behavior and activation/failure semantics.
Do not add switch retries, sleeps, lock flags, import/export actions or production
changes. Keep the existing one-second observation of no automatic loader retry;
it serves a different assertion. No new readiness API or polling framework is
needed. These public waits already have normal bounded failure handling.

**History and checks.** This fixture predates the base and is untouched by A/C/B.
Per lead's explicit disposition, add one focused fourth test commit on 0f70;
preserve the three reviewed feature commits byte-for-byte, with no arbitrary
fold into the catalogue migration. Quick checks force the exact registered
test's rendered script/machine metadata, run Ruby syntax checking on that actual
script and inspect the narrow diff for the setup-only change. After intended
commit, required quick checks and affected independent review, lead may allocate
one targeted `system/livepatch-activation` run with all three original guests.
Use the ordinary finite input/cache/resource plan; no full suite, kernel or
producer campaign. Preserve the first new failure and its logs instead of
retrying activation. Successful completion must retain every original assertion,
including both_on's second load count. Persistent VM 46087 remains untouched.
No staging integration, backuper2 access/deployment/load or checker API is in
scope. Direct I4 release: `6aec83f6-8aa2-4d19-8eac-9738154ca10f`; D performed
bounded source reads and this record only, with no native evaluation/build/VM.

### Second staging refresh: retain livepatch inventory and ZFS mode contracts

**Sufficient bounded brief for I4.** Refresh the four logical commits from
old base `e5c0b2c82c4da0de069ba481c630f1f88f1a492b` / head
`975ac7d34cc0f92b4ce78e9c5929f0ccef4535cc` onto I4's once-fetched staging
`f2b3b9820d7b4d59a28d2b11a506b3ab098bba70`. Incoming commits e26e741c3,
220d51c98 and f2b3b9820 add the authored 6.12.120.1 batch, stable boot inventory
assertions and exclusion of native machines from captured-livepatch admission.
I4's range evidence is `/tmp/kernel-staging-refresh2-2mvdy6eg/`.
The incoming range changes neither flake inputs, kernel catalogue/pins nor the
runner environment. Preserve the seven older immutable build pins and the
6.12.121/3c1b cohort, all source/config definitions and four owner boundaries:
A catalogue, C retention/CI, B consumers, then the independent readiness fix.
No pin, kernel, payload or qualification-policy change is needed for this replay.

**Combined overlap semantics.** Only `tests/suite/system/install.nix` and
`tests/suite/zfs/boot-modes.nix` overlap the feature; I4 reports the latter as
the sole textual conflict. Keep both changes in the install fixture: expected
base release from `isoSystem.config.boot.kernelPackage.modDirVersion`, the
incoming `assert_stable_kernel_livepatch` helper, and A's forwarding of both
`kernelVersion` and `kernelBuildRevision` to `genZfsUserPackage`.
For boot-modes, retain the shared helper and call it with the configured base
release after pool readiness. Pass its validated `:base_release`, shell-escaped,
into the provenance shell and use that release for the module tree and modinfo.
Do not restore direct `uname == base_release`: a fully active configured stack
has a numbered effective release. The helper owns that native/stack distinction.
Keep A's mode/config evidence and both existing provider branches: builtin
requires CONFIG_ZFS=y, no loadable candidate or loaded zfs entry, and the builtin
module listing; external requires the opposite config, loaded zfs, one supported
candidate and exact configured-provider resolver equality. Preserve all payload,
snapshot/clone/rollback/send/receive integrity assertions and cleanup. No new
oracle or extra builtin modinfo assertion is required by this refresh.

**Incoming consumers and new batch.** Preserve the shared helper and its rtnl
consumer unchanged. Preserve `targetCandidate = kernelMatches &&
configuredModulesAvailable` and its fixture cases: an intentionally native
machine lacking `system.build.livePatchModules` is ineligible, while eligible
machines retain exact captured target/stack validation. Preserve every incoming
6.12.120.1 batch, qualification and documentation byte. Its discovery adds a new
configured producer/plan through existing `mkLivepatchContext`; that route must
bind the actual 6.12.120 build-1 kernel and its pinned toolchain/kpatch context,
not ambient staging nixpkgs. The source reviewed by the incoming release remains
51d3bf4c5324ac7d915770e82bba230dcd67959d. Its documentation explicitly says
authored/unqualified: discovery or successful metadata evaluation supplies no
artifact admission, runtime qualification or activation authority. Stable stays
6.12.121; do not attach the new 6.12.120 stack to stable machines.

**Focused final-head checks, owned by I4.** Use one bounded metadata/syntax batch:

- Record exact old/new four-commit range-diff and final diff; verify unchanged
  incoming files, pin/config cohorts and the readiness five-line addition. The
  resolved boot-modes behavior is a semantic reconciliation, not pure equivalence.
- Force actual registered script/machine metadata for `system/install`,
  `system/install-zfs`, `zfs/boot-modes` and `rtnl-watchdog`; run Ruby syntax on
  these rendered scripts. Inspect both ZFS machine/provider bindings and the
  combined release/mode assertions. Use declared inputs and ordinary hooks;
  no reconstructed evaluation frontend or producer realization.
- Force the existing `livepatch-regression` check derivation to exercise its
  Nix assertions, including missing-module native/foreign cases and eligible
  exact-target refusals. Inspect the new 6.12.120.1 entry in the existing
  qualification metadata and direct selected build binding; no module build,
  payload execution or qualification campaign. No new checker is needed.

Reuse prior passing evidence only for unchanged contracts, attributed to its
original head; exact Nix result reuse additionally needs retained derivation/input
identity. Do not repeat wholesale prior native suites merely for a new SHA.
Committed quickchecks precede the required affected independent review; lead
owns review acceptance and any later runtime allocation. The independent
`system/livepatch-activation` fix must retain all three starts followed by each
guest's `pool-tank` service completion and active-pool wait, with every original
assertion intact. Its previously planned single targeted runtime check remains
separate; persistent VM 46087 is untouched.

**Limits and recovery.** No source change beyond conflict reconciliation is
allocated here. Retain I4's exact old-head backup and isolated replay until lead
acceptance; do not mutate unrelated canonical files or discard evidence. No
persisted-state/API migration, staging merge or deployment follows from this
refresh. The old975 pure `getFlake` refusal on unlocked alv2 store source remains
a failed invocation, not a passed runtime plan or product failure. Reconcile the
ordinary public runner input route against the refreshed final head in the later
runtime package; do not add `--impure`, change pins or claim realization happened.
D performed source/Git reads and this design amendment only.

### Activation runtime preparation: use the public runner's selected Nix entrypoint

**Sufficient source-only clarification for I4, current head 91fc058407199c518f2b8fb79ea0a35d2b270666.**
The retained old975 failure in `/tmp/kernel-activation-runtime-i2ehmogs/` was
`nix --store daemon build --dry-run --no-link ... .#test-runner
.#tests.x86_64-linux."system/livepatch-activation"`. It exited 1 after
67.923 seconds when pure evaluation reached `getFlake` on unlocked alv2 source.
That receipt remains failed; no plan, realization or guest run resulted.
It does not establish a failure of the runner's ordinary evaluation route.

**Owning route.** `test-runner.sh` first builds the runner package and invokes
its public CLI. `Cli::Command.run` opens `RepositorySource` before selection.
That API captures Git identity, resolves/roots the actual path snapshot and
compares its bytes using a private index; the CLI then exports the returned
`source.path` and genuine `source_info`, mapping repository-relative test/host
configuration paths through `resolve_path`. The packaged runner declares
`TEST_RUNNER_NIXPKGS_PATH` and `TEST_RUNNER_NIX_SYSTEM` in
`test-runner/nix/package.nix`. Do not replace these with ambient NIX_PATH or a
manually manufactured clean revision. `os/lib/source-version.nix` honors captured
identity only when its source path matches the OS provider.

`NixCli` uses ordinary legacy `nix-instantiate`/`nix-build` with its installed
`test-runner/nix/evaluate-tests.nix`, not pure `nix build .#tests`. Preserve that
existing evaluator mode, without adding `--impure` to the failed command.
For this exact single test, public metadata selection retains its arguments;
`testBatch` resolves the same `testJson` helper path and writes a context-bearing
manifest. It therefore includes all three machines and referenced switched
systems, without forcing a different test frontend or manually selecting roots.

**Conventional preparation plan, only for a later admitted packet.** Keep the
actual current source capture/root and effective runner/configuration inputs.
Use the existing `NixCli.instantiate_test_batch` argument shape:

```text
nix-instantiate --add-root <owned-drv-root> --indirect <matching-runner-helper>
  --arg repoRoot <captured-source.path> --argstr system x86_64-linux
  --argstr mode testBatch --argstr selectedTestsJson <exact-selection-json>
  --max-jobs 0
nix-store --realise <that-exact-manifest.drv> --dry-run
```

These are command shapes, not a new CLI. Retain the packet's existing daemon,
no-builder/IFD-disabled, fallback and cache-trust settings; dry-run is cache-aware,
not an offline availability guarantee. The selection ID follows Prebuild's
existing SHA256 of JSON `[path, testArgs, templateArgs]`; retain the selected
`system/livepatch-activation` object and its actual arguments. Pass the same
optional mapped `testConfigPath`, `VPSADMINOS_CONFIG` and captured source-info
environment as the public invocation. Keep source and derivation roots alive
through assessment/preparation. Plan the runner package separately through its
ordinary `.#test-runner` package route. Do not claim a new plan succeeded until
the owner actually executes and assesses it.

**Exact interface limit.** The CLI has no plan-only option; do not invoke
`Prebuild.open` as a dry-run, since it realizes outputs and then runs its block.
`RepositorySource.open` itself calls `nix-build` on the existing small
`runCommandLocal` source-holder recipe. Fresh capture is thus not promised to be
zero-realization. If the matching holder/capture is not already retained, it is
an explicit prerequisite for the later finite packet, not permission to hide a
build or replace actual captured metadata. These existing APIs and native Nix
planning suffice; no product API, wrapper, evaluator adapter or retry is needed.

After preparation admission, the intended runtime remains the ordinary public
`test --prebuild --jobs 1 system/livepatch-activation` with the allocated external
state directory and every original assertion. Verify its effective source path,
NAR/captured identity, runner and mapped configuration against the plan; a changed
re-capture invalidates that plan. No blanket impurity, kernel/producer compile,
full suite, source change or launch is authorized by this clarification. Source
review proceeds independently. Persistent VM 46087 and the old failure remain
untouched. Direct I4 clarification: `3f0b4952-e00b-482f-bcd4-219ad65d9ee7`.

### Provenance correction: 6.12.48 build 1 is not backuper's historical build

**User-priority finding; no pin change or new execution.** The 64ac pin is the
ordinary OS input at the replacement feature's starting point. Exact baseline
`2681f3ff7f03a18070532bc50b5630d7a5b582fc` is the bot commit
`flake: nixpkgs 02c2b5b48 -> 64ac961a0` (2026-12-05). Its lock routes
`root.inputs.nixpkgs` to `nixpkgs_2`, revision
`64ac961a07ffd23b52f06ae9f6e6fc84dad7906e`, NAR hash
`sha256-ZFSdGT2a6iMRkmZY7tVc6Tuxuh2+udijk/COzwU+9Uo=`.
It was not selected from a booted backuper generation or recovered historical
compiler. A's retained commit 899a619 and current 91fc catalogue put that input
and recipe v1 into build 1, preserving the old Linux source 5bbd15d9 and ZFS
source e0156ef5. The pre-feature catalogue pinned those sources but obtained its
build tools from the then-current `pkgs`; it had no per-kernel nixpkgs record.

The initial migration section explicitly chose a newly qualified first pinned
baseline where historical provenance was unknown. That explains the code, but
an internal bootstrap decision and generic implementation approval do not prove
that the user agreed to replace the original historical-kernel objective.
The retained original design explicitly required 6.12.48's original build tools
and target artifacts and recorded them as unverified. Freezing 64ac prevents
future toolchain drift for this new definition; it does not reconstruct the
running old kernel or establish that a newly produced 6.12.48.1 will be accepted
there. The user's backuper compatibility goal remains unfulfilled by this pin.
Neither compatibility nor incompatibility is proved solely by unequal nixpkgs
revisions. Do not silently repin or relabel a newly built kernel as the old one.

**What retained proof covers.** D1's actual kernel/config/headers/symvers/image
measurements concern 6.12.113 build 1 and its parked producer failure, not 6.12.48.
The existing 6.12.48 release page records a campaign for its exact earlier
revision-2 payload artifact; that is neither backuper boot provenance nor proof
for a newly generated target. Kernel build revision 1, livepatch ordinal 1 and
payload revision 2 are separate identifiers. The prior backuper rejection's
exact kernel diagnostic remains unknown in the inspected records.

**Smallest missing evidence and next step.** Identify the actual booted
generation and kernel output before choosing a historical pin: ordinary
read-only resolution of `/run/booted-system`, its `kernel` and `kernel-modules`
links, plus `/run/current-system` for the switch distinction. If present, read
the booted generation's `etc/vpsadminos/security-evidence.json`: `revision`,
`revisionDirty`, `nixpkgsRevision`, `kernelSourceRevision` and `kernelConfig`.
The current schema's nixpkgs field describes the OS input, not a universal
kernel-toolchain certificate; inspect the matching generation's constructor and
configuration. If the older generation predates this file, absence is a precise
gap, not evidence for the current pin. Use the existing deployment record/locked
configuration for that generation and its retained kernel deriver/build closure,
when available, to bind the actual toolchain, source/patches, full configuration,
ZFS mode/inputs and recipe to its output and matching dev/vmlinux/Module.symvers.
Do not infer these from release, date or compiler version alone.

Recovering the old nixpkgs revision is only one part of reconstruction: current
local recipes and configuration can still produce different bytes. If retained
original inputs cannot be bound to the booted output, report that missing binding
and treat any candidate as a reconstruction requiring separate qualification.
Actual kernel acceptance still has no validation-only syscall. Recover the
already-observed refusal's diagnostic from retained evidence if available; do
not provoke another load to obtain it. These are proposed evidence reads only;
D performed no host/native/build/module operation, and I4's independent targeted
runtime remains unchanged. Lead owns the subsequent product direction.

**Controlling user correction.** The user explicitly requires 6.12.48.1 to be
applicable to backuper's **existing running kernel**, and supplied its booted
toplevel at the beginning of the session. That original reference must be used;
do not ask the user to provide it again or treat it as absent because the bounded
reads above did not include its message. I1 owns recovery of the exact supplied
toplevel/message and existing local metadata, then sends it directly to D. This
supersedes the proposed fresh host-read starting point above. The generic new
64ac baseline is not an acceptable substitute for this goal. Keep the provenance
explanation and old results as history; do not present bootstrap approval as a
waiver of historical target compatibility.

D's next bounded step is to bind that supplied generation to its actual kernel
output and available nixpkgs/source/config/compiler/recipe evidence, then specify
the smallest 6.12.48 target correction and its honest build-revision/artifact
consequences. No pin or historical recipe is chosen in advance. Missing facets
must be established against that recovered reference, not a generic inventory.
No source edit, native evaluation/build, remote read or module action is allocated
here. I4 may finish its already-running activation test only; follow-on runs and
publication wait for reconciliation of the user's actual target requirement.

**Recovered target and bounded source consequence.** I1 recovered the original
user message `msg_01a245a1-600b-7272-9f4f-3c64133cd61f` and its own original
native generation/image/config reads. The exact supplied runtime identifiers
remain in chat/private evidence, per the original provenance boundary. Those
reads establish a concrete image and full extracted config, modular ZFS, GCC
14.3.0/binutils 2.44 and no GNU build-ID. They did not recover exact compiler
wrappers, dev/prepared outputs or an original build derivation: the recorded
system/kernel/modules deriver queries already returned unknown-deriver. This is
not a newly invented lack of user input.

The associated public OS source is
`9e13be53e3dafd8dfa8ff251919b432bbd04608e`. Direct Git reads confirm its 6.12.48
Linux and ZFS source pins equal the current catalogue values, but it contains
no flake.lock. Its `os/default.nix` accepts external `importedPkgs` or `<nixpkgs>`;
the OS commit therefore does not determine the actual production nixpkgs input.
Its owning Linux configuration and build recipes also differ from current v1
(including NFS/Landlock config requests and builder hardening). These are reasons
to compare actual selected inputs/config, not proof that each difference changed
the booted binary. A compiler version string does not recover its wrapper,
patches, binutils or other build dependencies. Current default builtin targeting
cannot stand in for the recovered modular-ZFS configuration.

**Smallest correct target adjustment; implementation not yet released.** Keep
the change specific to 6.12.48: resolve the original external nixpkgs selection
and complete historical configuration/recipe binding against this concrete image,
then make its ordinary selected kernel build and existing livepatch producer use
that environment and target. No separate livepatch compiler pin, foreign-kernel
label, ambient fallback or change to the other kernel cohorts is warranted.
Preserve required original recipe/config behavior as a small versioned owning
recipe if current v1 cannot reproduce it; do not modify shared v1 for all kernels.
Use the existing target identity (kernel out/dev/source/config/symvers/vmlinux,
toolchain and builtin-ZFS input) rather than a new registry. Static evidence does
not yet select an authoritative replacement nixpkgs revision or prove a complete
historical build, so merely setting a GCC version or changing the catalogue pin
is not a sufficient source-fix brief.

The known wrong bootstrap entry is a caused migration error in A, not a reason
to retain the wrong target as the default. Before folding the correction into A
with the next truthful patch version, lead must account for whether any published
build-1 artifact has become a supported deployed/external identity. Unmerged
development history alone need not force a new default revision; an actually
supported consumed identity cannot be relabeled. Preserve old candidate refs and
receipts whichever disposition applies. Do not equate catalogue build revision
with livepatch ordinal or payload revision. The unchanged fixes can remain release
6.12.48.1, but a different target/producer yields a distinct artifact requiring
fresh exact-target admission/qualification; existing release receipts cannot be
reassigned. This does not claim that the user's previous kernel rejection is
solved, or authorize loading a module to discover it.

**I1 final recovery disposition.** I1 confirms the exact supplied system, kernel
output, module union, former booted-system root and three extracted capture files
are now locally absent. The image/config hashes above are historical native
receipt evidence, not currently readable bytes. Named old provenance notes are
also absent; the recovered handoff does not identify a production nixpkgs lock or
complete original dev/preparation binding. The bounded lead-authorized remote
reads failed authentication, including the deployment-source-confirmed root
account; no remote script ran. D performed no remote read and does not infer a
kernel diagnosis from that access failure.

I1's final evidence is retained in its verified ignored, untracked, mode-0600
`cleanup-old-solution/private-backuper-build-recovery.json`. No further historical
scan or account retry is part of this package. The concrete next dependency is
the original external package-set/tool/dev/preparation graph tied to the recovered
kernel output, from retained deployment input metadata or restored ordinary
access to the exact host. Lead owns that allocation/access resolution. No
replacement pin or source implementation is released; the controlling existing
kernel target, historical failures and unrelated live VM remain preserved.

**I4 exact-cache recovery outcome.** I4 queried each of the three original named
outputs once against each currently configured ordinary trusted cache (nine
queries total). All returned null path metadata; no original artifact, deriver
or derivation-input bytes were recovered. No copies, roots, builds or settings
changes occurred. Private evidence is referenced by the verified ignored,
untracked `cleanup-old-solution/exact-cache-recovery-locator.json`. This exhausts
that bounded route only; it proves neither historical nonexistence nor kernel
compatibility. The actual old target and unresolved original external
nixpkgs/toolchain/dev/preparation binding remain unchanged. No pin selection,
new endpoint, enumeration or reconstruction follows from these misses.

**Recovered generation update, 2026-12-08.** I1 now reports the supplied
generation restored and rooted, with its own `etc/confctl/swpins-info.json`
recording the historical nixpkgs revision/hash and the expected OS revision.
This supersedes the missing-declared-pin and current-artifact-absence limits
above; those earlier receipts remain accurate for their observation times.
The original image/config/notes are restored and hash-match the first native
captures. Exact record values and protected artifact paths remain in I1's
controlled evidence and direct lead report. The pin comes from that generation,
not an inference from compiler versions or date; it replaces the 64ac bootstrap
as the authoritative declared input to investigate for this target.

The three restored outputs still expose no deriver, and their references do
not recover the wrapped compiler or kernel dev/preparation graph. I1 owns the
bounded check of the confctl record constructor's meaning and direct kernel
children. Do not duplicate it or recast the recorded selection as proof of the
complete realized build. The next design decision is limited to reproducing the
actual historical configuration/recipe and binding required producer artifacts
with this recovered input. A pin-only edit, current default configuration or
matching tool version still cannot establish old-kernel compatibility. No source
change, evaluation/build or module operation follows from this evidence update.

### Historical 6.12.48 correction: finite original-constructor checkpoint

**Current package; D owns design, I4 owns allocated source/metadata execution.**
The target is the user's restored, protected original boot. I1 completed its
generation/provider reads; D did not repeat them. I4 has independently fetched
and verified these two public source trees against the recorded hashes:

| Source | Revision | Unpacked SHA256 in recorded Nix base32 |
| --- | --- | --- |
| NixOS/nixpkgs | `d2ed99647a4b195f0bcc440f76edfa10aeb3b743` | `09p923lw5j518rr63wr8crz9i8rxn16lgd8fyz484qy25vdmcl47` |
| vpsfreecz/vpsadminos | `9e13be53e3dafd8dfa8ff251919b432bbd04608e` | `02klmk1ipvnshjs6lk5gdxxap1a3f1m3c122lhpb4xl1a0shjf3a` |

The owning legacy confctl sources at
`1b56616eff41e760327f3a0dbed8875e4aa9dbec` explain the public fetch contract:
`lib/confctl/swpins/specs/git.rb` uses GitHub `/archive/<rev>.tar.gz` and
`nix-prefetch-url --unpack`; `nix/lib/swpins/eval.nix` consumes `fetchzip` and its
`git-rev` wrapper adds `.git-revision` and `.version-suffix`. The configuration
repository's pre-removal `configs/swpins.nix` at 8bcbc119 declares those GitHub
role URLs. This supports a candidate, not the exact deployed confctl/core builder
or wrapper store identity. Independently matching public trees establish input
contents without guessing hash semantics. No further source acquisition is
required by this checkpoint; an original drv is not needed to evaluate it.

**Historical construction.** Original 9e13 Linux/ZFS source pins equal the
retained catalogue. Its source-integrating ZFS constructor defaults to
`boot.zfsBuiltin=true`, but passes a module merge marker into plain feature
attributes. `common-config.nix` consequently does not see `features.zfsBuiltin`
and does not force ZFS=y. I1 now observed the in-tree loadable ZFS module inside
the actual original kernel output, its spl dependency and no ZFS entry in
modules.builtin. The target is neither current true builtin ZFS nor a separate
external-ZFS output. Preserve this historical construction instead of repairing
it into a different kernel.

Configuration comes from 9e13 `common-config.nix` and `generate-config.pl`, its
platform defaults and patch configuration. Current v1 adds NFS/Landlock requests
and changes other gates. Original `manual-config.nix` disables PIE and GNU
build-ID; source preparation, make flags, deterministic seed and dev installation
belong to the target recipe. Original ZFS preparation embeds the minified
util-linux mount path from 9e13 `os/overlays/minify.nix`. Other inspected OS
overlays do not directly replace GCC, binutils or pahole. Whole old overlays are
appropriate for the reference evaluation; production freezes only required build
policy, without current OS overlays. Compiler-version labels cannot replace it.

**One metadata checkpoint, released to I4 as e0481b8c.** With the exact rooted
raw source trees, invoke the original owning constructor:

```nix
let
  pkgs = import nixpkgsSource {
    system = "x86_64-linux";
    config = { };
    overlays = import (osSource + "/os/overlays");
  };
  config.system.vpsadminos = { enableUnstable = false; zfsDebug = false; };
  api = import (osSource + "/os/packages/linux/packages.nix") {
    inherit pkgs config;
    lib = pkgs.lib;
  };
  plain = api.genKernelPackage "6.12.48";
  zfs = api.genZfsBuiltinPackage plain;
  target = api.genKernelPackageWithZfsBuiltin {
    kernelVersion = "6.12.48";
    zfsBuiltinPkg = zfs;
  };
in
# Emit bounded scalar metadata, not the derivations wholesale.
```

Use the native evaluator with IFD, substitutes and builders disabled, with
120-second/2-MiB limits. Empty ambient NIX_PATH/configuration/overlay overrides;
bind `-I nixpkgs=<same d2ed tree>` explicitly for the original generic recipe's
one `<nixpkgs/nixos/modules/system/boot/kernel_config.nix>` lookup. This is a
declared legacy reference input, not a future ambient product dependency.
Defaults form a source-supported candidate, not recovered deployment modules.
No wrapper is required for this first raw-source evaluation. Missing markers,
APIs or exceeded bounds stop it; no wrapper permutations or hidden realization.

Record plain and integrated target kernel/config drv/out/dev paths; source/ZFS
paths; CC/HOSTCC/bintools/pahole identities; make/hardening flags/direct inputs;
config-request text/hash and relevant available structured settings. Compare the
predicted target output to the protected actual kernel output. Equality is useful
derivation evidence; mismatch is an honest candidate difference, not a reason to
block reconstruction or claim runtime incompatibility. Evaluated requests are
not generated full config; a dev pathname is not a realized original dev tree.
Original wrapper/core identity remains separate. I4 reports one complete result
for D's final recipe disposition. No kernel/config/ZFS/producer build is allocated.

**Small production boundary.** Correct only 6.12.48's selected definition and
historical recipe; preserve every other definition and recipe-v1 byte. Keep the
existing version/build-revision selectors. Isolate historical construction under
one explicit recipe choice with fixed 9e13 inputs and d2ed packages. Prefer
immutable original-source imports plus minimum local compatibility code over
copying whole subsystems. Production must resolve the configuration-module
import from its selected package set without NIX_PATH and retain the actual
source-integrated/loadable mode. Keep ordinary external-mode construction
available; do not make it the historical default or change other kernels' modes.

Finalize the exact implementation shape from the checkpoint. Owning files are
`catalog/6.12.48.nix`, small selection changes in `linux/packages.nix`/`nixpkgs.nix`
and narrowly retained historical recipe/config source. Extend the existing
catalogue and entry checker's supported recipe/file list without weakening
immutability or introducing a registry. If a fixed historical OS tree supplies
the recipe, retain it through existing `kernel-build-inputs`, not a new service.
Update corresponding source/consumer expectations and the initial-baseline
explanation. B already obtains kpatch, producer stdenv, config/dev/vmlinux/symvers
and copied ZFS source from the selected build; change it only for a demonstrated
interface incompatibility. No separate compiler pin or relabeled old output.

**Quick and later acceptance.** Compare historical reference and migrated
constructor metadata with identical explicit inputs and empty ambient overrides;
bind source/config/tool construction and release-1 producer metadata to this
selection. `mkConfiguredTarget` requires nine config metadata values absent from
the old generic interface. Any minimal metadata extension must describe the
supported historical config, preserve its derivation and refuse unsupported
overrides; it cannot bypass generated-config or producer checks. Extend existing
`test-kernel-builds.nix`, `test-kernel-consumers.nix` and entry-check cases for
changed48 bindings/mode, unchanged other cohorts, foreign-override refusal, no
ambient fallback and recipe immutability. Metadata cannot prove image bytes,
symbol/code compatibility or kernel acceptance. Later separately allocated work
must compare full generated config and image/notes/symbols to the protected
original, explain differences and perform exact artifact/runtime qualification.
No prior48 or113 receipt transfers to a new artifact.

Correct unmerged wrong48 bootstrap in A at the next truthful patch version unless
lead identifies a supported consumed build-1 identity requiring preservation;
no automatic renumbering. Preserve backups/receipts. Other logical owners change
only for affected interfaces; activation readiness remains a separate fix.
Source edits, compilation, publication, deployment and loading remain outside D.

### Historical 6.12.48 correction: matching constructor and implementation brief

**Checkpoint accepted; historical-source search stops.** I4's single bounded
raw-source evaluation passed in 1.528 seconds, with IFD, builders and substitutes
disabled. The integrated constructor predicts exactly the protected original
kernel output; the plain constructor does not. Its plain/integrated configuration
request hashes are equal. GCC wrapper 14.3.0, binutils wrapper 2.44 and pahole 1.29
come from the recovered selection. The retained native expression, scalar
metadata and comparison are in the controlled
`cleanup-old-solution/historical48-inputs-pg0t1szx/` packet. No new derivation was
instantiated or built. Equality establishes a matching evaluated construction;
it does not establish available development-output bytes or livepatch admission.
The original missing-deriver and wrapper limits remain historical facts, but are
no longer prerequisites for proceeding with this concrete construction.

**Smallest source boundary (owner A).** Correct 6.12.48 build 1 to the recorded
d2ed pin/hash and an explicit `historical-9e13` recipe. Preserve Linux/ZFS pins,
version/revision selectors, every other catalogue definition and all recipe-v1
bytes. Use a small directory `os/packages/linux/recipes/historical-9e13/`:

- `environment.nix` owns the fixed 9e13 OS-source pin above and the historical
  package-set construction. Import the selected d2ed tree with empty config,
  fixed x86_64-linux and only the required original util-linux override
  (`systemdSupport = false; systemd = null`). This is frozen recipe policy, not
  ambient OS overlays. Preserve the checkpoint's raw archive source names
  `<revision>.tar.gz` for both fetched trees, and require source-path plus
  derivation equality with the reference. A different fetcher name must not
  silently introduce different source paths into builders. The ordinary v1
  resolver and its source naming remain unchanged.
- `default.nix` carries the small original default-constructor argument wiring,
  including original fetchurl arguments, bridge patch, module directory and
  branch metadata. It calls a retained original `generic.nix` with explicit
  historical source inputs. Copy only that generic constructor locally: replace
  its ambient kernel-config-module import with the selected nixpkgs path, and
  point common-config, generate-config and manual-config imports at fixed 9e13
  files. Keep their source paths, config generation, source integration, make
  flags, no-build-ID/PIE behavior and dev installation unchanged. Do not copy the
  full historical subsystem or emulate import resolution. Unsupported catalogue
  additions must refuse, rather than disappear into the old function's `...`.
- Extend `packages.nix` by a direct two-recipe dispatch at the existing selected
  environment/kernel/ZFS construction boundaries. The historical branch uses
  the old ZFS recipe from the fixed source, its original accepted arguments, and
  the original `mkMerge` feature value for source integration. No current
  builtin-y correction or current ZFS recipe enters that integrated target.
  Keep the plain-kernel/external-module route available under the same selected
  environment; it is a separate supported mode, not the original target.

This local adapter is sufficient because all remaining historical recipe files
are immutable source imports. Use the existing `kernelBuild` binding to expose
the selected packages, nixpkgs source and historical recipe source. Keep
`nixpkgs.nix`'s v1 behavior unchanged; no public selection arguments, compiler
pin, registry or wrapper framework are needed. If the minimal util-linux policy
does not reproduce the accepted reference identities, report the exact differing
dependency before expanding it; do not silently accept a near-match.

**Metadata and consumers must describe the actual provider.** Add only
evaluation-time `kernelBuild`/config passthru required by current consumers. The
old manual constructor uses MODULES/FW_LOADER to construct the derivation; the
nine current livepatch metadata fields can follow the existing generic recipe's
guarded metadata pattern without changing those builder inputs. Bind them to
this supported historical x86_64 configuration and original feature shape:
SMP, PREEMPT_BUILD, MODULE_UNLOAD and MODVERSIONS are y; PREEMPT_RT,
MODULE_SIG_FORCE, GCC_PLUGIN_RANDSTRUCT, RANDSTRUCT_FULL and
RANDSTRUCT_PERFORMANCE are n. Unsupported defconfig, extra configuration,
platform or patch-configuration overrides must continue to make exact target
construction refuse. The original absent GCC_PLUGIN_RANDSTRUCT symbol is
represented as disabled; this does not add a generated configuration request.
For the integrated historical constructor, expose ZFS=m as config metadata and
preserve the absence of a true `features.zfsBuiltin` flag. Do not force ZFS/SPL
into `structuredExtraConfig`, change generated configuration, or claim ZFS=y.

The existing option `boot.zfsBuiltin = true` selects source integration. For this
historical recipe it must continue to select the matching in-tree loadable
provider. `os/modules/config/kernel.nix` already suppresses the external ZFS
provider on that route, and `tasks/filesystems/zfs/default.nix` already requests
`zfs` in both the system and enabled initrd module lists. Their module union uses
the actual kernel output containing zfs.ko and spl.ko. Keep these paths; no third
mode option is needed. Clarify the existing option/package wording and affected
assertions so source integration is not universally equated with CONFIG_ZFS=y.
The existing `system.extraDependencies` selection must retain the exact
historical minified util-linux whose absolute mount/umount paths the old ZFS
recipe embeds, even though its modules are compressed. Preserve the helper
closure fix for other kernels. System helper retention is not a new promise of
snapshot automount in an initrd; the existing initrd module/import behavior stays.

**Finite files/checks.** Update the two existing catalogue validators' explicit
recipe allowlists and `tools/kernel-entry-check.py`'s per-recipe immutable source
list to include all three adapter files, especially its fixed OS-source pin and
overlay policy. Keep old recipe protection and data-only catalogue evaluation.
Add the historical recipe source to the existing `kernel-build-inputs` retention
in `nix/flake/outputs.nix`; no retention service or permission change. Extend the
existing `tools/test-kernel-builds.nix`, `tools/test-kernel-consumers.nix` and
entry-check tests, with only affected docs under kernel-build/livepatch48 owners:

1. In one bounded metadata batch, compare the selected historical constructor
   with I4's accepted reference: source paths; plain/integrated kernel drv/out/dev,
   config drv/output/request hash; integrated ZFS drv/source; CC/HOSTCC,
   bintools, pahole and helper drv/out; make/hardening flags. Every relevant
   identity must match, including integrated kernel output equal to the protected
   original. Empty ambient overrides and empty NIX_PATH must work without the
   reference's explicit `-I` binding. No configuration build or IFD is needed.
2. Exercise current system and livepatch consumers for 48/revision1: matching
   integrated kernel, plain configuration kernel, selected kpatch/producer tools,
   exact source/dev/config/vmlinux/Module.symvers paths and copied integrated ZFS
   tree. Check computed vermagic, disabled signature/randomization fields,
   ZFS=m metadata, no external ZFS provider, system/initrd zfs module requests
   and helper retention. Check the separate external mode still binds to the
   selected kernel. Retain the existing unsupported/foreign override refusals.
3. Compare the other seven records and their standard/integrated identities with
   retained final-head metadata; retain v1 bytes and current selectors. Use the
   existing source checks/hooks and focused entry-check cases for both recipe
   choices and immutable companion files. Do not require another VM/full suite
   for this metadata checkpoint, or put private target identifiers in fixtures.

B already selects the bound package set, kernel compiler, config/dev/source and
integrated ZFS tree. No B interface change is currently established. Preserve
release 6.12.48.1 payload expectations until actual producer output provides a
reason to change them; earlier wrong-target artifacts and qualification do not
transfer. After separately allocated compilation, compare realized full config,
image/notes and module/symbol information with the protected original, establish
the exact dev/vmlinux/Module.symvers inputs, and run ordinary artifact validation.
Kernel admission remains a later actual-load question; no metadata result proves
the earlier unknown rejection is fixed.

**History and release.** Fold this correction into A at its next truthful patch
version, retaining old refs/receipts. Build 1 is the unmerged wrong bootstrap and
is corrected, not automatically renumbered; only concrete evidence of a supported
consumed identity changes that disposition. C/B and the independent readiness fix
stay separate and unchanged unless an actual affected interface is demonstrated.
Independent affected review follows committed quick checks. This brief is
sufficient for lead allocation to I4; it grants no compilation, publication,
integration, deployment, host access or module loading. Protected original
artifacts remain held until explicit user release, and VM 46087 is untouched.

**Concrete B fixture ownership clarification.** I4 identified that
`tools/test-kernel-consumers.nix`, introduced by B, assumes 64ac for every
inspected target and covers retained48 only in external mode. Adapt that fixture
in B to expect the selected d2ed build and add the historical integrated48
projection described above. Advance B's patch version truthfully for this
test-only change; keep its production implementation unchanged. A retains the
production/core/catalogue/docs correction, C and the independent readiness fix
remain exact. This affected consumer-test change does not establish a producer
interface defect or authorize changing the livepatch payload.

**Concrete C ownership reconciliation.** I4 established that C introduces both
the `nix/flake/outputs.nix` kernel-build-inputs helper and the initial-baseline
documentation. The required historical recipe-source retention and corrected
baseline explanation therefore belong in C, not A. The smallest truthful
history advances C for only those two deltas, preserving its other content;
moving its helper into A would add churn without preserving an exact C patch.
A retains catalogue/adapter/core/check changes and its own documentation, B
retains the test-only correction above, and F remains exact. Lead accepted this
exception and delivered it directly to I4 as
`6d108bef-d71a-40c1-bc18-261f485c6f12`, superseding exact-C. There is no remaining
history-disposition dependency: I4 proceeds with the allocated source/check and
commit reconstruction package, without moving the helper or adding a repair
commit. No new product interface, test scope or execution authority is introduced.

**Adapter checkpoint: preserve Nix value type as well as source bytes.** I4's
first product evaluation exited successfully in 3.133 seconds but did not match
the reference kernel/config/ZFS derivations. Source outputs, configuration
request hash, tool identities, flags and direct native inputs matched; the
minimal util-linux override also matched the original full-overlay result.
No overlay expansion is indicated. The adapter carried the fixed recipe source
as a fetchTarball string; its generated file dependency context differed from
the reference. Normalize that fixed source to a native Nix path before forming
file inputs such as generateConfig, preserving the reference's file dependency
context. This is a
bounded constructor correction within I4's package, with no changed source pin,
bytes, wrapper or API. Preserve the failed comparison and repeat only affected
metadata. Exact derivation equality remains required and is not yet established
for the product adapter by this checkpoint.

I4's follow-up native builtin-only check established that `builtins.toPath`
returns a string in the selected Nix. The attempted normalization therefore
still failed equality; the earlier D recommendation was incorrect. Use
`/. + builtins.unsafeDiscardStringContext fetchedSource` to construct the native
path value from the fixed, hash-verified absolute source string. I4 retained a
0.77-second native refusal showing that `/. + fetchedSource` alone rejects the
fetcher string's store context. Remove that directory string context only before
reconstructing native path/file references; retain fixed-hash source validation
and all resulting build/retention dependencies. This changes neither source
bytes nor pin/path spelling. Retain all failed comparisons and the refusal; the
corrected product metadata comparison is still the acceptance gate. No overlay
or recipe-behavior expansion is justified.

**Product adapter identity gate passed.** I4's final affected metadata evaluation
exited 0 in 3.335 seconds after the native path conversion. Every frozen-reference
comparison passed: plain/integrated kernel drv/out/dev; config drv/out/request
hash; Linux source; integrated ZFS drv/out/source; CC/HOSTCC, bintools, pahole;
make/hardening flags and direct native inputs. The minimal util-linux drv/output
assertions also passed. The integrated output therefore retains the reference's
match to the protected original kernel. Controlled evidence is
`historical48-inputs-pg0t1szx/product-{metadata,comparison}.json` and its receipts
under the existing cleanup-old-solution directory; earlier failed attempts remain
retained. This closes the adapter identity gate without realization or overlay
expansion. I4 continues the already allocated consumer/checker/docs and A/C/B/F
history work. Development-output availability, realized bytes and actual
livepatch admission remain outside this metadata result.

**Ordinary full-system caller compatibility.** I4's entry checker (11 cases,
19.769 seconds) and historical external/integrated consumer fixtures (6.956
seconds) passed. The full-system projection then refused an unexpected
`randstructSeed` argument before rendering. The caller is the selected nixpkgs
`nixos/modules/system/boot/kernel.nix` kernelPackages apply function, not the OS
compatibility module: it supplies the default empty seed, concatenated kernel
patches and recursively updated effective kernel features. Original default.nix
ignored the seed through its ellipsis; the strict adapter must explicitly admit
`randstructSeed ? ""` and require it to remain empty. Do not silently ignore a
nonempty value or restore a blanket ellipsis.

Accept the raw historical feature value or exactly its original effective set
(generic defaults, the same merge marker for integration, and the original
bridge-patch feature fold). These are equivalent inputs to the generic feature
calculation; semantic feature changes remain unsupported. Keep extra kernel
patches rejected and the ordinary empty concatenation accepted. This bounded A
correction must preserve applied kernel/config identities and integrated ZFS=m.
Use the existing full-module projection and focused empty/nonempty seed and
equivalent/changed feature assertions; reuse earlier passing evidence where
inputs remain unchanged. No broader ignored-argument compatibility, new API or
runtime check is introduced.

**Implementation handoff received.** I4 completed the allocated correction at
`7cfb72c491c25030c8c49ec57b69867073173b9b`, tree
`a203b24832506378de2ea1b5edb151c090777ecf`, on unchanged base
`f2b3b9820d7b4d59a28d2b11a506b3ab098bba70`. Logical owners are A-v8
`6d77a1ae`, C-v2 `1aabc041`, B-v5 `e2d7cf96`, and the patch-equivalent F at
`7cfb72c4`. I4 reports final caller-guard checks passing in 4.241 seconds and
system/applied-kernel/module/initrd/helper/rendered-script checks passing in
6.605 seconds, with frozen-reference output identity retained. Earlier checker
and historical48 consumer results were reused within their actual scope; all
four hooked commits and reconstruction tree equality passed. Complete evidence
and history are linked from `pinned-review-packet.md:1172` and
`pinned-history-reconstruction.md:2151`; controlled native results remain under
the existing historical48 input locator. This records the implementation owner's
result, not an independent review. Lead acceptance and affected review retain
their normal ownership. No realization, artifact qualification or livepatch
admission is claimed; original artifacts and source roots remain protected.

### Failed-insertion status recovery: existing manager boundary

Source-only user recovery clarification at 7cfb72c4; no host action or product
change. The owner is `os/modules/services/livepatches/live_patches.py`, unchanged
from 91fc0584. A complete inventory with `present=false`, missing kernel fields
and `partial/inconsistent` can describe a leftover module-tree link. It does
not mean every manager record is absent. JSON omits the link/receipt detail.

`Batch.load` (1565–1578) creates the owned link and load intent before insmod;
failure retains them without publishing an applied marker. `phase` (1288–1305)
classifies valid load intent plus link and absent kernel/marker state as
`insertion-pending`. Inventory (2077–2083) displays the leftover link as partial.
`mutate` (2229) refuses unload from insertion-pending; `Batch.cancel` (1682)
requires a real transition. A lone link without receipt is inconsistent and
scan refuses. Therefore neither blind unload nor cancel is a supported cleanup
for a never-inserted module. `load` would retry insertion and is not recovery for
the user's requested absence. Ordinary unload does handle recognized completed
removal state, subject to receipt direction, identity and prefix validation.

For user execution, inspect the same resolved manager generation's
`status --json`, both exact sysfs paths (`/sys/kernel/livepatch/<module>` and
`/sys/module/<module>`), `<module>.applied-at` and `<module>.operation.json` under
`/run/vpsadminos/livepatches`, and `/lib/modules/<published-release>` with its
literal symlink target. The target authority is the resolved
`/run/booted-system/kernel-modules/lib/modules/<native-release>`, not the current
installed generation. Preserve the manager that owns the failed operation;
changing generations or choosing the booted generation's manager merely because
its kernel runs does not establish receipt ownership.

Lead clarified that narrowly verified manual unlink of failed-insertion link and
receipt is permitted guidance. Before it, the user must let the prior invocation
finish, acquire `/run/lock/vpsadminos-livepatch` exclusively and nonblocking, and
repeat the read-only observations under that lock. Require the exact native
release, complete error-free sole configured inventory, absence of both sysfs
entries and applied marker (including dangling symlinks), and the root-owned
release link's exact booted-native-tree target. An existing receipt must be a
regular protected root-owned schema-1 load/pending/active receipt with origin
load and null originalMarker, matching boot, module/canonical module, ordinal,
published/predecessor releases and owned target. The same manager's inventory
validates its artifact/manifest/evidence binding through `operation`; receipt
absence is a separate allowed leftover-link case. Any mismatch stops cleanup.

Save status, link target and any validated receipt outside manager state in a
root-only directory. While retaining the lock and unchanged manager generation,
unlink only that exact release symlink and, if present, its validated operation
receipt. Never remove an applied marker, parent directory, module file or sysfs
entry; do not insert, disable, cancel, force or unload a module in this absent
case. Recheck status for configured-not-loaded and native current/expected
release equality, then release the lock. Do not retry the incompatible load.
Source references for ownership/cleanup are `operation_binding` (1357),
`operation` (1378), `cleanup` (1603), `module_tree` (1944), and the process
guide's manual commands/receipts/status sections (802/1038/1084). This resolves
the bookkeeping recovery question conditionally; the original incompatibility
reason remains unobserved, and no new cleanup API or implementation is allocated.

### Future rejected-insertion cleanup: bounded product correction

**User-authorized scope, distinct from the completed manual recovery advice.**
When insmod returns an ordinary failure and the attempted batch is confirmed
absent, `live-patches load` must remove its own insertion bookkeeping and still
fail. No new recovery command, stale-state adoption, retry, polling, module
removal, pin/artifact change or framework is needed. I4 owns implementation and
focused verification. The existing failed attempt remains user-managed.

**Owning boundary.** Change `Batch.load` in
`os/modules/services/livepatches/live_patches.py`, with at most a small Batch
helper for the guarded rollback. Keep the existing mutation lock, receipt
binding, module-tree authority and logging helpers. `Manager.command` already
joins its subprocess and wraps a `CalledProcessError` as the cause of `Refusal`.
Only a completed insmod with an ordinary positive nonzero exit is eligible for
this rollback. A signal-terminated child, spawn/communication error, exception or
`OperationInterrupted` is an uncertain/interrupted outcome and retains existing
handling and intent. Inspect the preserved cause rather than matching error
text or changing the generic command API.

After the eligible rejection, while the existing mutation lock remains held:

1. Revalidate the exact current load/pending/active receipt, origin load, null
   originalMarker and the attempt's captured binding through existing receipt
   validation; verify the exact owned release symlink against the booted native
   module tree. Keep predecessor stack and release unchanged: current release
   must still equal this batch's rollback release.
2. Positively establish that BOTH exact livepatch and module entries and the
   applied marker are absent. Do not equate inaccessible/missing sysfs roots or
   a suppressed stat error with absence. Use readable/searchable expected roots
   and entry lstat with only genuine not-found accepted; dangling symlinks or
   any existing entry refuse cleanup. Validate all conditions before unlinking.
3. Unlink only that verified release link, then clear the same validated load
   receipt last. Never call the ordinary module-removal cleanup helper: it can
   run rmmod and expects an applied marker. No predecessor or unrelated path is
   removed. If unlink/validation fails, retain the receipt and remaining state,
   report cleanup as incomplete and keep the original insertion error primary.
   Two files are not atomically removed: if the link removal succeeded but
   receipt removal failed, describe that partial cleanup honestly. Do not add a
   rollback journal or reconstruct evidence to hide it.

Emit the original insmod exit/diagnostic through existing error/log handling and
retain the command's nonzero exit even after successful cleanup. Record cleanup
success/refusal using existing metadata events; successful metadata removal must
not become a successful load event. Existing log events and failed-attempt
evidence remain; do not introduce new persistent error files. Success,
transition/convergence and interrupt behavior otherwise stays unchanged.
Rollback runs only after a real newly rejected insertion in the existing load
path, never merely because status finds old inconsistent state. This does not
authorize retrying the user's incompatible module.

**Focused acceptance.** Extend the existing
`os/modules/services/livepatches/tests/test_manager.py` harness and its synthetic
commands in `tests/default.nix` under the same service directory. The current
`insmod-failure-3` fixture creates module/livepatch state before exiting 1; retain
it as the preservation case. Add a distinct rejected-insertion scenario that
exits nonzero before creating either entry. Cover rejection at ordinal1 and
after a successful prefix: same error/nonzero outcome, one insertion attempt,
no rejected-tip link/receipt/marker, configured-not-loaded status for that tip,
unchanged predecessor markers/links/release, and no disable/rmmod/retry. Cover
actual kernel state, ambiguous absence, foreign link/changed receipt and unlink
failure preserving evidence rather than claiming clean absence. Existing signal
and interruption tests plus a focused signaled-child/spawn-failure distinction
must establish that they do not enter rejection rollback. Keep these cases in
the existing fixture/mock machinery, not a new scenario framework.

Run one finite focused manager test batch with the existing declared environment
and fixture invocation, plus syntax and ordinary hooks. Reuse unchanged adjacent
checks within their proven scope; no VM, kernel, producer or full-suite campaign.
Update the existing manpage sentence saying all failures retain intent to state
this confirmed-rejection exception; keep process documentation consistent with
one short failure-contract clarification, without incident or manual-recovery
instructions. These are the only expected source/docs/test files.

**History and delivery.** The manager predates the feature base and is unchanged
by A/C/B/F. Add one separate logical fix after exact 7cfb72c4, preserving those
four commits; do not fold into kernel pinning or add repair commits. Quick checks
and commit packet precede independent affected review. Publication is lead
sequenced. No host/module/runtime/CI/cache action or protected-root mutation is
authorized by this design package. Return only concrete coupled-contract gaps;
optional stale-state recovery remains out of scope.

### Deployed 6.12.113 stack compatibility: priority identity comparison

**New controlling compatibility requirement.** Already deployed batches must
remain recognized so their successors can be applied. The user's complete,
error-free status shows all seven releases active, with the established accepted
release-1 artifact and canonical successors. Keep the concrete deployment/module
identifiers in chat or controlled evidence, not product goldens or this record.
Unchanged payloads or compatibility declaration bytes do not prove this contract.
The rejected-insertion fix continues independently under I4; this source/design
and finite metadata comparison is owned by D/I1, with no host or module action.

**Source finding at published 7cfb72c4 versus staging f2b3.**
`mkConfiguredTarget` (`os/livepatches/lib.nix:234`) hashes kernel output/dev,
source/config, symvers/vmlinux paths, compiler and integrated ZFS path into the
target ID. Normalization (1028–1067) includes the complete target, kpatch builder,
payload/framework/header contract and predecessor identities in producer/input
digests and module names. A predecessor change propagates into later lineage.
The framework's release/state guards are unchanged; their checks are not a
substitute for exact configured module recognition or kernel admission.

Staging builds with its evaluated OS packages/overlays; its root lock selects
3c1b through `root.inputs.nixpkgs` (not the unrelated lock node literally named
nixpkgs). The feature selects isolated 64ac/v1 for113 and its kpatch/producer.
For source-integrated113, staging uses the historical feature merge marker while
the feature forces the builtin flag, so selected configuration construction also
differs. Compiler, helpers and source-preparation dependency paths participate
indirectly through these derivations. Exact original deployed construction is
not inferred from either current staging or the user status table.

`normalizeCatalog` (1519–1537) selects a frozen compatibility declaration only
when its canonical target ID matches; it then checks exact canonical identity
and manifest binding. `tools/test-kernel-consumers.nix` explicitly asserts that
both tested113 modes have a different target, no compatibility variants and one
canonical name per manager batch. Earlier scoped review evidence at
`pinned-review-packet.md:337–405` and `:811` records this isolation and old-name
refusal. Those checks do **not** establish deployed-stack preservation. Manager
`unknown`/`scan` (`live_patches.py:1969–2018`) refuses an observed old module or
receipt outside the configured names before loading a successor. Source already
establishes a compatibility concern, not a basis for a reassuring yes.

**Finite I1 metadata brief released as e7c557d4.** Use immutable source snapshots
of exact f2b3 and7cf with retained declared input/environment mappings, never
I4's dirty worktree. Maximum four contexts: each head with the existing explicit
external/source-integrated113 selections. These are comparison modes, not a
claim about the host's selecting configuration. Use the ordinary `os/default.nix`
module evaluation and existing qemu/livepatch modules with explicit locked
inputs, no ambient configuration, and disabled auto-loading (evaluation only).
Feature selects build1; staging has no build-revision option. Bind actual OS
pkgs and the selected feature build environment exactly as the owning service
does; do not copy the consumer fixture's artificial runtime libbpf overlay.

Project `mkConfiguredTarget`, then `normalizeBatches` for all seven descriptors,
so target/module/digest/lineage values remain observable even if staging's strict
`normalizeCatalog` rejects its compatibility declaration. Report that strict
compatibility result separately; do not strip a declaration or substitute the
published target to make it pass. Where valid, project the actual manager config
text without realizing its file. Collect compact scalar target/producer inputs,
all seven module names/input and producer digests, manifest/header/framework
hashes, predecessor/ancestor references, and canonical/accepted variant sets.
Compare the user's exact seven names and accepted release1 against those sets.
Configuration requests/metadata are not realized full-config bytes.

Use the retained declared environment and native metadata-only controls:
offline, IFD/substitutes disabled, empty builders/max-jobs0 and empty ambient
NIX_PATH/overrides; at most120seconds and2MiB JSON per context. Stop at a missing
exact input with its declared identity/path; no acquisition or speculative
constructor matrix. No kernel/producer realization, host/VM/module/CI action.
Retained113/D1 evidence is scoped reference only, with no new provenance sweep.

If ordinary staging selection also differs from the deployed tuple, label it a
different/current baseline, not the deployment source. The smallest additional
deployment binding, if needed, is its original immutable manager JSON (named by
the owning command wrapper), release1 manifest kernelTarget.identity/builder and
the generation's declared source-role lock/swpins provenance. Do not request
generic host inventory or assume a ZFS mode. I1 reports the concrete missing
field/path before expanding. No source fix or compatibility allowlist broadening
is authorized. Further publication/deployment advice is held on this requirement;
default-branch integration remains unauthorized.

**Independent rejected-insertion package handoff.** I4 reports completion at
`eb2884d131562290ebc15ad896eb15381eade57d`, tree
`1ef61ac6b4f252a7698f2fb0aed38ef311d6963d`, directly after exact7cf. A/C/B/F
commit objects remain unchanged. The five-file fix uses one guarded Batch
helper; it preserves the original typed insertion diagnostic/nonzero outcome
and refuses bookkeeping cleanup when ownership, absence or outcome is uncertain.
The existing synthetic unit completed in323.865seconds with120+4+74 passing
tests; syntax, formatting and ordinary hooks passed per I4. Evidence is in
`/tmp/livepatch-rejection-kmbyrv34`, with review/history packets at
`pinned-review-packet.md:1216` and `pinned-history-reconstruction.md:2252`.
Canonical reconciliation followed I1's frozen113-source acknowledgement. This
records the owner's result, not independent review or publication. The deployed113
identity comparison remains a separate unresolved package; no compatibility
claim follows from this fix. No host/module/manual recovery action occurred,
and protected roots/artifacts remain unchanged.

I4 subsequently amended only the validation prose in the fix's commit message:
final successor `8d8391287586b72b397e89e9c6aeddca8da1365c` retains the exact
`1ef61ac6b4f252a7698f2fb0aed38ef311d6963d` tree, direct7cf parent, author/date
and A/C/B/F objects. The ordinary hooked amend passed in5.824seconds and the
expected-eb2884 canonical update passed. Behavioral checks were not repeated;
their source scope is unchanged. The old commit remains under
`backup/2026-12-08-insertion-rejection-message-110310Z`; existing review/history
packets and amend receipts record the successor. This changes neither review
status nor the separately pending deployed113 comparison.

**113 comparison invocation correction.** I1's first native attempt stopped
before evaluation: legacy `nix-instantiate` rejected `--offline` in0.088seconds;
stdout was empty and the other three contexts were unrun. Preserve that receipt.
Use the retained modern `NIX_BIN` with `nix eval --offline --impure --json
--show-trace --file compare.nix` and the same explicit arguments/expression,
four contexts and resource bounds. Impure evaluation permits the explicit local
source snapshots; ambient configuration remains empty, with IFD/substitution
disabled and empty builders/max-jobs0. This is a CLI correction within the
allocated comparison, not a new constructor or product change. I1 retains
separate corrected-attempt evidence; no metadata conclusion follows from the
failed invocation.

The modern `--file` attempt also stopped before metadata (0.086seconds, empty
stdout): the root function was not applied and could not be converted to JSON.
Use explicit `--expr '(import <exact compare.nix path>) { rootString = ...;
feature = ...; integrated = ...; }'` with proper shell argument quoting. The
imported expression bytes, inputs, four contexts and all controls remain
unchanged. Retain both launcher failures; neither is a constructor result.

### Preserve the deployed113 construction and successor lineage

**Decisive comparison accepted.** I1 completed all four contexts with no builds;
the controlled assessment is
`cleanup-old-solution/deployed113-comparison-20261208/assessment.json`, SHA256
`da0916ca3cb1c05682c020bf2027319a707d4136397f959c9e200a67c58cde47`.
Ordinary staging f2b3 source-integrated113 reproduces every supplied canonical
name and all seven predecessor/ancestor identities. Its generated manager has
variant counts `[2,1,1,1,1,1,1]`, including the supplied accepted release1 under
the unchanged strict declaration. Both feature113 modes change all seven names
and omit that accepted variant. The staging external construction shares the
feature external target identity but differs in builder/producer identity and
does not pass the published compatibility declaration. Exact deployment source
selection is not inferred, but no host data is needed to choose this matching
ordinary construction as the correction oracle. Stop historical searching.

The scalar comparison separates the causes. Plain configuration kernel and
CC/HOSTCC/bintools/pahole outputs match. Integrated kernel/config/dev and ZFS
preparation differ. Independently, kpatch differs in both modes; even identical
external target/header/framework values yield different producer/input digests
and successor lineage. `os/packages/kpatch-build/default.nix` added explicit
native-tool script rewrites, make CC and its check phase; the module producer
added CC/HOSTCC/LD exports and build-compiler dependency wiring. These generated
builder inputs must also retain the matching reference behavior for113.

**Small concrete correction, not an acceptance bypass.** Correct unmerged113
build1 to an explicit `retained-113` recipe, freezing staging's declared nixpkgs
`3c1b4aef12b6d7161428c0a4caf721a9ebc69277` with tree hash
`sha256-OLXAYm7X3o5DT6GcQrD/RzZ5EzR1gPrAja/KVTvVoYI=`.
Keep its Linux/ZFS pins, patches and payload/declaration bytes unchanged.
This pin is selected from the successful staging reference, not compiler labels.
Preserve exact historical48 and every other cohort; no automatic renumbering or
new user option. Retain old feature refs/evidence rather than relabeling them.

Use the existing static recipe/environment dispatch in
`os/packages/linux/packages.nix` and one small `recipes/retained-113/environment.nix`.
Import the declared3c packages with empty config and only the reference build
policy needed here: `util-linux.override { systemdSupport = false; }`, matching
staging minify (do not copy historical48's additional systemd=null setting).
Use existing v1 kernel/config/manual/ZFS source files unchanged, with the original
`lib.mkMerge [ baseFeatures { zfsBuiltin = true; } ]` value for this recipe's
source integration. The matching reference selects in-tree loadable construction;
do not force builtin-y or select an external module provider. Any additional
metadata must remain truthful and cannot alter the matched derivation. Preserve
the plain/external alternative without claiming it matches this deployed stack.

Select the reference producer behavior from that same internal build binding.
The smallest implementation is one private boolean argument in each existing
kpatch/module factory, defaulting to current behavior; disable only the B-added
explicit-tool binding rewrites/CC/check attributes for this retained recipe.
Construct the exact f2b3 generated strings/attributes in that branch, including
omitting new attributes rather than replacing them with superficially equivalent
values. Preserve the old module producer's selected-toolchain PATH prefix.
This still uses the selected pinned package set; it does not use ambient tools.
Expose the recipe decision once on the internal `kernelBuild` binding, not
independent user flags. Wire both service producers, existing flake planning and
kernel-input retention callers through it. No compiler facade, source registry,
dynamic target override or new manager mode is needed. If exact reference
equality fails, stop on the actual differing input before expanding this branch.

Concrete callers are `os/modules/services/livepatches/default.nix` (the kpatch
factory, numbered module factory and legacy producer),
`os/packages/livepatch-module/default.nix`, and the two kpatch callers in
`nix/flake/outputs.nix`. The existing defaults preserve all other cohorts.
The legacy producer needs only the matching selected kpatch value; do not remove
unrelated existing explicit-tool behavior from that producer.

Keep the helper-closure fix: unlike staging's empty extraDependencies list, the
corrected system must retain the exact minified helper embedded by its matching
ZFS preparation. This runtime closure addition must not change kernel, target or
producer identity. Runtime managers/services remain current. Leave
normalizeCompatibility, accepted variants and payloads unchanged; the old
declaration must become applicable through the correctly constructed target and
builder. Never force target IDs, module names, digests or accepted membership.

**First implementation gate and focused acceptance.** Use I1's frozen scalar
results as the reference; the first candidate checkpoint is one bounded native
metadata evaluation of corrected113's ordinary integrated context, with the
same explicit sources, empty ambient environment, offline/IFDfalse/subfalse,
empty builders/max-jobs0 and120second/2MiB bound. Require exact target identity,
kernel/config/dev/source/ZFS/compiler/kpatch identities and producer drv/output
where the reference projected them. All seven input/producer/manifest/header/
framework digests and complete predecessor/ancestor references must equal the
reference; strict release1 canonical+accepted binding and actual generated
manager membership must match `[2,1,1,1,1,1,1]`. This is a gate within the complete
I4 correction package, not permission for another constructor matrix or build.
I1's frozen projection calls the factories with empty argument sets. For the
candidate, route those calls through the same recipe selection used by the real
service; otherwise it would measure the default producer rather than the
corrected consumer. Keep the projection fields and frozen reference unchanged,
and cross-check the actual generated service/manager configuration. Do not pass
a reference target, builder path or digest into the candidate to manufacture
equality. Only a concrete first-gate difference justifies a further focused
metadata checkpoint; preserve failed results.

After that gate, adapt existing core/consumer/entry and service fixtures for the
changed113 contract. Replace the integrated113 fixture's intentional isolation
assertions with preservation assertions, retaining off-target refusal coverage
for genuinely different targets. Model the accepted-first/canonical-successor
prefix using the existing manager fixture; prove it is recognized as the full
active prefix without inserting, removing or rewriting a predecessor. In the
existing pure successor fixture, append a synthetic next descriptor only in the
test namespace and prove it derives its exact predecessor from preserved release7
while all seven preceding identities remain unchanged. No product release8 or
payload is created, and no module is applied. Test a changed target/builder still
refuses the frozen declaration rather than inheriting acceptance by ordinal.

Preserve selected48's exact historical metadata and all other cohort identities;
reuse prior evidence where unchanged inputs support it. Update both catalogue
validators' explicit recipe/file protection and existing input-retention callers
for the selected producer branch. Include the environment and producer-recipe
source in the retained recipe's immutable input protection. Use one finite
affected metadata/unit batch plus syntax/format/hooks, not another full manager
suite for unchanged manager code, VM, kernel/producer compilation or qualification
campaign. Product docs explain preserved113 construction/lineage and adjust the
initial-baseline description; private deployment values remain in controlled
comparisons, not new product golden fixtures. No proof here claims ELF or kernel
admission for a future artifact.

**Logical history (with accepted prerequisite ordering below).** A owns113
catalogue/environment/integration/core/checker and the final shared producer
factory prerequisites. B owns service selection and consumer/manager fixture
corrections; C owns flake planning/retention and its baseline docs.
Advance their patch versions truthfully and consolidate caused corrections into
those owners, preserving old refs. F and the independently reviewed rejected-
insertion fix retain exact patches/messages/authors even if rewritten parent
SHAs change. Do not fold either into pinning or add chronology-only repair
commits. This is the sufficient complete I4 source/check/history package after
lead allocation; publication remains held pending committed checks and affected
independent review. No host/module action, root/capture mutation, deployment or
default-branch integration is authorized.

**113 recipe prerequisite ordering (current-package clarification).** I4 found
that protecting the shared kpatch and numbered-module factory files in A while
editing them in later B makes the ordinary immutable-source check correctly
reject B. The lead accepted the minimal history correction: install the final
`os/packages/kpatch-build/default.nix` and
`os/packages/livepatch-module/default.nix` in A together with retained113.
Move `os/packages/kpatch-build/test-kpatch-cc.sh` with its referencing check phase
so A has no missing source prerequisite. Include only an existing eval-fixture
factory-argument adaptation if needed for coherent A; do not move unrelated
fixture changes on that basis. This moves the complete final factory
adaptation, including its unchanged default branch; it cannot leave part of the
protected blob to a later commit. B keeps service/consumer selection and its
remaining fixtures; C keeps planning/retention/docs. Do not waive protection,
duplicate factories or add a repair commit. Factory-independent fixture changes
remain with their existing owners. Preserve exact final source semantics,
F/fifth patches and all preceding evidence. Reconstruction is released within
I4's existing exclusive package. A/B messages and version history must explain
this dependency closure correction truthfully; no separate user approval is
needed and publication remains held.

The same prerequisite closure includes the private `bindNativeTools` local
binding and its forwarding at the two existing service factory calls in
`os/modules/services/livepatches/default.nix`. Without that forwarding, A's
matching113 target selects the new factory defaults and fails the unchanged
strict compatibility declaration before B. Move only those argument-selection
lines into A. Keep the existing `pkgs.callPackage` receivers there; B still owns
their change to selected `kernelPkgs`, compatibility handling and other consumer
wiring. This completes the already accepted coherent-A dependency closure,
without changing the final tree, public API, guards or verification scope.
Record the split in A/B commit explanations and the history packet. No new
native check or constructor/reference repeat follows from this ownership move.

The first candidate metadata gate passed per I4: exit0 in52.357seconds,
35,425bytes. The target, builder, source definition, kernel/config/dev/ZFS,
tools, strict compatibility and actual manager projection equal the accepted
staging-integrated reference. All seven producer drv/output and digest/lineage
fields match, including actual service-producer projections and variant counts
`[2,1,1,1,1,1,1]`. Matching helper retention is the intentional runtime closure
addition. Controlled candidate/gate evidence is under
`cleanup-old-solution/retained113-correction-tsnz2k9n`; no reference repeat or
build occurred. The lead accepted this milestone as reported, pending ordinary
final receipt inspection. This establishes the constructor gate, not compilation
or admission; I4 continues the already allocated finite affected fixture batch.

**Implementation handoff, pending acceptance/review.** I4 reports canonical
head `c4a9cc5c5c26ef1429c369fa1339e1a87ba7f582`, tree
`4be364c8d6054b65b5310cc3afcfdc11a0af891d`, on the retained f2b3 base.
A-v9 `3591ee08`, C-v3 `c9a43d48` and B-v6 `429f3012` implement the accepted
owner split, including A's two private service forwards before B's selected
package receivers. F and the rejected-insertion fix retain messages, authors
and patch content with necessary diff metadata changes. The first constructor
gate remains applicable; affected consumer/core/entry/four-manager/historical48
checks and all five hooked commits passed per I4, and the final tree equals the
tested tree. The canonical update from expected8d839 completed; I4 released
its Git window and joined all commands. Exact evidence is in the existing
controlled directory above, `pinned-history-reconstruction.md` under
"2026-12-08 Retain deployed 6.12.113 construction and lineage", and
`pinned-review-packet.md` under "Retained113 correction: affected review packet,
2026-12-08". This records the implementation owner's result; lead acceptance
and independent review remain next. Publication is held. No reference repeat,
build, runtime or deployment is claimed.

### Historical48 partial-module symbol context: sufficient correction brief

**Scope and causal evidence.** The current reference is published
`e696b4d0efb16135d14a2c88432008f7ca7814bb`. I1 owns the original qualification
evidence in `cleanup-old-solution/qualification-e696-48057179054`; its complete
producer log is 34,436,546bytes, SHA256
`0ab95958134b5a0bbedff903b7bfa002918644926b527c5c10f8d7ab8f5e6433`.
It fails in the original/unpatched build before patched-source compilation:
original-source `build_targets 0` builds
`vmlinux`, then only `fs/nfsd/nfsd.ko` and
`net/sunrpc/auth_gss/auth_rpcgss.ko`. The second invocation fails MODPOST on
exports from modules outside that set. Patched-source compilation was not
reached; earlier transient patch validation/application is not excluded. The
subsequent direct read established that the named original dev
symbol table was unavailable on the runner; its entries and CRCs remain
unobserved. Missing drv/table evidence does not justify another provenance
campaign or a claim that the exports are absent.

The exact selected Linux source `5bbd15d9e42bca0ca4a8d102f5ea95cc71803e44`
settles the relevant consumption defect. Its `Makefile:1911–1936` builds the
single-module order from only requested objects. Its
`scripts/Makefile.modpost:73–139` in-tree path reads `vmlinux.o` and that order;
it does not import the copied full `Module.symvers`. `KBUILD_EXTRA_SYMBOLS`
is consumed only in the external-module branch. A bare extra-symbols make
argument therefore cannot fix this in-tree invocation. The original producer
had already required the target table, copied it, compared it to the selected
input and checked for vmlinux records before entering kpatch. The source's
SUNRPC, lockd and grace files export the reported symbols; their Makefiles and
the retained exact original config select those providers as modules. This
establishes an omitted dependency-export context, without claiming inspection
of the failed table's actual entries. Missing entries in the actual table must
still fail qualification, not trigger a synthesized symbol or warning fallback.

**Small owning correction.** Keep the kernel recipe, source/config/dev/tool
outputs, modular NFS and in-tree loadable ZFS unchanged. Add one private
recipe-derived kpatch factory argument, default false (for example
`preserveTargetSymvers`), selected only by `historical-9e13`. Add a separate
optional patch after existing kpatch patches; do not edit common patch0002 or
the frozen retained113 branch. The selected patch extends its existing grouped
target function, with no public option or duplicate builder. No numbered module
factory change is required: that factory already supplies the exact target
table and verifies its prepared copy.

Before the first build, and after kpatch initializes its temporary directory,
save the prepared full target table under a distinct temporary filename. Keep
it separate from kpatch's existing original-phase `Module.symvers` capture.
For the in-tree explicit `.ko` group, derive the dependency table by excluding
`vmlinux` and the requested module owners (target paths without `.ko`) from
column3. Preserve complete remaining records, including CRC, export kind and
namespace; do not select a list of symbol names or invent dependency targets.
Never import stale target records for the objects actually being rebuilt.

Use the existing make `MODPOST` override for this grouped invocation only. A
small temporary executable delegates to the real
`$BUILDDIR/scripts/mod/modpost`, adding its existing `-i <dependency-table>`
argument and preserving all received arguments and exit status. The command
line make override propagates to `scripts/Makefile.modpost` without changing the
target kernel sources or configuration. Keep its file executable and its paths
quoted; do not override MODPOST globally, compiler selection or later external
livepatch linking. The real modpost tool is prepared by the normal build.

Apply the same context to original and patched grouped builds. Before each
group, remove only its temporary generated `Module.symvers` so modpost must
regenerate it instead of appending to a previous merged output. After a
successful group, append the unchanged dependency records to the newly emitted
table. This is necessary because `modpost.c:2053–2069` excludes imported
`from_dump` providers from its output. It also supplies complete context to
kpatch's later symbol/CRC comparison, diff extraction and external module link.
Use normal `modpost -i` validation; duplicate, malformed and unresolved records
must not be hidden with deduplication, invented CRCs or warning suppression.
Failed make/modpost/filter/copy/merge commands stay nonzero. Preserve kpatch's
existing original/patched warning contract; add no `KBUILD_MODPOST_WARN` use.
Do not broaden the selected patch to out-of-tree or full-`modules` builds:
their existing paths remain unchanged when no explicit in-tree `.ko` group
needs this context. Keep the target snapshot and dependency table in the
existing cache/temporary directory for both phases and failure diagnosis.
The existing build log retains the invocation; do not claim the current
producer output retains table bytes merely because it records a cache-tree
listing. Any failed-attempt table capture belongs to the separately allocated
qualification evidence, not a new producer evidence format.

**Selection, identity and history.** A owns the private selected-build binding,
final optional kpatch factory/patch/test prerequisites and ordinary recipe
source protection. Shared kpatch factory bytes are already protected by
retained113, so finalize them in reconstructed A; later commits must not mutate
that protected blob. Include the two new files in historical recipe source
protection. A's existing service prerequisite forwards this additional private
argument only at the kpatch call. B retains actual selected-package service
wiring and consumer-fixture assertions; C forwards the argument through both
flake kpatch callers and retains the new finite source inputs. Fold caused
changes into truthful A/C/B versions; preserve F and the independent rejected-
insertion fix, previous refs, failures and protected artifacts. No sixth repair
commit or checker waiver is needed. A source comment or patch explanation owns
the build-context rationale; amend target48 documentation only if its supported
producer behavior would otherwise be misleading.

The default false branch must produce exactly the previous derivation, including
unchanged generated strings and checks. Retained113 therefore keeps all seven
target/kpatch/producer/manifest/header/lineage identities and accepted first
variant; no compatibility declaration changes. Historical48's selected kpatch
path changes, so its ordinary derived producer/input/module identities must
change naturally and be requalified. Preserve the authored release,
payloadRevision, payload bytes and target identity; do not renumber or force a
digest/name. This does not authorize adoption of a previously loaded different
module or alteration of the failed attempt's state.

**Finite quick acceptance, implementation owner after lead allocation.** Use
one affected batch in the declared environment with empty ambient overrides:

- A focused shell fixture against the prepared patched kpatch functions and
  normal make dispatch, using tiny fake module/modpost commands, must exercise
  both phases, input-table preservation, exclusion of rebuilt owners/vmlinux,
  CRC/namespace retention, regeneration on repeated invocation, original-table
  absence and propagated nonzero modpost status. Prove nonselected/default,
  full-module and out-of-tree paths retain their existing dispatch. Reuse the
  current kpatch shell-fixture style; no new runner/framework. Expected seconds,
  bounded at30seconds; syntax and patch application checks are included.
- Existing core/consumer/entry metadata fixtures prove historical48's exact
  kernel/config/dev/source/compiler identities unchanged, only its selected
  builder/producer changed, real service and planning use the same binding, and
  other cohort/default builder identities stay unchanged. Compare retained113
  with the already frozen accepted oracle, including all seven producer
  drv/outputs/digests/lineage and actual manager accepted membership. No reference
  evaluation repeat or host query. Use the existing offline/IFDfalse/subfalse,
  empty-builders/maxjobs0 controls and at most120seconds/2MiB per required
  metadata context; stop on a concrete mismatch or missing input.
- Run affected entry-source protection tests, existing shell command-boundary
  checks where inputs changed, syntax/format and ordinary commit hooks. Reuse
  unchanged manager/ELF fixture results; no full manager/core/native campaign.

These checks prove orchestration and identity preservation, not successful
real compilation or target-table export contents. Commit and independently
review the complete affected source/history before longer verification.

**Later actual-producer qualification, separately allocated.** The smallest
existing realization route is the ordinary selected
`livepatch-release-6_12_48_1` package, or the existing discover/capture path with
`--kernel-version 6.12.48` selection. Capture takes an exact final-head plan and
the normal producer attribute, not a custom build expression. Plan the exact
dependency closure first on the responsible existing runner; stop if it would
introduce an unallocated kernel/toolchain derivation build. Kpatch's own original
and patched source compiles are inherent producer work and must be stated as
such. One producer attempt should have a45minute initial ceiling with phase
progress reassessed after15minutes; stop at first new failure and preserve the
complete original log and selected table/config context. No automatic retry,
extra kernel matrix, VM or admission step follows. Successful original and
patched builds plus the unchanged ELF/closure inspection are the producer gate.
They still do not prove kernel admission or old-boot livepatch operation.
No build, dispatch, host/module action, root change or publication is authorized
by this design package; the lead allocates implementation and later verification.

**Release and allocation.** The lead accepted this sufficient brief and assigned
the complete implementation/check/history package to I4 as
`ad405c68-4f16-4e8d-a2bd-74f51e33b2a7`, turn
`01a255e1-a3fe-7701-9281-c8fb4ef0e83b`. No source-design gate remains. The
phase-wording correction above changes neither the source distinction nor the
implementation boundary and does not delay I4. Actual producer verification
remains separately allocated after checks/review; original table contents stay
unobserved. The architect retains concrete-deviation clarification ownership,
with no duplicate inquiry or new native check.

**Implementation handoff, pending acceptance/review.** I4 reports canonical
head `3d64fa0fb2a5195d1e2d1d47265be488c66d290b`, tree
`e6fd819934b066669d5667a2e38310d6c84c6318`, on unchanged f2b3.
Owners are A-v10 `51db3eda`, C-v4 `dd144e8d`, B-v8 `8fa0f723`, F `538bd4dc`
and R `3d64fa0f`. The optional context patch/fixture, actual service and both
flake callers, and recipe protection are implemented. Per I4, the complete
retained113 oracle and historical48 kernel/config/dev/source/tool metadata
remain exact; the default native kpatch is unchanged and historical48's
selected builder/producer identity changes naturally. The finite affected batch
and all five hooks passed. Canonical reconciliation was verified, the Git
window released and all commands joined. Controlled receipts are under
`cleanup-old-solution/historical48-symvers-w_uxlscw`. The owning patch contains
the durable rationale; existing target documentation limits need no change.
The design opening already uses the corrected original/unpatched versus
patched-source compilation wording. This records the implementation owner's
result, not independent review or real-producer qualification. Actual table
entries/CRCs remain unobserved; no build or admission is claimed. Lead acceptance
and affected review are next; design work stays parked absent findings.

**Exact prerequisite disposition after the stopped producer dry-run.** The
source/evidence-only follow-up matched current3d64's four planned Linux/config
derivations directly to the accepted historical constructor. Evidence in
`cleanup-old-solution/producer-3d64-glh0dmb_` and the existing historical48
constructor/core receipts was verified ignored, untracked and mode0600 under
mode0700 directories before reading. No new evaluation, host/cache query or
build was needed. Exact private paths remain in those records; the mapping is:

| Pending prerequisite | Accepted `historical48-inputs-pg0t1szx/constructor.json` binding | Why required |
| --- | --- | --- |
| Plain Linux configuration | `plain.configRecipe.drv` / `out` | Configures the unchanged plain kernel used for ZFS's configure tests. |
| Plain Linux, both normal outputs | `plain.kernel.drv` / `out` / `dev` | `boot.kernelForBuiltinsConfig`; its dev source/build tree is passed to the historical ZFS preparation. |
| Integrated Linux configuration | `target.configRecipe.drv` / `out` | Runs the same request text after ZFS source integration; distinct prepared source makes this a distinct config derivation. |
| Integrated Linux, both normal outputs | `target.kernel.drv` / `out` / `dev` | The actual selected kernel and livepatch dev input, with in-tree loadable ZFS. |

All four drv identities match exactly. The runner's actual producer manifest
also matches accepted target output/dev/config/source/ZFS identities, and its
whole producer/manifest matches the tested3d64 result. The preserved core
comparison binds the same original nixpkgs, source, config and tool construction.
There is no unexpected extra kernel or configuration variant in this plan.

The dependency chain is source-supported: current `os/modules/config/kernel.nix`
selects the plain `kernelForBuiltinsConfig` for `zfsBuiltinPkg`; the exact old
`os/packages/zfs/default.nix:199–203` configures against its `kernel.dev` source
and build trees. Old `linux/manual-config.nix:178–187` copies that prepared ZFS
source, and the historical adapter uses this prePatch for its integrated config
as well. The final producer requires the integrated source/config/dev/vmlinux/
Module.symvers and ZFS preparation. Old manual-config defines both out/dev and
builds the kernel plus modules before installing dev; requesting dev does not
turn this into a cheap headers-only build.

The existing reconciliation establishes final dev/config/out/ZFS preparation
unavailable on this runner, with vmlinux/symvers absent there. Source is valid;
the compiler is presently absent but proposed as a cache substitution, not a
compiler build. The ordinary dry-run proposes no substitute for the four exact
Linux/config prerequisites. This is expected selected-input provisioning under
the observed runner/cache policy, not an avoidable construction error. It does
not establish why earlier outputs disappeared, or their absence from every
possible location. Protected runtime outputs and earlier build receipts do not
supply dev/preparation bytes; no further historical/cache search is required.

**Smallest provision choice for separate lead allocation.** On the same
responsible runner and exact transferred3d64 source/lock, provision the exact two
config outputs, both out/dev outputs of each named kernel drv, and the matching
ZFS preparation output using ordinary Nix derivation output selectors. Let Nix
order the accepted dependency chain and substitute from the configured trusted
caches first. Retain require-sigs and the existing trust policy. The frozen
reference and current plan provide the exact selectors; no custom constructor,
pin, source, config or compiler variant is needed. The fixed ZFS source,
historical util-linux helper, installkernel and config-builder text derivations
are expected dependencies already visible in the plan. Do not start the kpatch
or real producer in this prerequisite stage. Stop if a fresh admission plan
requires a different kernel/config identity, an unallocated compiler/toolchain
build or an unexplained additional dependency.

Keep the admitted32cores/max-jobs1/empty remote builders, with normal monitoring
and a fresh launch-time headroom check by the allocated owner. The prior receipt
reported ample RAM and about174GiB free on the shared store/scratch filesystem;
those mount figures must not be added together. Budget one120minute prerequisite
attempt, checking phase progress at15minute boundaries; this is a limit, not a
duration prediction. Stop on first failure, material resource-pressure warning
or limit expiry, retain complete logs and successful outputs, and report rather
than retry. Two full modular kernel builds are the costly part; configuration
generation and ZFS configure preparation are separate prerequisites.

Register ordinary roots for successful plain/integrated out+dev, both configs,
ZFS preparation and their finite selected source/tool inputs before releasing
build ownership. Use the existing attempt's owned root area, with no dangling
roots or changes to original protected artifacts. Retain these outputs through
producer qualification and its disposition. Cache provision must include both
dev outputs and configs/preparation, not only the runtime image or future
producer output. The existing kernel workflow and `kernelCacheToplevelModule`
already retain these roles via kernel-dev, kernel-for-builtins-config-dev and
kernel-build-inputs; no new CI design is needed. Any cache copy/publication uses
the existing authorized cache process and remains separately lead-sequenced.
This focused provision does not require the full kernel matrix or an OS toplevel.

Before resuming the already bounded producer package, verify exact output paths
and readable final vmlinux, Module.symvers, module linker script and config.
Compare the realized integrated image/config with the retained original hashes;
record actual symbol-table/hash evidence now available. If bytes differ, keep
the evidence and report the discrepancy rather than claiming reproduction or
changing inputs. There is no original dev-byte baseline to claim recovered.
Existing source review, quick checks and full113/48 metadata identity proof
remain valid: provisioning changes availability, not source. Real producer
compilation and later kernel admission remain separate unproved gates. The
earlier no-kernel allocation caused the correct stop; it is not a permanent ban
on these justified responsible-runner prerequisites. Lead allocation is the
only remaining dependency; no new user evidence or design inquiry is needed.

## CI toplevel coverage for livepatch prerequisites (2026-12-08)

**Sufficient implementation brief; lead accepted C ownership.** The user now
requires these inputs to be built and uploaded by push CI as part of its
toplevel. This supersedes the manual responsible-runner provision recommendation
above, including its claim that no CI change was needed. No manual provision
was launched. The earlier exact prerequisite mapping and failed-plan evidence
remain valid. I4 owns implementation, focused checks and history from reviewed
head `3d64fa0fb2a5195d1e2d1d47265be488c66d290b`; D owns this brief and concrete
design clarifications only. Publication remains lead-sequenced after review.

**Missing edge, established from committed source.** The main workflow's
`build` job runs `make OUTPUT=ci-toplevel toplevel`
(`.github/workflows/ci.yml:142`, `os/Makefile:29`). This selects
`packages.x86_64-linux.ci-toplevel`, whose `ciQemuSystem` currently attaches
`kernelCacheToplevelModule` only to its ordinary default QEMU configuration
(`nix/flake/packages.nix:30`), normally stable 6.12.121. The workflow then copies
the exact resulting `BUILD_OUT` with `nix-copy-closure --to` and retains its cache
profile generation. It does not select historical48's versioned toplevel.
The separate kernel workflow builds all registered revisions/modes, but an
ordinary feature push does not match that workflow's staging-only push trigger.
Thus adequate retention in a versioned output does not establish retention in
the root actually built and uploaded by main CI.

The existing finite list at `nix/flake/outputs.nix:172` already selects both
plain and integrated kernel outputs/dev outputs, both generated config outputs,
the selected ZFS preparation, selected kpatch and finite source/tool inputs.
The prior controlled constructor and runner-plan records identify those exact
historical48 paths; reuse them without another reference evaluation or query.
Both Linux builds are legitimate prerequisites: plain dev prepares integrated
ZFS, and the integrated dev/config feed the producer. Protected runtime outputs
alone do not supply dev or preparation bytes. No pin/config/tool correction is
indicated by this cache-selection defect.

**Smallest source change.** In `nix/flake/outputs.nix`, extract that existing
list into a private function of the selected system config/lib. Preserve its
selection, ordering/deduplication, source path interpolation and string context.
Use the function in the existing module without changing its kernel-dev,
kernel-for-builtins-config-dev or numbered kernel-build-inputs symlink behavior.
Do not export a public helper, change the input recipe or retain a recursive
bootstrap graph.

Reuse the already existing `mkLivepatchContext` systems and catalogue-derived
kernel-version set to return a private aggregate of those finite inputs. The
current ordinary contexts are 6.12.48, 6.12.113 and 6.12.120; this is the existing
producer selection, not every kernel revision/ZFS mode or a new selection list.
Keep its packages, qualification and batchChecks unchanged and lazy. In
`nix/flake/packages.nix`, add this aggregate to **ciQemuSystem only**, using
`system.extraDependencies`, alongside its existing default-kernel cache module.
Preserve normal `toplevel`, QEMU, ISO, per-kernel outputs and aliases. Do not
attach the livepatch target systems' toplevels, manager outputs, qualification
captures or actual livepatch modules. Those systems include real producers via
the enabled service; depending on them would make prerequisite caching depend
on producer success. The existing finite helper does not select these producers.

The native publication edge is already supported:
`os/modules/system/activation/top-level.nix` passes `extraDependencies` as a
file and copies it into `$out/extra-dependencies`. Context-bearing output paths
there become actual store references. The existing recursive closure copy then
uploads them along with their runtime dependencies. Retain `pathReference`'s
interpolation for native paths; `toString` alone is not equivalent. Merely adding
build inputs, drv metadata or context-free path text would not meet this contract.
No cache endpoint, signing/trust policy, profile operation, workflow trigger or
upload command needs to change. Normal CI must finish its toplevel build before
the existing copy step can publish the closure.

**Focused acceptance/check package.** Add one small native evaluation fixture
under `tools/` for the actual exported CI package, with inputs supplied through
the existing declared environment/locked source. Do not add a checker framework
or product API. The fixture should use the existing system constructor and
ordinary livepatch modules to obtain expected roles, then inspect the exported
CI derivation's actual retained arguments/context, rather than only testing the
private helper or source substrings. Combine this with the existing metadata
receipts in one bounded no-realization batch:

- Assert historical48's exact plain/integrated out+dev, both configs, ZFS
  preparation, selected source/recipe trees and finite native tools are retained.
  Compare the exact role paths against the already accepted constructor/current
  core records, including the selected symvers-aware kpatch. Assert all existing
  catalogue contexts contribute their finite inputs, without adding other modes.
- Check context/output selectors on the actual `ci-toplevel.extraDependencies`
  and top-level derivation input metadata, including both `out` and `dev` for
  each historical kernel. Confirm the top-level builder copies that field into
  its output. Assert no real producer output or target system toplevel was added
  by the aggregate. JSON audit strings alone are insufficient context proof.
- Compare the affected per-kernel retention commands/list to the prechange
  source projection so extraction preserves their reference behavior. Check
  ordinary non-CI toplevel retention is unchanged. No full kernel matrix is
  required: historical48 and retained113 exercise the special sources, while
  ordinary catalogue/default selections exercise recipe-v1.
- Compare actual exported livepatch producer drv/out and manifest/target fields
  against existing accepted receipts: historical48 unchanged from 3d64; all
  seven retained113 producers/digests/lineage and accepted-first membership
  unchanged. Reuse prior core/consumer proofs where their actual inputs remain
  exact; do not re-evaluate the frozen historical/staging reference. No manager
  behavior or payload/declaration checks need repeating for untouched sources.

Use empty ambient configuration/qualification/kernel overrides, the retained
declared sources, offline evaluation, IFD/substitutes/builders disabled and no
realization. Budget one related metadata batch up to five minutes with a bounded
output; stop on first unexpected identity, missing context/output selector,
producer dependency or acquisition/build request. Diagnose that concrete failure
before any rerun. Run affected Nix formatting/diff checks and ordinary hooks;
no kernel/tool/producer build, VM, full suite or CI operation in this package.
An evaluation proves the selected dependency/reference construction, not that
currently missing bytes are already built or uploaded.

**History and durable explanation.** Fold the helper, actual CI consumer edge,
focused fixture and a short correction beside the existing cache-retention
paragraph in `docs/os/kernel-updates.md` into next C version. Explain there that
main ci-toplevel also retains the registered livepatch targets' finite inputs,
while the separate kernel workflow covers the full registered revision/mode
matrix. Keep incident paths, timing and one-run evidence in session records.
A is unchanged; B/F/R transplant without semantic/message changes. No immutable
factory source changes, guard exception, payload/release renumbering or repair
commit is required. Preserve exact prior backup and complete-history evidence.

**Execution and residuals.** After implementation/checks/review, publication and
GitHub Actions remain lead-owned. The normal main CI build will now require the
missing exact prerequisites and publish their actual runtime closure through its
existing copy/profile steps. Its existing build timeout/resource policy applies;
two historical modular kernel builds are a real first-population cost, not a
local manual workaround. On failure retain the original log and classify the
first failure; do not infer cache publication from a successful evaluation or
partial build. The later exact CI output closure and successful upload/profile
receipt must establish that both kernel out/dev pairs, configs and preparation
were actually retained/copied. No new remote/cache read is required to release
this source brief.

Qualification is a separate push workflow and can run before main CI finishes;
this change does not add cross-workflow ordering or promise the first parallel
qualification attempt substitutes already-published inputs. Lead sequences any
later producer verification using the completed cache-population result. Actual
producer success, realized image/config equality, original dev bytes and kernel
admission remain distinct evidence limits. Keep signing/trust, all existing
protected roots/captures, unrelated cohorts and persistent resources unchanged.

## Mechanical refresh onto moved staging (2026-12-08)

**Sufficient brief.** Preserve reviewed feature head
`0c9a717bfe323ae86c6d75156b8195533b3f2072` and replay its five logical patches
from base `f2b3b9820d7b4d59a28d2b11a506b3ab098bba70` onto the already-local
`28f31fdb8af68ae522c246f1a333f37f33e94b58`. The user already directed refresh
onto current staging. Publication stopped before push and remains lead-owned.
D inspected local committed sources only; I4 owns backup, isolated replay,
affected checks/hooks, evidence and strict expected-old canonical CAS in the
lead-allocated window. No new feature behavior or owner version advance is
needed from the established incoming change.

**Actual input and consumers.** There is one incoming commit and only one lock
node changes: `nixpkgsContainerStable.locked` advances from
`dd3cfcafd3168dacca0c76edcb40f60247041ade` to
`c8885d2a398f53541d10ffc942829889bb43c941`, with the recorded timestamp and
`sha256-XLk/3XG8HewsCup96zvoSelliDgIY5J/uQJTBHFRLLk=`. Its original
`NixOS/nixpkgs/nixos-26.11` selector, all root edges and every other lock node
are unchanged. Preserve this incoming selection exactly; do not fold a pin
update into A/C/B/F/R or regenerate unrelated locks.

`nix/flake/containers.nix` passes this input's packages, lib and locked node to
the 26.11 minimal and impermanence template systems. Consequently
`template-26_11` and `template-impermanence-26_11` can change package/config/image
derivations. The release selector still selects the unchanged 26.11 module;
its actual option compatibility must be checked against the new guest input.
`tests/fixtures/nixos-container-releases.nix` binds the real 26.11 module and
standalone-copy fixtures to that same role. Primary stable templates remain
26.05 and unstable remains its existing input; this is not a host nixpkgs update.

There are two indirect effects that prevent blanket derivation equality claims:

- `os/lib/nixos-container/template-flake-lock.nix` copies the complete source
  lock graph into generated guest locks. Every route's generated lock changes,
  including primary stable and unstable; tarball derivations may therefore
  change although their selected package input did not. The existing template
  fixture verifies the copied graph, selected role and aliases.
- `os/modules/installer/cd-dvd/channel.nix` copies the project `flake.lock` into
  the registered channel source; QEMU/CI enables this module. Channel/system
  outputs and source-version labels legitimately change on refresh. Native
  source-root references may also change with the containing checkout snapshot.
  Do not force old complete system/CI drv or entire context-map equality.

**Feature dependency boundary.** Host `vpsadminosSystem`, `mkLivepatchContext`,
CI finite-input aggregation and livepatch tools select primary `nixpkgs` and
the unchanged per-kernel build definitions. Historical48 uses its exact d2ed
pkgs and 9e13 recipe sources; retained113 uses its exact independently declared
pkgs/overlays/factory bindings. None selects `nixpkgsContainerStable`.
`nix/flake/dev-shells.nix` selects primary nixpkgs, the existing OS overlays and
netlinkrb/ruby-lxc; the overlay constructor has no containerStable edge.
The host test framework likewise uses primary nixpkgs. The separate persistence
fixture selects fixed 25.11, primary 26.05 and unstable, not this new role.
No kernel configuration, toolchain, selected ZFS mode, producer, payload,
accepted variant, manager or cache-root selection change is indicated.

Reuse the retained declared hook environment mapping only after checking its
selected role graph, constructor/overlay files and source-path construction
against these unchanged dependencies. A whole flake-lock hash is different;
that alone does not require full environment re-projection. Conversely, equal
file bytes do not prove equal native source context when two different loading
methods are used. Preserve the existing valid construction/mapping, and report
an exact context discrepancy if found rather than silently switching tools.

**Finite affected checks.** Following the pure replay, I4 runs one bounded
metadata batch (up to five minutes, stop on first unexpected failure), with
empty ambient overrides, offline evaluation, IFD/substitutes/builders disabled
and no realization. Reuse the established CLI and source-loading method.

1. Reuse `tools/test-ci-kernel-inputs.nix` against the actual refreshed exported
   flake. Its context/required-output assertions must pass, including both
   historical kernel out/dev pairs, both configs, ZFS preparation and no added
   producer/system edges. Compare historical48 target/producer and all seven
   retained113 identity/manifest/lineage projections and accepted membership
   to I4's accepted `ci-input-retention-bnj00re5` results, not a new historical
   reference evaluation. Compare logical retained roles; explain source-root
   changes rather than equating whole CI/system outputs.
2. Use the existing container template evaluation with a projection of
   `inputLocks` for all routes, `aliases`, and `images."26.11"` plus
   `images."26.11-impermanence"`. This covers the full generated lock-graph
   propagation and both directly affected image/guest constructions without
   building images or running the historical release matrix. For the existing
   module fixture select `realReleases."26.11"` and `groupedSyntax`; for the
   standalone fixture select `"26.11"`. These are projections of existing
   fixtures, not a new test harness or product change.
3. If the single new locked c888 source is unavailable to that offline batch,
   report that exact role/rev/hash prerequisite for ordinary owner allocation;
   do not substitute the old guest input, fetch a matrix or classify missing
   source as a compatibility assertion failure. No remote/build action is
   supplied by this design brief.

Run ordinary hooks for the replay and final diff/format/history checks. Reuse
unchanged core/consumer, symvers fixture, rejection-manager and prior review
evidence within their proven inputs; no full suite, kernel/producer compilation,
VM, runtime, old-reference repetition or cache-provision campaign is indicated.
If the changed guest input causes a real failure, return its exact assertion
and source boundary before changing a feature owner or broadening checks.

**History, review and publication.** Preserve A-v10, C-v5, B-v8, F and R patch
bytes, complete messages, versions and authors under new parents, allowing only
mechanical object/hunk-context changes where necessary. Record dated exact0c9
backup, five-owner range comparison, incoming lock preservation, tested final
tree and canonical expected-old CAS. No migration or product-doc change is
required for this mechanical refresh. A real conflict or behavioral correction
returns to D/lead with its concrete owner; no guard bypass or arbitrary repair
commit. Independent affected review must cover the incoming role/consumer
assessment and final five-patch equivalence; prior0c9 review is not an automatic
final approval.

Qualification planning/capture binds source revision and full lock hash
(`tools/livepatch/ordinary-coverage.nix`, capture/verify scripts). Existing
captures and CI results retain their original identities and cannot be relabeled
as refreshed-head evidence even if target/producer metadata is exact. Normal
push CI will use the refreshed source and lock; cache population and admission
remain unproved until their actual results. Lead resumes publication only after
acceptance/review and fresh target equality. No manual runner builds, root
release or persistent-resource operation is part of this refresh.

## General catalogue coverage in main CI (2026-12-08)

**Sufficient brief; lead accepted the selection boundary.** The user's clarified
requirement is general kernel build-input coverage, whether a livepatch is
registered or not. The earlier livepatch-catalogue eligibility was too narrow.
Keep the general `kernelCacheInputs` helper and ordinary CI closure mechanism;
replace only the source of the additional selections. D owns this brief; I4
implements after lead allocation. The moved-staging replay and source evidence
remain valid, including the verified c888 container input. Its interrupted
actual-CI evaluation is not a pass and must not be resumed against old source.

**Finite source-defined scope.** `available-kernels.nix` loads all records in
`os/packages/linux/catalog`. `lib.kernelBuilds` already enumerates every recorded
build revision; `kernelCiQemuSystems` already constructs each in both
`boot.zfsBuiltin` modes. Current source has eight records (6.12.48, 6.12.113,
6.12.117, 6.12.118, 6.12.119, 6.12.120, 6.12.121 and 6.18.49), each revision1:
16 existing contexts. Main CI must retain the finite inputs from all of these
existing contexts. Do not copy this list into product logic, add another matrix,
use expiry dates as a filter, or require livepatch membership. Future revisions
and ordinary catalogue retirement follow the existing enumeration automatically.

**Minimal source/interface change, C ownership.** Pass the private
`kernelCacheInputs` function from `nix/flake/outputs.nix` into its existing
`nix/flake/packages.nix` import. In packages.nix, build the additional
`ciQemuSystem.system.extraDependencies` list by applying that helper to the
config/lib of each existing `kernelCiQemuSystems` value and deduplicating the
result. Reuse that map; do not construct another set of product systems.
Remove the `kernelBuildInputs` retention field from `mkLivepatchContext`.
Its actual livepatch packages, plans and checks remain unchanged. The helper
stays private, and its finite selection/path-context logic remains unchanged.

The aggregate reads kernel/build/config/package fields only. Never aggregate
`system.build.toplevel`, manager outputs or real producers. Do not force all
target system/manager configurations merely to obtain prerequisite roles.
Per-kernel cache modules, their symlinks, revision/mode attrs and version-only
aliases remain unchanged. Ordinary non-CI system closures remain unchanged in
selection/retention. Kpatch inputs keep their existing service-enabled condition;
that condition cannot gate kernel/config/dev/source/tool/ZFS retention.
External mode selects `boot.kernelPackages.zfs`; integrated mode selects
`boot.zfsBuiltinPkg`, including historical48's actual in-tree loadable provider.
For each mode retain both selected and plain kernel out/dev/config roles, even
where paths deduplicate, plus the helper's finite native inputs and source trees.

The publication edge remains `ci-toplevel.extraDependencies` copied into the
actual output by the system builder, followed by ordinary `nix-copy-closure`
and the existing profile step. No workflow trigger, signing/trust, cache
endpoint, configuration/pin, compiler, producer factory or kernel recipe changes.
Additional cold-CI kernel builds are an intentional consequence of general
coverage; it is no longer limited to the three livepatch targets. Normal
Actions performs that work. No manual runner build or recursive bootstrap
retention is introduced.

**One finite affected check package.** Adapt the existing
`tools/test-ci-kernel-inputs.nix`, retaining its actual exported CI field and
derivation-context checks. Build expected selections from `flake.lib.kernelBuilds`
and the two existing ZFS modes, using ordinary QEMU kernel selections for expected
roles (no livepatch test module for general eligibility). Assert all16 current
selection-role sets are present with real output selectors in the exported
CI `extraDependencies` and its derivation input context. Treat selected source
paths as context-bearing references, not JSON text alone. Cover selected/plain
out/dev, both configs, correct per-mode ZFS, source/recipe trees and tools. Keep
the builder copy assertion and existing real-producer/system-output exclusions.
Exclusion testing must not require constructing all16 complete target toplevels.

Explicitly select a catalogue kernel absent from the livepatch catalogue and
prove both modes' roles reach the actual CI field; several current entries
qualify, including 6.12.117. Derive that representative from the two existing
catalogues rather than hardcoding a new production eligibility list. This must
be a positive actual-output/context assertion, not only a source-text check.
Maintain the existing historical48 and seven retained113 producer/manifest/
lineage/membership projections separately from general coverage. Compare them
to accepted prior receipts; do not evaluate frozen historical references again.
Preserve selected historical kernel/core identities and both modes' prior
retention semantics; new total CI/system drv equality is not an acceptance rule.

Run the revised actual-CI fixture and the still-pending narrow moved-staging
container/template/module projections from the previous section as one bounded
metadata batch, up to five minutes, under the retained declared environment,
empty ambient overrides, offline/IFD-disabled/substitutes-disabled/no-builders
controls. Reuse verified c888 materialization/hash and the prior pure replay/
hooks evidence for their actual scope; no new fetch or old-source evaluation.
Stop on first unexpected role/context/identity mismatch, missing required source
or realization request and diagnose that concrete gap before repeating.
Complete changed-file formatting/diff checks and ordinary owning commit hooks.
No kernel/tool/producer build, full suite, VM, runtime or CI operation is part of
implementation checks. Preserve the prior reader TypeError and intentional
exit130 separately from assertion outcomes.

**History and documentation.** Fold selector wiring, fixture and correction of
the existing livepatch-only paragraph in `docs/os/kernel-updates.md` into C-v6.
Explain general catalogue/revision/mode input coverage of main CI and its
prerequisite-only references; the separate kernel workflow retains its existing
per-selection outputs and profile behavior. Lead applies final prose. No
product registry/API or repair commit is justified. Reuse the isolated five-patch
replay onto28f31 as preparation; retain exact0c9 backup and canonical expected-old
CAS discipline. A-v10/B-v8/F/R remain exact patches/messages/authors under new
parents. Only C advances for this substantive correction. Independent affected
review and final publication remain lead-owned after tested-tree/history proof.
Protected original artifacts/roots, persistent resources, exact48 core and all
seven deployed113 identities remain unchanged. Actual cache availability and
producer/kernel admission await their separate normal Actions/runtime evidence.

**Returned exact source prerequisite.** I4 subsequently reported that the
previously verified c888 containerStable source path is no longer present.
The earlier successful materialization/hash receipts remain evidence of that
attempt, not proof of current bytes; no disappearance cause is established.
The new metadata batch stopped before native evaluation. This requires no
selector, fixture, pin or environment change.

Lead allocated the exception directly to I4 as
`2044f2df-6129-49b6-9631-2c2a37132e9d`: restore only
`nixpkgsContainerStable` revision
`c8885d2a398f53541d10ffc942829889bb43c941`, expected NAR hash
`sha256-XLk/3XG8HewsCup96zvoSelliDgIY5J/uQJTBHFRLLk=`, using the prior recorded
ordinary fixed-source materialization route. Bound this to one attempt up to
three minutes, followed by its existing independent hash/validity check and an
ordinary registered source GC root in the owner's stable session root area.
Require valid source bytes before creating the root; preserve the recorded
fetcher naming/context contract and stop on hash mismatch, unexpected source
identity, package realization or rooting failure. This new container source
root serves the pending metadata checks and review, with normal release when
those uses finish; this package authorizes no cleanup. It does not acquire a
permanent explicit-user-release obligation. The original boot root/captures and
already explicitly protected source roots retain their explicit-user-release
protection unchanged. No unrelated root changes are authorized.
This is one source restore, not permission for a role matrix, package evaluation,
compiler/kernel/producer build or manual runner operation. After successful
restoration/root verification, I4 resumes only the already allocated pending
metadata batch without another approval roundtrip. Preserve prior source success,
reader TypeError, intentional hold exit130, watcher no-launch, and source-guard
failure as distinct evidence; do not rerun completed checks solely because this
source was restored.

**Metadata-timeout narrowing (same package).** The first combined evaluation
timed out at300s with no JSON; it established neither a product assertion
failure nor a partial pass. D read I4's actual expression and candidate fixture,
not a repeated native evaluation. The fixture's outer assertions force actual
producer construction and `ci.buildCommand` before even a narrow projection can
return. It also constructs16 full OS/QEMU expected systems independently of the
16 systems used by the product. The same strict JSON evaluation additionally
demands the unrelated guest template/module/standalone results. These are
concrete avoidable demands; the atomic timeout does not identify which phase
used the time and is not evidence that general retention itself is too slow.

Keep product semantics unchanged. Narrow the existing fixture into lazy result
groups, with assertions inside their owning group, and run these independent
projections sequentially with immediate receipts on the same frozen source:

1. **General retention, at most300s.** Evaluate actual exported
   `ci.extraDependencies` and `ci.drvAttrs.extraDependencies` context. Keep all16
   role/output-selector assertions and the nonlivepatch representative in both
   modes. For expected role construction reuse the small native kernel-module
   option envelope already used by `tools/test-kernel-builds.nix`: actual
   `os/modules/config/kernel.nix` and its compatibility import, primary pkgs,
   ordinary zfsDebug/enableUnstable defaults and each real selection. This
   replaces16 additional complete OS constructions, not the owning kernel
   constructor or real actual-CI proof. Do not copy/reimplement the recipes,
   extract expectations from the aggregate being tested, or create a product
   API. Return compact selected-role identities, actual retained references and
   context. Retain the system/manager exclusion and finite-helper source proof.
   Do not demand ci drv/out, full buildCommand, normal-system outputs or
   per-kernel whole buildCommands merely for this coverage projection.
2. **Exact current identities, at most120s.** Separately project historical48
   and all seven retained113 actual exported producer/manifest/lineage fields
   and strict accepted membership, comparing the existing accepted receipts.
   Compare these actual producer outputs against step1's actual retained list;
   this completes exact producer exclusion without forcing the producer graph
   inside general retention. Both receipts must bind the same unchanged source.
   Keep unchanged target/core/factory/per-kernel evidence within its proven
   scope; no historical reference evaluation. No new16-system matrix belongs
   in this identity projection.
3. **Moved-staging guests, at most180s.** Run only the already specified
   template inputLocks/aliases/two26.11 images, real26.11 module/grouped selector
   and26.11 standalone projections. This resolves the changed container role
   and generated lock propagation independently of general kernel retention.
   Reuse rooted, verified c888 bytes without another acquisition or source check.

These are one pass per independent question, not a larger monolithic limit.
Stop on the first failure/timeout and preserve completed results; do not blindly
repeat or raise a limit. The largest remaining unavoidable work is the actual
product's16 finite kernel-input contexts; if that reduced projection still
times out, return its isolated evidence before selecting another check. No
phase is reported passed until it returns its own complete successful result.

Reuse the prior actual builder-copy assertion and unchanged
`os/modules/system/activation/top-level.nix` blob, plus the helper/per-kernel
source comparison, for the retained path-to-output-copy edge. Do not re-force
the entire default buildCommand to prove unchanged code. This is supplementary
reuse: the new16-context coverage still requires native actual exported
extraDependencies and derivation output-context assertions, not source text or
path-shaped JSON alone. The fixture's unrelated `normal`/`perKernel` fields may
remain lazy but must not be forced by an outer assertion or strict whole-result
serialization.

The recorded launcher unsets `LIVEPATCH_PLAN`/`LIVEPATCH_CAPTURE`, whereas the
owning module reads `VPSADMINOS_LIVEPATCH_PLAN`, `VPSADMINOS_LIVEPATCH_CAPTURE`
and `VPSADMINOS_LIVEPATCH_ROW_ID`. Explicitly clear those real keys as part of
the already required empty-ambient controls, without inferring that they were
previously populated or caused the timeout. Preserve all prior failures and
source/root evidence. No product behavior change, remote/native action by D,
new framework, build, source acquisition or CI operation is authorized here.

## Selected-kernel CI roots and matching push delivery (2026-12-08)

**Controlling, sufficient C-v6 brief.** The user selected “Each selected kernel
in its own CI toplevel (recommended)”. This supersedes both main-root
aggregation designs and their all-catalogue fixture requirements. Lead accepted
the following source/scheduling boundary. I4 implements only after lead
allocation, preserving isolated28f31 replay, canonical0c9 and all prior evidence.

Restore `ciQemuSystem = mkQemuSystem [ kernelCacheToplevelModule ];` in
`nix/flake/packages.nix`. Remove aggregation and its private helper argument;
remove the retention field from `mkLivepatchContext`. In outputs.nix, restore
the previously accepted selected-only `kernelCacheToplevelModule` computation
from3d64, retaining its exact finite path/context logic and later unrelated
planning code. There is no need for a separately extracted helper with only one
caller. Keep existing per-kernel/revision/mode outputs and aliases; no new API,
catalogue selector or matrix. Each root retains only its selected/plain
out/dev/config, paired ZFS preparation/provider, selected source and finite
native-tool inputs. Ordinary main CI retains its own selected kernel inputs.

In the existing `kernelCiQemuSystems` selection module only, set
`services.live-patches.enable = false`. Otherwise the service's default true
adds actual producer outputs through `/etc/livepatch-store-path` and manager
references, making prerequisite cache publication depend on producer success.
This existing service option removes those references without modifying manager,
factory, kernel or configuration recipes. The helper's existing conditional
kpatch retention consequently omits that livepatch-specific builder in these
disabled-service roots; kernel/native tools, both config/dev roles, ZFS and
historical recipe/patch sources remain retained. Do not invent a separate
retention flag. Normal systems and actual livepatch package/planner exports keep
their existing service behavior and exact identities.

**Actual Actions route, distinct from closure scope.** The existing
`.github/workflows/kernels.yml` detects `lib.kernelBuilds`, expands each selection
into both ZFS modes, builds
`ci-toplevel-kernel-<version>-r<revision>[-external-zfs]` using the ordinary make
entry point, copies that exact root with `nix-copy-closure`, then retains its
per-branch/kernel/revision/mode profile generation. This already publishes each
root's symlink reference closure. Its `push.branches: [staging]` is the missing
feature-push edge. Remove only that push branch restriction; keep existing path
filters, PR/schedule/updater rules, matrix, action refs, signing/trust and
copy/profile commands unchanged. This intentionally runs the existing supported
tuple jobs on matching feature pushes, including this change; pushes changing
only paths outside the filters do not trigger it. It is not changed-kernel-only
selection, a new scheduler, or an all-kernel aggregate system. Shared input or
recipe paths can match all existing tuple jobs; cache substitution remains normal.
No action ref changes are needed, hence no unrelated action-version update.

**Focused checks; delete rejected aggregate complexity.** Replace the existing
aggregate fixture under `tools/test-ci-kernel-inputs.nix` with a small selected
root/context projection using the existing output names. Do not retain16-system
assertions or test-only aggregate APIs. Test three selected roots with separate
bounded results: historical48 integrated (which covers its plain/integrated
out/dev/config and prepared ZFS), and both modes of one existing catalogue kernel
without livepatch registration (current6.12.117 is suitable). Derive expected
roles through the already established small owning kernel-module option envelope,
not extra full OS systems or copied recipes. On each **actual exported selected
root**, require real path references and out/dev selectors in the generated
retention commands and their native derivation string context. Compare selected
historical target/core roles to accepted receipts; check each mode's proper ZFS
provider. Root computation and copy-command context, not path-shaped JSON, are
the acceptance evidence. Full selected buildCommand evaluation is justified for
these three roots because that is the actual retention interface; do not add
whole default/other system evaluations merely for confidence.

Verify producer exclusion through the exact per-kernel source-applied service
option and the existing service's disabled configuration: store-path text is
empty, no livePatchModules/manager config or monitor entry is selected, and the
finite retention list contains no actual producer output. A small evaluation of
the existing service/kernel module envelope suffices for disabled behavior; do
not instantiate16 complete systems or add a new public configuration export.
Compare selected core identities with service enabled/disabled using retained
proof where inputs match; service policy must not change kernel/config/dev/source/
tool/ZFS identities. This metadata/source evidence does not claim an already
realized closure or published cache.

Use at most120s per selected-root projection, stop on the first failure/timeout,
and save each completed result. Preserve current48 and all seven113 exported
producer/manifest/lineage/strict accepted membership using the existing separate
identity projection (at most120s) and accepted receipts, with no frozen-reference
rerun. Keep the pending28f31 guest projections separate (at most180s), reusing
rooted verified c888. Retain all offline/no-IFD/no-substitutes/no-builders/empty
ambient controls and ordinary formatting/hooks. Source-verify workflow output
naming, matching-push filters and unchanged copy/profile path; no dispatch or
remote probe. No monolithic16-system eval, build, VM or full suite is allocated.

**Ownership and delivery.** C-v6 owns outputs.nix/packages.nix simplification,
kernel-workflow push trigger, focused fixture and the cache paragraph in
`docs/os/kernel-updates.md`. Remove the obsolete livepatch/all-catalogue main-root
claims and the statement that ordinary feature pushes never trigger kernel CI;
describe each selected root and the actual matching-push route. Lead applies
final prose. A-v10/B-v8/F/R remain exact patches/messages/authors on28f31; no extra
repair commit. Reuse earlier pure replay/hooks proof within unchanged scope;
run required C hooks and final tree/history/CAS checks under I4's window.
Independent review and publication remain lead-owned. Later normal Actions must
actually build and copy the selected historical root before cache population is
claimed. Qualification remains separately scheduled and may race that upload;
no cross-workflow ordering or manual runner workaround is added. Original
protected roots/artifacts and all prior failure/source receipts remain unchanged.

## Actual 6.12.113 retirement behavior and gaps (2026-12-08)

Source-only assessment at `5625ccbf73d2b2f71a784304be757cc1482dc7bc`.
No retirement, evaluation, test, build, cache query or cleanup was executed.
The recipe branches alone do not establish an ordinary build failure, but the
current retirement path has a concrete documentation dependency and leaves
real-version verification tools that cannot evaluate their113 projections.

**What retires.** `tools/kernel-retention.py:catalog_policy/plan` retains default
selectors, versions within30days/keepUntil and any version reported in use;
`6.12.113.<ordinal>` protects the whole113 version. The feed covers only its
reported population; an unreported rollback requirement needs an explicit hold.
When eligible and writes enabled, `kernel_retention_transaction.py:105-143`
deletes the113 catalogue record (all builds/pins), its registered version-owned
tests/private packaging directory if present, all113 batch declarations/payloads/
compatibility/qualification files, target document and navigation entry. Shared
legacy/eBPF ownership units are removed only when their last supported target
retires, subject to the existing predicate rules. Verification preserves other
versions' exact tuples/selectors. Neither preparation nor publication removes
store objects, cache entries, profiles or deployed generations.

**Remaining source versus generated outputs.** The deletion roots do not cover
`os/packages/linux/recipes/retained-113/environment.nix`, the recipe branches in
`os/packages/linux/packages.nix:15-29,68,113-120`, the checker recipe/source map
or `nix/flake/outputs.nix`'s conditional retained-source list. These remain.
The dedicated environment adapter becomes unused source after its last catalogue
consumer disappears. Shared Linux/ZFS/kpatch/module factories remain needed by
other recipes; their `bindNativeTools` alternatives are not whole files safe to
delete. Keeping these branches does not force the removed build: pinned
environments are constructed from surviving catalogue records, and conditionals
are evaluated only for selected recipes. The checker requires/protects recipe
sources for current/surviving builds (`kernel-entry-check.py:262-309`), rather
than requiring a113 catalogue entry merely because its recipe name is known.

Kernel CI attrs/aliases come from remaining `kernelBuilds/kernelVersions`;
livepatch exports/plans/checks come from surviving batch registrations.113 attrs,
its seven producer exports and its qualification rows therefore disappear from
new source, while remaining selections are still constructed normally. Explicit
requests for retired113 through the new catalogue correctly fail. Older pinned
OS sources and already-built generations remain separate consumers. Synthetic
tests using113 as data or their own fixture catalogue (manager/module/planner
tests) do not depend on the real113 catalogue and need not be deleted for their
literal version number. The pinned old-source userspace-upgrade test is likewise
a distinct supported predecessor, not a current-catalogue orphan.

**Actual maintenance failures.** The transaction deletes
`docs/os/livepatches/6.12.113.md` but leaves
`docs/os/livepatches/process.md:781` linking to its release-1 compatibility
anchor. Preparation executes `mkdocs build --strict` before creating the bundle
(`kernel-retention-prepare.sh:32-49`); mkdocs.yml does not suppress missing links.
Source therefore predicts a strict-documentation failure that stops publication,
not an automatically published broken kernel build. This exact runtime failure
has not been reproduced here; a disposable docs-only removal of the target page
and navigation followed by the existing strict build is the smallest confirmation
if separately allocated.

Even after correcting that link, these general tools retain real113 dependencies
outside retirement ownership: `tools/test-kernel-builds.nix:233-249,320-324`
accesses the removed catalogue entry, `tools/test-kernel-consumers.nix:113-117,205`
selects113 and imports its removed compatibility file, and
`tools/test-ci-kernel-inputs.nix:188-195` requests removed producer attrs and
manager data. Forcing those projections after retirement fails. Lazily using
unrelated projections need not fail. Retirement's full snapshot enumerates
flake check names and remaining tuples, but does not execute these standalone
tool projections. The existing
`test_retirement_keeps_shared_recipe_and_other_version_pins` at transaction
test line532 uses synthetic v1 records; it does not prove real retained113
fixtures/docs survive removal. No full post-retirement build-pass claim follows
from that test or from source laziness alone.

**Smallest correction recommendation, not an implementation allocation.** Make
the general release-process compatibility guidance independent of a deletable
target-page link. Keep real113-only fixture projections with existing version
ownership, or guard their shared entry points on actual catalogue membership
while keeping generic checks tied to surviving selections. Add a focused113
retirement regression covering those owned fixture/doc dependencies; extend the
existing transaction fixture rather than adding a registry or cleanup framework.
Do not delete shared factories or change current113 identities to repair future
retirement. Dedicated unused recipe-source cleanup can be explicit follow-up;
current retirement does not implement last-consumer recipe garbage collection.

**Binary/deployment retention.** The kernel workflow adds selected cache profile
generations; retirement contains no corresponding delete-generations/cache/GC
action. Existing binaries remain while retained by profiles, other roots or
consumers; later removal depends on separate root/profile and GC/cache policy.
This source does not establish an expiry or indefinite cache availability.
Running/booted kernels and livepatches are not unloaded, nor are user-owned old
generation roots released. Preserve existing explicit-user-release protections.
Source retirement is removal from future selection, not deployment or artifact
cleanup; a newer manager must not be used to replace the old generation's
ownership of an active stack merely because its source was retired.

## Retirement correction: recipe and real-target ownership (2026-12-08)

Sufficient source/check brief at `5625ccbf73d2b2f71a784304be757cc1482dc7bc`,
tree `a774146e11eadc3157320bbe12d9cc5e1a0b9745`, base `28f31`.
The preceding investigation is complete. Fresh same-session roster retains
architect0 Astra/xhigh/workspace-write and I4 Sol/xhigh/workspace-write. This
brief is informational to I4 until the lead allocates execution. No current
retirement, application edit, native check, build or artifact cleanup occurred
in this design package. This section supersedes the earlier suggestion to defer
dedicated recipe cleanup: the user now requires that lifecycle gap addressed.

**Chosen boundary.** Keep the existing catalogue `recipe` values and existing
recipe directories. Put finite construction policy and protected-source data
beside each dedicated recipe, and retire a directory only with its last
catalogue build consumer. The existing `kernel-specific` packaging loader is
not suitable: it requires a nonempty local patch record, not an environment
adapter. Leaving a fixed retained-113 dispatch after deleting its environment
would retain the ownership defect. Neither source-text rewriting at retirement
nor a second recipe registry is needed.

1. **A: local policy and immutable inputs.** Add a small pure `policy.json` in
   the two existing dedicated recipe directories. Its closed private fields are
   the existing `bindNativeTools` and `preserveTargetSymvers` choices, a boolean
   selecting the existing ZFS feature merge marker, and the explicit repository-
   relative protected source list. Retained-113 values are false/false/merge;
   historical-9e13 values are true/true/merge; built-in v1 remains true/false/plain.
   Copy the current checker source closure into the respective record without
   dropping any file. The record itself and its environment are automatically
   protected too. This is product recipe data, not an evidence manifest, public
   catalogue field, extensible callback interface or plugin registry.

   `available-kernels.nix` accepts v1 or a safe recipe directory with regular
   policy/environment files, without importing package sets. In `packages.nix`,
   use that existing name/directory convention for the environment import and
   policy lookup. Preserve both environment implementations, import arguments,
   native path/context semantics and every construction expression. In particular,
   keep the historical archived Linux/ZFS factory paths and original merge
   expression, not a purported equivalent replacement. Replace the retained-113
   name comparisons for tool binding and ZFS merge choice with the recipe data.
   Existing historical factory routing may remain: it still has its supported
   historical48 consumer and is not the dead113 branch under repair. Keep shared
   kpatch/module factory alternatives; they are reusable behavior, not113-owned
   files. No kernel/config/source/pin/tool/payload/compatibility record changes.

   `kernel-entry-check.py` reads each selected recipe's policy from the exact
   Git snapshot it already checks; v1 keeps its shared built-in source closure.
   Remove `RECIPE_RETAINED_113` and the fixed recipe-name validation/error text.
   Use validated relative regular-file paths, with no traversal, symlink or
   outside-tree source. Compare a surviving build against its **old snapshot's**
   protected closure, including old policy/environment blobs and modes. A new
   policy omitting an old protected file must not weaken that comparison. Require
   the new snapshot's selected closure as well. Removing a whole version remains
   allowed; changing a surviving recipe policy or source remains forbidden.
   The existing legacy catalogue migration boundary is unchanged; do not invent
   a fallback for an older dedicated recipe missing its required record.

2. **C: exact last-consumer deletion and cache source ownership.** Extend the
   existing transaction's guarded ownership roots/groups to `os/packages/linux/
   recipes`, with the regular policy/environment pair as its ownership marker.
   Derive recipe consumers from **every revision** of the base catalogue and its
   surviving catalogue, not kernel defaults, livepatch registration or name
   suffixes. Delete only directories in `usedBefore - usedAfter`. A recipe still
   used by any surviving version/revision remains byte-for-byte; never delete
   the shared files named by its source list. Refuse malformed ownership or a
   referenced missing directory instead of silently omitting it. Do not sweep
   unrelated unreferenced paths. Include these exact deletions in the existing
   per-version prefix plan, apply and verify-tree checks; no general mutation
   hook and no new public snapshot schema are necessary. Last-owner restoration
   follows the existing shared-payload restore rule.

   In `nix/flake/outputs.nix`, replace the retained-113 source-retention case
   with the selected recipe's finite source paths, carried through the private
   kernel-build binding. Native path interpolation must retain actual Nix
   context. Reusing the protected list can add its few shared source files and
   policy record to selected CI roots; those are source references, not extra
   kernel/toplevel/producer edges. Preserve selected-only retention, both output
   selectors, disabled livepatch service in per-kernel CI, existing triggers,
   signing/copy/profile behavior and all kernel/producer identities. No all-kernel
   aggregation returns. No literal retained-113 dispatch/list remains in shared
   package, validation, checker or cache code after this refactor.

3. **A/B/C: real fixtures retire; generic assertions remain.** Use the existing
   `tests/kernel-specific/6.12.113/` owner with a valid `default.nix` registration
   for the real113 fixture fragments. Its incoming28f31 registration already
   contains `kernel/cpu-view/short-affinity`; preserve that baseline runner and
   its rationale. Add no VM job. Move the real113 core, consumer and
   CI identity/accepted-membership projections there. The three existing tools
   discover their respective optional fragment only through surviving catalogue/
   test owners, and import it lazily with the already constructed fixture inputs.
   Use the existing owner mechanism and fixed companion filenames; no new
   generic test registry or duplicate system matrix. Preserve current projection
   keys while113 exists so current frozen comparisons stay directly usable.
   The owning `default.nix` asserts its introduced companions exist before
   returning the existing registration shape (A introduces core, C adds its CI
   companion assertion, B adds consumer). Other test owners need not acquire
   these optional companions. This prevents accidental fixture omission without
   adding registration fields or hardcoding113 in the general tools.

   General `test-kernel-builds.nix` must not select113 for its default plan or
   negative binding/revision tests: select a surviving catalogue build, and
   assert the intended invalid revision/mismatched binding, not merely failure
   caused by a missing version. General `test-kernel-consumers.nix` must not
   import113 compatibility to validate48: keep generic producer/tool/runtime
   binding assertions and selected-catalogue compatibility assertions independent
   of that file. Move release-1 accepted/mismatch tests and seven-prefix successor
   construction to the113 fragment. `test-ci-kernel-inputs.nix` keeps its actual
   selected-root/output-context test and historical48 identity projection; only
   its seven113 producer/manager membership projection is version owned. Missing
   fixture files for a present registered owner must fail, not silently report
   success. After retirement, report the removed owner as absent, not a passed
   identity test. Preserve independently synthetic manager/module/planner tests
   and pinned older-source userspace-upgrade tests unchanged.

4. **C: durable docs.** Remove the generic process page's fixed113 link; retain
   its strict exact boot/module compatibility explanation and refer to the
   owning target documentation without a deletable target-specific link. Move
   the retained113 construction paragraph from `kernel-updates.md` to the
   existing113 target page, preserving its qualification limitations. Explain
   last-consumer recipe removal/restoration in the existing retirement section.
   A general process page must not advertise a removed selection afterward.
   Lead owns final prose. No cache/profile/GC/deployment cleanup policy changes.

**Finite checks for I4 after allocation.** Reuse the declared902de005 environment,
rooted exact sources and accepted pre-change receipts. No frozen-reference
reevaluation, acquisition, remote query, real producer/kernel build or VM is
part of this package. Keep independent projections separate and stop on the
first mismatch, missing required source/tool or timeout; do not raise all limits.

- Extend the existing transaction regression for the actual retained113 shape:
  dedicated environment/policy, shared protected factories,113-owned fixture,
  target doc/nav and batch. Prove last-consumer removal, retention with a second
  version/revision consumer, exact prefix/revert behavior, and preservation of
  shared files/other pins. Extend existing entry-checker fixtures to reject a
  changed policy, deleted source or a source-list shrink for a survivor, while
  allowing whole-owner removal. Run the existing focused Python entry/retention
  batch, syntax/formatting and ordinary hooks; plan at most180s for the offline
  fixture batch, with no kernel/producer realization.
- First current-tree gate: the existing finite core/consumer/CI identity
  projections against accepted frozen outputs, at most120s per independent
  projection. Historical48 plain/integrated target, kernel/config/dev/source,
  tools, kpatch and producer must remain exact. Retained113 target, all seven
  producer drv/out, input/producer/manifest/header/framework digests, predecessor/
  ancestor lineage, strict canonical+accepted1 membership and hypothetical
  successor prefix must remain exact. Include one ordinary v1 construction.
  No forced name/digest or allowlist adjustment is a remedy for a mismatch.
- One disposable **source** retirement of113 using the existing transaction and
  controlled fixture evidence, not fleet evidence or the real writer. Run its
  exact tree/checker verification and strict MkDocs build (at most120s). Force
  the repaired tools' relevant shared outputs after removal, not just attrNames:
  generic core/negative-selection assertions, historical48 consumer binding,
  and one surviving non-livepatch selected CI root's native drv/output context
  (at most120s each). Check exported catalogue/build/CI/livepatch/check-owner
  names contain no real113 selection or producer; direct113 selection must fail.
  Compare the surviving projections to their just-established current results.
  This is the smallest post-removal check missing from the old transaction test;
  it does not assert compilation, kernel admission or cache bytes. Reuse the
  existing full snapshot verifier in its normal workflow; do not add another
  all-system evaluator or rerun a16-context monolith for this source correction.

**History and acceptance.** A-v10 advances for policy/validation/checker and core
fixture ownership; introduce its final immutable policy/source closure there.
C-v7 advances for transaction/cache retention/CI fixture/docs; B-v8 advances only
for consumer fixture extraction and generic assertions. Preserve the baseline113
runner registration and rationale throughout A/C/B. Add the core companion
assertion in A, CI companion assertion in C and consumer companion assertion in
B; do not introduce an empty intermediate owner. The two recipe policy records
must be final at A; C/B may not mutate them to evade immutable-source hooks.
F and R remain exact logical patches/messages/authors, allowing only mechanical
parent/blob offsets. No sixth repair commit. I4 owns exact5625 backup, isolated
reconstruction, quick checks, final tested-tree/history packet and expected-old
canonical CAS after separate allocation. Required independent affected review
covers recipe identity, immutable-source/retirement behavior, remaining checks
and strict docs before publication. No migrations or runtime transition is
introduced. Keep publication held until those gates pass; current deployed
generations, original protected roots/captures and binary-cache policy are
untouched. This brief authorizes no cleanup or current retirement.

**Release.** Lead accepted this sufficient brief and allocated I4 execution as
`ed45082a-5d16-41bb-821c-6b791d024c68`, turn
`01a25693-b7ad-7b32-84c5-035683f6bf30`, from exact5625/treea774/base28f31.
I4 owns the exclusive feature source/index/history window and the finite checks
above. Architect0 is parked with direct concrete-deviation ownership; lead owns
final prose, acceptance, affected review and publication. Publication remains
held. Original protections and the manual-runner prohibition remain unchanged.

**Marker clarification, corrected ownership.** I4's exact-object follow-up and
architect inspection confirm identical marker blob
`c6647b812c3d163987c83e6ccb6d3a73741f7f31` in incoming28f31, old A and5625.
The runner is baseline-owned, not introduced by B. The earlier empty-owner and
B-owned statements were incorrect; even an intermediate empty registration
would introduce an unnecessary regression. Preserve the runner throughout and
add only each owner's companion assertion as above. The current Python/disposable
watcher may continue; this clarification requires no extra check or kernel/
producer identity change. Policy source blobs remain final at A.

**Disposable-check clarification.** After I4's reported passing four independent
current48/113/v1 projections, the allocated disposable113 check uses the actual
`txn.snapshot(full=False)` catalogue/test-owner/range evidence, `txn.apply`,
`verify_tree`, entry checker and strict docs, followed by separate generic core,
historical48 consumer and surviving non-livepatch117 CI context projections,
export-name checks and direct113 refusal. Compare surviving results to the
current-tree results. Existing focused Python regressions exercise
`verify_evidence`'s full-shape contract. “Reuse the existing full snapshot verifier
in its normal workflow” preserves that workflow; it does not allocate a native
`snapshot(full=True)` run over all16 OS tuples/qualification here. No additional
projection or expanded native campaign is required by this clarification.

**Actual shared-document guard correction.** The first disposable attempt at
seed `26a374dc04139281ae55f061d9974147758c1526` refused before mutation because
`changes()` classified the existing `docs/os/livepatches/security-backports.md`
as an unmatched release document. Exact5625 source confirms this is a generic
security-fix selection guide, not a version-owned release page. Add only its
known basename to the existing shared-document scaffolding beside `process`
and `template`, within C. Keep exact batch-owner/document equality for every
remaining document; unknown/orphan release documents must still refuse. Keep
the existing regular-path guard. The page has no current MkDocs nav entry, so
no navigation change or broadened nav exemption is needed; preserve existing
navigation and the page's bytes.

Extend the existing transaction fixture with this shared page and assert its
preservation through the verified retirement/revert, retaining the unknown-doc
refusal regression. Reuse completed current kernel/producer and surviving
projection results because the guard/test correction changes none of those
inputs. Retain the original refusal/clean-seed evidence and resume the same
controlled disposable attempt with the corrected guard/test source identified;
do not attribute corrected bytes to the old source hash. Rerun the affected
transaction fixture and continue the uncompleted disposable gates under the
existing bounds. No new matrix, reference evaluation, build or approval gate.
Lead confirmed this is within I4's existing owning C allocation.

**Committed-source projection clarification.** The same disposable retirement
now has reported passing apply/verify-tree, entry checker and strict docs at
candidate `1cbca1d71aa6762183fd8cf7250dc86a9a241a37`, tree
`ca261bce8a2fbc6418ea2bad44a3c413cd948aab`. Preserve those receipts and the later
raw-local-import refusal: `Path.unlink()` leaves a physical empty113 directory,
which that import's `readDir` still sees. Do not mask it by relaxing owner guards
or deleting files/directories in this package.

Source establishes the supported verifier representation, not merely Git's
inability to track empty directories. `kernel_retention_transaction.py:210-219`
loads `builtins.getFlake ("git+file://" + toString ./. + "?rev=<commit>")`, binds
`root = f.outPath`, and imports test owners and retention data from that root.
`full=True` adds projections without changing this source. `kernel-retention.py`
uses that full snapshot before writing (line233) and for the committed candidate
in `verify` (line253); the preparation script calls this verifier before its
strict docs and ordinary flake qualification evaluation. The entry checker
independently unpacks Git blobs. Thus remaining fixture imports must use the
same exact committed candidate's `f.outPath`, alongside its actual flake exports.
The failed raw-local projection did not exercise that ordinary verification path.

Resume only the uncompleted projections on this candidate; no second retirement,
directory cleanup, source acquisition or native full-snapshot campaign. Compare
actual surviving kernel/config/dev/source/tool/producer roles and CI context
output selectors to the accepted current evidence. Keep prior local-versus-flake
source-wrapper limits explicit: do not claim whole-system derivation equality,
strip target identities or ignore a changed kernel/producer role. If any such
role differs, stop with the exact field and source context. Source-wrapper-only
paths are not a substitute for the required exact identity comparisons.

## 6.12.120.1 staging-to-feature comparison (2026-12-08)

**Earlier deferral, superseded below.** Following “okay, so let's not do it for now”, lead placed
this package on HOLD. The source findings and comparison brief below remain
provisional; no preservation result or correction is accepted. No further120
investigation, design expansion or source edits are allocated. I1 owns only
stopping further contexts, reconciling its exact active invocation and retaining
partial evidence. Architect0 is quiescent and parked, with no active commands
or next package. Existing48 qualification/runtime observations and protected
artifacts remain unchanged; no cleanup or branch lifecycle action is authorized.

**Sufficient finite investigation brief for I1.** Fresh I1 canonical SSH read at
19:45:48–19:45:49Z identifies staging
`28f31fdb8af68ae522c246f1a333f37f33e94b58` and published feature
`ac48167106dec40c2b14fd608a90e45e4ddbc009`, tree
`d81408f469e18908f4caf178422339ff84894ba8`. Both objects are local; no fetch is
needed. Architect0's prior package is complete and capacity available; fresh
roster retains thread `01a2435f-fed6-7080-957e-d0c5aaf1598c`, Astra/xhigh/write,
and I1's saved Sol/xhigh/write settings. D owns source/design only, I1 owns the
four native metadata contexts below. No automatic implementation allocation.

**Source finding, before native results.** Both revisions retain the120 Linux
source pin `51d3bf4c5324ac7d915770e82bba230dcd67959d`, paired ZFS pin and the
entire120.1 batch/payload declaration bytes. They do not use the same construction
policy. Staging's `os/packages/linux/packages.nix` calls ambient OS `pkgs`, whose
root locked nixpkgs is `3c1b4aef12b6d7161428c0a4caf721a9ebc69277`, including
ordinary OS overlays. For120's integrated mode it still supplies the old
`lib.mkMerge` ZFS feature marker. Feature's120 build1 selects recipe v1 at
`64ac961a07ffd23b52f06ae9f6e6fc84dad7906e`, imported with empty configuration and
overlays, plain ZFS feature merging and native tool bindings enabled. It does
not select retained113's recipe-local policy. Kpatch and livepatch producer
factories also acquire explicit native tool commands in feature; their source
changes independently affect producer identity even if a target were equal.
Do not infer which individual tool outputs differ until the projection returns.

The120 descriptor has no compatibility declaration. `normalizeCatalog` defaults
it to no accepted variants; the actual manager should therefore expose only its
computed canonical module. `mkConfiguredTarget` hashes kernel out/dev/source,
config, compiler and selected ZFS preparation identity. `normalizeBatch` includes
that target and the actual kpatch output in `producerDigest`; lineage and that
digest enter `inputDigest` and the module name. Payload equality proves none of
these resulting identities. Current target documentation remains authored and
unqualified; no host deployment/admission fact is supplied by this question.

The earlier staging-refresh brief near2039 preserved incoming120 bytes and
checked discovery/qualification metadata plus the feature's selected producer
binding. Generic core checks also cover feature-side OS-update isolation for
registered kernels. Those checks did not compare staging120's target/producer
or manager membership against feature. The exact deployed-prefix oracle was
for113, and the historical identity oracle was for48; neither proves120
preservation. This investigation closes that distinct evidence gap.

**Exact construction and projection.** Freeze each source from its exact Git
commit, preserving the existing ignored0700/0600 evidence convention. Use each
revision's normal `lib.vpsadminosSystem` / `os/default.nix` path for x86_64-linux,
its own locked flake inputs, ordinary QEMU config and
`tests/configs/vpsadminos/livepatch.nix`, with explicit
`boot.kernelVersion = "6.12.120"` and the selected `boot.zfsBuiltin` boolean.
Set build revision1 only on feature, where that option exists. Keep ambient
qualification/config variables empty. Do not supply custom pkgs, overlays,
private `livepatchTest`, synthetic targets or forced names/digests. Do not force
the system toplevel, VM, build command or other kernels.
The existing113 packet's direct `os/default.nix` wrapper is sufficient: supply
the independently frozen source's exact locked root3c nixpkgs and retained
netlinkrb/ruby-lxc inputs, preserving ordinary OS overlay/module resolution.
Full `getFlake` input materialization is not required. I1 has verified the frozen
feature/staging trees and existing3c/64ac/netlinkrb/ruby-lxc source locators;
record wrapper/root choice and do not compare unrelated whole-system hashes.

Use the **actual service** `config.system.build.livePatchModules."6.12.120.1"`
as the authoritative producer, its batch/manifest/targetIdentity passthru and
the actual `livePatchManagerConfig.text` for strict generated membership. Parse
the latter without reading realized store files. For explanatory normalization
and successor projection only, construct the identical builder as the service:
staging `system.pkgs.callPackage <root>/os/packages/kpatch-build { }`; feature
`config.boot.kernelBuild.pkgs.callPackage` with the selected binding's
`bindNativeTools` and `preserveTargetSymvers`. Feature's module factory likewise
uses the selected pkgs and `bindNativeTools`; staging uses OS pkgs and its
unchanged factory arguments. Assert this explicit builder path equals the actual
producer batch's builder path and the normalized batch/manifest equals the real
service producer. No synthetic empty-argument feature factory projection.

Run only these four independent contexts, saving each completed result:
staging integrated, feature integrated, staging external, feature external.
Project compact scalars/records sufficient for:

- selected package source/pin/recipe (legacy staging recorded honestly), Linux
  source, selected kernel out/dev/drv, plain configuration kernel out/dev/drv,
  both config outputs/drvs, ZFS preparation or explicit absence, actual
  compiler/HOSTCC/binutils/pahole/helper outputs and derivations;
- target ID and full target identity, kpatch drv/out/source revision, actual
  service producer drv/out, canonical module name, input/producer digests,
  manifest and its hash, generated-header/framework hashes, full predecessor/
  ancestor references and normalized accepted-variant records;
- actual manager ordinal/release/rollback and every canonical/accepted name,
  whether the corresponding staging canonical name belongs to the feature
  manager's same ordinal, and same-mode target/producer/digest equality. Current
  `.1` existence/one-variant expectations must be checked, not assumed.

Use each context's actual selected descriptor/builder/target to normalize one
test-only successor `.2`, as in the retained113 fixture: set predecessor to `.1`
and each predecessor function owner to that release/payload revision. Project
that `.1` stays the exact prefix and `.2` references the actual `.1` module,
input digest, release and payload revision. Compare feature's expected prefix
with staging's produced `.1` and actual accepted membership. This is a finite
lineage-construction probe; it does not author a release, certify a future
payload, add a manager variant, build a producer or prove kernel acceptance.
Integrated may additionally compare the existing exported120.1 producer when
it shares this same constructor; do not construct another system to do so.

**Environment and bound.** Reuse retained mapping
`/tmp/kernel-rebased-publication-btd4xo8u/current-hook-environment.json`, SHA256
`902de0056b1cd73e9536453f30e6f7ef5a4d745ed6bb434fc0c2b23f62e38028`, modern
Nix2.34.9 and I1's current selected-role proof. Root nixpkgs_2 remains3c1b;
the containerStable change does not establish blanket environment equality.
Reuse only proved relevant tool/source inputs; name an exact missing path/role
and stop rather than acquire it or loop setup. I1 may adapt the existing113
projection approach, but not rerun113/reference contexts. Each context gets
at most120s and2MiB JSON, expected tens of seconds, offline, IFD/substitutes
disabled, empty builders, max-jobs0 and empty ambient configuration. Explicitly
apply the Nix expression's arguments. Native/context errors and timeouts are
preserved and returned without retries; identity mismatches are results, so
finish the other contexts within this same four-context bound. No build,
acquisition, cache/host/CI query or operation is part of these projections.

**Interpretation and next boundary.** If the staging name is absent from the
feature manager, an already loaded module is not silently converted or removed
by source changes. The feature manager's `unknown()`/`scan()` refuses mutations
when a livepatch or owned receipt/marker is outside its configured variant set
(`live_patches.py:2023-2035`). Inventory reports an observed old module as
unconfigured, rather than recognizing the required prefix. The same release
string does not let a future batch bypass that prefix or its digest-bound
lineage. This is source behavior conditional on such runtime state, not an
observation of any user's machine.

If the comparison proves mismatch, report exact causal changed fields and the
smallest correction direction: preserve the actual staging120 recipe/package
environment, ZFS integration and independent kpatch/producer policy as a
recipe-owned construction, using the existing lifecycle mechanism. Whether an
existing recipe is exactly reusable or a separate immutable recipe is needed
depends on the measured inputs; do not guess a pin or relabel v1 as preserved.
Do not broaden accepted variants or force names/digests. Any correction must
retain the frozen113 and48 contracts and prove120 successor-prefix continuity
before it is allocated. D records source/design and I1 returns the actual
comparison; lead owns acceptance, user prose, further scope and publication.
Original roots/captures, current observers and the manual-runner prohibition
remain unchanged. No cleanup or current retirement is authorized.

### Reopened120 preservation: sufficient I4 correction package

The user's later instruction “add preservation of 6.12.120.1 to your work”
supersedes the deferral. Their complete/error-free status reports native120
with `.1` **configured-not-loaded**, not an active module or admission result.
Its supplied canonical name is the exact comparison target; keep that raw
identifier in chat/controlled evidence, not product goldens or tracked notes.
Lead allocates comparison, implementation, finite checks and history to I4.
I1 remains exclusively on urgent48 protection/cache work and does not resume120.
Architect0 remains source/design only. The previously prepared comparison
boundaries above apply with I4 as execution owner.
I1's reconciled handoff confirms no native120 context was ever launched and no
driver prepared: only the frozen inputs/source and draft expression exist. I4
therefore owns the first actual120 comparison; no prior result is reusable.

**Dependency gate before product edits.** Use I1's independently frozen
`current120-comparison-ac481/{staging-source,feature-source}` and retained input/
environment locators, making I4-owned preparation/evidence copies as needed.
Retain the stopped-package receipts and use only already completed valid
contexts, if any; do not infer a result from a prepared expression or a stopped
invocation. Run the existing at-most-four independent120 contexts, each120s/
2MiB, using the exact ordinary wrapper and actual service factories defined
above. First establish which staging mode reproduces the user's configured
canonical, and report that decisive match. If neither normal mode matches,
stop before any guessed correction with the exact constructor fields and
provenance gap. No host/admission query, extra mode or custom overlay is needed.

**Smallest source-supported candidate.** Once staging's match is established,
select the existing `retained-113` recipe for120 build1, with staging's actual
root nixpkgs3c1b pin/hash. Do not copy the existing environment or rename its
recipe ID. Its current environment already supplies the3c1b source with exactly
the util-linux minify override used by staging. Its unchanged closed policy
selects `bindNativeTools=false`, `preserveTargetSymvers=false` and
`mergeZfsFeatures=true`. Those are the matching kernel/ZFS and independent
kpatch/producer choices; neither the helper nor protected factories branch on
the selected kernel version. The recipe's name records its original use and
does not make it exclusive to113. Keep its file bytes, protected source closure
and all existing113/48 definitions unchanged.

Change only120's `builds."1".nixpkgs` and `recipe` in
`os/packages/linux/catalog/6.12.120.nix` for this first candidate. Preserve its
date, Linux/ZFS sources/hashes/patches, payload revision/release and declarations.
This changes the branch's new pinned baseline in its A owner; it does not edit
a surviving build in an ordinary maintenance commit. Reconstruct A from28f31
with the final120 definition, preserving the existing immutable-entry hook
contract rather than granting an exception against ac481.

Compare candidate integrated and external metadata to their already measured
staging counterparts, at most120s each, using the identical actual service
projection. Do not rerun staging references. Require exact selected/plain
kernel/config/out/dev/source, ZFS preparation, tools/helpers, configured target,
kpatch drv/out, actual producer drv/out, input/producer/manifest/header/framework
digests and complete lineage. Require the supplied canonical to be the actual
manager canonical for the matching mode, with no added accepted variant, and
the meaningful hypothetical `.2` construction to preserve `.1` exactly. A
matching name alone is insufficient. Report the first changed field if any
identity differs. Do not patch shared factories or create a dedicated recipe
speculatively: that failure is the concrete boundary for a bounded design
clarification. An exact passing candidate releases the remaining isolated
fixture/docs/history work without another design inquiry.

**Fixtures, lifecycle and cache.** Use the existing120 test owner and companion
discovery already implemented for113. Preserve its baseline CPU-affinity runner
and rationale throughout A/C/B; add only companion-presence assertions. Put
120's recipe/core helper checks in its `kernel-builds.nix` fragment. Move the
existing real120 `retainedBuiltinSystem`/changed-runtime assertions out of the
general core tool into that owner so future120 retirement removes them too;
retain generic stable/other-version negative tests. The consumer companion owns
actual service binding/one canonical membership and test-only successor-prefix
checks. Reuse existing helper arguments, not a second registry or fixture
matrix. A small CI identity companion may reuse `projectProducer` and the real
manager projection; do not copy all113 fixtures or add a new public output/API.
No raw user module name becomes a product assertion.

Existing transaction code already derives all recipe consumers across every
version/revision. With both113 and120 selecting this recipe, retiring113 must
remove113-owned fixtures/releases/docs while **keeping** the shared recipe for
120. Retiring the final consumer removes the dedicated directory, preserving
all shared factories named by its source list. Extend the existing finite
last-consumer regression with the actual113/120 ownership pairing, both deletion
orders and the already-covered surviving nondefault revision. Keep immutable
policy/source and orphan-document negative checks. Do not change the transaction
or introduce source-text cleanup unless this focused test finds a concrete defect.
An extra native retirement campaign is unnecessary for this data-only new
consumer: reuse the accepted committed-source disposal/strict-docs evidence
for unchanged mechanics and run the affected offline ownership regression.

Selected-only CI caching follows the same recipe's finite source/context list
automatically. Force only the matching120 selected-root projection once
(at most120s), proving selected/plain out+dev/config, source/tools/ZFS references
and producer exclusion with livepatch service disabled. Keep main CI aggregation
absent, workflow triggers/copy/signing/profile policy unchanged; do not build it.
113 and48 have no changed constructor, source, policy or selected argument:
reuse their accepted exact ac481/tested-tree receipts with a scoped source/input
comparison. Do not rerun their frozen references. If implementation touches any
shared protected input, stop; that exceeds this candidate and needs an explicit
affected identity-check boundary.

**Finite checks and history.** After the comparison/candidate gates, run the
existing focused core/consumer/entry/retirement fixtures, parsing/formatting and
ordinary hooks. Keep the offline Python batch bounded to180s and independent
native fixture projections to120s; stop on environment failure/mismatch/timeout,
preserve receipts and do not widen budgets or acquire new sources. Force the
current120 owner assertions and generic assertions that moved, without a
16-context monolith. Strict docs use the existing environment, at most120s.
No full suite, kernel/producer compilation, VM/module, host, CI or cache operation
is part of this package.

A advances for the120 definition and core fixture ownership; C advances only
for shared-recipe retirement regression, selected CI fixture and owning docs;
B advances for consumer/successor checks if changed. The ac481 versions are
A-v11/C-v9/B-v10; preserve exact F/R logical patches, messages and authors with
mechanical parent/blob offsets only. Keep five coherent owners, no repair commit
or gratuitous rewrite. Policy files stay final and byte-exact at A. Update the
initial-baseline paragraph to remove120 from its64ac cohort and keep120's exact
construction/qualification limits on its target page. Explain shared-recipe
last-consumer retention where the existing retirement guidance needs it; no
general framework exposition. Lead supplies final prose.

I4 may work in isolation; canonical source/index/ref mutation waits for lead's
release of I1's urgent48 fixed-input/effects boundary. Preserve exactac481 backup,
tested-tree and unchanged113/48 input evidence, then perform owned reconstruction/
hooks/CAS within the allocated window. Independent affected review and lead
acceptance precede publication. A metadata-preserved120 prefix is not an actual
load/qualification result. No120 rollout,48 observer change, protected-root
release, cache/runner action or cleanup is authorized by this brief.

**120 comparison-wrapper clarification.** I4's first staging/integrated
invocation stopped in13.192s with no JSON at an overbroad prototype assertion,
not an established identity mismatch. `normalizeBuilder` in
`os/livepatches/lib.nix:376` accepts the two input fields `kpatchBuild` and
`kpatchRevision`, then adds `flags = [ "--non-replace" ]`. Compare those two
fields individually and assert that exact normalized flags list; retain full
batch/manifest, configured target, actual-service versus explicit-factory and
successor-prefix assertions. The rest of the draft was source-reviewed for
the same input/normalized-shape error. Preserve the failed invocation; the
proposed finite correction is one corrected staging/integrated invocation
under the same120s/2MiB bound, followed by the original three remaining
contexts, with no reference success repeated. Lead releases that bounded
exception to the original no-retry rule; no product change is involved.

**120 integrated helper-retention clarification.** All four reference/current
contexts completed under lead's wrapper release, and staging integrated
reproduces the supplied configured canonical. The first preserved candidate
integrated projection completed in16.139s; raw whole-projection equality failed
only at `tools.helpers.length` (staging0, candidate1). Keep that failure and its
raw JSON. The field is `map derivation config.system.extraDependencies`, not
an inventory of constructor tools. This is the intentional helper-retention
difference already accepted for113 above, not a new preservation exception.

`os/modules/config/kernel.nix:215` retains the selected
`kernelBuild.pkgs.util-linux` only in integrated mode. The unchanged retained
recipe's3c environment applies exactly staging's minify override
`util-linux.override { systemdSupport = false; }`.
`os/packages/linux/packages.nix:161` constructs integrated ZFS from this same
selected package set; `os/packages/zfs/default.nix:93–94` embeds the helper's
mount/umount paths in its preparation. Saved staging/candidate ZFS preparation
drv/out are identical, so this is the same embedded helper input, now retained
directly by the system. The candidate singleton's exact drv/bin-output record
is retained in `current120-preserve-ac481/candidate-integrated.stdout`; do not
replace it with a count-only assertion or add a raw path to product fixtures.

Narrow acceptance compares all constructor tool fields exactly and accounts
separately for the explicit retention edge: staging integrated has no direct
extraDependency; candidate integrated has exactly the selected minified helper
from its kernel binding. Source coupling plus the saved exact ZFS preparation
identity supplies this proof without another integrated/reference evaluation.
Retain the existing meaningful helper-binding assertions when moving120's
fixtures into its owner. All saved kernel/config/out/dev/source/ZFS, target,
targetIdentity, kpatch/builder, service/explicit producer, full batch/manifest/
digests/header/framework/lineage, manager/strict-compatibility/declarations and
successor projections remain exact staging requirements. No other differing
field may be removed from comparison. Whole system closure equality is neither
proved nor intended by this runtime-retention correction.

Continue only the still-unrun external candidate under the original120s/2MiB
bound; both external direct-helper lists must be empty, while exact selected
ZFS/constructor/producer comparisons remain required. External ZFS retains its
own helper through its existing extra-refs mechanism. No new native context,
staging rerun, alternate recipe, helper removal or shared product edit is
needed. Candidate integrated metadata is accepted within this precise boundary;
120 load/qualification and external candidate equality remain unproved.

**120 core-fixture config-interface clarification.** The new assertion
`selected.builtin.config.CONFIG_ZFS == "m"` failed after15.806s because it
assumed a parsed configuration interface that this recipe does not provide.
`generic.nix:270` explicitly passes only MODULES/FW_LOADER and known livepatch
attributes to `manual-config.nix`; the latter's default no-IFD interface is
not the generated .config. Saved actual staging/candidate projections both
have absent ZFS config attributes and no direct zfsBuiltin feature. Retain the
failed receipt and remove only that fabricated parsed-config assertion.
Keep exact staging kernel/config/dev/source/ZFS drv/output comparisons, closed
merge/feature policy and moved runtime-helper assertions. The existing113
owner uses that same interface and does not assert CONFIG_ZFS. No new source
acquisition, IFD, configuration realization or reference/context repeat is
needed before resuming the affected quick gate within its allocation.

`common-config.nix:39,61` requests ZFS=y only for a direct zfsBuiltin feature;
the preserved merge marker does not provide it. This establishes request
policy, not the value of the final Kconfig output. If a request-string assertion
is retained, `configfile.kernelConfig` is the available intermediate request
interface and must be described as such; it must not replace the exact config
derivation/output comparison or pretend to parse .config. An extra absence
assertion is unnecessary when existing feature-policy and identity checks
cover the regression. Lead prose should describe preservation of staging's
ZFS source-integration construction and exact kernel/configuration outputs,
without claiming this metadata check observed CONFIG_ZFS=m. A provider Kconfig
default alone would not prove the generated configuration either.

### Historical48 strict import mismatch: source disposition and exact evidence gap

This source-only assessment covers ac481's failed original producer retained
under `cleanup-old-solution/qualification-ac481-48123962297-preservation/`.
Its complete `original-producer-nix-log.stdout` is81,382 bytes, SHA256
`bfea4a2a3cf1acd859c6f192a79e26ec9aeb3196646712bf8fb7bf83342d6ac2`;
the directory/file were verified0700/0600, ignored and untracked before reading.
I1 owns runner protection/cache operations; no further runner request, native
evaluation, build or source change is released by this assessment.

**Established failure and provenance.** The log reaches kpatch SUCCESS after
16m57s, then fails `checkPhase` solely because actual27 livepatch imports differ
from expected20. All20 expected entries remain. The seven additions have
object `sunrpc`, position0: `__xdr_commit_encode`, `nfsd_debug`, `svc_reserve`,
`svc_xprt_put`, `xdr_encode_opaque_fixed`, `xdr_reserve_space` and
`xdr_restrict_buflen`. Other compared fields passed this inspector invocation;
that does not establish artifact capture, kernel admission or runtime safety.

The20 names are literal `build.expected.imports` in
`os/livepatches/batches/6.12.48/1/default.nix:37`, copied into the producer's
expected JSON (`os/packages/livepatch-module/default.nix:48`). They entered
with the earlier41a4da88 release construction: same selected Linux source,
ambient8c5 OS package environment and original six-patch kpatch, before this
branch's historicald2ed/native-tool/provider-table recipe. The target page's
earlier20-import accepted receipt belongs to that earlier exact artifact; it
does not supply the old target/compiler/producer identity needed to equate it
to the current candidate. No old-reference campaign is needed to establish
this limit. The current declaration correctly stops an unreviewed output.

The original and patched partial-module builds now import unrebuilt provider
rows through recipe-selected patch0007 and preserve them for subsequent
`create-diff-object` (log964–1018,1106–1151,1514–1517). The latter receives
the NFSd original symbol table and patched `Module.symvers`. This establishes
a changed symbol-context input as well as a changed selected tool environment;
the log alone cannot distinguish compiler/inlining effects from kpatch's
provider-table-driven import classification. It does not show a new semantic
replacement: changed objects remain scheduler build_policy, NFS nfs4state and
the release-framework carrier core; replacements remain sched_setaffinity and
nfsd4_sequence.

**Source explanation and its limit.** Narrow reads of the existing exact
selected Linux source archive show all seven source exports in
`net/sunrpc/{xdr.c,svc_xprt.c,sysctl.c}`. Existing nfsd4_sequence already uses
xdr_restrict_buflen/svc_reserve and calls free_conn (which calls svc_xprt_put)
and nfsd4_replay_cache_entry. The latter uses xdr_reserve_space,
xdr_encode_opaque_fixed and xdr_commit_encode (inline call to
__xdr_commit_encode), with debug calls consistent with the nfsd_debug dependency.
The NFS payload changes reply-size preflight around existing buffer handling;
it does not add seven unrelated subsystem operations. This is a credible
ordinary NFS/RPC dependency explanation, not a reconstruction of compiled
calls, binding or actual target availability.

`inspect.py:335–430` inventories every `.klp.sym.` name and compares exact
sorted sets; it does not filter weak symbols or prove target resolution.
Position0 does not mean weak or optional. The selected Linux
`kernel/livepatch/core.c:156–260` resolves the encoded object/name through its
symbol table and requires a unique match for position0. Export declarations
or Module.symvers rows alone do not prove that condition. These livepatch
symbols are also distinct from the ordinary undefined imports checked by the
kpatch CRC loop at log1617–1728. The eleven earlier BPF/XDP version-disagreement
diagnostics at1162–1172 were nonfatal here; retain them and do not claim that
the final strict import result resolves their artifact relevance.

**Smallest next evidence boundary, for separate allocation.** Obtain the
already-produced failed module and its emitted inspection/closure records,
not a rebuild. The exact log/source names are `/build/<batch.moduleName>.ko`,
`/build/inspection.json`, `/build/closure.json` and
`/build/tmp/cache/tmp/changed_objs`. Preserve module bytes/hash and read its
symbol bindings/types, livepatch relocation entries and ordinary modversions.
For the seven additions, establish the referencing diff object/section,
encoded provider, position and exact target provider's unique symbol. The
authoritative original target dev Module.symvers locator is already in I1's
protected input receipt; read the seven rows there, including owner/CRC/export
class, without inferring their presence from an empty result. If needed for
classification, the log names the existing original/patched/output
`fs/nfsd/nfs4state.o`, NFSd `.ko.symtab`, `target-Module.symvers`,
`dependency-Module.symvers` and original merged table beneath its temporary
cache, plus patched `/build/src/Module.symvers`. Use these exact saved-build
files only. The target SUNRPC ELF must be identified from the protected
selected output's authoritative module listing, not a guessed compression
suffix or another kernel. Check the existing ordinary modversion rows against
the selected target table to scope the logged CRC diagnostics.

There is **no known retained host mapping for the failed sandbox files** in
the current evidence. `installPhase` never ran, so the intended installed
module/evidence paths cannot be presumed present. First establish a retained
exact-file locator from the existing failed-build receipt. If unavailable,
return that exact gap; do not search host/workdirs/cache or launch another
producer. A separately allocated direct-file read/ELF analysis should be one
finite batch (expected seconds, at most120s and bounded diagnostic output),
with no builds, substitution, module loading or setup loops. Preserve the
original failure. Current protected dev bytes are not asserted equal to an
unobserved original historical development output.

**Correction decision remains conditional.** Do not append the seven names
merely to pass inspection. If exact relocation/provider evidence confirms
only intended replacement dependencies with valid target resolution, the
smallest correction is the release-local exact expected closure and its
target-page explanation, keeping exact comparison and all other assertions.
If the evidence instead shows an erroneous provider/relocation, correct the
owning recipe-selected kpatch behavior; do not hide it in the declaration.
No fix is selected or implementation allocated until that distinction is
settled. `os/livepatches/lib.nix:1028–1067` includes expected imports in
producerDigest/inputDigest and thus the generated module name: changing the
list naturally creates a different candidate, not an identity-preserving
documentation edit. No forced digest/name, global import allowlist, config
change or automatic release/payload renumbering is part of this direction.

Any later correction keeps the historical target/config/source/tools and
selected-only cache contract, preserves exact113 and the separately protected
120 construction, and requires full strict artifact inspection plus a fresh
ordinary exact-input qualification before admission claims. A declaration-only
repair belongs with the existing B producer/consumer owner; a tooling defect
belongs with A and its coherent protected source closure. Lead settles the
actual fold after evidence, preserving C's necessary ownership and exact F/R
logical patches, without a sixth repair commit. Reuse unchanged source/metadata
proofs within their scope; do not reuse an old artifact qualification for the
new producer. Product prose stays on the owning48 target page once facts are
settled; no raw host/module identifiers belong there. Original protected roots,
captures, c888 source and excluded persistent46087 remain untouched.

**I1's allocated target-only follow-up.** The single exact-input read returned
all seven records once in the protected target table, owned by
`net/sunrpc/sunrpc`. Its authoritative modules.dep selected one SUNRPC module;
I1's selected existing pyelftools parsed the decompressed bytes in memory.
Each name has exactly one defined GLOBAL/DEFAULT symbol (six functions and
nfsd_debug data). This closes the static target-provider availability and
position0 uniqueness gap for those protected bytes; the exact table/module
hashes, rows and receipts remain in I1's controlled preservation evidence.
The failed-build receipts still contain no sandbox-host locator. Consequently
the failed module's actual relocation origin/binding and ordinary modversions
remain unobserved, with no automatic expected-import change or runtime claim.

**Next evidence package: ordinary capture failure diagnostics (sufficient
source boundary).** The target-export question is closed by I1's allocated
receipt. The remaining evidence requires a new ordinary producer attempt;
there is no supported recovery locator for the earlier failed sandbox. This
brief authorizes no attempt, probe, rerun or implementation by D. I4's120
source/history window stays exclusive until lead sequences the next package.

The existing producer already leaves its uninstalled module, inspection.json,
closure.json and changed-object files in the build directory when strict
inspection fails. `capture.sh:107` currently invokes Nix inside process
substitution: the shell loses Nix's status, then rejects the empty output list.
It copies evidence only from successfully installed output. The capture job in
`.github/workflows/livepatch.yml:258–440` uploads only on success and always
cleans its own workspace. Merely making that upload unconditional cannot
recover uninstalled files. Nix's ordinary `--keep-failed` interface supplies
the needed failed-build preservation without changing any derivation string.

The minimal implementation owner is C's CI boundary:
`tools/livepatch/capture.sh`, `.github/workflows/livepatch.yml` and the existing
`tools/livepatch/tests/verify-capture.sh`. Keep collection within the existing
capture script; no diagnostic service, registry, build variant or new producer
output. Add a private optional `--diagnostics-dir DIR` capture-script argument,
passed explicitly by the ordinary workflow to a sibling of its successful
`capture` directory. Existing callers without it keep their interface. This is
job scratch, never an input to capture verification or qualification consumers.
Use the already locked shell/coreutils/jq tools; raw ELF preserves relocation
and modversion information, so collection does not need another binutils,
Python package or tool acquisition. No `uses` reference changes are needed.

**Exact invocation and collection.** Resolve one compact record from each
already-selected real producer attribute before building: drvPath, outPath,
output names and actual normalized manifest. Bind it to source revision, lock
hash, selected set/release and the existing plan. Require the ordinary single
`out` output; invoke that exact drv/output once with normal `nix build
--keep-failed --no-link --print-out-paths`. Do not override arguments, phases,
checks, builders or names. Capture stdout/stderr in private scratch and retain
the command's exit status directly, rather than via process substitution.
On success require the expected output and follow all existing strict capture
checks. On nonzero exit collect diagnostics best-effort, then return that same
nonzero status even if collection fails. Never rerun the producer in the script.

The failed directory must come from Nix's explicit keeping-build-directory
diagnostic in this invocation's non-coloured C-locale stderr. Parse that exact
diagnostic, not arbitrary `/build` text or filesystem search; do not guess a
directory from a drv basename. Admit only an unambiguous canonical, readable,
non-symlink failed directory associated with the selected producer invocation.
Validate the expected module name against the manifest and, when present,
inspection's name/hash against the copied module. Multiple/unrelated dependency
failures, absent/malformed keep-directory records, unreadable directories or
identity contradictions produce a diagnostic gap, not a fallback scan or a
claimed complete collection. A Nix-version diagnostic-format difference is an
ordinary failed evidence result to return; it does not authorize another build.
No sudo, daemon setting change, guessed mount mapping or whole-store scan.

Copy only regular, canonically contained files into fresh0700 job scratch,
with0600 files and hashes/sizes recorded. The fixed primary set is the exact
`<moduleName>.ko`, inspection.json, closure.json and
`tmp/cache/tmp/changed_objs`. Retain the evaluated expected manifest alongside
them as expected input, clearly distinct from emitted evidence. Copy the
changed-object list's corresponding `tmp/cache/tmp/output/<object>` files,
admitting only safe relative `.o` paths under that directory. These are the
pre-coalescing diff objects needed to trace final livepatch relocations. Also
copy existing `tmp/cache/build.log` and the named original/merged/provider
tables (`tmp/cache/tmp/Module.symvers`, target-Module.symvers and
dependency-Module.symvers, plus `src/Module.symvers`) when present. The generated
release header is a small additional exact identity check. Do not copy the full
kernel/source tree, environment dumps, home, credentials, worktree or GC roots.
Record missing files and incomplete stages explicitly. For this inspection
failure, absence of any primary file means incomplete diagnostics; never create
a replacement inspection/closure or set matches=true.

Keep at most64 copied regular files and128MiB total, including the module and
log, with primary evidence first. Check sizes before copying, refuse oversized
files without truncating them, and record omissions. The expected current case
is well below that bound; an unexpectedly large artifact is a gap to return,
not permission to upload the sandbox. The unstripped module contains its
`.symtab`, `.klp.rela.*` and ordinary version sections; copying it and the
emitted diff objects makes later selected-tool relocation/modversion analysis
possible without running those tools during capture. Hash the staged copies
and retain source/command/status and completeness in a compact diagnostic
receipt. No new acceptance schema or alternative qualified capture format.

**Failure, upload and retention.** Add a separately named failure-only
`actions/upload-artifact@v7` step after capture, before workspace cleanup, using
only the diagnostic directory. Preserve the capture step's failure: no
continue-on-error, successful capture hash/output, cache copy, profile update
or downstream qualification admission for this producer. Keep the existing
success artifact and its strict verify/publication ordering unchanged. A
partially completed set is still not a valid capture. Workflow cleanup must
retain the job's staged diagnostics when their upload fails; it may clean that
owned scratch after successful upload. Extend the existing workflow fixture
for this ordering/status distinction rather than adding another checker.

Use the existing30-day Actions artifact retention. These artifacts are available
under repository Actions access and must be treated as repository-readable,
not a secret channel. Only the public-source module/structured build evidence
and bounded build log belong there; do not upload private operational receipts,
environment variables or cache credentials. Raw command stderr and the exact
host failed-directory locator may stay in private job scratch/logging as
needed; the uploaded file inventory uses paths relative to the failed build.

`--keep-failed` can retain a large kernel sandbox outside the existing job
workspace. The minimal patch must not add arbitrary recursive deletion of a
path parsed from stderr or widen `ci-workspace.sh` cleanup authority. Record
the exact newly kept directory and its pending failure-analysis consumer in
the job result; account for this temporary disk use when lead allocates the
single attempt. Its normal release condition is completed verified diagnostic
extraction/review, not an invented permanent user-release obligation. No
cleanup is allocated here. Existing original protected roots/captures/source
roots remain separately explicit-user-release, unchanged. Missing directory
access or insufficient retention capacity is a stop, not a privilege workaround.

**Checks, identity and next attempt.** Extend the existing mocked capture
fixture with: successful capture unchanged; Nix failure with one stdout path
still returning its exact nonzero status; expected inspection mismatch yielding
the byte-exact module/JSON/changed/diff-object subset while capture.json remains
absent; missing/ambiguous keep-directory record; unrelated/symlink/escaping
paths; missing primary file; size limit; and collection failure not replacing
the original build status. Keep producer cache/profile actions unreachable on
failure. Use synthetic temporary files only, not a real failed Nix build.
Run shell syntax plus this existing focused fixture and affected workflow/tool
inventory assertions in the retained declared environment, expected seconds
and at most180s for the local batch. No full qualification suite, kernel build
or new source acquisition. If the supported Nix diagnostic cannot be handled
without extra machinery, return the precise interface gap before expanding it.

The owning capture/workflow files are outside kernel/kpatch/module construction
and the closed recipe source records. Preserve the exact113 and corrected120
target/producer/manager evidence from I4, and exact48 current inputs; source
scope plus unchanged selected constructors supports reuse, with no frozen
reference rerun. Advance only C for the caused CI evidence repair, preserving
the other logical owners where untouched. Source comments should explain why
failed evidence is separate; no new product page or broad process exposition
is needed. Lead owns acceptance, history window, independent affected review
and publication.

After those checks/review, lead may allocate **one** ordinary Actions attempt
using the existing qualification workflow/selection (its existing exact48
kernel_versions input supports a targeted run). This is not a dispatch or
rerun authorization. Expected producer cost is the observed approximately17min
plus capture; choose a finite attempt budget at allocation and stop on the
first failure/result, with no automatic retry or extra matrix. If strict
inspection fails again, require original failure status and the complete,
hash-bound diagnostic artifact before any import-list decision. If it passes,
normal capture/qualification gates still apply; successful compilation or
diagnostic collection alone never establishes kernel admission.

### Backuper48.1 preparation: independently released byte comparison

The user's deployment-preparation priority does not authorize production load
or integration. The supplied original target is the protected backuper2.prg
boot recovered earlier; no request for that reference again is necessary.
Architect0's retained identity/settings/capacity are reconfirmed. Source-only
design is independent of I4's120 review and I1's capture-diagnostics package.

**Sufficient independent execution boundary, lead allocation pending.** Compare
current cached integrated48 image/config bytes with the original protected
captures. This need not wait for a failed ELF or closure correction. I1's
accepted final cache packet is
`cleanup-old-solution/qualification-ac481-48123962297-preservation/cache-transfer-20261208/`:
assessment SHA256
`e5b7883ad8e47dec4c1c3a547a770f098f7b1313eb644a31d015043cfdf5c818`,
public-after-transfer SHA256
`2db924bd3f3aa72a35bfc50aa7ce5b32912900fd77f59d790814b94cfb0516bc`.
Its integrated-out/config entries and corresponding raw narinfo bodies supply
the exact two public NAR URLs, expected signed hashes and sizes. Those files
were verified private/ignored/untracked before reading. The prior pre-copy
public-cache-seven-availability receipt is superseded for availability only.
Do not query endpoints, enumerate caches or repeat the completed copy/signature
campaign. Fetch only those two already recorded immutable NAR URLs into owned
private scratch, verifying their recorded hashes and sizes before extraction.
This is a bounded evidence download, not Nix store import, substitution or build.

The image is `/bzImage` within the integrated-out NAR; the config is the
regular root file in the integrated-config NAR, as proved by historical
`generic.nix:188` (`mv $buildRoot/.config $out`). Use the existing Nix archive
reader to read those two members without realizing a derivation or restoring
the archives into the store. Validate archive member kind; an unfamiliar
format/missing file stops the batch rather than starting a custom parser or
tool acquisition. Reuse the retained verified Nix/tool environment. Each
download gets at most120s and no automatic retry; combined expected archive
bytes are106,848,016, with128MiB archive budget and bounded extraction scratch.
Expected work is seconds to a few minutes; stop on absent input, transport,
hash/size/type mismatch or limits. No SSH, host-state read, kernel/source/tool
build, substitution, root/GC/cache mutation or cleanup is included.

The original oracle is
`original-boot-provenance/20261208-654c5f9a/provenance.json` and sibling
`boot-image.config`/`boot-image.notes`, protected by explicit user release.
Use its imageBytes/imageSha256 (10,126,336 bytes), configBytes/configSha256
(225,918 bytes) and notesBytes/notesSha256 (48 bytes). Exact raw paths/hashes
were supplied directly to lead/I4 through the controlled handoff; do not put
runtime host/store identifiers into product docs. Verify the original capture
files against that receipt before comparing, without touching its registered
boot root. Hash the current archive's image against original imageSha256 and
compare its config byte-for-byte with the protected config. If the image
matches, its embedded config/notes match by byte identity; no repeat image
decoder is needed. If either differs, preserve the exact result and stop the
compatibility claim; bounded content diagnosis is separately allocated.

The local same-named kernel is the retained **original**, so rereading it cannot
measure the runner's newly published realization. I1 also reports different
original/current whole-kernel NAR sizes; do not assert whole-output equality.
Image/config equality alone does not establish equality of every modular
provider. Compare the relevant original/current NFSD/SUNRPC/auth_rpcgss/ZFS
provider bytes separately if existing old-boot evidence requires them, using
authoritative original module links/current NAR listings under a later finite
allocation. Do not silently add those reads to this two-file checkpoint.
Original dev/vmlinux/Module.symvers bytes have no historical baseline; current
protected tables cannot retroactively supply it. Report image/config results,
scope and residuals independently of artifact/VM readiness.

### Ready-for-backuper48.1: staged delivery and acceptance

**Goal and authority.** Prepare the exact historical48 `.1` for the user's
backuper trial, with a usable deployment/rollback handoff. This is not a claim
that it can already be loaded. Source head2818e316/tree9cd2643 on28f31 preserves
120 by the reviewed recipe direction; its independent review proceeds while
48 diagnostics and the independently released image/config check run. The
user's conditional merge intent applies after successful backuper validation
and ordinary full-branch gates; no merge or production operation is allocated.
Keep the original boot/captures, current protected runner inputs and excluded
persistent46087 intact. Cache input copying is complete with ordinary90-day
destination profiles; do not reopen that completed provision task.

**Shortest sequence.** First finish/review/fold I1's three-file failed-capture
change, then use one ordinary selected48 Actions attempt to obtain the missing
ELF. Keep its failure and diagnostic artifact separate from qualified capture.
Diagnose the exact artifact once: livepatch relocations/bindings from the
intended diff object, symbol positions, ordinary modversions and the recorded
CRC warnings. Reuse the now-proved seven provider records. Source/provider
plausibility alone cannot approve an import expansion. Apply only the resulting
smallest release declaration or recipe-tool correction, with strict inspection
and exact historical target unchanged; stop on a new unexplained closure.
This changes producer identity if expected imports or builder changes. No
payload/ordinal renumbering or compatibility-variant widening follows by default.

Before that corrected producer campaign, settle the source-known NFS test
prerequisite below and review the affected changes. Run one corrected actual
producer through ordinary Actions; require successful strict ELF inspection,
canonical capture, verified module/manifest/inspection/closure hashes and exact
target/deriver/requisites. The normal workflow must publish and verify that exact
successful producer closure, signatures and NAR contents before consumer jobs
use it. Failed diagnostics never enter this route. Stop after the first failed
interface; no automatic producer retry, manual runner build or equivalent
replacement artifact. A later source correction gets only its justified next
attempt. Original17min compilation is the current estimate, not a guarantee;
allocate45min for each producer/capture stage after prerequisites are present,
with phase/resource review at15min boundaries. Unexpected kernel/toolchain
realization, disk pressure or an exceeded bound returns to the owner.

**Qualification policy versus producer identity.**
`os/livepatches/lib.nix:1505–1521` normalizes only `unit.batch` into the producer.
The release's qualification record and documentation sit beside that batch.
Changing only qualification aging from `development-short` (300s) to `release`
(1800s), or correcting a qualification-only helper, changes test/plan/source
receipts, not the authored producer contract. Verify the actual producer
drv/out/module identity remains equal when integrating those changes; reuse
the exact already-built artifact through normal Nix/cache capture, never
recompile merely to change dwell policy. Changing expected imports, payload,
framework or kpatch is different and requires the new actual producer above.
Do not carry an old plan/source receipt forward as a final-head receipt.

For the final successful candidate, select release1800 directly and run the
complete required campaign once, after affected quick checks and review. The
later decision below, “Direct release1800 qualification,” supersedes the earlier
short-first sequence and specifies the necessary owning process clarification.
Current48's selected300s and prior development results retain their actual
scope; none becomes1800s evidence. A failed diagnostic capture remains separate
and supplies no qualification success or retry authorization. Aging selection
alone must not rebuild an unchanged producer.

**Finite actual rows.** Keep exactly the current48 required set: lifecycle,
busy-transition, aged-transition and failure/recovery on real AMD and Intel/KVM
(eight generic rows), plus the single AMD NFS operation-safety oracle. A
targeted ordinary CI row must account for every eligible ordinary test and only
the prerequisite exclusions proved for its exact captured target. The later
final-delivery selection clarification below corrects the earlier assumption
that the old four-exclusion profile applies to current6847. Do not add skips to
hide a failure. Generic raw kernel insertion/reversal rows and the private synthetic
manager fixture are not an actual48 old-boot manager qualification. Every
canonical row needs one successful identity-bound result; final count closure,
current-source ordinary CI and applicable quick/review gates remain mandatory.
The existing manual exact-kernel workflow input selects48 and its ordinary row.
A push changing shared capture code selects the full retained campaign under
existing discovery; do not bypass that selector. Lead chooses the targeted
ordinary Actions run for48 delivery, accounts for any already-triggered useful
shared run and avoids duplicate identical campaigns without weakening full-
branch gates. No new scheduler or matrix is needed.

Keep existing one-job-per-physical-runner ownership and fail-fast=false for
independent rows; report the first terminal failure promptly while other
independent rows may finish. Generic guests request8vCPU/8GiB. Release aging
alone adds30min per aging row before transitions. Use existing workflow
360min row ceilings and internal transition/operation deadlines, with named
progress/resource checkpoints; a deadline is not dwell evidence. Lead should
stop a stalled or resource-exhausted allocation rather than raise every limit.
The ordinary target suite has its own cost and should run only once for the
final changed inputs; no full unrelated kernel matrix is part of48 readiness.

**Concrete NFS fixture gap, independently designable now.** Protected original
config has `CONFIG_NFS_V4_1` unset and NFSD_V4 enabled. The current48 oracle's
`qualification/helpers/nfsd-sequence-reply-preflight.nix:95` mounts NFSv4.1 on
127.0.0.1 inside the patched target guest; `tests/suite/kernel/livepatch-fix.nix`
creates that one guest. Its client's missing v4.1 support makes this loopback
topology unsuitable for the mandated original target. Do not change the target
config, downgrade to NFSv3/v4.0, waive the oracle or wait for a costly campaign
to discover it. The smallest correction direction is a separate supported
NFSv4.1 client guest driving the unchanged original48 NFSD server, using the
existing VM/NFS machinery and the same fix-local oracle. Preserve persistent
mount, checksum/data operations progressing through forward and reverse server
transitions, fresh-session checks, server health, cleanup and native return.
Split client and server observations honestly. The current adapter exports
only modules/scripts, so a bounded source package must settle the smallest
existing template extension for that second machine; do not invent a generic
multi-host framework or silently add another oracle/matrix row. This is a
concrete remaining implementation brief, not an already completed check.

**Original boot and newer configuration.** Complete the independent image/
config comparison above before claiming the configured kernel reproduces the
original image. The reported whole-NAR size difference and the modular target
also require a bounded explanation or exact relevant original/current module
comparison; image equality alone is insufficient for NFSD/SUNRPC/ZFS.
Original dev-byte equality stays unknown. If relevant image/config/module
bytes differ, preserve them and return the exact compatibility question; never
force a digest/name or silently choose the reconstructed image as a new target.

The documented older-boot procedure (`process.md:668`) must be executed in one
disposable VM before readiness: use the protected original boot kernel/module
tree (or proven byte-identical copies with that limitation explicit), switch
to the final candidate userspace/config with both automatic-load options off,
prove unchanged native state and booted module-tree ownership, then use the
real manager to load exactly captured48.1, verify convergence and applicable
operation/health checks, reverse it, and verify removal/native state. Preserve
the tested old/new generations and captured identity. No original host storage,
production networking or unrelated persistent VM is part of that test.

No existing completed result covers this original48 route. The current generic
qualification boots freshly constructed target guests; the private production-
manager fixture uses a stable synthetic stack; system/livepatch-activation
uses a recorder. Those are useful unchanged proofs, not substitutes. Before
launch, an allocated owner must specify the minimal existing VM boot/config
adaptation using the protected inputs, retaining the final producer and actual
manager. Do not boot a copied production toplevel with unreviewed host services
or declare a fresh-target guest to be the original userspace transition.
Use one bounded target-only VM sequence (initial budget60min excluding already
accounted ordinary realization; stop before unexpected builds), not a new
cross-product matrix. Target mapping is known; this harness/admission evidence
is the missing facet, not missing information from the user.

**Deployment handoff and readiness claim.** Lead owns final user prose and
operator instructions on the existing48 target page/session rollout record;
an allocated implementation owner supplies exact final source/generation,
capture/module hashes and tested commands. Before claiming ready, require all
artifact, original-target, old-boot, nine-row release-class/count closure and
ordinary-CI gates above, plus affected independent review and preserved exact
113/all-seven and120 identities. State scope honestly: qualification supports
the bounded trial; it does not report a successful production load, approve
mixed fleets or turn a preventive patch into recovery. Keep the final branch
held on any unresolved gate and report what blocks tomorrow's trial.

Prepare the later user operation with `boot.kernelVersion = "6.12.48"`, build1
and the unchanged historical integrated/module policy; both loadOnBoot and
loadOnSwitch false and autoApproveTaskPause false. The final deployment
configuration must select the exact captured target/producer; an OS feature
head alone does not establish that the backuper configuration does. Existing
configuration inputs/metadata should supply this binding under a separately
allocated preparation check, without a production switch. Just before the
user's later activation, the operator confirms the known boot is still current,
healthy native state, exact configured capture and no old/unknown module or
unresolved transition. Those are time-sensitive operating checks, not a new
host query by D. Monitoring and application backup/NFS integrity checks must be
ready before the trial. A previous Oops/target failure makes preventive loading
ineligible; follow existing service recovery, not livepatch-as-repair.

The prepared manual action is `live-patches load 1` once, with success requiring
the exact module, enabled1/transition0/replace0, expected48.1 release, continuing
workload progress and health. Do not preapprove process-pausing assistance,
force insertion/transition, stop NFSD to manufacture convergence or repeatedly
toggle the patch. On rejection/pending state, retain diagnostics and follow the
manager's status/recovery contract. The later rollback is normal
`live-patches unload 1` only while the matching generation owns the active tip;
require reverse convergence, removal and native state. It restores vulnerable
native behavior, not a fix. Configuration rollback alone cannot unload; retain
the generation managing the loaded stack. Prepare an independently approved
native-fixed recovery generation/service fallback if needed; the fact Linux
6.12.117 contains the fix does not approve any particular recovery image.

**Final88 operator amendment (da24cd16; source/saved evidence only).** This
updates the readiness facts above without rewriting their earlier failures.
Published/reviewed source is88e4dab5422fbe1748733637c5a86a03f0b661b3,
tree65c34a3d8cf8c6f591cef1031fcbcba718a18b60. Release6.12.48.1 is ordinal1,
payload revision2, additive/replace0, predecessor native6.12.48; it contains the
affinity intersection and NFS SEQUENCE reply-preflight fixes. Accepted manual88
capture5c6fe518 binds target `configured-6-12-48-6847b258af51`, producer
`/nix/store/7s0ff2zsnmb4c0869mp09a8hi464j1iy-lp_61248_1_762526e0b48b-2`,
deriverp7r1vki294gdq00d63d6i1njjm6k3l7h and module
`lp_61248_1_762526e0b48b.ko`, SHA256
d1798959eea6925c7a6db5465679bb9842d12c2bfbb23372c82a12f72c56e552.
Full manifestf0b0d4a9/input762526e0 and producer NAR09dc17f9 retain their exact
accepted values in
`qualification-manual88-48285827705-checkpoint3/capture-artifact/capture.json`
and its verified packet; plan4e53f092/capture4b2a9e87/verification51b0d2c5
remain the genuine88 provenance authority. No113/all7/variant/lineage or120
identity constraint is relaxed.

Root now accepts original-kernel trial B649b8ba7: CLI0/663.612863s,
expected_success, actual load1/NFS integrity+progress/reverse/unload/native
return and current owned teardown. Its exact source/candidate are88, but its
plan/capture inputs remain genuine31. Delivery3ce505e1, oracleb6d272e3,
olderBoot650e1e7c and effectsa2562913 under
`original48-b18-normal-88-20261209-i4/convergence-B/` own that scope; same-run
binding5bf662e0 does not erase wrapper1/378b or historicalUnknownEffects=true.
The immutable target page's older campaign-pending prose is supplemented by
these later receipts and accepted manual88 nine-row results7face1d3/6d034f39.
Ordinary88 job148267757240 remains failed. I1's single12:49 inventoryb9ebeac0
reports12/12 artifacts with the owning ordinary artifact absent: availability
only, no failing command/cause or successful ordinary result. The earlier404
stands. The later authenticated provider annotation establishes a runner
diagnostic-write quota exception, not an observed product assertion. User now
directs: "runner3: don't bother, it's in a vpsadmin vps, the dataset will
auto-expand". This closes D's proposed quota/owner-input prerequisite and
supersedes its later investigation proposals; no further runner inquiry is
queued. Root released I1's ONE full selected-workflow rerun8d2d1084. Main CI is
now SUCCESS; manual attempt2 remains runtime-observed in_progress at15:14Z.
I1 owns its bounded status snapshotc61ad715; earlier failure is not recast as PASS.

**User-owned production-channel pin and manual loading.** User confirms:
"I will pin the appropriate vpsadminos commit in production channel in
vpsfree-cz-configuration and deploy it". Accept that route; no further checkout/
revision/machine-tuple question or separate D evaluation is a prerequisite.
Reference source is existing configuration86e19685313270d88e4db30038c056ce4b807abd,
not a claim about the user's eventual checkout or generation. Its `flake.nix`
maps channel `production`, role `vpsadminos`, to input `vpsadminosProduction`.
`cluster/cz.vpsfree/nodes/prg/backuper2/module.nix` explicitly selects that channel
for `cz.vpsfree/nodes/prg/backuper2`. The documented normal exact pin command,
for the user to run in their configuration checkout, is:

```sh
confctl inputs channel set --commit production vpsadminos 88e4dab5422fbe1748733637c5a86a03f0b661b3
```

The named machine imports common storage/all and `configs/node/base.nix`.
`configs/node/kernels.nix` selects a runtime override, then the checkout's ignored
`kernels.json`, then the OS default; this committed snapshot has no explicit
backuper2 runtime override. Preserve/select6.12.48 for this live-update generation
through the user's ordinary runtime mapping or an explicit node setting. Build1
and source-integrated ZFS are already candidate88 defaults. The intended values
remain:

```nix
boot.kernelVersion = "6.12.48";
boot.kernelBuildRevision = 1;
boot.zfsBuiltin = true;
services.live-patches = {
  enable = true;
  loadOnSwitch = false;
  autoApproveTaskPause = false;
};
```

Here historical-9e13 integration retains in-tree **loadable** ZFS/CONFIG_ZFS=m;
the option name does not authorize changing it to modern builtin=y or external
ZFS. The inspected site files have no live-patches policy override. Candidate88
`os/modules/services/livepatches/default.nix:622–659` defaults enable=true,
loadOnBoot=true, loadOnSwitch=false and autoApproveTaskPause=false. This
no-reboot switch/manual-load route retains loadOnSwitch=false and
autoApproveTaskPause=false; it requires no loadOnBoot change. Future boot
loading policy is the user's independent choice.
No additional implementation or review/test campaign follows from this source
reconciliation. User owns the normal named-machine build/deployment and actual
load; no future built generation or effective runtime mapping is asserted here.
An actual target/producer mismatch remains a stop under the existing manager
contract, not authority to replace original inputs.

**Future user operation, not production execution evidence.** After the CI,
configuration and operator-admission gates close, retain the original booted
generation/module tree and a generation managing the exact loaded stack and
schema1 receipts through reversal/recovery. The protected original root/captures
remain explicit-user-release only; snapshot5lx/originalBootbacf binds image721a,
config17d9 and notes9eae. It is not a new host observation or signed rebuilt
image, and must not be repaired/replaced to equal public-cache bytes.

1. Establish the still-current healthy native boot and its boot ID/module-tree
   authority; `uname -r` alone is insufficient. Inspect the current generation's
   supported status interface (do not assume an old scalar manager accepts JSON),
   requiring no legacy/unknown module or unfinished intent and native6.12.48.
   Confirm monitoring/reader compatibility and normal backup/
   NFS health, operation progress and a known data checksum before activation.
   An earlier target failure, unexplained Oops or unreliable state is ineligible.
2. Deploy/switch the **verified site generation** through its normal user-owned
   configuration route without rebooting, retaining loadOnSwitch=false and
   autoApproveTaskPause=false. The VM exercised
   `<candidate>/bin/switch-to-configuration test`; its candidate path, synthetic
   services and two-ip fixture setup are not production configuration commands.
   Confirm unchanged boot ID, original boot/module-tree ownership and native
   state after the switch, now with the new manager's complete, identity-correct
   `live-patches status --json`; service/switch success proves no loaded patch.
3. Use that generation's `live-patches load 1` once, without --yes. Require the
   exact captured module, enabled1/transition0/replace0 and release6.12.48.1;
   verify continuing backup/NFS operations, retained data checksum, fresh-session
   usability, kernel/host health and applicable container-affinity behavior.
   Do not substitute VM traffic or raw insertion success for application checks.
4. For an approved rollback of the active tip, use the matching generation's
   `live-patches unload 1`; require reverse convergence, module/link cleanup,
   native6.12.48 and repeated integrity/progress/health checks before any older
   userspace switch. Rollback restores vulnerable NFS and old affinity behavior.

On rejection, pending state or failed checks, stop and retain status, manager
invocation/syslog evidence and `/run/vpsadminos/livepatches/` operation receipt.
Use `live-patches blockers 1 --json` only for diagnosis; status/exit0 is not a clean
state assertion. Decline task-pausing assistance; autoApproveTaskPause=false
does not disable a manual TTY consent prompt. Ctrl-C stops manager work through
ordinary cleanup; the kernel transition may continue or converge. Preserve its
receipt and wait for its owner/guardian
join before replacing userspace. Same-direction receipt recovery or `cancel 1`
needs an explicit state-based operator decision, not a load-retry loop; forward
pending uses cancellation rather than unload. Never force, manually remove
metadata, stop NFSD/user workloads for convergence or roll back to an incapable
manager. Unhealthy boots follow service failover/fencing and an approved
native-fixed recovery generation; none is identified/approved in these records.
Linux6.12.117's source fix does not supply that missing deployment identity.

Owning immutable88 authorities: docs/os/livepatches/6.12.48.md,
process.md (configured/running boot, older-boot qualification, manual commands,
receipts, rollback and automatic loading), and
os/modules/services/livepatches/{default.nix,live-patches.8.adoc}. This amendment
settles the handoff contract and the confirmed production-channel route. User retains
deployment/loading; production validation precedes any whole-branch integration,
which still needs its separate direction and final gates. No production/source/
config/ref/root mutation or new review/check queue; D parked/capacity free.

**Ownership/dependencies.** I1's diagnostic C fold and I4's120 affected review
can finish now. The two-file byte comparison can run after lead confirms I4
capacity, independently of ELF. NFS topology and original-boot VM adaptations
are next bounded source/check packages, with existing owners and no broader
test framework. Failed-ELF analysis gates the conditional B declaration or A
tool correction. Qualification-only fixture/policy work folds into the existing
owning CI/consumer history as appropriate, preserving unrelated F/R patches;
no repair commit or gratuitous producer change. Final deployment remains a
later user operation. Full-branch integration waits for successful backuper
validation, final source/review/CI gates and lead's explicit merge allocation.

### NFS client topology: preserved draft at the byte-mismatch priority boundary

Source-only draft, not an implementation release. The original target lacks
NFSv4.1 client support but has NFSDv4 server support. Keep the historical48
server/config/payload/producer unchanged. The existing fix template accepts
adapter modules/scripts and creates only `machine`; it has no companion guest
hook. The normal test framework already accepts named `machines` and accounts
for their combined resources. A narrow optional adapter extension is therefore
the candidate, with the current one-machine default and other adapters kept
unchanged. Preserve `machine` as the patched server. A supported stable client
must own the persistent mount, worker/checksum/progress and fresh-session
operations; manager inventory, transitions, NFSD/grace/lease observations and
server shutdown remain on the server. Both guests need health and cleanup
checks, with the existing oracle/row/marker semantics retained.

Before release, settle the exact companion/network interface and prove the
client does not inherit the historical48 selection: `tests/make-test.nix`
applies global configuration/modules to every vpsAdminOS guest. The current
`run-profile.sh` invokes the ordinary test runner; it supplies no independent
client configuration. Reuse normal VM/NFS networking, not a new runner. Owning
changes remain the generic fix template, the48 helper and its existing focused
check, plus the narrow target prose owned by lead. No edit, native check or
allocation follows from this draft. The old-boot harness remains separate.

### Historical48 image mismatch: sufficient local artifact diagnosis brief

**Priority and evidence.** Architect0's live same-session Astra/xhigh/write
identity/capacity is reconfirmed. Prior readiness scope is complete; NFS design
is parked at the explicit boundary above. I4's byte comparison has joined and
stopped at its first mismatch. Its accepted
`cleanup-old-solution/backuper48-byte-comparison-2818/comparison-result.json`
has SHA256 `d3e65d86cd38b2de076384f05e1cce07a47db4a4b5c07b3c747146868d1759f6`.
The signed current NAR size/hash passed; extracted `/bzImage` is10,126,336 bytes
with SHA256 `f2b8933b787d0e3dc5e45589e7b727a5c7f93dcf298d30ed718353840dd90d80`.
The protected original is the same size, SHA256
`721a990efbeeaaa858b7d40595fed95e0a6e09e8e120f3290ddb650fbad5da51`.
Equal store names and image sizes do not reconcile these bytes. Original-boot
compatibility remains held; no cause or harmlessness is inferred.

**Inputs and authority.** Execution belongs to I4 only after lead allocation.
Use the already downloaded `integrated-out.nar` and `current-bzImage` in that
same private directory. The sole original image locator is `kernelImage` in
`original-boot-provenance/20261208-654c5f9a/provenance.json`; read that existing
file directly and verify the recorded hash before decoding. Its sibling
`boot-image.config` and `boot-image.notes` are the original byte oracles, already
verified by I4. Reading the named image is not permission to traverse, replace
or change the protected boot root. No redownload, SSH, store import, substitution,
build, source/tool acquisition, root/GC action or cleanup is included. I1's
exclusive diagnostics fold and120 review/identities remain independent.

**First discriminator: paired image decode, no normalization.** Reuse the
already recorded decoder in `private-backuper-build-recovery.json` (the
original08:40 reconciliation records the same method). On each image validate
the x86 header and bounds; compute setup end `(setup_sects + 1) * 512`, read
the little-endian payload offset/length at0x248, and require the complete
in-bounds zstd payload. Decode only that stream, excluding its4-byte
uncompressed-size appendix, with the existing zstd tool. Require successful
decode, matching appendix length and an ELF payload. Do not signature-scan for
an alternative stream if this exact format fails. Record original/current
payload hashes, lengths, raw setup/payload/trailer ranges and differing ranges.
The original payload length oracle is39,523,004 bytes. These boot-image ELF
payloads are not recovered original dev/vmlinux outputs.

Extract each embedded IKCONFIG and ELF notes using the existing decoder's
bounded parsing. The original side must reproduce225,918 config bytes/hash
`17d9f022289d2d38b1436eb06195bc0f48e5417c429b459165a5dea656b979eb`
and48 notes bytes/hash
`9eaee5ea5e5544e6132fa275cdb07ebdb072cbef6755b11ec50c8ed71b0800ba`.
Compare the current embedded config verbatim and report a bounded semantic
config diff if unequal; retain the raw files. Compare banner/compiler/build
strings and notes, but do not use them as substitutes for code comparison.
The original receipt has no GNU build ID; absence is not an identity failure
or evidence of equality.

If decoded ELF bytes match, locate the remaining raw image differences in the
compressed representation versus setup/decompressor/header/trailer. Identical
decoded bytes prove payload equality only. Do not label differences in setup
executable bytes harmless merely because the main payload matches. If decoded
ELFs differ, compare ELF/program/section layout and per-section raw hashes,
including every allocated/executable/data section, BTF, relocations and symbol
tables where present. Use the retained Python parsing/tool environment; the
original producer's selected readelf is
`/nix/store/87zpmcmwvn48z4lbrfba74b312h22s6c-binutils-wrapper-2.44/bin/readelf`.
Use it only if already present, or the already retained decoder for its supported
fields; do not install a tool or create an ELF-analysis framework. Record missing
fields explicitly. A differing text/data/layout/config/relocation is a material
unresolved target difference. A difference limited to known banner/comment/note
bytes may be classified only after every differing range is accounted for and
the remaining relevant layout/bytes compare exactly. Never strip, zero, rewrite
or normalize either artifact to manufacture equality. Even that limited
classification is not runtime admission or a full-output identity claim.

**Conditional module boundary.** If the first discriminator already establishes
an unexplained code/config/layout difference, return it with the compact
section/config evidence and stop; no module sweep or speculative reconstruction.
If only compression/identified metadata differs, the smallest remaining local
module comparison is the original/current `nfsd`, `sunrpc`, `auth_rpcgss` and
`zfs` files. Resolve their literal paths solely from the two existing
`lib/modules/6.12.48/modules.dep` records and, for the original, the previously
recorded boot module link. Read current members from the existing NAR with
`nix nar ls/cat`, never from the same-named local output (which is the original).
Do not guess compression suffixes, enumerate the store, follow missing inputs
or expand into all dependencies. The accepted provider packet already names
current `kernel/net/sunrpc/sunrpc.ko.xz`; its saved bytes/hash are reusable
within their proved scope, without another target-symbol availability probe.
Compare raw bytes first, then existing supported decompression only when raw
bytes differ. Compare complete decompressed ELF bytes before bounded section,
modinfo/vermagic, modversion, symbol and relocation evidence if needed. No
symbol/CRC match alone proves code equality. Missing or unexpected mappings,
unsupported compression, or a material module difference returns the exact
gap. No original dev/Module.symvers baseline is created by these reads.

**Bounds and disposition.** One local batch, expected under2min, hard180s;
each image decode at most15s, archive member read at most30s. Cap each decoded
image/module at64MiB and added private scratch at512MiB; retain raw inputs and
compact receipts with0700/0600 protection. Existing bounded Python/standard
tools suffice; no generalized comparator, disassembly campaign or test matrix.
On absent input/tool, integrity/format failure, unexpected executable/config
difference or bound exhaustion, preserve the result and stop without retry.
Report which category is actually established: compression representation,
precisely localized metadata, or unresolved code/config/module difference.
None by itself permits production loading, changes expected imports, widens
acceptance or replaces the old-boot qualification gate.

The current config NAR was **not fetched**. Embedded config comparison above
needs no download. Only if the standalone config-output versus embedded-config
relation remains necessary, identify that as a separate finite continuation:
the accepted `public-integrated-config-narinfo.body` names the existing exact
rp3yx18dznz7vmyih4zwx5d9lbxwrdbq NAR,226,032 bytes, signed NarHash
`sha256:1y36y5za49vnk50cjcai2h30vpa6kn7zzp4g80fd7391750iwamg`.
Its URL is already in the accepted cache-transfer packet and prior two-file
brief. Do not redownload the kernel NAR or silently start this unexecuted config
download. Lead owns continuation, any source correction and readiness claims;
this brief changes no application source, history or producer identity.

### Historical48 NFS operation safety: sufficient separate-client fixture brief

**Release and scope.** This completes the parked5221 topology draft. Same-session
architect identity/settings/capacity remain verified; source-only work, no native
execution or application edits. The user's cancellation-test suggestion was
immediately retracted. No cancellation/skip, coverage change or exclusion is
part of this package. The48 image difference remains a separate unresolved
deployment gate. I4 receives this brief informationally; lead owns execution
allocation and sequences it after I1's exclusive diagnostics remediation.

**Settled source boundary.** `livepatch-fix.nix` imports the exact-target
`tests/configs/vpsadminos/livepatch.nix` only into its `machine`. The ordinary
qualification job (`livepatch.yml:514`) sets neither `VPSADMINOS_CONFIG` nor
the ordinary-regression configuration; that separate configuration is used by
the later ordinary-CI job. `tests/make-test.nix` supports named machines
already, but applies any caller-supplied configuration/modules to all guests.
No new per-machine configuration bypass is necessary for the supported
qualification route. Preserve its default call arguments and refuse conflicting
local overrides normally; do not make a client silently ignore configuration.

Use a second vpsAdminOS `with-empty.nix` guest, named `nfs_client`, following
the existing `osctl/nfs-cancellation.nix` stable-selector pattern. Select
`available-kernels.nix.stableKernelVersion` and revision1 with `mkForce`, derive
the expected release/source revision from that selected catalogue record, and
disable livepatch service/autoload on the client. Never import the target
livepatch module into it. The current stable record is121/v1; its normal shared
configuration requests NFS_V4_1 (`common-config.nix:409`). This source request
is not a built-config or runtime pass. Do not copy a kernel pin, modify its
configuration, choose a fixed literal version, or turn the client into another
target/producer. No pool or container image is needed. Client resources are
2vCPU (consistent2-core topology),2048MiB; server resources remain unchanged.
The framework's existing sum accounts for both guests, with no scheduler change.

**Small template interface.** In `tests/suite/kernel/livepatch-fix.nix` retain
the existing `modules`/`oracleScripts` adapter contract and add only two optional
private fields: `extraMachines` (attribute set, default `{}`) and `targetNetworks`
(optional network list). Collect the extra machines, reject a reserved `machine`
key or duplicate names, and accept at most one explicit target-network supplier
in a row. Do not permit a replacement of the target config/kernel. If no extra
machines or target networks are supplied, return the existing one-machine
definition unchanged. Otherwise emit the existing target as
`machines.machine`, with only its supplied networks, plus the companion entries.
Use the existing make-test network/machine schema and validation; no new public
registry, callback system, dynamic planner or make-test/make-template API.

Target startup/context validation in the template remains unchanged. The48
oracle owns starting/waiting for its named client after its existing exact
context/target checks. Other113/120 helpers provide neither new field and keep
their same target, startup, scripts and one-machine topology. The113 NFS
helpers are distinct owners and remain untouched.

**Network and role split, confined to the48 helper.** Copy the existing
`crashdump/nfs-inspect.nix` topology: `[ { type = "user"; } { type = "socket"; } ]`
on both machines, normal static addresses on eth1 (server192.168.10.12,
client192.168.10.11), and the framework's existing reserved multicast port.
Do not set a host bridge, fixed host port, SSH transport or external endpoint.
The48 target stays the NFSD4.1 server with its current export root/options;
replace only the loopback export peer with the exact client address and permit
TCP2049 in the fixture firewall. Client mounts use the server's eth1 address.
All kernel/build/ZFS/payload/producer inputs stay unchanged. These networking
and userspace service changes do not authorize a target kernel configuration
change; verify that invariant with actual metadata below.

Move `nfsd-sequence-operation` and its userspace tools to the client definition
inside `qualification/helpers/nfsd-sequence-reply-preflight.nix`. Its existing
prepare/start/checkpoint/fresh/stop/cleanup interface, persistent mount ID,
fsync-write/rename/readback/checksum loop, monotonic counters and600s worker
deadline remain. `mounted` must test the actual persistent server mount,
NFSv4.1/TCP and unchanged mount ID; it must not read the client's nonexistent
NFSD threads. The Ruby oracle routes every workload/mount operation and progress
read to `nfs_client`. All captured producer/evidence checks, vendor/target
assertions, manager inventory, load/unload1 and native/forward/reverse state
checks remain on `machine` with their existing strict predicates/deadlines.
Verify the client's selected native release/source before starting the workload,
using the ordinary selected-record expectation rather than its observed uname
as the expected value. Client patch state stays native throughout.

Split readiness diagnostics honestly: client owns mount/findmnt, elapsed
seed-readiness and client dmesg; server owns NFSD threads, grace/lease files,
service state and server dmesg. Emit bounded server snapshots before/after
prepare and on its failure through the existing machine control channel, not
an RPC helper or client-side fabricated server values. Preserve150s seed
readiness and210s prepare wrapper; diagnostic failure cannot replace the original
operation failure. A small Ruby method in this same helper suffices; no extra
service or standalone collector is needed.

Keep one persistent worker/mount alive through both server transitions and
strictly increasing native/forward/beforeReverse/reverse counters, then the
final checksum/counter. Preserve the two existing fresh-mount checks using
`vers=4.1,proto=tcp,nosharecache`. Their existing contract is a fresh mount and
ordinary I/O after each transition; do not claim distinct NFS wire-session IDs
from `nosharecache` alone or add a new protocol-session test. Verify server
health at each boundary and both guests' kernel logs from their original
baselines. No NFSD stop/restart, worker restart or remount may manufacture
transition convergence. After successful reversal and workload stop, unmount
both client mounts, then unexport/stop NFSD on the server and verify zero
threads. Keep the existing marker schema/identity, including all cleanup booleans
and `kernelHealth = "clean"`, but emit it only after both guests' assertions
pass. Failure leaves the existing runner/validator failure and retained guest
evidence; best-effort cleanup cannot emit success or conceal the first error.

**Files and owning history.** Necessary application scope is three files:
`tests/suite/kernel/livepatch-fix.nix`, the48 qualification helper above, and
its sibling `qualification/check.nix`. The48 validator can remain byte-exact
because row/marker semantics remain the same. Lead updates only the target
page's loopback statement to describe the separate supported client. No workflow,
action ref, matrix, scheduler, public process/API or original48 config change.
The backward-compatible generic fixture hook belongs to the existing C owner;
the48 helper/check and narrowly owning target prose belong to B's historical48
consumer/qualification correction. Advance only changed owners at the sequenced
fold; preserve A, F/R patches/authors/messages and the five-owner structure.
Do not edit I1's capture/workflow/verify-capture files or current history in
this design package.

**Finite quick checks, allocated implementation only.** Reuse the retained
declared tools/input environment and existing lightweight qualification fixture
preparation; no kernel/producer/guest realization or source acquisition.
Render the changed helper scripts into private fixture files, shell/Ruby syntax
check them, and run the existing inventory/context/validator positive/negative
checks. Adapt the existing readiness checks to their truthful client/server
owners; preserve their time budgets. Extend this same check with two strict
machine doubles executing the rendered orchestration: workload commands may
only reach the client, manager/NFSD commands only the server, no server shutdown
until client stop/unmount and reverse native verification, no marker on client
failure, stalled progress or failed server cleanup. This is a local fixture
addition, not a new verification framework or synthetic runtime qualification.

Use at most two independent actual template metadata projections (each120s,
offline/noIFD/noSub/empty builders/max-jobs0): the selected48 NFS row and one
unchanged120 single-machine row. Project names, kernel output strings,
networks, resources, selected scripts and relevant module options only; do not
force all OS toplevels, all16 kernels or producer realizations. Require exactly
`machine`+`nfs_client` for48, correct stable client/revision/no-livepatch binding,
the unchanged exact48 server kernel output and selected target/core/producer
identities through the existing actual service assertion. Compare against
retained current48 receipts within unchanged input scope. The unchanged helper
default row must still expose only `machine` with the same kernel/script/context
and default network. Reuse113/all-seven and120 producer identity evidence only
after protected construction/batch files are proved unchanged; no frozen
reference rerun. Run the existing focused fixture body and formatting/hooks in
the retained environment (fixture batch180s), then affected independent review.
Stop on missing inputs, wrong role, identity mismatch or timeout; no wider
matrix, automatic retry or raised limits.

**Actual acceptance.** After strict artifact capture/correction and affected
review, the existing single AMD fix row must pass on ordinary Actions with this
two-guest topology, one attempt, same canonical capture/row/result validator.
Use existing per-operation deadlines and runner360min ceiling; budget30min for
the runtime row after normal image preparation, and stop/escalate the first
failed phase or resource exhaustion. Do not launch an extra duplicate row or
manual runner build. The eight generic AMD/Intel rows, targeted ordinary-CI
count closure and short/release campaign policy remain unchanged. A passing NFS
row is operation-safety evidence for its exact server artifact, not proof of
the protected original image, old-boot manager qualification, production load
or deployment readiness. Those independent gates remain held.

### Historical48 image follow-up: certificate and compressed-wrapper classification

**Sufficient finite release, execution allocation pending.** NFS5356 is accepted
and I4 owns its isolated implementation; this follow-up must not queue a second
package to it. Lead may allocate I1 after frozen publication acceptance/capacity.
D has read only saved metadata/config and exact selected source. No decode,
ELF tool, store query, application edit or native artifact operation by D.
I4's accepted `backuper48-image-diagnosis-2818/result.json` SHA256
`92429b9147545ce774f96895d94db3d03d7a116f77cf6c09a0c9183f30d377bb`
remains the complete first result:1080 differing payload bytes in10 ranges of
`.init.data`, every other file-backed section/config/notes/banner and ELF layout
equal. Modules were not compared and standalone config was not fetched.

**Source-supported candidate cause, not a harmlessness finding.** The selected
Linux commit is `5bbd15d9e42bca0ca4a8d102f5ea95cc71803e44`, already local in
`repos/linux.git`; read files at that exact object, not another checkout head.
`certs/Makefile` generates the default `certs/signing_key.pem` with
`openssl req -new -x509` and extracts `signing_key.x509`.
`certs/default_x509.genkey` specifies4096-bit RSA and
`CN = Build time autogenerated kernel key`. `certs/system_certificates.S`
embeds that DER before the trusted-key list in `__INITRODATA`; `init.h` and
`include/asm-generic/vmlinux.lds.h` place it in `.init.data` on x86.
The exact captured config has MODULE_SIG/SIG_ALL enabled, RSA/SHA512/default
signing_key.pem, empty SYSTEM_TRUSTED_KEYS, no SYSTEM_EXTRA_CERTIFICATE and
MODULE_SIG_FORCE unset. The saved differing samples include date strings and
20-byte/RSA-sized data, consistent with serial/validity/key/identifier/signature
changes, but raw samples do not establish DER ownership.

`certs/system_keyring.c:279` loads that list into the builtin trusted keyring.
This is trust material with runtime effects even though the init section is
later freed. `kernel/module/signing.c` distinguishes unavailable/absent keys
from invalid signatures and also checks enforcement/lockdown. Unset
MODULE_SIG_FORCE does not establish a permissive running boot. Do not call a
certificate difference harmless metadata, infer module admission, or rewrite
keys/config/identities to obtain equality.

**Exact existing artifact inputs.** Reuse `original-zstd.stdout` and
`current-zstd.stdout` in the accepted diagnosis directory, each39,523,004 bytes;
their SHA256 values are respectively
`aef66f356806994509c52417c16fdc3ff9e3099d6a90f83f8621424cc25ef20a`
and `301a10ce66f7366680c9282688ae8560749ecd679c6aa690f1ce4ea8c6ad72a0`.
Use the existing original/current image paths from its `inputs.json`, saved
`*-elf.json`, `payload-range-accounting.json`, and image/payload range lists.
Revalidate these file bindings, not the decoder or earlier equality checks.
No new download, original root traversal, source/tool acquisition, remote read,
store import/build, cleanup or full-output sweep.

**One local classifier, first part: exact DER ownership.** The changed section
starts at file offset36,634,624, size967,872; every changed payload byte lies
between37,495,151 and37,496,460 (half-open overall envelope). Inspect only a
small enclosing window, at most4KiB beyond either end, for one complete DER
certificate. Use the already present OpenSSL `asn1parse` and `x509 -inform DER
-noout` families to report structural offsets, serial, issuer/subject, validity,
public-key parameters, extensions, signature algorithm and fingerprints. Only
public DER is extracted; no private key read, key generation or trust change.
Map all10 actual differing ranges to exact DER fields; require the full DER
extent, no trailing malformed bytes and no differences outside it. Account for
the unchanged surrounding alignment/size words described by
`system_certificates.S` and the empty additional trust-list config. If an
already recorded symbol map is available, corroborate
`system_certificate_list`, its size and `module_cert_size`; the decoded image
has no `.symtab`, so do not claim its symbols exist or search the store for a
dev output. The DER structure plus exact source layout/config must support the
ownership claim; otherwise return the remaining symbol/boundary gap. A nearby
certificate string or a matching subject alone is insufficient.

**Second part: source-defined setup and wrapper fields.** The main payload is
wrapped in executable decompressor code. The exact
`arch/x86/boot/compressed/vmlinux.lds.S` puts `.head.text` before
`.rodata..compressed` and `.text`/`.rodata`/aligned `.data` after it. Thus the
previous label `trailer` includes executable code, not just metadata/padding.
`mkpiggy.c` defines `z_input_len`, `input_len` and `output_len` from the stream.
`header.S` embeds payload length, entry/hand-over/kernel-info offsets, and EFI
header fields. `tools/build.c` writes the terminal CRC32 over setup plus wrapper.
A38-byte compressed-length difference can change layout-derived operands, but
does not prove their correctness by itself.

Use the existing byte-range list. Setup ranges are104:105,588:590,612:613,
616:617 and16388:16389; prepayload ranges are20541:20542,20549:20550,
20753:20754,21098:21099,21124:21125 and21182:21184. Validate full enclosing
fields/instructions, not just their unequal low bytes. Offsets588/0x24c,
612/0x264 and616/0x268 are respectively payload length, handover offset and
kernel-info offset in the documented header;104 is in the EFI optional header,
and16388 is in the source-defined mixed-mode compatibility area. Bind the
actual PE/setup table positions before naming their semantics. Check each
value against that image's own recorded extents and exact source formulas.
Check the terminal4-byte CRC with `build.c`'s initial0xffffffff/no-final-xor
algorithm; do not confuse it with the zstd stream or its size appendix.

For changed executable operands use an existing host diagnostic `objdump`
from the retained declared environment (its version is analysis provenance,
not the producer compiler). The original selected2.44 readelf is absent; do
not acquire it. Read bounded disassembly windows around the six prepayload
ranges with correct32/64-bit modes from `head_64.S`, and compare the two
post-stream wrapper regions under their independently derived offsets and
alignment. Retain raw bytes and offset mappings. This may show corresponding
instructions whose only changes are source-defined immediate/displacement
values referencing the shifted compressed payload/end or post-payload code.
Do not delete those operands, strip sections, substitute expected bytes, claim
an aligned diff is raw equality, or treat a matching opcode sequence as proof
that every changed destination is correct. If complete accounting would require
absent compressed-wrapper symbols or extensive reverse engineering, stop with
that precise gap; do not build a disassembler or reconstruct a new wrapper.

**Bounds and return.** One local follow-up, expected under60s, hard120s;
each OpenSSL/objdump invocation at most15s. Add at most16MiB private scratch,
cap rendered disassembly at2MiB, retain0700/0600 raw evidence and command/tool
receipts. Existing Python may slice/hash/map known ranges; no new general
parser framework or decompression. Missing tool, ambiguous DER, any changed
payload byte outside the proven certificate, unexpected opcode/destination,
unaccounted boot field or exceeded bound stops without retry. Report trust-key
change, payload code/data equality scope and wrapper-accounting scope separately.
If DER ownership is proved but wrapper accounting remains incomplete, return
that partial fact rather than repeating image decoding or asserting readiness.

No module comparison is silently added: retain its previously unexecuted
four-module boundary for a subsequent explicitly allocated use after this
classification. Original dev/Module.symvers bytes remain unknown. Even complete
certificate/wrapper explanation supports only a bounded rebuild-difference
finding, not image identity, original module equality, strict livepatch artifact
acceptance or old-boot/runtime admission. Lead owns those next decisions and any
correction; preserve all current113/120/48 product identities and roots.

### Original48 boot to candidate userspace: sufficient one-target VM brief

**Release and dependencies.** Source/design only, following staged readiness5140,
NFS5356 and classifier5512. Architect0's retained Astra/xhigh/write capacity was
reconfirmed; no native operation or application edit was performed. This brief
is sufficient for a separately allocated implementation after I4 releases the
NFS helper. It does not queue either implementer or authorize VM execution.
Final execution depends on a successful, strictly inspected and captured48.1
producer, accepted original/current image classification and the relevant
original-module comparison. The failed artifact and same-path rebuilt kernel
are not substitutes. Original dev/vmlinux/Module.symvers bytes remain unknown.

**Existing interfaces and the actual gap.** Process.md's older-boot contract
requires a real userspace switch, not a new-kernel boot. The synthetic
`tests/suite/kernel/livepatch-set/manager.nix` and recorder activation test
provide switch/assertion patterns but do not load this actual48 artifact.
`upgrade/impermanence-from-2abbe3cc1c10.nix` demonstrates retaining a separately
constructed candidate in the boot system and activating it without reboot.
`tests/make-test.nix` emits ordinary OSVM JSON with explicit kernel, initrd,
toplevel, squashfs and shell transport; OSVM direct boot uses those fields.
Stage2 genuinely records its own toplevel as `/run/booted-system`; the current
manager's `module_tree()` resolves that generation's kernel-modules tree and
requires an immutable store location. No manager runtime override, fabricated
booted link, synthetic factory, module-name forcing or accepted variant is needed.

There is no current fixture that binds the protected original48 bytes to a safe
old userspace and then runs the actual captured48 manager. Implement one private
kernel48 upgrade fixture using the existing runner, not another VM driver or
an extension of the campaign planner. The separate-client NFS adapter5356
already supplies the relevant operation/health/load/reverse oracle.

**Small file and ownership boundary.** Use
`tests/kernel-specific/6.12.48/suite/upgrade/livepatch-6.12.48-from-9e13be53e3da.nix`
for the new transition, with a small adjacent boot configuration only if it
improves readability. Extend that kernel's existing `default.nix` registration
without changing its FDB test. Keep this new upgrade fixture's implementation
and registration together; it imports the batch-owned NFS oracle, rather than
copying that oracle or registering a second fix campaign. Its header records
the full9e13 baseline, original-byte profile, candidate target, supported
older-boot boundary and retirement evidence not yet established, per the
upgrade-test lifecycle policy. Kernel retirement removes its private owner.

Register this exact case only when an explicit private original-boot input
binding is supplied, using the existing `runnerTests`/argument mechanisms and
an opt-in environment guard in the48 owner. No change to `tests/all-tests.nix`,
global `make-test`, OSVM, test-runner or workflow selector is required. The
ordinary environment retains exactly the existing test selection; an explicitly
selected malformed/missing binding fails, never skips or succeeds synthetically.
Leave generic-qualification-only selection disabled for this separate explicit
test. The existing plan/capture/row variables still identify the real48 NFS row.
No new row, count-closure credit, public API or generic callback registry.

Extend the48 batch helper/check only for any missing boot-tree invariants during
its already existing active and native phases: retain the booted/native tree,
assert the active48.1 release link resolves to it, then assert release-link
removal and unchanged native ownership. These assertions also hold for its
ordinary fresh-target consumer. Do not fork the operation workload or add a
second load/unload cycle. Sequence those edits after the current NFS package;
its helpers/check remain the sole owning implementation. Fold this target-only
test work into B, with A/C/F/R unchanged unless actual shared code is required.
No product prose is needed beyond root's final target guidance; private original
machine/store identifiers stay in controlled receipts, not product tests/docs.

**Bind original bytes without store-path aliasing.** The original and current
kernel realizations have the same literal output pathname but different image
and whole-NAR bytes. Ordinary candidate preparation must never repair, replace
or import the current realization over the protected local original. Before
the separately allocated preparation, make a content-preserving immutable
test input from the protected original kernel output, under a distinct
content-derived path. Bind its recursive hash and original image/config/notes
hashes to the existing protected provenance receipt. This is boot-fixture data,
not a replacement kernel recipe/derivation or an equality normalization.
Keep its original module files and compression/signatures intact. Establish
that the native tree reachable through the original protected module aggregate
contains these same relative files/bytes; refuse an unbound external symlink or
missing original module. The recorded aggregate references the kernel output
only, so no production system closure needs copying. Preparation may preserve
link layout separately from byte hashes; never claim relocated symlink strings
or a newly generated aggregate are the original aggregate's store identity.

The private input binding need only provide that immutable original snapshot,
its expected recursive hash and the already named provenance/capture facts;
reuse the controlled evidence record rather than inventing a public manifest
format. The safe boot side consumes this snapshot. The later clarification
“Original48 fixture preparation and local execution route” supersedes the
original requirement for a store containing the rebuilt kernel: the local
protected realization can remain at the candidate's normal selected path,
with its actual bytes explicitly recorded and no repair/replacement. Recheck
the bound original snapshot and the actual selected path before VM launch.
Snapshot packaging/retention is a future preparation effect,
explicitly outside this source package. Original roots retain explicit-user-
release protection; additional fixture roots have the VM/review consumer and
normal release condition, with no cleanup authorized here.

**Construct safe old and normal new systems.** Reuse the already retained exact
9e13 OS and d2ed Nixpkgs sources from the historical recipe environment, with
explicit `configuration = null`. Import only the old empty test/base modules
and small disposable network/test-shell settings. Do not import, copy or boot
the production toplevel, its initrd, secrets, pools, disks, host configuration,
services or networking. The old test shell uses virtconsole; set the current
candidate and runner target to the same single virtconsole transport. Keep
all scratch storage disposable, and use only the NFS fixture's isolated client
network. No production data/endpoints or excluded46087 inputs.
Explicitly disable the old generation's livepatch/eBPF services using its
existing options; no old autoloaded patch may supply the initial native state.

Use the old OS's existing boot-only options: force `system.build.kernel` to
the original snapshot and `system.modulesTree` to its original modules for the
safe initrd. Its Nixpkgs toplevel builder separately links `boot.kernelPackages`
to `$out/kernel`, so changing `system.build.kernel` alone is insufficient.
Use the old `system.extraSystemBuilderCmds` hook to bind the safe toplevel's
kernel and kernel-modules links to the original snapshot after normal assembly.
This changes only the test boot wrapper; leave kernel package metadata and all
current product factories intact. Assert the resulting links and initrd module
inputs explicitly. The old modules-closure builder permits missing modules,
so preparation must require the actual virtio/storage/squashfs/network/NFSD
dependencies, not infer them from a successful initrd derivation. No production
initrd reuse, patched stage2 or post-boot link forgery.

Construct the candidate separately through the current ordinary OS factory,
selected48 integrated build and real service factory, with the current empty
test config, qualification config and accepted NFS server modules. Both
`services.live-patches.loadOnBoot` and `loadOnSwitch` are false; disable the
unrelated eBPF autoloader too. Preserve its own normal selected kernel, tools,
manager and actual captured producer; do not bind the candidate to the original
snapshot. Retain the candidate toplevel in the safe old system's
`system.extraDependencies`, as existing upgrade tests do. This puts the real
switch closure in the disposable image without changing its producer.

Use current `make-test.nix` for the supported stable client and ordinary test
metadata/resources. A target-local wrapper can fill the final direct-boot
machine descriptor with the separately built old kernel/initrd/toplevel/
squashfs/kernelParams, retaining the existing JSON schema and resource checks.
Do not invoke a second full candidate constructor solely to render the boot
record: the bare-machine descriptor plus explicit final direct-boot fields
suffices. Regenerate the normal JSON with contexts intact. The client remains
the NFS5356 stable guest; the server uses the same4CPU/8GiB envelope, one test
script and one attempt, for6CPU/10GiB total. Add no other guest or CPU matrix.

**One real transition and result.** Ordered RSpec phases:

1. Boot the safe historical system using the exact original image; record its
   source, image/config/notes hashes, native48 release, boot ID, old current and
   booted links, module authority and empty livepatch/module state. Verify the
   snapshot's native tree and actual boot identity. The known native release
   comes from the bound target, not a guest-derived expectation.
2. Execute the candidate's normal `switch-to-configuration test` (480s bound).
   Require current-system to change to that candidate while boot ID, booted
   generation, native release and module authority remain unchanged. Require
   no livepatch loaded by switch. Validate the intact plan/capture with the
   existing qualification context **after** the switch, when its files exist.
   Confirm candidate manager inventory is complete/error-free, exact captured
   canonical module configured-not-loaded, and both autoload options are off.
3. Run the existing NFS operation-safety script with its separate stable client.
   It binds exact producer/module/manifest/inspection/closure hashes, requires
   strict closure acceptance and real AMD identity, performs real manager
   `load 1`, converges to enabled1/transition0/replace0 and48.1, then real
   `unload 1`, module/livepatch/link removal and native48. Preserve checksum/
   persistent progress, fresh mount, health and cleanup assertions throughout.
   Add only the booted-tree invariants above; the active release link must use
   original modules even though current-system selects its own kernel output.
4. Reassert boot ID, original booted generation/native tree, candidate current
   generation and absence of the module/release link after native return.
   Emit a small explicit older-boot result alongside the ordinary runner log,
   binding old image/module snapshot, candidate/source and exact capture.
   This is a separate upgrade result, not a second result credited to the
   canonical NFS row/count closure. Keep raw logs and first failure.

**Checks and finite execution.** Implementation quick checks use existing
formatter/Ruby parsing and extend the existing48 helper fixture for the added
link assertions; preserve its wrong-context/identity refusals. Add a focused
no-build projection of this one fixture's actual old/new machine descriptor,
kernel/module/initrd bindings, autoload flags, real manager canonical membership
and producer equality to the accepted current capture/receipts. Limit each
indispensable metadata projection to120s; offline/noIFD/noSub/empty builders/
maxjobs0. No monolithic catalogue eval or frozen reference rerun. Missing inputs
or old-source option incompatibility stop at that exact interface, rather than
triggering fetching, a substitute baseline or a framework rewrite.

Pass quick checks and independent affected review before ordinary image
realization and the single actual VM attempt. Preparation uses existing runner
prebuild/resource admission and is separately accounted; inspect its exact
build graph and stop before any unexpected kernel/toolchain or new producer
build. The successful captured module must already be an input. Run the exact
opt-in selector with `--prebuild --jobs 1 --fresh`, a new owned state directory
and the existing runner; cap VM execution at60min **after** preparation. The
normal helper's240s transitions,210s readiness and other deadlines remain,
not replaced by60min waits. Do not automatically retry on admission, switch,
signature/modversion, transition, integrity, health or cleanup failure. Preserve
the first failure and return the concrete interface; never disable enforcement,
widen imports/acceptance or load a different artifact to finish the test.

**Meaning and remaining gates.** A pass establishes this exact original kernel
and module-byte set under a safe reconstructed9e13 userspace, a normal switch
to the final candidate and actual captured48.1 manager operation/reversal on
that boot. It does not reproduce the original production services, persistent
backuper workloads, devices, bootloader/Secure Boot policy or hardware state;
does not establish original dev-byte equality; and is not production admission.
Pending cert/wrapper/module classification remains explicit. Keep the eight
generic rows, NFS row, short/release1800 policy, count closure and ordinary
final branch gates unchanged. Existing manager refusal units remain applicable
within their proved scope. Exact113/120/48 producer receipts are reused after
actual harness-only identity checks, not inferred from filenames. Root owns
allocation, final readiness/deployment/rollback instructions and the user's
later production validation; no load or merge follows from this brief.

### Original-boot applicability: narrow5512 before allocating execution

**Decision.** Full candidate compressed-wrapper reverse accounting is not a
readiness gate for loading48.1 on the protected original boot. This supersedes
the wrapper dependency wording in5512/5635 for that one trial;5512 has not run.
Keep its original candidate-wrapper inquiry parked, not passed or declared
harmless. Raw bzImage inequality, the1080 differing decoded init-data bytes
and unknown original dev-byte baseline remain explicit facts.

Source establishes the relevant consumer boundary: OSVM direct boot supplies
the fixture's original `config.kernel` to QEMU (`osvm/machine.rb`,
`qemu_boot_options`); `switch-to-configuration.rb:test` activates userspace,
whereas `switch` first calls the separate bootloader method. The real livepatch
producer consumes source/dev/vmlinux/config/Module.symvers and does not execute
the bzImage wrapper (`os/packages/livepatch-module/default.nix:171–278`). The
manager validates the captured module/evidence and booted module tree, not
candidate decompressor instructions (`live_patches.py:1225,2000`). No consumer
in this proposed original-boot transition executes the candidate setup or
decompressor. Corrupt candidate relocation operands could break a **future
candidate-kernel boot**, but not this original-image boot and live module load.
Full wrapper accounting therefore adds no missing original-boot admission
proof. Ordinary fresh-kernel qualification remains its own required evidence;
this decision neither certifies candidate-image reproducibility nor authorizes
rebooting to it. Root's trial instructions must preserve the original boot and
avoid implicitly selecting the rebuilt image as the trial's recovery boot.

**Shortest next allocated local evidence.** Keep one finite batch with two
sequential stages, using existing artifacts/tools only; no download, SSH,
store import/repair, build, key generation, runtime action or cleanup:

1. Perform only5512's DER stage on the retained decoded original/current ELFs,
   using its exact hashes, small window and ten known ranges. Prove every
   changed decoded byte belongs to the source-defined certificate and identify
   both public certificates/keys. Stop if ownership is ambiguous or any changed
   byte lies outside it. A new built-in trusted key is a real trust difference,
   not harmless metadata. No wrapper disassembly, header-operand reconstruction
   or repeat decompression of the kernel images.
2. Compare the previously scoped original/current NFSD, SUNRPC, auth_rpcgss
   and ZFS modules, taking paths from the original authoritative module tree
   and current already-downloaded NAR's module indexes. No guessed suffix or
   store search. Preserve raw compressed-file hashes and signatures; decode
   only those modules with existing tools. Compare full ELF layout and
   file-backed section bytes, relevant symbols/positions/export and import
   version records, vermagic and signature metadata. Use exact available
   original provider symbols to test the seven SUNRPC contracts against the
   already saved current provider/table receipt. This does not recreate an
   absent historical Module.symvers. Separate an appended signature/certificate
   difference from ELF-body/ABI differences; do not strip/normalize files to
   claim raw equality. Stop at unexplained code/data/relocation/version changes,
   missing exact module/input/tool or an unprovable required symbol contract.

Expected local work is under a minute; allow180s hard total, each tool30s,
128MiB scratch and2MiB rendered reports, with no automatic retry. Retain the
raw input hashes, limited extracted public/module data and per-stage results
privately. If the DER stage fails, do not expand into wrapper investigation.
If the module stage cannot finish with the already selected tools, return that
specific unproved facet. No broader output comparison or native execution is
allocated by this design note.

**Sufficient remaining chain, not readiness now.** Proven DER ownership plus
the preserved executable/data equality scope and exact relevant original
module-body/ABI evidence resolves the concrete rebuild-difference question
needed before the trial. It still requires the corrected final livepatch's
strict ELF/relocation/import/closure and signature/modversion checks, exact
successful capture, and5635's actual original-boot manager load/convergence/
operation-health/reverse/removal. Keep trust enforcement intact: kernel config
without MODULE_SIG_FORCE is not proof of running enforcement/lockdown policy,
and a passing disposable VM proves only its recorded policy. Production
preflight and final operator instructions must account for the original boot's
policy; no new key, acceptance exception or disabled enforcement is proposed.
An actual code/ABI/trust refusal returns to its owner instead of appending
expectations. Existing eight generic rows, NFS row, aging/count closure and
branch gates stay required. This narrowed design is complete/quiescent; I1/I4
current implementation packages are untouched and root owns any execution.

### Direct release1800 qualification: sufficient final-candidate scope decision

**Decision and actual policy gap.** Go directly to the complete required
release1800 campaign for the final successful48 candidate, after its strict
artifact/capture gate, quick checks and affected review. Do not require a
complete300s campaign first. This changes scheduling of evidence, not required
coverage, dwell, acceptance thresholds or failure handling. It is not a new
gate for the pending serializer publication or permission to retry the current
diagnostic attempt. Architect0 performed source reads/design edits only;
I1/I4's executing packages remain unchanged.

There is an explicit **documentation** prerequisite today:
`docs/os/livepatches/process.md:687–698` says to run the complete development
matrix first, close it, then increase duration and run another complete
campaign. Do not silently claim that requirement is absent. Its purpose is
cheap harness feedback; no distinct short-first runtime prerequisite is
enforced by the planner, runner, validator or count-closure workflow. The
normalizer (`os/livepatches/qualification.nix:92–139`) maps the evidence class
to300 or1800 while preserving checkpointSeconds60. The same
`livepatch-set.nix:207–254,408` aging helper and subsequent forward/reverse
workload path execute either class. The generic result validator checks the
selected class, required/observed duration, all progress checkpoints and
transition/cleanup evidence; it does not consume an earlier short receipt.
`verify.sh` and workflow count closure require exactly the current plan's rows.
Existing planner tests explicitly compare both plans with only `aging` removed
and require the remaining rows to be equal (`os/livepatches/tests/default.nix:
256–262`). Existing generic-safety fixtures include both classes.

The300s aged transition occurs at a different time from the1800s transition;
the longer run does not prove that separate timing point. However no48 target
policy identifies transition-at300s as an independent required condition:
300s is the development duration of the same role. Release1800 still observes
workload progress through300s and every subsequent60s checkpoint, then performs
the required aged forward/reverse transition. Immediate lifecycle and busy/
failure profiles remain separate required rows. If a concrete regression later
needs a particular shorter timing point, retain that focused evidence; do not
invent it now or duplicate all rows to acquire it.

**Small later owning change.** In the later final fixture/source batch after
the successful producer capture (separate from6526's import correction),
change only48's
`os/livepatches/batches/6.12.48/1/qualification/default.nix`
`selectedEvidenceClass` from `development-short` to `release`, retaining300,
1800, all four generic profiles, both platforms and the NFS oracle. Leave
113/120 selectors untouched. In the same delivery, narrowly revise the owning
process's short-first paragraphs: development-short is an optional bounded
harness-development check; passing focused checks/review permits selecting
release directly; final qualification always requires the full release class,
with actual configured/observed dwell and all existing semantic/count checks.
Failures still require diagnosis and focused correction before repetition.
Do not require a new preliminary VM/campaign to replace the removed duplicate.
Root owns final prose. Fold selector into B and process clarification into C;
preserve A/F/R and the coherent existing history. No skill/router, public
schema, workflow/action ref, scheduler or matrix changes are needed.

**Identity and bounded checks for that later allocation.** The qualifier is
beside `unit.batch`; `normalizeCatalog` passes only `unit.batch` to
`normalizeBatches` (`os/livepatches/lib.nix:1505–1521`). Aging-only selection
therefore leaves target, payload, expected imports, producer flags/framework
and normalized producer manifest unchanged. Compare actual producer drv/out,
moduleName and full manifest before/after **only this selector edit**, using
the current actual constructor metadata gate; require equality. An expected-
import correction in the same logical owner is a separate producer-changing
input and must not be hidden by that comparison. Bind the final plan/capture
to the final source; reuse a successful identical artifact through the normal
capture/cache route, not old source-labelled qualification receipts.

Run the existing focused planner/generic-safety fixtures, Nix formatting and
strict docs checks under their existing tools; no new tests duplicating the
normalizer are required. One no-build actual48 plan projection (120s bound)
must show exactly eight generic AMD/Intel tuples plus one AMD NFS row,
two aged rows with evidenceClass=release/dwellSeconds1800/checkpointSeconds60,
unchanged non-aging row semantics and ordinary count closure. Include that
projection in the later owner's already required final-plan check, not a new
independent evaluation campaign. Preserve synthetic development fixtures and
prior real development results at their actual inputs/durations. Complete
independent affected review before the full native campaign.

The final acceptance remains all eight generic rows, the NFS oracle, full1800s
aged evidence on both vendors, strict identity-bound count closure, original-
boot actual-manager result, ordinary target CI and final branch gates. A
failed row stays failed while independent rows may finish; no retry or raised
limit follows from this planning choice. Original protections, producer
diagnostic boundary and production/merge authority are unchanged. This design
facet is sufficient and parked for root's later implementation allocation.

### DER/native-module result: original-boot scope disposition

I4 completed5839's narrowed local comparison; D read its compact
`original48-der-modules-74d22199/completed-analysis.json` and result scope.
The continuation result is identified by SHA256
`6f5a6e028aec1fc06a7c809740680473c632ee46a678f15529ea086f8c92b9e6`.
Its source-bound1324-byte certificate at37495136..37496460 owns all ten/1080
changed decoded payload bytes; bytes outside the certificate, alignment and
both size words agree. This establishes a changed built-in public signing
certificate/key, not harmless metadata or whole-image equality.

For exactly NFSD, SUNRPC, auth_rpcgss and ZFS, complete ELF bodies/layouts,
sections/relocations/modinfo/vermagic/import-version records agree. Their raw
compressed files and appended signatures differ. The seven original SUNRPC
providers' unique positions and recorded symbol properties, direct indexed
four-byte export CRCs and export classes match the accepted current evidence.
CMS signer metadata agrees with each respective embedded certificate's serial;
this is not cryptographic signature verification or runtime trust acceptance.
The original parser-only failure remains retained; its successful ASN.1 output
was reused. The result also records a visible-active-parent monitoring deviation,
all effects joined; lead owns that procedure disposition, with no evidentiary
rerun proposed by D.

These results satisfy the narrowed static rebuild-difference facet for the
original-boot trial; no new module comparison, wrapper investigation or identity
correction follows from them. They do not prove the missing actual livepatch
ELF's seven-import provenance, strict final capture, production trust policy,
original dev-byte equality or original-boot manager admission. Preserve the
original kernel/module tree and its signatures during that test. The next
delivery gates remain the exact final artifact/strict inspection and actual
original-boot load/convergence/health/reverse, plus all required release1800
qualification/branch gates. Root owns acceptance/allocation; D is quiescent.

### Original48 fixture preparation and local execution route

**Settled route, no new executor.** Use this session's existing local aitherdev
store and `./test-runner.sh` from the exact reviewed candidate checkout. This
is a disposable local upgrade test, separate from ordinary Actions producer
capture and the nine qualification rows. It is not a manual build/provisioning
operation on a GitHub runner. Do not send original data to a runner, add a
workflow/dispatch/planner, or silently move the test to another host. Before
the later VM allocation, establish local AMD/KVM eligibility and6CPU/10GiB
guest capacity plus normal host preparation reserves; absence is a concrete
execution blocker, not permission to fake the vendor or choose a new route.
No such host query or execution occurred in this design package.

**The earlier current-store requirement was excessive.** `qemu_boot_options`
passes the explicit original boot input; `switch-to-configuration test`
activates userspace without calling `boot`; the manager resolves the original
booted generation's modules. The normal candidate constructor may select its
ordinary gap5 kernel path while that valid local path still contains the
protected original realization. Nix derivation/path identity does not require
pretending that those bytes equal the runner/cache realization. The local
squashfs builder copies the actual available closure contents; it does not
replace a kernel to match a remote NAR. Record this as normal candidate
configuration/manager on the original boot, with the original realization
retained at the selected kernel path. No rebuilt-kernel boot or full current-
closure byte-equivalence claim follows. Do not invoke repair/check rebuild,
replace/import over gap5, or use same-path equality as evidence. Final livepatch
module and evidence bytes themselves must match the successful Actions capture.

**Finite snapshot preparation for allocation to I4.** Input authority is the
already protected original boot root/capture and the named kernel output
`/nix/store/gap5n5958l15bhvqai7rd9axmrxlyh25-linux-6.12.48`;
its original native module aggregate is
`/nix/store/gnx7av9crpcmm44hdpwmk2ck8ai24f7y-linux-6.12.48-modules`.
The saved recovery metadata records the kernel NAR hash
`sha256-Nj/vqk4/VHEI5LriAUguxocEeiQoTYkt60lNeDpcBCM=`, size106618992,
references[], and the aggregate hash
`sha256-7uCcJO4Qq7uaZ5/AE+tOxTgXRqrSHoLCiX91iOVpLb4=`, size864,
with only that kernel reference. These are the **original** receipts, distinct
from the later cache NAR. Reuse the accepted image/config/notes and four-module
receipts; do not redo certificate/module analysis or extract config again.

With a fresh owned private packet and stable absent root name under this
session's `gcroots/original48-vm-input-<attempt>/`, the later preparation may:

1. Verify the exact existing outputs are valid/protected and their recursive
   hashes still match those original receipts; check image hash against the
   protected provenance. Confirm the snapshot-relevant native module links
   resolve to the already named original kernel; an unexpected external link,
   type or missing file stops. No production system/initrd/config is copied.
2. Use the existing modern Nix `nix store add-path --name original48-boot-input`
   on the exact kernel output to obtain a distinct content-addressed source
   path. No derivation, rebuild, fetch or external store is involved. Require a
   different returned path and recursive hash/size equal to the original;
   NAR equality preserves every file byte, executable bit and symlink value.
   Do not rewrite module links or signatures to make it self-contained; reject
   any unexpected external dependency instead. The expected references are
   empty as in the original receipt.
3. Immediately register that existing exact source output using the documented
   `nix-store --realise --add-root <unique-absolute-root> <snapshot-output>`
   route, with substitution disabled, empty builders and maxjobs0. Verify root
   resolution and `nix-store --query --roots` registration before relying on
   it. This is an allocated store/root mutation, never described as read-only.
   If registration fails, retain the exact created path/error and stop; do not
   start checks with an unprotected input or retry unrelated acquisition.
4. Write a private untracked JSON binding for the test with just `kernelPath`,
   `narHash`, `imageSha256`, `configSha256`, `notesSha256`, taken from the actual
   returned snapshot and protected receipts. Pass its path through
   `VPSADMINOS_LIVEPATCH_ORIGINAL_BOOT`. The kernel48 owner uses that opt-in
   variable for the registration and forwards parsed values as ordinary test
   arguments. The fixture rejects unknown/missing fields, non-store/missing
   input and wrong expected original image/config/notes binding. The production
   recipe/catalogue does not gain a field or dependency on this private input.

One preparation,180s hard limit, at most256MiB additional snapshot/scratch,
no archive duplication, no network/SSH/build/substitution/GC/cleanup. Do not
change or release any original root/capture. The new source root's consumer is
actual fixture metadata, reviewed VM preparation/execution and its retained
failure/review use; ordinary release is after those uses finish under a later
owned cleanup decision. It does not acquire a permanent explicit-user-release
obligation. Keep the original root protections unchanged.

**Source/check dependency, honestly separated.** I4 can implement the target-
owned fixture and run formatter/Ruby/static fixtures after the snapshot is
prepared, while final producer work proceeds independently. The actual old
boot descriptor must consume this existing bound source, never a made-up
store path. Its Nix evaluation and the normal candidate configuration/producer
derivation metadata do not require realizing the candidate toplevel. However
the full actual48 oracle descriptor additionally consumes the real matching
plan/capture: if the final successful capture is not available, mark that
final descriptor/context gate pending and finish independent source checks;
do not manufacture a success-shaped capture. Existing synthetic helper fixtures
retain only their stated syntax/refusal scope. When the real capture arrives,
run the one120s no-build/noIFD/offline/noSub/empty-builders projection of the
actual bound fixture, including descriptor/link/autoload fields and normal
producer identity. Input/source changes invalidate only affected evidence.

**Later ordinary local preparation and VM.** After strict final Actions capture,
checks and independent review, use normal trusted substitution for the exact
successful producer and missing ordinary test dependencies, with its own
bounded graph/resource allocation. It may add missing outputs; it may not
repair the valid protected original kernel or build a kernel/toolchain/producer.
Inspect the planned realization before proceeding. The final producer artifact
hashes are checked against capture even though its textual target paths can
refer to the retained original local realization. Retain the actual NAR/image
distinction in the result. Any tool demanding replacement of a protected path
stops instead of changing stores or bypassing verification.

Then the concrete launcher remains
`./test-runner.sh test --prebuild --jobs 1 --fresh --state-dir <fresh-owned-dir>
upgrade/livepatch-6.12.48-from-9e13be53e3da`, with the private original binding
and actual plan/capture/NFS-row environment, no generic-only selector. Clear
unrelated VPSADMINOS_CONFIG overrides as5635 requires. Existing runner
prebuild roots the configuration/closure through runtime; the separately
registered snapshot root survives for its named follow-up consumers. Allow
only reviewed ordinary userspace/initrd/aggregate/squashfs realization,1build
job/4cores, separately bounded30min after the graph/resources are accepted;
stop on unexpected expensive inputs. Runtime stays one60min AMD target/client
sequence, with its existing narrower deadlines and no automatic retries.
Protected production state is never mounted or booted.

The snapshot has a different pathname, so a monitor that requires literal
boot-image path equality may observe that test relocation. Do not force its
success or infer production exporter health from a renamed test input; report
that scope separately from the required real manager's booted-tree/artifact
acceptance. The now-proved static DER/module facet is reused; actual signature
enforcement, strict final livepatch acceptance and original-boot runtime remain
their existing gates. Root owns preparation/execution allocation and final
operator instructions. D made no snapshot/store/host/native operation and is
parked; current producer/publication/review work need not wait for this fixture.

**6033 binding clarification: fixed historical byte profile.** The private48
upgrade fixture pins the four expected original content hashes beside its
full9e13 baseline: recursive NAR, image, extracted config and extracted notes.
Use the already accepted original receipts, without a production hostname,
original store pathname, private artifact locator or key material in source.
These public content hashes define the exact historical test input, not a
kernel/producer identity override. The caller supplies only the five-field
binding already specified; its four hashes must equal the fixture's constants.
Do not add caller-supplied “expected” hashes as a second authority: a replacement
input could otherwise satisfy its own expectations. `kernelPath` remains the
actual distinct snapshot, not a hardcoded original host path.

The actual recursive snapshot hash and image bytes must satisfy those pinned
values using the accepted preparation/fixture checks. Config/notes hashes bind
the previously accepted extraction evidence from that exact image; neither
matching JSON fields alone nor this source assertion re-extracts or directly
measures config/notes. Reuse those facts with that scope explicit; no repeated
decoder or new native check is requested. The same-path rebuilt realization
must be refused as this fixture's original input because its NAR/image hashes
differ. Preserve the final candidate's ordinary factories and captured module
identity unchanged; no module/producer digest/name forcing or acceptance
extension. This settles the owning assertion contract for I4's current source
package without expanding its execution boundary.

### Effa failed-producer recovery and literal quote-parser correction

**Authoritative locator exists; contents are unproved.** D read I1's retained
`qualification-effa-48173256927-diagnosis/{original-job-log.stdout,
collector-source-correlation.json,artifact/diagnostics.json}` and frozen
`capture.effa.sh`. There is exactly one kept-directory record in the complete
saved job log (line228), immediately followed by exactly one top-level build
failure for the selected derivation (line229) and its selected output. The
validated job147856861662 in run48173256927/attempt1/source
effa3f786791dbc711a2a44aba22b46c838f8036 ran on
`gh-runner1.int.vpsadminos.org`. The private locator is
`/nix/var/nix/builds/nix-3898921-597173918/build`.
It belongs to the failed invocation for
`/nix/store/yfd8lchdvkhiyigpk5yhzc8728s6r8n5-lp_61248_1_6ec979720f58-2.drv`,
whose selected output is
`/nix/store/8nzyhl0czr8icqf48rqmy00j1ijk25yq-lp_61248_1_6ec979720f58-2`.
This establishes an exact attempted recovery location, not continued existence,
access or file authenticity. The verified uploaded artifact16225136152 contains
only the diagnostic gap receipt and expected manifest; no current actual27
imports, ELF or phase-success finding follows from it.

**First allocation: recover existing evidence, no rerun.** After I1's current
records/capacity handoff, allocate one bounded read-only visit to that exact
runner and directory. Use the already supported confctl root-account route,
not an invented runner account: retained OpenSSH executable
`/nix/store/0dm1lgbfbv3hx6qpsjfflnkhjnj1ha5i-openssh-10.6p2/bin/ssh`,
`-T -l root -o BatchMode=yes -o StrictHostKeyChecking=yes
-o UpdateHostKeys=no -o ConnectTimeout=10 -o ConnectionAttempts=1`, exact
runner1 hostname, `sh -s`. The account contract is retained confctl
cc40679d267165aecfa569128438bb55fe910268 `machine_control.rb`; earlier actual
route receipts cover runner2/runner3, **not runner1**. Unknown host key,
authentication failure or missing ordinary tools stops; no known-host/key/
permission/config/credential changes or alternative destination. Do not query
other runners, enumerate sandboxes or search for a relocated directory.

Use the existing allowlist and path predicates, not a recursive sandbox copy:
require exact canonical absolute kept directory, accessible, non-symlink;
each file must be regular/non-symlink and its resolved path exactly the literal
allowed descendant. Stream reads through the supported SSH route to a fresh
0700/0600 local packet; no remote script file, scratch output, chmod/chown,
cleanup or root/store mutation. Existing shell/coreutils/archive facilities
may frame the bounded allowlisted transfer; do not install or realize a tool.
Require stable size/identity/hash before and after transfer and matching local
file hashes; a disappearing/changing file is a gap, not retry permission.
No blanket directory tar/glob, environment dump, source-tree copy or keys.

Primary files, all relative to that exact kept directory:
`lp_61248_1_6ec979720f58.ko`, `inspection.json`, `closure.json`,
`tmp/cache/tmp/changed_objs`. Read the small JSON/changed-object metadata before
admitting dependent copies. Require selected module name and observed module
SHA256 to equal `inspection.module.name/sha256`, additive non-replace build
flags, and the expected vermagic/framework/header fields actually defined by
the frozen inspector schema. Target identity stays bound through the selected
manifest/receipt; do not invent a targetId field in inspection. Bind the
expected manifest to I1's already verified7417-byte file/hash
`487626b2da8bcd00c7fe13b2f5a3a317f780e5eaef3fb476065a781762b761af`;
retain source/lock/drv/out bindings from the uploaded receipt. This manifest
is expected input, not a manifest claimed to have been emitted after the
failed check. Preserve closure `matches=false` and its actual mismatches;
never require success or silently replace it with a recomputed success.
An identity contradiction stops interpretation/remaining reads with evidence.
If a primary file is absent/inaccessible, return that precise partial gap;
do not guess a sibling name or call an unbound module authoritative.

Only `changed_objs` may extend the object subset: at most64 entries, each at
most1024 characters, existing safe relative `.o` grammar, no dot/dotdot,
absolute path or symlink traversal. Read only
`tmp/cache/tmp/output/<that exact object>`. Preserve the existing fixed optional
files: `tmp/cache/build.log`, `tmp/cache/tmp/Module.symvers`,
`tmp/cache/tmp/target-Module.symvers`,
`tmp/cache/tmp/dependency-Module.symvers`, `src/Module.symvers`,
`src/include/linux/vpsadminos-livepatch-build.h`. No additional sandbox file
is necessary for this first recovery. The module and diff objects retain ELF
relocations/modversions for a later allocated analysis; this transfer need not
run inspectors/disassemblers remotely. The exact frozen producer source sets
CACHEDIR/TEMPDIR to these relative paths and writes the primary files before
its failing inspection returns1.

Hard recovery bound180s including connect/transfer,128MiB total diagnostic
payload/receipt, at most63 copied files plus one receipt (64KiB reserved), as
the existing collector; reject oversized input before transfer. Optional
absence is recorded; unsafe, overflow or changed input stops. Keep an exact
private locator/command/read inventory and remote/local hashes, preserving the
original incomplete artifact and source/log receipts. An inaccessible or
vanished sandbox is a terminal recovery result for this allocation. No build,
substitution, provisioning, Nix-log fallback, second attempt or cache upload.
No deletion of the parsed path, including after successful recovery. The
recovered packet is failed diagnostic evidence only, never qualified capture.

**Disjoint C-only correction, isolated source first.** Edit only
`tools/livepatch/capture.sh` and its existing
`tools/livepatch/tests/verify-capture.sh` fixture. No workflow/action ref,
producer/factory/expected-import, kernel or B/A change. `collect_failure`
currently recognizes only `note: keeping build directory 'PATH'`; native Nix
emitted `note: keeping build directory "PATH"`. Admit these two complete
anchored alternatives with matching opening/closing delimiters. Keep the
captured path literal; no `eval`, shell parsing, unescaping, prefix stripping
or acceptance of arbitrary quote mixtures. Empty/unquoted/mismatched/trailing
text records remain malformed. Count every keep-looking record as before;
require exactly one valid keep record, exactly one selected failure record
and no malformed/ambiguous/unrelated/dependency failure. Both styles feed the
same unchanged canonical/path/file/identity/size/receipt safeguards.

Batch adjacent interface checks before another producer run: replay the actual
native shape and order (double-quoted keep, then single-quoted `Cannot build
'DRV'.`, then reason/output lines), preserving single-quote compatibility and
the already supported legacy builder-failure shape. The saved GitHub log's
transport timestamps are stripped only in the private source-correlation
check; the production parser consumes original Nix stderr and must not grow a
GitHub-log parser. Product fixtures use disposable paths, not the private host
locator. Test double and single positives, mixed/missing closing quotes,
empty/unquoted/trailing text negatives, duplicate mixed-style keep records,
non-selected/dependency failures and existing unavailable/symlink/escape/
inspection-identity/size/file/receipt-limit cases. Preserve original build
status42 in mocks, one build call, no qualified capture/cache-success path and
no host-locator leak. Keep corrected `outputPath` serialization intact.

Run the existing verify-capture fixture once (prior cost about33s;120s bound),
shell syntax and diff/format checks in the declared environment, plus the
bounded literal saved-record parser replay without invoking Nix or a producer.
Mock results establish parser/collector behavior; actual recovered files, if
present, establish this failed-artifact binding. They do not prove a future
workflow upload end to end. Preserve this distinction and the original failures.
Independent affected review/history fold remain root-sequenced after checks;
I4 owns the current oldboot source/index window, so C edits stay isolated.
Recover existing evidence before considering any producer rerun. Only a later
bound actual ELF analysis can decide B expectations versus A tool/recipe input;
source plausibility or the historical27 imports cannot decide it. D performed
only source/evidence reads and this design edit; no recovery or implementation
is allocated by this note, and the design package is complete/quiescent.

**Oldboot concrete import-context clarification (independent of recovery).**
I4's actual oldboot metadata stopped at9e13's
`os/modules/nixos-modules.nix` angle-bracket import with NIX_PATH explicitly
empty. Passing `pkgs = environment.source` to old `os/default.nix` does not
bind its separate `<nixpkgs/...>` lookup. The smallest supported correction is
an **invocation-local** `NIX_PATH=nixpkgs=<exact retained d2ed source>` for this
opt-in fixture and its metadata command, plus a fixture assertion that
`builtins.findFile builtins.nixPath "nixpkgs"` resolves exactly to
`environment.source`. Do not export it into the session or change global Nix
configuration, old sources, shared module loaders or the test runner. No
recursive scoped-import replacement or patched historical source is needed.

Source proves isolation of the current side: current `os/default.nix` derives
`pkgsPath` from explicit nixpkgsPath/importedPkgs/arguments and passes it into
its parameterized `modules/module-list.nix`/`nixos-modules.nix`; the flake
`vpsadminosSystem` explicitly supplies `importedPkgs=pkgs` and
`nixpkgsPath=pkgs.path`. Current make-test resolves machine pkgs from the
explicit framework source. Current test-runner wrappers set
TEST_RUNNER_NIXPKGS_PATH but do not override NIX_PATH. Thus the local historical
search entry supplies the unchanged9e13 module list without selecting d2ed for
the current candidate/client. Keep explicit current factory arguments and
actual target/producer identity checks. In the affected metadata gate record
old lookup=d2ed and current `candidate.pkgs.path`=current owning source;
use the factory's exported module-system pkgs, not the nullable
`config.nixpkgs.pkgs` override option.
do not infer them from the shell environment. Missing/wrong old lookup refuses
clearly. Preserve the1.779s failed attempt; any bounded metadata continuation
stays with I4/root's execution allocation, not D. No native check was run here.

**Oldboot audit projection clarification, after the 11.578s stop.** Use the
existing `tools/test-kernel-consumers.nix` audit reader only in the private
metadata projection: `text: builtins.fromJSON
(builtins.unsafeDiscardStringContext text)`. This resolves contextual JSON
parsing for the actual manager configuration and aggregate input inventory.
Keep the runtime manager text, fixture descriptor, derivations and their
contexts unchanged. Parsed audit JSON does not itself prove retained context.

Batch the remaining projection shapes before the already bounded continuation.
The historical aggregate is `buildEnv`/`runCommand`; its `buildCommand` exists
but invokes a generic builder. Expose `aggregate.drvPath` and audit-read
`aggregate.drvAttrs.pkgs`; flatten its `paths` arrays and require exactly the
bound original snapshot. That is the actual selected module input, rather
than a command-text inference. Historical `makeInitrd` uses a custom builder
script through mkDerivation, with actual `drvAttrs.objects` and `symlinks`;
it does not define `buildCommand`. Record its `drvPath` and those source-defined
input lists if needed; remove the diagnostic `initrdCommand` expectation.
The immutable9e13 stage-1 source binds makeModulesClosure.kernel to
config.system.modulesTree, then passes that closure through bootStage1 into
the initrd. This source relation plus the actual aggregate input and initrd
identity is sufficient for this metadata gate. Do not invent a stage1 parser,
assert the final shell builder is the script, or claim realized initrd content.

Keep current `candidate.pkgs.path`, both autoload false, shell/ebpf and original
snapshot refusals. Compare the selected current producer, kernel/config and
full manifest to the retained accepted48 fields: producer yfd8lch, kernel drv
ijkh2l23, config drv rl5mbmpk, target configured-6-12-48-6847b258af51 and
module lp_61248_1_6ec979720f58. Do not compare the obsolete incidental113
recordedTargetIds aggregate. Preserve ordinary manager membership and actual
full producer values; avoid a top-level outPath-shaped JSON projection, which
can coerce to a string. This is diagnostic shape correction, not a constructor
or identity waiver. The failed projection remains retained; no completed pass,
full final-capture descriptor or runtime proof is claimed. D performed source
reads only; any continuation still belongs to I4/root's existing allocation.

**6187 tool-route correction: retain the transfer, use recorded Python.**
The first recovery connected to the exact runner and exited72 in0.569s at
`command -v jq`, before testing the kept directory or reading files. It
returned zero bytes/files and binds no artifact. Preserve that original
script/argv/receipt; missing root-PATH jq is an environment prerequisite gap,
not evidence that the sandbox disappeared.

The successful effa Actions setup is a different environment:
`tools/livepatch/prepare-ci-tools.sh` builds the locked `livepatch-ci-tools`
output and appends its bin directory to GITHUB_PATH. The source selects
coreutils, diffutils, findutils, gnugrep and jq.bin. Neither the saved job log
nor I1's retained records gives that output's absolute path. Do not execute
the preparation command during recovery, transplant local check paths, guess
a jq output, source profiles/service environments, or query the store to find
it. Source availability and successful Actions setup do not identify its
concrete output. `stat`, although omitted from the explicit CI command
inventory, belongs to the selected coreutils package; that omission is not a
reason to change product CI in this recovery package.

There is a concrete smaller tool route. The exact effa job log records both
the pending download and actual copy of
`/nix/store/vxl8pzgkkw8vdb4agzwm58imrfclmfrx-python3-3.12.11`
on the owning runner before the failed producer. Use its literal
`bin/python3 -I -B` with only standard-library JSON/regex support. This binds
an existing selected tool, not its continued presence; a missing executable
or import failure still stops. Keep the existing successful `sh -s` SSH
entry, remote shell/coreutils framing and local Python receiver. No new
transfer protocol or all-Python collector is needed.

The complete remote prerequisite set becomes that literal Python executable,
the shell's ordinary builtins, and readlink/stat/sha256sum/cat. The first visit
already resolved those four commands before reaching jq; it did not record
their absolute paths or test all options. On the one corrected invocation,
resolve exactly these four with `command -v`, freeze their absolute executable
paths in process-local variables and use those variables throughout. Collect
all missing/invalid prerequisites before a single refusal, rather than
stopping at the first missing name. Check their expected GNU interfaces and
the exact Python's json/re imports with bounded version/import checks before
any kept-directory/file access. Record only this named tool mapping and result
in private stderr/receipt, without contaminating the existing stdout framing.
No PATH inventory, installation, realization, package/profile/environment
mutation, alternate tool, runner or second discovery visit is allowed.

The private recovery-script delta is limited to these prerequisite bindings
and three substitutions: Python performs the existing jq JSON assertions;
the same validator checks the existing changed-object regex/count/length;
shell parameter expansion extracts the sha256sum digest in place of cut.
Preserve the exact grammar and newline behavior of the current changed-object
loop (including refusal of CR or blank entries), safe relative path rules and
all existing size/count limits. The optional generated-header digest comes
from the same manifest-bound expected framework value; keep its comparison.
Do not relax JSON types when translating predicates: false/true must remain
booleans, schema/ELF class numeric values and mismatches an object. Existing
frozen inspect.py defines all referenced fields; no invented inspection field
or successful-closure assertion is necessary.

Keep metadata-first ordering and unchanged pre-module-copy checks for the
selected module's name/hash, schema, vermagic, livepatch/stripped/ELF class,
non-replace flags and full framework. Preserve closure.matches=false and the
actual mismatch content. The small validator reads only already validated
metadata paths and must succeed before the module or changed-object payloads
are transferred. Preserve canonical regular-file checks, before/after
identity/size/hashes, metadata rehashes and the local receiver's independent
JSON/hash/allowlist validation. This is not a move to post-copy-only identity
checking. The existing remote payload framing and local receipt shape remain
unchanged; no remote scratch/script files, extra artifacts or cleanup.

Before a continuation, the execution owner freezes the revised private script
and confirms its complete external-command inventory, shell/Python syntax and
a small local mock parity check of valid metadata, identity/false-type
contradiction, unsafe changed-object path and missing-tool refusal. Exercise
the existing receiver framing with this mocked input; no Nix/build/remote
probe is involved. Keep this a bounded quick batch (60s) and retain the actual
script hash/argv. Source-only D did not execute those checks. Product C quote
parser edits and their passing fixture remain independent.

After root allocation, permit one corrected visit to the same exact runner1
and kept directory under6187's180s/63files/128MiB/64KiB-receipt limits. The joint
tool preflight is part of that visit, not permission for another preparatory
connection. Missing tool, unsafe/absent/inaccessible input, identity mismatch,
mutation, overflow or timeout returns the precise gap with no retry/fallback.
No producer rerun, build, substitution, provisioning, store search, trust/key/
credential change or parsed-path cleanup. Only a successfully bound recovered
packet can enable the separately allocated ELF analysis. D's source proposal
is sufficient and quiescent; execution and final acceptance remain root-owned.

**5635/6033 sequencing after the independent source milestone.** The accepted
five-file draft is preserved by `original48-oldboot-effa/source-checks/
source-milestone.json` and its patch SHA256
`5e9b51b31b5168682586c843ab9f2cac8905b78334c1edf24526c7785c7f8b57`;
audit result7219541a passed in29.234s. This is a completed independent source
milestone, not completion of the full fixture quick-check boundary.

The audit imports the actual `original48-boot.nix`, constructs the normal
current candidate independently with adapter.modules, and forces the original
snapshot/profile/module-presence refusals, aggregate chosen inputs, old
initrd/toplevel/squashfs derivation identities, old/current package sources,
candidate kernel/config/producer/full manifest/manager and autoload flags.
It also checks registration with the original-boot environment variable absent.
The helper fixture and final Ruby syntax check retain their actual scope;
the latter substitutes inert Nix placeholders and does not render real
qualification Ruby. No realization or runtime behavior is proved.

The audit does **not** import the new upgrade entry point. Its real opt-in
registration/testArgs route, plan/capture-bound branch of
`tests/configs/vpsadminos/livepatch.nix`, full `livepatch-context.nix` assertions,
make-test machine/client assembly, final direct-boot descriptor merge,
qualification/oracle Ruby interpolation and JSON serialization remain unforced
together. The actual descriptor gate therefore covers new source composition
as well as post-capture input binding. It must not be relabeled as only an
operational preflight or a passing implementation check.

Choose the **preserve/park** sequence. Root may allocate I4 to retain the exact
five-file patch, full new-file bytes and receipts, then release the signed
checkout/index window for the disjoint C parser and conditional B producer
correction. Do not lose the two new files by relying on a tracked-only diff,
or use repository-wide cleanup/stash/reset. The optional oldboot fixture is
not a producer/capture dependency and need not enter that publication. Keep
the existing five-owner history; no provisional repair commit or fixture
final-review/readiness claim is needed to free the window.

Once an actual successful final producer plan/capture exists, restore the
preserved fixture onto that accepted source in an owned window, resolve only
concrete overlap, and run the already specified one120s no-build descriptor
projection through the real entry point. Force the complete descriptor and
rendered script, with the original snapshot and actual NFS row/capture;
retain prior checks only for unchanged inputs. A deliberate B producer change
replaces the old accepted producer expectation with the actual new captured
identity, while original kernel/input protections remain. After applicable
quick checks pass, fold the fixture into its logical owner and let root arrange
committed independent affected review before realization/VM. A concrete gate
failure returns to its owner; no fake capture or preliminary campaign.

Keep provenance separate from this ordering. The Nix context checks that the
plan/capture agree and the fixture checks captured producer equality; the
ordinary `verify.sh` also requires capture.sourceRevision to equal Git HEAD
and its lock hash to match. Do not rewrite capture source fields or bypass that
check after a later fixture fold. Verification of retained evidence stays
attributed to its actual source; final-head capture/status requirements remain
root-owned. This distinction neither schedules another producer build nor
blocks publication of the producer needed by the missing quick check.
No mutations or native checks were allocated or performed by D; clarification
is complete/quiescent, with the draft and snapshot retained.

**6468/5913 capture-first publication boundary.** Immutable effa
`.github/workflows/livepatch.yml:190,258,290,382,430` orders the ordinary path:
discover uploads the plan; capture builds/verifies the exact selected producer;
the next step publishes its closure and proves public-cache signatures,
requisites, producer NAR bytes and metadata; coverage planning succeeds; then
`Upload captured modules and realization evidence` uploads the capture packet.
That successful upload is the earliest durable complete handoff, before later
qualification/ordinary rows or final result closure. A successful build alone,
cache publication alone, or failed-producer diagnostics is insufficient.
The capture job depends only on discover. Qualify and affected-regression
depend on discover+capture (lines455/574); they do not supply prerequisites to
this upload. Coverage *planning* precedes it, but actual ordinary rows do not.
Record eventual capture-job status separately from artifact-upload success;
neither is a complete-campaign result.

Obtain the actual next run/attempt/head and discovery/capture job identities,
then the numeric artifact IDs and upload digests for
`livepatch-plan-<run>-<attempt>` and `livepatch-capture-<run>-<attempt>`; do not
guess IDs or use an unrelated/latest attempt. Both have30-day retention.
The plan supplies intact plan.json and the actual48 AMD NFS row ID. The capture
packet supplies capture.json, verification.json, evidence/6.12.48.1 structured
and raw records, recorded/local/public requisites, local/public path-info JSON
and producer-nar-sha256.tsv. Bind capture.json and plan.json to the uploaded
verification.json hashes (the separately observed step output, if available,
must agree), and bind the member to its drv/output/module,
full manifest/inspection/closure hashes and original run/head/lock. The actual
module resides in the signed cache producer closure; the artifact contains
its references and evidence, not a copied .ko despite the upload step's title.
Successful cache proof is cache-signature/byte evidence, not kernel module
signature admission. With these verified real inputs and the already bound
original snapshot, the one pending no-build oldboot source-composition check
can proceed without waiting for row results or realizing the candidate.
Root owns retrieval/phase reads and any CI-selection decision; no cancellation
authority or new workflow mode follows from this dependency map.

After the fixture and release1800 selector/prose are folded and reviewed, use
normal discovery/capture again for the exact final HEAD/lock. Aging is outside
unit.batch and fixture/prose are outside producer inputs, but require the
existing actual metadata gate to prove identical selected drv/out, moduleName,
input/producer digests, full manifest, target and builder inputs relative to
the successful producer. `capture.sh:262–277` evaluates that constructor and
calls `nix build <selected_drv>^out`, without `--rebuild`: a valid existing or
available trusted cached output can satisfy it without compilation. This is
conditional reuse, not a guarantee against a cache miss. Unexpected identity
change or missing/unusable cached closure stops for disposition, not an
automatic expensive rebuild or tool/kernel preparation.

The final capture must freshly check installed manifest equality, strict
inspection/closure, module and evidence hashes, deriver and requisites, then
repeat its ordinary local/public signature/NAR equality proof. Compare that
realization to the successful producer's recorded bytes, including its module
and structured/raw evidence; a matching store pathname alone is insufficient.
Only the new capture's genuine source/lock/plan bindings change as appropriate;
never edit the old capture SHA or skip `verify.sh:199–202` HEAD/lock checks.
Keep prior results at their actual SHA and raw build logs at their actual
realization. Final nine rows (eight AMD/Intel generic plus AMD NFS), both1800s
aged transitions, count-closed ordinary CI, original-boot manager VM and final
branch gates remain required. This sequencing avoids making a complete short
campaign a source-check prerequisite; it does not credit one in place of final
coverage. Source clarification only: no new execution or package is queued.

### Historical48 recovered imports: B correction and finite C/B release brief

**Disposition: correct the exact B declaration; preserve A.** The recovered
effa artifact is now bound to the selected historical48 producer and full
manifest. I1's corrected causal summary SHA256
`d0f99982569e1c913c4c2ba58d9eef122789446dbb903882e555f77b0b124fca`
and `elf-analysis/{analysis-result,selected-symbols-relocations,
diff-reference-reduction,crc-warning-scope}.json` are under
`effa-failed-recovery-48173256927-i1/continuation-python-20261209/`.
Module55421d5a, inspection7a6bee71 and closure04625588 establish only imports
as a strict mismatch: all20 declared entries remain and seven SUNRPC entries
are additional. This supersedes the earlier missing-artifact limitation for
this attempt, without rewriting the earlier failure records.

The seven names are legitimate dependencies of the intended NFS replacement
under the measured historical construction. Exact5bbd source already has
nfsd4_sequence's xdr_restrict_buflen/svc_reserve calls, free_conn's
svc_xprt_put, replay-cache xdr_reserve_space/xdr_encode_opaque_fixed/
xdr_commit_encode (the inline wrapper calls __xdr_commit_encode), and NFS
debug references. The payload retains those operations while adding reply
preflight. Actual kpatch metadata binds all ten references to
fs/nfsd/nfs4state.o:.text.nfsd4_sequence; each final relocation is the diff
offset plus final function base0x280. None originates in the scheduler or
framework diff. Final symbols are GLOBAL/DEFAULT/NOTYPE SHN_LIVEPATCH with
provider sunrpc and position0, not weak/optional references. Reused accepted
original/current provider-body/unique-position/CRC evidence and the recovered
byte-exact target table establish the relevant static provider contract.
All38 ordinary __versions entries match unique target CRCs; these seven
livepatch references are a separate mechanism, not ordinary version records.

The historical recipe's existing0007 patch preserves unrebuilt provider rows
for partial in-tree module construction. The old20-name declaration predates
that constructor context. No wrong provider, unexpected referring object,
relocation discrepancy, missing declared import or final ordinary CRC mismatch
requires an A correction. This does not claim that a counterfactual older
compiler run has been reproduced. The eleven older BPF/XDP version warnings
remain real and the corresponding current merged-table CRC differences remain;
all eleven names are outside this final ordinary-version inventory. Corrected
warning extraction supersedes the initial zero-match selector, not the raw
logs. Current cached build.log is not full producer stderr; do not claim the
warnings were reproduced or fixed. Static evidence suffices for the exact
expectation correction, not signature/trust/runtime admission or qualification.

**Minimal implementation scope.** In
`os/livepatches/batches/6.12.48/1/default.nix`, insert only these seven sorted
entries into `batch.build.expected.imports`, retaining the existing20:

```text
.klp.sym.sunrpc.__xdr_commit_encode,0
.klp.sym.sunrpc.nfsd_debug,0
.klp.sym.sunrpc.svc_reserve,0
.klp.sym.sunrpc.svc_xprt_put,0
.klp.sym.sunrpc.xdr_encode_opaque_fixed,0
.klp.sym.sunrpc.xdr_reserve_space,0
.klp.sym.sunrpc.xdr_restrict_buflen,0
```

This remains a closed exact27-entry expectation: no wildcard/provider-wide
acceptance, alternate variant or inspector filtering. Keep release6.12.48.1,
ordinal1, payloadRevision2, payload files/series, functions, relocations,
callbacks/state/framework/header, target, recipe, pins, tools, build goals and
factories unchanged. `lib.nix` includes imports in producerData, so
producerDigest, inputDigest, moduleName, install path, manifest and actual
producer drv/out change naturally. Record those new values; do not preserve
the old6ec979 name, accept the failed module as a compatibility variant,
increment the release ordinal or modify recovered bytes. Existing113 all7/
accepted1 and120 exact staging protection remain untouched.

Combine only with I1's already-tested C quote-parser correction in
`tools/livepatch/capture.sh` and `tools/livepatch/tests/verify-capture.sh`.
No additional production test/framework file is necessary for an expectation
data correction: existing inspector tests already enforce exact imports and
all closure fields. Use the actual-evidence regression below instead of adding
private binary evidence or a redundant list-copy fixture to source. Preserve
the existing C actual-double-quote/malformed/ambiguous/refusal regression.
No product prose or release1800 selector change belongs in this batch.

**Finite no-build checks.** Reuse the retained declared environment and current
selected factory arguments; stop missing inputs rather than acquiring tools
or sources. One affected metadata batch, at most the two existing historical48
integrated/external contexts, each120s/offline/noIFD/noSub/empty builders/
maxjobs0, must show unchanged kernel/config/out/dev/source/target/tools/kpatch
contracts and payload/framework/header, exactly the seven added imports,
natural changed digests/name/drv/out, ordinary service=explicit factory, and
manager canonical membership with no added accepted variant. Compare the
existing scoped receipts, not incidental catalogue-wide recordedTargetIds.
The actual ELF evidence is integrated-target evidence; an external metadata
pass does not claim an external artifact or runtime result. Reuse unchanged
113/120 receipts with source/input-scope attribution; no reference rebuild or
new full catalogue/matrix. Any unexpected identity/input change stops.

Run the unchanged inspector's `compare_closure` on saved inspection JSON in
one small local regression (30s bound), with no readelf/objdump/provider repeat.
Derive its complete expected records from the old accepted manifest and the
new actual manifest using the existing producer's expectedInspection mapping.
First require the old comparison to reproduce the saved imports-only closure
exactly. Then compare the new expectation directly to the **unchanged old
inspection**: it must still fail, solely on module.name (new generated name
versus old artifact), with imports and every other field matching. Do not
rewrite either identity to manufacture a successful candidate result. Negative
copies of the expectation removing an added import or changing its provider
or position must additionally fail on imports. This proves declaration
completeness and strict refusal, not construction of the new module. Keep
expected fixture data private and raw old records untouched. Run existing
inspector unit tests, normal formatting/hooks and focused diff checks; reuse
I1's C parser fixture/syntax/replay results if its source/environment are
unchanged. No helper/VM/full-suite rerun is introduced.

**Sequence and acceptance.** Wait for root-confirmed I4 draft preservation/
checkout release and I1's analysis completion/capacity; this brief queues no
implementation. Root then allocates the finite C/B source/fold package. Fold
the two corrections into their existing logical owners with required patch
versions, authors/messages and hooks; preserve A/F/R patches exactly and the
five-owner series, with no repair commit or gratuitous rewrite. Root owns
affected independent review and publication. The first corrected ordinary
Actions purpose is new strict producer/checkPhase/capture/evidence, with all
imports and identity checks intact. The failed recovered artifact remains
diagnostic evidence. No manual runner build or automatic rerun is authorized.

Oldboot draft restoration/full entrypoint waits that real successful capture
under6468; release1800 selector/process changes remain the later final fixture
batch under5913. Full release qualification, original-boot real manager
load/convergence/reverse, native module/signature policy and operator readiness
remain separate mandatory gates. No current host/load/ready claim follows.
D read source and compact retained evidence only, made no native/product/Git
mutation, and releases this sufficient brief complete/quiescent.

**Capture hash observability clarification at exact1d11.** The literal
GITHUB_OUTPUT value is redundant, not a required extra retrieval gate.
`verify.sh:82,176,268–274` measures the plan/capture hashes, performs all strict
source/lock/module/manifest/closure/deriver/requisite checks, rechecks both
files' hashes, then emits `{schemaVersion:1, verified:true, planSha256,
captureSha256}`. The workflow capture step redirects that successful verifier
output to capture/verification.json before writing GITHUB_OUTPUT. Under
set-e and normal success-step conditions, cache proof and coverage planning
must then succeed before upload of that same capture directory. They read
capture.json without modifying it. capture.sh also verifies its temporary
capture before the final atomic move. This is the existing source-controlled
provenance chain, not a new independent attestation.

I1's allocated retrieval may directly measure SHA256 of the exact safely
extracted capture.json and discovery plan.json and require equality to the
two uploaded verification fields, with schemaVersion1/verified=true. Bind
the archives using the already required actual numeric artifact IDs, names,
run/attempt/head, authenticated inventory/upload digests and measured archive
digests; an archive digest is distinct from a capture-file digest. Record
those byte comparisons as measurements and successful workflow ordering as
source/step evidence. If GITHUB_OUTPUT is not exposed, record it as unobserved;
do not call verification.captureSha256 a retrieved native step output or add
a log/API search for it. Missing/malformed verification, hash disagreement,
wrong run/head/source/lock or incomplete cache/evidence proof remains a real
stop. All existing strict acceptance checks are unchanged. This corrects the
private preparation.json nativeStepOutput requirement; no product edit, new
CI attempt or extra native operation is needed. D read exact source/record
formats only; clarification is sufficient and complete/quiescent.

### Final-delivery selection: 48 trial versus whole-branch closure

Source authority is immutable1d11, not I4's changing checkout. Accepted packet
f876e742/handoffdb9f2517 under
`qualification-1d11-48190584861-checkpoint/` records three sets/nine members:
113 has26 rows,120 has9 and48 has9. Both plan.json and full-plan.json have44;
affected-plan.json has only48/nine. The accepted capture preserves all nine
members. These are selection/capture facts, not executed or passing rows.
Its48 aged rows select development-short/300s, not release1800.

`.github/workflows/livepatch.yml:117–188,455–468` launches qualify from
**matrix.json**, derived from canonical plan.json; neither full-matrix.json
nor affected-qualification-matrix.json independently drives it. The latter is
an affected view. affected-matrix.json inventories sets, not qualification
rows. `discover.sh:239–300` selects exact batch/catalog kernels, with shared
inputs taking precedence and selecting all retained sets. The recorded
effa→1d11 paths include shared capture/fixture code, explaining44. Changes
limited to I4's allocated48 batch qualification/helper/check, target-owned
tests/kernel-specific paths and process prose ordinarily select48/nine;
the actual next push's before/head tree diff is authoritative, even after
history folds. Shared paths select44 if present. No custom filter or dispatch
is needed or proposed. Preserve full discovery inventory and canonical capture
files; a legitimate narrow final selection captures its one48 member rather
than relabelling or trimming the old nine-member capture.

The48 trial qualification requirement remains these exact profiles for
set6.12.48.1: vendor-lifecycle, vendor-busy-transition,
vendor-failure-recovery and vendor-aged-transition, each on AMD and Intel,
plus AMD `fix/nfsd-sequence-reply-preflight/nfsd-sequence-operation-safety`.
Generic profile IDs have prefix `set/`; row IDs use
`6.12.48.1--<profile with slashes replaced by hyphens>--amd|intel`.
Both aged rows require release/1800s. Direct release remains accepted under5913;
the complete preliminary300s campaign is not required. Final exact capture,
all nine successful row receipts, ordinary target regression, and the actual
protected-original-boot/new-userspace manager VM remain required before the
backuper trial. Captured bytes do not prove runtime trust/load/reversal.

**Ordinary coverage is separate.** `ordinary-coverage.nix:100–142` compares
only affected sets against the exact normal generation. The retained packet
has normal6.12.121/no members and coveredByNormalCi=false for48, so its
workload-matrix schedules `Ordinary CI on 6.12.48.1`. Final capture must remake
that decision. This row runs every eligible ordinary `ci` script with the
captured48 stack, not nine hand-selected tests. `livepatch.yml:629–789` derives
the complete testsMetaAll inventory, records every eligibility/exclusion
reason, applies exact-target registry data, compares sorted eligible paths
with actual TestRunner selection, then executes that identical pattern.
`make-test.nix:371–405` owns structural/intentional-fixture exclusions.
Retain inventory/counts, selected paths/comparison and actual test results;
the captured packet has no completed ordinary inventory/result, so no current
numeric eligible count is claimed. Synthetic319/287 fixture counts are not
measured current counts. The ordinary boot gate and every-reboot checks stay.

`livepatch.yml:855–915` closes **all canonical planned rows**, requiring one
accepted receipt each. It does not depend on affected-regression, so green
qualification aggregation alone cannot prove ordinary regression. A44-row
campaign needs44 accepted receipts for its own closure; nine48 successes
cannot close it. Conversely113/120's35 rows do not become additional48
trial rows. For the user's subsequent conditional whole-branch integration,
retain applicable113/120/shared-change coverage and final-head status/review/
history requirements. The allocated final delta also triggers ordinary CI,
all-kernel-build/cache and documentation workflows by their existing paths;
required current-head/PR statuses remain root-owned. Do not infer branch
protection configuration from source alone. Earlier successful evidence may
support a documented input/harness/realization-specific reuse decision; it
stays attributed to its original SHA and does not transfer receipts into a
new plan or manufacture current-head status. No results or cancellation are
granted here; root selects useful runs within those existing contracts.

**Exact-target registry gap and bounded correction boundary.** Immutable1d11
`tests/test-configs/livepatch-regression-target-compatibility.json` names only
configured-6-12-48-4f21727cba98. The captured manifest names
configured-6-12-48-6847b258af51. The transformer matches exact IDs and otherwise
preserves the evaluated inventory, so current6847 inherits none of these rules:

| Existing exact script | Existing reason suffix after `target-prerequisite:` | Current6847 source disposition |
| --- | --- | --- |
| `kernel/misc#misc-attrs` | `native-idmapped-file-attributes` | Not proved by retained config/body evidence |
| `kernel/vpsadminos#misc-attrs` | `native-idmapped-file-attributes` | Same unresolved native-mode prerequisite |
| `zfs/mmap-write-truncate` | `zfs-mmap-write-truncate-helper` | Missing helper is source-proved for selected ZFS |
| `zfs/block-cloning-corruption` | `zfs-block-cloning` | Blanket absence is not supported by selected source |

The accepted original/current config17d9f022 and four module-body comparisons
do not establish those four prerequisites. I4 confirms no additional retained
all-four proof. Current1d11 catalog pins5bbd15d9 kernel/e0156ef ZFS and the
accepted manifest binds current6847 to the historical constructor inputs.
`packages.nix:184–195` selects that exact ZFS source for userspace with no extra
patches; mmap-write-truncate.nix:30–56 retains its tests and requires the named
installed helper. e0156ef's tests/zfs-tests/cmd tree and Makefile omit
mmap_write_truncate, supporting that one missing-prerequisite rule.
For file attributes, misc.nix:39–128 tests native and ZFS ID mapping; selected
kernel fs/ioctl.c:585–600,673–701 has namespace-capability checks and an
idmap-aware entry. Missing is a source-bound proof of the exact native
container namespace/capability/filesystem path that prevents those assertions;
config equality or a release number does not supply it. For block cloning,
selected ZFS zfeature_common.c:729 registers the feature and zfs_vnops.c:67
sets zfs_bclone_enabled=1; the ordinary test selects an enabled separate pool.
This is not a test-pass claim, but it prevents copying the old absence reason.
No cancellation exclusion follows from the user's retracted suggestion.

If root allocates the supported data correction, append current6847 with only
the existing mmap helper rule, retaining old4f/four exactly. Owning files are
the registry, `tools/livepatch/tests/ci-tool-closure.sh:272–371` (currently
asserts one target), and narrow target-page prerequisite wording. Keep the
transformer, tests, reasons, source inputs, producer and thresholds unchanged.
Extend the existing fixture to prove old target/four, current target/one with
the other three still eligible, unrelated target/unchanged, identical inventory
path/count preservation and existing malformed/ambiguous/missing-path refusals.
Run its existing bounded shell/mock check with already available declared
tools, plus JSON/shell/diff checks; no producer/kernel/VM build is needed.
Final ordinary inventory/selection/result is still a real execution gate.
Do not add the unresolved three rules without their own actual evidence.

That necessary shared tools/livepatch fixture edit would make the ordinary
next push conservatively select44, even though producer identity and48's nine
rows remain unchanged. Do not omit the owning check or alter discovery to
obtain nine. This scheduling consequence is returned before publication;
root owns allocation, history and selection. I4's47.025s full-entrypoint,
captured producer/fullmanifest and nine-row/two1800 proof remain valid for
their forced inputs. No application mutation, native check or runtime read
was performed by D; this sufficient clarification is complete/quiescent.

**Oldboot rendered-Ruby correction boundary.** I4's actual source-composition
projection passed47.025s; subsequent full-script `ruby -c` failed at the comma
after the rubyJson heredoc terminator (actual-upgrade.rb:67–70 under
original48-release-1d11). These are different results. In the target-owned
`tests/kernel-specific/6.12.48/suite/upgrade/livepatch-6.12.48-from-9e13be53e3da.nix`,
assign `ORIGINAL_NFS_ORACLE = ${rubyJson adapter.oracleScripts.operation-safety}`
beside ROW/ORIGINAL_BOOT and call
`instance_eval(ORIGINAL_NFS_ORACLE, 'original48 NFS oracle')`. This reuses the
generic livepatch-fix.nix:90–104 assignment-before-instance_eval pattern.
Keep the oracle expression, payload, context, machine/config and producer
inputs unchanged; no shared-template change is needed.

After root allocation, one focused actual render may project
`(import ./full-entrypoint.nix).descriptor.testScripts.default.script` with
`nix eval --raw`, preserving the existing real registry/makeSingleTest route
and every full-check.py input/environment binding. Retain its exact real
plan/capture/original snapshot, d2ed NIX_PATH, declared tools and
offline/IFDfalse/substitutefalse/empty-builders/max-jobs0 flags. Bound120s,
stop on failure or unexpected realization; dependency forcing may still
evaluate candidate constructors, so do not promise a cheap synthetic render.
Check the entire corrected rendered script with existing Ruby `-c` (15s).
Compare old/new complete render: only the same JSON heredoc's move into the
constant and the invocation change may differ; all embedded oracle/context
bytes and other script text must remain identical. Preserve the original
failed render and status rather than overwriting them.

Reuse the47.025s unaffected descriptor/machine/resource/context/producer/full
manifest and nine-row/two1800 evidence, plus2.128s planner and32.744s generic
safety, only after unchanged relevant input hashes/source diff are confirmed.
The old script and descriptor receipt remain attributed to their old bytes;
the corrected script changes the descriptor JSON/writeText identity naturally.
No second full metadata/plan campaign is needed solely for this two-site
rendering repair. Any additional changed dependency or failed focused render
returns to its owner. Root retains continuation/review/history authority; D
performed only source/evidence reads and this design clarification.

### df23 ordinary-suite failure: R-caused private-manager assertion alignment

Exact ordinary workflow162100852/run48165483877/attempt1 at
df23c69d51aa4126d4dc42bc193aefe954d41785 completed with failure. One exact run
validation, one complete two-job snapshot and one original escape-preserving
failed-job log took3.095s, all requests exit0. Build/cache succeeded; runner2's
testjob147841867445 failed Run tests, and result evaluation reflected that
failure. Preparation completed114 configurations in64m10s; runtime reported
7342.25s for321 scripts/114 tests,113 successful tests and one unexpected
failure. These test-level counts do not claim320 successful scripts. No timeout
or preparation failure is established. The failure remains attributed to df23.

The original log named successful artifact16236450882,
os-test-logs-48165483877-1-native,2663408B and SHA256
7962f5c60996d29ab75ab7498d6352b391ce7594d6416104eefa3bbefc2a8f41.
Root's finite continuation made one exact metadata request and one download,
verified that binding, and validated885 regular ZIP members/23972214B total
declared decoded with safe paths/types/no duplicates/no encryption. Only the
exact failed test's4492B test-runner.log was extracted, SHA256
487a5de056c3e2303fa4fc730a05567799a9c1e07a4d933e7a513f45eb88e7a8.
No supporting guest log was needed. Retrieval took2.960s; retrieval through
causal source analysis took101.592s within180s. All children/sessions joined;
original observer unchanged. Evidence/argv/status/hash/privacy receipts are
under `ordinary-df23-48165483877-diagnosis/`; causal-assessment.json in its
artifact-continuation has SHA256
1deb2728187e9e7640ceb2bf39912805b4c2fceee2bf6ba97767299100b7f664.

Example5/8 of kernel/livepatch-set@production-manager-private-stack expected
`partial/inconsistent` but got `configured-not-loaded`, at manager.nix:700.
The preceding load1/active, intentional modules_disabled, failed load2,
unchanged uname/stack_value1 and active-prefix checks passed. The following
batch3 and single-entry count assertions were not reached. Other seven
examples succeeded. Detailed failures belong in the per-test log by existing
executor.rb:624 and test_evaluator.rb:724–732, explaining their absence from
the top-level Actions progress log.

This assertion was missed by logical owner **R**, the rejected-insertion
cleanup change. Existing design2757/2918 and R's immutable1d11 commit explicitly
require removal of the attempted link/intent after positively proved rejection
while preserving the nonzero insertion error and predecessor. Source
live_patches.py:1564–1632, test_manager.py:1162–1180 and manpage:311–316 agree.
The fixture, manager, unit and manpage Git blobs are identical at df23/1d11;
this establishes current source applicability, not a current runtime result.

**Sufficient root-allocated correction.** Change only the batch2 expected state
at `tests/suite/kernel/livepatch-set/manager.nix:700` to
`configured-not-loaded`. Keep the failure/prefix/later assertions, kernel,
producer, manager, test scope and all A/C/B/F content unchanged. Literal
before/after source diff must prove this one string change. Use existing Nix
format and parse-only checks plus ordinary required hooks; no new test,
metadata projection, render campaign or realization is needed for one literal.
The relevant existing unit is
`test_rejected_insertion_cleans_only_attempted_tip`; retained R verification
already passed it within120+4+74 tests. Reuse that unchanged manager/harness
evidence only with its source/input receipts; do not claim a fresh unit run.
If its relevant inputs differ, return that concrete gap instead of silently
reusing it or launching a broad unit build.

Fold the caused fixture alignment into R in a root-sequenced window after
I1 releases its active B15 history/index ownership. Preserve exact A/C/B/F
patches/authors/messages and the five-owner series; no extra repair commit.
Root owns affected review/publication and actual ordinary runtime verification.
The corrected example, especially its previously unreached assertions, remains
unproved until ordinary execution succeeds. No automatic rerun, publication,
peer queue or product/source/history mutation was performed or allocated by D.
This package is sufficient and complete/quiescent.

### 1d11 generic Intel failures: preserve the first error; mutation stalls remain unresolved

This package concerns only qualification workflow418457006/run48190584861,
attempt1, head1d11ce672b27e4751019fe6740c48c1e12efc653. I1's retained exact
run/jobs/original-log receipts were reused without another query. One metadata
request and one authenticated ZIP download per named artifact succeeded:
120/busy16233373492,113/aged16237061155,48/busy16235444288. Their original
upload names, sizes and SHA256 digests, repository/run/head/branch and upload
step times matched. Six requests took5.695s. Safe inventories contained37
regular files,238463B compressed and1486400B declared decoded. Only three
exact test-runner logs plus each test's command/shell/console logs were selected;
all selections finished within87.008s of the initial launch, under180s.
Private0700/0600 evidence, original request argv/status/hash, source bindings
and operation boundaries are in
`cleanup-old-solution/qualification-1d11-three-generic-failures/`.
The fresh catalog Luna/low utility and every child completed; no existing CI
observer was replaced. No product, kernel, producer, index or history changed.

All three tests reached runtime after successful preparation, exact guest
capture/module/manifest/inspection/closure checks, Intel/KVM admission and
six-dimension workload startup. None is a passing row. Runtime durations were
124.73s/700.74s/176.44s for120/113/48 respectively; each ran one selected test
and one semantic example, not a count-closed whole suite. Precise boundaries:

- **120 Intel busy:** the first `insmod lp_612120_1_eddd4be8d13a` hit the guest
  timeout, with a matching outer status124 reply and empty command output;
  host command log records55.90s/status-1. Cleanup then failed with `worker
  identity changed during cleanup`. Saved postmortem dmesg reports patching
  complete around the timeout/cleanup boundary; this cannot turn the timed-out
  insertion into success. No reverse or final health/cleanup closure was reached.
- **113 Intel aged:** five60s development checkpoints and all six progress
  dimensions passed; all seven forward loads/convergence/release checks and
  progress passed. Tip7 disabled, was removed, and restored6.12.113.6 with
  progress. Disabling member6 (`lp_612113_6_ffadd5306fac`) then produced no
  framed reply within60s: `UnrecoverableTimeoutError`, phase output_read,
  zero reply bytes. Later reversal, final health and cleanup remain unproved.
- **48 Intel busy:** the exact captured module `lp_61248_1_762526e0b48b`
  passed its guest byte/strict-closure checks; its first insmod produced the
  same unrecoverable60s output_read timeout with zero reply bytes. Forward
  convergence, reverse and final health/cleanup were not established. This
  guest booted the runner's current gap5 image; it is not original-boot proof.

For113/48 the unconditional ensure cleanup attempted another command after
the unrecoverable timeout, adding about60s and replacing the first exception.
For120 it replaced the recoverable, fully framed operation timeout with the
ownership refusal. This common **reporting/control-flow defect** is established;
it does not explain or resolve any mutation stall. The source timeout contract
is explicit: generic mutation command60s; shell.rb:345–426 reserves up to5s
for protocol and2s for kill-after inside that deadline; separate convergence
waits180s occur only after a successful command. No source evidence makes the
60s failure a false success or authorizes increasing it. No CRC, signing,
producer, worker-reuse, host-load or kernel-deadlock cause is established.

**Independent sufficient correction, root allocation only.** Own only
`tests/suite/kernel/livepatch-set.nix:258–291` and its existing actual-method
fixture in `tools/livepatch/tests/generic-safety.sh:916–1103`. Preserve the
primary exception object/class/message/backtrace when workload/forward/reverse
fails. On a usable command channel, still attempt the existing strict cleanup;
report a secondary cleanup exception separately without replacing the primary.
If the body succeeded, cleanup failure or a nonexact cleanupComplete result
must still fail. After `OsVm::UnrecoverableTimeoutError`, issue no further
command through that failed channel: record cleanup as incomplete and preserve
the primary failure. This does not satisfy cleanup or emit a success marker.
Keep the existing test-evaluator `do_run` ensure teardown (kill/destroy/finalize/
cleanup of this owned disposable VM), and never signal an unproved worker or
relax workload ownership. Do not retry/reconnect the failed mutation.

Extend the existing extracted AGE1 methods/fake-machine cases, not a new
framework: body success/cleanup success; primary failure/cleanup success;
primary failure/cleanup failure with original exception retained and secondary
visible; body success/cleanup failure and malformed/incomplete cleanup result
remain failures; unrecoverable primary emits no second guest command and no
success result. Exercise busy as well as aged entry, preserve the current
300/1800/60 policy and progress/order checks. Use the existing generic-safety
fixture with its declared real workload/runner/config/tool inputs, Ruby syntax,
shell syntax and Nix formatting/parse checks. No VM, kernel/producer build or
full metadata campaign is needed for this correction. The six owning source
files inspected are byte-identical between1d11 and acceptedff84; this is source
applicability, not current-head runtime success. Place this baseline-fixture
correction in a truthfully broadened independent fixture commit F in root's
later window; keep A/C/B/R, target exclusions, payloads, strict
capture, all row gates and final release dwell exact. I1/I4 receive no implicit
execution allocation from this brief.

History attribution correction: actual F cd90923f owns only the five-line
activation pool-import barrier, not these baseline generic methods. Keep that
barrier and its rationale/check limits, and revise F's subject/body to describe
both independent livepatch-fixture correctness fixes. This is newly assigned
placement within the five-owner series, not a claimed regression caused by old
F. C00ca7eadd owns retention/capture and a distinct fix-template hook; those do
not make it the owner of the baseline generic transition methods. Preserve
A/B/C/R exact and do not invent a sixth repair or version lineage. Root owns
the held history disposition; D has changed no product or Git state.

**Smallest next evidence boundary for the unresolved mutations.** First use
the existing observer/retained run, with root owning any later phase read. At
I1's saved01:17:12Z snapshot,48 Intel aged job147933919343 was running on
runner2;113 Intel busy147933919287 and120 Intel aged147933919326 were marked
successful on runner5. Those are historical snapshot facts only. Their exact
existing operation logs, if root obtains them, can distinguish first-boot versus
aged timing and runner placement; a successful counterpart or AMD aitherdev
run cannot explain or erase these Intel failures. No new status/log query by D.

Missing causal state is the pending insmod/disable task identity, scheduler
state/wchan/stack and relevant livepatch state while the original command is
still pending, together with contemporaneous guest dmesg/pressure. For120 the
later postmortem does not retain the stopped loader or the worker PID/start/
group/cmdline observations behind the ownership refusal. For113/48 there is
no post-timeout guest diagnostic snapshot. Console startup output and terminal
QEMU teardown do not establish why a mutation stopped replying.

Before a root-authorized repeat, use the existing named-shell/normal artifact
route, not another executor: `tests/make-test.nix:87–88,132` supports a reserved
`diagnostics` shell; `VpsadminosFailureLogs.collect` already selects it and
already has a bounded loader/blocked-task stack selector. The generic machine
currently declares no named shell. A separately allocated minimal diagnostic
adaptation would declare/pre-open that reserved channel before workload and
retain one bounded read-only mutation snapshot there while an original command
is still pending, before guest timeout can kill its loader. Use the existing
selector and profile artifact; capture only the selected module state and
owned workload identity/counter/error facts additionally needed by these errors.
Join that observation before teardown, preserve the primary failure if the
snapshot also fails, and leave all command/convergence/dwell deadlines exact.
Merely adding post-failure collection cannot guarantee a loader stack for120;
that is why an in-flight snapshot is the missing evidence, not a green rerun.
The exact finite observation timing/byte cap and owning focused fixture must
be frozen in that future allocation, not invented during a rerun.

The supported execution location is the existing Intel-labelled qualification
job in `.github/workflows/livepatch.yml`, calling `run-profile.sh` with genuine
plan/capture/evidence/row inputs and uploading its ordinary profile directory.
Current immutable jobs cannot acquire changed fixture code. There is no
established new-head single-row dispatch route in this source; a shared fixture
push normally selects44. Do not launch a new full44 campaign solely as a blind
diagnostic repeat, invent matrix filters, manually build/provision an SSH runner,
or substitute AMD. Root must use pending evidence first and sequence any needed
bounded diagnostic capability with its normal required publication/CI selection.
The primary-error fix can be implemented independently, but readiness remains
blocked on explained mutations and actual required successful runtime gates.
This investigation ends at that explicit evidence gap; no native probe, rerun,
additional API read or follow-on execution is queued.

### 2026-12-09 ordinary48 native-package applicability (source-only sufficient brief)

I1's `cleanup-old-solution/ordinary48-eval-source-1d11-20261209/source-bindings.json`
binds all18 relevant inputs unchanged from1d11 to20dd. The strict refusal is
correct: `netns-preinit-fault` deliberately overrides the native kernel with
nonempty structured configuration, for which `linux/generic.nix:223–253` does
not promise the nine ABI/signature fields. Version-only eligibility reaches
`mkConfiguredTarget` before the intended `configuration-bypassed` result.
Workflow `testsMetaAll` serialization precedes CI-tag filtering; changing that
filter alone would conceal, rather than settle, this applicability contract.

**Minimal owner/interface.** Change `tests/make-test.nix`'s direct-vpsAdminOS
sentinel computation, with a tiny private predicate in
`tests/lib/livepatch-regression-sentinel.nix` called by that computation and the
existing `tests/configs/vpsadminos/livepatch-regression-test.nix` fixture. This
three-file route lets the fixture exercise the actual lazy predicate without
copying it or forcing an entire machine. The predicate takes the existing
`enabled` boolean and `vpsadminos` evaluation and evaluates, in this order:
`enabled`, exact `toString config.boot.kernelPackage == toString
options.boot.kernelPackage.default`, then the existing presence check in
`config.environment.etc` for `livepatch-regression/sentinel`. No fallback,
tryEval-to-false, version-only acceptance or service/module rewrite. Missing
canonical option metadata is an error, not permission to skip.

`os/default.nix:75–77` exports both actual merged config and options; the
canonical option default is the existing selected constructor in
`os/modules/config/kernel.nix:144–161`, including version/build revision,
builtin/external policy and postConfigPatches. Use that default, not a second
hand-built kernel constructor or captured path substituted for the native one.
This equality is an applicability precondition, not a NAR/content identity
claim. A different actual package returns false before touching either
`environment.etc` or `system.build.livePatchModules`; make-test's existing
classification then reports `excluded/configuration-bypassed`. Gating only
`services.live-patches.enable` is insufficient because genericBuildEnable
forces deployments before enable and contributes to environment.etc as well.

A matching package continues the unchanged strict sentinel module: actual
configured target IDs, exact releases/members, source/producer/module bindings,
preload ordering and booted-target gate all remain required. Do not accept an
eligible machine from path equality alone, suppress strict missing-metadata
refusals, alter registry exclusions, or remove a registered test/CI count.

**Focused checks, to be allocated by root.** Extend the existing regression
fixture to call the real predicate: disabled with wholly poisonous machine;
same-version/different native path with poisonous environment.etc and
livePatchModules; matching path with sentinel present/absent; matching path
with poisonous environment.etc must refuse. Retain the existing foreign-version,
missing-module, wrong producer/release/predecessor and boot/preload checks.
Their synthetic target-ID bypass remains explicit. Check Nix format/syntax and
the existing regression-interface check; no new framework or VM required.
Then one bounded no-build actual metadata batch (<=180s, stop on recursion,
missing inputs or attempted realization) must strictly serialize the ordinary
`testsMetaAll` using retained genuine plan/capture/config inputs and the owning
workflow's projection, then its unchanged CI/eligible selection. Bind actual
fault test to configuration-bypassed and an actual canonical48 positive to the
unchanged captured target/member/source/producer gates; exercise wrong target,
source and producer negatives through the production path, not synthetic-ID
acceptance. Record complete unique selected/count closure, not an assumed
count. This is the necessary nonrecursion/real-interface proof; D has not run
it. Reuse unchanged runtime gate evidence at its original scope, not as a
current-head VM pass. No acquisition, kernel/producer build or full plan/render
campaign belongs to this correction.

The three files are disjoint from I4's livepatch-set/generic-safety correction.
Root owns allocation and C harness-history sequencing; no peer execution is
assigned here. Preserve A/B/F/R, producer identity, capture/oldboot gates and
all runtime acceptance. If actual metadata exposes another dependency, retain
the first failure and return that exact interface gap rather than widening
applicability or excluding tests.

### 2026-12-09 terminal counterpart/NFS evidence and target-owned correction

The single terminal qualification48190584861/attempt1/full1d11 snapshot contains
48 unique completed jobs:44 row jobs,42 successes and6 failures overall.
`cleanup-old-solution/qualification-1d11-counterparts/` preserves all10 original
requests/receipts (11.059s),149248 compressed bytes,42 regular ZIP entries,
1003067 declared decoded bytes and667070 selected log bytes. Validation checked
exact source/job/upload/artifact IDs/names/digests plus archive path/type,
duplicate/encryption/count/size bounds. No duplicate prior failure retrieval.
The48 Intel aged,113 Intel busy and120 Intel aged counterparts each carry
actual complete semantic success markers at1d11, including reverse/cleanup and
kernel health.48/120 aged are development300, not release1800. Their exact
module path/hash commands equal the corresponding failed rows.48 aged on
runner2 loads in0.29s versus runner5 busy60s timeout;120 aged on runner5 loads
in4.30s versus same-runner busy55.90s timeout.113 busy on runner5 disables
member6 in1.18s; its aged row took26.88/2.13/21.70/12.27/27.28/32.98/25.45s
for seven loads,43.90s for tip7 disable, then member6 timed out60s. This is
variable mutation timing, not a proved host/kernel/aging cause or final-head
qualification. No retained snapshot shows the pending task stacks.

New terminal failures were handed off before further reads. Root allocated
only NFS job147933919357 and count closure147970404729. Their original logs
were retrieved once in2.770s (34198/67195B); NFS metadata+ZIP once in1.710s.
All responses/status/argv/hashes are in
`cleanup-old-solution/qualification-1d11-nfs-count/`,0700/0600. No status
requery, artifacts inventory, guest/runner read or retry. All effects joined.
Count closure downloads44 result artifacts then refuses `receipt count does
not match the plan`. Failed rows explain missing accepted receipts; the actual
accepted-receipt count is unprinted. No independent closure defect is proved;
that branch is closed at its retained scope.

NFS artifact16237821144 is the exact original-upload-bound
`livepatch-result-6.12.48.1--fix-nfsd-sequence-reply-preflight-nfsd-sequence-operation-safety--amd-48190584861-1`,
6813B, SHA256 `63a782aebf0e89fba2624304ef6c91e3f399946a022b3d2ef0070276330a7f83`.
It has4 safe regular entries/53344B declared decoded. Root's explicit exact
prebuild-log continuation extracted only
`prebuild-20261209-677104-10hasu/build.log` (50580B,
SHA256 `017495de1dd4fe1a3590c1aa03d10ca80225cd6343e91c458c12bbb331a7b709`).
The first failure is system-path buildEnv exit255: two nfs-utils2.9.1 outputs,
027df654cn3y68d0jmh887j2yp3nkxka and10yq1mr61hx6yya6h2rrwsxxzdc25d77,
conflict at `bin/mount.nfs`. It propagates to selected prebuild drv
0mcsca9m77cbc4c14cfajz8yh98jgxwm. The later no-test-result-directory error is a
consequence. No server/client VM, NFS oracle, livepatch admission or mutation
was reached. This is independent of Intel stalls and ordinary48 metadata.

**Smallest source correction direction, root allocation only.** In
`os/livepatches/batches/6.12.48/1/qualification/helpers/nfsd-sequence-reply-preflight.nix:399`,
the client module takes `{ lib, ... }` and captures outer helper pkgs for its
six ordinary system packages. The server already takes module-system pkgs.
`os/default.nix:49–50,79–80` distinguishes that configured/overlaid package set;
`os/modules/config/defaults.nix:57–59` enables NFS, so the owning NFS module
also inserts its own `pkgs.nfs-utils` at services/network-filesystems/nfs.nix:175.
The supported narrow correction is adding `pkgs` to the client module argument
pattern, making those ordinary packages use its module-system pkgs. Keep the
lexically defined operationTool, all script/oracle bytes, stable client kernel,
server target, network/resources, producer/module and nine-row contract exact.
No priority/ignoreCollisions workaround, package deletion, global overlay or
runner change. Source establishes the mixed package scopes and the log proves
the collision; exact evaluated mapping of each old hash is not claimed.

Use a literal owning source delta and Nix formatting/parse checks. In one
bounded <=120s no-build metadata projection of the actual selected NFS machine
with retained real config/plan/capture, inspect its final systemPackages and
system-path input list: all NFS utility references must select the single
module-system nfs-utils output; preserve the explicit client tools and all
client/server identities/resources. Assert the selected module argument is
used, not a synthetic substitute. Inspect the same adapter's oldboot consumer
input relation without repeating its unchanged full identity campaign; this
helper is shared with the original-boot fixture, whose actual VM gate remains
unrun. Preserve strict capture bindings; any changed producer identity is a
gap, not expected fallout from this fixture correction. No new shell/Ruby
campaign is needed when their literal bytes are unchanged. Metadata eliminates
the observed conflicting inputs but does not claim successful system-path
realization or runtime oracle; normal final CI must establish those. Other
helpers/targets are outside this finite correction. Root owns logical batch
history and source sequencing; D has changed no product or Git state.

D7112 check-scope clarification: the changed predicate and added fixture cases
are Nix assertions before the existing `pkgs.runCommand`. Strictly forcing the
exported `checks.<system>.livepatch-regression.drvPath` (or its existing owning
expression's derivation metadata in the prepared batch) exercises those
assertions without realizing its output. D has no retained authoritative
standalone route for executing that fixture's generated shell without its
writeText/runCommand inputs. Do not invent one, substitute script paths or
realize synthetic outputs. The shell/runtime gate implementation is unchanged
by this three-file predicate correction; literal source/input preservation plus
its honestly scoped prior evidence is sufficient reuse here. Record Nix
assertion evaluation and the new actual production metadata cases separately,
not a fresh full regression-interface runtime PASS. This clarifies the brief's
existing-check wording; it does not waive a changed assertion or actual
serialization/count check, nor create an unavailable-input gate for unchanged
shell behavior.

NFS projection clarification: make-test exposes the descriptor, not evaluated
machine OS config. A single normal `import ./os` using its exact selected-client
vpsadminosSystem recipe is sufficient within that120s batch; no new export.
Preserve effectiveConfiguration, modules/cfg.modules/base, exact
nixpkgsRevision, applicable framework sourceVersionModule/readiness module,
cfg.config/test-shell, extraArgs/system and framework source inputs. Bind
projected kernel/initrd/toplevel paths and resource/shell settings to the actual
selected template descriptor before inspecting final package/system-path
inputs and eval.pkgs.nfs-utils. A simplified standalone client is insufficient;
path/recipe agreement is neither realization nor NAR equality. Missing owning
input attributes return an exact projection gap, not an attribute guess.

### 2026-12-09 bounded in-flight mutation diagnostics, completing D6970

The counterpart logs do not establish the cause of the three Intel stalls.
The existing60s command contract is real: shell.rb reserves protocol/kill time
inside it (guest command approximately53s), then returns a matching timeout or
closes an ambiguous channel. No source evidence establishes a mistaken timeout,
no limit is raised, and the independent error-preservation fix does not resolve
the primary stalls. The required missing evidence is contemporaneous pending
mutation task/wait/stack and livepatch state, with owned workload identities
and guest pressure. A fresh passing row alone cannot supply that explanation.

**Finite adaptation, design only/root allocation.** Own the existing generic
`tests/suite/kernel/livepatch-set.nix`, collector
`tests/runner/extensions/vpsadminos_logs.rb`, its existing
`test-runner/spec/test_runner/vpsadminos_failure_logs_spec.rb` and the actual
method fixture in `tools/livepatch/tests/generic-safety.sh`. These first/last
paths overlap I4's accepted primary-error implementation; sequence after its
handoff and preserve that exact behavior. No osvm protocol/executor/workflow,
workload algorithm, producer, matrix, validator or success schema change.
Use a small livepatch-specific bounded snapshot method beside the existing
collector, reusing its module-loader/blocked-task selection conventions. Leave
the existing broad post-failure collector and its300s behavior unchanged.

Declare the existing named `diagnostics` shell on this generic fixture and
pre-open it once with a bounded15s no-op after capture/platform/native-release
admission and before busy/aged workload start. Failure to establish this
allocated diagnostic prerequisite stops before mutation with its own error;
there is no default-shell fallback. Idle/lifecycle/failure-recovery semantics
remain unchanged. Busy and aged use the same instrumentation on both vendors;
Intel admission remains mandatory for the failing Intel rows.

Around each existing insmod/disable/rmmod call in busy/aged load/reverse, retain
the original command on its original calling thread and its unchanged60s
budget. One cancellable local observer waits on a condition variable until
monotonic mutation-start+30s. If that call is still pending, take ONE read-only
snapshot on the pre-opened named channel. No periodic sampling or retry. Wake
and join the observer immediately for calls completed before the trigger;
join any started snapshot before the next mutation, cleanup or VM teardown.
No lock is held across guest I/O. Use absolute observation deadline start+45s,
maximum15s `machine.execute` budget, and inner `timeout -k 1 8` for the diagnostic
command only. If scheduling is already >=start+35s, record a late/missed
observation and do not launch. Never restart/extend the primary command or
convergence deadline to fit diagnostics. A successful command finishing during
a snapshot can incur only its remaining bounded join; record both times and
whether the command completed during collection, not a fictional pending
interval. Diagnostic exceptions/partial output remain secondary and cannot
replace the exact primary exception or fabricate cleanup/success. Join all
observer effects; never kill/reconnect the primary shell or signal guest
workers. D6970's unrecoverable-channel and strict owned teardown rules remain.

One first-slow snapshot per row would be insufficient:113 aged already had a
successful32.98s load and43.90s disable before the later stall. Allow one per
pending mutation, at most3 per captured member, hence21 in the actual largest
seven-member set; a hard21 observation cap records exhaustion without changing
runtime acceptance. Output is capped256KiB per snapshot/5.25MiB per row before
normal log framing. Record start/end/elapsed, row/release/operation/module,
status and truncation/missing/ambiguous/raced fields in ordinary logs. Capture
failure is not a new successful qualification result.

**Exact read scope/caps.** Only this disposable guest, through existing tools:
selected captured module's `/sys/kernel/livepatch/<name>/{enabled,transition,replace}`
and `/sys/module/<name>/{initstate,refcnt,taint}` (<=512B each); uptime/loadavg
and `/proc/pressure/{cpu,io,memory}` (<=4KiB each); dmesg tail<=64KiB; one
pid/tid/parent/group/state/wchan/comm table<=32KiB. Task details prioritize exact
mutation argv for this captured module (insmod path, disable shell command,
rmmod name), then the six recorded workload leaders, then the existing
loader/D-state selector, deduplicated to8 task groups. A task may disappear or
match ambiguously: retain that fact; do not infer ownership from comm alone.
Read stat before/after, bounded cmdline, wchan/stack and patch_state if present;
<=8KiB per task group and <=1s per group under the shared8s command cap.

For workload evidence read only fixed `/run/livepatch-generic-workload/owner.json`,
`pids.json`, the six named `counters/<dimension>` and `error.<dimension>` files
(<=4KiB each, fixed six dimensions), plus bounded proc identity fields for the
six validated positive recorded PIDs. Preserve raw before/after pid/startTime/
pgid/cmdline facts and mark reused/exited/missing identities; do not invoke
cleanup or grant ownership from the diagnostic result. Maximum128 file reads
and8 task groups per snapshot; fixed regular workload files must not follow
symlinks. No environment/credentials, unrelated filesystem walk, process
signals, sysrq, forced transitions, module loads, mount/config writes or remote
host observation. Overall byte/time cap may cut the lower-priority reads;
retain partial status explicitly. The existing named shell command/output log
and test-runner log are already uploaded in normal profile artifacts; add no
archive route, transfer protocol or attestation format.

**Focused acceptance.** Extend the two existing test locations, exercising the
actual helper/snapshot source. Stub clock/wait and guest replies: fast completion
has no observation; still-pending30s performs exactly one; repeated slow
operations retain their separate bounded observations; >=35s late start skips;
completion races, observation failure/timeout and primary timeout preserve
primary object/backtrace and join; no failed-primary-channel follow-up; cleanup
failure remains fatal on a successful body;21/byte/read/task caps hold. Prove
reserved-shell selection, original mutation argv/60s and convergence180s
unchanged, exact module/workload selectors, duplicate/disappeared/reused task
handling and partial/truncated logs. Use fake guest proc/output data only,
never local host proc. Preserve existing loader-first/D-state selector cases,
D6970 fixtures and no-success-on-incomplete-cleanup checks. Nix/Ruby/shell
syntax plus these existing focused checks suffice before review; no long VM,
metadata campaign or new framework is implied. A required generated fixture
input must use its existing declared configuration route, not a synthetic
capture or new realization.

The eventual execution route remains normal Intel-labelled qualification
Actions/run-profile with genuine final plan/capture/evidence, existing profile
uploads and full required rows/count closure. Shared fixture source normally
selects44; there is no authorized new single-row dispatch/filter, SSH build,
manual provisioning or AMD substitute. Root owns publication/CI selection;
this brief allocates no run and authorizes no cancellation. Prior1d11 successes
retain only their exact head/profile/development dwell. Final48 nine rows with
full release dwell, count-closed ordinary target CI, actual original-boot
manager VM and whole-branch/current-head merge requirements remain separate.
No causal resolution or deployment readiness is claimed. This package is
complete at the bounded implementation/evidence handoff; D parks with routine
clarification ownership and no new investigation queue.

Compact final evidence index:
`cleanup-old-solution/qualification-1d11-nfs-count/causal-assessment-final.json`
(4730B, SHA256 `6024afbdaad233516795e5a46213c0c54c1a1f8de0d5f7c090702fe541ed0b83`)
binds the terminal/counterpart/NFS/count records and separates proved failures
from unproved stall causes. Original responses, archives and extracted bytes
remain unchanged. No native test, eval/build, host/provider/SSH, new CI read or
product/index/ref mutation was performed during this final source handoff.

D7287 routine implementation clarification: a single livepatch-specific Python
script inside the existing collector is within the four-file boundary. Pass
the template's explicit `${pkgs.python3}/bin/python3` as a shell-quoted argument;
it is the same existing workload dependency, not an ambient PATH lookup or a
new package. A self-only SIGALRM/ITIMER_REAL in that disposable diagnostic
Python process is allowed to enforce the one-second task-group budget. The
no-process-signals rule protects the primary shell, loader and workload/other
processes; it does not prohibit this helper's own timer or the already specified
outer diagnostic timeout. Arm once for the whole group, using its remaining
budget, not once per read; the handler raises a diagnostic timeout, records
partial/missing evidence and disarms/restores timer/handler in finally. No
kill/killpg of another PID, retry, worker signal or parent-process signal handler.
Retain inner8s+1s kill, host15s/absolute45s bounds and all byte/read/no-follow/
identity-race rules. An alarm is not proof that an uninterruptible kernel read
terminated; incomplete collection remains explicit under the existing outer
channel/owned-VM teardown contract. Cover self-timeout/partial output and timer
cleanup in the existing focused fixture; no timeout subprocess per task or new
diagnostics framework is required. This is source clarification, not a native
check or broader execution allocation.

D7112 actual check checkpoint (I1 report, no D rerun): the prepared three-file
bc2 patch passed static format/parse/diff checks. The deliberately missing
canonical-option case returned the required native error in0.117s; this proves
only that refusal. The one launched full metadata evaluation deepSeq-forces
complete testsMetaAll before its positive/fixture envelope and timed out with
zero stdout/stderr:179.880s remaining allowance,180.701s including timeout/join;
whole wrapper181.039s/exit1. No canonical positive, fixture derivation assertion,
selection/count closure or production negative is established; the three
production negatives never started. Zero output does not diagnose recursion,
resource pressure, realization or predicate correctness. All children/session
86043 joined. Preserve original receipts under
`cleanup-old-solution/ordinary48-applicability-bc2-20261209/`, staged patch
SHA256 `2eb3c30483cb184a87313ff33f784823c99b6497467aa418813679e88f25bb8d`
and prospective treef7b171ef868f23aefc24434642d238744a223708; canonicalbc2
unchanged. Root owns any changed check-purpose/bound/source-stage disposition.
No automatic retry, increased allowance, fold/CAS or additional investigation
is authorized by this checkpoint; D retains routine clarification only.

NFS chosenOutputs source clarification after I4's8.865s stopped projection:
the combined equality assertion emitted no values, so it does not identify
which of its three conjuncts failed. The retained root source
`/nix/store/1dmnilpl6grwwi8yq449npcpylqpf0jr-source/pkgs/by-name/nf/nfs-utils/package.nix`
defines outputs out/dev/lib/man without overriding outputsToInstall.
`pkgs/stdenv/generic/check-meta.nix:543–563` supplies out plus man by default;
`pkgs/build-support/buildenv/default.nix:116–138` honors that list unless an
output is explicitly selected, then appends existing extraOutputsToInstall.
The multiple-outputs hook routes binaries to out and manuals to man. Thus
chosenOutputs == [defaultOut] is not the source contract for this package.
This establishes a check assumption defect, not the actual failed conjunct or
successful collision removal.

For root's one changed120s continuation, retain complete raw metadata before
postvalidation: package outputs/outputSpecified/meta.outputsToInstall, each
output path/derivation, actual extraOutputsToInstall, final package input list,
and chosenOutputs. Keep the two single default/binary-output equality checks
and all descriptor/producer/module assertions. Associate each chosenOutputs
entry by position with its actual systemPath.paths input (the owning map),
not a filename substring. Derive expected selected output paths by the exact
buildEnv rule above, requiring every NFS input and selected ancillary output
to belong to the same module-system nfs-utils derivation/output set. The one
binary out path must remain exact; a legitimate same-derivation man output is
not a second binary provider. Refuse an unexpected alternate NFS derivation,
unknown output, changed selection/priority or ignoreCollisions=true. Do not
merely delete the chosenOutputs check. Source and projected raw values must
both support the result; no output/store read, build or collision-success
claim follows from this source correction alone. Earlier reached assertions
remain at their original scope; descriptor/producer checks were unrun.

### 2026-12-09 D7112 stopped-check source diagnosis and changed check boundary

Read only I1's saved metadata.nix/checks.py/input/launch/failure receipts,
prepared three-file source, owning evaluator/framework/fixture code and the
retained original ordinary48 log. metadata.nix SHAe46ba924/checks.py SHAd82b28b7
match the reported first attempt. No native eval/build or resource query by D.

**What source establishes.** The positive arm deepSeq-forces every field of
complete testsMetaAll before the canonical assertion and fixture drvPath. This
is unnecessary coupling: one costly or stuck test suppresses all cheap changed
predicate results. It does NOT prove duplicate complete evaluation: meta is a
shared let-bound thunk, and JSON reuses it; a second traversal does not imply a
second OS evaluation. The separately defined canonical OS and fixture are lazy
and were after that barrier, so they cannot explain the observed prefix cost.
The command is a valid offline/noIFD/noSub/empty-builders/max-jobs0 JSON eval of
an attribute set; no top-level outPath shortcut or invocation error was found.
The owner path uses explicit flake nixpkgs and os module-list's explicit
nixpkgsPath, not the ambient historical NIX_PATH for this import route. No
source evidence establishes recursion, resource pressure, realization or
predicate success from the zero-output timeout.

Complete metadata deliberately maps all registered tests, labels, resources
and script metadata. Labels can force each machine's module evaluation;
CI-tag filtering follows serialization. `evaluate-tests.nix:testsMetaOne`
selects one registered test's metadata lazily through the same configured
framework; it is the existing narrow interface for the actual fault case.
Do not replace final full metadata with that interface or a CI-only projection.

**Cost evidence and limits.** I1 retains no successful complete ordinary48
metadata timing under these inputs. The47.025s oldboot context and46.518s render
are different workloads, not estimates of complete inventory cost. The saved
1d11 ordinary log starts its combined verify/metadata step at00:41:51.567Z,
shows source unpacking at00:41:59.407Z and missing-metadata error at00:48:13.152Z.
That roughly382s interval includes verification/unpacking and an incomplete
remote evaluation, so it neither measures local evaluator time nor proves the
local timeout's cause. It does show that a180s total allowance was not backed
by successful full-inventory evidence. Required full work remains unmeasured.

**Smallest changed plan, root allocation only, same preserved source/inputs.**
Use independently receipted stages in the existing frozen driver, stopping at
the first unexpected result. Preserve the original attempt unchanged; new
filenames/launch identity for any root-authorized continuation. Validate the
same staged three-file tree and genuine plan/capture hashes before/after. Reuse
the already proved missing-option refusal instead of repeating it.

1. First, <=30s fixture-only evaluation of the existing imported
   livepatch-regression-test.nix `.drvPath`, with the same root/pkgs/system.
   No complete testsMetaAll/canonical envelope. Its top-level assertions
   exercise the actual shared predicate: disabled poison, same-version custom
   path/poisoned metadata, canonical present/absent and eligible poison refusal,
   plus the existing module/gate assertions. No output realization or generated
   shell execution; retain that explicit scope.
2. Next, <=180s targeted-production batch, each invocation <=60s and remaining
   batch time. First call the existing evaluator with mode testsMetaOne and
   testPath kernel/netns-preinit-fault, unchanged actual regression config and
   testConfigPath; serialize its complete selected-test metadata and require
   existing configuration-bypassed/non-CI classification. This exercises the
   actual custom-kernel machine, not a copied predicate. Then separately force
   the existing canonical OS/sentinel/producer projection with genuine inputs:
   matching actual/default native paths, sentinel true and exact captured48
   target/release/producer/module/deriver. Finally use the three already
   prepared negative capture contexts against the production module, with
   livepatchRegressionTest absent: wrong-target must return false sentinel;
   wrong-source and wrong-producer must raise their expected assertion. No
   metadataAll, synthetic target-ID bypass or unrelated fixture in those
   invocations. Each result gets its own stdout/stderr/status/hash, so a later
   failure does not hide reached assertions. Do not equate any nonzero exit
   with the required refusal; bind its actual assertion/context.
3. Only if both stages pass, one separate inventory-only evaluation, hard600s,
   followed by <=30s existing local jq/registry/Ruby selection checks. Return
   exactly the owning testsMetaAll JSON: every registered test and every
   metadata field; no removal/filtering of labels, resources or non-CI tests.
   Drop the outer full-inventory-first positive envelope and canonical/fixture
   payloads. In the check expression only, wrap the same metadata map with
   literal phase/registered-name-count and per-test begin/end traces on stderr;
   `deepSeq value (trace end value)` per entry preserves each value/context and
   memoization. Retain the announced complete sorted name list and verify all
   begin/end IDs once against it and the final JSON keys. A registry/start
   trace must precede forcing the names, so a pre-entry stop stays distinguishable.
   No trace requires evaluating the inventory a second time. No product logging
   or framework change. Preserve raw stderr/stdout on failure; a truncated JSON
   prefix is diagnostic only. Cap final JSON32MiB and traces1MiB; unexpected
   trace/key mismatch is a check gap, not permission to drop a row.

The600s inventory ceiling is a finite initial budget for the required many-
machine evaluation after targeted correctness is established, informed only by
its source scope and the retained multi-minute incomplete remote interval. It
is NOT a measured completion estimate or a claim that the earlier limit caused
the failure. The changed purpose/order and named progress make this more than
a blind same-expression timeout increase. If600s still expires, retain last
started/completed test or pre-registry phase and stop; no automatic extension,
repetition or new probe. Root may instead decline this costly stage while
preserving passed targeted evidence; full inventory then remains explicitly
unproved. With the proposed caps the conditional work is at most840s before
bounded termination/join overhead; a frozen outer allowance may reserve30s for
that overhead, not grant extra evaluator time. Use the existing fresh watcher
or its visible supported fallback, with no second launch for notification.

From the one complete JSON, reuse the existing literal workflow inventory jq,
exact target registry and actual TestList/TestScriptList/tag/label selection
route. Compare complete unique paths, preserved registry input/output count,
eligible/excluded reason partition and exact eligible selection. No fabricated
count or second Nix inventory pass. Metadata selection/count closure remains
separate from ordinary runtime accepted-result count closure and final-head
qualification. These stages neither authorize publication/fold/CAS nor change
producer, boot/capture/runtime gates; I1 retains the source/index window and
root owns continuation/review disposition. D's source diagnosis ends here;
no product fix, cost attribution or actual check PASS is claimed.

D7287 concurrent-channel invariant, source-confirmed at immutable
bc2b7714512e9cd643a9be7cdbc345df37702070: Machine#execute
(`osvm/lib/osvm/machine.rb:483–488`) resolves the requested channel and delegates
without acquiring a VM-wide command lock. `command_shell` at1362–1364 selects
the named ShellCollection entry, independently of the caller's default worker
index. Machine initialization at200–211 creates a distinct Shell/socket/log
per index, assigning named shells after worker shells. Each Shell owns its own
mutex (`osvm/lib/osvm/shell.rb:30–41`) and its own I/O state; each ShellLog also
owns its mutex. Thus a pending primary-shell execute holds only that Shell's
command mutex, not the diagnostics Shell's mutex or a VM-wide I/O lock.

Shell#execute at156–188 computes its deadline and enters with_deadline BEFORE
machine-state checks, readiness waits and mutex.synchronize at174. At501–523,
effective_deadline is min(monotonic-now+timeout, supplied absolute deadline)
and with_deadline uses Timeout.timeout over that remaining budget. Therefore
use explicit `shell: :diagnostics, timeout: 15, deadline: mutation_start + 45`
(or the identical named Shell#execute API); acquisition of the diagnostics
mutex is inside that deadline. Machine-level kernel-state mutex is held only
for a state copy at631–633, not across pending primary I/O. The one-time shared
mount lock at1377–1386 is avoided once mounted; the required pre-open completes
readiness before workload, and Shell#wait returns immediately when up at111.
Startup locking is not a normal pending-command path on this already-running
VM. No global command lock defeats concurrent observation in this source.
This establishes the source prerequisite and deadline placement, not a native
concurrency pass or a guarantee that a stalled guest answers. Keep I0's focused
batch and partial/unrecoverable/owned-teardown rules; no new check or protocol
change is required by this clarification.

### 2026-12-09 complete ordinary inventory after the second bounded stop

D7478 continuation source diagnosis only. The exact17333B stderr SHAa87e444a
announces176 unique sorted registry keys.107 unique entry-begins and106 ends
are exact prefixes, with no repeated entry: kernel/module-autoload completed;
key107 kernel/namespaces began;69 keys were never entered. There are no field
markers or per-entry timestamps. The600s deadline/604.099s kill-and-join receipt
therefore identifies neither the last field nor the time spent in namespaces.
Zero stdout leaves no reusable completed metadata records. Preserve the106
completion observations, but do not turn traces into reconstructed JSON.
Fixture1.982s and targeted-production61.655s results remain accepted separately;
actual fault alone took42.553s, demonstrating nonuniform focused costs without
establishing the full inventory's cost distribution.

The namespace test defines one ordinary direct machine, its namespace
container configuration and resource settings. Its runtime Ruby script is not
executed by metadata evaluation. No concrete recursion, repeated entry,
configuration error or namespace-specific performance fault follows from the
source/trace. `mkTestsMeta` maps the full registration through `testMeta`;
labels/resources can evaluate each test's machine configuration. That source
scope explains why many distinct configurations must be considered, not how
long any one takes. The private projection includes the owning workflow's
full metadata fields; no unnecessary second full evaluator or wrong invocation
has been established. The failure of the check design is all-or-nothing
serialization under an unmeasured aggregate budget, not a proved product bug.

**Sequence and reuse.** Perform the ONE remaining complete-inventory acceptance
on the final combined B16/F source plus the exact preserved C17 patch, after
root's independent folds/restoration. Do not start a privatebc2+C inventory now
and then repeat it after those folds. B's NFS adapter can affect consumers that
import that adapter; F's generic template can affect its machine shell metadata,
resources and template behavior. Ordinary registration selects only certain
branches, but no broad all-consumer equivalence audit is needed to avoid this
duplicate check: bind the final combined source directly. Captured producer
inputs remain genuine1d11; do not edit their SHA or claim final-head runtime.

Reuse the already accepted C17 fixture/predicate and production positive/
negative checks at their original scope, without a new preliminary batch.
Record that the preserved predicate/fixture/regression/autoload-readiness
imports, kernel/service/target construction, relevant lock/package inputs and
three negative capture contexts remain exact in the combined source. The
fixture directly imports only its shared predicate, regression module and
autoload-readiness module; it does not consume NFS adapters or generic
transition/collector code. For production projection reuse, retain its exact
canonical target/producer/module/deriver and genuine plan/capture inputs plus
the accepted B16 producer-preservation proof. Source-only dependency/delta
assessment must distinguish unchanged forced values from changed whole-source
revision metadata; disjoint filenames alone do not prove reuse. If a forced
input changed, name that scope for root rather than rerunning every cheap test.
The remaining complete serialization is new coverage of the final context,
not a rerun of the already accepted predicate/assertion campaign.

**Finite changed acceptance route, root allocation only.** Use disjoint key
partitions of the SAME full configured evaluator result, not a changed test
registry or CI-filtered input. No product/evaluator API/workflow changes. The
existing testsMetaAll result is a lazy attribute map; testsMetaOne proves the
supported single-key selection semantics. A small private projection can import
that same result once per invocation and return the complete values for a
frozen slice of its sorted keys. Do not invoke176 separate fresh evaluators or
attempt another identical full600s evaluation with a larger timeout.

First freeze the final candidate tree/path/source-info, owning evaluator and
registration sources, root lock/package/framework inputs, exact configuration/
testConfigPath/system, relevant test-enable environment and original genuine
plan/capture hashes. One registry-only <=30s expression obtains attrNames from
that same configured evaluator. It must equal the retained176-key registry;
these folds add no registrations. Any changed key set is a specific gap to
explain, not an invitation to accept fewer keys. Split the exact sorted list
into11 consecutive partitions of at most16 keys, independent of tags/labels.

Each partition uses identical full context and asserts the complete registry
list before selecting its assigned keys from that map. Return unmodified full
metadata records: type/testArgs or template/templateArgs; name/description;
attempts/expectFailure; tags/labels; testScriptJobs/resources; and every
script's complete metadata. Select whole values rather than reconstructing a
whitelist, so future/additional fields cannot be silently lost. No per-partition
change to testsRoot, configuration, selected registrations or generic-only
flags. Check-only begin/end markers for entry and actual top-level metadata
field can localize a stop while preserving values/string contexts. Do not
evaluate unassigned metadata values as a validation shortcut.

Freeze each child at<=120s, JSON<=32MiB and traces<=1MiB; run serially, preserve
complete original stdout/stderr/status/hash and stop at the FIRST unexpected
exit, timeout, malformed JSON, identity change or key/field mismatch. Do not
split a failing partition again or retry it automatically. All11 successful
partition JSON files must be durable before claiming full metadata. No runtime
or producer work is allowed. Retain the existing noIFD/noSub/empty-builders/
max-jobs0/offline controls and bounded native watcher/join contract.

One local <=30s merge/validation then requires unique keys within every JSON,
exact requested keys per partition, disjoint partitions and union exactly equal
to the176-key authoritative list. Merge whole records unchanged; no defaults,
normalization, old trace-derived values or old-head partial JSON. From that
single complete merged object run the existing literal workflow jq, exact
current target registry and actual Ruby selector, including eligible/excluded
reasons, unique script paths, registry path/count preservation and exact final
eligible selection. Keep the existing6847 exclusion and other-three eligibility
assertions.176 is a registered-test count, not the ordinary selected-script
count: compute the latter only from this complete result. Final ordinary
runtime accepted-receipt count closure remains a separate CI gate.

This permits at most11x120s plus30s registry and30s local selection (1380s work,
with at most30s first-failure termination reserve), not an unlimited campaign.
The bound is a ceiling, not a completion estimate or proof of a performance
cause. Partitioning repeats some pure context setup and is not claimed faster;
its concrete benefits are smaller bounded units, durable successful records
and precise coverage closure instead of losing all records at one timeout.
If a partition stops, preserve earlier complete partitions and its exact last
field/entry, then return that remaining native-evidence gap. Do not rename the
partial set complete, extend timers or infer a source cause. Root owns whether
and when to allocate this conditional package; D has run no eval/probe, changed
no product/index/ref and creates no further investigation queue.

### 2026-12-09 H1: split pool readiness from generic mutation evidence

Sufficient history-only brief, superseding D6970's broadened-F recommendation.
Root accepts reviewer0's Blocking H1: the pool-import barrier did not cause
the baseline generic reporting behavior, and their shared fixture category
cannot justify one logical owner. No fixed five-commit target remains. Live
same-session roster reconfirms architect0/design/gpt-6-astra/xhigh/workspace_write.
D read only the frozen packet, F3 raw patch/message/author/date, original pool
F and F2/F3 rationale, plus owning repository/workspace history policy. This is
not a repeated source review, test run or permission to mutate history now.

**Exact input and minimal shape.** Base
`28f31fdb8af68ae522c246f1a333f37f33e94b58`; reviewed head
`e47294b5cede3db1136a88b788fec371fbf36e56`, final tested tree
`0c5929c5a2bbe7794fd1c563e5e98f2a1dfb71a4`. Keep the prefix objects EXACT:
A12 `6256123d849e282eba4e80c300eb9924467c07e3`, C17
`c69fb82d9199ff43195ec32ade9acbc05b3725d4`, B16
`aa24d2aad14f1a8f3446812698e6af7036b54d12`. Replace only F3
`70c12366ee59fc28c0dd75ee4188d527d45ca13c` by two meaningful commits, in this
order, then replay R2:

- Pool readiness: ONLY `tests/suite/system/livepatch-activation.nix`, the exact
  five added lines. Its entire raw file patch equals original unversioned
  pool F `cd90923ffe1ca5668c0614732eb9e9e0888d6703`'s patch. Subject:
  `tests/system: wait for pool import before activation (v4)`.
- Generic mutation failure/evidence: ONLY F3's complete four remaining file
  patches, unchanged: `tests/suite/kernel/livepatch-set.nix`,
  `tools/livepatch/tests/generic-safety.sh`,
  `tests/runner/extensions/vpsadminos_logs.rb`, and
  `test-runner/spec/test_runner/vpsadminos_failure_logs_spec.rb`. Subject:
  `tests/kernel: preserve generic livepatch failures and evidence (v4)`.
  Keep primary-error preservation, unusable-channel handling, bounded observer,
  collector and their actual-method tests together. They act on the same
  mutation/error/cleanup path: diagnostics must remain secondary to the primary
  failure, join before cleanup and preserve that path's deadlines and ownership.
  Splitting these interacting implementation/tests into development stages is
  unnecessary; none requires the pool barrier.
- Replay R2 `e47294b5cede3db1136a88b788fec371fbf36e56` with full raw patch,
  raw message, author and author date exact, remaining v2. After the two split
  commits the tree MUST equal old F3 tree
  `6aca821eb1c76b4ab595f90f8c47019a60350df6`; R therefore receives the same
  parent tree and can preserve even its raw diff/index lines. Its new parent
  commit/hash and committer fields necessarily change; do not promise the same
  R Git object or copy a signature.

**Version/provenance decision.** Policy versions logical changes and advances
for substantive message/folded-content revision. The recorded mixed F owner
has reached v3. Both separated descendants use v4 for this substantive scope
and message correction; no reset to an invented generic v1 or restoration of
an unversioned shipping barrier. The shared number records their inherited
highest revision; it is not two versions of one new owner or a global series
ordinal. Generic history starts at its actual introduction in combined v2;
there was no generic change in pool v1. Preserve original author tuple on both
extracted commits: Jakub Skokan <jakub.skokan@havefun.cz>, Unix1796678605 +0100,
exactly as F3 and original pool F. This is inherited attribution, not an invented
new authorship date. Preserve any genuine trailers; these inspected messages
contain none to invent. R author/date remain Jakub Skokan
<jakub.skokan@havefun.cz>, Unix1796727609 +0100. Ordinary new committer identity/
time and configured signing policy apply; never transplant invalid signatures.

**Minimal truthful message redistribution.** Full raw F3 message equality is
incompatible with splitting its mixed ownership. Preserve every substantive
problem/invariant/validation-limit paragraph, but give each only to its owner.
Pool message retains F3's first three paragraphs verbatim: initial import
lock race, the three-guest pool-tank/active-pool barrier with unchanged recorder
and loader assertions, and the historical metadata/render checks with VM limit.
No generic paragraph stays in that body. Replace its mixed Development history
with the following truthful chronology (wrap <=80 columns):

```text
Development history:
v1: Wait for initial pool import before activation examples.
v2: Retain this barrier unchanged while generic failure reporting was
    bundled into the same commit; it was not caused by pool readiness.
v3: Retain this barrier unchanged while generic mutation diagnostics
    were bundled into the same commit.
v4: Restore pool readiness as a separate logical patch; preserve its
    exact source and move generic behavior to its own owner.
```

Generic message retains F3's six paragraphs from `Generic busy and aged...`
through the fake-clock/fake-guest validation paragraph, preserving the primary
object/backtrace, strict cleanup, unrecoverable-channel behavior, deadlines,
read-only observation, broad collector and unresolved-runtime limits. Remove
only the first paragraph's connective `also`, which incorrectly links it to
pool readiness. Add a short provenance sentence explaining that these changes
correct/observe baseline generic transitions, were first recorded in the
combined fixture patch at v2/v3 and are now separated from the unrelated pool
barrier. Replace its Development history with:

```text
Development history (retained combined-patch version numbering):
v2: Preserve generic primary exceptions and strict cleanup reporting;
    this baseline defect was not introduced by the pool-import barrier.
v3: Add bounded in-flight mutation observations on the reserved channel,
    preserving primary failures, cleanup and existing row gates.
v4: Separate generic failure reporting and mutation evidence from pool
    readiness without changing their implementation or tests.
```

This records the actual broadened v2/v3 decisions without continuing their
incorrect logical ownership or claiming generic functionality existed in v1.
The original raw F/F2/F3 messages remain in preserved history/records; they
are not duplicated as irrelevant shipping paragraphs. Keep validation prose
at its original evidence scope and no claim that this split reran those checks.
R2 message needs NO redistribution or version increment. A/C17/B16 message/
version/content stays exact. No repair/WIP commit, extra pin or migration.

**Execution/history acceptance, later root-owned window.** After reviewer0
returns consolidated findings, root allocates the mutation owner; D assigns
no execution. Before rewriting, preserve an exact dated local backup ref to
old e472 and use the established isolated reconstruction route. Inventory old
F3 into the one-file/four-file sets; prove their disjoint union is the entire
old F3 raw patch, with no hunk/mode/blob edits. Ordinary repository hooks must
run on the two new commits and R replay, using exact message files and normal
Git commit -F; no hook bypass/config/signature change. If a hook changes source
or a conflict requires source edits, stop and return it rather than silently
mixing a substantive correction into H1.

Require prefix object equality A/C/B, exact per-file patch and author/date
attribution for each split, exact old-F3 tree after the pair, then exact tested
final tree0c5929c5 after R. Require R full raw patch/message/author/date equality,
not only patch-id equivalence. Compare complete old/new base-to-head file diff
and map the split in normal range-diff/history records; the count naturally
becomes six here because of semantic ownership, not a required target. Review
subjects/body/history for truthfulness and <=80-column lines; preserve the
ordinary source/index/ref/config/hooks/protected-path/window safeguards and
strict expected-head transition already used by the owning implementation.
Record new objects and the evidence reuse map in existing history/packet
records; no separate history framework or product mechanism.

Tree-identical split preserves all accepted source/check inputs, including
176-record/321-script ordinary metadata selection, exact producer and focused
fixture evidence. No Nix/native metadata/fixture/VM rerun is necessary for H1;
only necessary Git/raw-history/tree proof and ordinary hooks by its later
owner. This is not a new final-head capture/status claim: existing publication,
qualified runtime, original-boot and merge gates remain explicit. Reviewer0
continues every lane on frozen e472 now; do not interrupt it or request an early
split re-review. Root sequences the eventual affected-history acceptance with
its consolidated findings. D's sufficient brief is complete; no source/Git/
hook/API/check action or further investigation queue, routine clarification
ownership only, then park.

### Final86cbb original48: selected-batch dry-run boundary

Source-only clarification for I4's existing final-context preflight, at
`86cbb2db09ccc2b95bf9f381c9e921a37c52029e`/tree`0c5929c5a2bbe7794fd1c563e5e98f2a1dfb71a4`.
The normal selected-test dependency planning route is supported without invoking
the runner. Use native `nix-build --dry-run --no-out-link` against the exact
`test-runner/nix/evaluate-tests.nix` with `mode = testBatch`, the real singleton
selection and the already validated final-input context. This is a planning
projection of the ordinary prebuild interface, not a test-runner dry-run mode.
No new expression/frontend, product change or second graph is needed.

`Prebuild.open` constructs requests with `id`, `path`, `testArgs`, `templateArgs`;
its ID is SHA256 of Ruby JSON `[path, testArgs || {}, templateArgs || {}]`.
Preserve that exact request, including the actual registered historical test
path and arguments. `NixCli` supplies repoRoot/system/optional testConfigPath;
`evaluate-tests.nix` resolves each requested JSON and writes a context-bearing
`os-test-prebuild.json` derivation. For the registered historical path, the
fallback selects its existing `tests` attribute; do not replace registration
arguments with a custom direct-template call. It does not request testsMetaAll
or complete inventory serialization. Its retained JSON contexts include the
selected guest closures and their userspace/initrd/aggregate/squashfs inputs.

Keep the exact effective repoRoot, system, mapped optional testConfigPath,
VPSADMINOS_CONFIG and source-identity environment of the validated context, plus
genuine final86cbb plan/capture and original snapshot inputs. The batch imports
`TEST_RUNNER_NIXPKGS_PATH`: its authority is the packaged runner's
`test-runner/nix/package.nix` export from `pkgs.path`, not an arbitrary ambient
NIX_PATH or a guessed root import. Do not manufacture clean source metadata;
a later ordinary RepositorySource recapture must retain the planned source and
configuration identities or the plan is stale.

Keep root's one-launch <=120s bound, one job/four cores, disabled IFD, empty
builders, existing trusted-cache policy and no realization/content acquisition
or GC-root creation. Cache metadata may establish the current proposed build
and fetch sets; it does not verify realized content or prove runtime admission.
Native dry-run can instantiate derivation/evaluator metadata: do not describe
it as zero store bookkeeping. All source inputs must already be available; an
unavailable input/fetch requirement, refused invocation or incomplete graph is
a precise stopped planning gap, not authority to acquire it or retry. Preserve
the exact outputs and classify proposed builds before any later preparation;
a missing kernel/toolchain/producer build set blocks that later decision.

The minimal graph deliberately has a concrete limit. `test-runner.sh` builds
and roots `.#test-runner`; `RepositorySource.open` separately builds/roots
`resolve-repository-source.nix`'s source-holder derivation. Neither is added by
testBatch. Report packaged-runner/source-holder preparation as outside this
selected-guest graph, with retained evidence if already available; do not claim
complete launcher readiness or broaden this single check into a new union.
Do not invoke either wrapper or Prebuild.open: the latter roots the manifest,
realizes it, validates TestConfig and enters runtime. Those stages remain
unrun here. The earlier activation brief's rooted preparation example is not
the no-root authorization for this preflight.

This settles planning separation only. Actual cache/content and source equality,
original gap5 preservation, signature/trust/admission, normal preparation,
original-boot VM and all final qualification/ordinary/merge gates stay intact.
D performed immutable source reads and this record only; I4/root retain the
existing execution/acceptance allocation. No further investigation queue.

#### Returned source-info gap: force the normal composition before its graph

The saved final86cbb invocation exited0/76.501s; its private postvalidation
failed `currentSourceRevision == head`. Preserve that result and complete raw
660751B/SHA256`3e87b06b256be8d4ebe0a850132dba436b6e6bb40c6fd15945f2389252d202df`.
Path-form getFlake reported rev=null and outPath
`/nix/store/9i01hr0hyh204sgcpbkkad17l7z765mf-source`. Null is not86cbb. The16
matching critical-file hashes establish those bytes, not complete snapshot
cleanliness or the normal runner's injected source metadata.

**Decisive dependency.** `cli/command.rb:147-170` supplies RepositorySource's
source_info before selection/evaluation. `os/lib/source-version.nix:14-44`
matches its sourcePath to the OS provider's outPath, then supplies revision,
revisionDirty and versionSuffix. `nix/flake/outputs.nix:73,96,272` passes that
module to both the test framework and candidate vpsadminosSystem;
`tests/make-test.nix:122-124` includes it in the actual client OS. These values
feed version/label, os-release, security-evidence and post-boot commands in
`os/modules/misc/{version,label}.nix`. Thus they affect actual userspace
derivations, not just a private reporting predicate. Saved client26.05pre-git
is evidence for the unset-info context only. The original boot wrapper also
includes the candidate in system.extraDependencies, so a changed candidate
propagates into the old system toplevel/squashfs and descriptor/script contexts;
it must not relabel the pinned historical OS with the current source identity.
Exact new paths remain unmeasured; no kernel/producer mismatch is inferred.

**Smallest faithful continuation, root allocation required.** Derive metadata
from the real saved snapshot and the verified86cbb Git checkout with the frozen
RepositorySource identity logic (`repository_source.rb:46-96`). Reuse its
capture_git_identity and snapshot_identity/snapshot_dirty_state methods with
the saved outPath as their resolved path, using an owned private index directory;
do not call open/resolve_and_root_source or realize a holder. This is the
post-resolution identity step on an already observed source, not a new capture
or a forged label. Its complete comparison uses read-tree, refresh/diff-files
and ls-files --others without exclude-standard, so ignored extra snapshot files
count too. Neither16 hashes nor clean live git-status replaces it. Record the
actual JSON {sourcePath,revision,shortRev,dirty}; expected clean values are the
observed9i01 path, full86cbb head, first7 characters86cbb2d and false, but only
the existing check may produce them. Unknown/dirty/different results stop;
never coerce them. Canonical index/ref/source stay untouched.

One changed <=120s composition purpose is then sufficient: run the existing
actual registered full-entrypoint projection from that bound snapshot with
this authentic TEST_RUNNER_SOURCE_INFO and otherwise identical genuine final
plan/capture/original snapshot/configuration inputs and offline/noIFD/noSub/
empty-builders/max-jobs0 limits. Assert both f.outPath and framework.sourcePath
match sourceInfo.sourcePath before forcing the composition. Record f.rev
honestly even when null; bind revision/cleanliness separately through the
measured identity record. Do not inject a version module, edit the fixture or
rewrite capture SHA. This purpose does not require rerunning the separate
full client-provider inventory projection.

Force the actual complete descriptor and JSON/context equality, test JSON drv,
rendered script and captured producer/fullmanifest assertions. Retain the new
candidate switch path, old boot toplevel/initrd/squashfs and client descriptor
paths; assess their actual differences as consequences of the source-info
input, not by normalizing paths away. Reconfirm exact original snapshot kernel,
resources/topology, registration arguments and all embedded load/reversal gates.
Keep the source/module-pkgs/NFS-provider findings at their unchanged input
scope; they do not prove the new client toplevel. This reuses the successful
old checks without crediting its descriptor as the normal runner descriptor.
Ruby parsing must use the newly rendered script. The later already scoped
testBatch dry-run and eventual ordinary runner must use the same verified
source-info/context; a changed recapture invalidates that graph.

This is a private invocation-context correction, not a product defect or
accepted repeat. Root owns continuation admission; D performed source/saved
record reads only. Ruby, eligibility, graph, realization and original-boot VM
remain unrun at this handoff. Protected gap5, trust and final runtime gates
are unchanged; source-only clarification complete, then park.

#### Returned dirty snapshot: exact discrepancy and normal clean-source route

The single authorized discrepancy inventory completed exit0 in0.668546s,
under60s total/30s per child/1MiB per child output. Complete private records:
`cleanup-old-solution/original48-final86cbb-preflight/architect-snapshot-discrepancy/`.
`tracked-differences.output` is empty: no tracked content or mode differences
against exact86cbb/tree0c5929. `extra-paths.output` contains exactly
`test-runner/Gemfile.lock` (25B including NUL). No untracked contents were read.
The existing method returns dirty from that included extra path. Signed
checkout status/head/tree, raw and logical index, refs, config and hook
fingerprints matched before/after; all children joined. Original rev=null,
dirty:true and failed private predicates remain unchanged.

This establishes an included-extra cause, not a private identity-method defect
or a tracked product patch. Both root `.gitignore` and `test-runner/.gitignore`
ignore Gemfile.lock, explaining how the clean Git status coexists with this
snapshot. Who created that file and its contents were not investigated. The
packaged runner declares `test-runner/nix/runner-deps.lock` as its dependency
lockfile; the extra filename alone proves no producer/module byte change or
runtime defect. It does make the full snapshot different from the Git tree.

**Ordinary resolver limitation.** `resolve-repository-source.nix` uses
`(builtins.getFlake (builtins.toString repoRoot)).outPath` directly and then
links that source into its holder. It has no Git-tracked-file filter.
RepositorySource's existing specs explicitly require included ignored files
to remain captured and mark the snapshot dirty. Its behavior therefore agrees
with this result; merely calling open/realizing the holder on unchanged input
does not provide a clean alternative. No different resolver snapshot has been
measured. Do not ignore/delete this path, alter the dirty test, use a Git-free
archive with invented revision metadata, or substitute a new source serializer.

**Smallest faithful future route.** Root may allocate a fresh isolated Git
worktree at exact86cbb using the existing Git/worktree procedure, preserving
the signed checkout and9i01 snapshot. Keep generated locks, result links,
state/logs and temporary outputs outside that source worktree; preserve
ordinary hook requirements. This changes the physical invocation input, not
the committed source. Its complete source cleanliness must be measured, not
assumed from worktree creation or git-status. If its normal setup adds extras,
return that gap rather than delete/exclude them or declare dirty=false.

Use the existing final-head packaged `bin/test-runner` with
TEST_RUNNER_REPO_ROOT pointing to that worktree, its declared package/nixpkgs
environment and external state paths. This is the existing CLI's
source-input interface in `Cli::Command.original_repo_root`, not a new
executor. Do not run `./test-runner.sh` in the clean source as a capture step:
the convenience wrapper first creates `result/test-runner` inside its ROOT.
Its source proves that additional local artifact would precede capture; it
was not present in the measured9i01 inventory. Runner-package preparation and
the source-holder remain separately admitted dependencies; none is realized
under this design allocation.

For a future <=120s changed composition package, use the same existing path
getFlake/source resolver authority on the isolated worktree, record its actual
outPath, and derive source_info with the existing full snapshot-versus-commit
methods and private index. Expected full86cbb/86cbb2d/dirty=false must be their
measured result. The ordinary CLI's subsequent holder resolution/source_info
must match this path/content/context; no clean-label transplant onto9i01.
Until holder preparation is explicitly admitted, the source-only projection
does not claim to have called RepositorySource.open or rooted the capture.

Apply the preceding D7930 affected-composition checks to this newly measured
source, not to the old unset-info descriptor: exact provider sourcePath match,
actual registered full descriptor/JSON contexts/testJson drv/script, candidate
switch path, original toplevel/initrd/squashfs and client identities. Bind
unchanged final86cbb capture/lock, exact producer/fullmanifest and original
snapshot protections; a different source outPath alone neither proves nor
waives those equalities. Reuse earlier tracked-source/NFS-input facts only at
their real scope. New normal composition, Ruby, eligibility and graph remain
unrun; no realization, VM or trust/admission result follows from this diagnosis.

No product or resolver correction is required by the established evidence.
Root owns any worktree/capture/context/preparation allocation. D performed the
one permitted inventory, frozen source reads and this compact disposition;
no cleanup, Nix/API/store/VM action or further investigation queue. Park.

**Fresh-source projection shape clarification.** D7930's previous word
"aggregate" meant the emitted old-system toplevel closure, not an additional
kernel-module union derivation. The actual entrypoint already exposes
`config.machines.machine.toplevel = old.system.build.toplevel`,
`initrd = "${old.system.build.initialRamdisk}/initrd"` and
`squashfs = old.system.build.squashfs`. These are the affected values to retain
alongside the actual descriptor/JSON contexts and rendered candidate references.
No supplementary reconstructed candidateSystem/boot evaluation, new scalar
export or custom script parser is needed for this source-info continuation.

The immutable original48-boot helper separately forces
`system.modulesTree = [ kernel ]` and `system.build.kernel = kernel`, includes
candidate in system.extraDependencies, and defines exact kernel/kernel-modules
links to that original snapshot in the old toplevel. The assignment supplies
the provider list; the pinned kernel option's apply function converts that
list to the aggregate derivation. Reuse that unchanged chosen-input
relation and retained original-boot proof; keep the actual entrypoint's snapshot
and module-presence assertions forced. Do not guess or newly require a
system.build.kernelModules attribute. No separate module-union path was exposed
in the first result and none is claimed measured now. This resolves the brief's
terminology without weakening original byte/link/runtime gates or expanding
I4's allocated single invocation. D performs no native action; root/I4 retain
the released resolve-identity/conditional-composition scope.

#### Frozen guest graph: actual builder classification and bootstrap boundary

Root accepted the final86cbb/clean0g3 composition and singleton testBatch graph
24e19ae8 (59.649s,145 proposed builds/100 substitutions, native9.8MiB download/
1.2GiB unpacked). The original four-name blocker receipt remains unchanged.
Separate disposition is
`original48-final86cbb-preflight/fresh-source-continuation/architect-graph-classification/disposition.json`,
SHA256`7a3300553da0d3b0d6caebe39dfd0585989b1d4a8263f8974dd7d3b28a165d7d`.

The one permitted nonrecursive native derivation display read only the exact145
already-instantiated proposed .drv objects: exit0/0.203218s,793234B stdout,
empty stderr, all effects joined,0700/0600 evidence. Raw SHA256
`2b6ed5999a61dd06545de6daa44b9cac17ffb298e5e682dd1f8e87db42080977`.
The first private postcheck expected the older JSON top level and refused;
preserve that receipt. Saved-output reduction recognizes native schema4's
derivations map with store-relative keys and proves exact145-set equality.
No second native display, dependency-object sweep or evaluation occurred.

**Four exact nodes.** Native builder/argument/effective-attribute/input data,
not names alone, establish these operations:

- `1xmf46qwyc46rh2l8bg5ka5zznywa0fc`: expected runtime-manifest text. The
  service's `os/modules/services/livepatches/default.nix:129` uses writeText
  on batch.manifest. Actual builder copies/printfs text, has empty checkPhase
  and no compile operation; decoded text equals the complete accepted captured
  manifest. Kernel/compiler/kpatch path contexts in that text retain inputs;
  they do not make this a livepatch compilation. Output aqdd3fax remains proposed.
- `xh4r8cl0q5n2k9wjq7fz7mdwlzlqrpzl`: current makeModulesClosure builder
  si4096g prunes the stable client's g5fq75y module aggregate; its exact
  aggregate drv lp8vw87 chooses existing byqc6hi Linux6.12.121 plus qa4za7d ZFS.
- `s07d8k5k6y56mi05bsaprr5sw998lxc4`: historical builder pdminyg prunes the
  original-boot hkwf9y3 aggregate. Exact aggregate drv cgshz2b has just one
  chosen input: the protected distinct5lxk2bn original48 snapshot, priority5.
- `9gxxylnjxpcwpskjhhi31g1kny173q4p`: current builder si4096g prunes the
  candidate m6zm01s aggregate; exact aggregate drv bhw3mpv chooses protected
  gap5 plus7xbq99d ZFS. This is distinct from the original-boot aggregate.

Both pinned nixpkgs versions' `pkgs/build-support/kernel/modules-closure.nix`
use stdenvNoCC and modules-closure.sh. Stage1 passes evaluated modulesTree as
the input. The scripts determine dependencies, copy modules/firmware, apply
nuke-refs to copies and generate depmod data in the new output; they compile
no kernel or module. This is not a claim that derived initrd copies are byte
identical to inputs. The aggregate recipes use buildEnv/depmod, also without
kernel compilation. Correction to D8075 terminology: modulesTree's assigned
value is a list, but pinned `nixos/modules/system/boot/kernel.nix` applies
aggregateModules and its evaluated value is a derivation. The earlier decision
not to duplicate the full composition remains valid; these actual aggregate
input relationships are now additionally bound by the permitted metadata.

**Complete145 boundary.** Every requested node is classified in the separate
record:91 text writers,9 template substitutions,7 buildEnv assemblies,5 closure
metadata outputs,3 module-pruning outputs,3 initrds,3 etc trees,3 system
toplevels,2 squashfs images,2 ordinary mdadm compilations and17 other ordinary
userspace helpers. The latter include script/manpage packaging, config checks,
udev/crontab assembly, initrd utility copying and objcopy extraction of existing
kernel notes. The mdadm4.3/4.4 source/make/install fields show actual userspace
compilation; do not describe the whole graph as text generation or no builds.
No node remains unclassified and none is a kernel, toolchain or livepatch
producer compilation/source-acquisition recipe. Exact selected producer
`/nix/store/p7r1vki294gdq00d63d6i1njjm6k3l7h-lp_61248_1_762526e0b48b-2.drv`
is absent from the build set; its7s0 output is in the saved substitution set.

This settles the classification boundary, not realization permission or cache
availability/trust. No output bytes, system-path collision success, NAR/module
signature, original-boot execution or runtime acceptance are proved. Preserve
the exact manifest/module/snapshot protections, current cache policy and no
fallback to a newly scheduled prohibited build or replacement of gap5. If
the later actual required build set changes, return that delta to root. The
native size summary is not a total disk-growth or30-minute completion estimate.

**Two omitted bootstrap roots, future planning only.** The guest batch contains
neither of these existing launcher prerequisites:

1. The final source flake's `packages.x86_64-linux.test-runner` (normal
   `.#test-runner` selection). `nix/flake/packages.nix:112-114` imports
   `test-runner/nix/package.nix` with pkgsWithOverlays. A later bounded native
   `nix build --dry-run --no-link` plan must select that package from exact0g3,
   retain its own concrete build/substitution list and normal trust/noIFD/
   empty-builder limits. This package includes declared Ruby dependencies and
   libosctl-native; no claim that its closure is already available or cheap.
2. The exact0g3 `test-runner/nix/resolve-repository-source.nix`, through its
   existing legacy nix-build interface with repoRoot=the retained clean86cbb
   worktree, nixpkgsPath=the already bound packaged runner path1dmnilp, and
   nixSystem=x86_64-linux. Native --dry-run/--no-out-link plans its ordinary
   runCommandLocal holder; later source resolution must equal0g3 and ordinary
   source_info must equal the accepted clean record. A holder is a real
   derivation/root dependency, not permission to hide a realization in planning.

Both later plans remain dry-run/cache-metadata only: no content acquisition,
source fetch, lockfile write, realization or root creation is implied.
Those are existing expressions, not a new combined evaluator or executor.
Root may allocate their bounded planning after this handoff; D runs neither.
Keep output links, roots, logs and state outside the clean worktree. Future
execution uses the exact packaged CLI with TEST_RUNNER_REPO_ROOT pointing to
that worktree, existing RepositorySource/Prebuild behavior and genuine plan/
capture/original snapshot/configuration inputs. Preserve package-exported
TEST_RUNNER_NIXPKGS_PATH/system and measured sourceInfo path agreement.
Do not invoke test-runner.sh inside the clean source or claim the guest graph
proves complete launcher readiness. Root still owns all preparation/VM
allocation; proposed1job/4cores/30min preparation and60min VM remain unreleased.
No further queue, source changes or protected-input reads by D; park.

### 2026-12-09 final86 ordinary48 invalid-path boundary

Source/saved-evidence diagnosis only; D8099 remains accepted and I4's bootstrap
planning is independent. Retained architect0/Astra/xhigh/design/write settings
were reconfirmed. No native evaluation, path-validity probe, remote read or
product/Git mutation was performed for this diagnosis.

**Observed failure.** The exact saved
`cleanup-old-solution/qualification-86cbb-runtime-20261209-0509/` checkpoint,
final receipt and original failed-job log match SHA256 prefixes 7712a816,
0f1676a5 and f97e8952 respectively; the log is 48024 B and its native receipt
fa1a9552 records exit 0, 1.180 s, empty stderr and joined child. They bind
qualification 48225654983/attempt 1, workflow 418457006, full
86cbb2db09ccc2b95bf9f381c9e921a37c52029e, job 148040715993 on gh-runner2.
The failed 04:16:03–04:24:44 step is pre-runtime. Its 04:24:37 truncated error
reaches `kernel/netns-preinit-fault.labels`, `test-runner/nix/lib.nix:119`,
and `tests/make-test.nix:445` before reporting invalid path
`09pma0849dhlm1p55ly9704ak708bll5-s03cqhannsqi0ng16ialbc4klrzlwnc8-d2ed99647a4b195f0bcc440f76edfa10aeb3b743.tar.gz`.
Keep that original basename and truncated trace unchanged. No completed
`tests-meta.json`, selection/count result or failure artifact was established;
runtime and later evidence steps were skipped. The 38 successful row statuses
in this snapshot do not close 44. Final capture remains accepted at its scope.

**Strongest source boundary.** Workflow `livepatch.yml:648–654` calls
`nix-instantiate --eval --strict --json` on the actual evaluator, with a
path-valued repoRoot, regression testConfigPath, x86_64-linux and the real
final86 plan/capture/set 6.12.48.1. It serializes the whole configured metadata
map before CI filtering. The fault test has only the kernel tag, but its label
must still be evaluated. C17's shared sentinel first compares the actual
`config.boot.kernelPackage` output path with
`options.boot.kernelPackage.default`; only equality permits the environment
sentinel lookup. This is still the correct applicability boundary, not the
old missing-signature/target-descriptor failure.

For this fixture, `netns-preinit-fault.nix:147–185` selects the historical
kernelBuild but deliberately constructs its fault kernel with the current
`os/packages/linux/generic.nix`. That file's line 198 imports
`"${buildPackages.path}/nixos/modules/system/boot/kernel_config.nix"` while
forming its configuration derivation. Catalog 6.12.48 revision 1 pins d2ed9964
and historical-9e13; that environment's fetchTarball supplies the named
historical Nixpkgs source. Its held `pkgs/top-level/all-packages.nix:95`
defines `path = ../..`, and stage.nix aliases buildPackages to pkgsBuildHost.
Interpolating this path introduces a store-copy/context boundary. This is a
specific source-supported candidate for the nested s03cqh basename, not proof
that this import generated the exact 09pma hash or why that path was invalid.
The canonical historical generic instead imports from the fetchTarball string
`kernelBuild.nixpkgsSource` directly at line 194.

The ordinary `TestRunner::NixCli#eval_cmd` also uses legacy
`nix-instantiate --eval` without `--read-write-mode`. Its read-only evaluation
semantics, combined with an import of a path created by string interpolation,
are the strongest mechanism to distinguish from an unavailable original
source or a store-state problem. The original log lacks the full native stack,
copy/context provenance and Nix implementation/version needed to close this
attribution. Do not infer GC, network failure or a source repair from the
producer-root warnings or from this mechanism alone. Do not prewarm the
suspected copied path, switch the diagnostic to modern `nix eval`, add
read-write mode or repair the remote store to make it pass.

The earlier 2abbe3cc unpack message has an independent source consumer:
`tests/suite/upgrade/impermanence-from-2abbe3cc1c10.nix:12–13` imports that exact
GitHub flake for registered upgrade instances. Building the registry's names
can force template instances. This explains why that source can be demanded
by metadata discovery; it does not connect it causally to the 09pma failure.

**Successful local evidence and limits.** D7615's final binding 9b07a7cb tested
05622318/tree 0c5929, and all 26 recorded source hashes match immutable86cbb.
Its complete saved metadata explicitly gives this fixture
excluded/configuration-bypassed. It retains 176 records/321 scripts/290
eligible/31 exclusions and exact owning selection, not runtime receipts.
The fixture-containing partition took 107.792 s; earlier focused fault evidence
took 42.553 s. Local invocation was modern `nix eval --offline --impure
--json --show-trace`, noIFD/noSub/emptybuilders/maxjobs0, with NIX_PATH empty,
explicit configuration and string-valued repoRoot. It used genuine 1d11
plan/capture and no sourceInfo; CI used final86 inputs and ambient legacy
Nix. CI's complete ambient NIX_PATH/config/overlay/tool/store state was not
recorded. The framework explicitly supplies its locked root Nixpkgs, and the
fault constructor explicitly supplies its historical package set; the basename
alone is therefore not evidence of an ambient NIX_PATH selection. Keep the
local passes at their actual inputs; they do not prove this CI invocation or
its state equivalent, nor exclude a cold read-only path-copy problem.

**Smallest next evidence, root allocation only.** Use the existing evaluator's
`testsMetaOne` mode for the exact registered `kernel/netns-preinit-fault`.
It selects that key from the SAME configured testsMeta map, preserving normal
registration and all fields. Start from the owning workflow's literal legacy
command; add `--show-trace`, change only mode to testsMetaOne and add
`--argstr testPath kernel/netns-preinit-fault`. Retain path-valued repoRoot,
actual final86 source/configuration/testConfigPath/system, authentic final86
plan/capture/set and the ordinary source-info policy. No synthetic capture,
early false sentinel, CI-only registry or alternate fault-kernel constructor.

Before a future launch, bind those inputs and the actual Nix executable/version
plus only relevant nonsecret evaluation settings. Do not reconstruct unknown
CI environment from local defaults. One focused call has a 120 s work cap,
15 s kill/join reserve, stdout <=1 MiB and complete stderr <=8 MiB, private 0700/0600
outputs, exact first-launch argv/status/hash and all children joined. Existing
source inputs only, noIFD/no realization/builders and no source acquisition;
an unavailable normal context/input or lack of a supported no-acquisition
execution route is a returned gap, not authorization for SSH, cache repair,
new runner provisioning or a workflow rerun. This is a proposed diagnostic
interface, not authority to execute it or change CI. A local reproduction can
prove the same mechanism; a local pass cannot reconstruct the failed runner's
state. The cap is supported by retained focused/partition timings, not a
guarantee that a different runner will finish.

The useful failure evidence is the first full stack tying 09pma to its exact
import/coercion and native evaluation mode. If needed after that first result,
the next missing fact is the selected buildPackages.path's type/text versus
interpolated string context under the same kernelBuild; collecting it requires
a separate bounded allocation, not an automatic second evaluation. A pass,
timeout, output cap or unrelated missing input stops this package without a
repeat. No concrete product correction is established yet. If the path-copy
boundary is confirmed, prefer an owning import/context correction over global
store prewarming or predicate relaxation, with its source/derivation effects
assessed before implementation. Full final-context inventory/selection/count
and ordinary runtime remain required later; this focused result replaces none
of them. Original snapshot/producer/module/NAR/trust gates and I4's independent
planning remain unchanged. Brief complete; park after handoff.

**Returned prerequisite, package733bacd6.** I1's saved preparation under
`cleanup-old-solution/ordinary48-legacy-D8201-86cbb-20261209/` stopped before
any target evaluation. The complete 21957 B native help matches SHA256
b7bf7741371b66ddea624c2b90a4f9bfc53faa22fcac1b0d81469d2c1f8d7b9d; the
29 B version output matches9c6bc24c and identifies Nix2.34.9, executable
`/nix/store/si1hl3j5nr6kp2b9ng8w8ilaz9g7a6xp-nix-2.34.9/bin/nix` through
the retained nix-instantiate entrypoint. Both saved calls exited0 and joined.
No help/version repeat, target/flag probe or source acquisition by D.

No supported route is established by the held documentation and exposed
execution interfaces that guarantees no source/network acquisition for the
FULL unchanged legacy testsMetaOne context. The saved help does not document
--offline; this is not an executed unsupported-flag finding. Its --eval and
--read-write-mode documentation addresses evaluation/store instantiation, not
fetcher network denial. noIFD/noSub/emptybuilders/jobs0 bound derivation imports,
substitution and builds; they do not deny builtins.fetchTarball/getFlake.
Timeout/retry/cache-age settings are not an acquisition prohibition either.
The documented --readonly-mode changes database access and is not the normal
legacy --eval boundary. The available native execution interface is unrestricted;
no established network-denial execution service is available in this package.
Do not substitute restrict-eval/allowed-uris, an invented offline flag, a new
namespace/proxy wrapper, modern eval or read-write mode. The full-context call
remains UNRUN for a missing prerequisite, not a failed check.

The smallest useful changed diagnostic purpose for ROOT DISPOSITION is one
closed expression through the same legacy --eval --strict --json --show-trace
interface, using only the already held exact historical source path and its
named kernel_config.nix. It can record the path's type/text, the interpolated
string and builtins.getContext, then import the direct and interpolated file
paths and inspect builtins.functionArgs. The held file begins
`{ lib, config, ... }:`; inspecting its formal arguments does not apply its
module body, import a package set, discover tests or invoke a flake/fetcher.
The concrete expression shape is:

```nix
let
  source = /nix/store/s03cqhannsqi0ng16ialbc4klrzlwnc8-d2ed99647a4b195f0bcc440f76edfa10aeb3b743.tar.gz;
  suffix = "/nixos/modules/system/boot/kernel_config.nix";
  directArgs = builtins.functionArgs (import (source + suffix));
  copied = "${source}" + suffix;
  provenance = {
    pathType = builtins.typeOf source;
    pathText = toString source;
    copiedPath = copied;
    context = builtins.getContext copied;
  };
in
builtins.deepSeq directArgs (
  builtins.trace (builtins.toJSON provenance) {
    inherit directArgs;
    copiedArgs = builtins.functionArgs (import copied);
  }
)
```

This changes purpose to local import/coercion evidence. Removing fetcher entry
points from the closed program is a source-level property, not a transport
network-denial guarantee. If root requires independent transport enforcement
even for this expression, the prerequisite remains unsatisfied and no launch
follows. Otherwise root must explicitly accept this changed purpose/protection
boundary before I1 prepares or launches it. Preserve normal legacy read-only
behavior and strictness, no prewarming, read-write mode, store repair, cache
eviction, new source or alternate path. Retain noIFD/noSub/emptybuilders/jobs0
and the original total120s +15s join reserve, stdout<=1MiB/stderr<=8MiB,
private0700/0600 first-launch bytes/status/hash and joined effects. A missing
local source, error, success, timeout or cap ends the one diagnostic; no retry.

An exact09pma context match would bind the suspected origin; an actual import
failure would add its full native stack under measured local Nix2.34.9.
A pass may reflect existing local copied-path state and does not establish a
cold-state result. None of these outcomes runs the actual fault kernel,
canonical comparison, final86 plan/capture or complete metadata inventory.
The failed CI context/version/state and causal attribution remain unproved
unless separately supported; no synthetic fixture acceptance or source fix
follows. This proposal is not an automatic continuation of733bacd6. I4's
bootstrap authority check remains independent; D returns this gap and parks.

### 2026-12-09 D8099 clarification: actual packaged Nixpkgs authority

I4's c005ee08 saved exact-object display is 10405 B, SHA256
d29c64b57869dbac99a873ff9be89202233fed21042a1601aa69832c6f17e69f, under
`original48-final86cbb-preflight/fresh-source-continuation/bootstrap-planning/path-installable-continuation/derivation-display.stdout`.
Both proposed wrapper texts, sgz4yh and yzhr, export
`TEST_RUNNER_NIXPKGS_PATH=/nix/store/dn5789bmvg4331j8dx0brcgbd9yjrif0-1dmnilpl6grwwi8yq449npcpylqpf0jr-source`;
their native input-source lists include that same path. Immutable86
`test-runner/nix/package.nix:41,51` interpolates path-valued pkgs.path into
the scripts. This is the owning store-copy/string-context boundary. The
measured wrapper input is authoritative for ordinary packaged execution;
the framework's pinned 1dm path remains a separate input. No content/NAR or
evaluation equivalence between the two paths was measured by this source read.

This corrects D8099's inference that the packaged path was directly 1dm.
Preserve the original guest-graph receipt and its proposed 145-build graph;
its `actualPackagedNixpkgsPath`/authority description was inferred from source,
and the measured wrapper now supersedes that inference. The private
guest-graph.nix assertion equating frameworkNixpkgsPath to the exported
environment path does not hold for the actual wrapper. Do not edit the wrapper
or override its export merely to retain that private assertion.

The affected source consumers are narrow: RepositorySource reads the export
and passes it to resolve-repository-source.nix, which imports it for the
runCommandLocal holder; evaluate-tests.nix:121 imports it for the testBatch
writeText manifest. Selection and actual test JSON use the tested source's
flake/framework Nixpkgs, independently of batchPkgs. The accepted source0g3,
normal sourceInfo3a2, descriptor/context/script/producer proofs therefore
remain at their measured inputs. This discovery does not require repeating
the full entrypoint, provider inventory or Ruby check.

Smallest remaining proof, only after root allocation: one bounded metadata
projection of those TWO existing normal helpers using the measured dn578
runtime input. Keep the clean original repoRoot for the holder, source0g3 for
the selected test, authentic sourceInfo, system, exact selection/configuration
and captured inputs. Replace the unsupported private path equality with
separate exact framework1dm and actual wrapper-dn578 bindings; retain the
sourceInfo/outPath agreement and selected JSON dap9 context guard. Compare
the holder's complete derivation/output identity to agk9/i19 and the batch
root to `/nix/store/8gf4101hfwjl1qgv707hwr05f2likanf-os-test-prebuild.json.drv`
and its saved output. Equality of only the selected JSON is insufficient.
Use the existing saved derivation metadata for comparison, no graph expansion.
A proposed 120 s total evaluation cap plus 15 s join reserve, noIFD/noSub/
emptybuilders/maxjobs0, no source acquisition/realization/rooting, and private
first-launch stdout/stderr/status/hash is sufficient for this changed input
question. Missing input or a differing derivation stops at the exact gap.

If both complete root derivations match, their existing dependency graphs and
classifications can be reused at their original observation times; this is not
a fresh cache-availability claim. If either differs, root must assess the
changed root before any further graph/preparation. Source or NAR equality alone
cannot replace that proof because source path strings can enter derivations.
No native evaluation, rebind, source change or root action by D; this is routine
clarification of I4's stopped package, not a new execution queue.

### 2026-12-09 original48 preparation admission before the normal CLI

Source-only clarification of I4's existing proposal e4024839d8e4204da3e45477430c9ed567a36394699d753c8126278515836d58
(`bootstrap-planning/preparation-proposal-final.json`, 42149 B). No new
resource, evaluator, store or runtime observation. I1's closed-expression
window and I4's pending actual-wrapper two-helper identity check retain their
owners; this brief neither schedules nor overlaps them. The latter must pass
and be accepted before its holder/batch identities become preparation inputs.

**No preparation-only test-runner command.** Immutable86 `cli/app.rb` exposes
ls, test and debug. Its --prebuild switch means build before runtime, not stop
after building. `cli/command.rb:59–70` enters Prebuild.open, then immediately
refreshes capacity and calls Executor.run in its yielded block.
`prebuild.rb:47–55` checks complete configuration coverage, prints
`Preparation complete: ...; starting runtime`, and yields without an approval
wait. `executor.rb:622–648` then forks the selected evaluator. The message is
an observation boundary, not a pause or permission gate. Neither --jobs 1 nor
--fresh changes this; --jobs controls test parallelism, while preparation uses
the Nix max-jobs setting. Do not launch test --prebuild under preparation-only
permission or interrupt it at that message as a substitute for a public stop.

**Supported preparation without a VM.** Use public Nix realization/rooting of
the exact already-instantiated, root-accepted derivations. Their ordinary
construction interfaces remain:

| Root | Existing owning interface and input authority |
| --- | --- |
| Packaged runner | `path:/nix/store/0g3c51vj6bwxvk64njakarx8faxgj6ry-source#packages.x86_64-linux.test-runner`; accepted candidate1rlzrfp, outputn1j8kri. |
| Repository holder | `resolve-repository-source.nix`, ordinary `nix-build --out-link <root> <helper> --arg repoRoot <clean physical checkout> --arg nixpkgsPath <actual wrapper dn578> --argstr nixSystem x86_64-linux`; pending identity comparison against agk9/i19. |
| Singleton guest manifest | `evaluate-tests.nix` mode testBatch, source0g3, system x86_64-linux, exact retained selectedTestsJson and genuine final inputs; pending comparison against8gf4101. Batch writer imports actual wrapperdn578; selected fixture keeps framework1dm. |

RepositorySource's helper creates only a directory and source symlink.
NixCli:37–45 normally instantiates the batch with `nix-instantiate --add-root
<drv-root> --indirect ... --argstr mode testBatch --argstr selectedTestsJson
<exact JSON> --max-jobs 1`, then calls `nix-store --realise <drv> --add-root
<output-root> --indirect --max-jobs 1`. The helper's writeText preserves the
selected JSON contexts and their referenced closures. None of these Nix
stages starts the test evaluator or a VM. Dry-run and writeText derivation
construction alone do not realize or validate those output bytes.

Once the pending identities and complete graph are accepted, the smallest
separate preparation uses the frozen derivation paths directly, one root per
single-output result, through the ordinary public interface:

```text
nix-store --realise <accepted runner, holder or batch .drv>
  --add-root <unique owned external output root> --indirect
  --max-jobs 1 --cores 4
  --option builders "" --option allow-import-from-derivation false
  --option fallback false
```

This is preparation of the already selected artifacts, not a new executor or
an alternate serializer. It avoids repeating the full composition or graph
to derive inputs already proved. A missing or changed derivation is a gap;
do not reconstruct, fetch a new source or change its identity automatically.
Normal trusted substitution and only the accepted ordinary build set require
root's later realization allocation. Keep the 30-minute aggregate preparation
cap and existing unexpected-build stopping rule; no kernel/toolchain/producer
compilation, repair or replacement of protected valid paths is authorized.

**Persistent outputs and acceptance.** Under I4's ownership, retain the existing
source0g3 root and original5lx snapshot/protected recovery roots. Preparation
must register and check three distinct persistent output roots for runner,
holder and batch, using the session's external
`gcroots/original48-final86cbb-bootstrap-20261209/` namespace with verified
absent names. Keep these out of the clean checkout and out of the normal
GcRoot registry directories: GcRoot removes unlocked/stale entries and its
ordinary roots are invocation-scoped. The runner root must resolve to the
accepted executable package and wrapper contents; the holder's source link
must resolve to0g3; the batch root must resolve to the accepted manifest output
and retain the selected JSON/closure references. Preserve actual registration
and output identities, not merely symlink names or .drv paths.

Check the realized manifest's exact singleton `{id,json}`: id2942a29d must
match the retained path/arguments through the existing Prebuild.identity
algorithm, and its JSON output must match derivation dap9n454 and the accepted
actual configuration. Preserve the existing
Prebuild.load_manifest/TestConfig validation semantics; do not write a new
serializer or treat a hand-built JSON list as the manifest. Root must also
receive the actual captured producer/module/manifest/trust/admission evidence
required by the accepted proposal after acquisition. Metadata equality alone
does not establish the physical .ko or system-path/guest closure result. This
is the concrete no-VM preparation acceptance; a gap ends preparation with the
owned outputs/evidence retained. No producer/provider inventory repeat is
implied beyond the previously required physical-input acceptance.

**Later normal invocation and its limit.** The clean physical source remains
I4's detached86 checkout `vpsadminos-original48-preflight-86cbb-20261209-045122Z`;
all generated files, persistent roots and state remain external. Keep the exact
proposal's plan/capture/originalBoot/row inputs and declared Nix1job/4cores
controls, with actual wrapperdn578 separate from framework1dm. No external
sourceInfo override at launch: `RepositorySource.open` recaptures and roots the
source, measures its Git/snapshot identity, then `cli/command.rb:138–168`
injects the actual sourceInfo and remaps repository-local configuration.
Preparation does not supply a public handle that bypasses this recapture.
Maintain the exclusive clean-source boundary and expected0g3/full86/dirtyfalse
identity; any changed source/identity premise invalidates the prepared proof.
The CLI has no expected-source assertion or approval pause to insert between
its recapture and runtime, so do not claim a new interactive gate there.

After preparation acceptance, root may separately admit exactly:

```text
<accepted n1j8kri package>/bin/test-runner test --prebuild --jobs 1 --fresh
  --state-dir /tmp/os-test-runner-original48-86cbb-20261209-i4-next
  upgrade/livepatch-6.12.48-from-9e13be53e3da
```

The external state directory must remain fresh and I4-owned. Ordinary
RepositorySource and Prebuild create their own locked temporary roots under
the existing runtime directories and keep source/manifest outputs alive through
runtime cleanup; the earlier persistent preparation roots remain independent.
Prebuild still selects, instantiates, realizes and validates its own manifest
before Executor.run; prior realization should supply those exact existing
outputs, but no cache-hit or zero-work promise replaces the normal checks.

A 60-minute cap on this whole later invocation is the smallest supported
conservative runtime admission: it includes residual source/metadata/prebuild
work. The CLI has no separate preparation deadline or automatic timer reset.
If root instead chooses one cold --prebuild invocation, both preparation and
conditional VM execution must be admitted before launch; the stage message
alone cannot enforce a later human approval. No new polling/controller or
product hook is proposed. Root first accepts I4's pending identity proof,
then the concrete preparation allocation/output acceptance, then the separate
normal run; no unconditional execution follows from this brief. D parks.

**Returned missing-derivation gap; conditional recovery amendment.** The
`original48-output-preparation-86cbb-20261209/receipt.json` SHA256
5eb45c038850f8e9335763bc931b6d9b1c75f286719789122679aae3e2f72bb4 and
`missing-object-gap.json` d6740456dd8dacac6138a9edaac1bb4ea18c0119a2bf25ac1783b47a8fbac284
record all three accepted .drv objects and proposed output roots absent.
Commands and roots are empty; preparation stopped before native/resource work.
No cause, GC actor or prior persisted availability follows from the old drvPath
strings. A successful metadata projection establishes identity; ordinary
instantiation is the missing persistence/protection boundary.

This amendment supersedes the earlier instruction to realize those absent
objects directly. It does not change the accepted86 source or admit I1's
separate import correction. Root's6ecaa1ae source-authority disposition permits
the finite pinned inputs below; root must still allocate the complete execution
package. I4 remains parked until that allocation.

Use the existing public `nix-instantiate --add-root <owned-root> --indirect`
interface for each derivation, followed by the already accepted public
`nix-store --realise` output stage. `NixCli#instantiate_test_batch` and
`Prebuild#prepare_slices` already use this separation and resolve the derivation
root to a regular .drv before realization. For the holder this separates the
instantiation half of RepositorySource's ordinary nix-build helper; for the
runner it selects the exact existing flake package. None starts the CLI or VM.
Do not use --eval, --dry-run or a drvPath JSON projection as persistence proof,
copy .drv bytes, or add a new executor/serializer.

In the following command forms, S is the exact rooted
`/nix/store/0g3c51vj6bwxvk64njakarx8faxgj6ry-source`; P is the clean physical86
checkout `vpsadminos-original48-preflight-86cbb-20261209-045122Z` under this
session's worktree directory; G is the existing external
`gcroots/original48-final86cbb-bootstrap-20261209/` directory. They are notation,
not permission to choose new sources. All three commands use noIFD, noSub,
empty builders, max-jobs0 and fallbackfalse during instantiation; ordinary
instantiation may write recipes and their referenced source contexts to the
store, but may not realize package outputs.

```text
nix-instantiate --add-root <G>/test-runner-derivation --indirect
  --expr '(builtins.getFlake "path:/nix/store/0g3c51vj6bwxvk64njakarx8faxgj6ry-source").packages.x86_64-linux.test-runner'

nix-instantiate --add-root <G>/repository-source-derivation --indirect
  <S>/test-runner/nix/resolve-repository-source.nix
  --arg repoRoot <P>
  --arg nixpkgsPath /nix/store/dn5789bmvg4331j8dx0brcgbd9yjrif0-1dmnilpl6grwwi8yq449npcpylqpf0jr-source
  --argstr nixSystem x86_64-linux

nix-instantiate --add-root <G>/guest-batch-derivation --indirect
  <S>/test-runner/nix/evaluate-tests.nix
  --arg repoRoot <S> --argstr system x86_64-linux --argstr mode testBatch
  --argstr selectedTestsJson <exact saved singleton JSON>
```

Append these public options to each command:
`--option allow-import-from-derivation false --option substitute false
--option builders "" --max-jobs 0 --option fallback false`.
The runner's explicit path flake URI avoids Git inference on S. Its selector
is the package exported by `nix/flake/packages.nix:112`, not a private package
reconstruction. The holder retains its actual clean physical repoRoot, not a
substituted source-info record. Batch testConfigPath remains null and
VPSADMINOS_CONFIG remains unset, yielding the accepted null configuration.

Reuse the exact declared902 environment and bindings from
`bootstrap-planning/authority-assignment-guard-corrected/project-identities.py`.
For batch, TEST_RUNNER_SOURCE_INFO is the measured source-info.json3a2c95c3
(S/full86cbb2db09ccc2b95bf9f381c9e921a37c52029e/short86cbb2d/dirtyfalse),
TEST_RUNNER_NIXPKGS_PATH is actual wrapperdn578, and framework Nixpkgs remains
`/nix/store/1dmnilpl6grwwi8yq449npcpylqpf0jr-source`. Preserve its NIX_PATH,
plan/capture/originalBoot paths and row
`6.12.48.1--fix-nfsd-sequence-reply-preflight-nfsd-sequence-operation-safety--amd`.
Keep ambient overlays/configuration and generic-only enable variables cleared
as in that retained context. Use the existing selection.json bytes, including
originalBoot/testArgs/templateArgs, through the ordinary selectedTestsJson
argument. Do not reuse guest-graph.nix's superseded framework==wrapper assertion.

**Pinned source scope.** The former output-only authority expressly excluded
reevaluation, reconstruction and source acquisition; it was insufficient.
Root now allows only source resolution demanded by these three frozen contexts.
Bind S/flake.lock SHA256
4531f3f1b0697bcee71457cad6c1fe25ede5cecdeb00f7930ef492e44f10c6cb,
including its complete literal locked-node revisions/narHashes in the launch
inputs. Its root nixpkgs points to node nixpkgs_2, revision
3c1b4aef12b6d7161428c0a4caf721a9ebc69277, narHash
`sha256-OLXAYm7X3o5DT6GcQrD/RzZ5EzR1gPrAja/KVTvVoYI=`; it also supplies
the selected stable121 environment. Historical48 uses d2ed99647a4b195f0bcc440f76edfa10aeb3b743,
narHash `sha256-h1BW2y7CY4LI9w61R02wPaOYfmYo82FyRqHIwukQ6SY=`, and
the ordinary historical recipe archive9e13be53e3dafd8dfa8ff251919b432bbd04608e,
fetchTarball hash `02klmk1ipvnshjs6lk5gdxxap1a3f1m3c122lhpb4xl1a0shjf3a`.
Their authorities are the unchanged48/121 catalog declarations and
historical-9e13/environment.nix (file SHA256
5f81403fd68de1fbf536c48352376a752916b21e5337c26abf66e71568702e9b).
Exact registered fixture revisions/locks are allowed only if this selection
actually demands them; bind their literal frozen declarations before launch,
without proactively fetching a registry or another context. The existing
impermanence registration declares2abbe3cc1c102a4b39022d3f73ef4a432ad4d616;
its source file SHA256 is0a51f7efd42aeca711a556037889f9c371d7ca02d073207be1a3ee6b07b60d69.
That exact revision and its own lock, not a branch head, bound any demand from
normal registry construction. No locator/hash for that source's own lock is
retained here: record it as unobserved before launch, not as a preverified
input. This wording identifies the lock within the immutable revision as its
authority; it does not require proactively fetching unused2abbe. If the normal
evaluation demands it under the granted scope, retain available source/lock
provenance in the existing capture without a second fetch/evaluation. Missing
or incomplete lock data, unresolved required provenance or outside-scope
demand returns the first gap. If unused, leave its own lock unobserved.
No floating ref,
lock update, alternate pin, source0g3 recapture/replacement or original5lx
reconstruction. Source-fetch permission does not permit realizing kernel,
toolchain, producer or other package-source derivations during instantiation.

The genuine input authority remains input-source-binding.json SHA256
b618aece535aa6cee2ec38ab950016a01879f204a39f6a69162180e243a28bba:
plan3adb9da0, capture8875dc06, originalBootbacf57c1, manifestf0b0d4a9,
verification5e3fc398 and packet9d702bf4, with full hashes and exact paths in
that retained file. Neither protected boot/module originals nor valid outputs
are replaced. This source grant is not transport isolation or an enforceable
source-byte cap; no new legacy-offline search or speculative flag is needed.

**Identity gate before any realization.** Establish all three persistent
derivation roots at unique absent names outside the checkout and invocation
GcRoot registries. Resolve each to the exact expected regular .drv, verify
actual store/root registration, and inspect only these three recipes with the
existing native derivation-display interface (no recursive graph). Require:

| Role | Exact .drv basename | Expected out basename | Separate output-root name |
| --- | --- | --- | --- |
| runner | 1rlzrfpip2b42s6wcpkj0lvifsn159lc-test-runner.drv | n1j8kri0sd64jn45rq7fc8mvwpxvxnxc-test-runner | test-runner |
| holder | agk9kcs1h00y593nq22gxpzx6c8zb07k-test-runner-repository-source.drv | i19p066jnl8g63nk95ziz615yzvzxs6a-test-runner-repository-source | repository-source |
| batch | 8gf4101hfwjl1qgv707hwr05f2likanf-os-test-prebuild.json.drv | kd8297655n524x8wafa5v64brdz5wi2s-os-test-prebuild.json | guest-batch |

All basenames are under /nix/store. Match the retained builder/input/output
recipes at those identities. Holder must retain the S symlink command; batch
text must remain the exact singleton id
2942a29df6314c9bfbc57cc721a053e4ddcfbbf2d51d04be40cbaa771892d0d2 and JSON
`/nix/store/x27wkr92ycwah6bnpr1nhi5y963x1xsp-os-test-upgrade-livepatch-6.12.48-from-9e13be53e3da.json`.
Its native inputDrvs must retain out of dap9n4549qk6szcygzbfyaay2546zrld
test-JSON derivation. Equal roots and unchanged helper/input authority permit
reuse of9d6e6f58's native derivation/output/text contexts, including batch.text's
dap9 out context; plain text equality alone does not. Reuse the accepted runner
wrapper-dn578 binding at its same recipe. No repeat full descriptor, provider,
identity projection or graph campaign is needed on exact matches. A .drv root
protects recipes/referenced inputs; it is not evidence that outputs exist or
that derivation retention alone keeps every realized output alive.

**One conditional allocation, then stop.** Root may allocate recovery and
conditional preparation together. I4 uses the existing watcher/first-launch
capture protocol with120s per instantiation context plus15s join each, at most
1MiB stdout/8MiB stderr each; necessary root/recipe readbacks are at most30s
per child/60s total. Preserve all effects, including partial roots, on failure.
Any missing bound input, unexpected source demand, differing identity/context,
timeout, output cap or uncertain effect stops before realization; do not retry
or correct bindings automatically. All three identities must pass first.

Only then continue the already accepted resource/realization/physical-acceptance
package: unchanged30-minute aggregate work cap and60s join reserve,1job/4cores,
empty builders, noIFD/fallbackfalse, normal trusted substitution and only the
classified149 ordinary build union. Use the original three distinct output
roots and exact nix-store --realise commands. Retain every derivation root
through its actual output build/root and acceptance, alongside the independent
source0g3 root; no implicit deletion/GC action is part of recovery. Do not rely
on keep-outputs/keep-derivations defaults as substitute for these separate roots.
Exact identity permits graph-classification reuse at its historical observation
time, not a current cache-availability claim. A newly proposed unclassified or
prohibited build remains a first gap, even if it is now unavailable from cache.
Keep the existing unknown daemon-effect reporting rule on interrupted builds.

The original executable/wrapper, holder source link, actual manifest/TestConfig,
captured producer bytes/closure/signature/modversion/admission and protected
original-input checks still precede acceptance. No readiness or output-byte
claim follows from rooted .drv files. The later normal CLI recapture and separate
VM allocation/cap remain exactly as above. This is a sufficient source-only
recovery route, not execution permission or a new queue; D parks after handoff.

**Returned recursive trust failure; saved-evidence disposition.** Recovery and
output preparation63c9e36f stopped at the first recursive trust gate. Receipt
ea120641 and I4's saved-result-reduction.json7597eb6d in
`original48-recovery-preparation-86cbb-20261209/` retain successful recovery of
the three exact derivations and realization/registration of runnern1j8,
holderi19 and batchkd829. Normal manifest/TestConfig/selected-JSON checks,
physical module d1798959, captured structured/raw evidence and strict closure
comparison, modinfo and38 current-target CRC comparisons, producer deriver/
requisites and batch membership completed before the failure. No VM ran.
At that stop, whole-producer physical NAR/path-info and final source postguard
were unrun. Root separately released only the frozen postguard: later-postguard.json
c8e414b09eb64d3c3f31628dd3d4812e3f4aa823570f7c141c237f0fa8e9bfe3 passed in0.154318s,
matching clean physical86/tree0c5929, including ignored extras, and released the
source/shared preservation window. No store/trust/NAR query accompanied it.
Trust and whole-producer NAR/path-info remain unresolved; preparation is not
PASS. All children joined, unexpectedBuilds=[] and
uncertainDaemonEffects=false. Preserve six new persistent roots plus the
independent source/original protections and recorded root-query stale-link
side effects; this disposition performs no native or root action.

The exact rejected set is reduction.trust.untrustedPaths:77 unique paths;
sorted paths with one trailing newline hash to
5341b6190375f7a75d17669d771fc903eae4d0e2934576d73c6b18df6c119f8c.
Use this retained complete list, not a filename approximation. Its113 checked
paths equal saved producer-requisites.stdout exactly. All77 are in that closure
and in the accepted final86 captured243-path local/public records. None is in
this batch's100 copied outputs; none of their captured derivers appears in its
148 observed authorized builds. This establishes no earlier local provenance.
They are producer dependencies, not unrelated additions from the new fixture
build. Candidate kernel `gap5n5958l15bhvqai7rd9axmrxlyh25-linux-6.12.48` is among
the77. Producer7s0 was checked and not rejected. Preserved original5lx is absent
from this113-path check, so no original-kernel trust/integrity conclusion follows.

**Different verification contexts, unresolved local fact.** Current prepare.py246
ran `nix store verify --recursive --no-contents --sigs-needed 1 <7s0>` against
the default local store, exiting2 in0.172876s. Stderr14521B/a3c14df2 says
untrusted under that invocation. Its environment starts with inherited
os.environ plus declared902; it records no complete effective local key policy
or local signature metadata for the rejected paths. Do not infer either key
absence or unsigned local records from this output alone.

The prior proof is a different interface: immutable86 livepatch.yml294–348 and
the retained capture job log explicitly select `--store https://cache.vpsadminos.org`
and `--option trusted-public-keys
cache.vpsadminos.org:wpIJlNZQIhS+0gFf1U3MC9sLZdLW3sh5qakOWGDoDrE=` with the same
recursive/no-contents/one-signature requirement. The accepted packet9d702bf4
binds that successful public-store verification. Captured local-path-info
e812abe9 is the capture job's store, not today's local store; public-path-info
f8937203 contains cache.vpsadminos.org signatures for every rejected path.
Their captured local/public narHash, narSize and references match. That proves
the retained signed-public metadata binding; it cannot establish today's local
metadata or explain how its signatures/policy differ. No corrupt NAR, untrusted
download, local-build exemption or weakened signature requirement is established.
--no-contents deliberately does not measure contents, so retain that limit.

**Smallest next boundary, root allocation only.** The missing fact is current
local metadata/signatures for this exact113-path producer closure. A single
existing `nix path-info --json --sigs --recursive <7s0>` read can replace the
originally unrun single-producer path-info step. Bind its exact path set to the
saved113 and compare each narHash/narSize/references with the retained signed
public record. Preserve full signature metadata, not just key-name presence;
do not query a broader store or infer cryptographic validity from JSON strings.
No cache query, acquisition, signature import or change of host trust is needed
to obtain that evidence. A differing signed tuple, or rejected paths lacking
signatures that can satisfy the existing native policy, is a concrete first
gap, not permission to repair it or ignore dependencies. Preserve native
content-addressed-path semantics; do not invent a blanket JSON-signature rule.

If the local records support the same recorded public signing authority, root
may include ONE local native recursive/no-contents/sigs-needed1 check with the
exact existing public key explicitly selected for that invocation. Keep the
local store and all113 paths; substituting another public-store success or
checking only7s0 would not close the local failure. This proposed context
selection needs root's explicit release; it adds no new key authority and makes
no claim about the previous ambient configuration. Native verification, not
signature-name comparison, must pass. Use the established modern offline/
no-substitution controls, with no public-store or substituter fallback. If local signatures cannot satisfy it,
return that blocker without adding signatures, falling back to ultimate/local
build trust, reducing the count, repeating verification or rebuilding anything.
No new transport mechanism or signature-verification helper is proposed.

Only a successful local trust disposition plus the originally unrun whole7s0
physical NAR equality and producer path-info equality, with the completed
postguard retained at its recorded scope, can close this static preparation
package. The expected physical SHA256 remains
09dc17f9f9a0094090591f58408ca243214b98b83bc8bb8db78279d3cb5000a2
(SRI sha256-CdwX+fmgCUCQWR9YQIyiQyFLmLg7yLuNt4J508tQAKI=).
The saved module hash alone is not that whole-producer proof. Reuse the completed
physical checks at their exact rooted outputs; no full preparation, descriptor,
provider or graph repeat. A proposed180s total continuation with15s join reserve,
metadata/trust children<=30s, physical hash<=120s, stdout<=4MiB/stderr<=8MiB
per call and first-gap stopping is sufficient for root to assess. There is no
implicit postguard repeat: any future source guard follows root's then-current
sequencing after the released window, and the old receipt cannot certify later
changes. Timeout or a changed source/input returns a gap. No unexplained trust
failure is converted to PASS, and no VM admission
follows automatically. D's source-only disposition is complete; park.

**Measured local tuple/signature gap: ORIGINAL-BOOT disposition.** This replaces
the proposed all113-local-tuples-equal-public prerequisite and conditional
recursive signature retry above; neither failed receipt becomes a pass.
`original48-local-trust-86cbb-20261209/` deliveryf86e962e,
metadata-resulta87268aa, receipt4208b481 and rawb4f40535 retain one local
metadata call0/0.136973s and the first-gap stop. All77 rejected non-CA records
have empty local signatures. The other36 have complete signature bytes shared
with the authenticated public records; all36 also have empty CA fields. Only
gap5 differs in signed tuple: original NAR
`sha256-Nj/vqk4/VHEI5LriAUguxocEeiQoTYkt60lNeDpcBCM=`,106618992 bytes, versus
public `sha256-+9YOOx5ecMbcT8aqf+BliBqCG0m0wWyHvdZplDub3Zk=`,106621984 bytes;
both have references[]. This metadata equality with the old original receipt
is not a new physical integrity measurement. Whole7s0 NAR remains unrun.

**The blanket prerequisite is incompatible with preserving the original.**
D6033 already permits the normal candidate to reference valid local gap5 with
its original bytes. Immutable86's `original48-boot.nix` boots the separately
bound5lx snapshot and sets the old modulesTree to that snapshot; the accepted
old aggregate references only5lx. The ordinary candidate aggregate references
gap5 plus ZFS, and the stable client uses121 plus ZFS. The upgrade fixture
activates candidate userspace with `switch-to-configuration test` and checks
unchanged bootId/booted-system/native module tree. The candidate path is not a
promise to boot cache-rebuilt kernel bytes. Producer7s0's direct references
also include dev/config/compiler/binutils/ZFS/source/kpatch evidence; a signed
parent reference authenticates a pathname, not the current contents of every
referent. Do not classify all77 as unused build inputs or exempt them as local
builds: none was among this preparation's100 copied outputs, and none of their
captured derivers was among its148 observed builds.

The retained original authority is the protected provenance capture, fixed
fixture profile and accepted snapshot, not the cache signature on different
bytes. Exact snapshot receipt
`original48-oldboot-effa/snapshot-result.json` SHA256
cdf8b52bab570d4a42fe6e7ab552deb8425baa5d2bcbbcec949b16d8488f2ae5 binds
5lx/root, original image721a990e and original NAR/size/references to binding
bacf57c1. Original provenance7d87954c is at
`original-boot-provenance/20261208-654c5f9a/provenance.json` (outside
cleanup-old-solution). DER/module analysis58776a05, continuation6f5a6e02,
establishes all1080 changed decoded payload bytes inside the built-in
certificate and matching four module ELF bodies/layouts/import versions, with
different raw signatures. It does not establish whole-image equality,
cryptographic module verification, original dev-byte identity or runtime
admission. Reuse these results at that scope; no new certificate investigation.

**Proposed complete accounting for root decision.** A controlled original-boot
trial can use the following distinct authentication/integrity gate. It cannot
claim that the local recursive Nix signature check passed or that the original
is the cache-signed rebuild. Freeze sets from metadata-resulta87268aa and
rawb4f40535, with disjoint union exactly the saved113 producer requisites:

| Exact set | Required proof and limit |
| --- | --- |
| 36 `support` paths, including7s0 | One local native `store verify --no-contents --sigs-needed 1` on exactly these paths, without recursion, with the already recorded public key explicitly selected. This verifies local signed metadata, not disk contents. No ultimate/local-build fallback or new CA exception. |
| 76 `signatureGaps` paths other than gap5 | For every path, preserve exact local/public path, NAR hash/size and references equality, and measure its physical local NAR against the already authenticated final86 public expected hash. The retained successful243-path public verification and exact signed tuples supply the signing authority; the new local measurement supplies the missing byte binding. Public-store success alone or local JSON hash equality is insufficient. |
| Exactly gap5 | Require physical NAR equality to the fixed ORIGINAL hash above, with its saved106618992-byte/references[] record. Preserve original provenance,5lx and original module signatures. Do not use the rebuilt public hash/signature for these different bytes. |

In addition, whole7s0 physical NAR must equal
09dc17f9f9a0094090591f58408ca243214b98b83bc8bb8db78279d3cb5000a2, as already
required. Its captured module d179, manifest f0b0, strict comparison and38 CRC
checks remain accepted only at their actual inputs. The76-path physical proof
authenticates local bytes against signed expected content without importing
signatures; their local signature arrays stay empty. This is an explicit
replacement evidence contract. It does not satisfy the native77-path signature
predicate, which remains failed. All113 are accounted for; no filename exclusion,
unrelated-path claim or blanket local-build exemption is used. Physical
integrity of the remaining35 signed paths is not newly measured, consistent
with the existing no-contents trust gate. Accepted ordinary runner/holder/guest
construction and rooted outputs retain their existing provenance scope; this
does not claim every runtime byte is a public-cache rebuild.

**One finite possible continuation, not execution authority.** If root accepts
that distinction, use I4's existing bounded capture driver and ordinary
`nix hash path --type sha256 --base16 <exact-path>` interface already present
in prepare.py. No serializer, signature verifier or new framework is needed.
The exact physical set is the77 gaps plus7s0:78 paths,446308088 declared NAR
bytes (including264307552 for the76 matching dependencies). These are saved
sizes, not a measured runtime forecast. Read each path once, compare immediately
with its specified authority, and stop on the first failure. Retain the prior
180s aggregate work bound plus15s join reserve; signature child<=30s, each hash
child<=120s and remaining work budget, stdout<=4MiB/stderr<=8MiB per call.
Use the established explicit local-daemon/offline/no-substitution controls;
the signature check has no public-store/substituter fallback and uses only the
previously admitted key. Freeze full argv/path/expected-hash sets before launch.
This changes check purpose, not host trust configuration. Allowed effects are
local reads and private0700/0600 evidence only; no signature import, acquisition,
repair/rebuild, roots, protected-path replacement or other store mutation.
Any missing path, changed tuple/input, hash/signature failure, cap, timeout or
uncertain effect stops without retry. A new complete metadata/graph/composition
campaign is unnecessary. The completed c8e414b0 postguard remains historical;
root owns any later sequencing guard after its released source window.

If all proposed proofs pass, root may accept static preparation specifically
for immutable86 ORIGINAL-BOOT, retaining the native recursive failure and
metadata stop as failures. Original-kernel signature enforcement and actual
manager load/convergence/health/reverse remain the separately allocated VM
gates. Neither source31c nor production readiness inherits this evidence.
If root requires every local reference to carry the rebuilt public tuple and
signature, this trial is blocked by that incompatible requirement; the safe
option is to keep it parked with all protected inputs/roots intact. More
diagnostics or another key retry cannot reconcile the two known NAR hashes.
D made only saved-evidence/source reads and this design amendment; no native
action or peer execution was assigned. Disposition complete; capacity free.

**Tonight: one frozen86 normal ORIGINAL-BOOT run; conditional31c applicability.**
Root accepted deliverybb2e/receiptc817:36 local signature checks,78 physical
NAR matches, exact113 partition,79 child exits0/all joined. D8850's distinct
static gate is complete for86; the earlier two failed predicates remain failed.
Release this useful86 trial independently of I1's current31c capture retrieval.
No source-label change, preparation/graph/provider/NAR repeat or product work
is needed merely to run the already prepared trial.

Exact launch authority is `original48-final86cbb-preflight/fresh-source-continuation/bootstrap-planning/preparation-proposal-complete.json`
f9a0b44027a68528883c6ff40503b207e54cf48c3d631e0256f6f5da83a6931f,
normalLaterLauncher, with realized-output status superseded by accepted preparation:

```text
/nix/store/n1j8kri0sd64jn45rq7fc8mvwpxvxnxc-test-runner/bin/test-runner test --prebuild --jobs 1 --fresh --state-dir /tmp/os-test-runner-original48-86cbb-20261209-i4-next upgrade/livepatch-6.12.48-from-9e13be53e3da
```

Use the frozen physical86 checkout as cwd and TEST_RUNNER_REPO_ROOT, declared
environment902 and the proposal's literal NIX_PATH, genuine86 plan/capture,
original-boot.json bacf57c1 and exact48.1 AMD NFS operation-safety row. Keep
VPSADMINOS_CONFIG and both generic-only qualification variables unset. Leave
TEST_RUNNER_SOURCE_INFO unset externally; the packaged wrapper supplies actual
dn578/x86_64-linux, distinct from framework1dm. Retain1job/4cores, empty
builders, noIFD/fallbackfalse and only previously admitted sources/ordinary
builds. Fresh external state must be absent and I4-owned. Preserve the clean
physical86/source0g3 boundary and independent source/derivation/output/original
roots; normal RepositorySource recapture and invocation-root cleanup still run.
No expected-source override or prepared-config injection replaces them.

**Current eligibility and whole-command ownership.** The same evidence directory
contains existing `eligibility.py`, `resource-facts.rb`, eligibility-commands.json
and eligibility-result.json. Reuse its bounded read-only operations in fresh
launch evidence, without overwriting/rerunning the once-only old destination:
actual AMD vendor, usable CPUs, current-user KVM device/access/API version12
(no CREATE_VM probe), ordinary ResourcePool fit for the saved two-machine
6CPU/10240MiB RAM/10240MiB shm request, and external-state free space. Retain
60s total/10s children/1MiB output; no host/process inventory or invented disk
threshold. The old8192MiB preparation sample is not a VM eligibility rule.
Ordinary Prebuild owns its preparation-memory policy; cli/command.rb refreshes
ResourcePool before Executor and the normal scheduler owns runtime capacity.
Old resource numbers are not a current reservation. An unavailable prerequisite
stops before the CLI, without substituting a vendor or changing the test.

I4 owns ONE normal invocation through a fresh watcher under existing monitoring
rules:3600s for the WHOLE packaged command, including source recapture, exact
selection and residual Prebuild/manifest validation, plus at most60s termination/
join reserve. TestScriptList.matching uses by_path/testsMetaOne for this literal
singleton; no full inventory is requested. There is no preparation-only pause
or timer reset. Keep all existing operation deadlines and attempts=1. On first
input/identity/build/assertion failure or deadline, preserve first output and
stop; no automatic retry/recovery. On deadline/prohibited build, send TERM once
to the exact owned launch process group; allow45s for normal unwinding, then
KILL only proven still-owned group/children and use the remaining15s to reap the
direct CLI and reconcile recorded child/group termination. TestState.fork and
Machine's QEMU/virtiofsd spawns inherit this group; no parent-only signal.
TestEvaluator#do_run ensure calls kill/finalize/cleanup; Machine.kill uses TERM,
up to60s wait, then KILL+join through its sole QemuReaper. Its exit callback
also cleans consoles/shells and TERM+waits virtiofsd. Executor.wait2 reaps the
evaluator. Thus normal cleanup can exceed the outer reserve; escalation is a
failed/interrupted run, never proof of guest quiescence. Prebuild.with_cancellation
traps TERM/HUP; NixCli.run! forwards that signal to its separate Nix group and
waits. A joined CLI alone proves neither descendant joins nor daemon-build
cancellation. Record any unproved ownership/drain/join or daemon effect as a
gap; do not broaden signals or claim clean teardown. Retain persistent roots
and state, with no broad kill/root sweep. A complete success requires normal result
and joined effects, including unchanged original boot/module authority,
manager convergence, load/exercise/health/NFS/reverse/unload/native return.

**What a passing86 run can establish for31c.** The reviewed final tree differs
only at generic.nix's path-preserving kernel-config import. Test/oracle/manager/
runtime source, pins and configuration semantics are unchanged, and accepted
native comparisons retain kernel/config/ZFS/compiler/tool/target/producer/full
manifest identities. Therefore a passing86 run is reusable evidence of the
same original-kernel/.48.1 module and unchanged manager/test behavior, subject
to I1 binding the genuine current31c capture to full31c/run/attempt/plan/lock and
the SAME configured48 target6847, set6.12.48.1, producerp7r1/7s0, complete
manifestf0b0/digests, module SHA d1798959 and producer NAR09dc, with unchanged
strict member/import/vermagic/signature/source/compiler evidence and the same
AMD NFS row. Retain the current capture's own successful strict/public provenance;
do not rename86 capture or demand identical wrapper JSON containing different
run/source revision fields. I1's existing capture package owns that comparison.

Whole-source paths/revisions, CI recipe-source roots, system version strings,
manager package/store paths and complete userspace/descriptor graphs may differ;
they are not proved equal by kernel identity. The actual command, source0g3,
boot/candidate/client systems and result stay86-scoped. This is scoped behavioral
reuse, not a31c VM pass, ordinary48 qualification/count closure, current backuper
state proof or production-load approval. Missing current capture would keep31c
applicability pending without blocking86 execution. A changed artifact/manifest/
target or runtime dependency blocks that reuse and identifies the affected
context for root; source-label differences alone do not request a rebuild.
The capture condition is now satisfied by root-accepted
`qualification-31c-48257295060-checkpoint/verified-packet.json`
3f62c420741df8d47bcc49e3a28604f449dbb82780d66f297d2c51ea39f0ab67,
read as saved evidence: genuine31c/run48257295060/attempt1/lock4531f3f1,
plan03c0495c/captured22b7f42/verificationf1a4ed28, same nine producer/module/
manifest/strict/requisite/NAR proofs and recorded/local/public243 records as86.
Its48.1 member retains p7r1/7s0, module d179, manifest f0b0,113 requisites and
NAR09dc; the same AMD NFS row is present. This closes artifact continuity for
the scoped reuse above, not runtime. Actual affectedPlan.selectedSets=0,
workloadMatrix.include=[] and ordinaryCoverage.decisions=[] leave ordinary48
runtime coverage unrun. Do not feed this31c capture into the released86 trial.
Root owns the tonight deployment decision and any production allocation.
D performed source/saved-evidence reads and this brief only; complete/parked.

**First normal86 VM failure: missing switched-in test network, before load.**
Receipte052b309 and I4 deliverya3d01b60 preserve CLI1/580.340405s, example
483.51s, with no outer deadline/signal/cap/unexpected build. Named state/log
privacy was checked0700/0600 before reads; saved-run-evidence9f02f9fb retains
the14 raw log locators/hashes. No guest/host/store observation was made by D.

In the same-run `nfs_client-shell.log`, shell0 executes
`nfsd-sequence-operation prepare` at10:08:15–10:08:45 CET,30.12s, status124,
empty output. The owning unchanged helper
`os/livepatches/batches/6.12.48/1/qualification/helpers/nfsd-sequence-reply-preflight.nix:94`
first runs `timeout 30 mount -t nfs -o vers=4.1,proto=tcp
192.168.10.12:/ /mnt/nfsd-sequence-main`. This is the failed deadline boundary:
the later150s seed-readiness operation was not entered and the210s Ruby channel
deadline did not expire. No readiness phase/checksum was emitted. NFSD8 threads,
grace90 and the recovery-tracking warning do not independently establish a
timeout cause or kernel incompatibility.

The saved `machine-failure-diagnostics.log` address/link/route sections show
server eth1 DOWN, no192.168.10.12 address and no192.168.10.0/24 route. The
corresponding client sections show eth1 UP,192.168.10.11/24 and its connected
route. These are post-failure/pre-teardown snapshots, not packet traces.
Source supplies the concrete setup defect: helper390–393 declares server
address/link setup in networking.custom; the original48 fixture applies
adapter.modules only to candidateSystem, while original48-boot.nix builds the
old safe OS without that setup. network-interfaces.nix266–299 executes custom
in the networking oneShot service with onChange="ignore". The switch's
Services.restart/reload predicates respect that policy; its saved output does
not restart networking. Adding a QEMU socket NIC does not configure its guest
address. The absent necessary mount endpoint is therefore a source-supported
fixture defect, not evidence that .48.1 or original kernel NFS is incompatible.
Other failures after correcting this defect remain possible and untested.

**Completed versus unrun.** Candidate `switch-to-configuration test` passed
0/46.68s before prepare. Original boot image/config/notes and pre/post-switch
bootId/module-tree checks, current-system304rm08, captured guest module d179 and
manifest/inspection/closure hash checks, strict closure fields, configured-not-
loaded manager inventory, NFSD service check and native121 client assertions
preceded the failed mount. Preserve those bounded successes. Workload start/
native progress, `live-patches load 1`, kernel module admission, forward
convergence/health/NFS exercise, reversal/unload and final native-return marker
were unrun. Static trust is not guest loader acceptance. I4's guest/reaper/
virtiofs shutdown logs support normal teardown; the eight main-thread process
rows alone are not a complete runtime descendant inventory.

**Smallest owning correction for root's later allocation.** Keep the ordinary
NFS oracle and all30/150/210s and load/reverse deadlines unchanged. In the
private original48 upgrade fixture, after the successful normal candidate
switch and preserved-boot assertions, explicitly apply only its declared test
socket-network setup before invoking the unchanged oracle. Reuse the selected
candidate's networking.custom text through existing rubyJson/machine.succeeds,
with shell error checking and a10s bound; verify the expected server eth1
address/link before prepare. The composed text must be the adapter's two
declared ip commands, not a second topology or a whole networking-service
restart. This keeps the original boot wrapper/kernel intact and avoids
changing production networking's intentional onChange policy. No interactive
guest repair, protocol fallback, assertion removal or manual module-load path.

One affected source/render check should bind that setup and ordering, unchanged
original/profile/producer/manifest identities and the actual selected script;
cap its real fixture context at120s. The changed script/descriptor must receive
normal Prebuild validation; the old batch identity is not silently reused.
After the owning source/review/preparation requirements, a separately released
normal singleton run retains the existing3600s whole-CLI and bounded-join
contract and full unchanged oracle. Its new purpose is to establish NFS
preparation on the configured original-boot link and then actual load/exercise/
reversal, not repeat the same failed mount with a larger timer. No new inventory,
provider, certificate or producer-NAR campaign is warranted for this fixture
setup correction; reuse exact unaffected physical evidence at its scope.

The ordinary `kernel/livepatch-fix` target imports adapter.modules before boot
(source67–73); its networking startup therefore exercises a different lifecycle.
Genuine31 packet3f62 proves the same artifact/AMD oracle inputs, not this
original-boot transition. Prior ordinary NFS success cannot fill the missing
original runtime result. The failed run stays failed; no load/readiness or
backuper deployment claim follows. Root owns any implementation/review/changed
run release; I4 retains execution/findings ownership. D's diagnosis is
sufficient, complete and parked, with no execution assigned.

**B17 returned gap / checked B18 continuation: held runner is reusable;541 failed.**
Candidate541e2e125cbfbd7d62216863aa480f3ac3c65f3b/treebacead156b5874fa415a34784eeb0c8bfcae44e6
is31 plus nine original48 fixture lines. Its clean physical checkout is
`vpsadminos-original48-network-B17-541e2e1-20261209` under this session's
worktrees. Saved `original48-network-B17-31c-20261209/admitted/context/`
source-infoa55b62b6 binds nx3b6bs0mcq8jvbqcr1cv7z19wrhhnvb/full541/dirtyfalse;
native render0/43.012791s is retained. But context-result29778790 records
actual Ruby parse1/0.044298s: actual-upgrade.rb14def67e69–72 places the comma
and timeout argument after rubyJson's heredoc terminator; stderr7198935e rejects
the comma. Neither the optional-field reader correction nor all other saved
checks makes this script executable. Keep both original refusals. Then-canonical31,
frozen86 outputs and failed86 runtime remain separate; no VM release for541.

Smallest correction is a separate `ORIGINAL_NFS_NETWORK = ${rubyJson ...}`
constant beside ORIGINAL_BOOT/ORIGINAL_NFS_ORACLE, using exactly
candidateSystem.config.networking.custom, then
`machine.succeeds("set -e\n#{ORIGINAL_NFS_NETWORK}", timeout: 10)`.
This reuses the established standalone heredoc pattern; two ip commands,
placement, address/link assertions, oracle and timers remain unchanged.
I4 completed that correction under cbd6c243/a3f10232 at
`88e4dab5422fbe1748733637c5a86a03f0b661b3`, tree
`65c34a3d8cf8c6f591cef1031fcbcba718a18b60`. Saved
`original48-network-B17-31c-20261209/admitted/v18/context/receipt.json`
b05f06dfd9df30c67a9830494087147072f348d839de74b3aea6d3aea884a628
records ONE full render0/38.120657s, aggregate resolution/identity/render
39.260364s and actual Ruby0/.038715s/SyntaxOK, all children/pipes joined.
Authentic source-info.json bf97e6bf875a19184729c98ab018ceaf52d49d674f5ef407979c612d02f0a201
binds `/nix/store/gcwm5mdcjiavv0ybwql1s58xyyl1rd3v-source`, full88,
short88e4dab, dirtyfalse; raw flake rev remains null. Actual Ruby SHA is
4c65b44e1d9252272ffb5e0b151de016d85cc72a77a6ff371fd3c11e6fce6643.
The physical checkout remains named
`vpsadminos-original48-network-B17-541e2e1-20261209`;541 in that directory
name is historical, not its head. Root accepted these checks and affected
review068f59b5 at exact88/tree65: four HIGH lanes, no findings, coherent
seven-owner history and actual rendered Ruby checked. No further review is
pending for this unchanged candidate. I4's final saved v18/delivery.json561269a1,
effects.json938e392c and post-CAS.jsond7462199 record cf019594's single literal
expected31-to88 CAS/readback: canonical attached88, signed detached88, all other
named controls passing, effects joined and unknownEffects=false. The source/
index/history window was released at2026-12-09T10:23:20.429278Z.
HEAD-mode-restoration.json3a4f8864 retains the byte-preserving0600 restoration;
common FETCH_HEAD remains the sole explicit observational exception, with no
cause/actor claim or rewrite of prior gaps. These named saved records were
privacy/hash-checked; no current Git/source/root probe was made by D. Root owns
delivery acceptance and the separate normal CLI/VM release. Failed541 evidence
remains failed; no publication or VM occurred in this B18 package.

**Settled normal route after that gate.** Keep the held executable
`/nix/store/n1j8kri0sd64jn45rq7fc8mvwpxvxnxc-test-runner/bin/test-runner`.
The only changes since86 are the generic import and private fixture; runner,
OsVm, packaged helpers and dependencies are unchanged. CLI::Command supplies
TEST_RUNNER_REPO_ROOT to RepositorySource; resolve-repository-source.nix roots
that repository, and evaluate-tests.nix loads its flake/tests. Thus the held
runner can launch the corrected checkout without rebuilding the runner merely
for its SHA. Use the same command as D8953 with fresh external state
`/tmp/os-test-runner-original48-b17-20261209-i4-next`, unchanged literal singleton,
and cwd/TEST_RUNNER_REPO_ROOT set to the accepted final clean physical checkout:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-05-kernel-build-toolchains/vpsadminos-original48-network-B17-541e2e1-20261209`.
The exact command remains:

```text
/nix/store/n1j8kri0sd64jn45rq7fc8mvwpxvxnxc-test-runner/bin/test-runner test --prebuild --jobs 1 --fresh --state-dir /tmp/os-test-runner-original48-b17-20261209-i4-next upgrade/livepatch-6.12.48-from-9e13be53e3da
```

Bind actual88/gcwm, never failed541/nx3, at ordinary recapture.

Freeze declared902, actual wrapperdn578/x86_64-linux separate framework1dm,
historical NIX_PATH=s03cqh, originalBootbacf57c1 and exact48 AMD operation-safety
row. Replace the old86 input paths with the actual
`qualification-31c-48257295060-checkpoint/{plan-artifact/plan.json,capture-artifact/capture.json}`
03c0495c/d22b7f42, verified by f1a4ed28/packet3f62c420. That is genuine31
qualification input to a differently attributed corrected fixture, not a
future-head capture. Keep configuration/testConfigPath null, ambient overrides
and generic-only flags cleared, and external TEST_RUNNER_SOURCE_INFO unset.
Normal RepositorySource must recapture/measure the accepted final clean source;
no fabricated sourceInfo or prepared-config injection. Accepted88 render
preserves original5lx,48 kernel/config/producerp7r1/7s0, module d179 and full
manifestf0b0, topology/timers and byte-exact oracle code outside the four
authenticated86-to31 provenance changes. Its standalone constant contains
exactly the two declared ip commands; the10s setup/address/link assertions
remain after switch/preserved-boot checks and before the unchanged oracle.

**Preparation is part of the one invocation.** Normal holder construction and
Prebuild instantiate/root/realize the changed singleton manifest/test JSON and
its required guest closures, then validate full coverage via load_manifest and
TestConfig before Executor. Accepted88's measured JSON derivation is
`/nix/store/cqy4v3f3fqf6xl25m97579n0gylqb07r-os-test-upgrade-livepatch-6.12.48-from-9e13be53e3da.json.drv`;
its output path, holder/batch drv/out and singleton id remain unmeasured.
Normal Prebuild/VM remain unrun. Record actual normal selection and bind its
path/args to the unchanged original profile; compare the realized script and
descriptor to the accepted corrected render. Do not reuse oldagk9/8gf/dap9 as
new identities or infer persistence from drvPath strings. Source-versioned
server/old-wrapper/client/toplevel/initrd/squashfs outputs may need ordinary
realization; reuse exact existing dependencies and the source-supported ordinary
artifact classifications, not a claim that whole86/31/candidate graphs agree.
Only normal holder symlink/text/manifest and the previously admitted ordinary
userspace/system/initrd/module-pruning/squashfs construction are eligible;
an unexpected or unclassified build/input, especially kernel/toolchain/producer
compilation, stops. Retain1job/4cores/noIFD/emptybuilders/fallbackfalse and normal
trusted substitution; no repair/replacement of any protected valid output.

Build-guard clarification for the corrected88 trial: old149 admits its exact
unchanged recipes. Saved b05/full-entrypoint binds six changed direct ordinary
recipes: cqy4 test JSON, n3k58/qc9gl/v8brl system toplevels and2cpsh/zgrr
squashfs (use full paths from that saved native context). Do not admit the
whole context: it also contains linux8amz, whose compilation is prohibited.
The normal source-holder and batch are separately allowed existing constructors,
bound to the actual helper/arguments/source and singleton; attribute their
new identities from the owning operation, never from a matching basename.
NixCli's normal batch instantiation emits its identity before realization.
An indirect changed path outside these bindings needs retained builder/input/
source evidence for its ordinary class and expected input delta. A planned or
building log line alone supplies identity, not classification. No wildcard
for text/system/initrd/module-pruning names or blanket descendant exemption is
intended. If the observer cannot establish the owned constructor, retain the
first exact path/line/phase and stop with the existing joins; return that
specific gap to root. This clarification adds no graph/render/display/query,
prewarming, helper redesign or peer execution authority.

Any source resolution in this later allocation must explicitly remain within
the unchanged complete flake.lock4531f3f1 graph, selected48/121 declarations,
historical d2ed/hashh1BW and9e13/hash02klmk1i from the prior recovery brief, and
exact registered revision2abbe/its immutable lock only if actually demanded.
Bind the full saved pins/hashes in launch inputs. This is finite source authority,
not transport isolation; no floating revisions, lock update, proactive unused
fetch, alternate source or original snapshot reconstruction. Missing/outside-
scope demand is a first gap. No extra graph/provider/NAR/certificate campaign
is needed solely to change source SHA; any concrete new dependency is returned.

Reuse D8953's once-only current eligibility operations<=60s and10s children,
ordinary ResourcePool/Prebuild policy, then ONE<=3600s WHOLE packaged CLI with
normal source/manifest roots, no prep pause/timer reset, and exact-owned
TERM45s/KILL15s termination/join accounting. Preserve old persistent roots and
fresh private state/evidence. All load/exercise/forward/reverse/unload/native-
return assertions remain mandatory. Artifact trust/NAR/module evidence is
reused only at exact unchanged bytes; new source/userspace/version identities
and runtime result belong to the actually checked corrected head. Ordinary
captured290/manual48 coverage remains independent. This sufficient conditional
route has no remaining source/Ruby/review gap at88; I4's transition completion
is now recorded. Root's delivery acceptance and separate trial release remain;
this brief grants neither. D complete/parked, capacity free; no execution or
further queue assigned.

**Corrected88 returned preparation gap: complete31-set binding and effects.**
This supersedes only the incomplete old149+six build-guard coverage above.
Private no-follow reads verified `original48-b18-normal-88-20261209-i4/receipt.json`
9487d51ec3a73c1254e2704554ad3760763611fe06d533d6eb9572a2dd45c53e and
launch-plan2dc73e30. Saved normal build.log76e0e88ae39fed392967cbbcde5c5f8ee1ad405727f5a940e0a5931708da7d9c
is `/tmp/os-test-runner-original48-b17-20261209-i4-next/prebuild-20261209-3039901-75rl97/build.log`.
Actual88/gcwm/dirtyfalse and singleton2942/path/arguments passed; actual normal
holder9amlkifm5pwpcmy4ddybc0fhfrjwz83m and batchrvbamdpdxk1g16fswf1zj1xrhszfkr1w
were observed under their owning helpers. The CLI stopped1/66.826684s at the
proposed fvlb version recipe, before manifest/JSON acceptance or any runtime.
The failed receipt stays failed. The watcher's natural-language runtime-marker
false summary is preserved; only the native CLI/prebuild channel and actual
test result can establish runtime. No VM/load assertion ran.

**Cancellation boundary.** Saved realizer PID3048256/startTicks341549152,
group3048256/session3039901 ran `nix-store --realise <rvbam.drv> --add-root
/run/user/1000/os-test-runner-prebuilds-1000/3039901-0fdcbf0e9a78d617.root
--indirect --max-jobs 1`. It is among the recorded identities subsequently ended.
`prebuild.rb:170` traps TERM/HUP; `nix_cli.rb:117–140` forwards the signal to
the separately spawned Nix group, waits for that child, logs the interruption
and closes the log. Saved `error: interrupted by the user` and signal15 lines,
CLI/pipes/known-child joins and no KILL support normal client unwinding. They
do not record a realizer numeric wait status, daemon request/worker identity,
daemon terminal result or build drain. Absence of a guest-building line proves
neither no daemon work nor quiescence. Keep unknownEffects=true. The already
passed own-physical88 postguard16d31595 released that source window; it supplies
no fresh shared-state or daemon certification.

Do not repeat known-client PID checks as a daemon check. The smallest meaningful
additional readback is one existing daemon/service record correlated to client
3048256 and rvbam during10:50:29.643696–10:51:36.471761Z, with terminal request
cancellation/completion and its owned build-drain evidence. Root may allocate
one read of that existing operation log, once its exact locator/correlation is
supplied:<=30s,<=1MiB output,+15s join, no service/config/signal/store mutation.
Disconnect alone or an absent worker alone is insufficient. No such daemon
locator/completion record or supported public per-request drain command is
established by retained evidence; the actual host daemon log sink/unit and
client-to-worker correlation are missing. Guest-source logging defaults do not
identify that host route, so no guessed journal/runit pathname is prescribed.
If unavailable, retain this precise uncertainty and hold realization/CLI
continuation for root disposition. Independent read-only recipe metadata can
still be inspected while effects stay fenced. Do not invent a global process/
store/root sweep, lock experiment or daemon restart.

**Complete proposed set.** All31 entries are accounted for together: five exact
old149 recipes (3k9mns check-sshd-config, fmsbi3 builder.pl, cgshz2 original
module aggregate, q4w88 stage2, wg45z6 wrapper-path check), six saved direct88
recipes, the normal rvbam batch, and the19 indirect recipes below. All10
proposed fetch paths are exact members of guest-graph24e19ae8's accepted100;
this is historical scope reuse, not current availability or physical trust.
The nineteen unresolved paths, in saved native order, are `/nix/store/` plus:

```text
fvlbqx6q475lggzghjvlrj0w4agzp4ch-vpsadminos-version.drv
npzha5ksnwis6cjd5myc07yzx9ig54rq-os-version.drv
7n5k32cz55ahd0iiari5fn7ci4g13di6-system-path.drv
qip2yi1jj03pmg7yqlbrgzazfcbffpai-local-cmds.drv
bk2ppcpjs7xfnplqk68il5f5z9vkn1w5-stage-2-init.sh.drv
dal0hqxc7yfmp6dlfsggikf7gkzq8bka-system-crontab.drv
9z5zxi8z27nrk1hdbjvlb05j5f43qwpk-crontabs.drv
griplqk1plym5c96sjsmlqrq1b6c7k9y-etc-vpsadminos-security-evidence.json.drv
rabdhbxsfvydsz3h6ybm9nb9rqflp5av-etc-os-release.drv
yhc7ifcf5m83gcgm1wjil0d6nhzrw69a-etc.drv
zyssgzvq2hvzkhp5l6hh6ai33k1fwwsy-closure-info.drv
g0516wj0ka3lzmx5sisw341fnvmhv6q4-system-path.drv
j9a8l53dfxs4ypjqqkylxx5mz4f2y69v-system-crontab.drv
6rg7y6jlipm7d591z8hdz8xmcfg6njj7-crontabs.drv
r1rgm8fywd1wh7n2aqhqad3c9bs56c7l-etc-vpsadminos-security-evidence.json.drv
dj5xq2lr8kr0gsa92mczbbbb6xkb0nla-etc.drv
zvxyry7jc5g5ll4bg552d2hrzibc6xh8-local-cmds.drv
q9ww2a8lfb8hz592f6kinwvjwzmxd0j8-stage-2-init.sh.drv
mssrv74ar2j6pg2qg4yhaap5h3smcbas-closure-info.drv
```

Full absolute paths, LF-separated with final LF, SHA256
0f42c9022af43243412a346dffeb917ca6a1e0149a23a1c2646ad970ec43dd0c.
`os/modules/tools/tools.nix:17–38,69–81,113–117` owns the version tool through
makeProg/pkgs.replaceVarsWith of vpsadminos-version.sh, with shell/version/
revision/codeName/JSON replacements; os-version is its runCommand symlink alias.
The retained vf9p predecessor's native builder performs substitute/chmod and
placeholder checking, with86 version/revision literals. Source88 requires the
corresponding88 literals; misc/version.nix also embeds version/source facts in
os-release, security evidence and post-boot text. This explains the ordinary
source-version dependency propagation. It does not by itself bind fvlb's exact
serialized recipe or classify all nineteen from their names.

The retained source-role comparisons for that one display are:

| Exact unresolved prefixes | Owning source or retained native operation to bind |
| --- | --- |
| fvlb / npzh | tools.nix makeProg/replaceVarsWith and makeAlias/runCommand above; script substitution/check and symlink, expected88 version literals. |
| 7n5k / g051 | os/modules/config/system-path.nix:176 buildEnv, inherited package/path assembly and expected changed version-package input. |
| qip2 / zvxy; bk2p / q9ww | os/modules/system/boot/stage-2.nix:12 writeText local-cmds and stage2 substitution; retain command/template bodies except expected version/path substitutions. |
| dal0 / j9a8; 9z5z / 6rg7 | os/modules/services/scheduling/cron.nix:13,107 writeText system-crontab and runCommand crontabs; text generation then touch/cat concatenation of allFiles. |
| grip / r1rg; rabd | misc/version.nix environment.etc text for security-evidence/os-release, with source88/version and unchanged kernel facts. |
| yhc7 / dj5x; zyss / mssr | Retained7a330055 records/2b6ed599 native etc-tree-assembly and closure-metadata operations; compare the exact builder/inputs and changed tree/root paths, without assuming these output names establish a class. |

These are expected constructor/input bindings, not a declaration that unseen
new recipe bytes already matched. Metadata classification is safely independent
of unfinished daemon drain. Root may propose ONE nonrecursive existing
`nix derivation show --offline --store daemon --option substitute false
--option fallback false <the19 literal .drv paths>`;<=30s,+15s join,
stdout<=4MiB/stderr<=1MiB, private0700/0600 first output. No eval/instantiate,
source/cache acquisition, realization, roots, --recursive or dependency sweep.
Require exact19 returned keys and complete builder/args/effective env/inputs/
outputs. Match retained ordinary constructors and their inputs to admitted
source88, wrapperdn578/framework1dm, selected snapshot/kernel/producer and the
expected version/source and transitive path substitutions. Classify the whole
set once: version/alias, path/cron/etc assemblies, local/stage scripts, evidence
and release text, closure metadata. New unexplained input/builder/body,
kernel/toolchain/producer compilation, missing object, cap or timeout is the
first gap; do not recover it or query a larger graph. Reuse the five old and
six direct proofs and normal batch binding; no second full render/provider/
NAR/certificate campaign. A successful metadata display is not a build pass.

**Conditional continuation, root-owned.** Once effects are disposed and all19
are accepted, correct the existing private literal guard to old149 union six
direct88 union accepted19 union actual holder9aml/batchrvbam (176 distinct
recipes); retain provenance per addition. This prevents a one-basename-at-a-time
retry cycle without a class/context/descendant wildcard. Keep source/selection/
helper/manifest/script gates, exact protected original bytes and prohibition on
kernel/toolchain/producer builds. Watcher prose cannot satisfy the runtime gate.
This is verification preparation and private guard/reduction correction, with
no product change or repeat affected review. Root must separately admit any
new ONE normal CLI invocation with fresh external state, ordinary recapture/
Prebuild and unchanged whole3600s, eligibility60s, TERM45/KILL15 joins and all
load/exercise/forward/reverse/unload/native-return assertions. No same-run resume,
prewarm, timer reset or automatic rerun. D performed saved/source reads and this
brief only; complete/parked, capacity free. I4 retains findings/effects ownership.

**2ce27b15 recovery: rooted metadata first; same-request convergence separately.**
Accepted saved result9eeeeabc/receipt6e395f69 returned no recipe JSON because
6rg7-crontabs.drv was invalid. None of19 is classified; no cause or absence of
the other18 follows. The previous unrooted-display proposal is superseded.
Journalbf0de862 binds only the accepted connection from3048256 to main454009,
nix-daemon.service and `/system.slice/nix-daemon.service`; historical
unknownEffects remains true. Original failures, false runtime summary and
the released own-source postguard remain unchanged.

**A: one reconstruction/retention/classification batch, independently releasable.**
Use S=`/nix/store/gcwm5mdcjiavv0ybwql1s58xyyl1rd3v-source`,
P=`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-05-kernel-build-toolchains/vpsadminos-original48-network-B17-541e2e1-20261209`,
H=`/nix/store/p8sww9swwac73lqmfknk84njrsncjq6l-test-runner/nix`, and new owned
G=`/home/aither/workspace/ai/vpsfree.cz/work/2026-12-05-kernel-build-toolchains/gcroots/original48-b18-recovery-20261209`.
G's two names must be absent and outside normal invocation-root registries.
Preserve all old86/source/original roots; do not rebuild the held runnern1j8.
Use the actual H helpers (hashes888a58c8/9348cff8), not private expressions:

```text
nix-instantiate --add-root <G>/holder-derivation --indirect
  <H>/resolve-repository-source.nix --arg repoRoot <P>
  --arg nixpkgsPath /nix/store/dn5789bmvg4331j8dx0brcgbd9yjrif0-1dmnilpl6grwwi8yq449npcpylqpf0jr-source
  --argstr nixSystem x86_64-linux

nix-instantiate --add-root <G>/batch-derivation --indirect
  <H>/evaluate-tests.nix --arg repoRoot <S>
  --argstr system x86_64-linux --argstr mode testBatch
  --argstr selectedTestsJson <exact saved normal-selection.json bytes>
```

Append noIFD/noSub/empty-builders/max-jobs0/fallbackfalse options exactly as
D8580's ordinary instantiation boundary. Reuse launch-plan2dc73/run-trial
a2c19060's declared902 environment, clears and literal source grant; batch
TEST_RUNNER_SOURCE_INFO is authentic saved bf97e6bf/actual9487 full88/dirtyfalse,
not an invented identity. Keep actualdn578 separate framework1dm, historical
NIX_PATH, null configuration, genuine31 plan03c0495c/captured22b7f42/
verificationf1a4ed28, originalBootbacf and actual2942/path/testArgs/templateArgs.
The unchanged full lock4531 graph, selected48/121, historicald2ed/9e13 and
registered2abbe only if demanded retain their literal revisions/hashes from
source-scope3d7bf73b and launch-plan.sourceScopeLiteralBindings. No floating,
lock update, alternate source or protected-source reconstruction is admitted.

Require holder root -> exact9amlkifm5pwpcmy4ddybc0fhfrjwz83m .drv and batch
root -> exactrvbamdpdxk1g16fswf1zj1xrhszfkr1w .drv; preserve full basenames from
receipt9487. The holder's source context must retain S; batch must retain cqy4
and actual singleton2942. Rooted .drv references retain their input/recipe
closure: the holder protects S, and the same rooted rvbam retains its19 input
recipes. Verify only these owned root links/registrations, then ONE nonrecursive
display using the already accepted offline/daemon/noSub/fallbackfalse command.
Its exact finite operands are the previous19 plus known9aml/rvbam/cqy4 (22 total);
the three additions supply root/source/output identity fields, not another
graph or repeat classification campaign. Require all22 metadata records and
complete19 builder/input/source-role comparisons above. Do not retry an
unrooted/missing display or acquire substitutes to conceal a missing object.

I4 confirms new holder, batch and JSON OUTPUT paths/bytes were never separately
recorded. Record their first output fields from those exact three .drv records;
do not demand an unavailable historical output oracle or reuse oldi19/kd829/x27.
Root links and recipe identities are exact existing expectations; output fields
are new metadata bindings, with realization/manifest/script equality still
unrun. Keep both persistent derivation roots until preparation/trial/acceptance
and any root-declared recovery consumer finish. They do not root realized
outputs by default. Later ordinary CLI source/manifest output roots protect
outputs through their live consumers; any separately retained output roots use
distinct G names and are created only after authorized normal realization and
actual output binding, never by pointing a root at an unproved output now.

This batch writes only ordinary source/derivation registration and owned roots;
it performs no package realization/VM and cannot repair protected valid inputs.
It is safe independently of old drain: there are no output builds to overlap,
noIFD/jobs0/empty-builders/noSub prohibit them, and ordinary Nix serializes its
store metadata. Under a4e074cf, the evaluation guard is two serial singleton
contexts with the bounds below; no separate native memory sample or eligibility
command is allocated. This is not a measured-headroom claim or a substitute
for B's fresh capacity gate. An actual resource failure remains a first gap.
Bound each of two contexts120s+15s join,1MiBstdout/8MiBstderr; owned root/identity
readbacks<=60s total/30s each under a4e074cf; display30s+15s join,
4MiBstdout/1MiBstderr. First source,
identity, missing-object, unknown recipe, cap or timeout stops with created
roots/first evidence retained. No full render/Ruby/review/provider/NAR repeat.
Next observable milestone: both expected roots durable, all22 records present,
all19 comparisons accepted and first three output-path bindings recorded.

**A saved22 disposition: all nineteen recipe classifications complete.**
Private no-follow reads bind rooted-recovery/metadata22.stdout
6f42111ed2a60ec242737e26b04929f2df6ddb717da2a53e477c8adecd180c86,
receipta6f3984c and plan18e797cb under
`original48-b18-normal-88-20261209-i4`. Exact22 keys and native schema4 retain
the complete records, including top-level structuredAttrs for buildEnv and
closure-info; env alone would omit their operations. This result supersedes
the earlier pending19 classification, not the failed unrooted display.

All18 comparable complete records match retained native2b6ed599 counterparts
after only the explicit86-to-88 version/revision, corresponding output/recipe
references and genuine31 qualification-copy substitutions. Input output
selectors, dynamicOutputs, source sets, builder/args/system, ancillary attrs
and structured operations have no unexplained difference. The remaining
npzha alias matches tools.nix makeAlias directly: mkdir and one symlink to the
measured fvlb output, with only the unchanged bash/stdenv and fvlb input edges.
Its ordinary runCommand envelope also matches the retained constructor.
The exact19 list above remains authoritative; unique prefixes below identify
its complete partition, not wildcard admission:

| Exact members | Source role and accepted difference |
| --- | --- |
| fvlb; npzha | Version template substitution to full88/26.05.git.88e4dab; its os-version symlink alias. No compilation. |
| 7n5k; g051 | Candidate48 and stable121 buildEnv respectively; only version/alias chosen outputs change. All other packages, postBuild and collision/output controls remain exact. |
| qip2, bk2p; zvxy, q9ww | Candidate48 and stable121 local-cmds/stage2 pairs. Only OS version text and corresponding path/local-cmds substitutions change; the121 comparison uses oldxv3c/xx693, preserving each kernel identity. |
| dal0, 9z5z; j9a8, 6rg7 | Corresponding system-crontab text and touch/cat aggregation. Only each system-path and system-crontab output changes; server9z5z compares with oldwandv, client6rg7 with oldcj21. |
| gripl; r1rg; rabd | Candidate48 and stable121 security-evidence text plus shared os-release. Only revision/version/BUILD_ID change; kernel/config/source, sysctls and Nixpkgs fields stay exact. |
| yhc7; dj5x | Candidate48 and stable121 etc assemblies. Only those matched text/cron/path references change, plus candidate qualification plan/capture copies. Entry modes, destinations and assembly code remain exact. |
| zyss; mssr | Original-wrapper and stable121 closure metadata, respectively. Only exportReferencesGraph and its corresponding system input change to accepted zr9d/v8br and 2z9i/qc9g; old and current builder environments remain distinct and unchanged. |

This is seven text writers, three template substitutions, two buildEnv,
two crontab concatenations, one alias, two etc assemblies and two closure
metadata recipes. The only changed external source-copy references are
cwln63k7y0bfys4x3vsp15zba3n6ij6r-livepatch-qualification-plan.json and
np0jilp1r8kz8z540zw77d69z0z0bycr-livepatch-qualification-capture.json.
tests/configs/vpsadminos/livepatch.nix:39–46 owns these builtins.path copies
from the frozen plan/capture environment inputs; plan18e797cb and accepted
rendera57043fd bind those roles to genuine31 hashes03c0495c/d22b7f42. This is
source/recipe binding, not a new physical read/hash of the store copies or an88
capture claim. No new kernel, toolchain, producer or acquisition recipe is
admitted. Existing protected original bytes and physical-proof limits remain.

The saved receipt binds both expected persistent9aml/rvbam derivation roots
and first output METADATA: holderjjfqsd5ykm8kvg1cj40v69n23vzgpqqa,
batch81qf82nlrfgciwvhvjw8vkx8s2vfzkyh and JSON0cghh0y0hl7d0wdsxahn3973x53qdbr1
(full names in saved22). Holder source/buildCommand, singleton2942/cqy4 batch
text and cqy4 descriptor/script4c65 are recipe-text gates only. No output
existence, realized bytes, manifest/TestConfig or runtime pass follows.
All nine A native children joined; its currentUnknownEffects=false remains
separate from historicalUnknownEffects=true. Preserve the three automatic
stale notification-root removals recorded by registered-holder.stderr; no
all-roots-unchanged or historical-drain claim is made.

I4's final classification1fdb7586 and data-only guard-union5206ac1e are now
privacy/hash-verified:18 complete-record matches plus the source-defined alias,
and176 exact paths with provenance. They agree with D's whole19 disposition;
I4 also records the two genuine31 source-copy byte comparisons and the retained
alias-template preferLocalBuild refusal. D performed no store-byte read.
No classification gap remains. B still needs root's separate release and its
fresh overlap-capacity/normal runtime gates; this result grants no execution.
D's saved-evidence classification is complete/parked, capacity free.

**B: root-selected administrative continuation, not historical drain proof.**
Installed reference reads of Nix2.34.9 nix-store-realise(1)/nix.conf(5) and
systemd.resource-control(5) distinguish normal realization from repair/check,
separate derivation/output retention, and delegated service subtrees. A complete
service-subtree snapshot could describe current members; root cgroup.procs or
mainPID alone omits delegated children. No retained actual daemon worker/
builder-containment policy establishes that a quiet service snapshot proves
absence of escaped work, internal pending requests or historical completion.
No additional cgroup/journal/process probe is needed for the selected route.

Root explicitly admits possible overlap of ONE residual old local job plus
ONE new local job, each retaining4cores; this is a new bounded capacity
admission, not native execution release or a claim that the old job ended.
After A acceptance, only the reconstructed/classified immutable rvbam graph
and its normal9aml source-holder, heldn1j8 and existing trusted finite inputs
may continue. The old request's captured argv also targets exactlyrvbam.
Ordinary Nix path locking/valid-output semantics provide convergence of shared
immutable outputs; they do not prove old-request drain. Use normal daemon
realization through the existing CLI, never external locks, repair/check,
fallback, source replacement or an unrelated request as a diagnostic. Exact
same recipes and classified writes are the safety invariant; a differing
identity, unexplained builder or protected-output replacement breaks it and
stops. Keep historical unknownEffects and the monitor record unresolved; a
new successful operation has its own joined/result evidence only.

Before a later root-released CLI, take one fresh<=60s eligibility batch with
<=10s children using the existing resource-facts.rb/ResourcePool operations.
Let U be fresh pool.prebuild_memory_sample, P the unchanged effective
prebuild-memory-per-job-mib (default8192), E=Prebuild::EVALUATION_MEMORY_MIB2048.
Require known U, floor(U/P)>=2 and U>=P+E: default U>=16384MiB AFTER the existing
reserve. This applies the ordinary per-job estimate to the admitted two jobs;
it adds no private VM reserve or runtime overcommit to preparation. Unknown or
insufficient U is a capacity stop, not permission to alter limits. Reuse the
ordinary AMD/usable-CPU/KVM API/external-space operations and actual descriptor
ResourcePool fit; the normal CLI refreshes runtime capacity before Executor.
No old capacity sample is a reservation, and no global one-job claim remains.

The NEW request stays max-jobs1/cores4, with the accepted finite176 guard and
fresh external state, normal source recapture/full manifest/TestConfig/script
checks, unchanged physical artifact proofs/protected originals, and all runtime
assertions. ONE whole<=3600s CLI includes preparation and any ordinary lock wait;
retain TERM45/KILL15 joins and first-gap stop, no pause/reset or automatic retry.
This verification-recovery amendment needs no product/history change or repeat
affected review. B native release remains root-owned after A results and fresh
capacity acceptance. D performed saved/source/reference reads and this amendment
only; complete/parked, capacity free; I4 retains execution/effects ownership.

### 2026-12-09 ordinary metadata: preserve the kernel configuration import path

Source-only correction brief following accepted D8201 closed-import evidence;
D8453 and I4's immutable86 preparation remain independent. Baseline is
`28f31fdb8af68ae522c246f1a333f37f33e94b58`; inspected final source is
`86cbb2db09ccc2b95bf9f381c9e921a37c52029e`, tree
`0c5929c5a2bbe7794fd1c563e5e98f2a1dfb71a4`. No native evaluation or product,
index, ref, root, hook or configuration mutation was performed for this brief.

**Established mechanism and limit.** The preserved
`ordinary48-closed-import-D8201-20261209/closed-import.nix` (3b4d0b69), native
receipt7df60917, stderr9846c084 and final2cd1640f show one legacy read-only
evaluation exiting1 in4.090881s. Direct path import's functionArgs completed
before the trace. Interpolation produced the exact09pma0849dhlm1p55ly9704ak708bll5
copy of historical source s03cqh, with a path context; importing that copied
path then failed. This proves the local coercion/import mechanism and matches
the CI basename. It does not reconstruct CI's Nix version, store/cold state or
truncated stack, establish GC/network causation, or pass the real fixture.
Keep all original null, invalid-path and incomplete results unchanged.

**One owning source change.** In `os/packages/linux/generic.nix:198`:

```diff
-      module = import "${buildPackages.path}/nixos/modules/system/boot/kernel_config.nix";
+      module = import (buildPackages.path + "/nixos/modules/system/boot/kernel_config.nix");
```

Keep buildPackages.path as the authority. Its supported native package sets
provide a path; addition retains that path for import without interpolation's
copy/string context. The same pinned kernel_config module, arguments,
lib.evalModules settings and intermediateNixConfig feed the configuration
derivation. No kernel configuration/body, pin, compiler or feature change is
intended. Source inspection predicts identity preservation; it does not prove
native derivation equality.

The necessary caller review covers current `linux/default.nix`, the actual
netns-preinit-fault custom constructor using historical kernelBuild.pkgs, and
the separate historical-9e13 generic. The latter already imports directly from
kernelBuild.nixpkgsSource and stays unchanged. Do not replace current
buildPackages.path with that different authority, alter the historical recipe,
or change other intentional store-context consumers such as packaged runner
exports. C17's actual/canonical native-package comparison, strict target,
member, source, producer and boot gates remain exact. No tryEval, false
sentinel, CI-only exclusion, read-write switch, prewarming or timer workaround.

**History owner and immutable recipes.** The interpolation is present unchanged
in base28f31; it is an independent baseline fix, not a C17 applicability repair.
Current generic.nix is protected by RECIPE_V1 and retained-113's policy, which
also serves120. The normal kernel-entry check rejects changing its blob for a
surviving numbered recipe. An appended fix after A therefore cannot satisfy
the existing immutable-source contract; do not weaken that hook or invent a
new kernel build revision to accommodate an intended identity-neutral import.

Smallest truthful proposed sequence: one independent baseline commit on28f31,
then replay the six current logical owners. Suggested initial subject:
`os/kernel: preserve paths when importing kernel configuration (v1)`.
Its message explains the legacy read-only failure, retained pinned authority
and unchanged configuration intent, with truthful new authorship and no
invented upstream lineage. Establishing the corrected recipe before the
unmerged legacy-to-numbered migration uses the checker's existing migration
rule; later commits keep those protected blobs exact.

Preserve functional patches, full messages, authors/author dates and logical
versions of A12/6256123d, C17/c69fb82d, B16/aa24d2aa, pool F4/423dc775,
generic F4/f8edb87a and R2/86cbb2db on pure replay. New Git objects,
committer/signature data and patch index headers need not match. Any substantive
replay adjustment is a returned deviation and requires its owner's next version;
do not silently describe it as a transplant. There is no commit-count target.
The future owner first preserves an exact dated86 backup and uses an isolated
worktree/window. Final source must differ from tree0c5929 only by this import
line, unless a separately accepted deviation is recorded. Preserve I4's86
checkout, source0g3, preparation outputs and roots throughout.

**Finite affected checks, after allocation.** Use declared tools and existing
fixtures/projections; no new harness or full inventory to rediscover coercion.
Freeze old accepted output/input bindings before comparison. Missing oracle
fields are a precise gap, not permission to reevaluate the old broken import
or warm09p. Run checks once and retain completed results independently:

1. Cheap acceptance: literal one-line diff, Nix format/parse, ordinary hooks
   and existing recipe-entry/source-protection tests. Check migration from28f31
   and every later protected-source boundary. No repeat of the closed
   functionArgs experiment is needed; it already supplies the failing mechanism.
2. Core identities: the existing `tools/test-kernel-builds.nix { nixpkgsSource =
   <same held framework input>; }` projections `checks`, `historicalChecks`,
   `retained113Checks` and `retained120Checks`. Compare every registered version's
   plain/integrated kernel and config, builtin ZFS and external ZFS drvPaths
   with the accepted baseline. Historical48's richer config-request hash,
   drv/out/dev/source/compiler/tool identities must also remain exact. One
   120s work cap plus15s join reserve; no build/import-from-derivation.
3. Consumers: use the existing consumer fixture and retained actual exported
   producer projections, separately for48,113 and120, each at most120s+15s.
   Preserve actual target IDs, kernel/config/tool/kpatch identities and producer
   drv/out plus manifest/input/producer digests;113 includes all seven releases
   and their lineage/member bindings. The consumer fixture alone reports its
   first producer, so it cannot substitute for the retained all-seven exported
   producer projection. Compare actual factory outputs, not copied expected
   strings. Reuse unchanged strict negative/predicate assertions at their exact
   inputs; do not rerun unrelated manager/runtime suites. For these identity
   comparisons the established modern offline interface is valid, explicitly
   distinct from the legacy regression. Stop if a needed pinned input is absent.
4. Real legacy regression: one ordinary `evaluate-tests.nix` testsMetaOne call
   for registered `kernel/netns-preinit-fault`, with path-valued corrected
   repoRoot, x86_64-linux, exact regression testConfig/configuration and genuine
   final86 plan/capture/set6.12.48.1. Use legacy `nix-instantiate --eval --strict
   --json --show-trace` and the normal source-info policy. Require complete
   ordinary metadata and the existing excluded/configuration-bypassed result;
   no direct-test fallback or replacement constructor. This forces the actual
   fault-versus-canonical path decision. Pair it with the unchanged actual
   canonical target/producer identity checks above; bypass alone proves no
   eligible machine's acceptance. Keep the120s work/15s join cap justified by
   retained focused42.553s/partition107.792s evidence, not a completion promise.

Identity projections use at most2MiB stdout/8MiB stderr each; legacy keeps
1MiB/8MiB. Four identity projections plus one legacy call give at most600s
native work and75s total join reserves, with first-failure stopping rather than
an automatic continuation through failures. Use the existing watcher/visible
parent protocol and private0700/0600 first-launch records. Any mismatch,
timeout, output cap, missing oracle/input or unexpected acquisition/build
ends the batch for disposition. No timer increase or automatic retry.

**Legacy prerequisite remains explicit.** The real testsMetaOne call has never
run under the earlier no-acquisition allocation. The closed diagnostic is not
its substitute. The retained legacy help has no established offline route,
and noIFD/noSub/emptybuilders/jobs0 do not prohibit source fetchers. The smallest
changed authority for root to assess is ordinary trusted pinned-source
acquisition by that exact evaluator context: the frozen root flake.lock graph,
declared kernel environments (including d2ed9964), and exact registered
historical/upgrade source revisions and their locks needed for discovery
(including the already identified2abbe3cc source). Bind their literal source
declarations before launch; no floating revisions, lock updates, package
substitution, build or repair. This is a finite source-authority grant, not a
claim of a transport allowlist or byte cap the legacy tool cannot enforce.
Unexpected source demand returns a gap. If root does not authorize that changed
scope, keep the full legacy regression blocked; do not repeat the transport
policy search, invent flags, change strictness or substitute modern evaluation.

**Reuse and delivery.** Equality of kernel/config/producer recipes is the
acceptance gate, not a conclusion already reached. `kernelBuild.recipeSources`
retains the current generic source in CI roots, so its changed bytes can
legitimately change those roots even when kernel and producer identities match.
Whole-source paths/revisions, system version strings and descriptors containing
them may also change. Do not assert whole-graph equality or transfer I4's86
preparation to the corrected source. Its original evidence remains valid for86.
The genuine86 capture may be consumed for the scoped local checks above; it
must never be renamed or advertised as capture for the rewritten head.

After implementation, commit with ordinary hooks and independently review the
affected source, derivation comparisons and complete reconstructed history
before long checks. Root owns consolidated publication and final-head CI
selection. Complete ordinary metadata/unique inventory/selection/count closure
and required runtime qualification remain outstanding delivery gates; the
focused regression does not close44 or turn the truncated CI failure into a
fully attributed runner incident. Select later exact-head checks from that
remaining risk, without an automatic blind full campaign. No product overview
change is needed for this internal import correction; its rationale belongs in
the commit and this session record. This brief schedules no execution. D parks.

**Returned48 comparison-input disposition.** Source-check handoff3387efee and
stopped-comparison analysiscf5a81f2 for private tree1489e090/patch6c8a795c were
checked against the saved native JSON and pre-launch oracle bindingsf4633260.
The legacy fixture and eight-version core results stand at their reported
scope. Actual48 JSON92e1c5e contains95 frozen comparisons:91 match, and exactly
four fixture manifest/producer expectations came from the stale retirement-era
consumer oracle. The later48 factory oracles were frozen before launch:
external9a57c1ae and integrated3f06402e, from historical48-imports-C15-B13.
For each mode, map fixture.manifest to that oracle's complete manifest and
fixture.producer to its actualServiceProducer.drv. All four saved values match;
the actual rich factory's corresponding fields also match those same oracles.
All95 comparisons therefore close with that narrowly corrected oracle mapping,
without another native evaluation or dropping a manifest/digest/identity field.
The integrated full manifest also equals the genuine86 captured manifestf0b0d4a9;
its producer remainsp7r1/7s0 and targetconfigured-6-12-48-6847b258af51.
The older oracle lacks seven accepted SunRPC imports and consequently has older
digests/module names/producer paths. Preserve the original expected file and
failed wrapper result; record this as subsequent saved-evidence disposition,
not a rewritten original PASS. No remaining48 identity-contract gap was found.

Ancillary scope491c40d5 is sufficient: retain old recordedTargetIds,
runtimeManager and runtimeConfig in evidence without asserting raw equality to
historical aggregate projections. More precisely, the current consumer fixture
filters recordedTargetIds to its selected kernel's compatibility catalog; it is
not a substitute for the strict configured target/member checks. Keep complete
kernel/config/ZFS/source/compiler/tool identities, target and producer drv/out,
full manifests/digests/lineage, and the actual113 all-seven/export/member
assertions and120 canonical-member assertions mandatory. Existing113 fixture
assertions bind canonical target IDs, accepted module membership and monitor
acceptedBoots; the membership counts alone are insufficient. Excluding raw
historical manager serialization is not permission to change these contracts.

Historical48 recipeSource is specifically exact
`/nix/store/sfclwrbcr9b419fys7cvdi5xnl89l7n0-9e13be53e3dafd8dfa8ff251919b432bbd04608e.tar.gz`:
the whole historicalChecks equality includes it and passed. Only current
recipeSources/CI roots and whole-current-source/version paths have the previously
stated potential change; that exception does not cover this historical source.
For the scoped native identity batch, only previously unrun actual113(all7)
and actual120 remain. Root owns their continuation; no cheap/core/legacy/48
repeat is required. History hooks, review, final-context inventory/count and
delivery gates remain separate. This disposition performs no native or product
action and leaves I4's preparation untouched; D parks.

### 2026-12-09 final88 ordinary failure: independent artifact retrieval boundary

Source/saved-evidence disposition c07562ad only; retained architect0 identity,
Astra/xhigh/design/workspace_write verified unchanged. Private no-follow reads
of `qualification-manual88-receipts-20261209/terminal-failure-boundary/` bind
terminal-jobs32fcc151, job-log receipt785d6c61, BlobNotFound bodyb56f49b9 and
stderr6c5ec582. Exact workflow418457006/run48285827705/attempt1/full88 has sole
failed ordinary job148267757240. Its last returned step data says count-close
step9 SUCCESS, run-tests step10 in_progress/null, upload step11 pending/null;
there is no failed step or terminal command. This is not a timeout, runner-loss,
kernel-failure or completed numeric ordinary-results proof. Preserve the job
failure and HTTP404. Accepted capture5c6fe518 and all9 semantic receipts7face1d3/
6d034f39 retain their separate successful scopes.

**An independent upload route exists; publication is unobserved.** Immutable88
source `/nix/store/gcwm5mdcjiavv0ybwql1s58xyyl1rd3v-source` owns
`.github/workflows/livepatch.yml:766–825`. Ordinary stdout is piped with pipefail
to the isolated state's test.log. Upload uses
`always() && steps.prepare-tests.outcome == 'success' && steps.run-tests.outcome != 'skipped'`,
so test failure need not prevent upload; this condition cannot ensure that a
pending step actually ran. The genuine workload matrix has setId6.12.48.1,
giving the exact artifact name **os-test-logs-48285827705-1-6.12.48.1**,
retention30 days. It contains state `**/*.log`/`**/*.txt` (aggregate/per-test/
prebuild logs and test-result.txt when emitted), plan.json, capture.json,
ordinary-coverage.json, the compatibility registry, evaluated/final inventory,
counts, eligible/selected paths, shell pattern/hash and selection-comparison.
It does not upload every state JSON or capture-verification.json. The owning
`.github/actions/upload-test-logs/action.yml` calls upload-artifact@v7 with
those paths directly: archive-root is unset, so its optional nested tar route
does not apply. Evaluate/summarise steps produce outputs/step summaries, not
another diagnostic artifact. Retention-aware cleanup source supplies no proof
that unpublished remote files survive, and no known remote scratch locator.

**Smallest root-releasable I1 package: one inventory, at most one artifact.**
Reuse the accepted exact run/attempt/head/job binding. One complete paginated
`GET repos/vpsfreecz/vpsadminos/actions/runs/48285827705/artifacts?per_page=100`
must reconcile total/pages/unique IDs. Select exactly the name above; require
nonexpiry, exact run/full88/feature binding, numeric artifact ID, declared size
and authenticated SHA256 digest. The listing supplies this first ID/digest;
do not require an unavailable job-log upload receipt, guess an ID, accept a
different attempt/set, or refresh jobs/logs. If uniquely present, make ONE
authenticated raw archive GET at `repos/vpsfreecz/vpsadminos/actions/artifacts/<id>/zip`,
verify its exact listed digest/size, then use the existing strict ZIP-reader
guards from checkpoint3/retrieve-validate.py. Adapt only its fixed capture-name/
selection inputs to this one ordinary artifact; no new retrieval framework.
This is a proposal, not D execution or an I1 allocation.

Keep the existing whole180s+15s joins/request30s bounds, inventory<=16MiB,
archive<=128MiB, <=1024 regular ZIP members and <=1GiB declared/actual decoded.
Validate paths/types/no links/no encryption/no duplicates/containment/CRC and
exclusive private0700/0600 writes before reading members. Do not execute
archive content or open an unexpected nested archive. Retain the supplied
plan/capture and ordinary count/selection files, aggregate test.log, and only
the first owning failed test's test-result.txt/test-runner.log identified by
that aggregate (or its explicitly named failed-prebuild log). Keep selection
bounded to64MiB, each selected log<=16MiB; cap/ambiguity is a returned gap.
Bind embedded plan/capture bytes to accepted hashes4e53f092/4b2a9e87 and full88;
read existing numeric evidence without reevaluating tests. Executor source
prints failed test paths/state directories and unexpected-script summaries;
use those observed references, not guesses or all-guest-log expansion. An
incomplete aggregate without an owning failure remains incomplete evidence.

If the exact artifact is absent, expired, ambiguous, unauthenticated or lacks
the owning failure, stop once with that precise result. A complete inventory
can establish availability at that snapshot, not why the job failed or why
upload/log storage is missing. No second inventory, same-endpoint retry,
run-log-archive fallback, runner access, CI control or rerun is included; no
retained attempt-archive helper is established here. The missing fact remains
the ordinary runner's actual failing command/assertion or terminal diagnostic.
Root owns any further recovery authority. I4's independent B reconciliation,
historical daemon uncertainty and backuper deployment/rollback gates are
unchanged. D complete/parked, capacity free; no API/native test/host action.

### 2026-12-09 ordinary48 provider quota: bounded recovery and continuation

**Disposition: infrastructure capacity admission is missing; ordinary coverage
is still failed/unproved.** Provider packet
`ordinary48-provider-diagnostic-88-20261209/final-receipt.json` (2b31f7c8),
provider-evidence244daa7f and effects-accountingb69b88c4 bind the sole annotation
to job/check148267757240, run48285827705/attempt1, exact88, suite130528567169,
Actions app15368. It reports `System.IO.IOException: Disk quota exceeded` while
writing `/var/lib/github-runner/runner/_diag/Worker_20261209-114227-utc.log`,
including diagnostic flush/disposal failures. This establishes that provider
failure, not the exhausted quota dimension, current filesystem state, product
assertion, complete ordinary result or surviving process state. Preserve the
failed attempt, log404, absent ordinary artifact and accepted nine semantic
receipts at their separate scopes. No product/source correction follows.

**Exact operator route exists; current quota ownership is not established.**
Private terminal-jobs32fcc151 names runner10916/group3 as
`gh-runner3.int.vpsadminos.org`. The prior private
`qualification-e696-48057179054/original-producer-nix.receipt.json`
(8bccd607) records successful root SSH there on 2026-12-08, exit0/2.026s;
`original-target-inputs.receipt.json` (aeab7b15) records the same `sh -s` route.
The earlier confctl cc40679 `machine_control.rb` account contract and D6336
retain the OpenSSH executable and options. A separately allocated observation
may use that existing route:

```text
/nix/store/0dm1lgbfbv3hx6qpsjfflnkhjnj1ha5i-openssh-10.6p2/bin/ssh
  -T -l root -o BatchMode=yes -o StrictHostKeyChecking=yes
  -o UpdateHostKeys=no -o ConnectTimeout=10 -o ConnectionAttempts=1
  gh-runner3.int.vpsadminos.org sh -s
```

This is retained access evidence, not a current login or repair release. No
configuration-source tuple, owning service unit/effective UID, mount/dataset,
host/container mapping or quota policy for this path is established by these
records. Do not select a configuration repository from its name alone or assume
that the root SSH account is the runner writer. D requested only an already-held
locator clarification from I1; no new peer execution was assigned.

**Smallest current observation, proposed only.** One read-only visit, whole60s
including connect, individual command10s, local join15s, total stdout/stderr
128KiB in a private0700/0600 packet. Use existing tools; no installation or
remote scratch file. With `diag=/var/lib/github-runner/runner/_diag` and the
literal worker path above, inspect component types/owners with
`namei -l -- "$worker"` and exact-file/directory metadata with
`stat -c '%F mode=%a uid=%u gid=%g dev=%d inode=%i size=%s %n' -- "$diag" "$worker"`.
Record absence without searching for another log. An unexpected symlink or
route mismatch stops path-dependent checks. For the existing exact directory,
use `findmnt -rn -T "$diag" -o TARGET,SOURCE,FSTYPE`, `df -P -B1 -- "$diag"`
and `df -Pi -- "$diag"`. These inspect one filesystem, not all mounts/data.
No diagnostic content, directory listing, recursive size scan, store/root or
process inventory is needed. A tool/auth/host-key/cap failure stops once.

The resulting UID/GID are file ownership, not sufficient writer credentials.
Capacity admission additionally needs the operator's exact existing service or
container definition binding the writer UID/GID and any project/dataset quota
to this mount. Only after that binding, obtain one quota-policy-specific read
of its applicable byte/object limits, usage and grace state, including a parent
dataset/container limit if that is the controlling policy. The exact quota
command/administrative endpoint is a returned input until the filesystem and
owner are known; no guessed unit, `quota -a`, global ZFS/XFS report or host hop.
If the limit is enforced outside the runner namespace, the owning infrastructure
administrator must supply that exact mapping/readback. Free bytes/inodes alone,
the word EDQUOT or a root-user check cannot clear this gate. No write probe is
included. Require an explicit owner capacity decision for the intended run,
not an invented free-space threshold or a claim that one snapshot guarantees
future demand. This is the first observable milestone, separate from repair.

**Repair boundary.** No disposable directory or adjustable quota is identified
by the annotation. Any repair therefore needs a separate exact owner/window,
measured limiting policy and finite target before release. Preserve the failed
worker diagnostic and unpublished test evidence. Ordinary storage policy
(`docs/operations/workspace-storage-retention.md`, Active build and test data)
requires ownership, retired consumers and confirmed non-use before deletion;
it does not authorize collection here. Do not use Nix GC, broad cleanup, manual
runner builds, service/daemon restart, quota mutation or protected-root removal.
Original kernel/module/capture roots and all seven historical runner outputs
retain explicit-user-release protection; normal cache-profile expiration is
not permission to release their source roots. Preserve other jobs/sessions,
current main48283747557, I4's packet/roots and historical daemon uncertainty.
If a currently limiting quota cannot be cleared within those boundaries, return
the exact owner/capacity decision, without retrying CI to find a different host.

**Smallest unchanged public continuation: rerun the selected workflow in full.**
Immutable88 `/nix/store/gcwm5mdcjiavv0ybwql1s58xyyl1rd3v-source` owns
`.github/workflows/livepatch-qualification.yml:50–73` and
`livepatch.yml:191–193,254,430–433,504–509,621–626,796,890–912`.
The public input is `kernel_versions`; there is no ordinary-only/reuse-capture
input. Plan/capture downloads and all qualification/result artifact names use
the current `github.run_attempt`. GitHub's official rerun contract retains
successful ancestors' outputs when rerunning failed/specific jobs and reruns
their dependents; it does not rerun their ancestors. Thus `--failed` or the
ordinary job alone would request new-attempt plan/capture artifacts without
creating them. Reusing an old numeric output does not create those artifacts.
Do not rename/reupload attempt1 artifacts or bypass their provenance checks.

After root admits capacity and separately releases CI, the sufficient command
is `gh run rerun 48285827705 --repo vpsfreecz/vpsadminos` (no `--failed`, `--job`
or debug flag). GitHub retains the original event SHA/ref and selected manual
input6.12.48. This repeats discover/capture, the nine selected qualification
rows, ordinary48 and result closure because the unchanged workflow requires
them; accepted attempt1 semantics remain reusable evidence, not new receipts.
There is no supported smaller ordinary-only path in this source. An alternative
new dispatch is `gh workflow run livepatch-qualification.yml --repo
vpsfreecz/vpsadminos --ref 2026-12-05-kernel-build-toolchains-pinned-nixpkgs
-f kernel_versions=6.12.48`, only with separately verified exact88 ref binding;
choose one route, never both. Full rerun avoids that mutable-ref selection.
Official contracts read for this brief:
<https://cli.github.com/manual/gh_run_rerun> and
<https://docs.github.com/en/actions/managing-workflow-runs-and-deployments/managing-workflow-runs/re-running-workflows-and-jobs>.

Freeze the returned actual run/attempt/full88/ref/input identity; do not assume
attempt2 without the response. Require authentic new-attempt plan/capture/
verification and ordinary inventory/count/selection/runtime evidence under their
own names/IDs/digests. Preserve expected48 producer7s0/p7r1, target6847,
moduleSHA d1798959 and input762526; any changed identity is a precise new gap,
not authority for input repair. Keep ordinary Prebuild/ResourcePool, captured
stack assertions and all workflow gates/timers (ordinary job360min, step350min).
No manual runner build or source/selector/gate change substitutes for this route.

Before submission, root must reconcile the exact feature's existing workflow
activity: outer concurrency group `livepatch-qualification-${github.ref}` has
`cancel-in-progress:true`. Do not cancel a useful same-ref run by accident or
touch main CI. The `self-hosted` selector does not pin ordinary48 to runner3;
capacity admission must cover actual scheduler eligibility, using the existing
runner/operator route rather than guessing that a new run avoids this quota.
The normal prepare-test-state helper isolates repository/run/attempt paths and
refuses conflicting test processes; it neither proves old teardown nor permits
manual signals/cleanup. Any such refusal is a first gap. Observe one
released run through the existing monitor, preserve the first new failure and
its owning logs/artifact, and return it without automatic retry. Main CI,
user-owned backuper configuration/loading and merge readiness remain separate.
D performed source/saved reads and this amendment only; no host/CI/store action.

**Local runner declaration amendment (source intent; activation still missing).**
The bounded exact-FQDN/path lookup in existing project-map configuration sources
finds an explicit declaration in `vpsfreecz/vpsadminos-org-configuration`, local
canonical `repos/vpsadminos-org-configuration.git`, immutable revision
`c1d70e170ec10a5e53f46163f1dec2cbeaaecd5d`. That tree has no AGENTS.md; workspace
procedures apply. The other candidate, `vpsfree-cz-configuration` at
`86e19685313270d88e4db30038c056ce4b807abd`, had its AGENTS read first and supplied
no exact host/path/IP match in the bounded non-secret source lookup. No other
session, credential/private-key content, network or host state was read.

In the owning c1 tree, `cluster/cluster.nix` registers
`cluster/org.vpsadminos/int.gh-runner3/module.nix`; that module declares selector
`org.vpsadminos/int.gh-runner3`, NixOS, host `gh-runner3.int.vpsadminos.org`,
primary address `172.16.4.25`, and channels `nixos-stable`/`os-staging`.
Its adjacent `config.nix:15` explicitly sets the same Actions runner name and
imports `configs/gh-runner.nix`, `profiles/ct.nix`, `environments/base.nix`.
These establish the repository/selector from source, not a hostname inference.

`configs/gh-runner.nix:74` enables `services.github-runners.runner`, sets its
group to `vpsAdminOS runners`, and explicitly sets service user/group to
`github-runner` (:89–90). Its system account declaration (:124–138) assigns no
numeric UID/GID; `subUidRanges` start100000/count65536 is a subordinate mapping,
not the writer's UID. It declares `/run/github-runner/runner` for job coordination
and a private `/ci` bind from `/var/cache/github-runner-test-state`. This does
not identify the filesystem behind the distinct `/var/lib/.../_diag` path.
The declared runner uses `--once`, `KillMode=control-group` and a30s stop limit;
these are configuration intent, not evidence of this failed job's teardown.
Its conditional GC service/timer is not a repair allocation or proof it ran.

`profiles/ct.nix` imports the selected vpsAdminOS `containerStable` configuration.
No parent host, container ID, outer dataset, byte/object quota or quota-owner
interface is declared in these inspected site files or the exact-host/IP lookup.
`flake.nix` maps the two channels to root inputs; following the actual root
edges in `flake.lock` selects nixpkgs_3 revision
`2ced669bc364aaadc953d5891c0d3edb6f521a00` and vpsadminos_2 revision
`a54f3d6722243d122bca65e2b69a0408392860ec`. This is not a built/activated generation
binding. The site source does not explicitly name the generated runner unit or
its default StateDirectory; those module defaults were not acquired/evaluated.

Once I1 returns the allocated mount facts, the smallest additional account/
activation readback to propose is `getent passwd github-runner`,
`getent group github-runner` and `readlink -e /run/current-system` on this exact
runner, plus the installed owning runner unit's User/Group/WorkingDirectory/
StateDirectory/FragmentPath and applicable bind mapping. The literal unit must
come from the bound selected module or installed definition, not an all-unit
survey or a guessed name. The account/generation locators alone do not prove
that c1 is active or that the worker used those credentials. Require the existing
configuration owner's activation record tying that generation to its source,
or return the precise mismatch/absence. If I1 identifies an outer container
filesystem, its parent/dataset/quota mapping remains an infrastructure-owner
input; no host hop or quota command is inferred from this declaration. No
remote read is allocated by this amendment. D stops at this source/activation
boundary; all test evidence, failures and protected-data obligations stand.

**Returned ZFS observation: owner input is the next dependency.** Root accepted
runner3 packet `retrieval-wrapper-receipt.json` fb5baa5b and `ssh.stdout`
a5d4e312: 13:17:30–31Z, five successful reads, no symlinks, exact directory and
worker UID995/GID993 (`github-runner`), `/` from `tank/ct/29654[/private]`, ZFS,
207753969664B available and405769688 free inodes. No repetition is needed.
The observed mount supplies a dataset/subdirectory candidate, not an
authenticated vpsAdmin container29654 or its parent. Free filesystem capacity
does not exclude user/group/project byte/object limits or an ancestor quota.

The existing local client source supplies an ordinary API contract but no ready
authenticated ownership route: `vpsfree-client`121f4e4a5709f8ea8f46c1ba732a522378b09039,
`lib/vpsfree/cli.rb`, defaults to `https://api.vpsfree.cz`; configuration86e196
`cluster/cz.vpsfree/machines/aitherdev/config.nix:439` includes that package.
Neither proves installed credentials, this runner's API tenancy or parent.
No credential file was read. Lead's retained-locator answer likewise supplies
no configured profile or authenticated parent mapping. At vpsAdmin source
b4ef8535a629ee8c9cd753afecdb05e0895d0eea, `api/lib/vpsadmin/api/resources/vps.rb`
defines exact Show with hostname/node/dataset/pool/user_namespace_map, and
`ip_address.rb:81–140` defines exact addr+vps filters. VPS Show alone does not
bind the address. Do not query a guessed profile, treat the dataset suffix as
the VPS ID, enumerate VPSes, or hop to a node derived from an unverified label.

**Concrete question for the user/infrastructure owner:** identify the existing
administrative storage/parent endpoint and ordinary read-only access route for
`gh-runner3.int.vpsadminos.org` / `172.16.4.25`, confirming its actual container,
pool/rootfs and `tank/ct/29654` association; alternatively name the already
authorized vpsAdmin profile that manages this exact runner. No password/token
is requested. An authenticated exact-machine association must precede any host
hop. This missing input, not another CI log or configuration evaluation, is the
current stop. A profile supplied later permits a separately bounded identity
lookup; partial hostname/container/address evidence cannot authorize the hop.

**Conditional quota read, after that owner binding only.** Use one existing
administrator endpoint for the confirmed filesystem. Whole60s,10s per command,
15s joins,128KiB output; first missing/unsupported/ambiguous field stops, with no
installation or fallback. The supported nonrecursive ZFS property operation is:

```text
zfs get -Hp -o name,property,value,source \
  quota,refquota,used,available,referenced,mountpoint \
  tank/ct/29654 tank/ct tank
```

This names only the observed dataset and its two ancestors. For per-identity
limits, the owner must bind the inode's quota-namespace UID/GID and project ID.
Do not pass guest995/993 as host IDs without that mapping, or add the source's
subUID100000 by assumption. vpsAdminOS88's `osctld/lib/osctld/container.rb:125–151`
distinguishes native versus ZFS UID/GID mapping; `osctl` source exposes exact
container `map_mode,dataset,rootfs,user` and a named user's `idmap ls`. Their
current values, if needed, concern only the authenticated container/user.
No deployment-grade source/generation or active runner-unit proof is necessary
to interpret this inode's quotas. Use the actual storage namespace, not a
guessed parent username or a fleet-wide user map.

On the confirmed rootfs, `zfs project -d <exact-diag> <exact-worker>` reads only
those two project IDs/inheritance flags; do not use its set/clear/recursive
options. Then one `zfs get -Hp -o name,property,value,source` on the single
`tank/ct/29654` reads explicit `userused@U,userquota@U,userobjused@U,userobjquota@U`,
the corresponding `group*` properties at G, and `project*` at the observed P
(both IDs only if directory/file differ). U/G/P are measured bound identities,
not literals or name-based guesses. Source reference is existing OpenZFS
f53469bdcd88043b2bfe9a07ac80447f98b8e1e4 `man/man8/zfs-set.8`
(zfs-get alias), `zfs-project.8`, and `man/man7/zfsprops.7`: dataset quota also
constrains descendants; refquota and per-user/group/project byte/object quotas
are distinct. Unsupported/hidden properties are an unresolved limit, not zero.

The actionable result is either a specific currently limiting quota returned
to its owner for a separately authorized finite remedy, or an owner capacity
admission for ONE unchanged selected workflow with these current controlling
limits accounted for. No historical EDQUOT reconstruction is required to make
that decision; no clean snapshot rewrites the failed attempt. No GC, quota
change, restart, repair, root removal, write probe or rerun is allocated here.
All original/seven historical outputs, I4 data, main CI and accepted/failed
test scopes remain preserved. D performed local source reads and records only,
returns this exact administrative-input boundary, and parks with no next queue.

### 2026-12-09 attempt2 Intel busy-transition failure: exact artifact boundary

Private0700/0600 no-follow reads bind
`manual88-attempt2-status-20261209/snapshot.json` bd869a7160a6a969032862b11f2ba6f3cbaed9bb04b5bd418371bd44f329766a
and its45834B `first-owning-failed-job-log.stdout`
468036bec37bbc07b5d76263cc8e2a097d28a50cdf4f2928010f429d398b8589.
Run48285827705/attempt2/workflow418457006/full88 has ten job successes, failed
Intel busy-transition148352236431 and closure148376190022, and ordinary148352236099
still running at the15:16:50–52Z snapshot. Eight qualification job successes
are not eight semantically accepted archives. Attempt1's accepted nine receipts,
main88 SUCCESS and original-kernel B PASS remain distinct; none waives this
new qualification failure. No ordinary count, completion or ETA follows.

**Available first boundary, not a causal diagnosis.** The owning log records
the exact selected singleton, successful normal preparation at14:00:17Z,
example failure after63.13s, and test failure after129.45s. It names:
`/ci/os-test-runner-109335108-48285827705-2/profile/os-test-kernel__livepatch-set__6.12.48.1--set-vendor-busy-transition--intel-2308aad8`.
The next error is `test result outcome is not expected_success`, followed by
process1. Immutable88 `tools/livepatch/run-profile.sh:172–181` owns that check;
it precedes semantic validation and result.json/verification.json publication.
It is a consequence of the test failure, not the missing guest assertion.
No failing guest assertion/command, timeout, mutation phase, CPU mismatch or
kernel cause is printed here. The63.13s duration does not identify a60s timeout.

The owning `tests/suite/kernel/livepatch-set.nix:262–340,430–455,489–557` checks
capture/platform/native release, opens the diagnostic channel, then runs workload
start/snapshots, forward load and progress, reverse/unload and progress, cleanup,
and final module/kernel-fault assertions. Source ordering alone establishes none
of those runtime milestones. Its cleanup preserves a primary exception where
one exists; reduction must keep first failure distinct from cleanup fallout.
No fixture change, timer increase or rerun is justified before the owning log.
Closure is also failed; its actual terminal assertion has not been read here.

**An authenticated owning upload is observed; no inventory is needed.** The log
at14:02:26–29Z names exactly
`livepatch-result-6.12.48.1--set-vendor-busy-transition--intel-48285827705-2`,
artifact ID16294240191,14 uploaded files,206962 archive bytes, SHA256
3761e50f89e5c0b0afaa916f968b32db05c5059abf37000cde5ae3bea6a88546.
`.github/workflows/livepatch.yml:532–541` uploads the profile directory directly
under `always() && steps.run.outcome != 'skipped'`, with30-day retention; no nested
archive wrapper. Saved log reports upload success and subsequent state removal.
Remote state recovery is unnecessary for this first evidence boundary.

**Smallest root-releasable retrieval:** adapt the existing exact-one-artifact
reader `qualification-manual88-receipts-20261209/result-artifact-local/download-validate.py`
(SHA696f6b9a5e3af7e104adc57ac51f4a6d66a298e27503b17a95606e5f27b32c0c),
changing only identity/selection/reduction for this failed row. ONE authenticated
`GET repos/vpsfreecz/vpsadminos/actions/artifacts/16294240191` must match exact
name/ID/size/digest/nonexpiry, run48285827705/full88/feature branch and repository
109335108. Attempt2 is bound by owning job log and artifact name; do not require
an invented attempt field from artifact metadata. Then ONE authenticated raw
`GET repos/vpsfreecz/vpsadminos/actions/artifacts/16294240191/zip`; freeze and
match206962B/SHA before opening. No job refresh, run inventory or other artifact.

Keep the existing whole180s+15s joins/request30s, metadata1MiB and stderr1MiB
bounds; archive exactly206962B, <=1024 ZIP entries,14 regular files matching the
upload observation, <=128MiB declared/actual total decoded. Reuse path/type/
encryption/duplicate/containment/exclusive-write/CRC/hash checks and private
0700/0600 outputs. Stream/hash unselected files without interpreting them;
do not execute archive members or open nested archives. Retain only root
`test.log`, `runner.status`, and the literal named test-directory suffix above
with `test-result.txt` and `test-runner.log` (each log<=16MiB, retained total<=32MiB).
The ZIP is rooted at profile, so no remote `/ci` prefix or guessed failure folder.
Missing/ambiguous members or identity/cap failures stop with the precise gap.
Do not require result.json/verification.json that this source failure precedes,
or substitute attempt1 plan/capture/result bytes. The old reader's all-nine
success validator is inapplicable and must not run for this diagnostic package.

Reduce only this row's first exception/assertion and command/status/output,
preceding milestones and separately identified cleanup/diagnostic events.
Record exact log lines and source owner; if that log still lacks a causal fact,
return the concrete missing observation. No all-guest expansion or other-row
raw inspection is released. The next milestone is the actual owning assertion,
then an affected correction/check proposal for root, not automatic retry.
D performed saved/source reads and this record only; I1 retains execution/
evidence ownership and root retains any retrieval/change/check release. D parks.

### 2026-12-09 attempt2 Intel busy-transition: insertion timeout diagnosis

This continues the exact artifact boundary above. Private no-follow reads match
`manual88-attempt2-intel-busy-artifact-20261209/first-failure-reduction.json`
d85974333d07145d3665d8dd8006874db52db8e6b37aa8d4b8988ffefe869a54 and the
84585B selected row `test-runner.log`
6c67bfd590742d754e00c6b57313f212268207632404647fbc0f86d05fc1add0.
Its first exception is line10: the exact7s0 module's `insmod` timed out without
a returned command status/output. Line5's skipped workload cleanup is secondary.

**Phase and deadline.** Immutable88 `tests/suite/kernel/livepatch-set.nix`
:489–511,262–319 reaches insertion only after capture/module-byte checks,
Intel/KVM admission, native release assertion, diagnostic-channel preparation,
workload start, initial snapshot and the pre-insertion baseline. This control
flow establishes those calls returned; it is not a completed semantic receipt.
The six workers are CPU hashing, scheduler yield, fork/exec, self-migration
between two cgroups, loopback TCP and filesystem integrity/fsync
(`livepatch-set/workload.nix:135–205`). Their six positive diagnostic counters
do not establish the later required forward/reverse progress comparisons.

`mutation_succeeds` (:351–422) gives the insertion command60s. Only a successful
return reaches `wait_enabled` (:103–110,319–320), whose separate180s gate requires
enabled1/transition0/replace0. This run never reached that gate, post-load release/
progress checks, reverse disable/unload, final cleanup success, final native/
module absence checks or the kernel-fault assertion. No semantic success marker
or result acceptance follows from preparation or the earlier admission checks.

The independent diagnostic began30.000110s after mutation start and ran1.115596s;
its snapshot status0 belongs to the diagnostic command. It is partial, without
output truncation. Selected module state was enabled1/transition1/replace0,
initstate `coming`, refcnt2/taintOEK. Dmesg reached livepatch transition start;
it did not show transition completion in that sample. Exact loader PID/TID2439
had matching module argv, stable sampled startTicks3773/pgid2431, stateR/wchan0
and an empty kernel stack. Seven sampled task groups, even with patch_state1,
do not identify all tasks or the cause of noncompletion. No CPU/infra/kernel
cause, deadlock, signature rejection or successful insertion is established.

`mutationCompleted` at60.001651s is assigned by the Ruby ensure block on either
return or exception; here it timestamps timeout unwinding. It is not a successful
module-load completion. Actual traceback package `h85l5r0z105cwnvsy40j1hjav4z06a4j-osvm`
has byte-identical `shell.rb`/`machine.rb` to immutable88 (shell SHA830422ce,
machine SHA8f4ebdc9). `osvm/lib/osvm/shell.rb:345–426,530–539` wraps the guest
command with an inner timeout and reserves time for replies; expiry before its
matching protocol result closes the channel and raises UnrecoverableTimeoutError.
This protects later commands from ambiguous reply bytes; it does not prove the
guest loader exited or where it was executing at60s. The fixture therefore
preserves that first exception and skips command-channel cleanup (:282–300).
No timer increase, load retry or product correction follows from this evidence.

**Later saved diagnostic, still no causal stack.** I1's root-released a6fe81e6
single-member reduction returned the exact row's `machine-failure-diagnostics.log`
(292808B, ae22c93375afd47ae6b4ed92252272f76a3f21f54477094c10ede58323d306b8).
D's private no-follow/hash read matches it and
`saved-machine-diagnostics-reduction.json`
a45d3b8c2103d0785eb2692e1cb444c751fea545b8e9cbc657626f8c09e6490f.
Collector date line6 is15:01:58.454217346+01:00. Lines1005/1421 still show the
exact module's PID/TID2439 running, now PPID1; there is no later startTicks
measurement. Lines1442–1443's loader-prioritized wchan/stack probe prints only0,
no frames or explicit read error. It records no per-probe status, so overall
collector0 cannot establish probe success or loader completion. The next D-state
stack section is empty. Dmesg608–612 and messages2438–2442 contain accumulated
enable/transition-start records, with no completion or causal trace. This adds
an instantaneous later loader observation, not continuous progress, a wait-site
identity, successful insertion or teardown/quiescence proof.

**Relevant source boundary.** Reuse the selected held Linux source
5bbd15d9e42bca0ca4a8d102f5ea95cc71803e44 and the already established kpatch
module-init-to-`klp_enable_patch` contract above. `kernel/livepatch/core.c`
:1052–1056 starts the transition, sets enabled and calls
`klp_try_complete_transition`; `kernel/livepatch/transition.c:451–507` tries task
switching and, when tasks remain, schedules delayed work and returns. Pending
transition state alone therefore does not explain an insertion that never
returns. `kernel/module/main.c:2542–2558` sets MODULE_STATE_LIVE after the initcall
returns: the early `coming` sample had not reached that state change. These
source facts narrow the phase, but supply no observed instruction/stack within
the traversal, locking, callback or init path. Neither the payload declarations
nor release-level callback source establishes a defect from these snapshots.
Prior same-row success cannot supply the missing execution location for this run.

**Smallest remaining saved-evidence proposal, root-owned.** No source correction
or changed-run release is justified yet. One other existing member can contain
kernel output after the dmesg sample: the literal same row directory's
`machine-console.log`,5577B,
464e2b08592f03f9f9c11861d967da75c5eb9afc7ec14b6951730155197f6e9b,
CRC32 1406646729. `osvm/lib/osvm/machine.rb:1188–1212,1295–1297` records QEMU
console data independently until EOF/close. This is a reason to inspect the
member, not evidence that it contains a later fault or causal stack.

If root releases this final targeted saved read, reuse I1's existing reader's
local `artifact-archive.stdout` (exact206962B/SHA3761e50f above); no metadata/API
request or download. Recheck frozen ZIP/member identity, unique regular path,
size, CRC and full member SHA using the existing path/type/encryption/private
0700/0600/exclusive-write guards. Decode/retain only this5577B member, with a30s
whole bound and15s joins; preserve all earlier files and receipts. Reduce only
module/loader/transition/fault/stack evidence and its ordering, keeping boot
warnings separate. No other member, guest, job or fallback route is included.
If it has no causal event, return that precise evidence limit: the loader's
execution location/reason for nonreturn is not captured, so root must separately
decide a diagnostic-source/check package before any retry. Empty stacks, a green
rerun, larger timeouts or the current partial state cannot close that gap.

Attempt1 accepted9, main88 SUCCESS, original-kernel B PASS, attempt2 qualification/
closure failures and last-observed active ordinary job remain separately scoped.
D performed saved/immutable-source reads and edited only this diagnosis; no
additional archive member was extracted by D and no execution/change was assigned.
Root owns any further release. D is complete/parked/free.

### 2026-12-09 Intel48 running-loader diagnostic design after final console read

**Decision and evidence.** I1's fb197bda final saved console read is incorporated:
D's private no-follow/hash read matches the5577B member464e2b08592f03f9f9c11861d967da75c5eb9afc7ec14b6951730155197f6e9b.
It has no loader execution site, selected-module/transition record or causal
fault. Boot warnings, the NTP step and later poweroff are distinct observations;
wall-clock adjustment does not alter the monotonic60s command deadline. The
attempt2 failure remains unexplained. No further saved-member campaign is
proposed. The following is one diagnostic-source implementation/check brief,
subject to root release, not a product fix or authority to retry now.

**Mechanism supported by the actual target.** Add ONE SysRq `l` request inside
the existing in-flight guest snapshot, only for
`6.12.48.1--set-vendor-busy-transition--intel` and its still-pending `insmod`.
This asks the disposable guest kernel for online-CPU NMI backtraces. It can show
the interrupted task's PID/comm, instruction pointer and kernel call chain while
that task is running, which the two empty `/proc/.../stack` reads could not show.
It briefly interrupts guest CPUs; it is an active diagnostic request, not a
passive read. It does not force the patch transition or alter the loader/workload.

Accepted capture4b2a9e87/manifestf0b0d4a9 binds target6847 to
`/nix/store/rp3yx18dznz7vmyih4zwx5d9lbxwrdbq-linux-config-6.12.48`.
D's named immutable configuration read hashes
17d9f022289d2d38b1436eb06195bc0f48e5417c429b459165a5dea656b979eb and has
MAGIC_SYSRQ, SMP, X86_LOCAL_APIC, PROC_FS, KALLSYMS, STACKTRACE and UNWINDER_ORC
enabled. Held Linux5bbd `drivers/tty/sysrq.c:252–280,1167–1199` implements `l`
and the root-write proc interface; that interface invokes the handler without
the keyboard sysrq mask check. `arch/x86/include/asm/irq.h:43–48`,
`arch/x86/kernel/apic/hw_nmi.c:33–60` and `lib/nmi_backtrace.c:36–121` bind it to
APIC NMI delivery and interrupted register/stack printing. It requires no perf
tool, debug kernel, watchdog/sysctl enablement or new package. The existing
restrict-proc-sysfs rules do not restrict `/proc/sysrq-trigger`; actual open/
write refusal is still reported, never repaired. The fixture already owns8 vCPUs.

**Small source change and trigger contract.** Extend the existing generic
failure/evidence owner: `tests/suite/kernel/livepatch-set.nix`,
`tests/runner/extensions/vpsadminos_logs.rb`, and the existing actual-source
specs in `test-runner/spec/test_runner/vpsadminos_failure_logs_spec.rb` and
`tools/livepatch/tests/generic-safety.sh` where their method fixture needs it.
No osvm protocol, broad post-failure collector, workload, producer, kernel,
workflow, matrix or validator change. Pass a default-false diagnostic option
from the literal selected-row/insmod condition; do not add an environment toggle
or catalog/schema field. Consume a per-example one-attempt flag before invoking
that eligible snapshot, even if it later skips/fails. All other rows/operations
retain the current behavior, including the21-snapshot cap.

Keep the existing30s observer, >=35s late skip and start+45s absolute deadline.
Within its existing Python snapshot, reuse the exact mutation-argv selection
and parsed proc identities, not a regex over printed diagnostics. Request the
backtrace only for one unambiguous exact module loader with stable before/after
PID/startTime/pgid, observed R state and a successfully read empty stack. A failed
or truncated stack read is not an empty stack. Recheck that identity/argv before
the request; require a valid nonempty online CPU set of at most the fixture's8
CPUs. Missing, reused, exited, ambiguous, unsupported or late observations record
a skip/partial result. No task ownership or permission to signal follows.

After the loader's task alarm is disarmed and before lower-priority worker
reads, open only literal `/proc/sysrq-trigger` with no-follow/close-on-exec,
write exactly the single byte `l` once, and close in ensure/finally. No underscore
sequence, other SysRq key, proc/sysctl permission change, tracing session,
affinity change, workload signal or repeated trigger. Flush the bounded request
record first; record monotonic/guest uptime bounds, the loader identity, write
return/error and post-request identity if available. A returned byte count is
not proof that every CPU responded or that insertion succeeded.

Prioritize the existing bounded dmesg tail immediately after the request so the
new backtrace is retained before lower-priority reads. Keep one dmesg read,
64KiB tail,256KiB snapshot,128 reads and8 task-group caps; keep the old ordering
when this option is false. Use the existing test-runner/shell logs and normal
profile upload. Full post-failure dmesg remains in the existing diagnostics log.
Do not rely only on console output: sysrq.c:601–613 restores the old console
loglevel before invoking the handler. Mark truncation/missing CPU/task frames;
do not infer a complete CPU dump from command status0. Correlate PID/comm with
the bounded identity samples, and distinguish an instantaneous RIP from proof
of the cause or continuous execution. CPU migration/descheduling, concurrent
backtrace coalescing, NMI nonresponse and ring-buffer truncation can leave a gap.

**Time and failure semantics stay strict.** Preserve inner snapshot8s+1s,
outer15s/start+45s, original insertion60s, convergence180s and ordinary whole-run
bounds. Linux's NMI handler has a10,000-by-1ms remote-CPU polling budget, not a
hard elapsed bound across scheduling/printing; userspace timeout signals cannot
promise to cancel that in-kernel wait at8s. Do not detach a writer
or extend a deadline to accommodate it. A slow request can therefore leave a
partial/failed snapshot; the existing outer channel deadline, unusable-channel
rule, observer join and normal owned VM teardown remain authoritative. Preserve
the first exception object/backtrace and all skipped-cleanup semantics. Never
reuse a poisoned channel or issue cleanup through the failed primary channel.
No persistent setting/tracing state needs restoration; already-issued NMI work
is not claimed cancelled by observer exit. Keep native/VM effects honest under
the existing runner contract. If insertion finishes during collection, record
that race and join before the next operation without delaying its own deadline.
This is the sole proposed exception to D7502's read-only/no-sysrq snapshot scope.

**Quick validation and affected review.** First validate actual source with the
existing fake guest/clock fixtures: exact-row/operation/once gates; fast/late/
completed-before-observer/raced-identity/ambiguous/missing cases issue no write;
completion during an already-started snapshot retains its explicit race record.
Only literal byte `l` and
the permitted proc path can be written; flags/FD/alarm cleanup and caps survive
exceptions; primary failure survives diagnostic timeout; no local host proc is
touched by tests. Include NMI write return/error/coalesced/missing-frame cases
without treating them as qualification success. Keep all existing error/cleanup,
reserved-shell,60/180 and completion-race tests. Use the repository's test-runner
environment for `bundle exec rspec spec/test_runner/vpsadminos_failure_logs_spec.rb`
from `test-runner/`; run the existing
`checks.x86_64-linux.livepatch-qualification` check, whose owning Nix expression
supplies the generated inputs to generic-safety.sh. Do not hand-run it with fake
substitutes for required store inputs. Check Ruby/Nix formatting/syntax, required
hooks, and one actual selected descriptor/rendered Ruby syntax check; no graph
campaign or VM before independent review. Unexpected kernel/producer compilation
stops preparation under the existing policy.

Fold implementation/tests into the generic failure/evidence logical owner,
advancing its retained v4 history to v5 with the diagnostic rationale; preserve
the other owners and all old exact-head/failure evidence. Root owns the isolated
history/publication window. After intended commits and quick checks, the retained
independent reviewer covers the affected implementation and complete final series
under general, architecture, scope and risk lanes, including bounded guest-kernel
effects, first-error preservation and no migrations. This planning record itself
does not launch review or require another review of unchanged88 behavior.

**Smallest faithful runtime and provenance.** The ordinary single-row command is
`tools/livepatch/run-profile.sh --plan PLAN --capture CAPTURE --evidence-dir EVIDENCE --row-id 6.12.48.1--set-vendor-busy-transition--intel --state-dir NEW_PRIVATE_STATE`.
Its existing normal fresh/prebuild runner, ResourcePool gates and full semantic
validator remain mandatory. It needs actual Intel/KVM eligibility (`intel-kvm`,
GenuineIntel/KVM admission), not an AMD run or a renamed label. No presently owned
native Intel executor is established by this brief, so no remote shell route is
invented. For the existing public CI route, the smallest supported manual selector
is `livepatch-qualification.yml` with `kernel_versions=6.12.48` on the reviewed
new-head branch; it has no row-only dispatch selector. It runs the selected-set
campaign, including ordinary CI and closure, with existing360min profile-job
bounds. The public command shape is
`gh workflow run livepatch-qualification.yml --repo vpsfreecz/vpsadminos --ref REVIEWED_BRANCH -f kernel_versions=6.12.48`,
with root binding that branch and the returned run to the exact reviewed head.
Do not alter that workflow or rerun only the old failed job as a proxy
for changed source.

New source requires genuine new-head discovery/capture/verification and normal
source/descriptor identity. Plan, capture and result artifact names bind run and
attempt; closure requires every planned receipt. Neither old attempt1 success
nor attempt2 artifacts may be relabelled or mixed into that set. Diagnostic-only
edits should leave the producer input762526, target6847 and7s0/d179 module bytes
unchanged; verify equality through the ordinary capture path rather than assume
it. Preserve accepted88 module/target/other-row and genuine31 original-VM evidence
at their actual inputs; reviewed evidence reuse can cover unaffected behavior,
but it cannot close this failed row or make new-head checks green.

The wrapper's `livepatch-qualification-${github.ref}` concurrency cancels an older
same-ref run. Protect the current ordinary attempt2 job: root must settle that
run before same-ref publication/dispatch, or explicitly choose another admitted
route; no automatic cancellation or overlapping campaign is authorized here.
These paths also trigger push qualification. Root must coordinate that automatic
campaign with any selected manual dispatch and its actual coverage; do not launch
both as independent duplicate validations or use a CI-skip/source-selector change.
The next observable milestone is one instrumented, normally admitted selected
row with a correlated loader CPU/RIP/stack, or an exact missed/partial/nonreproduced
diagnostic outcome. A green run alone does not explain attempt2. Root then owns
the source-cause assessment and any correction/check release. User no-reboot/
loadOnBoot policy, production ownership, protected roots and the closed quota
investigation remain unchanged; historical daemon uncertainty stays fenced.
D edits only this design and parks/free.

### 2026-12-09 F5 qualification preparation failure: affected-check completion

**Disposition.** Candidate66908ac586163bf5c8af9c15e424c2b548dfe947/treec9937f882d2b27ac258d1bec92f453089febcde2
has no demonstrated source failure from this check. Preserve hooks, actual
selected render/Ruby and RSpec36/0 (seed64005, native0/2.199415s,
stdout99661169322b8d7a965bda7fca8364f3945e86df7bf7a384eab438da4aaf1802).
The aggregate qualification builder never started; its runtime assertions are
UNRUN. The sufficient remaining affected check is the COMPLETE current-source
generic-safety.sh matrix through its existing direct invocation, with its real
retained generated fixture inputs. This is a proposed check-scope disposition
for root, not an aggregate Nix PASS or an execution release.

**Why2074 builds.** Evidence is
`intel48-pending-loader-F5-20261209/checks/continued-projection/continued-spec-path/continued-external-lock/continued-held-native/`
under cleanup-old-solution: receipt983ca23b, plan c1563b18, driver d57ca1ae,
capture f2db9e38 and complete150449B stderr cbc9c096. The command selected
`path:/nix/store/637z0ws5ra32f57lx9i0nh4ym5yvw063-source#checks.x86_64-linux.livepatch-qualification`
using `nix build --offline --show-trace`, noIFD/substitute=false/fallback=false,
empty builders, max-jobs1/cores4 and the owned qualification-result out-link.
It did not select the already-held framework's direct script environment.
`nix/flake/checks/livepatch.nix:16,54` imports the flake's own nixpkgs; the root
lock edge is nixpkgs_2/rev3c1b4aef12b6d7161428c0a4caf721a9ebc69277.
Clearing NIX_PATH/source overrides does not replace that explicit input.

`os/livepatches/tests/default.nix:278–335` includes stackManagerUnit,
livepatchCiTools, generated plans/workload/config and native Bash/coreutils/
grep/jq/Nix/Python/Ruby. The manager unit additionally references its generated
manager/manpage, man-db and shellcheck (`os/modules/services/livepatches/tests/default.nix:1785–1811`).
CI tools contain coreutils/diffutils/findutils/grep/jq (`nix/flake/outputs.nix:42–58`),
not the aggregate's Nix/Ruby. Substitution was disabled, so missing packages
became proposed local builds, including bootstrap tools. This explains the
aggregate dependency demand; no saved metadata establishes each transitive edge
or a measured cost for completing it. It is not evidence that F5 needs2074 builds.
The first proposed drv was fmhwfv6ikfd8wsg2mha7rw8nmdc4jxrx-hex1-1.9.1;
46 actual build starts began with hgjbrc38db1gvxxydw2zv35lmmlxv323 generic config
and ended with344ck3pakyvm35icjxyr8l9nbcyhrc7l-libxml2-2.15.4.
Owning zg9w0bscmy7njjv75jmgavdyp4z4vrg0-livepatch-qualification-check never started.
Do not attribute completion/output identity to hgj from its build-start line.

The guard (`run-checks.py:24–33`) inspected only `building '...drv'` lines and
linux/lp_/gcc/clang/llvm/binutils name patterns. It ignored the proposed2074 list
and admitted unclassified hex1/hex2/M0/M2/bootstrap work. This was not an accepted
finite preparation boundary. Do not retry it, extend300s, enable blanket builds
or classify the whole closure. Any separately proposed future realization must
admit an exact finite set before launch and refuse every unknown proposed/start
identity; the blacklist cannot supply that admission.

**Actual-source/input proof and remaining assertions.** Let S be source637z
above. The F5 files are `tests/suite/kernel/livepatch-set.nix`,
`tests/runner/extensions/vpsadminos_logs.rb` and
`test-runner/spec/test_runner/vpsadminos_failure_logs_spec.rb`.
The remaining matrix extracts S's actual mutation/aging/reverse methods; it
checks the unobserved direct-call60s behavior, primary exception identity and
backtrace, usable/unrecoverable-channel cleanup, strict cleanup result, workload
identity/terminal handling, context selectors and semantic/profile result
acceptance/refusal. Run it whole, not only its success markers or an extracted
replacement. Existing actual collector RSpec and embedded-Python matrix cover
the new diagnostic branches; do not repeat render/RSpec merely for confidence.
The unchanged manager/planner/capture/CI-tool parts retain only their existing
accepted evidence; this route does not claim their aggregate current-head result.

The saved `f-primary-20dd/input-binding.json` SHAa28bdcd9 binds the real input
argv, workload copy and environment902de005. Its earlier owning
`original48-release-1d11/focused-render.nix` SHAb986ad53 imports framework
`/nix/store/1dmnilpl6grwwi8yq449npcpylqpf0jr-source` and the actual workload module;
it projects text without building its packaging closure. Saved render
`focused-planner-render.stdout` SHAa94c936d has workloadText SHA9f4dd8b0 and
profileConfig r4mivd below. Current S workload.nix is exactly the same15825B,
SHA1370b9d3d68b4c3dbbc68423e2c413eee70ec86f500efef29a1d61cbbf51e8aa.
Its only package interpolations remain Python and coreutils; retain the rendered
9qkpw966 Python shebang and p7ip75rl true reference, without rewriting either.
The generated workload is therefore a retained actual-source fixture for that
declared environment, not old candidate test code or an invented stub.

The161B config's literal owning constructor at default.nix:123–132 still gives
SHA2a8794e029dbbd5c443f572515d5b53654cba9ea9e8b01c420c73fd61a54c5ec.
The retained object was created by builtins.toFile in the focused route, not
measured as the failed current hgj derivation's output. No current hgj/workload
output-path equality is needed or claimed for this direct script check.
S's validator/verifier, profile runner/fixture, reverse fixture, context Nix/shell
and OsVm exceptions match the input-binding's source hashes. Use S for every
source role, including relative qualification-context.jq and exceptions.rb;
generic-safety itself is current SHA16f320631167cd713456b610201b64e6599570a41583b6d227824775dc8b09a8.
The source validator/verifier scripts use Bash; their aggregate wrappers only
exec those scripts with Bash. Resolve Bash from the held declared environment.
Do not execute the historical generic-safety/template or claim current aggregate
package closure equivalence to framework1dm.

**One proposed completion batch, I4 ownership after root release.** Reuse declared
environment JSON902de0056b1cd73e9536453f30e6f7ef5a4d745ed6bb434fc0c2b23f62e38028
at `/tmp/kernel-rebased-publication-btd4xo8u/current-hook-environment.json`.
Use its held Bash/Ruby/Python/Nix/jq and ordinary shell tools, with exact resolved
paths retained before launch; no shellHook, Bundler, ambient tool fallback,
dependency install or acquisition. Clear the saved driver’s source/Nixpkgs/
livepatch overrides and Ruby/Bundler injection; keep NIX_PATH empty and
PYTHONDONTWRITEBYTECODE=1. Use noIFD/noSub/noFallback/empty-builders/max-jobs0
for this batch. The script's existing selector calls use `nix eval --store
dummy://` on explicit source/JSON; preserve these calls. They do not realize
packages or submit a daemon build request. Profile cases use the owning stub
runner; no real VM/module/SysRq/workload/cgroup operation is selected.

Before launch, no-follow/hash-check the named saved inputs and current S files,
including the source arguments below; require the executable workload copy
`f-primary-20dd/workload-executable` SHA9f4dd8b0a12b871a5a29edf6155b7ee4afdd643034afbfa9eb56f8d3884c4ee6
and the regular non-symlink store config below with SHA2a8794e0. Check bytes
against the saved render/constructor, not basename or a cache assumption.
These are future finite readbacks: D makes no current availability claim.
Missing/changed input or tool is the exact first gap; no reconstruction fallback.
Retain source637z and the existing declared-tool roots through receipt acceptance.
Keep the private workload copy and evidence until root releases them. Retain the
exact config through the run with an existing valid output root; if none exists,
root may allocate one no-build registration of that literal config only, using
`nix-store --realise <config> --add-root <fresh-owned-root> --indirect` with
noSub/noFallback/empty-builders/max-jobs0, <=15s plus join. Its checked bytes must
already exist; this is not permission to generate a replacement. Preserve that
root until the check receipt is accepted; no unrelated root changes or cleanup.

With W the exact retained executable above, C the literal config path below and
tools resolved from902de005, execute this one existing argv (13 script arguments):

```text
bash S/tools/livepatch/tests/generic-safety.sh
  S/tools/livepatch/validate-generic-result.sh S/tools/livepatch/verify.sh
  ruby S/tests/suite/kernel/livepatch-set.nix python3
  S/tests/suite/kernel/livepatch-set/workload.nix W
  S/tools/livepatch/run-profile.sh
  /nix/store/r4mivd1rzvhjpx2z61760p29cj71av8z-generic-profile-fixture-config.json
  S/tools/livepatch/tests/profile-fixture.sh
  S/tools/livepatch/tests/reverse-fixture.sh
  S/tests/lib/livepatch-context.nix S/tools/livepatch/qualification-context.sh
```

Use a new private0700 evidence/TMPDIR namespace outside the clean checkout,
0600 logs, the existing capture/monitor ownership and one180s payload deadline
(the established direct-route bound), stdout/stderr8MiB each and15s join reserve.
Bound input/tool/retention readbacks30s total and postcheck15s; max240s including
joins, no retry. Preserve first nonzero/timeout/cap result. The matrix's one real
classifier child uses private stdin/EOF and its existing2s/3s waits; all other
process/clock/signal cases are fakes. Require owned descendants/pipes joined on
success/interruption, preserve incomplete teardown as an effects gap, and never
signal unrelated processes. Root must admit this small batch under the existing
preparation capacity policy with possible residual requests still accounted for;
no new VM reserve, benchmark or drain probe is prescribed.

**Effects and milestone.** Failed Nix PID1853864 ended -9/300.223474s because the
capture helper sent SIGKILL to its process group, then joined direct child/pipes
within15s. There was no TERM/drain handshake or daemon terminal receipt.
The request's max-jobs1 setting limits its configured simultaneous local builds;
cores4 is a builder setting, not a hard aggregate CPU/process limit. It does not
bound remaining duration or establish that only the last named dependency can
survive. Current request unknownEffects=true and historical original88
unknownEffects=true remain separate. Completed client/utility/source readbacks,
later script success and valid paths cannot clear either. No repeated journal,
process/graph sweep, service action or cleanup is proposed. Root alone owns
effects/capacity disposition; source-only design is independent of those fences.

Next observable milestone: one native0 complete current-source safety matrix,
including its existing direct-call/primary-cleanup and final semantic/profile
success markers, exact input/env receipt and joined owned effects, or the precise
first missing input/assertion/effects gap. This closes affected quick coverage
for root's later final-review decision, not the failed aggregate, attempt2 Intel/
closure or live runtime diagnosis. Preserve published88/mainPASS,
attempt1 accepted9, genuine31 original-VM PASS and last-observed ordinary status
at their actual scopes. No product/history/config changes, additional test,
publication, retry, review assignment or production action by D; park/free.

### 2026-12-09 ordinary48 attempt2: first failure and six-owner saved-log batch

**Settled scope.** Run48285827705/attempt2/full88 is terminal FAILURE;
ordinary job148352236099 failed after capture/count closure succeeded. Runtime
reported290 scripts/84 tests/5693.55s,77 tests successful and seven unexpected
failures. Upload succeeded; evaluation failed. This is actual ordinary coverage,
not the earlier provider-quota failure. Preserve both attempts separately.
Packet P=`cleanup-old-solution/manual88-attempt2-ordinary-terminal-20261209/`:
final-receipt SHAed05d99a, reduction1a985ea4, owning log2c219ba7 and effects e6661e3a.
D privacy/no-follow/hash-read the final receipt, named inventories, retained
aggregate and Docker log only; no unallocated archive member was opened.

The saved selection establishes321 total/290 eligible/31 excluded and exact
selected=eligible290. Its31 exclusions are22 configuration-bypassed,4 firmware,
1 activation-policy,1 production-manager,2 no-vpsadminos and1 ZFS mmap helper.
The owning source is immutable88
`/nix/store/gcwm5mdcjiavv0ybwql1s58xyyl1rd3v-source` (S below).
`tests/test-configs/livepatch-regression.nix` enables the ordinary regression
configuration; `tests/configs/vpsadminos/livepatch-regression.nix` selects the
captured6.12.48 set, checks producer/target/member identity and gates eligible
machines on the loaded captured stack. `.github/workflows/livepatch.yml:691–725`
applies the exact target registry and closes inventory/selection counts.
For configured-6-12-48-6847b258af51 the saved/source registry excludes only the
ZFS mmap helper. The separate4f21727cba98 entry's misc-attrs/block-cloning
exclusions are not applicable by name or historical analogy. All seven failures
remain required; this diagnosis does not expand exclusions or waive assertions.
Embedded current plan4e53f092/capture4b2a9e87 bytes equal the earlier measured
bytes, but that is not an authenticated attempt2 capture/upload/verification
chain. Preserve this remaining provenance gap.

**First concrete failure.** Aggregate SHA b08b42e4 line400 identifies
`docker/arch#latest`, state `os-test-docker__arch-31c1e177`. Its retained2589B
test-runner.log SHA7e26a9b7 records `osctl ct exec docker-653c pacman -Syu
--noconfirm docker` returning1: “restricting filesystem access failed because
Landlock is not supported by the kernel”, then alpm sandbox switch failure and
database synchronization failure. test-result is unexpected_failure. This is
package setup at `tests/suite/docker/arch.nix:7–13`, before Docker enable/start
and runtime assertions; its existing three retries did not establish success.

The historical6.12.48 recipe intentionally imports original9e13 common/manual
configuration (`os/packages/linux/recipes/historical-9e13/generic.nix:86,251`);
current shared common-config.nix:470 explicitly requests SECURITY_LANDLOCK.
The selected recipe forbids extra configuration/patch changes. Thus a rolling
Arch package manager meeting the preserved historical kernel is the concrete
compatibility boundary. The log does not establish whether the compiled option,
active LSM policy or another capability check produced that refusal, nor the
installed pacman version/available compatibility switches. No native baseline
comparison proves a livepatch-caused regression, and no kernel defect is inferred.
Do not enable Landlock by changing the original kernel/producer or reboot route.

**Groups for evidence collection, not invented common causes.**

| Unexpected script | Established source boundary; remaining observation |
| --- | --- |
| docker/arch#latest | Actual package-install/Landlock refusal above. |
| incus/arch#latest, podman/arch#latest | Their own arch.nix setup also runs pacman -Syu before runtime. Need each actual first command/status; shared cause is not yet proved. |
| kernel/misc#misc-attrs, kernel/vpsadminos#misc-attrs | Both import tests/suite/kernel/vpsadminos/misc.nix. The common oracle checks immutable/append-only flags with native and ZFS ID mapping; need exact mode, command/assertion and primary versus ensure-cleanup error. |
| zfs/block-cloning-corruption | Its owning suite deliberately expects clean behavior on one pool and a specific corruption result on the other. Need the failed property/hash/status/reflink assertion; the test name alone establishes neither new corruption nor a missing feature. |
| crashdump/nfs-inspect | Owning suite covers NFS export, crash-kernel admission, crash execution and inspection upload. Need actual failed stage/command; no NFS/livepatch causal claim from its name. |

**One sufficient saved-only extraction, I1 after root release.** Reuse the
existing authenticated artifact16309713938 ZIP at
`P/ordinary-artifact/ordinary-artifact-zip.stdout`,3094736B,
SHA658fac1a3a4dbe27fa8eab7251784994676f9893325bc7eb11437bdf37087735.
Do not download, refresh, re-stream all decoded members or reinterpret other
rows. Frozen metadata is `archive-boundary.json` SHA3999c4a138d068853204ca8005ee07b16598e80e57e3396b8dc89bd9403c012c
and `streamed-member-hashes.json` SHA03346a71ccda8319580311ab8b21ba4a0ef5ab57f397a8b078835839cf724e42
in the same directory:658 unique names,27033248 total decoded bytes already
CRC/hash-checked. Retained aggregate is the unique test.log in retainedFiles,
365517B/SHA b08b42e4a5e13e493674dc56011653e2d9b02bfa0f80ba7e6a58c4b3e6b75cb5.
Its final unexpected list at2429–2436 supplies the allowlist. Do not select every
`Test ... failed` witness: driver/rspec also appears in the aggregate but is not
one of these seven unexpected scripts.

For each exact state leaf below, extract only `test-runner.log` and
`test-result.txt` beneath the literal ZIP prefix
`ci/os-test-runner-109335108-48285827705-2/`. The leaf comes from that test's
aggregate `Test ... failed ... see /ci/...` witness, not a reconstructed name.

| Script/state leaf | Aggregate line | test-runner.log bytes / SHA256 |
| --- | --- | --- |
| zfs/block-cloning-corruption / os-test-zfs__block-cloning-corruption-db10b00d | 467 | 4584 / 50ffa12daab2cb54a9aee385af1d81f7169886710acaec26907ba06617f19c96 |
| kernel/misc#misc-attrs / os-test-kernel__misc-16014281 | 1284 | 18558 / 5899604cdc8e6172e10305757485bc8a60d4fb95c87b05cb39c7588b2d19dbc3 |
| incus/arch#latest / os-test-incus__arch-182336db | 1517 | 2600 / 037f3eef6013afc2da40d529d53fbfba321f476ea0593b9489cb0de88d2bd357 |
| podman/arch#latest / os-test-podman__arch-dbac2393 | 1633 | 25873 / 4c51545485a8b7aead3c291faa0529ac071ce17fdd405bf77eab842ff49045a1 |
| kernel/vpsadminos#misc-attrs / os-test-kernel__vpsadminos-f1b75a4a | 2370 | 200896 / ffacba5ed18d453678e11166f32e785b7e8b3ed97d13ddb3fe726747c8656838 |
| crashdump/nfs-inspect / os-test-crashdump__nfs-inspect-5ab567e7 | 2402 | 3974 / 8fe1574dcd6cf3893569b18e291ec7f6b5ba44ea350e06e820fa37e310ceaf9f |

Each of the six result members is19B with frozen SHA
1cea175f0ffc0dc88366e5e19946b2e7bf4280ed4a52167048f271cc79df305c;
read its literal value in the allocated reduction rather than report a new
observation from metadata alone. This is exactly12 members/256599 decoded bytes,
maximum one log200896B. Freeze the complete12-name union before member reads;
reuse existing private0700/0600, no-follow, containment, exclusive-write,
regular-file/type/encryption/duplicate, declared/actual size, CRC and hash guards.
Match ZIP and both frozen inventories before extraction. No wildcard, guessed
attempt subdirectory, nested archive, overwrite or other-member interpretation.
One saved operation <=60s plus15s join; first integrity/cap mismatch stops.

Reduce each owning failed script to its first actual exception or failed example,
command/exit/output or expected-versus-actual assertion, phase, source locator
and line references. Preserve secondary teardown separately and distinguish
setup refusal from exercised runtime behavior. The two multi-script logs must
be attributed to misc-attrs using actual evaluator/script/example markers;
do not treat unrelated scripts or interleaved context as its assertion.
`test_evaluator.rb:621,641` owns the Running/Exception script markers. Retain the
exact12 files and one compact six-row reduction; no broad guest-log summary.
If an owning log explicitly names a necessary child log, return that exact
member reference and its frozen size/hash as the remaining gap. This smallest
batch allocates no child member; no inferred machine-console/diagnostic expansion.

**Correction/check boundary.** No source correction is established for the
other six. First compare their returned commands/assertions at the source groups
above. For Docker, the smallest plausible correction belongs to Arch test
package setup, preserving its Docker/runtime checks, downloads/signature policy
and the original kernel. Before specifying an option, bind the actual installed
pacman's supported command-scoped sandbox compatibility behavior; this log does
not provide that contract. Do not guess a flag or disable sandboxing globally.
If the other Arch logs prove the same refusal, handle their three setup sites
as one bounded compatibility change; otherwise keep distinct failures distinct.
Any such later correction needs actual-source syntax/render/affected checks,
independent review and the owning selected runtime under unchanged original48
inputs. No rerun or automatic fallback is authorized by this evidence design.

F5 files/checks/review remain independent under I4's allocation. No test exclusion,
assertion deletion, timeout inflation, kernel/config/producer/pin change, quota
work, CI control, publication or production action is proposed. Main88 SUCCESS,
attempt1 accepted9 and genuine31 original-VM PASS remain separate from this
attempt2 ordinary/Intel/closure failure. The user's original-kernel/no-reboot
deployment intent and loadOnBoot policy stand. Next milestone is the six actual
owning failure assertions from this one saved batch; root then owns any affected
correction/check release. D edits only this design and parks/free.

### 2026-12-09 ordinary48 actual-seven disposition: compatibility and remaining evidence

This continues the preceding brief after I1's single12-member extraction.
`P/saved-six-reduction.json`,34752B,
SHA8097200bee465628f29d10571bc7c2a624a814208a4ec591ab497ed8dc91ad5c,
binds all six actual unexpected_failure values and exact owning assertions.
Concurrent misc-script output is attributed by script/exception/example names,
not the superseded mechanical next-Running range. No child was extracted.
The seven required failures now form four evidence-backed groups:

| Group | Actual boundary | Disposition |
| --- | --- | --- |
| Docker, Incus, Podman Arch latest | Each pacman -Syu install returns1 with Landlock/alpm/database refusal before application runtime. | Preserved kernel capability explains the common setup incompatibility; command-scoped test correction below. |
| Two misc-attrs registrations | Native mapping lacks i/a after setters; ZFS mapping passes both. | Same oracle/interface failure, not yet proved intentional baseline limitation or livepatch regression. No exclusion/correction yet. |
| ZFS block-cloning corruption | Reflink unsupported/no, copies clean/status0; expected reflink yes and42. Pool properties and default clean/no-reflink pass. | Reproducer's cloning prerequisite did not hold. Neither new corruption nor blanket feature absence is established. |
| Crashdump NFS inspect | First mount returns32 after4.2,4.1 and4.0 attempts; later panic/kexec/crash initrd succeed, then its NFS mount fails and the command channel times out1200.03s. | Crash entry is established; actual server minor-version availability at mount time remains missing. No timer/protocol correction established. |

**Arch: sufficient affected implementation proposal, root release pending.**
D hash-read the original `original-boot-provenance/20261208-654c5f9a/boot-image.config`:
225918B/SHA17d9f022289d2d38b1436eb06195bc0f48e5417c429b459165a5dea656b979eb,
the accepted original/current target configuration authority. Line8737 explicitly
disables CONFIG_SECURITY_LANDLOCK. IKCONFIG/IKCONFIG_PROC are enabled. The LSM
name list still mentions landlock; that string is not proof of compiled support.
The historical recipe deliberately preserves this configuration. No kernel,
module producer, boot identity or production policy change is necessary to
address this package-installer prerequisite.

The official [Arch pacman(8) manual](https://man.archlinux.org/man/pacman.8.en)
read2026-12-09 identifies Pacman7.1.0/package7.1.0.r9.g54d9411-4; HTTP200,
41130B/SHA86b975dd6d7f1fb74e8bcc9f1f0ee2a3ca8df9e89f10d5281368673e20b89def.
It documents `--disable-sandbox-filesystem` specifically for Landlock-related
download failures on kernels without support. This leaves syscall filtering
enabled. `--disable-sandbox` disables both and is not the selected remedy.
The manual is an operation contract, not a measured installed-container version.

One implementer may own a small compatibility change in exactly
`tests/suite/{docker,incus,podman}/arch.nix`, outside F5's three files. At each
existing setup site, compute the optional pacman argument once before the
existing retry wrapper. Use the existing guest config-reading convention
(`tests/suite/kernel/sched-proxy-exec.nix`, original48 fixture:125;
gzip is in `os/modules/config/system-path.nix:34`): read the running guest's
/proc/config.gz successfully and classify exactly one enabled or disabled
SECURITY_LANDLOCK declaration. On enabled, retain the original argv. On explicit
disabled, require the target container's `pacman -S --help` to advertise the
exact filesystem-only option, then append only that option to the existing
install command. Bound these two read-only setup calls15s each. Missing/unreadable/
ambiguous kernel config or unsupported option is an explicit setup failure,
not permission for a broader fallback. This resolves the genuinely unknown
installed-option fact within the ordinary selected test; no separate host or
container survey is needed. A compiled-enabled but inactive LSM failure remains
a new gap; do not silently retry with sandboxing disabled.

Keep the three package lists, Incus iptables conflict preparation, retries3,
retry_delay15, timeout900, signature/download checks, service setup and every
runtime assertion unchanged. Do not write pacman.conf, set a global environment
policy, disable seccomp or signatures, pin an older image, or match uname alone.
Inline the short guard at the existing setup sites; no new general package-
manager framework. Keep this ordinary-test compatibility change separate from
F5's loader diagnostics in history; root selects its working window/base and
focused logical commit. It must not be folded into the kernel/producer owner.

Quick checks: normal formatting/hooks; render the three actual selected scripts
through the existing owning constructor and Ruby-parse them using held declared
tools. Exercise their actual setup guard with a fake machine for enabled,
disabled+supported, missing/malformed config and unsupported-option cases;
assert exact install argv and unchanged retry values, and preserve install
failure propagation. No live proc/package command in this fake check; no new
test framework or repeat F5 checks. Independent affected final review follows
the committed change and quick passes. Root may then release one normal batch
of these three exact selected scripts, jobs1/fresh private state, unchanged
ordinary48 regression configuration/producer/target and normal ResourcePool
gates. Existing public form is `./test-runner.sh test --test-config <owning
ordinary config> --jobs 1 --fresh --state-dir <private> <exact script>`; use
three serial selections in one allocation if needed, not a whole-suite rerun.
Their failed setup observations total about9.3min; successful full application
runtime is unmeasured. A proposed30min whole-batch bound is finite admission,
not an estimate or a change to900s command limits; first unexpected result stops.
Preparation must reuse held inputs under its existing finite policy, never
admit unexpected kernel/toolchain work. There is no claimed executor/availability.
Current-source acceptance still needs its genuine normal capture/source binding;
old attempt1 receipts may not be relabelled as attempt2 or a changed-head PASS.

**Native attributes and reflink: preserve the remaining applicability question.**
Exact catalogue authority is Linux5bbd15d9e42bca0ca4a8d102f5ea95cc71803e44 and
ZFS e0156ef58e8a113524efa45553e0321bf8c0f124 for target6847. Those local immutable
Git objects have no AGENTS.md; reads used workspace reference-source rules only.
Linux fs/ioctl.c:526–533,673–735,909–911 dispatches file-attribute operations
through inode callbacks, then legacy ioctl fallback. Selected ZFS
module/os/linux/zfs/zpl_file.c:737–864 supplies legacy flag getters/setters with
namespace/owner checks and zfs_init_idmap. Its zpl_inode_operations lacks
fileattr callbacks. Current container source uses real native ID-mapped bind
mounts (`osctld/lib/osctld/mount/shared_dir.rb:46–85`) while ZFS map mode uses
dataset UID/GID mappings. These are concrete differing paths; they do not prove
why an accepted setter leaves no flag. In particular, a permissions hypothesis
alone does not explain the observed successful setter followed by failed readback.
The exact missing discriminator is whether the same actual native-mapping oracle
fails on this same native target before loading the livepatch, with identical
userspace/container inputs. Keep both mappings and assertions intact.

Selected ZFS has block-cloning feature/remap code; zpl_file_range.c:57–62 gates
on runtime bclone/pool state, and137–176 implements remap when configured.
module/zfs/zfs_vnops.c:67 sets bclone_enabled=1, but70–76 defaults
bclone_wait_dirty=0 and1635–1651 permits an immediate dirty-data clone to fail/
shorten rather than wait. The actual test writes then clones without syncing;
source therefore does not promise its immediate-reflink prerequisite merely
because the pool property is enabled. Actual cp reports copy-offload=yes and
reflink=unsupported, which is not the exact ioctl errno, compiled remap callback
availability or a measured runtime parameter. No code change should add sync,
force a tunable, require clean instead of corruption, or drop the assertion to
manufacture a pass. The native target's same-operation result is the smallest
remaining applicability discriminator; specific fallback cause can remain
unresolved after a baseline result. The module's source change set does not
replace these filesystem callbacks, but that alone is not causal proof.

If root needs that discriminator, propose ONE native-baseline batch of
`kernel/misc#misc-attrs` and `zfs/block-cloning-corruption`, using current88 test
and userspace source, original target6847 kernel/modules/config and the same
container inputs. Use the ordinary `--test-config` interface with a private
derivative of ci.nix setting livepatchRegression.enable=false and
livepatchAutoloadReadiness.enable=false; the normal VPSADMINOS_CONFIG module
selects boot.kernelVersion6.12.48 and services.live-patches.enable=false.
These are explicit disposable baseline inputs, not production edits or a
qualification bypass. Before launch bind the rendered kernel/module identities
to the existing ordinary target; an unavailable/different input stops preparation.
Require the native6.12.48 release and absence of loaded livepatch state in the
normal guest admission record. Do not infer this from merely choosing a flag.
Use the normal fresh test CLI, jobs1 and actual descriptor ResourcePool/KVM gates
(misc config requests8 vCPUs; ZFS config requests8GiB); no executor is asserted.
Prior complete-test durations were238s and79s including broader misc scripts;
propose600s runtime total plus normal bounded preparation/joins, no extension.
Run both as one evidence batch even if the first reproduces its expected
diagnostic failure; retain each real exit/unexpected_failure, never change
expectFailure. Matching native failures establish preexisting behavior at those
inputs, not an automatic exclusion. Native passes or changed assertions prevent
baseline attribution and return the product/input discrepancy. Root then decides
the exact compatibility rule or further correction; current6847 registry stays
unchanged and old4f rules supply no authority.

**Crashdump: returned batchC closes crash entry, not NFS compatibility.**
Under root8d5e383c, I1 extracted only the following344399B from original
artifact16309713938/ZIP658fac1a, boundary3999c4a1/member hashes03346a71, beneath
`P/ordinary-artifact/selected/ci/os-test-runner-109335108-48285827705-2/os-test-crashdump__nfs-inspect-5ab567e7/`:

| Member | Bytes | SHA256 | Established boundary |
| --- | --- | --- | --- |
| crasher-console.log | 8961 | 6ca3f950758535410318c9446f54717a9de38ab45547f61f8f33d822cbb5f42b | Expected panic, crash initrd and vmcore reached; initrd NFS mount fails. |
| crasher-shell.log | 2667 | 1632c0adeec3529558232a301c6807f6779c38890d0f7cdb9782697f25f39c45 | First mount status32, crash-loaded1, then trigger and1200s empty-reply timeout. |
| server-failure-diagnostics.log | 332771 | 35fc6a7d45dbad2e5cef19e582a52251558a0a69231a3540560ed5c0e1b9d2ac | Later nfsd service/module state and accumulated messages; no versions readback. |

D verified private0600 regular files, no-follow traversal, exact sizes and hashes
for all three plus `P/saved-crash-reduction.json`,16730B/
SHA88c568eff2f84bbcc7e0e579a213624db74d3f9194c3c2de0208b1b93cdfb6c9.
No additional member was read. Shell54–66 places the original mount failure at
17:11:17+0100;70–75 actually returns crash-loaded1. Console144–182 establishes
the deliberate SysRq panic, kexec, crash-network setup and /proc/vmcore;
183–201 records the repeated4.2/4.1/4.0 mount failure, stage1 error and later
termination. Retire the earlier missing-panic/crash-entry uncertainty. The first
failed fourth example remains primary; the later fifth example still fails
with the1200s protocol timeout after the initrd mount failure. Upload/inspection
assertions were not reached. Neither a larger timeout nor forcing4.0 fixes this
observed boundary, since4.0 was already attempted unsuccessfully.

**Roles and exact source limits.** Immutable88/tree65c34a3d source is
`/nix/store/gcwm5mdcjiavv0ybwql1s58xyyl1rd3v-source`. Its owning
`tests/suite/crashdump/nfs-inspect.nix:23–177,225–297` makes `server` the ZFS
sharenfs exporter192.168.10.12 and `crasher` the client192.168.10.11 in both
ordinary and crash-initrd phases. Both are vpsAdminOS guests; neither is the
stable companion client from the accepted NFS qualification. Ordinary workflow
livepatch.yml:766–790 supplies the captured48 regression configuration to both;
make-test.nix:93–140,238–276 and
tests/configs/vpsadminos/livepatch-regression.nix select/validate the target and
captured producer/module before normal test-shell admission. Source intent is
target6847, original recipe9e13, config rp3yx/17d9f022, producer7s0/input762526;
the incomplete attempt2 capture chain still prevents whole-chain acceptance.
The saved client loader reports completed lp_61248_1_762526e0b48b, but that
message and release6.12.48.1 alone do not prove whole kernel/config equality.

`os/modules/misc/crashdump.nix:27–38,408–414,428–494` uses the selected system
kernel and crash initrd, then loads the resolved /run/current-system/kernel
with the crash marker; it does not select a separate stable client kernel.
The crash phase executes before the ordinary stage2 livepatch loader. Its saved
command line names crasher system5gsf2h6z9hhsl06wy1sah2vzw2vx8sxq, while the
server log names systemgkgcfswm98idazrzrbqs3hikyy1mb8x3. These are observed system
references, not measured crash bzImage/module/config hashes. The fixture requests
nfs/nfsv4/sunrpc/lockd/netfs in both client boot contexts and copies mount.nfs
into the initrd; both commands use the same export and unchanged `vers=4`.

The held original config has NFS_FS=m/NFS_V4=m, NFS_V4_1 unset and NFSD_V4=y.
Linux5bbd15d9e42bca0ca4a8d102f5ea95cc71803e44 fs/nfs/Kconfig:77–114,
nfs4_fs.h:13–19 and nfs4client.c:213–216 define a client maximum minor0 and
EINVAL above it. This supports the4.1/4.2 limitation, not failure of client4.0.
Server NFSD_V4 is a separate capability (fs/nfsd/Kconfig:74–90); nfsctl.c:
2255–2258 initially enables its compiled minors. NFS4ERR_MINOR_VERS_MISMATCH
can map to EPROTONOSUPPORT (fs/nfs/nfs4proc.c:183–184), but the saved errno does
not identify that wire reply. There is no supported livepatch-cause finding.

The88 server service constructor, os/modules/services/network-filesystems/
nfs.nix:47–128,202–239, statically yields
`rpc.nfsd --port 2049 --tcp --no-udp -- 8`, with neither version flag when both
version lists are empty, then `rpc.mountd --foreground --port 20048`.
Actual later mountd argv at server log908 binds
`/nix/store/027df654cn3y68d0jmh887j2yp3nkxka-nfs-utils-2.9.1/bin/rpc.mountd`
and `--port 20048`; it does not retain the exited rpc.nfsd startup argv or
effective version configuration. The held nixpkgs1dmnil package recipe pins
nfs-utils2.9.1, but no retained upstream rpc.nfsd implementation/default policy
was established here. Do not invent a default-disabled4.0 cause.

Server sample17:31:17.826912968+0100 shows nfsd running then, with older recovery
tracking(-2)/90s-grace messages. Held nfs4recover.c:2066–2098 emits the warning;
nfs4state.c:8725–8741 continues startup without propagating that return value.
This neither disables the protocol version nor establishes why mount failed.
Do not treat the later sample as contemporaneous server readiness. The accepted
original-boot B NFS4.1 PASS used the original48 NFSD server plus a separate stable
native client and explicit server allowedVersions4.1 (88 helper:398–440), with
genuine31 trial inputs. It proves neither this original48 client's4.0 path nor
this export/default-version configuration; its successful scope stays unchanged.

**One missing discriminator and bounded proposed observation.** The next fact
is the serving guest's actual /proc/fs/nfsd/versions at the original mount
boundary, bound to this client's selected NFS config/module admission. Linux
nfsctl.c:530–542,620–688 defines the read: +4 implies4.0 unless -4.0 is present;
absence of a literal +4.0 is not absence of support. No allocated member records
this value, so there is no further saved-member expansion to request.

If root releases runtime, own only a diagnostic addition in the existing
nfs-inspect.nix testScript: immediately before the fourth example's mount,
record server date, versions and threads, and client date plus the decompressed
/proc/config.gz SHA/NFS capability lines and nfs4 registration in
/proc/filesystems. Each guest read is bounded15s/8KiB, output goes to existing
shell/test-runner logs. Do not dump the full config. Take one bounded server
versions readback on mount failure before re-raising that exact first exception;
readback failure is secondary. These observations need no new package, kernel
option, service restart, network/protocol change or initrd instrumentation.
Keep all five public examples, original mount/trigger/upload assertions and
60s/1200s deadlines. Normal formatting, actual selected render/Ruby syntax and
focused fake failure-preservation checks precede independent affected review;
only then may root release this diagnostic run. No product correction is proved.

Supported execution is the normal `./test-runner.sh test --test-config
tests/test-configs/livepatch-regression.nix --jobs 1 --fresh --state-dir
<new-private-state> -t ci -l livepatch-regression=eligible crashdump/nfs-inspect`,
with VPSADMINOS_CONFIG selecting tests/configs/vpsadminos/livepatch-regression.nix,
and the owning VPSADMINOS_LIVEPATCH_PLAN, VPSADMINOS_LIVEPATCH_CAPTURE and
VPSADMINOS_LIVEPATCH_SET_ID inputs from livepatch.yml.
Unlike interactive debug, this test route uses Executor/ResourcePool
(test-runner/lib/test-runner/cli/command.rb:35–76). Root must assign an available
ordinary x86_64/KVM executor and admit the actual sum of both guest descriptors;
none is claimed available by this source read and no Intel-specific gate applies.
Use the declared repository environment and only held/substitutable exact inputs;
stop on unexpected kernel/toolchain realization or an unavailable binding.
Propose one30min runtime allocation plus bounded ordinary preparation/join, not
a full-suite rerun or extension of any internal deadline. Preserve normal owned
guest teardown and all explicit-release original/module/capture roots, historical
runner outputs and other jobs. No changes to the current effects uncertainties.

A diagnostic source revision requires its genuine plan/capture/source admission,
unchanged producer/target byte checks and the normal run/attempt contract; do not
edit the old88 capture or substitute attempt1 acceptance. If that preparation
is unavailable, stop at that concrete dependency. Disabled4.0 with authenticated
client minor0 establishes a version-set incompatibility; enabled4.0 leaves the
client/server handshake cause unresolved and does not authorize another probe.
Any later compatibility correction needs that result and the exact installed
operation contract. A passing repeat alone would not dispose of attempt2.

Arch correction, baseline evidence and this crash diagnostic proposal remain
independent root-owned releases; no peer task or native test by D. This is
not seven sequential approval loops or blanket ordinary rerun. Preserve seven
failures, attempt2 Intel/closure failure and incomplete capture chain. Main88,
attempt1 accepted9, genuine31 original-VM PASS and F5's separate work retain
their scopes. User original-kernel/no-reboot deployment and closed quota policy
stand. D's current saved/source crash analysis ends here; only design.md changed.

### 2026-12-09 native filesystem baseline: preparation findings, deferred

Root deferred e947f663 following the user's direction: "but priority is to
resolve the transition verification". This is a parked preparation handoff,
not an executable/released baseline package or abandonment of ordinary failures.
Only source/saved reads occurred; no private input files, roots or native work
were created. The earlier600s combined runtime proposal remains unallocated.

The saved original-VM B route supports the two ordinary selections through
held `/nix/store/n1j8kri0sd64jn45rq7fc8mvwpxvxnxc-test-runner/bin/test-runner`
(SHA5da0a91b2dc0f17e00377b4d0a26991e674579a7ff46bab6d817c7bead0b155a).
Its convergence-B/launch-plan.json under
`cleanup-old-solution/original48-b18-normal-88-20261209-i4/`
is SHAe9d10f32f2e17a9552054208aeed21055b55bf685b363dd8aa50dcf440c68212.
It names clean88 physical source, immutable gcwm source, declared environment
902de005, wrapper dn578 separate from framework1dm, helper hashes and ordinary
capture/resource code. These locators are retained evidence, not fresh tool,
physical-source, output or capacity availability. Do not copy its ambient-PATH
fallback, AMD-only eligibility or upgrade-only descriptor/recipe allowlist.

The actual CLI uses args[0]. Root accepted two serial exact normal selections,
`kernel/misc#misc-attrs` then `zfs/block-cloning-corruption`, with jobs1/fresh
and normal ResourcePool, preserving both real outcomes after a normally joined
first unexpected_failure. Two positional patterns would silently lose the second;
a brace union invokes whole-registry metadata. Exact selections avoid that route.
RepositorySource supports external --test-config/VPSADMINOS_CONFIG inputs while
recapturing genuine clean88. Using a non-Git immutable store directory as the
CLI source would lose measured revision metadata. Source-only testJson.text
projection is available through the owning evaluate-tests.nix/writeText
constructor, so descriptors/scripts/contexts can be inspected before realization.
New baseline recipe identities and their complete missing-build proposal remain
unmeasured; stop before any unclassified realization, never use a name blacklist.

Native admission is not established by disabled flags. A future complete brief
must bind actual descriptor kernel/modules/config and record native6.12.48 plus
absent livepatch state before the test shell is ready. The existing per-shell
runit run-prefix interface is a possible private configuration owner; no gate
implementation or final quick/review/preparation contract was completed here.
Protected gap5 retains original NAR Nj/vqk4/... (106618992B), different from the
public cache NAR; no substitution, repair, original5lx replacement or equality
claim is authorized. B's successful upgrade does not prove these guest inputs.

Misc-attrs creates Alpine through the ordinary unpinned distribution selector.
No historical attempt2 image archive/index digest is held. Per root clarification,
this need not bar a native observation at its actually recorded current inputs;
label any unresolved image bytes honestly. It cannot retrospectively explain
attempt2 or establish a controlled before/after comparison. A paired run on one
fixed input is only a possible later dependency, not this allocation. No image
acquisition/extraction, exclusion or waiver follows. Both daemon uncertainties
remain separate; old eligibility and job/core settings prove no current capacity
or global cap. Any resumed execution needs root's fresh ordinary capacity/effects
admission. D PARKED/FREE; no implicit next queue. Intel transition verification
has priority; Arch/crash/F5 owners and all prior accepted/failed scopes stand.

### 2026-12-09 Intel busy-transition: exact insertion allowance of 180 seconds

Root selects a finite 180-second command allowance for only
`6.12.48.1--set-vendor-busy-transition--intel`. This supersedes the earlier
60-second preservation requirement only for that row's forward insertion.
The saved timeout proves neither that 60 seconds suffices nor permanent
nonreturn; this allowance is diagnostic, not a success or normal-duration claim.

Owning held source is `/nix/store/637z0ws5ra32f57lx9i0nh4ym5yvw063-source`
(candidate669/treec993, preceding the separately retained F6 scan fix).
In `tests/suite/kernel/livepatch-set.nix`, change the private helper to
`mutation_succeeds(member, operation, command, timeout: 60)` and forward
`timeout: timeout` at BOTH existing `machine.succeeds` sites: observer-free
early return and observed primary call. In `load_set`'s existing insmod call
(held line319), pass the keyword:

```ruby
timeout: ROW.fetch('rowId') == '6.12.48.1--set-vendor-busy-transition--intel' ? 180 : 60
```

Keep selection independent of the NMI once flag and collector outcome. Other
rows' insertion, reverse disable/rmmod, and separate negative operations retain
60 seconds. No public setting, schema or command/protocol implementation changes.

The owning chain is `load_set` -> `mutation_succeeds` -> `Machine#succeeds` ->
`Shell#succeeds/execute_command`. Explicit timeout reaches the command deadline;
no outer deadline is supplied by this call. OsVm reserves up to five seconds
for protocol handling and two for termination: a 180-second command allowance
gives approximately 173 seconds before guest TERM, then the existing reserves.
It does not promise 180 uninterrupted guest seconds; do not silently use 187.
`run_workload_transition`, the example evaluator and `run-profile.sh` add no
enclosing 60-second cap. Workload startup/cleanup deadlines are separate, and
the qualification job's 360-minute limit is unchanged. No coupled increase is
needed. `wait_enabled` still starts AFTER successful insertion and independently
allows 180 seconds for enabled1/transition0/replace0; all release/progress/result
assertions and first-exception/unrecoverable-channel cleanup behavior remain.

Keep the observer once at mutation start + 30 seconds, late skip at >=35 seconds,
and collection deadline start + 45 seconds even while insertion continues longer.
Retain F6 scan admission, default-false/once/PID/argv/R/stack/CPU/FD gates,
diagnostic failure as secondary, observer join and mutationCompleted semantics.

Minimal affected checks belong in the existing generic-safety actual-source
fakes: exercise the real load_set/helper bodies with a recording machine to
prove exact-row 180/other-row 60, default 60 for reverse operations, and forwarding
through both observed and observer-free branches. Use existing fake timing to
cover a returned insertion after 60/before 180 followed by the independent 180
convergence assertion, one observation only, and preservation of the primary
timeout/cleanup contract; no wall-clock sleep or new harness. Preserve the F6
matrix and separate negative-operation 60 checks. Render the actual selected
test and check Ruby syntax, then normal affected formatting/hooks; no unrelated
aggregate dependency preparation or confidence-only RSpec repetition.

I4 owns implementation/checks folded into the generic diagnostic history after
root's staging/rebase release, with affected independent review before runtime.
These held reads do not verify a future rebased identity. No kernel/producer/
payload/config/pin change is authorized by this amendment. Preserve all failed
receipts; if a later insertion returns after 60 seconds, record actual duration
and status from existing timing/logs. A fast green repeat does not explain the
old timeout. Only design.md changed here; no native work or execution allocation.
Filesystem baseline remains deferred. D PARKED/FREE; no implicit next queue.

### 2026-12-09 incoming workload exit-window fix: Intel applicability

Local immutable commit `0131d33dbbf08c28512dd7fb09579292a189519d`, tree
`c0c4506d08c58f390d3b1d679e588d399b299b93`, has parent
`f07dfccace52119c46da1981bddf4d8777692a1c`. Its message is
"livepatch: wait for unresolved worker exits during cleanup". The two-file
patch changes `tests/suite/kernel/livepatch-set/workload.nix` and
`tools/livepatch/tests/generic-safety.sh`. I1's fresh staging-only fetch now
authenticates this exact head/tree and parent; its window ended19:21:54.194193Z.
The saved `cleanup-old-solution/staging-ci-freshness-20261209-i1/`
`incoming-livepatch-fix/native-result.json` was fully no-follow/hash-read:
SHA256 `6e1764d015e00823375bff3f454a93508bd2b6f6c76f1ea0f55f0381064f4de9`.
All calls joined; no runtime cure is established by the staging inclusion.
No other-session narrative or check evidence is needed or retained here.

`process_state` reads stat/cmdline/stat. Only exact empty cmdline bytes after
both matching PID/PGID/startTime observations and nonterminal checks become
`unresolved` instead of `foreign`. NUL-only/nonempty token mismatches and
changed identity remain foreign; terminal Z/X remains exited. Startup,
snapshot and progress still demand owned, so unresolved cannot admit a worker.
During cleanup, unresolved/exited workers wait passively within the existing
20-second grace and five-second termination phase. Only a fresh owned sample
allows SIGTERM; success/removal still requires every worker gone. Persistent
empty bytes still fail. The patch changes no worker activity, module insertion,
transition assertion, kernel code or timeout.

The current `5cbe0d44553525e1bc4c8b09acadc50e719d9f03` path is workload start/
snapshot -> load_set/insmod -> wait_enabled -> reverse/progress -> cleanup in
ensure. The old Intel primary exception was insertion timeout; its unrecoverable
channel caused cleanup to be skipped. This exit-window fix therefore does not
explain that primary failure. It can prevent a separate false identity failure
when cleanup actually runs after completed transitions or a recoverable error.
No reproduction of either incident is established by this source inspection.

Keep F7's exact-row 180-second insertion allowance, independent 180-second
convergence assertion, once-only observation at 30 seconds, late skip at 35 and
deadline at 45. The incoming patch does not touch the F6 collector or its
default-false/PID/argv/R/stack/CPU/FD admission. Its worker `unresolved` state
must not be imported as permission to signal or sample an unowned loader.
Nothing in this patch supersedes the missing loader-execution observation.

Smallest next root-owned decision: staging inclusion is established; replay
our existing logical history on that literal base, preserving
upstream ownership. Our f07->5cbe delta leaves workload.nix unchanged; the
shared generic-safety edits have disjoint base hunks (incoming through line934,
ours from line1084). This supports compatibility, not a performed conflict-free
rebase. Preserve both the new actual-classifier cleanup matrix and F6/F7
timeout/observer matrices; do not resolve shared-file changes by replacing one.
Check the combined current generic-safety script through the existing F7 direct
route with genuine newly generated workload/config inputs, selected Intel
render/Ruby syntax and normal hooks; no aggregate dependency retry.
The changed workload bytes cannot be replaced with historical rendered inputs.
Unchanged collector RSpec need not be repeated solely for confidence if its
source/spec/environment inputs remain proved unchanged. Affected review waits
for the final combined source and checks; current quick7b298a27/history026cc2d9
were hash-read and retain only their proven 5cbe/tree6cbae31f scope. Any runtime
must capture the genuine new source/run/attempt, preserving old failed receipts.

No rebase, check, runtime or peer work is allocated by this amendment. Only
design.md changed; root owns release/review/publication. D PARKED/FREE.

### 2026-12-09 integration baseline d39: seven-owner replay and consumed09

User approval covers vpsadminos -> staging only. I4's released fetch establishes
new base `d39e1fa7e7f248c4cac11831b7eb85c69b9a86ea`, tree
`5cbe1a136d1360dbd04ad7be28bc74770a83acd4`. Reviewed/published/user-consumed
head is `09c17b2e49d350c4ce5a330cb0884ed49d2029a8`, tree
`552ed0691f78826bfc1cfde58574a2220dba42fb`, based on
`0131d33dbbf08c28512dd7fb09579292a189519d`. Saved inventories are the three
`fresh-staging-{commits,paths,diffstat}.stdout` files in
`cleanup-old-solution/staging-integration-prep-09-20261209/`; immutable diff
confirms exactly one generated dependency commit, three insertions/deletions:
`os/packages/osctl-exporter/Gemfile.lock` and `gemset.nix` change Puma8.1.4 to
8.2.0 and its gem hash. No feature-owner path overlaps; no flake input, kernel,
module producer, payload, livepatch policy, test script or workflow is changed.

The dependency is real: `os/packages/osctl-exporter/default.nix` uses
bundlerEnv with gemdir=./.;
the Prometheus osctl service runs Puma from that package's env. Exporter enable
defaults false in `os/modules/services/monitoring/prometheus/exporters.nix`.
The qualification fixture/config paths contain no exporter enable/reference;
`tests/configs/vpsadminos/base.nix` can import optional os/configs/tests.nix,
so actual retained configuration remains authoritative. The existing
`tests/suite/prometheus/exporters.nix` explicitly enables it, including an
isolated Puma process and selected-livepatch metrics assertions. Thus exporter
packaging/startup/HTTP metrics is affected; this is not a transition correction.
No installed Puma behavior or whole generated closure equality was measured by D.

I4 preparation: retain exact09 before any rewrite; replay ONLY these seven
owners in order on literal d39 in an isolated clean topic, with normal hooks:
e3f4a070 (kernel config paths v1), f4c33a40 (per-kernel pins v12),
4c72777c (retention v17), 50e3d473 (consumers v18), 1a3532c9 (activation v4),
d98a91da (generic diagnostics v7), 09c17b2e (manager cleanup v2).
Keep messages/authors/versions and the upstream gem update separate. Verify
range-diff/patch IDs and full resulting diff: relative to09, only those two
upstream generated files may differ. No new design or version bump is needed
for a pure replay. Any conflict, additional content, changed pin or missing
protected input stops before repair/publication and returns to root. Arch99,
crash12, filesystem baseline and optional prose A1 remain excluded.

Consumed-history retention: simplest is leave the existing published09 feature
ref unchanged and publish the refreshed series under one new ordinary dated
integration ref. Preserve an exact dated local09 backup as well; record actual
remote ref/SHA proof before retiring or replacing any old reference. If root
chooses to refresh the old feature ref instead, first publish and verify one
non-force recovery branch at exact09. An unreferenced object or patch ID is not
pin retention. Do not delete refs, alter the user's production pin or redeploy.
The successor contains equivalent feature patches, not literal09 ancestry;
never claim the consumed09 commit itself became an ancestor of staging.
Reviewer lineage must bind old0131..09 and newd39..successor, all seven owners,
existing reviewer0 acceptance, the actual user-consumed boundary and unchanged
manager persisted-state/recovery behavior. No new migration is introduced by
Puma metadata; preserve the previously reviewed migration inventory explicitly.

Verification is proportional and attributed. All44 accepted results from
48388882474/attempt1/full09, including Intel forward/reverse, aging and NFS,
remain valid at09; ordinary in that campaign was SKIPPED. Reuse for the replay
requires identical feature/test/validator bytes and declared tools, plus the
normal no-build input readback of plan rows, target kernel/modules/config,
producer/module bytes, workload and actual guest service configuration against
retained09 inputs. Exporter-disabled guests need no new transition runtime for
this dependency alone. Changed source-revision/capture metadata is expected
and must remain honestly attributed; do not relabel old captures as new or
demand whole-system equality solely because revision metadata differs. If
readback reveals another runtime dependency change, stop and scope that case.
Do not realize an unclassified recipe to obtain comparison evidence.

Final-head quick checks: normal hooks, selected Intel render/Ruby syntax and
the existing direct current-source generic-safety route with its real generated
inputs; compare unchanged manager/collector source and declared test env to
reuse their accepted focused passes. No aggregate2074 retry or RSpec repetition
solely for SHA. Exporter lock/gemset consistency and current package preparation
must resolve Puma8.2.0/hash; old09 build success cannot establish that output.
After final commits/quick checks, reviewer0 performs the affected baseline,
history and consumed-lineage review. Then, absent equivalent current-input
coverage, the minimal changed-runtime check is the normal jobs1/fresh/prebuild
selection `prometheus/exporters#kernel_protection`, preserving its actual
service/startup/HTTP/livepatch metrics and cleanup assertions. Root owns build/
capacity/runtime admission; no executor or package acquisition is allocated here.
Existing current-head main coverage of that same fixture can supply this check;
no duplicate or blanket whole-suite rerun is required merely for a new SHA.

Main09 run48388881686/attempt1 has build SUCCESS and sole test job still running
at the supplied checkpoint: it is not overall PASS and does not cover Puma8.2.0.
Keep its terminal evidence at09 and preserve earlier ordinary failures. Final
publication/CI selection must satisfy actual required statuses at their required
head; evidence reuse never fabricates green contexts or waives required checks.
Order: retained09 -> isolated replay/equivalence -> final quick checks -> affected
independent review -> publish refreshed feature/affected runtime and required CI
admission -> comparison capture -> root's short claim/fresh target check/ff-only
merge/non-force SSH push/remote proof/release. Target movement or hook intervention
returns to unlocked preparation. Existing merge approval survives a proved pure
replay, not an unreviewed material change. No production/config integration,
cleanup or new deployment follows. Both daemon fences, original boot/modules,
capture inputs, explicit-release roots and no-reboot policy remain protected.
Bounded source assessment ended within 180 seconds; only design.md changed.
D COMPLETE/PARKED/FREE; root releases any I4 execution separately.

### 2026-12-09 main09 Incus preseed failure: source boundary and saved next step

Main48388881686/attempt1/full09 test job148627397279 failed:299 scripts,
107 tests,106 successful, sole unexpected `incus/arch#latest`; build succeeded.
Packet `cleanup-old-solution/manual09-main-terminal-20261209/` final.json
SHA5e135d1c1a731de1fdf622e926738a657517ac19d1e22ffebbb0a7a743e92b9c,
owning selected/os-test-incus__arch-182336db/test-runner.log SHA7eabe61846e2514d7595c1f3617b3619063d0d90e97d342dd20104a426ee2871
and actual unexpected_failure result1cea175f were no-follow/hash-read.
420.1seconds is whole-script duration;441.94seconds is aggregate test duration.
Neither is a separately measured duration of the preseed command.

Immutable tested source09c17b2e/base0131 has byte-identical Incus arch/base,
OsVm shell, main workflow and ci.nix across the feature range. Arch creates an
ordinary latest-image container, runs pacman -Syu with900seconds/three attempts,
then check_incus writes subuid/subgid, enables incus.socket or incus.service,
and waits for either active. Its next synchronous ct_shell feeds dir-storage/
default-root-profile YAML to `incus admin init --preseed`, explicitly timeout300
(overriding ct_shell's600 default). Subsequent Debian image discovery, init/start,
running/type/exec assertions and Arch raw.lxc preStart have not been reached.
An active socket alone is not proof of responsive daemon/API initialization.
This is not the earlier pacman/Landlock failure or Intel module insertion.

The saved stack identifies OsVm h85l5r0z.../shell.rb:398 and test-runner
fiikyzkl...; the owning source raises TimeoutError there for wrapper124/137,
with returned output `error: SIGTERM`. Its normal timeout reserves termination/
protocol time; this does not establish an Incus daemon cause, exact command
elapsed time or independent signal sender. No secondary cleanup error appears.
The fixture's ensure attempts container deletion/user deletion/image pruning;
the generic after_test_script_run collector runs later. It cannot be assumed
to retain the removed container's Incus daemon journal or preseed-time state.

Unchanged setup source is established, unrelated-failure attribution is NOT.
Main uses ordinary tests/test-configs/ci.nix (autoload-readiness enabled), not
the selected48 qualification plan. The tank fixture has no exact kernel override;
the source stable selector is6.12.121. Actual guest identity and loaded state
remain observation-dependent. Feature kernel-build/consumer configuration and
make-test sentinel changed; a shared release name or unchanged Incus Ruby does
not prove equal kernel/config inputs. Arch latest-image and live pacman package
bytes are not fixed by source09. Preserve these limits and all44 separate PASS
receipts; neither certifies this failure independent of feature behavior.

The permitted canonical diagnostics ref resolves to immutable
`1ea7597d5ba37a6a786aa8553c06613e3d3c2c37`, tree
`fcda59d4242ddae19d55d98ab9b254ab55b5ddbf`, parent0131. It only adds a preseed
rescue diagnostic plus focused specs: recoverable failure collects version,
unit state, last80 Incus journal entries, MainPID/process state and local /1.0
completion in a separate45second bounded command with65000-byte output cap;
unusable shells skip, primary exception/preseed300/cleanup stay. This identifies
a useful missing-observation interface, not a cause, fix, merged state, reviewed
implementation or executed check. No other-session records/messages were used.

Smallest optional root-released saved batch: original artifact16342456128,
2036321B/SHA05ad314d960c038c3645e5bc6b95ba76126877a41d23d08942ff3c124e685113,
same packet artifact-archive.stdout. Frozen boundary75d73e99 and streamed
map6d9fb959 were fully hash-read; select ONLY these two exact regular members:

| Member under `os-test-incus__arch-182336db/` | Bytes | SHA256 | CRC32 |
| --- | ---: | --- | ---: |
| machine-shell.log | 358252 | e406ce6594c0175b8f93763b2d574bb1131f635dba43319fbaf3ad1390026933 | 678563007 |
| machine-failure-diagnostics.log | 327695 | d8fecf888f4bc3dca78b29d4fefb0be8d238618de995631fffab98e1d5dcd9e5 | 2118954615 |

Use the existing saved extractor/private exclusive/no-follow/path/type/CRC/hash
guards, at most685947 decoded retained bytes and60seconds for this local batch;
no API, refresh, other member or repeated owning-pair extraction. Reduce shell
evidence to this container's image/package setup, unit readiness, exact preseed
begin/end/status/output and cleanup commands. Reduce the generic diagnostic to
its collection time, kernel/loaded-module state, any retained incus-f1f0 or
osctld errors and evidence of container presence/removal. Keep post-cleanup
sampling distinct from preseed-time state; cap quoted excerpts at24KiB total,
retaining exact originals and explicit unavailable/truncated findings. No
dedicated Incus journal member exists in the frozen owner inventory. The other
owner console/fs/log members are not requested. First hash/member/time gap stops.

This can settle timing/input/cleanup and expose a concrete retained failure;
it may confirm that daemon state was destroyed without explaining the timeout.
If the causal state is absent, return precisely that gap; do not expand saved
reads or prescribe timers, retry, exclusions or Incus config changes. Any later
adoption of diagnostics needs root's source/review/runtime allocation. Current
f92 main48420603627 already supplies new ordinary/exporter coverage; no new run
is proposed and no current status or historical cure is inferred. Root retains
merge hold/acceptance. Source reads ended within180seconds; only design.md
changed. Both daemon fences, original inputs/roots and consumed09 stand.
D COMPLETE/PARKED/FREE; no implicit next queue or peer execution assignment.

### 2026-12-10 Incus ordinary-input attribution: comparison utility limit

Do not start a base/feature evaluation campaign to close the missing Incus
daemon/API observation. Kernel identity equality would eliminate one input
difference; it would not recover the preseed-time daemon state or establish
that the failure is unrelated. Difference would identify a confounder, not a
cause. The existing pre-cleanup diagnostic interface is the useful next
diagnostic boundary if I1's current f92 pair supplies no concrete cause. This
amendment allocates neither that diagnostic run nor any evaluation/extraction.

The supported ordinary interface is `test-runner/nix/evaluate-tests.nix` at
each real tested source: mode="testJson", testPath="incus/arch",
testArgsJson="{}", system="x86_64-linux", and testConfigPath pointing to that
source's tests/test-configs/ci.nix. The CLI's #latest selects the script inside
this ordinary single-test descriptor; it is not a make-template instance or a
48 qualification row. DirectSingleTest resolves through the ordinary lib.nix
makeSingleTest with the flake's own framework, nixpkgs and configuration.
Read `helper.text` (existing writeText argument) and its string context, as the
retained selected-render route already does; do not realize testJson or testBatch
or read the output file merely to obtain JSON. Existing .config/.json exports
do not expose the private vpsadminosSystem.config. No assertion/trace module,
raw-services projection or replacement constructor is justified.

The JSON exports machines.machine.kernel (/bzImage), initrd, squashfs, toplevel,
kernelParams, qemu, virtiofsd, CPU/memory, disks/networks/shell transport; also
framework.testConfig, resources and testScripts.latest script/expectFailure.
Those real fields and context can compare declared boot/runtime identities.
There is no separate modules union, kernel config digest, loaded-module state
or resolved service flag field. Equal kernel paths alone are not equality of
modules/userspace/configuration; do not manufacture those extra fields.

Already-retained local reference paths:09 source
`/nix/store/a4zpxy8b6qq49v8svhhh0rvvkxr16q41-source`, f92 source
`/nix/store/svvr3l07a68xpm1s99hq3bx7r5fc1h7g-source`, framework nixpkgs
`/nix/store/1dmnilpl6grwwi8yq449npcpylqpf0jr-source`, tool
`/nix/store/si1hl3j5nr6kp2b9ng8w8ilaz9g7a6xp-nix-2.34.9/bin/nix`.
The established source/readback command shape is nix eval --json --offline
--impure --no-write-lock-file, no IFD/substitutes/fallback/builders and max-jobs0,
using the ordinary helper above and already-held locked inputs. These are
retained locators, not fresh availability or main-run identity proof. Preserve
matching normal TEST_RUNNER_SOURCE_INFO, declared tool environment and actual
VPSADMINOS_CONFIG (normal main feature route supplies empty/null), optional
os/configs/tests.nix and each source's own locked framework inputs. Stop before
any missing input/fetch/IFD/realization; no new prepared expression is needed now.

Receipt93883759 in integration-d39-refresh-20261209/checks binds qualified
113/120/48 producers and the selected48 render, not ordinary Incus121. The
main09 owner inventory contains seven logs/result members and no test descriptor;
its saved reduction f6f1647b records later uname6.12.121, not a base/feature
kernel/modules/config comparison. No paired ordinary0131/d39 versus09/f92
descriptor or authenticated baseline source-helper binding is established by
these packets. The actual main log's runner/store paths do not supply that
missing pair. Do not acquire or reconstruct it merely for this attribution.

Reachable feature boundary:121 keeps Linux rev06c6191d and ZFS rev481845fc,
but its catalog moves to build1/nixpkgs3c1b4aef and consumers use kernelBuild.pkgs;
therefore unchanged release/source revisions do not establish output equality.
Ordinary ci enables autoload-readiness; make-test imports that module, which
acts only for enabled/loadOnBoot/nonempty configured releases. Generic batches
are selected by the actual kernel version; no121 generic batch exists in09,
so selected48 payload/producer equality is not this guest's input proof. The
sentinel change is conditional on livepatchRegression.enable, absent in ci.nix.
SourceVersionModule binds matching provider revision/dirty/versionSuffix; those
metadata changes can legitimately alter system descriptors. Preserve them,
explain known differences and never require or fabricate whole-system equality.

Arch latest and pacman -Syu remain external mutable inputs. Old09 logs identify
arch/20261205 image naming and incus7.7.0-1 transaction, not image/package byte
equality or daemon behavior. Its container was deleted before the generic
collector. No source comparison fills that causal gap. Root's completed f92
pair now confirms the same preseed command/interface timeout with SIGTERM for
incus-de25, without a cause. Exporter expected_success and all four
kernel_protection examples close the changed-Puma runtime coverage atf92.
Only Incus remains unexpected; neither main is PASS. Root accepts no evaluation
campaign and will separately allocate isolated diagnostic-topic adoption/checks;
this package neither starts that work nor changes the intended integration feature.
All44 evidence, consumed09, original inputs/roots and both daemon fences retain
their scopes. Source work ended within180seconds; only design.md changed.
D COMPLETE/PARKED/FREE; root owns any next acceptance/merge/diagnostic decision.

### 2026-12-10 isolated Incus preseed diagnostic adoption brief

Root may release I4 to create one isolated diagnostic topic/worktree from exact
`f92aab70997a0d5f038602aa3200e8221a4673fd`, tree
`20c6b7425e5fe930200498660d62794c066bffd1`, and conventionally cherry-pick
`1ea7597d5ba37a6a786aa8553c06613e3d3c2c37`, tree
`fcda59d4242ddae19d55d98ab9b254ab55b5ddbf` (original parent0131).
The original base.nix bytes equal f92; the new spec is absent at f92. No
conflict or correction is indicated by this source assessment; actual replay
must verify it. Preserve Jakub Skokan's author/date and full rationale/message,
normal hooks and source provenance. One diagnostic owner only; never fold it
into the seven intended integration owners. Registered/published09 and f92
refs, consumed pin, user deployment, original inputs/roots and daemon fences
remain fixed. No timeout/retry/exclusion/config change or functional fix.

Exact changed-file contract (SHA256 of immutable1ea contents):

| Path | Bytes | SHA256 |
| --- | ---: | --- |
| tests/suite/incus/base.nix | 11435 | 379358fc24a58e239ef02f58aca69d37971fb367a91a872214c8f8a1264976b0 |
| test-runner/spec/test_runner/incus_preseed_diagnostics_spec.rb | 9171 | 4e0e4a04f46b164a1eca4918154df986865b7f285eaf6e7c876560003d8653bf |

The inner preseed rescue calls capture once before outer fixture ensure/delete.
It skips UnrecoverableTimeoutError, MachineShellClosed or a stopped machine;
otherwise ct_execute uses the same ordinary container/command channel with
timeout45. No reconnect, alternate shell, daemon restart or configuration write.
Version, selected systemd properties, last80 unit journal entries, numeric
MainPID ps state and `incus query /1.0` completion are read-only observations;
the API response body is discarded. Per-probe limits3/3/4/8/3/3/5 seconds with
one-second child kill reserves stay inside the existing outer45 allowance.
Timeout terminates its own diagnostic child only, never targets the observed
Incus MainPID/service. Each probe reports its status; nonzero/timeout/missing
data stays unavailable/partial, never capability or initialization success.

Output is65000 bytes plus one clipping notice (actual spec requires<65536);
the drain allows later probes to run but clipped statuses remain unavailable.
Outer status/elapsed and shell logs retain failure boundaries. Diagnostic or
logging StandardError is secondary; bare raise preserves the original preseed
object/backtrace. Keep original preseed YAML/300seconds, setup, retries, later
assertions and outer cleanup exactly. This does not redesign cleanup if it
independently fails; retain any such later error with the primary evidence.

I4 uses the existing bounded source/index/history windows and private external
Bundler state. Held route: transition-staging-F7-20261209/checks/plan.json and
run-checks.py bind environment902de005, declared test-runner env7b2f41c6,
wrapperdn578/framework1dm, held gems/native fallback and external lock. Adapt
only source/cwd paths to the committed diagnostic topic; prove declared gem/
native input compatibility before reuse. No shellHook, install, lock resolution,
protected-lock read/write or tool acquisition. Bind nested nix-instantiate from
the retained si1hl...-nix-2.34.9/bin alongside Ruby gwf0...-3.4.12; retain noIFD,
no substitutes/fallback/builders/jobs0 and held inputs for spec rendering.

Quick batch after commit: normal formatting/hooks; from actual diagnostic
test-runner source, `bundle exec rspec spec/test_runner/incus_preseed_diagnostics_spec.rb`.
The real-source spec covers successful preseed/no capture, identical primary
error/backtrace, once-before-delete, collector exception/nonzero/timeout,
unusable/stopped shell, PID validation, actual bounded shell statuses/API body
discard and clipping/draining. Also render ordinary incus/arch via the existing
evaluate-tests testJson.text interface with that source's ci.nix and normal
sourceInfo/config; Ruby-parse testScripts.latest. No48 projection substitution.
Use the established native receipt/join wrapper: one240second quick batch,
RSpec<=170, remaining render/parse<=60, +15seconds joins; first missing tool/input,
unexpected realization, changed protected state or failure stops without retry.
Generic matrix/other RSpec/all44 remain evidence at their unchanged scoped
inputs; no whole-suite quick run or aggregate2074 preparation. Reviewer0 then
covers committed two-file diff, tests, exception/compatibility and diagnostic
history separation before any long runtime. New substantive defect returns
to root for the smallest correction, not an automatic mechanism expansion.

After accepted quick/review, root publishes diagnostic topic non-force over
SSH with normal hooks, verifies exact head, and dispatches workflow162100852
ONCE at that ref: test_suite=ci, test_tag=ci,
test_pattern=incus/arch#latest, prebuild=true, stop_on_failure=false. Existing
workflow supplies ci.nix, --jobs auto, fresh state and one quoted selector;
keep normal KVM/Executor/ResourcePool and Build OS prerequisite. No local build,
invented executor/availability, row API or selector bypass. Root reconciles
automatic push runs against this selected campaign and cancels redundant work
only under existing policy, without CI-skip markers or duplicate44/full-suite work.

Budget: expect the repeated failure branch to return in roughly10–15minutes
after selected runtime starts (previous scripts about6–7minutes plus<=45seconds
capture); this is an observation checkpoint, not a shortened test deadline.
Retain original package900x3/retry delays, preseed300, later900/300 phases and
cleanup limits. Existing workflow bounds are Build OS480minutes, selected
test step/job240minutes: at most720 active job minutes. Proposed one-campaign
observation budget is13hours including at most60minutes cumulative queue;
this is not an availability or ETA claim. At the queue/watch bound, return
actual remote state to root for disposition, without retry or implicit
cancellation. No deadline extension or escalation probes follow automatically.

Accept a genuine selected expected_success only as current runtime evidence;
fast green cannot explain09/f92 failures. On failure retain exact source/run/
attempt, primary preseed command/result plus pre-cleanup marker/status/elapsed,
unit/journal/MainPID/API-completion data and cleanup ordering from existing
artifact paths. Missing/clipped/timed-out diagnostics are explicit gaps, not
PASS. If failure precedes preseed or collector is skipped, return that first
boundary. Root alone decides causal disposition/merge. f92 exporter4/4 and
all44 remain accepted; no ordinary PASS waiver. Source work stayed within180s;
only design.md changed. D COMPLETE/PARKED/FREE; execution awaits root release.

### 2026-12-10 selected66 Incus abort: component and causal boundary

The selected diagnostic run48445661307/attempt1 at
`66df33502d5946938c945178d44d80f595d260c8` failed its sole
`incus/arch#latest` owner after Build OS succeeded. Saved packet
`cleanup-old-solution/selected66-incus-terminal-20261210/final.json`
SHA256 `6a4c3a9782708a11e8ae80add1e26b33c322d6986bbf3e6afaea3c217582e793`
binds artifact16354719599/ZIP SHA256
`8379dccfccfbef554669bfce1ca5302093267e81480f9987e9eb879fec837d06`.
Its retained `selected/os-test-incus__arch-182336db/machine-shell.log`
(367420B, SHA256
`2c7e12cccb2e0da2094188c34971a676bbf925fdb9cfde5286221593f975e23b`)
was read with no-follow and exact byte/hash checks; no new extraction occurred.

The package transaction at line272 names Incus7.7.0-1, cowsql1.15.9-1
and SQLite3.55.0-1; downloads/upgrades/installations appear at280/291/347/
384/428. This extends the earlier Incus version observation. The daemon journal
at804 records `src/vfs.c:1062: vfsWalWrite: Assertion 'frame != NULL' failed`
at02:27:19.943037+0100; systemd records ABRT/core-dump at805. Before deletion,
the service had MainPID0/Resultcore-dump while the socket remained listening;
the local `/1.0` probe returned124. Thus a real daemon abort occurred near the
start of the unresolved preseed call, and no functioning API completion was
observed. Socket activation alone did not establish daemon readiness. The
292.74s shell/protocol duration, configured300s, later SIGTERM text and whole
script393.78s/test414.16s remain distinct. The SIGTERM sender is unknown.
Collector6.698s/2425B preceded deletion, without clipping. Prior09/f92 failures
retain their timeout/SIGTERM evidence; this abort cannot be assigned to them.

Official public sources read within the180s source budget establish:

| Source | Supported conclusion |
| --- | --- |
| [Incus v7.7.0 go.mod](https://raw.githubusercontent.com/lxc/incus/v7.7.0/go.mod), SHA256 `d3fefe187fd1e3492fe29f5c2643e35ea369d8a56d1d43eae57fa1aa22aa1564` | Declares go-cowsql `v1.22.1-0.20261107003926-0a717107e2cc`. |
| [That go-cowsql binding](https://raw.githubusercontent.com/cowsql/go-cowsql/0a717107e2cc/internal/bindings/build.go), SHA256 `f01ce5a2268f514ca0f41f62a75b57a0300793842f65701ea061fd82136ecbe2` | Linux links `-lcowsql`; this is the userspace database dependency. |
| [cowsql v1.15.9 src/vfs.c](https://raw.githubusercontent.com/cowsql/cowsql/v1.15.9/src/vfs.c), 67730B/SHA256 `4d37ba8923a127c5937bb25fc0ad2a1cb6dd5452f77449b705af737a38c74028` | Exact function/line1062/assertion match. SQLite WAL page writes expect a frame already created by its header write; `vfsWalFrameLookup` returned NULL. This identifies the violated userspace SQLite-VFS invariant, not its trigger. |
| [SQLite3.55.0 release](https://sqlite.org/releaselog/3_55_0.html), published2026-12-07 | Confirms the observed release exists; its release notes do not establish this crash's cause or a fix. |

The Incus v7.7.0 Makefile also uses cowsql/libsqlite3. Exact Arch7.7.0-1
PKGBUILD access returned a bot challenge, not package metadata; no bypass was
attempted. The transaction/source correspondence is strong component evidence,
but is not a loaded-library build-ID or package-patch proof. No authoritative
known compatibility regression/fixed release was established. Do not prescribe
a SQLite downgrade, cowsql upgrade, assertion removal or timeout workaround.
The precise upstream/package question is whether this observed tuple has a
documented WAL header/page compatibility defect with a matching affected/fixed
revision and Arch linkage. No upstream communication is allocated here.

This is an observed Incus database-daemon failure, not evidence of a Linux VFS
assertion or a failed livepatch transition. The raw fixture/OsVm/preseed path is
unchanged; all44 transition results and f92 exporter4/4 retain their accepted
scope. Native6.12.121 kernel build/consumer inputs and moving Arch image/package
bytes prevent categorical exclusion of feature influence. No package fix or
kernel-feature correction is established, and main remains failed. Intended
f92 and consumed09 remain fixed; any integration despite the recorded userspace
failure is root's explicit admission decision, not an ordinary PASS claim.

If root needs the smallest causal discriminator, prepare one separate diagnostic
topic with literal parent `d39e1fa7e7f248c4cac11831b7eb85c69b9a86ea`, conventionally
adopting reviewed `1ea7597d5ba37a6a786aa8553c06613e3d3c2c37` only. No f92 feature
commits or intended integration changes belong there. Preserve original author,
rationale, normal hooks and the two-path contract in the preceding adoption
brief. The resulting head is not yet known. Stop preparation on any unexplained
replay/delta or behavior change; do not silently repair it. Actual final source
must preserve preseed300, exception/backtrace, fixture cleanup, once-only45s/
65000B collector, unusable-channel skip and all read-only probe semantics.

Use the held declared quick-check route for the actual focused diagnostic specs
and ordinary ci-role Incus render/Ruby parse at that new head. Reuse unchanged
mechanism checks/review only after actual source/input applicability is verified;
retained reviewer0 covers the final affected delta, compatibility and new
parent/author/history before runtime. No whole RSpec/generic matrix/44 replay,
Nix comparison campaign or local package/kernel build is justified by this
baseline question. This is a prospective boundary, not a peer assignment.

After root release, publication/review and ordinary Build OS admission, use one
normal workflow162100852 campaign with `test_suite=ci`, `test_tag=ci`,
`test_pattern=incus/arch#latest`, `prebuild=true`, `stop_on_failure=false`, fresh
state and normal KVM/Executor/ResourcePool. Availability is not asserted. Retain
exact new source/run/attempt, observed Incus/cowsql/SQLite package transaction,
image identity/digest if actually recorded, native kernel identity and the same
pre-cleanup journal/unit/API statuses. Compare those actual inputs with66;
matching version labels do not establish complete package/image-byte equality.
No acquisition or invented historical image digest is part of this proposal.

A baseline abort at the same assertion with the matching observed tuple proves
the feature commits are not necessary for that failure in the baseline's actual
environment. It does not identify the invariant's trigger or retrospectively
prove09/f92 caused the same abort. Baseline success or changed package inputs
leaves the comparison unresolved; it is not a cure or waiver. Keep the prior
one-campaign observation bound (13hours including at most60minutes cumulative
queue, unchanged original test deadlines plus45s secondary capture). Stop at
the first terminal selected result, or return actual state at the observation
bound; no automatic repeat, timeout inflation or escalation probes.

Only this existing design section was added; no native verification, runtime,
source/ref/config mutation or new evidence acquisition beyond bounded public
source reads occurred. Original inputs/roots, both daemon fences and no-reboot
intent remain intact. D COMPLETE/PARKED/FREE; root owns any baseline release,
package-fix scope or integration admission, with no implicit next queue.

### 2026-12-10 Incus compatibility cause and independent Rich fix briefs

User now requests fixing both issues. This supersedes the earlier missing-trigger
boundary, not the historical receipts. Root reports staging-only640/parentd39
also observed the exact cowsql assertion/ABRT with Incus7.7.0-1,
cowsql1.15.9-1 and SQLite3.55.0-1 (saved
`staging640-incus-terminal-20261210/final.json`, SHA256
`78b18ed4e3869b2220394d80565ebf7213089896536886d2771e7b7d6d4047c0`).
The seven feature commits are unnecessary for this failure. Prior main/ordinary
timeout-only pairs retain their limits. The f92 staging merge is complete;
neither fix implies rollback, production deployment or another default push.

**Incus: established dependency incompatibility and smallest correction.**
[SQLite3.54.0 walWriteOneFrame](https://raw.githubusercontent.com/sqlite/sqlite/version-3.54.0/src/wal.c)
writes the24-byte WAL frame header before its page. In
[SQLite3.55.0](https://raw.githubusercontent.com/sqlite/sqlite/version-3.55.0/src/wal.c)
lines4080–4096, normal writes are page first, header second; only padding
crossing the sync point remains header first. The source explains that the new
order avoids relying on checksums to detect stale pages after process exit.
cowsql1.15.9 creates a frame on header writes but only looks it up on page
writes; the first page-first transaction therefore reaches the observed NULL
assertion. This is a concrete callback-order incompatibility, not evidence of
an ABI mismatch, kernel VFS defect or insufficient preseed time.

Fresh official sources close the previously inaccessible package boundary:

| Source | Evidence |
| --- | --- |
| [Arch cowsql1.15.9-1 PKGBUILD](https://gitlab.archlinux.org/archlinux/packaging/packages/cowsql/-/raw/1.15.9-1/PKGBUILD), SHA256 `1ed6737c0bbba64edc56c75690890d7d35e3e829a3c20af4d5cad8eebaa2fded` | Unpatched v1.15.9, system sqlite dependency, shared library build. `check()` uses `make check || true`; a successful package build does not prove tests passed. Current main recipe returned the same bytes. |
| [Arch Incus7.7.0-1 PKGBUILD](https://gitlab.archlinux.org/archlinux/packaging/packages/incus/-/raw/7.7.0-1/PKGBUILD), SHA256 `2320e15ba74a9f179b20451364dcc5362c35726f8f2d3fb3ba3b7bfae14a42fd` | Depends on cowsql/sqlite, builds incusd with external linking and `libsqlite3` tag; no relevant patch. |
| [Incus issue4622](https://github.com/lxc/incus/issues/4622), opened2026-12-09 | Independently reports the exact observed Arch tuple, assertion/ABRT after SQLite3.55 upgrade; redirected to cowsql. Its downgrade report is external evidence, not our tested recovery. |
| [cowsql issue51](https://github.com/cowsql/cowsql/issues/51), opened2026-12-10T07:20:40Z | Reports the same assertion in cowsql's own test suite with system SQLite3.55, independently of vpsAdminOS. |
| [cowsql PR50](https://github.com/cowsql/cowsql/pull/50), opened2026-12-09 | OPEN at inspection, not an accepted release. Exact proposed commit `eaffc820115b9baa272e884558c5f047dd2656cd`, parent/base `785ac504c813e369019df6a630af6fe29ce3b003`; a commenter reports suite success, which is not our verification. |

Freeze [the full proposed commit patch](https://github.com/cowsql/cowsql/commit/eaffc820115b9baa272e884558c5f047dd2656cd.patch)
at11515B/SHA256
`c9ad1882b41aa6d617391f392fbf1fba30dc2b926b75051572fd1f89429dee61`.
Only `src/vfs.c` and `test/unit/test_vfs.c` change (+273/-8). Preserve original
author/rationale and identify downstream adoption honestly. The production
change first looks up a page's existing frame, then calls the existing
`vfsWalFrameGet` allocator if absent; the later header uses the same frame.
It also propagates that helper's actual error for header writes. Preserve the
lookup: replacing it unconditionally with the transaction-only allocator could
change existing-frame behavior. Frame size/alignment assertions, index bounds,
commit markers and the public API remain. The added tests cover header-first,
page-first, mixed order, page overwrite without header/count changes, and
out-of-sequence rejection. No assertion deletion as a bypass.

Smallest validation/adoption package for I4 after root release:

1. Prepare an isolated cowsql1.15.9 source/package candidate with this exact
   patch; no vpsAdminOS kernel/fixture behavioral fix is required. Source files
   after the upstream patch are `src/vfs.c`68287B/SHA256
   `7e4b85356697b07249ecdd560e79f2cde12fb520545eec4d8027b38ba53f018f`
   and `test/unit/test_vfs.c`46363B/SHA256
   `fa0c584249df1a9d1441acb23f09e8038287ab133fd5fd023ef9dcaf90703867`.
   Source equality/application to the exact release must be checked, not assumed
   from PR base. Independent review covers the upstream patch and package delta.
2. Cheapest proof is an isolated userspace build against actual SQLite3.55.0,
   before any VM. Reuse an already-held declared compatible compiler/dependency
   environment only if measured; none is asserted available here. Otherwise
   root releases finite package preparation first. Use upstream autotools and
   Makefile targets, shared-library configuration from the actual Arch recipe,
   jobs1. The original source with the new page-first test must exhibit the
   expected assertion; patched source must pass both-order/overwrite/bounds
   tests and actual `make check` (unit-test and integration-test), with real
   exit statuses. Never retain Arch's `|| true` masking in acceptance. Add only
   focused page-first allocation-failure coverage if needed to exercise the new
   branch's NOMEM/no-extra-frame contract; existing WAL/checkpoint/replication
   coverage must pass. Record source/patch/compiler/SQLite identity and linkage.
   Suggested finite boundary:120s input/recipe admission,10minutes compile and
   focused checks,15minutes complete upstream checks, then reassess actual
   progress instead of increasing a timer silently. Missing source/dependency,
   unrelated proposed builds or mismatched SQLite stops before acquisition.
3. Durable destination is cowsql/Arch packaging. No fixed Arch release is yet
   established: the currently read recipe is still1.15.9-1. Prefer a supported
   distro package containing the verified fix once its source/binary identity
   is established. The existing Arch fixture's full `pacman -Syu` then consumes
   it normally. A Nix-host cowsql override cannot fix the Arch container library.
   Do not add a permanent compile/download workaround to reusable Incus tests.
4. If distro delivery is unavailable, the smallest temporary experiment is an
   isolated Arch cowsql package built from that exact recipe plus the frozen
   patch and unmasked checks, with a distinct private release and retained
   package/build metadata/hash. No package binary or builder is held by this
   design; availability and preparation are explicit release gates. Install only
   in the disposable selected Arch test container after its ordinary full
   package transaction and before Incus service startup, via a private setup
   definition and normal `pacman -U` local-package operation. Existing
   `OsVm::Machine#push_file` can deliver an admitted local artifact to the guest;
   the implementer must use the existing container file interface, not invent
   one. Keep package signatures/checksums and existing trust policy; never mark
   a private build as an official signed package or disable verification. No
   shared image publication, permanent fixture edit or host library replacement.
5. After committed quick checks and affected review, root may release one normal
   fresh ci/ci/`incus/arch#latest` selected test using the reviewed diagnostic
   collector. Keep original preseed300, real later container assertions, primary
   exception/backtrace and cleanup. Prove the replacement libcowsql and
   SQLite3.55 are actually selected by incusd, alongside package/image/kernel
   identity; version strings alone are insufficient for private package proof.
   Require expected_success and real daemon/API operation. If it still aborts,
   retain existing diagnostics and stop; no repeat or kernel comparison campaign.
   This is proposed execution, not an allocation or availability assertion.

The patch changes in-memory frame assembly, not WAL encoding, Incus schema,
Raft wire format or exported library ABI. Both WAL write orders remain accepted.
It does not prove arbitrary persisted-database rollback. Keep disposable state
for this experiment; before any later real deployment, preserve a stopped
consistent database backup and validate reopen/checkpoint on a copy. Rolling
back cowsql alone while leaving SQLite3.55 reinstates the bug, so it is not a
usable recovery pair. No production downgrade is proposed. Moving `arch/latest`
and `pacman -Syu` may replace either dependency; record the actual tuple and
remove any temporary private experiment when a verified distro fix is available.
The original SIGTERM sender remains unknown and is not needed to explain the
earlier daemon abort/API noncompletion. No new archive extraction or reproduction
is needed merely to reconfirm that old timeout.

**Rich: independent test-only correction, I1 retains execution.** I1's exact
source package is
`cleanup-old-solution/postmerge-docs-failure-20261210/rich-investigation/`;
`source-fetches.json` binds Textualize/rich v14.3.3 test source SHA256
`c50d96a0655c5fd0dcd1b688b54d8400e4ea9df12f1f7a94e17a6541223a67d8`,
console source SHA256
`76828d8b804b48a642b7a45afba0178902be15a5802feedf0a51b664ee70eee4`,
and locked nixpkgs recipe SHA256
`dfebdb9c1cdd4fbf57f60e00727e563f33cebc67cc8585279b51b53f2cc83c31`.
Root input nixpkgs_2 is `3c1b4aef12b6d7161428c0a4caf721a9ebc69277`;
Rich source NAR is `sha256-6udVO7N17ineQozlCG/tI9jJob811gqb4GtY50JZFb0=`.
The failing assertion0==1 is consistent with the finite producer completing
before `head -1` closes the reader. Source does not force a BrokenPipe: Rich
correctly exits1 only after its write actually raises BrokenPipeError. This
is a flawed scheduling assumption in the test, not demonstrated product failure.

Two owning vpsAdminOS paths are sufficient:
`nix/flake/dev-shells.nix` and
`nix/flake/patches/rich-broken-pipe-test.patch` (new local patch).
Patch only Rich's `tests/test_console.py:test_brokenpipeerror`: create a pipe,
close its read end before starting `[sys.executable, "-m", "rich"]` with the
write end as stdout; preserve the asserted producer exit1. Use guaranteed fd
cleanup and bounded subprocess completion, preserving the Unix platform scope.
Add the same producer directed to DEVNULL as a positive exit0 control. Do not
allow0 for the broken-pipe case, skip the test, change Rich production code or
weaken docs strictness. The old head consumer status is no longer an oracle
because that consumer is deliberately removed; the real producer outcome is.

Use a distinct dev-shell-local `devPkgs` derived from current overlaid `pkgs`,
appending a `pythonPackagesExtensions` member that overrides only
`rich.overridePythonAttrs`, retaining existing patches and adding this fixed
local patch. Bind expected Rich14.3.3; a future different version needs explicit
patch-applicability review. Use `devPkgs` for default/vpsadminosShell packages,
leaving unrelated shells on the existing `pkgs`. This ensures the actual
Python fixed point reaches rich-argparse/remarshal/treefmt/nixfmt-tree, rather
than merely replacing a top-level unused Rich package. No root lock bump,
OS/kernel overlay, docs-only bypass shell or package-wide disabled tests.
Expected dependent derivations change; source runtime remains identical except
for the test patch. Do not claim closure equality or permit arbitrary rebuilds.

I1's released validation should first exercise the exact original test and its
predicate, then the corrected case and positive control against actual14.3.3
source/held declared Python dependencies, private cwd, total<=30s. The original
may pass under one schedule; that neither refutes the race nor requires repeated
search for a failure. Verify cleanup on subprocess timeout/error. Next verify
the owning Nix Python override is consumed by the actual formatter dependency,
run the exact patched Rich package's ordinary pytest/import checks, then the
existing strict MkDocs command in the corrected declared repository environment.
Require source/derivation attribution and finite pre-build admission; source
preparation alone does not pass either command. No2074 aggregate, kernel
realization, repeated44 or unrelated RSpec suite. Commit the coherent patch/
environment owner with normal hooks, affected independent review before longer
validation/publication, and preserve the original failed receipt. I1 may proceed
on this independent brief after root release without waiting for Arch delivery.

These are source-supported fix designs, not executed fixes. D changed only this
design record, read official sources and I1's named saved findings, and launched
no native reproduction/build/VM/CI or production action. Root owns source windows,
acquisition/build admission, final review, publication and later integration.

### 2026-12-10 Incus user steering: upstream expected-failure annotation

This replaces the preceding Incus patched-package adoption/experiment proposal.
User wants upstream configurations tested and explicitly permits expected failure;
root selects the existing mechanism. I4's source/patch preparation remains
investigation evidence only. Do not ship or build custom cowsql for this change.
Rich's separate I1 brief is unchanged.

**One implementation path:** `tests/suite/incus/arch.nix`. Inside the existing
`tests` entry with `version = "latest"`, add only the annotation and explanatory
comment below. No parent-level flag, other distribution/version, common base,
runner classifier, package guard or new framework changes.

```nix
      # Temporary upstream Arch/latest incompatibility: cowsql 1.15.9 expects
      # WAL headers first, but SQLite 3.55 writes page data first. Incus
      # 7.7.0-1 aborts in cowsql's vfsWalWrite. Test unmodified Arch packages.
      # Remove this flag when upstream packages fix the incompatibility:
      # a fully successful script is unexpected and fails CI while marked.
      # https://github.com/lxc/incus/issues/4622
      # https://github.com/cowsql/cowsql/issues/51
      # https://github.com/cowsql/cowsql/pull/50
      expectFailure = true;
```

Commit rationale must state this is a temporary expectation for the observed
Incus7.7.0-1/cowsql1.15.9-1/SQLite3.55.0-1 callback-order incompatibility, confirmed
also on staging-only640 without the kernel feature. Cite the same upstream
references and remove condition. Suggested subject:
`tests/incus: expect the upstream Arch latest failure`. Preserve normal hooks,
one coherent owner and original merged/deployed refs; no automatic integration.

**Verified contract and limitation.** Held immutable f92's
`tests/suite/incus/base.nix:268` maps each version to its own test script and
forwards `test.expectFailure or false` at272. The descriptor preserves that field
through `test-runner/nix/lib.nix:92`. A true flag reverses only the script's
expected outcome (`test_script_result.rb:28`); the script still runs its real
setup, preseed300, later assertions, diagnostics when present, and cleanup.
A full success is unexpected: executor730 logs `unexpectedly succeeded`,
467–479 lists `incus/arch#latest` under unexpectedly successful scripts,
evaluator578 and TestResult27 make the parent unsuccessful, and CLI76–78 raises
for unexpected results. Thus CI signals that the annotation needs removal; it
does not automatically edit the registration. For this per-script flag, the
parent `test-result.txt` may say `unexpected_failure`, not the literal
`unexpected_success`; the successful script/failed aggregate are the contract.

This mechanism accepts ordinary failure anywhere in the whole Arch/latest
script, not only the cowsql assertion. It can therefore mask a different
ordinary failure or leave the flag in place if preseed recovers but a later
assertion fails. State that limitation; preserve the owning logs and inspect
changed failures. Preparation failures and detected guest kernel failures are
not waived. Do not add a custom exception matcher or weaken assertions to make
the annotation narrower than the supported interface.

**I4 implementation/check boundary after root release:** use an isolated feature
topic at the root-selected current source. Confirm the above interfaces remain
unchanged there. Reuse the held declared quick-check environment and ordinary
ci configuration/constructor. For metadata, the existing
`test-runner/nix/evaluate-tests.nix` supports `mode=testsMetaOne`,
`testPath=incus/arch`, `repoRoot=<actual candidate>`; run the retained ordinary
`nix eval --impure --json --file <candidate>/test-runner/nix/evaluate-tests.nix`
invocation with those `--argstr` values and its original ci configuration inputs.
Verify `testScripts.latest.expectFailure=true`, unchanged parent expectation,
other scripts/distributions and selection. Use the same held actual selected
descriptor/render route and `ruby -c` to establish that executable Ruby is byte
unchanged, with no build/kernel realization or new test selection. Run normal
nixfmt/hooks. Existing unchanged classifier evidence/specs in
`test_script_result_spec.rb:17`, `executor_spec.rb:782`,
`test_evaluator_spec.rb:602` and preparation CLI specs cover this behavior;
reuse their accepted scope, add no mirror test or confidence-only suite rerun.

One focused final-source/history review follows committed quick checks before
any long CI. Existing640/66/ordinary evidence is sufficient to justify the
annotation; no fresh native run solely to reproduce the timeout. Root owns any
later ordinary CI/publication/integration release. Upstream package recovery
requires removal of this flag and a genuine full selected success, never a
timeout increase, preseed bypass or permanent custom package. D changed only
design.md; no source/native/API action. COMPLETE/PARKED/FREE.
