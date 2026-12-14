# Final review packet for stable Linux 6.12.122

The request was “update vpsadminos stable kernel to 6.12.122. merge when
verified.” The candidate makes 6.12.122 build 1 the stable default, carries
all 50 downstream owners, and keeps 6.12.121 and every other prior catalog
entry selectable. The unstable default remains 6.18.49 build 1. Acceptance
requires independent review followed by both exact-head ZFS-mode product
builds and focused boot/runtime verification. Future rollout and older-boot
qualification are outside this source delivery.

The [plan](plan.md), [design](design.md), [current state](state.md) and
[verification brief](verification.md) describe scope and authority. The slug
and two checkout branches are `2026-12-14-vpsadminos-kernel-update`, under
`worktrees/2026-12-14-vpsadminos-kernel-update/`.

## Exact ranges and final history

| Worktree | Base | Head | Head tree |
| --- | --- | --- | --- |
| `linux` | `d55bde4653692400e0cbb40c5400b295da34bf82` | `36e5266936bce294612791d92b1b0c56ea85a8fe` | `5590a856e68fd173958628880cc5e89cd03cf529` |
| `vpsadminos` | `4150aa5a9d529d190cbd6780fd080666b4f35110` | `e45fff3c7085e992a370f3afac89a5315f411485` | `ccec7f3120a4bc5b3b5c3db20a82de4f56650742` |

