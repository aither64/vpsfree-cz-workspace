# K-I: GCC 16 and the retained livepatch producer

Source investigation by implementer2, 1 December 2026. No application edits,
compiler test, kernel/producer build or CI run was performed. Architect0 owns
the implementation decision and sufficient brief. Base/observed HEAD is
`dbd38e95490e319f0042302c1baac101c5b490b8`; other owners are editing the shared
feature worktree, so this is not a final-head configuration receipt.

## Finding

The old fix reached the ordinary kernel patch phase but never reached the
producer's root source tree. This explains the final old-branch CI result;
it is not evidence that a different cast patch or disabled hardening is needed.

Old OS commit `7d58228a64f4d5af44cb72206e84552442495bb6` adds the adapted upstream
`905c559e51497b8bfdbb68df8be56d2f70f0de8e` cast repair to `kernelPatches` for GNU
GCC >=16, Linux 6.12 through the then-inspected 6.12.118. `manual-config.nix`
applies that list. But `mkConfiguredTarget` in `os/livepatches/lib.nix:300`
binds both `identity.kernelSource` and `targetBuild.source` to **raw** `kernel.src`.
It transports the compiler, configuration, dev output and native inputs, but no
effective patches or source-preparation hooks.

`os/packages/livepatch-module/default.nix:173` unpacks that archive, renames its
root to `src`, copies `targetBuild.dev/.` into `src`, installs config/symvers and
the linker script, copies builtin ZFS separately, and invokes kpatch with
`-s src`. The dev copy puts its prepared source under
`src/lib/modules/<version>/source/`; it does not overwrite root
`src/scripts/gcc-plugins/gcc-common.h`. kpatch then builds the original tree
before applying livepatch payloads. The payload/framework series is not the
kernel package's patch series.

