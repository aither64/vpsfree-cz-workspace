# Retained store objects

`retained.nix` materializes admitted original store objects without importing
their old package set or copying their contents to replacement output paths.
It is a generic mechanism for tool and artifact records. It does not provide a
compiler adapter or a kernel package interface, or establish historical build
provenance.

Import it with `{ lib; pkgs ? null; }`. `validateRetainedRecord record` and
`retainedRecordMetadata record` return the validated plain record. They inspect
schema, types, context-free JSON data, top-level store-root strings, the complete
declared reachable reference graph and normalized artifact paths. They do not
force `pkgs`, probe the store or contact a cache. Saved NAR evidence is checked
for structure; capture/admission must verify it against actual objects.

A schema 1 record contains `id`, `system`, nonempty `roots`, `artifacts`,
`closure` and opaque `metadata`. `roots` maps logical names to original
top-level store-object strings. `artifacts` maps names to
`{ root; relativePath; }`, where `root` names a declared root and an empty
`relativePath` denotes that root itself. Other relative paths must have no empty,
`.` or `..` components. `closure` maps every reachable object to
`{ narHash; narSize; references; }`, with no unrelated objects. Kind-specific
profile/kernel validation belongs to the consumer.

`retainStorePath path` attaches opaque Nix dependency context to one original
store-root string. `materializeRetainedRoots { record; }` checks the current
`pkgs` system and returns `{ root; roots; artifacts; }`. `root` is a genuine
`pkgs.linkFarm` derivation with links under `roots/` and `artifacts/`; its build
also checks that declared artifact children exist. The maps preserve the
original referents and their opaque root contexts. The wrapper's derivation and
output are separate from the captured objects. Retain the returned `root`
through an actual system output or GC root; evaluation and passthru alone do
not keep objects alive.

`appendContext` may ensure or substitute objects during explicit materialization,
including pure evaluation. A cold offline store cannot supply missing objects.
An admitted input-addressed closure needs authorized substituters, trusted
signatures and complete recursive availability. The helper does not grant cache
trust, verify signatures itself or reconstruct unavailable originals. Audit
derivers in metadata are plain strings and are not rooted as build dependencies.

Run the focused checks from the repository root using its prepared Nix shell:

```sh
nix develop --command python3 -B os/packages/kernel-build-tools/tests/test_retained.py
```

The tests build harmless marker objects and small link farms, using the current
locked repository nixpkgs input. They use ordinary pure flakes for the consumer;
only bootstrap discovery of that locked input uses an impure `getFlake` call.
`KERNEL_BUILD_TOOLS_NIXPKGS` can supply the already resolved source path instead.
No production profiles, machine data or kernel builds are used. Temporary
fixture sources, signing keys, file caches and isolated stores stay outside the
repository. Tests never delete live-store objects or GC roots.

The isolated local-store checks exercise signed file-cache substitution and
prepared offline context resolution, plus refusal of an untrusted cache and a
missing recursive child. They do not certify another daemon's cache policy,
execute tools inside an isolated `/nix/store` mount, establish cache durability
or qualify compiler/kernel adapters. Those remain explicit admission checks.

## Tool profiles and explicit capture

`profile.nix`, imported with `{ lib; }`, exports
`validateKernelBuildToolProfile`, `kernelBuildToolInstanceId` and
`readKernelBuildToolProfiles { profilesDir; }`. A supported profile unit returns
exactly `{ schema = 1; profileId; record; sourcePaths; }` from its regular
`default.nix` function taking `{ lib }`. The retained `record.id` equals
`profileId`. The moving names `current`, `default` and `experimental-current`
are not supported immutable profile IDs.

Every tool record declares `cc`, `bintools`, `buildCC` and `buildBintools` artifact
roles, each mapping an original top-level wrapped-tool root with an empty
relative path. Root labels are arbitrary; native roles can share an original.
Additional unwrapped compiler, libc, runtime, setup and helper roots are allowed.
The initial supported platform is native `x86_64-linux`.

Tool metadata requires `kind = "kernel-build-tools"`, explicit `buildPlatform`
and `hostPlatform`, and `capture = { nixpkgsRev; nixpkgsNarHash; attributes;
derivers; }`. Capture provenance records the exact public locked input, selected
attribute labels and each root's original derivation string, or `null` when it
is unknown. These strings are audit data, not runtime dependencies. The instance
ID is the lowercase hexadecimal result of
`builtins.hashString "sha256" (builtins.toJSON validatedPlainToolRecord)`.
The profile label alone does not establish that identity.

Profile ownership lists all regular files under
`os/packages/kernel-build-tools/profiles/<profileId>/`, including `default.nix`
and every imported receipt or pin file. Paths are repository-relative, sorted
and unique. Discovery checks
directory/ID agreement and the actual source tree, refusing missing markers,
symlinks, extra files and mismatched ownership. It reads source data only and
does not materialize unused store roots. Profiles must be self-contained and
must not import another profile or mutable package set. This is a trusted-source
admission and review requirement; the validator is not an arbitrary Nix-code
sandbox or import analyzer.