The [Linux replay record](linux-replay.md#final-correspondence-and-checks)
contains the complete ordered old and new ranges and one row per patch. The old
packaged range was
`9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4..06c6191d104083b0d667f12bc3b7e9df20f2c397`.
Inspect both full ranges directly with `git log --reverse`, `git range-diff`,
and `git diff <base>..<head>` with `GIT_NO_LAZY_FETCH=1`. Replaying onto the
verified v6.12.122 tag preserved order, added/removed lines, file modes, author
names, emails, dates, messages and sign-offs for all 50 patches. The sole
range-diff context change is the nearby upstream BPF map-accounting declaration.
No conflicts, empty picks, omitted or adapted patches, or new patch versions
remain. The downstream files touched and the complete upstream delta were
cross-checked. Both worktrees are clean.

The complete OS series is one commit,
`e45fff3c7085e992a370f3afac89a5315f411485 os: update stable kernel to 6.12.122`.
The final diff adds the 19-line
`os/packages/linux/catalog/6.12.122.nix` and changes the one stable literal in
`os/packages/linux/available-kernels.nix`. Review the exact local diff using
`git diff 4150aa5a9d529d190cbd6780fd080666b4f35110..e45fff3c7085e992a370f3afac89a5315f411485`.
The entry and selector are one atomic change because the default needs the new
entry. The single update stream is the stable kernel source pin and selector.
There are no repeated dependency or generated updates, superseded final-history
commits, or migrations. A local message-only amend replaced unpublished
`b56e5f1a98e2b00d0e4365b16c19d1434b48ffd6` with the final commit, with equal
trees and the same base. Linux scratch recovery refs are recorded in the replay
record, outside the final topic range.

SSH proved the dated Linux topic equals the candidate. The final Linux version
ref is reserved for publication after reviewed product verification.
vpsAdminOS staging still matched the exact base when re-read. The OS candidate
is local for review. The lead owns publication and integration.

## Inputs and package boundaries

- Linux `36e5266936bce294612791d92b1b0c56ea85a8fe`, flat archive SHA-256
  `sha256-e2kzGFV4guG7/1viL+xgmh6dpydgO0MnzAdlYcZQOeM=`.
  The `fetchurl` derivation declares the canonical commit archive URL with a
  flat fixed-output hash. Its exact source store path is rooted locally.
  [Archive verification](linux-replay.md#archive-byte-hash)
- Build 1, recipe `v1`, native nixpkgs
  `3c1b4aef12b6d7161428c0a4caf721a9ebc69277` and tree hash
  `sha256-OLXAYm7X3o5DT6GcQrD/RzZ5EzR1gPrAja/KVTvVoYI=`. The fixed resolver,
  store tree hash and native compiler binding agree. OS runtime nixpkgs remains
  `ff8c1669a92f2e940794464130164ea73ed8c9a6`.
- Kernel package configuration includes the unchanged nixpkgs
  `bridge_stp_helper` and post-5.19 randstruct seed patch. Both applied with
  the package builder's GNU patch semantics in dry-runs. The bridge patch
  matched at offset 14 with fuzz 2. Its target and the randstruct patch target
  are byte-identical to the packaged predecessor, so the strict
  `git apply --check` rejection of the bridge context is an existing mismatch.
  The new entry has empty per-version patches and no feature, structured
  configuration or post-config patch overrides. The evaluated kernel and
  initrd module lists match the corresponding predecessor mode.
- ZFS `481845fca6ae3f61ca2262c1a5693a58ae364650` and
  `sha256-/zeZH5EJYa0zaNcbMUoeHp6UnHNAMUrjgok/VgWI88A=`.
  Both kernel-side modes resolve the same source and ordered
  `zfs235-free-account.patch`. Its dry-run passed against the pinned source.
  ZFS userspace evaluates to the same previous userspace derivation on the OS
  package set, with the same source and no kernel patch. The native util-linux
  helper output remains the built-in configuration's retained dependency.
- The Linux Git source owns the downstream behavior. The OS catalog owns
  immutable version and revision selection. The kernel module, standard QEMU
  default, CI toplevel matrix, stable test fixtures and ZFS providers consume
  that selection. No new interface, workflow, recipe, configuration pin,
  numbered livepatch target, schema or persisted format is introduced.

Older generations and build 1 remain usable for rollback while persisted
state and pool features permit it. Modules must be rebuilt for the new kernel
ABI. No coordinated fleet update is planned. The candidate must prove both
boot modes before integration. Actual older-boot transitions apply when a future
deployment scope is approved.

## Documentation and workflow inventory

| Topic | Reader and class | Authoritative source | Check or remaining gap |
| --- | --- | --- | --- |
| Versioning, archive pins and rollback | Kernel maintainer, reusable operations | vpsAdminOS README and `docs/os/kernel-updates.md` | The README links the process. Its version, hash and immutable-build workflow matches the change. |
| Downstream history and provenance | Kernel maintainer, reference | `docs/os/patch-series-policy.md` | Applied one logical owner per patch and preserved the full correspondence. |
| CI selection and placement | Maintainer, reusable operations | `docs/os/testing.md`, `.github/workflows/kernels.yml`, `.github/workflows/ci.yml`, `.github/workflows/kernel-entry-check.yml`, `.github/workflows/livepatch-qualification.yml` | Existing paths cover the two-file change. The kernel workflow derives both modes from `lib.kernelBuilds`. The catalog checker is a local hook and an advisory PR/manual job. Exact-head product runs remain pending. |
| Livepatch and mixed-generation scope | Operator, reusable operations | `docs/os/livepatches/process.md`, `tools/livepatch/discover.sh` | Existing selector-only exemption covers a new catalog entry with no numbered batch. Actual future rollout qualification remains separate. |
| This port's revisions and checks | Current reviewers, individual execution | [Replay](linux-replay.md), [design](design.md), and [verification brief](verification.md) | These records retain exact revisions, commands and scope without adding release-specific material to permanent documentation. |

Existing product documentation already explains the supported versioning and
maintenance behavior. No product documentation update is needed for this
catalog entry.

## Quick checks

- Both Linux ranges passed `git diff --check`, the target descends from the
  verified tag, and the final downstream diff adds no conflict markers.
  Both paired patch contents and the complete upstream changed-line delta
  were verified. The Linux archive was downloaded by the canonical Nix prefetch
  command and independently hashed as bytes.
- OS staged and committed commands passed
  `python3 tools/kernel-entry-check.py check --as-of 2026-12-14 --base <base> --index`
  and its `--tree <head>` form. `git diff --check` and explicit `nixfmt --check`
  passed. The trusted local Overcommit shell passed Nixfmt,
  KernelEntryCorrectness and all commit-message hooks for the final commit.
- `nix eval --json .#lib.kernelBuilds` retained every existing pair and added
  only 6.12.122 build 1. The repository QEMU system evaluation selected stable
  6.12.122 and unstable 6.18.49, both build 1, and resolved explicit 6.12.121
  build 1 in both ZFS modes. The stable native compiler, ZFS package roles,
  kernel source, module identities and patch order matched the accepted brief.
- The existing `tools/test-kernel-builds.nix` aggregate `.checks` probe fails
  identically on the unchanged exact staging base and the candidate under
  Nix 2.35.6. Its `osPkgs.hello` negative fixture evaluates the absent
  `kernelBuild` attribute in `os/modules/config/kernel.nix:163`, escaping
  the fixture's `tryEval` at `tools/test-kernel-builds.nix:228`. This is a
  reproduced baseline failure of the broader probe. Targeted coverage uses
  the repository plan's selected derivations, the normal QEMU system, and
  the separate both-mode CI input and parity assertions.
- The `zfs-package-parity` metadata check passed with IFD disabled. Its dry-run
  needed only its own sentinel derivation, whose direct derivation inputs are
  Bash and no-CC stdenv. The test did not require a Linux or ZFS build.

- On the final, pinned OS head, both existing
  `tools/test-ci-kernel-inputs.nix` mode assertions passed. The retained
  roles include the Linux archive, selected and configuration kernel
  outputs and dev references, ZFS, native compiler, binutils and nixpkgs
  source. The targeted `tools/test-kernel-builds.nix` `.plan` evaluated
  the same kernel, configuration and module derivations as the QEMU
  probe. The parity output was available with builders disabled at that head.
- The package's actual fixed-output source was realized with all builders
  disabled at the final OS head. Its derivation is
  `/nix/store/hjr63919m7bkrdk2laxi13a75gvyarch-36e5266936bce294612791d92b1b0c56ea85a8fe.tar.gz.drv`.
  Both modes resolve the same archive with the verified byte hash and
  registered source root.
- The following expected CI identities come from evaluation at OS head
  `e45fff3c7085e992a370f3afac89a5315f411485` with IFD and all builders disabled.
  Compilation and runtime verification remain pending.

| CI output | Evaluated derivation | Expected toplevel path |
| --- | --- | --- |
| `ci-toplevel-kernel-6_12_122-r1` | `/nix/store/paljavs1vr9mmg6x9jhicsg4h7x534az-vpsadminos-system-vpsadminos-26.11.git.e45fff3.drv` | `/nix/store/nssn6h9jfrxpi5rdjy34g7jkc4szwcrw-vpsadminos-system-vpsadminos-26.11.git.e45fff3` |
| `ci-toplevel-kernel-6_12_122-r1-external-zfs` | `/nix/store/02347j20xvqp72dq7ax52w7ppi216brs-vpsadminos-system-vpsadminos-26.11.git.e45fff3.drv` | `/nix/store/j5s88mvrmkh84c3v1ll0rf6qskx7m5hz-vpsadminos-system-vpsadminos-26.11.git.e45fff3` |

## Review focus

Risk is high because the stable default changes host kernel behavior, with
tenant isolation, module ABI, ZFS and rollback implications. The general,
architecture and repetition, scope and proportionality, and risk and
compatibility lanes apply. The verified retained review-purpose member is
reviewer0, saved `gpt-6.2-sol` with `xhigh`. The lead owns independent review
dispatch, acceptance, and the subsequent exact-head product verification.

[Development session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-14-vpsadminos-kernel-update/)