[P0's retained final failed log](P0-ci-45278465579.log):1743 shows ordinary
Linux 6.12.113 `/nix/store/wdj53zpp907kvgkrmwxzyb18hcrv0d3s-linux-6.12.113.drv`,
then builtin-ZFS kernel
`/nix/store/6495hzzv57xjp9wdvh4d3rzbppap3crm-linux-6.12.113.drv` advancing to the
actual producer. At line 1749 producer
`/nix/store/h18xma2g3idxm9d8rkwlyan2s7aqp0zy-lp_612113_1_85513dcd7db3-1.drv`
fails: raw `gcc-common.h:341` expands missing `CONST_CAST`, while compiling
`scripts/gcc-plugins/stackleak_plugin.so`; output count is zero. Its intended
output was `/nix/store/69b3mvpb6h5j55x4bhnx4vp4hq65y6c1-lp_612113_1_85513dcd7db3-1`.
No successful final producer or qualification is implied.

## Exact source and toolchain graph

P1's primary release input is nixpkgs
`3fdd4fc17f987c7eff63ee7f0bc376e8eb90e495`, evaluated source
`/nix/store/dyjaivkgq8glk8d53yzhsyga142qyfpz-source`.

| Target | Linux revision | Archive-byte SRI | Raw source path |
| --- | --- | --- | --- |
| Retained livepatch 6.12.113 | `1dfea587406b7dd79973831d1677fb2418e5e9aa` | `sha256-IvyBosmZkpWxAK4Bz0sQ+RBwUQZwN+GtBxwjBY1lAdQ=` | `/nix/store/b5nw0gv1gqqlflc4mb6gd7fwa323nxi8-1dfea587406b7dd79973831d1677fb2418e5e9aa.tar.gz` |
| Selected stable 6.12.120 | `51d3bf4c5324ac7d915770e82bba230dcd67959d` | `sha256-TsKx9JuHExFiZ40YfscNXNoU1I4XPx6KPv6NKm/Nsxc=` | `/nix/store/cmm7hchgbbhckfgci7zn1lrnl5fg9cyq-51d3bf4c5324ac7d915770e82bba230dcd67959d.tar.gz` |

Both archives already exist locally. Both Git trees have identical affected
inputs, read with lazy fetching disabled:

| Input | Git blob | SHA256 |
| --- | --- | --- |
| `scripts/gcc-plugins/gcc-common.h` | `70c67061cc448b2f0fbdfd7e2961839ae4ea51e0` | `09338f6b42709fd48e9dd696ba6580864faaa6cfe7df7b5601d0751bd0182cf2` |
| `scripts/gcc-plugins/stackleak_plugin.c` | `d20c47d21ad8352973c93ccefc7b0931e93de545` | `7dbd1ad2b52f2f3be76129d93daaca72cde8c9b31120d5ba484ba8a58003b12e` |
| `scripts/gcc-plugins/Makefile` | `320afd3cf8e8212157ed0711cdb6b11d249555c9` | `11c67195f84dd8cefb4235c16d38f6eeb6cd456488c93487e860038bd418bec2` |
| `include/linux/compiler-version.h` | `573fa85b6c0cd314dfeec66e8c77342798aa7e62` | `ac920528afa7f525956535f1ad94dfd4ce5ed6e516b21cd4ca83b7e674cb9fad` |

The identical header still uses `CONST_CAST_GIMPLE(X) CONST_CAST(gimple,(X))`
at line 341. Current `common-config.nix:489` enables STACKLEAK below 6.18.
Therefore merely extending the old cutoff is necessary for ordinary 6.12.120,
but insufficient for producer preparation.

Non-IFD evaluation against the exact release input gives GNU GCC 16.2.0:

- Wrapper: `/nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0`;
  derivation `/nix/store/8psyrzl22i7faxz8bpi112wmxg3658ny-gcc-wrapper-16.2.0.drv`.
- Compiler: `/nix/store/rad3vm43l3zqnyzz9szga2gf0i09f2px-gcc-16.2.0`;
  derivation `/nix/store/pwn7qrxpmd7y91k04c5ppf0d5d1dxg7q-gcc-16.2.0.drv`.
- Matching target plugin headers are that compiler's
  `lib/gcc/x86_64-unknown-linux-gnu/16.2.0/plugin/include`.
- Matching GMP development input:
  `/nix/store/haw1m5w02mq8kfk0x0fxwl9jmr511ws0-gmp-with-cxx-6.3.0-dev`.

Those exact compiler/GMP outputs are not local. Do not silently use the other
cached GCC 16 or substitute GMP headers. P0's earlier focused pass used another
wrapper and substituted same-version GMP headers; its raw log is absent after
the source initiative moved to archive. P0's recorded result remains historical.

`kernel.stdenv.cc` enters target identity and is prefixed onto the producer PATH.
kpatch selects `${CROSS_COMPILE:-}gcc`, checks it against target vmlinux, and
invokes make with kpatch-cc wrapping CC. Linux's plugin Makefile obtains plugin
headers from **CC** (`-print-file-name=plugin`) but compiles the plugin with
HOSTCXX. A focused test must use the exact corresponding GCC/G++ pair.

Kpatch remains 0.9.11, upstream commit
`bea635fbbeb11c5f0f5c0d4ffce34c2e9d2e8a6a`, source NAR
`sha256-bVoNNtzNGCd1+8RmxDeLPr/6g4KdYmDFuCmJYET5AIU=` with the existing six
OS patches. Evaluated source is `/nix/store/xdvj0vn3dal8rc68gs1a756nqyppr1c7-source`.
The local cached kpatch derivation `xvhb3bijwd0fdfvpgh033m3ipm2ij1ds-kpatch-build.drv`
binds that same source and six patches; its script was read, not executed.

Current ordinary effective patches (before K changes) are bridge-STP helper and
`randstruct-provide-seed-5.19.patch`. Current `postConfigPatches`, source and ZFS
records must remain intact. Both target kernels pair with ZFS
`481845fca6ae3f61ca2262c1a5693a58ae364650` and `zfs235-free-account.patch`.

## Smallest complete preparation recommendation

Do not treat `kernel.dev/.../source` as a full tree: `manual-config.nix:336-385`
removes drivers and ordinary C files, preserving headers, linker scripts,
Makefiles and the entire scripts directory. Cached .113 and .120 dev outputs
both lack `fs/nfs/client.c`; they were built with GCC 15.3 and are not this
release-26.11 target's prepared-source/compiler evidence.

The ordinary kernel also changes source outside its patch list:

| Phase | Existing transformation |
| --- | --- |
| `prePatch` | Copy builtin ZFS first; strip FHS tool paths from Makefiles/install scripts; preserve or disable build-id according to the actual feature; patch ld-version script shebang. |
| Effective `patches` | Named kernel patches, deterministic-randstruct patch and any effective post-config patches, in original order. |
| `postPatch` | Pin depmod; exact existing seed substitution using source/config identities; patch scripts and architecture install shebangs. |

Recommendation for architect approval: carry evaluated `kernel.patches`,
`kernel.prePatch`, `kernel.postPatch` and any `patchFlags` through `targetBuild`.
In the producer's freshly unpacked root, before the dev/config/symvers/header
overlays, invoke the existing stdenv `patchPhase` in a subshell with those values.
It already handles patch decompression and pre/post hook order. Remove the
producer's duplicate late builtin-ZFS copy, because the inherited prePatch
performs it before applying patches. Preserve the existing configured compiler,
native inputs, module checks and livepatch payload/framework ordering.

Run this in a subshell with `cwd=$KERNEL_SRCDIR` and `sourceRoot=$PWD`, after
making the unpacked tree writable. Keep `src` as the raw archive identity used
when evaluating the target hooks; do not replace that identity with the working
directory. The hook strings already contain the evaluated builtin-ZFS, kmod,
source/config and seed values; the only additional shell variables they use
are loop locals (`mf`, `i`). They do not require kernel `buildRoot`, make flags,
generated headers, `.config` or any configuration/build phase to have run.

The execution shell must have stdenv's `runHook`, `patchPhase`, `patchShebangs`
and `substituteInPlace` functions. Its initial tools supply Bash, GNU patch,
find/sed/coreutils and supported patch decompressors; inherited kernel native
inputs supply Perl/Python and the ordinary script dependencies. Keep those
inputs in their original order before producer additions. `patchShebangs` uses
the available PATH for these local files, so source checks must compare resolved
interpreter paths with ordinary preparation as well as script content. Current
kernel sources declare no custom `patchPhase`, `patchFlags`, `prePatchHooks` or
`postPatchHooks`; explicitly test that boundary rather than silently dropping a
future custom phase/hook array. Standard patchPhase invokes pre/post hooks once;
do not also run those strings independently. No blanket shell environment
capture or new prepared-source derivation is needed.

This reuses actual package preparation without a full-source store output,
generic/manual-config rewrite, producer-only header substitution or new framework.
The final implementation must also account for an explicit custom `patchPhase`
if an externally supplied supported kernel overrides it; do not claim that
pre/post hooks plus a list reproduce arbitrary custom phases. Current selected
package uses the standard phase. Synthetic test targets need honest empty
preparation defaults; real targets must retain actual preparation.

Carry the old attributable cast patch once, gated on GNU GCC >=16 and reviewed
6.12 sources including .120. Do not change catalog versions, selectors,
STACKLEAK/randstruct policy, numbered release payloads or identity validation.
H owns generic/manual metadata; K's proposed edits are Linux default/patch,
livepatch target transport/producer and their focused existing tests. Obtain the
lead's overlap window before any shared-file edits.

## Focused release proposal, cost and stopping conditions

1. **Quick source/eval assertions:** prove targetBuild preparation is the final
   configured kernel's effective preparation, including post-config patches;
   source/compiler/config identity remains bound; ordinary and producer paths
   contain the same GCC patch for .113 and .120, while GNU GCC15/6.18 selection
   stays unchanged. Use existing livepatch eval fixtures. Expected seconds,
   with IFD disabled. Full config-path eval is currently blocked by P1's missing
   `stdenv.hostPlatform.linux-kernel` metadata, owned by H; source/compiler/patch
   field eval succeeded. Re-evaluate the exact configured target after H settles.
2. **Faithful preparation check:** run the actual released preparation body
   only, using each exact raw archive and evaluated hooks/patch list. Stop
   before kernel configuration, make prepare, kernel build or kpatch execution.
   Assert both casts in the root header, package patch effects in full C
   sources, ZFS-before-patches ordering and relevant Makefile/script transforms.
   Compare the ordinary and producer prepared files at that boundary, not the
   nested dev source and not an independently hand-patched header. Expected
   tens of seconds to a few minutes for two 246 MB archives. Delegate if
   uncertain/over one minute; no cold dependency build is authorized.
3. **Single-plugin red/green:** after exact compiler/GMP cache acquisition is
   separately admitted, use Linux's real plugin flags from its Makefile:
   `-shared -fPIC`, target plugin include, `-include compiler-version.h`,
   `-fno-rtti -fno-exceptions`, unwind/debug and warning flags, with the exact
   target G++ in C++ mode. Compile raw STACKLEAK expecting the known CONST_CAST
   error, then compile prepared STACKLEAK and load it with the same target GCC
   on a trivial kernel-style C input. Use each version's proper PLUGIN_VERSION.
   Expected under one minute once inputs exist. A failed/missing input or a new
   diagnostic stops this focused check for diagnosis; no fallback compiler,
   header substitution, kernel/producer build or broad retry.

The source/path assertions plus one real compiler boundary are the smallest
first gate. They cannot establish emitted livepatch closure, full producer
success, kernel runtime or qualification. Those remain later exact-final-head
checks after implementation, quick checks and independent review.

## Provenance and remaining gaps

P0/P1 were read as references. Source sensitivity marker was absent in its
existing authority directory before retention; the source is ordinary. Current
source session location is `archive/2026-11-22-vpsadminos-nixpkgs-2611`; no source
session files, worktrees, refs, settings or runtime were changed. No Linux ref
or fetch was requested. A bounded Git inspection became slow during partial
clone object classification and was interrupted/joined; the needed local header
blobs were subsequently read with lazy fetching disabled.

Gaps: architect approval and exact implementation brief; H's final configured
package identity; exact compiler/GMP substitute availability; source-preparation
and compiler checks not yet run; full producer and qualification not run.
No migrations/history changes. K-I is ready for acceptance; capacity available
after lead acceptance or explicit parking, with implementation still requiring
release.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/)