Capture is a separate maintainer operation:

1. Select the exact public locked `pkgs` input and inspect the intended tool
   outputs. Required objects must already be valid locally. Any realization or
   cache preflight is a separate explicit operation.
2. Evaluate `capture.nix` with `{ lib; pkgs; }`, then
   `{ profileId; nixpkgsRev; nixpkgsNarHash; tools; helpers ? {}; }`. `tools`
   explicitly maps the four required roles to `{ package; attribute; }` values;
   `helpers` adds named genuine packages in the same form. There is no tool
   default. The expression records real wrapped/unwrapped/libc outputs and
   available public wrapper traits, producing a plain specification without a
   closure. Save that JSON outside the supported profile registry.
3. Run the local operation from the repository root:

   ```sh
   nix develop --command python3 -B tools/capture-kernel-build-tools.py \
     --spec /tmp/tool-spec.json --output /tmp/tool-record.json
   ```

The operation checks local validity and queries the complete recursive NAR and
reference graph with substitution disabled. It compares declared derivers with
local registry data and verifies object contents against Nix's registered hashes.
It checks that declared artifacts exist and hashes existing wrapper `nix-support`
files into `metadata.observedSupportFiles`. The output is replaced atomically only on
success; an invalid or unavailable input leaves an existing output unchanged.
It never builds, repairs, substitutes, changes cache trust or reads a running
machine's kernel or system closure.

`metadata.observedTraits` and setup-file hashes are an audit inventory for later
adapter qualification. They do not prove that current stdenv setup reproduces
the original wrapper behavior. Registered hashes establish local content
correspondence. Trusted cache signatures and historical source-to-binary
provenance require separate evidence. Capture from today's public input does
not establish the originally deployed toolchain of an older kernel. Admission
also requires that provenance and the actual compiler/kernel consumer checks.

Run the bounded public capture/profile checks with:

```sh
nix develop --command python3 -B os/packages/kernel-build-tools/tests/test_profile.py
```

The tests use available public current tools, retain large recursive records only
in temporary fixtures, and remove their profile source unit before repeating
materialization/identity checks. They do not build a compiler or kernel or admit
a production profile. The generic signed-cache/offline checks remain in
`test_retained.py`.

## Native GNU link adapter

`default.nix`, imported with `{ lib; pkgs; }`, exposes the pure profile helpers
and `resolveKernelBuildTools { profile; }`. Resolution materializes exactly that
self-contained profile record through the generic retained-record helper and
passes it to
`adapter.nix { lib; pkgs; } { profile; retained; }`. It does not look up a moving
default or import the profile's old source directory.

The adapter accepts native GNU `x86_64-linux` only. It requires the
recorded wrapper traits, exact original compiler/binutils/unwrapped/libc/dev
artifact relationships, and structural support-file hash/size evidence. It
checks the supplied materialized roots, artifacts, contexts and genuine root
entries against that same record. Target/build compiler originals must alias, as must
target/build binutils originals. Differing native instances and cross or Clang
toolchains need separate qualification and are refused by this branch.

The returned descriptor contains `profileId`, the canonical `toolInstanceId`,
`mode = "retained"`, the plain `record`, the root retaining original objects,
genuine `cc`, `bintools`, `buildCC`, `buildBintools` views, a replacement `stdenv`
from the supplied current `pkgs`, and native `buildPlatform`/`hostPlatform`. The
mode describes materialization, not production admission. No qualification flag is added to
the immutable record.

Each tool view is a small new derivation linking the original payload, including
`bin` and `nix-support`, without regenerating wrapper scripts or flags. Its
`outPath` and `drvPath` are its own. Its
`kernelBuildToolReference = { schema = 1; role; toolInstanceId; original; }`
passthru binds the corresponding original root with its dependency context.
Linked unwrapped and libc/dev facets are also genuine new views. They do not pretend
to be outputs of the original derivation. Only observed required traits are
exposed; absent version/helper traits are not guessed or copied from today's
compiler package.

During realization, each view verifies every declared original `nix-support`
file's bytes and size, plus `orig-cc`/`orig-bintools` and
`orig-libc`/`orig-libc-dev` relationships.
A missing or changed required file fails the view build. Original setup scripts
remain unchanged, including their original absolute `NIX_CC`/`NIX_BINTOOLS`
exports and propagated dependencies. `pkgs.overrideCC` supplies current stdenv
setup machinery with the selected compiler view. That new setup/input graph is
adapter provenance, not a reconstruction of historical build behavior.

The replacement stdenv preserves every `disallowedRequisites` exclusion in its
original order, including duplicates. It validates that each entry is a resolved
store-root path, then removes dependency context from these exclusions so they
do not pull forbidden bootstrap objects into the build. The output exclusion
check stays active. Compiler, libc, setup and artifact dependencies keep their
original context. The supplied `pkgs` and retained record remain unchanged.

For the focused native proof, explicitly supply an existing public capture:

```sh
KERNEL_BUILD_TOOLS_TEST_RECORD=/tmp/tool-record.json \
  nix develop --command python3 -B os/packages/kernel-build-tools/tests/test_adapter.py
```

