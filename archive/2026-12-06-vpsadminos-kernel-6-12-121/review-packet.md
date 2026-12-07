# Linux 6.12.121 — final review packet

Assembly owner: implementer3, package A1. This is local review evidence, deliberately
Git-ignored and untracked. Do not force-add, publish, or copy sensitive reference
content into tracked records. The exact local `/review-packet.md` rule and both
ignored/untracked conditions were verified before writing.

**Status: complete for lead packet acceptance and final review assignment.**
Lead accepted S1/C1/P1 at the committed heads below; all intended changes are
committed and quick checks passed. Corrected direct CI identities are included.
No pre-review owner deliverable is missing. The lead checks completeness and
invokes reviewer0; A1 has not invoked review.
This packet records owner evidence; assembly performs no product investigation,
edits, checks, builds, commits, pushes or early review.

## Request, acceptance and limits

Initiative: `2026-12-06-vpsadminos-kernel-6-12-121`.
Read the complete user request in [plan.md](plan.md#goal), current
[state.md](state.md), and accepted architect [design.md](design.md). The design
is also ignored/untracked. The named source session is sensitive and remains
read-only; product source derives from independently public canonical objects.
The design does not expand the user request.

Replace stable 6.12.120 with released 6.12.121, preserving the complete downstream
stack and adding the accepted virtual-affinity short-buffer correction natively
to both native and IA32 syscall paths. A short userspace buffer succeeds only
when it holds the target's full virtual mask; insufficient buffers retain EINVAL.
Retain wide-copy/zeroing/EFAULT semantics, helper contract, PID namespace/LSM
authority and ordinary-host behavior, with no host-only bits or uninitialized
bytes exposed. Retain the old exact-version contracts and livepatch releases.

Acceptance includes one unambiguous ordinary-CI
`kernel/cpu-view/short-affinity@6.12.121` selector, native and real IA32 raw probes,
virtual topology/quota and host controls, exact source/release/no-livepatch
identity, module compatibility and paired builtin/external ZFS integrity. Quick
checks precede independent review; long qualification follows review. Exact
source/config/toolchain/ZFS identities govern cache and result reuse.

Explicit user non-goals: no default/series merge, production deployment or
activation, old-livepatch relabel/reuse/retirement, bespoke workflow or
qualification-only hiding of coverage, general product-documentation test
inventory, speculative framework, or mutation/takeover of the reference session.
Session lifecycle actions are not authorized. OS integration requires separate
explicit approval. The existing Linux publication exception is publication on
the prescribed version branch, never described as a default merge.

## Review routing

Risk is **high**: kernel host behavior, tenant isolation, namespace/LSM authority,
user-copy semantics and module/ZFS compatibility are affected. All four lanes
apply to this one independent review:

| Lane | Required reference under `skills/mandatory-change-review/` |
| --- | --- |
| General | `references/general-review.md` |
| Architecture and repetition | `references/architecture-review.md` |
| Scope and proportionality | `references/scope-review.md` |
| Risk and compatibility | `references/risk-review.md` |

Installed skill:
`/home/aither/.local/state/dev-workspaces/codex-homes/vpsfree-cz/skills/mandatory-change-review/SKILL.md`.
A1 read the skill and all four references. Lead-selected retained reviewer:
`reviewer0`, purpose `review`, read-only, saved model `gpt-6.1-sol`, effort
`xhigh`, thread `01a24d1d-9762-7ac2-89d2-8d6c8a2b61b5`.
Live roster was verified during assembly; the lead must freshly confirm
eligibility/settings when invoking review, without overrides. Reviewer reads
the references and independently assesses the full series, final diff,
consolidation, no-migration claims, documentation routing and residual risk.
Owner conclusions below are evidence, not independent review conclusions.

## Repositories, exact ranges and source provenance

Workspace root: `/home/aither/workspace/ai/vpsfree.cz`.
Both feature worktrees are under `worktrees/2026-12-06-vpsadminos-kernel-6-12-121/`
and use branch `2026-12-06-vpsadminos-kernel-6-12-121`.

| Repository / remote / worktree | Exact review base and head |
| --- | --- |
| Linux; `git@github.com:vpsfreecz/linux.git`; `linux/` | New upstream base `9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4` → final `06c6191d104083b0d667f12bc3b7e9df20f2c397`; final tree `eabd50de24c416dd4772a32bb54363350eed1a6c` |
| vpsAdminOS; `git@github.com:vpsfreecz/vpsadminos.git`; `vpsadminos/`; target `staging` | Initial/fresh source baseline `281e8cf0263119590c931325f65b04a5ac1ebe5f` → combined final head `4e567c05bc74b9d84970605760ae2492cf73dafc`; C1 parent `262b4b7d2eee6f1523f3622f1091487f8fa2e98a` |

Linux port comparison is the complete old range
`fa3ff5a9ce6f5ada4510bda0d8b891018a0be4b7..51d3bf4c5324ac7d915770e82bba230dcd67959d`
against new range
`9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4..06c6191d104083b0d667f12bc3b7e9df20f2c397`.
The registered Linux initial base is the old packaged head; this is a replay
onto the new upstream release, not ancestry from that old downstream head.

[S0 preflight](s0-source-preflight.md#exact-refs-and-selected-predecessor) owns
authoritative annotated/peeled tags: v6.12.120 tag
`365082d7753d7bc2c5abe62252acfc50e1aaf8d7`, v6.12.121 tag
`da50981d0dc596f463670330baee92a59aa2a020`; peeled commits are the respective
range bases above. Upstream delta contains 557 commits. Native/compat affinity
syscall blobs are unchanged upstream, so 6.12.121 supplies no native correction.
Signatures exist but cryptographic tag verification was not performed.

Public behavior/import source: vpsAdminOS
`7e09ce8109683e7b16ce8b6b65672a1699a07427`
([public commit](https://github.com/vpsfreecz/vpsadminos/commit/7e09ce8109683e7b16ce8b6b65672a1699a07427)).
S1 identifies public affinity patch `243846693169adda697bd0c1661aa52b80affa2f`;
C1 identifies original Go blob `93c47141d68c7be2531c07392fdd8fe312d8c3e3`.
Owners imported public objects from canonical repositories, never peer checkouts
or private records. Native source excludes producer wrapping, compat-body
renaming, GCC livepatch pragmas and source-position balancing.

## Whole history, final diffs and consolidation

The authoritative **all 50 old/new logical owner rows** are retained, without
duplication, in [S1 complete correspondence](s1-source-review.md#complete-correspondence).
Its [complete range-diff](s1-source-review.md#complete-range-diff) includes every
owner, and [carried-source inventory](s1-source-review.md#final-carried-source-file-inventory)
lists the final downstream file changes. S0 retains the
[complete old commit list](s0-source-preflight.md#complete-generated-old-range).
These are the packet's complete Linux series inventory, not a subject-prefix
subset. Both downstream ranges contain 50 linear commits and no merges.

S1 conclusion: 49 owners have equal stable patch IDs, subjects and path/status/mode
maps; none omitted, upstreamed, reordered or added as an extra owner. CPU owner36
changes old `81f52e7e5c9e15e54698a47bed9008c2622b5076` to final
`1fd0f7d15175720bd6f82d917f31579d8c9026f6` at **v37**. First22 replay identities
are retained exactly. The correction stays within `kernel/sched/syscalls.c`,
`kernel/compat.c` and `include/linux/sched.h`. Public parallel 6.18 owner
`7a4ebd109a8bbf97893b824101b59d73ab666470` establishes maintained v36 lineage;
its unrelated 6.18 semantics are not imported. The final owner retains the
6.12 v20 implementation plus the requested correction, accurate authorship and
explicit parallel-line history provenance.

S1 folds all native/style fixes into that logical owner. Preliminary amend
`de25003eb65c451f14b1a571ebb14607ffe3f7c3` is not tree-equivalent to final and
is excluded. Recovery backups/journals stay outside final ancestry; no fixup,
squash, WIP or repair owner remains. All 50 final logical patches are intentional.
See [S1 recovery/provenance](s1-source-review.md#recovery-and-history-provenance)
for the reconciled owner21/22 backups, explicit owner23 continuation, scratch
read-only alternates, canonical import/equality and stopped-command reconciliation.

C1 has one source commit:
`262b4b7d2eee6f1523f3622f1091487f8fa2e98a`
(`tests: cover native short CPU affinity on 6.12.121`) over the exact OS baseline.
It bundles retained old contracts, new native contract and shared probe because
they jointly preserve exact-version coverage and one probe interface; no workflow,
loader, livepatch payload/qualification, shared topology or general docs edit.
P1 is the separate logical catalog+stable-selector update
`4e567c05bc74b9d84970605760ae2492cf73dafc`, directly atop C1. These are the complete
two-commit OS series; no temporary P1 pin was committed. P1 changes exactly
`os/packages/linux/catalog/6.12.121.nix` and the stable selector in
`os/packages/linux/available-kernels.nix` (12 insertions/1 deletion). Final OS
tree/index are clean. OS branch push waits review, since ordinary push starts CI.

Repeated update streams: Linux source selection has one final candidate; OS
catalog/stable pin must have one final update. No input/toolchain/lockfile update
stream is intended. Owners report no superseded retained pin commits. **No
migrations**: no database, persisted format, protocol or container-state migration
is introduced or rewritten. No migration version has merge/release/deployment or
external-use provenance to preserve. Reviewer must independently conclude whether
obsolete history, repeated streams or migration issues remain across final ranges.

Exact diff access (commands supplied for review; A1 did not execute them):

```sh
GIT_NO_LAZY_FETCH=1 git --git-dir=/home/aither/workspace/ai/vpsfree.cz/repos/linux.git log --reverse --format=fuller 9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4..06c6191d104083b0d667f12bc3b7e9df20f2c397
GIT_NO_LAZY_FETCH=1 git --git-dir=/home/aither/workspace/ai/vpsfree.cz/repos/linux.git diff --no-ext-diff --full-index 9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4..06c6191d104083b0d667f12bc3b7e9df20f2c397
GIT_NO_LAZY_FETCH=1 git --git-dir=/home/aither/workspace/ai/vpsfree.cz/repos/linux.git range-diff --no-dual-color fa3ff5a9ce6f5ada4510bda0d8b891018a0be4b7..51d3bf4c5324ac7d915770e82bba230dcd67959d 9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4..06c6191d104083b0d667f12bc3b7e9df20f2c397
```

Complete final OS series and diff access:

```sh
git --git-dir=/home/aither/workspace/ai/vpsfree.cz/repos/vpsadminos.git log --reverse --format=fuller 281e8cf0263119590c931325f65b04a5ac1ebe5f..4e567c05bc74b9d84970605760ae2492cf73dafc
git --git-dir=/home/aither/workspace/ai/vpsfree.cz/repos/vpsadminos.git diff --no-ext-diff --full-index 281e8cf0263119590c931325f65b04a5ac1ebe5f..4e567c05bc74b9d84970605760ae2492cf73dafc
```

## Exact input, package and configuration evidence

Do not duplicate the large input inventory. Authoritative P1 evidence:
[p1-catalog-identities.txt](p1-catalog-identities.txt), with complete graph,
package layers, source/config/kernel/out/dev derivations, compiler/binutils,
builtin/user/external ZFS paths and hashes, parity, CI closure/cache trace and
prepared later commands. Baseline machine-readable receipts are
[p1-baseline-eval.json](p1-baseline-eval.json),
[p1-baseline-drvs.json](p1-baseline-drvs.json) and
[p1-baseline-zfs-parity.json](p1-baseline-zfs-parity.json).
Local `p1-inspect.nix` and `p1-ci-closure-identity.nix` are reproduction aids,
not product framework. **Baseline paths are not final .121 qualification.**

Final evaluated package/config/ZFS and actual derivation/input bindings are in
[p1-final-eval.json](p1-final-eval.json), [p1-final-drvs.json](p1-final-drvs.json)
and [p1-final-zfs-parity.json](p1-final-zfs-parity.json). Archive/source receipts:
[p1-archive-prefetch.json](p1-archive-prefetch.json),
[p1-final-selected-src.json](p1-final-selected-src.json); preservation/patch receipts:
[p1-preservation-result.txt](p1-preservation-result.txt),
[p1-final-package-patch-dry-run.txt](p1-final-package-patch-dry-run.txt).

Protected identities carried into P1:

| Input / layer | Exact identity or disposition |
| --- | --- |
| Final Linux SHA / archive URL | `06c6191d104083b0d667f12bc3b7e9df20f2c397`; `https://github.com/vpsfreecz/linux/archive/06c6191d104083b0d667f12bc3b7e9df20f2c397.tar.gz`; flat byte hash `sha256-rBATvrQYoj7zXp6rf9Sdtjl+s9wIugVYNqCzpCX20yQ=`, 246998307 bytes; never unpack/NAR hash |
| Previous archive | `sha256-TsKx9JuHExFiZ40YfscNXNoU1I4XPx6KPv6NKm/Nsxc=` |
| Root kernel Nixpkgs | `root.inputs.nixpkgs` → `nixpkgs_2`, rev `64ac961a07ffd23b52f06ae9f6e6fc84dad7906e`, NAR `sha256-ZFSdGT2a6iMRkmZY7tVc6Tuxuh2+udijk/COzwU+9Uo=`; source `/nix/store/qakjiwj73asprzx1j6zrh44va82qm9nj-source` |
| Separate impermanence input | `e4bae1bd10c9c57b2cf517953ab70060a828ee6f`; not the kernel root package set |
| Compiler / linker | GCC and HOSTCC 15.3.0, binutils 2.46; unchanged; exact wrappers/stdenv/drvs/outputs in P1 inventory |
| ZFS all modes | rev `481845fca6ae3f61ca2262c1a5693a58ae364650`, NAR `sha256-/zeZH5EJYa0zaNcbMUoeHp6UnHNAMUrjgok/VgWI88A=`, builtin/external patch `os/packages/zfs/zfs235-free-account.patch`; user/builtin/external data flow separately inventoried |
| Kernel package patches | Version-owned .120 patches empty; retain bridge_stp_helper and applicable randstruct-provide-seed-5.19.patch package layer; no feature-propagation/livepatch/toolchain expansion |
| Stable/retention | Stable moves .120→.121; unstable remains 6.18.49 with exact unchanged drvs; all seven old catalog entries and retention dates unchanged; new dateAdded `2026-12-06` is first catalog-add UTC date |

Exact evaluated final .121 paths (source realized; configs/kernel unbuilt):

| Role | Derivation | Output / dev |
| --- | --- | --- |
| Linux archive | `/nix/store/qac0jk2fp369kn6fy3gr715dg8ij30yp-06c6191d104083b0d667f12bc3b7e9df20f2c397.tar.gz.drv` | `/nix/store/n75rbm5nawhsfkhc6m3ky6y7p3lp640h-06c6191d104083b0d667f12bc3b7e9df20f2c397.tar.gz` |
| Stable kernel, also C1 guest | `/nix/store/xjwrl3y5b9d58lxl72xccq4n2zkprs8n-linux-6.12.121.drv` | `/nix/store/88hv7hil5bf7gcpw6q4h1mywxwwhpdqz-linux-6.12.121`; dev `/nix/store/x85pz0hj3slxbfr2rsnhlils7zl4rxa5-linux-6.12.121-dev` |
| Stable config | `/nix/store/2r2qbamnq5n4dsnjbwniwz1aff3vswa2-linux-config-6.12.121.drv` | `/nix/store/79gwq1jw8di735sg6cbk3nr24s5xr0as-linux-config-6.12.121` |
| Nonbuiltin / builtins-config kernel | `/nix/store/v5kcww6m2nalvrnhssk53ypz0zk0nka7-linux-6.12.121.drv` | `/nix/store/9qm11b6hv546gsp3rdcw3l88x95vxvlr-linux-6.12.121`; dev `/nix/store/p9v8q2mcrglgkp1wqn2bkdz77mlc1r46-linux-6.12.121-dev` |
| Nonbuiltin / builtins-config config | `/nix/store/vb0vra9x46dx9fvxwnii2wmrpgjhg6va-linux-config-6.12.121.drv` | `/nix/store/ljs5mc6m14qc77hgz80307fjsj4gw73z-linux-config-6.12.121` |

Authoritative committed-source CI identity is in
[p1-actual-ci-identity.json](p1-actual-ci-identity.json) and
[p1-committed-direct-ci-system-drv.json](p1-committed-direct-ci-system-drv.json).
At exact clean OS head `4e567c05bc74b9d84970605760ae2492cf73dafc`, both normal
`nix eval --raw .#ci-toplevel.drvPath --option allow-import-from-derivation false`
and corresponding `.#ci-toplevel-kernel-6_12_121.drvPath` passed exit0 and equal:

- drv: `/nix/store/xji67vq3dsi0467ckmvm65dy3jhd7nqp-vpsadminos-system-vpsadminos-26.05.git.4e567c0.drv`
- out: `/nix/store/4w62dh56palqnisy8zi1g33zh8ygjr2i-vpsadminos-system-vpsadminos-26.05.git.4e567c0`

Actual direct graph retains stable kernel `xjwrl3y5...` dev+out, nonbuiltin
`v5kcww6...` dev, and
`/nix/store/p2gs2sfp6nxnmqkim219a37h184s7an2-linux-6.12.121-modules.drv` out,
including both explicit dev symlinks. Earlier absolute `getFlake` system
`q9zzljxqc78vzfyz5arlyw3dizwcqpgc-vpsadminos-system-vpsadminos-26.05pre-git.drv`
proved only path-source equality and is **superseded for normal CI/cache identity**.
Kernel/config/compiler/ZFS input/output sets are proven unchanged between these
source selectors; system and security-evidence revision identity differs. No
system build or cache query follows from equality, and all P1 tool sessions joined.

The accepted correction is that prior cached configs cannot prove final generated
.121 config. After reviewed build, inspect actual `.config` plus hash for
IA32_EMULATION, COMPAT, CPU virtualization, NR_CPUS384 and relevant GCC plugins,
against exact expected config and kernel dev paths/Module.symvers/source. Same
uname alone cannot establish source/config/compiler/cache equivalence.

## Changed scope and quick verification

All results here are reported by their package owners, not rerun by A1.

**S1** complete commands, source/error matrix and results are in
[S1 quick checks](s1-source-review.md#quick-checks-and-commands) and
[control-flow evidence](s1-source-review.md#source-control-flow-evidence).
Makefile121/ancestry, all-owner patch IDs/path maps/range-diff, full-range
`git diff --check`, conflict/kpatch scan, original helper equality and both ABI
copy/raw-return/free suffix byte equality passed. Strict
`scripts/checkpatch.pl --no-tree --strict --no-signoff` on the native correction
returned zero errors/warnings/checks. Canonical/scratch tree equality, clean
index/worktree and absence of live replay state passed. No Linux hook framework
was declared; none bypassed. All source command children, including candidate
push51499, joined/quiescent, push exit0.

Source-only difficult edges remain explicit: aligned short requests now run the
LSM hook after lookup, denial maps to EINVAL; allocation failure/missing target/
nonvirtual target/high valid bit fail without copy; wrapped-large lengths cannot
qualify; actual bit positions, not popcount, bound sparse/empty masks. Original
host-sized helper errors and ABI copy primitives remain. Runtime fault injection,
LSM denial, invalid PID and sparse high-bit fixtures are not claimed.

**C1** changes exactly these eight files:

```text
tests/kernel-specific/6.12.113/default.nix
tests/kernel-specific/6.12.113/suite/kernel/cpu-view/short-affinity.nix
tests/kernel-specific/6.12.120/default.nix
tests/kernel-specific/6.12.120/suite/kernel/cpu-view/short-affinity.nix
tests/kernel-specific/6.12.121/default.nix
tests/kernel-specific/6.12.121/suite/kernel/cpu-view/short-affinity.nix
tests/suite/kernel/vpsadminos/sched-getaffinity-probes.nix
tests/suite/kernel/vpsadminos/sched-getaffinity-to-json.go
```

C1 supplied evidence directly to A1 and lead (source report
`639846dc55964f0abc50823ee9c05c5c`, milestone `dce70dd49f7340f39ff342ea655e34af`).
Raw quick artifacts are `/tmp/c1-short-affinity-20261206/`; they are disposable,
not runtime qualification. Old default registrations and entire Ruby scripts are
byte-identical to public source; only duplicate static probe packaging is factored.
The original one-size Go interface/JSON field order and semantics remain; bounded
`--sentinel`/`--fault` add optional syscall_number/buffer_hex only in new modes.

Completed C1 quick checks:

| Check | Command / result |
| --- | --- |
| Format/static probes | Declared `nix develop --offline --command bash`; gofmt and nixfmt seven Nix files passed. Go1.26.10, `CGO_ENABLED=0 GOOS=linux GOARCH=amd64` and `386`, `GO111MODULE=off GOTOOLCHAIN=local go build -p 4 -trimpath -ldflags=-linkmode=internal` passed; `file` proved static ELF64/x86-64 and ELF32/i386. No binary execution. |
| Old actual rendered Ruby | Offline `nix eval --raw --impure --option allow-import-from-derivation false --file tests/kernel-specific/<.113 or .120>/suite/kernel/cpu-view/short-affinity.nix --apply ...` with real locked nixpkgs path, .120 templateArgs.kernelVersion; both exit0 and declared-shell `ruby -c` Syntax OK. Exact commands supplied in C1 owner report. |
| Syntax/source preservation | All three literal Ruby strings `ruby -c` passed with substitution tokens; Python public-source comparison passed old registration/whole-script equality; `git diff --cached --check` passed. Literal .121 syntax is not actual rendering proof. |
| Commit hooks | Actual C1 commit passed mandatory Nixfmt, KernelEntryCorrectness and commit-msg hooks; no bypass/relaxation. TextWidth warnings exceeded72 but all message lines complied with repository80 limit. Tool sessions exit0. |

C1's exact completed old-script rendering commands, run in the OS worktree:

```sh
nix eval --offline --raw --impure --option allow-import-from-derivation false --file tests/kernel-specific/6.12.113/suite/kernel/cpu-view/short-affinity.nix --apply 'f: (f { pkgs = /nix/store/qakjiwj73asprzx1j6zrh44va82qm9nj-source; }).config.testScripts.default.script'
nix eval --offline --raw --impure --option allow-import-from-derivation false --file tests/kernel-specific/6.12.120/suite/kernel/cpu-view/short-affinity.nix --apply 'f: (f { pkgs = /nix/store/qakjiwj73asprzx1j6zrh44va82qm9nj-source; templateArgs.kernelVersion = "6.12.120"; }).config.testScripts.default.script'
```

C1 intended final controls: legacy `kernel/cpu-view/short-affinity` (.113),
`.120` suffix, exactly one `.121` suffix, all `ci`, new expectFailure=false,
forced stable .121 overriding shared6.18, livepatch loading disabled, no admission
branch, no loaded patches, exact unsuffixed uname/security Linux pin. Native204
and real IA32 syscall242/word_bits; host128 possible/8 active, quota400 virtual0-3;
wide16 and short8 masks, IA32 four-byte success/native four-byte EINVAL, host
wide success/short EINVAL, zero/misalignment/no-copy, sentinel zeroing/extent,
accepted-path EFAULT. Quota6500 proves wide virtual0-64 before short8 EINVAL and
restores400; no taskset/setaffinity or kernel-memory manipulation.

**P1** final quick results are in the final section of its linked human evidence:
formatting/staged whitespace, UTC2026-12-06 catalog checker at exact C1 base/index,
normal Nixfmt/KernelEntryCorrectness/commit-msg hooks, IFD-disabled role/graph and
ZFS parity (default+eight catalog versions), source-only realization with
`--max-jobs 0`, old-record/unstable/toolchain/config-metadata preservation all
passed. Prefetch completed exit0 in about38s under its watcher; parent joined,
no surviving operation. No kernel/config/compiler producer built. An unsupported
additional `overcommit --verify-signatures` flag returned64 after successful
checks; actual normal commit hooks passed without bypass. Prior expected
missing-.121-catalog testsMeta dependency is now resolved by the real pin.
Bridge-stp package patch dry-run succeeded with fuzz2/offset14; owner inspected
the sole path rewrite. Randstruct seed patch dry-run succeeded without fuzz/offset.
No source modification retained. Exact source/toolchain/patch/derivation receipts
are linked; generated-config and runtime qualification remain unperformed.

**C1 final metadata**, at final OS head `4e567c05bc74b9d84970605760ae2492cf73dafc`,
completed with no source/index mutation. Artifacts:
[c1-metadata.nix](c1-metadata.nix), [c1-metadata.json](c1-metadata.json),
[c1-rendered.rb](c1-rendered.rb), [c1-guest-kernel-drv.json](c1-guest-kernel-drv.json).
Exact reproduction from OS worktree:

```sh
nix eval --offline --json --impure --option allow-import-from-derivation false --option builders '' --file /home/aither/workspace/ai/vpsfree.cz/work/2026-12-06-vpsadminos-kernel-6-12-121/c1-metadata.nix
nix develop --offline --command ruby -c /home/aither/workspace/ai/vpsfree.cz/work/2026-12-06-vpsadminos-kernel-6-12-121/c1-rendered.rb
```

Both passed exit0; actual rendered Ruby Syntax OK. Current flake testsMeta and
normal all-tests/test-framework render prove exactly the three selectors listed
above, identical ordinary-ci filtered names, `.121` once, all expectFailure=false;
no overlays/qualification flags/config. Actual render binds Linux final SHA and
release6.12.121, no loaded-patch/admission assertions and no patched branch.
Guest bzImage/dev/drv agree exactly with P1's stable kernel row, and derivation
source is the exact flat archive path. Evaluated cpus8/topology2x4x1 and maxcpus128
QEMU options match the intended fixture. This is evaluated identity and fixture
proof, never VM/IA32 execution. Before/after catalog input blobs match:
available-kernels `af5fb28fd7ff582ac2a21362e636282f9a2ef591`, .121 entry
`f0193f0aca1b13d1ffd67b1688697b1eaeb37b01`.

## Documentation routing and fidelity

| Topic | Reader / class | Authoritative home | Evidence / applicability |
| --- | --- | --- | --- |
| Kernel-update/replay/publication procedure | Maintainer / reusable operations | vpsAdminOS `docs/os/kernel-updates.md`, `docs/os/patch-series-policy.md` | Owners read; preserved procedure, no product-doc changes intended |
| Userspace-only helper and logical patch version/provenance | Kernel maintainer / source contract and rationale | Linux helper comment and final CPUv37 owner message | S1 source/provenance matrix; original in-kernel helper preserved |
| Version-owned test registration, ABI and raw probe contract | Test maintainer / owning test rationale | The eight C1 files above | Public old contracts preserved; bounded new .121 native test; final metadata passed |
| Catalog source/hash and package/ZFS mode parity | Package maintainer / configuration reference | New `.121` catalog plus existing package/parity implementation | P1 final pin/evaluated parity receipts passed; no general reference rewrite |
| This update's revisions, checks, recovery and limits | Reviewer/operator / individual execution | plan/state/design, S0/S1/P1 evidence and this packet | Local evidence, not product guidance or deployment proof |

No durable general-documentation reader gap was identified. General product docs
remain free of test inventories, incident histories and exact execution output.
No documentation move/retirement removes a supported prerequisite, upgrade or
recovery contract. Reviewer should independently assess placement/preservation
and source/prose fidelity, rather than treating this inventory as acceptance.

## Compatibility, consumers, qualification and publication

Linux owns the syscall/helper contract; vpsAdminOS catalog/packages consume the
exact Linux archive and build kernel/module/ZFS outputs; existing version-owned
tests and ordinary CI consume the selected package. The shared Go packaging helper
serves only the retained .113/.120 and new .121 tests. No exported test-runner,
module option, loader, API/client, persisted schema or message-protocol interface
is expanded. P1 traced actual catalog→builder→ZFS mode paths and ordinary/explicit
CI closure construction; final normal committed `.#` drv/out equality is proved
above, with the corrected Git-aware system identity.

Mixed node kernels remain supportable; the corrected query behavior arrives after
an eventual separately authorized reboot. Old kernels and exact-bound livepatches
remain available. Rebuild modules for .121; never reuse old module directories or
livepatch binaries. Do not enable new ZFS pool features. Existing generations and
retained catalog entries permit rollback only with compatible persisted state and
available exact closures. No coordinated fleet update or deployment is released.

S1 candidate publication is proved in
[its receipt](s1-source-review.md#candidate-publication-and-canonical-receipt):
SSH `refs/heads/2026-12-06-vpsadminos-kernel-6-12-121` freshly equals final Linux
SHA; archive HEAD followed to HTTP200; same push terminal joined exit0. Final
`refs/heads/vpsadminos-6.12.121` publication is still unperformed and waits review
plus exact-head product validation. Do not force/repoint an unequal version ref,
create downstream tags or move default/series aliases. Record fresh final
ref equality, consuming OS commit and archive hash in the eventual receipt.

After final review, the lead's current accepted qualification choice is one
ordinary **unfiltered** `ci.yml` run at exact final OS head, covering native
affinity, stable modules and paired ZFS once. Both ordinary ci-toplevel and
`ci-toplevel-kernel-6_12_121` use the shared kernel-cache module retaining
kernel.dev plus kernelForBuiltinsConfig.dev; final drv/out equality is proved above.
Successful exact-head ordinary CI build plus recursive cache copy can satisfy
the same build outputs without duplicate local compilation. Inspect/dry-plan
exact closure and local presence; if needed use existing version-specific
entrypoint to substitute published outputs. Focused workflow dispatch/local
reruns are failure diagnosis alternatives, not parallel duplicate qualification.

No .121 compile, generated-config acceptance, VM/real-IA32 execution, ordinary
CI, module or builtin/external ZFS qualification has passed yet. No earlier
reference review/result certifies these exact new heads. Sparse high-bit, LSM
denial, invalid-PID and allocation-failure coverage remains explicit source/review
evidence where faithful bounded runtime fixtures are absent. Full ZTS is not
automatic, and old-livepatch release qualification is not rerun or newly certified.
Stop unexpected/unexplained kernel/config/producer builds, wrong source/guest,
missing IA32, new fatal kernel noise or cache mismatch; preserve identities and
return diagnosis to its owner before another costly run.

## Readiness, ownership and remaining gates

- **S1 / implementer0:** final source/50-row correspondence/quick checks/candidate
  publication and terminal join complete. Final version publication is a later
  product-validation gate, not a pre-review source gap.
- **P1 / implementer2:** archive hash/source realization, final commit/full OS range,
  format/catalog/hooks/role/preservation/ZFS parity and corrected direct `.#`
  ordinary-vs-explicit CI system drv/out complete. Generated config build
  acceptance remains post-review, not a pre-review gap.
- **C1 / implementer1:** final actual rendering/selector/ordinary-ci/guest metadata
  complete at the exact final OS head; no C1 pre-review gap remains.
- **A1 / implementer3:** assembly complete; no product checks/investigation or
  edits/commits/pushes performed. Reported exact packet completeness and available
  capacity to lead; no next package accepted. Lead owns packet acceptance and
  invocation of retained reviewer0 Sol/xhigh for all four high-risk lanes.
- **Later gates:** independent final whole-history/migration/documentation review,
  then exact-head ordinary CI build/cache publication/generated-config and
  native+real-IA32/module/paired-ZFS runtime qualification, then final Linux version
  publication with fresh exact equality. Default integration, production activity
  and lifecycle actions remain unauthorized; session remains open/active.

Stable session portal:
<https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-06-vpsadminos-kernel-6-12-121/>.