The test never captures a replacement record. It first inspects an offline
dry-run and refuses unexpected dependency, compiler or kernel builds. It then
checks tiny real C and HOSTCC compilation/linking/execution, GNU assembler and
binutils commands, hostile ambient tool names, original executable/setup
referents, recursive roots and support-mismatch refusal. These checks cover
the supplied record and the exact current adapter/stdenv input graph.
It does not qualify a kernel, kpatch, a historical toolchain or production cache
availability. Metadata enumeration remains independent of this materialization
and build path.

## Native GNU candidate recipe

`recipes/gnu-compat.nix { lib; pkgs; nixpkgsSource; }` constructs packages for one
native `x86_64-linux` C/C++ candidate: GCC 14.3.0 and GNU binutils 2.44 with Gold.
`gnu-compat-sources.nix` records public release URLs and checksums, plus the
pinned nixpkgs recipe-file hashes. The supplied `pkgs` must come from that source.
The recipe defines new build provenance. It does not identify the tools that
produced a historical kernel binary or admit a supported profile.

The result contains genuine `cc`, `bintools` and `stdenv`, native aliases
`buildCC`/`buildBintools`, and `unwrapped.{cc,bintools}`. Binutils uses the current
native stdenv. Wrapper constructors explicitly use construction tools, libc and
helpers from the supplied locked `pkgs`. A wrapper over its existing compiler
and the candidate binutils supplies the GCC build stdenv; the final wrapper uses
the new GCC and the same binutils. Both native `--with-as` and `--with-ld`
selectors point to that candidate wrapper. Replacement stdenvs preserve positive
inputs and normalize only the ordered negative exclusions as described above.

The recipe guards all adapted GCC version checks and metadata, the pinned
patch lists, native prefix and output shape. It requires patch application
without fuzz and disables compiler bootstrap, multilib and PGO. Changed source
shapes or unsupported native traits fail rather than selecting another recipe.

The recipe checks the original ordered eight-patch binutils and six-patch GCC
selections, plus the hashes of three original patches, before selecting local
context ports:

- [Deterministic output](recipes/patches/binutils-2.44-deterministic.patch)
  preserves the flag assignment and its insertion point.
- [AVR size reporting](recipes/patches/binutils-2.44-avr-size.patch) preserves
  the original source changes and the other nine hunks, retaining the existing
  `-f Ignored.` help line as context.
- [RISC-V sys-dirs](recipes/patches/gcc-14.3.0-no-sys-dirs-riscv.patch) preserves
  the removal of implicit host startup-file search directories and the empty
  `STARTFILE_PREFIX_SPEC` replacement.

The other six binutils and five GCC patches retain their original bytes and
positions. The local ports change context without changing patch semantics.

The GCC series appends a seventh, local
[libsanitizer compatibility patch](recipes/patches/gcc-14.3.0-libsanitizer-termio.patch).
It moves `struct_termio_sz` into the existing Linux-header translation unit,
where `sizeof(struct termio)` uses the real kernel type under the existing
platform guards. The extern declaration and all four ioctl users remain intact.
This is a local change for the supported native recipe, with no claimed upstream
commit or qualification of other platforms.

The recipe checks the pinned builder file and the original context-free,
6409-byte `preUnpack` body before changing its optional `libc-ldflags-before`
read to check file existence. Required reads, role handling and all other hook
bytes remain unchanged. The audit records the resulting hook separately from
the guarded original. The native source/setup check covers the absent-file
case; it does not exercise a present optional file.

Supply the independently verified current locked nixpkgs source path to the
metadata checks from the prepared repository environment:

```sh
KERNEL_BUILD_TOOLS_NIXPKGS="$publicNixpkgsSource" \
  nix develop --command python3 -B os/packages/kernel-build-tools/tests/recipes/test_recipe.py
```

`tests/recipes/preflight.nix` exposes plain `audit` evidence and five
`buildOutputs`: unwrapped GCC/binutils, their genuine wrappers and final stdenv.
The tests evaluate and instantiate metadata, then inspect the seven local
constructor nodes; they do not realize or substitute outputs.

`patchChecks.binutils` uses standard `applyPatches` with current `stdenvNoCC`.
`patchChecks.gcc` derives from the corrected GCC package, retaining its actual
build stdenv, dependencies and complete `preUnpack`, `prePatch` and `postPatch`
hooks. Both use the selected archives, complete patch lists and zero-fuzz flags.
They run only unpack, patch and source-copy install phases. They do not run
configure, compilation, GCC installation hooks, fixup or install checks. The tool
recipe continues to use the original archives.

The GCC check has one `out` output with `outputLib = "out"`, so its RPATH flags
refer to the check output instead of the real GCC library output. It exercises
the real setup and source phases within that limit; it does not establish full
build-environment equivalence. Archive verification, compiler execution,
retained capture and adapter behavior, and kernel/older-boot qualification remain
separate checks.

Graph ancestry does not establish which dependencies need building, and cache
metadata alone does not establish complete closure availability. Leave the
previous selection unchanged until those checks and admission are complete.
