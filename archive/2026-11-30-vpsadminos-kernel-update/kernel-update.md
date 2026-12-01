# Stable kernel 6.12.120 update receipt

Package I is owned by implementer0. Architect0 owns design.md; the lead owns
tracking and release. Lead accepted design.md and released replay/catalog implementation after setup recovery.

Current acceptance checkpoint: final independent review has no findings and the
exact-head closure plus all 84 focused VM examples passed. Linux version ref
`refs/heads/vpsadminos-6.12.120` is published at tested `51d3bf4…`, with fresh SSH
equality proof below. The final product evidence supersedes the earlier
preparation checkpoints. OS integration
remains lead-owned; no deployment or session lifecycle action is part of I.

## Setup and source inputs

- Verified session: `2026-11-30-vpsadminos-kernel-update`; both session environment
  markers absent. `dev-session current` from the bound tracking directory agrees.
- OS worktree: `worktrees/2026-11-30-vpsadminos-kernel-update/vpsadminos`, branch
  `2026-11-30-vpsadminos-kernel-update`, clean base
  `1eea04b4c674aa10e76b0dbe32cf086a6f10c283`.
- Durable portal registration already exists; no worktree recreation/removal.
- Standard Overcommit hooks and `.overcommit.yml` inspected. Config enables
  Nixfmt, RuboCop, and full staged KernelEntryCorrectness. The repository also
  carries the tracked Nixfmt plugin under `.git-hooks/pre_commit/nixfmt.rb`.
  Repository `nix develop` prepared its declared dependencies, then
  `overcommit --install` and `overcommit --sign` passed. The installed
  post-checkout hook passed for unchanged HEAD; `git status --short` was empty.
  No bypass used. Setup command exited 0.
- Current stable selector: `6.12.119`; unstable: `6.18.49`.
- Packaged stable Linux: `36574eefad15c11d26ad7adb0b8e15e6bcfe2ec5`, archive-byte
  hash `sha256-waoWJ4veFoZdrAD96XqP8Ff15Vgv+JOJAxkUm2lDSZc=`.
- Stable ZFS source: `481845fca6ae3f61ca2262c1a5693a58ae364650`, source NAR hash
  `sha256-/zeZH5EJYa0zaNcbMUoeHp6UnHNAMUrjgok/VgWI88A=`, plus package patch
  `os/packages/zfs/zfs235-free-account.patch` for builtin and external modules.
  Userspace uses the same source without the catalog ZFS patches.
- Stable catalog has no features/structured config overrides. Linux common
  patches include Nixpkgs bridge_stp_helper and randstruct-provide-seed-5.19.patch;
  version-specific patches are selected separately by kernel-specific.nix.
- No default merge, deployment or runtime test performed. Replay follows the accepted brief.

## Initial review and verification plan

At initial setup, source/catalog implementation was pending. Required final evidence includes every old
logical Linux commit, package-layer compatibility, exact source/archive identities,
complete branch history and migration conclusion, quick checks and unrun checks.

## Complete predecessor inventory

Generated from `e2e4b92c2b2a3ae78423cb343951cb5d2241b405..36574eefad15c11d26ad7adb0b8e15e6bcfe2ec5` before replay.
The linear range contains 50 commits; `rev-list --merges` is empty.

| Old logical commit | New commit or exact upstream equivalent | Disposition | Rationale and evidence |
| --- | --- | --- | --- |
| `4147fadcde7dace065546fd9fefddebdf7a521ef` memcg: skip root parent updates during rstat flush v2 | `7e10cef4f89990174f6442e5afd294e10e731d56` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `a51f5886158eb69a96b1e7697f0c8ff931b6bd66` sched: include mmu_context.h for task_cpu_possible() v2 | `90da1d3655c8278ab52c21a4762a4dc7c51024f6` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `dc47aa6f902b1438311369e267110432e842e57f` [vpsAdminOS] Treat CDDL modules as GPL-compatible v2 | `77ef825b9b51d74288e2559b77071335af1d401d` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `87a265f68d189dc741954cfd38b7e797a74ca399` [vpsAdminOS] Common functions v3 | `2771c5ab8c30c574aee7179e7e64d9ffcd1d7423` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `d19fe94bfa41bca25a7406824296b96b9a78faa5` [vpsAdminOS] Allow mknod in user namespaces v3 | `685eef3da274d1b911ad404f4d81123aa5e96825` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `c6931f6ffc9981b6abf3e45e6e807857e7e422ad` [vpsAdminOS] Allow Ceph mounts in user namespaces v2 | `8101b9afc2b56eecc89519d13bd9280ce82fda0d` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `d1640a16450961399cebbfec02e2da48d20aaa70` [vpsAdminOS] Allow NFS mounts in user namespaces v2 | `b225d098fc292a0bdb1cb602e0689c4da26ff565` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `f7c036083e683cf262112e0a4b62fd04889a6b2b` [vpsAdminOS] nfsd: continue after unknown export words v2 | `38b7679dd13653f3fc96416c1602f9fd4cc8fe03` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `e133f2ef1ba82af4f39f524a708a43757bf4a4bc` [vpsAdminOS] NFS: force soft mounts in containers v2 | `626d7a8589c85da535ec79f5683cabd55d479917` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `6f289b7ebd2a90b9e7ab725473311ea518ca7bc7` [vpsAdminOS] SMB: force soft mounts in containers v2 | `39e7bc1ae32e12cdcc86f518a7c9c81a95e7023f` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `f082266a7881f967737ed8b8638d149ddc01e4c7` [vpsAdminOS] Allow trusted xattrs in first-level user namespaces v2 | `3fdba33c288d4f9c7431aae6a49fb44cb0ca8b32` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `d1e4774c417922faba44312b3e75a6d00ef84452` [vpsAdminOS] Ignore sync() from non-init user namespaces v2 | `e1e93ab5ceea8051017e61b5beb5ca31a782e9af` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `1f9691f0d9360e90b7a3375469233a4969591f60` [vpsAdminOS] fork: let container root bypass RLIMIT_NPROC v2 | `f4b70448ab3f5087dde205d117ce3b0fe3b571e6` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `686740b7adb97ac1f80a4ea08137b6b21f4948eb` [vpsAdminOS] proc: allow container OOM score floor updates v2 | `5abe3659046578a874bedbcb56dfcb78ca1e1bdb` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `d62c85d7fc9cd8299d9df32666b05f08f36d682d` [vpsAdminOS] Protect container init and lxc-start from OOM v2 | `0d7305a65f1d0782b0b45d6d99c5a8460e7c54a4` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `e5b2ac8aa02879ead5b42b012f9ee2c06c8caffe` [vpsAdminOS] vmstat: virtualize oom_kill for containers v3 | `ffeccaae5e04c1833197815b1d809fd0da7aa555` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `ef7588cef1e76dfbf6555612afddbe75c45b45ec` [vpsAdminOS] memcg: kill allocating task as OOM fallback v4 | `becbf6f65a9107a85331be023831422f1710a6c4` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `cd594d20dd30234bc73e4f238c90ba6ce1072afa` [vpsAdminOS] netfilter: isolate conntrack sysctl storage v2 | `b9dcb5ff386162245eb1291cf3c2d82bda0bfa03` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `4b4e75e2de68c9832d3c774c236b8d6f7251e654` [vpsAdminOS] taskstats: allow user-namespace administration v2 | `e8772be11ebbcf22036d05a92943900dbb1274d9` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `d0ec03ad490a81b9401ed598d02efccdc9b52d7d` [vpsAdminOS] dump_stack: print memcg path v3 | `b6bd6156ce72d656be76b03a0e69a27e2982763d` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `ad1340d7b1e3bce6287da3fada0db3bc2da2ee96` [vpsAdminOS] Silence module lists in diagnostics v2 | `39928ead76ec3ac789e2ee2ca5affa066af12308` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `47abc1d08cecbcdf2526154c5c84e197f943f37d` [vpsAdminOS] Virtualize module parameters v2 | `4fa3bce1657c5d96fef6719ff99417f73af165ca` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `63189d792d053bb127a7126fed3d4f6124fc1f6e` [vpsAdminOS] IPVS: allow user-namespace administration v2 | `5bd4f9b1a36531fdf7983246939d1c33f5a97ecb` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `816833596259b69e31d53c44ccedc6438c4ea206` [vpsAdminOS] Allow container admin to renice tasks v3 | `258b1821b26b86c64079810201fe497dfa0514ff` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `0a44a8e2b165ac954ce28890358cca51443acc01` [vpsAdminOS] procfs: hide uid_map from Docker v3 | `8cd51e0bac839662d6e6cbef62c6b33ab795de17` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `acd0e376b219af73e689420924329c07668f6a22` [vpsAdminOS] sysctl: virtualize vm.swappiness v2 | `5316bb94767804e35010f1ef03352d2159e3fb51` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `cc48de790d8b72322b2784a2ba37563f0d3db87c` [vpsAdminOS] Allow NFS server mounts in user namespaces v2 | `dff86f82f2e06ced0f995b8b4c95261e1e78eefc` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `6c87395ae7f025177a308ecafd18f23232160351` [vpsAdminOS] Map ping_group_range sentinel to container GID v7 | `e11943538f9b348d3f1e9fe389cb1de6058040c4` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `d32eb6d861c9c655c3abf0888bd264c89335c967` [vpsAdminOS] tmpfs: size defaults from memcg limit v4 | `e76d1f434c65e12c12763b9f15a0aa2ed93408b9` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `6a30bfd0007aecde3d3b29184462d745066c88ce` [vpsAdminOS] tmpfs: show IDs in the current user namespace v2 | `e90ef43642aa707c77b9425a2bbc676ca72026d9` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `ef5183abd3d11a39549f243344144e700fd8be0d` [vpsAdminOS] memcg: skip slab reclaim when kmem is disabled v2 | `97ac06873cd40d2023b5aa17ec41f67123569aa4` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `31d0592ec5aaebc8002644a200e59c4bc3170224` [vpsAdminOS] Cache /proc/cpuinfo output v2 | `e50be25368fda970a0de7005a0124aa6b29fe512` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `5818d80de3b02cf9c8bff9203b640273b663a4a6` [vpsAdminOS] proc: allow first-level root to read task stacks v2 | `2222f1867654b7ccc47ce51aee8195a0884386ec` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `a75addba818d25cfa60aa7587382a62d94e735aa` [vpsAdminOS] Honor immutable capability in first-level userns v2 | `07b8aafa81fc7ae59c567cddaffd07f4284d7dc9` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `cd6b63075aa75659011cc085c4c4aae186eb9820` [vpsAdminOS] syslog_ns: v23 | `b1b7dcdb12a71ba1607eb398e530747bcd9d93f3` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `06feea8560f4b313760167389be811b4092bcf99` [vpsAdminOS] Limit visible CPUs for containers v20 | `81f52e7e5c9e15e54698a47bed9008c2622b5076` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `f1d25aba26dc51e6236f3ac6250058acf8ea7671` [vpsAdminOS] Create /sys/fs/vpsadminos v2 | `3cc6bd6815a93f74da1e7a87bfe8794c0725048d` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `07431effd52a0844430ab1add4c67cf84969ea5a` [vpsAdminOS] Hide slabinfo outside the initial user namespace v2 | `d6100a013440e9f5e255b8675267be8cc7f0d484` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `b5c1955c019756bae5d356b8a01323ca62128372` [vpsAdminOS] Hide diskstats outside the initial user namespace v2 | `b8df74531cc4135cfd71cc1eb1c92f7fd1c95488` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `0b681b76e77acac7da9eb8a360d51c41a23b865c` [vpsAdminOS] Add configurable no-reclaim kvmalloc mode v2 | `2d9569bbad8e35e9f67e09eead47b0f70184f51d` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `ddba84da4d12c85b3aeb0e76827d46462bf0a190` [vpsAdminOS] Reduce BPF time precision in user namespaces v2 | `68d64c342d6057bd2d424b076102e9c032b6c5f8` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `5e707c1484618b661bb244081b137e28a29bcea7` [vpsAdminOS] Expose IPsec sysctls in first-level userns v2 | `1a6155f34a318feeecd8757bce6a62cd4f4f1c27` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `39939ca405e1812b9954aff8b664d61cb5580610` [vpsAdminOS] Virtualize meminfo and swaps v6 | `a06a1fae7a6425d62013b284136549b49291d6c1` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `452e806895baf07e0de8cce93ac80c2ccd97cb17` [vpsAdminOS] Virtualize loadavg v20 | `2dedbfd2bdc65472f908b57bf9e9b6e454dd9f12` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `8d3ac4e055693eac98ea0db02940569e3dea648b` mm: memcg: protect reclaim iterator ancestor walk v2 | `401503f904c81f6fe215d974648af4bfb6861643` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `de84796f973bb662735550eaf1a9db3b3a4eeb0a` [vpsAdminOS] NFS: tolerate a cold NLM client during sysfs shutdown v2 | `16a158d19ced105db824808ea0f79f0954b03cc7` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `9e5401d453bc823c2e0f690ad2f8a03cae85e711` NFS: Use nlmclnt_shutdown_rpc_clnt() to safely shut down NLM | `e8143939045f56146b7d022179d2d8aec2a30694` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `0b7e64d5dab2b3408b1216a422108daef1d21a2e` lockd: stop retrying NLM CANCEL after client shutdown | `98a56e841ada8e4bc5505c6ec5ee318e7b017ad7` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `bd7460b28b94b35a3494b1a33d7eaf215fc7ac0d` NFS: drain server sysfs before releasing client state v2 | `6cc3905a11c5a95294aae4fbf423c5d2b079e930` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |
| `36574eefad15c11d26ad7adb0b8e15e6bcfe2ec5` [vpsAdminOS] NFS: port namespace tree cancellation to 6.12.117 v3 | `51d3bf4c5324ac7d915770e82bba230dcd67959d` | unchanged | Byte-exact patch content and author/message preserved; full-range correspondence. |

## Authoritative upstream release identities

`git ls-remote git@github.com:gregkh/linux.git` matches the locally available
release tags and peeled commits:

| Release | Tag object | Peeled commit |
| --- | --- | --- |
| 6.12.119 | `7ad34e69ae40f42ec83db9c90c9d7622a8ecd0e4` | `e2e4b92c2b2a3ae78423cb343951cb5d2241b405` |
| 6.12.120 | `365082d7753d7bc2c5abe62252acfc50e1aaf8d7` | `fa3ff5a9ce6f5ada4510bda0d8b891018a0be4b7` |

Inspection uses `GIT_NO_LAZY_FETCH=1` in the partial clone. No source changes yet.

## Source acquisition and replay preparation

- Exact backup ref: `refs/heads/backup-2026-11-30-vpsadminos-kernel-update-6.12.119`
  at `36574eefad15c11d26ad7adb0b8e15e6bcfe2ec5`. Linux topic branch is
  `2026-11-30-vpsadminos-kernel-update`, isolated worktree
  `worktrees/2026-11-30-vpsadminos-kernel-update/linux`. Lead registered it.
- Predecessor checkout had all 86,740 tree blobs locally available; materialized
  with `git read-tree HEAD` and `git checkout-index --all`. Status was clean and
  Makefile version was 6.12.119. No Linux AGENTS or declared hook framework found.
- Missing-content classification consumed CPU in native `cat-file` / `fetch`,
  including with every configured promisor remote command-locally disabled.
  Owned attempts were interrupted and joined; none changed source/refs.
  Architect's single-blob acquisition attempt had independently hit the same
  classification path and was also stopped/joined. No stored config changes.
- Bounded workaround: derive exact blob IDs from native raw diffs for the full
  downstream range and upstream .119-to-.120 delta, then fetch those 1,702 exact
  blobs from `git@github.com:vpsfreecz/linux.git` into a fresh empty temporary
  bare object repository `/tmp/2026-11-30-kernel-acquisition.tJyG5m`. Fetch exited 0.
  Import its blob-only pack with canonical `git index-pack --stdin`; pack identity
  `655f6e41a4ff4e172356ac54a4b868872fe6a95a`. Native batch check then verified every
  requested object as a locally present blob. Target Makefile now verifies .120.
  The temporary object repository has no project branch/source edits.
- Raw transient object lists under `/tmp/2026-11-30-kernel-{old-missing,replay-required}.objects`
  are acquisition inputs, not a review ledger. Keep the compact evidence here.
- Replay launched with `GIT_NO_LAZY_FETCH=1`, all four actual promisor remotes
  command-locally disabled, rerere disabled, and the guide's
  `--no-update-refs --reapply-cherry-picks --empty=stop --onto new_base old_base`.

## Partial-clone checkout recovery

The lead accepted architect0's updated recovery brief. Git 2.54.0's upstream
`promisor-remote.c` configuration callback ignores false values without deleting
previously registered remotes, and `partialclonefilter` itself registers them.
This explains why the four documented false flags did not remove promisor
behavior; the observed trace stalled during checkout after unpack-trees traversal.
Do not treat those flags as proof that classification was disabled.

Owned rebase command/session `63665`, PID 33142, was interrupted and joined
(exit 130). It completed 40 logical owners at
`2d9569bbad8e35e9f67e09eead47b0f70184f51d`; owner 41 had been consumed into done
but no commit was created. Worktree/index diffs were both empty (preserved
transient binary diff files under `/tmp/2026-11-30-kernel-interrupted-*.patch`).
Backup ref `refs/heads/backup-2026-11-30-vpsadminos-kernel-update-partial-40`
retains that exact head. Ordinary `git rebase --abort` returned the canonical
owned topic cleanly to `36574eefad15c11d26ad7adb0b8e15e6bcfe2ec5`.

The earlier first interruption similarly consumed owner 24 before its commit;
HEAD was owner 23, index/worktree were clean, rewritten-list had only 23 entries.
Only that consumed done entry was restored to todo before continuation; the
40-owner range-diff proves no omission/duplicate from this recovery.

Temporary nonpromisor execution repository:
`/tmp/2026-11-30-kernel-acquisition.tJyG5m`, with canonical objects as read-only
alternates and canonical SSH origin; no promisor declarations. Isolated temporary
worktree: `worktrees/2026-11-30-vpsadminos-kernel-update/linux-replay`. A native
missing-object query returned promptly. Verified the saved partial head has 40
commits above .120, then compared the complete first 40 range. Only context changed
for renice (upstream idle helper), syslog_ns (printk_kthreads_ready declaration),
and CPU visibility (kernfs_dir_pos signature). The remaining 10 owners are replayed
with the same documented rebase flags onto this verified40-owner head, using old
owner40 as the upstream boundary; no completed owner is replayed twice.

Scratch is temporary execution/recovery material; final source delivery and
registration stay on the canonical topic/worktree. Stored shared Git configuration
and peer refs/worktrees were not changed.

## Final replay source

Scratch final Linux head: `51d3bf4c5324ac7d915770e82bba230dcd67959d` on upstream `fa3ff5a9ce6f5ada4510bda0d8b891018a0be4b7`.
All 50 ordered owners preserved; no skipped, extra, empty, adapted or upstreamed
patches. No version/message changes were needed for a pure transplant. Native
`range-diff` has47 `=` rows and three context-only `!` rows (renice, syslog_ns,
CPU visibility). Byte-exact zero-context diff comparison, retaining paths, modes
and added/removed whitespace, passed for every old/new pair; full author identity,
author timestamp and message comparisons also passed. Native `git diff --check`
passed. Scratch worktree was clean. No database migrations or persisted-state
conversions are introduced.

The independent native final-tree check also passed:
`git merge-tree --write-tree --merge-base=e2e4b92c2b2a3ae78423cb343951cb5d2241b405 old_head new_base`
produced `2e82febdba65eae5d5607d0e0e3a263270f6261f`, exactly the replay head tree.
Native source pack `/tmp/2026-11-30-kernel-final.pack` is 1.8 MiB, imported as
pack `4d8792b36709bf61faea87e62a790bf12a9b5f67`. The canonical topic was changed
only after clean abort, by detaching at the imported exact new head, updating
the owned topic with the exact old-head lease, and switching back to it.
Canonical HEAD and tree equal scratch HEAD and tree; status is clean and no
rebase state remains.

Candidate push from the partial canonical repository hit the same promisor
classification inside pack-objects. Its owned pack process and then main push
were interrupted and joined (session42603 exit 130; remote reported unpack
early-EOF failure). Fresh exact-ref read showed the candidate and version refs
absent; no remote branch mutation occurred. All subsequent source operations
that can need object classification use the demonstrated nonpromisor execution
repository; canonical source/topic remains authoritative.

## Publication graph acquisition

The first scratch push failed with explicit missing upstream-history blob
`769445f389b8016561f8b09790c284cc32ddd6ba`, remote early-EOF rejection, exit 1.
The 1,702 replay/final-tree blobs did not cover intermediate upstream history.
Derived 1,801 exact old/new blob identities from every commit in the complete
`old_base..new_base` raw Git log, with the reported missing blob included.
An acquisition directly into scratch with canonical alternates failed its native
connectivity check (`bad object005b653a7e3a9509e3eba4f3db946c44ff0fcd38`);
that command was joined, exit 1. No source refs changed.

Used the demonstrated fresh object-only native acquisition path, from authoritative
upstream `git@github.com:gregkh/linux.git`, in
`/tmp/2026-11-30-kernel-publication-objects.hv7T3P`. Fetch exited 0; imported pack
`8ca34134d97aa66b96fade48084006f9f269f4ad` into canonical objects. Scratch's native
batch verified all 1,801 upstream-history blobs present. The complete native
`git rev-list --objects --missing=print HEAD ^old_base` publication graph then
contained no missing object. Only after that graph-wide preflight did the next
candidate publication begin. This fixes the acquisition boundary without one-blob
push/retry loops or changing the verified source head.

## Candidate publication and final OS commits

- Canonical SSH source remote: `git@github.com:vpsfreecz/linux.git`.
- Candidate ref: `refs/heads/2026-11-30-vpsadminos-kernel-update`; successful
  push exit 0, fresh exact remote SHA equality with
  `51d3bf4c5324ac7d915770e82bba230dcd67959d`.
- At this candidate milestone, final version ref `refs/heads/vpsadminos-6.12.120`
  was withheld until final independent review and exact-head product checks.
  Its later successful publication is recorded at the end of this receipt.
- Archive URL: `https://github.com/vpsfreecz/linux/archive/51d3bf4c5324ac7d915770e82bba230dcd67959d.tar.gz`.
- Archive-byte hash, from `nix store prefetch-file --json` without `--unpack`:
  `sha256-TsKx9JuHExFiZ40YfscNXNoU1I4XPx6KPv6NKm/Nsxc=`.
- Source archive: `/nix/store/cmm7hchgbbhckfgci7zn1lrnl5fg9cyq-51d3bf4c5324ac7d915770e82bba230dcd67959d.tar.gz`.
- OS base: `1eea04b4c674aa10e76b0dbe32cf086a6f10c283`, target `origin/staging`.
- OS complete feature series:
  1. `ee1c5f78251807971317109d61dbe7d53010464e` — `os: update stable kernel to 6.12.120`;
     only selector and new catalog record (12 additions, 1 deletion).
  2. `64e137c27c4a0840c3e2f84ae4f61c195e11391a` — `docs: document partial-clone replay recovery`;
     only `docs/os/kernel-updates.md` (18 additions, 6 deletions).
- The lead approved this bounded third-file correction after the demonstrated
  Git 2.54 failure, with a separate docs commit. No skill or tooling changes.
- The final catalog keeps all older entries, replaces only stable 6.12.119 with
  6.12.120, dates first addition 2026-11-30 UTC, retains unstable 6.18.49, and
  carries the exact predecessor ZFS block. No new hold or livepatch identity.

## Quick checks on intended final changes

- Nixfmt check for the two changed Nix files: passed.
- Full staged catalog check, UTC 2026-11-30, base
  `1eea04b4c674aa10e76b0dbe32cf086a6f10c283`, `--index`: passed.
- `nix eval --json .#lib.kernelVersions`: retained all existing keys and added
  6.12.120 (`6.12.113`, `6.12.117`, `6.12.118`, `6.12.119`, `6.12.120`,
  `6.12.48`, `6.18.49`).
- Both commits used installed Overcommit hooks in `nix develop`; all pre-commit
  and commit-message hooks passed, including KernelEntryCorrectness on both.
- Kernel skill `quick_validate.py skills/update-kernel`: passed (`Skill is valid!`).
- `nix develop --command make doc`: passed, MkDocs build 1.48 seconds. Existing
  unlisted-page notices concern faulted-write-ci-handoff, security-backports,
  and the livepatch template; no new navigation warning was introduced.
- Final-head Nix system evaluation of normal QEMU stable, external ZFS stable,
  and unstable profiles: passed, recorded below. Stable/external both resolve
  Linux 6.12.120 and the exact archive/hash. Unstable remains 6.18.49.
- `nix build --no-link --print-out-paths --impure --expr` selecting only the
  normal stable `c.boot.kernelPackage.src`: passed, realizing the exact source
  archive above. No kernel compilation or VM execution was started.
- `nix eval --raw .#ci-toplevel-kernel-6_12_120.drvPath`: passed, exact closure
  derivation `/nix/store/23f5cplj9fiw22ssnpjlb7b8fkv9r54w-vpsadminos-system-vpsadminos-26.05.git.64e137c.drv`.

## Evaluated package identities

The JSON supporting these values is disposable `package-identities.json` in this
session; the durable identity and result summary is here.

| Profile | Linux derivation | Kernel-facing ZFS derivation |
| --- | --- | --- |
| stable | `/nix/store/8g0d4brdksipvbpmfz1503b1vngjllka-linux-6.12.120.drv` | `/nix/store/n8m9aiqkfqi3plwh9hn6l9dbfhqc7iw9-zfs-builtin-2.3-vpsadminos-6.12.120.drv` |
| external | `/nix/store/rr86nwqf919zw5gfv8x0k4f6ff95m6gc-linux-6.12.120.drv` | `/nix/store/pld70cfb8px3i9zgcawaf1v2jvr8gx76-zfs-kernel-2.3-vpsadminos-6.12.120.drv` |
| unstable | `/nix/store/jc8n7yv848b9xay2bwc7g0c166mnln56-linux-6.18.49.drv` | `/nix/store/sg3lcyhmkm19vzlbdqcvpyh23i88fn0x-zfs-builtin-2.3-vpsadminos-6.18.49.drv` |

- Stable builtins-config / external Linux: `/nix/store/rr86nwqf919zw5gfv8x0k4f6ff95m6gc-linux-6.12.120.drv`.
- Actual Linux fixed-output derivation: `/nix/store/79zbm3wmpz5arn5mw89544l7bhg1d3pw-51d3bf4c5324ac7d915770e82bba230dcd67959d.tar.gz.drv`.
- Stable ZFS userspace: `/nix/store/vpvdy6pbvk68j5kl9djr2za8pj9w71zz-zfs-user-2.3-vpsadminos.drv`.
- Stable ZFS source in both kernel modes and userspace: `/nix/store/gfbfdram71x5imp44590b04pc0wch182-source`.
- Both stable kernel-facing ZFS paths contain `zfs235-free-account.patch`;
  userspace has no package patch, preserving the predecessor distinction.
- Actual Linux patch lists contain the same Nixpkgs bridge STP helper and
  local randstruct seed patch in stable and external modes; no private patches.
- OS flake source used in package patch contexts: `/nix/store/0b2amz54lwjdiqpsx3gi3vi38cchp9kg-source`.

## Complete unchanged flake input graph

- `flake.nix` SHA-256: `67e88dfe510bd5981ac55b4a9fcafa621379b1429b376c06e0d23493ba2124f4`.
- `flake.lock` SHA-256: `f3a1c03cf962939c91292b867c9654c31dda0f5aa4d2a14a213a03391d529b29`.

Root edges: impermanence → impermanence, netlinkrb → netlinkrb, nixpkgs →
nixpkgs_2, nixpkgsUnstable → nixpkgsUnstable, ruby-lxc → ruby-lxc.
Impermanence edges: home-manager → home-manager, nixpkgs → nixpkgs.
Home-manager follows impermanence/nixpkgs. No input or follows edge changed.

| Locked node | Source | Full revision | NAR hash |
| --- | --- | --- | --- |
| home-manager | nix-community/home-manager | `c47b2cc64a629f8e075de52e4742de688f930dc6` | `sha256-kkgA32s/f4jaa4UG+2f8C225Qvclxnqs76mf8zvTVPg=` |
| impermanence | nix-community/impermanence | `fa627f4c8b8e92f58f58a73d99ee4e1304e64eb2` | `sha256-s0TeXWG5Ci75Y/Hzon0Z7NrN/fG773Rc54/z6oPFszQ=` |
| netlinkrb | vpsfreecz/netlinkrb | `d9de53d843d2586ffa5b7b404887fa801c697ddf` | `sha256-0bXTWUdUDr2XP+bEIfIbxXap8Niva/IoPXTxFeXXImg=` |
| nixpkgs | nixos/nixpkgs | `e4bae1bd10c9c57b2cf517953ab70060a828ee6f` | `sha256-Kell/SpJYVkHWMvnhqJz/8DqQg2b6PguxVWOuadbHCc=` |
| nixpkgsUnstable | NixOS/nixpkgs | `e713fda5ec9fad59317d86214b1ee646a11896ea` | `sha256-OKvZpNQnLc24N/vuklyiHDYmFT4ZQRb5b3Rovh1/Hkg=` |
| nixpkgs_2 | NixOS/nixpkgs | `9aa1957a97793db1ac0df0b9f6a9d1da286a24f9` | `sha256-n1a5xx+EsopmJXtW7iCKm/ZdWxndx4FJT8ZFpGbvkXo=` |
| ruby-lxc | vpsfreecz/ruby-lxc | `004bf35eb90d41ba60b347b5b1e73d868a4f95d9` | `sha256-guAdOSP9MyCL3BQ1LGXAhcCoXgEU1fUE69d2ATMqUGE=` |

## Complete-history, migration and documentation inventory

- OS has one final stable-kernel pin stream in one logical commit. The independent
  docs correction is separately useful and reversible. No intermediate repins,
  fixup/WIP, superseded approaches or transitional compatibility paths ship.
- Linux has exactly the 50 predecessor owners in their original dependency order;
  all are unchanged transplants, including six generic subjects without the
  product prefix. Original author/message provenance and patch versions remain.
  Scratch/partial recovery refs are backup evidence, not shipping extra commits.
- No migrations, schema changes, persisted-state conversions, releases or
  deployments were introduced. The candidate Linux source is published only on
  its dated preparation branch; no OS default integration or deployment occurred.
- Documentation routing: kernel-maintainer partial-clone recovery → reusable
  maintainer operations → `docs/os/kernel-updates.md`, already linked by README
  and update-kernel skill → demonstrated source operations and matching upstream
  Git 2.54 callback. All original inventory/conflict, backup, missing-content,
  preservation and verification requirements remain; no instructions were moved.
- Exact refs, temporary paths, command effects and this update's results →
  individual execution/review evidence → this receipt and lead-owned plan/state.
- No supported upgrade or rollback path is retired. Old catalog entries and
  source refs remain; new pool features and livepatch qualification are excluded.

## Review and longer-check handoff

Risk is high because the delivered kernel runs host/container isolation and ZFS
interfaces. Suggested final-review coverage is general, architecture/repetition,
scope/proportionality, and risk/compatibility; the lead selects and invokes the
retained independent reviewer. Review the complete Linux old/new ranges and
50-row correspondence, plus OS base-to-head two-commit series/final three-file
diff. Require explicit whole-history and no-migrations conclusions.

At this handoff, longer product checks awaited final independent review. The
lead-coordinated monitor batch should use canonical OS worktree at final head
`64e137c27c4a0840c3e2f84ae4f61c195e11391a`, unchanged locked graph above, and
Linux `51d3bf4c5324ac7d915770e82bba230dcd67959d`:

1. `make OUTPUT=ci-toplevel-kernel-6_12_120 toplevel`. The exact closure derivation
   is above. A local kernel build is expected only for this intentional source
   update if its exact derivation is not cached; record that reason before build.
2. Discover then run `zfs/boot-modes`, `kernel/module-autoload`, and
   `osctl/nfs-cancellation` using the existing test-runner. Check their effective
   stable guest selection and preserve booted release/source evidence. NFS
   asserts the catalog release/revision; ZFS tests both module modes and payload
   integrity across snapshot/clone/rollback/send-receive. Module-autoload covers
   enabled/disabled container policy. No unstable kernel test counts for .120.
3. Only after review and exact-head product validation, check and publish the
   exact final Linux SHA to `refs/heads/vpsadminos-6.12.120` and freshly verify
   remote equality. Preserve an unexpectedly different existing version ref.

Source/procedure/static checks do not establish boot, module ABI, ZFS runtime,
NFS cancellation or hardware qualification. No default merge/deployment is
authorized. Session remains open; lead owns review invocation and acceptance.

## Final feature publication and automatic CI

OS feature push exited 0. Fresh remote read of
`git@github.com:vpsfreecz/vpsadminos.git`
`refs/heads/2026-11-30-vpsadminos-kernel-update` equals final OS
`64e137c27c4a0840c3e2f84ae4f61c195e11391a`. Fresh `origin/staging` stayed at
`1eea04b4c674aa10e76b0dbe32cf086a6f10c283`; no rebase was needed.
The canonical feature worktrees are clean. Conflict-marker scan passed for all
113 changed Linux files, and canonical Linux has no active rebase.

Exact-head GitHub listing found these automatic queued runs; neither was awaited
or canceled, and neither replaces the target-specific product checks:

| Workflow | Workflow ID | Run / attempt | Exact head / status |
| --- | --- | --- | --- |
| CI | 162100852 | [46470027272](https://github.com/vpsfreecz/vpsadminos/actions/runs/46470027272) / 1 | `64e137c27c4a0840c3e2f84ae4f61c195e11391a`, queued |
| Livepatch qualification | 418457006 | [46470027472](https://github.com/vpsfreecz/vpsadminos/actions/runs/46470027472) / 1 | `64e137c27c4a0840c3e2f84ae4f61c195e11391a`, queued |

## Prepared monitor batch (subsequently executed as recorded below)

- CWD: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-30-vpsadminos-kernel-update/vpsadminos`.
- Revision: `64e137c27c4a0840c3e2f84ae4f61c195e11391a`; Linux and flake identities above.
- Complete batch log: `/home/aither/workspace/ai/vpsfree.cz/work/2026-11-30-vpsadminos-kernel-update/kernel-product-checks.log`.
- Owned future native test state root: `/tmp/2026-11-30-vpsadminos-kernel-update-64e137c-tests`.
- Exact argv prefix: `["nix", "develop", "--command", "bash", "-euo", "pipefail", "-c", BODY]`.
  `BODY` is the following literal shell text; the watcher preserves its exit status
  and full stdout/stderr in the batch log. No total build timeout is prescribed.

```sh
test "$(git rev-parse HEAD)" = 64e137c27c4a0840c3e2f84ae4f61c195e11391a
test -z "$(git status --porcelain)"
unset VPSADMINOS_CONFIG
test ! -e os/configs/tests.nix
test ! -e os/configs/local.nix
test ! -e /tmp/2026-11-30-vpsadminos-kernel-update-64e137c-tests
make OUTPUT=ci-toplevel-kernel-6_12_120 toplevel
for test_id in zfs/boot-modes kernel/module-autoload osctl/nfs-cancellation; do
  selection=$(./test-runner.sh ls "$test_id")
  printf '%s\n' "$selection"
  test "$selection" = "$test_id"
  ./test-runner.sh test \
    --state-dir /tmp/2026-11-30-vpsadminos-kernel-update-64e137c-tests \
    "$test_id"
done
```

CLI inspection confirms it consumes only `args[0]` as the path pattern. Use
one exact test ID per invocation, as above; passing three positional IDs would
not select three cases. All three are registered singleton-script test paths.
No source/test edits or tests were run to prepare this command. Current checkout
has neither local override file.

Effective guest selection: `tests/make-test.nix` imports the ordinary vpsAdminOS
base and each fixture's configuration. The ZFS fixture changes only built-in vs
external ZFS; module-autoload changes only policy; neither overrides the stable
selector. NFS explicitly forces the catalog stable selector and derives expected
release/revision from its selected record. Unsetting `VPSADMINOS_CONFIG` prevents
an environment-supplied diagnostic system from replacing this configuration.

Desired normal-log boot evidence: Linux 6.12.120 console banner for all guests;
ZFS's actual `uname -r`/module-provider output in both modes; and NFS's exact
`uname -r` plus `kernelSourceRevision` assertion against
`51d3bf4c5324ac7d915770e82bba230dcd67959d` in security-evidence.json. Preserve
normal machine console/shell logs and generated test configuration paths under
the state root, including all module-autoload guests. That suite lacks its own
release assertion, so combine its configured exact kernel/boot path with the
retained console banner; do not claim an extra source assertion was run there.
The watcher reports raw evidence and any failures; implementer0 owns diagnosis
and fixes. Stop the baseline batch after these checks pass; broaden only for a
concrete failure or adapted behavior.

## Detached staging target preparation

This is preparation within package I under the lead's conditional integration
approval, not integration execution. The active product operation keeps its
original feature checkout and input identities.

- Fresh canonical fetch of `origin/staging` returned
  `1eea04b4c674aa10e76b0dbe32cf086a6f10c283`, equal to the reviewed base.
- Detached target: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-30-vpsadminos-kernel-update/vpsadminos-merge-target`.
- Target common repository: `/home/aither/workspace/ai/vpsfree.cz/repos/vpsadminos.git`;
  own Git directory: `/home/aither/workspace/ai/vpsfree.cz/repos/vpsadminos.git/worktrees/vpsadminos-merge-target`.
- Target HEAD remains `1eea04b4c674aa10e76b0dbe32cf086a6f10c283`, detached, with clean tracked/index
  state. Only ignored development gems/Gemfile.lock were prepared locally.
- Reviewed source final head remains `64e137c27c4a0840c3e2f84ae4f61c195e11391a`.
- No stale-baseline gap was observed. The lead must check the remote afresh in
  its eventual critical section; this receipt does not freeze the remote.

The ordinary `git worktree add --detach` created the target, then exited 1
because the host Overcommit 0.71 used legacy config-signature lookup. Its shared
master script matched that host version exactly; no shared hook rewrite occurred.
The already created checkout was retained and repaired in place.

The lead approved complete hook isolation through command-local
`core.hooksPath`. Active common inventory contains exactly these ten framework
files (nine callbacks plus master helper), all executable regular files with
SHA-256 `a81910ebf3fd7a535b81cc3497d14bbed38190d6e2a6473ee71f04634c516cc5`:

commit-msg, overcommit-hook, post-checkout, post-commit, post-merge, post-rewrite, pre-commit, pre-push, pre-rebase, prepare-commit-msg.

There were no additional active non-framework files, symlinks or hook
subdirectories to preserve. Git's inactive sample files remain untouched.
The full standard Overcommit 0.76 set was installed under
`/home/aither/workspace/ai/vpsfree.cz/repos/vpsadminos.git/worktrees/vpsadminos-merge-target/hooks`, with the identical callback/name set. Every installed isolated
script has SHA-256
`247d2a1d4fc3d57c2bfc906697f298f703a57d44491db6d2a2b16315e322be12`.
No callback was silently omitted.

The repository also has a tracked Nixfmt plugin,
`.git-hooks/pre_commit/nixfmt.rb`, SHA-256
`d93fa52773b532152bc7aed275d1ef01d817da3170abc6fe5953ca66c8a9894e`; it is byte-identical between target and feature.
This corrects the initial setup shorthand that said there was no custom hook
code. The shared Git callbacks themselves are standard framework scripts.
The target's `.overcommit.yml` is also byte-identical to the reviewed feature,
SHA-256 `94ef6446fbb985c77838135a064548e41243afee72f3c2cfd3f8eb01d3b09261`, preserving Nixfmt, RuboCop,
KernelEntryCorrectness and all framework defaults.

Prepared with this exact command-local environment and repository Nix entry:

```sh
GIT_CONFIG_COUNT=1 \
GIT_CONFIG_KEY_0=core.hooksPath \
GIT_CONFIG_VALUE_0=/home/aither/workspace/ai/vpsfree.cz/repos/vpsadminos.git/worktrees/vpsadminos-merge-target/hooks \
nix develop --option max-jobs 0 --option builders '' --command overcommit --install
```

The Nix environment was available without a Nix build; its ordinary shell hook
installed the target-local development gems. It resolves Ruby 3.4.12, Overcommit
0.76.0, Nixfmt 1.5.0, RuboCop 1.75.8 and Python 3.13.18. No shared
`core.hooksPath` was stored. No verification-disabling option was used.

Readiness results:

- `overcommit --list-hooks` loaded the complete configuration.
- Isolated `post-checkout BASE BASE 1` and `post-merge 0` entry points exited 0.
- Configuration signature verification stayed enabled and the configuration
  signature was verified.
- The normal pre-commit base initialization and built-in/plugin loaders verified
  existing Nixfmt and KernelEntryCorrectness plugin/ad-hoc trust, without running
  hook checks. Initial metadata-only probes omitted framework base initialization;
  corrected initialization passed. This was probe setup, not a product failure.
- Existing shared hook files, common config and all seven approval-history records
  matched their before/after names and content hashes exactly. The standard
  installer's idempotent config/signature update preserved those existing values.
- Common config SHA-256 remained `c72d6a6f73d6a86c96e773b82bdac94be7a6b88228c7d9cf847d8fe484b52386`.
- Feature logical index entries/flags SHA-256 remained
  `48537bce53e05beac715db78b88ecad30b974758bebd6eec8ae12a05e4ef083d`; feature head remained the reviewed
  final head above.
- Feature flake.nix SHA-256 remained `67e88dfe510bd5981ac55b4a9fcafa621379b1429b376c06e0d23493ba2124f4`;
  flake.lock SHA-256 remained `f3a1c03cf962939c91292b867c9654c31dda0f5aa4d2a14a213a03391d529b29`.
- No feature source/staged/flake input was changed, and no product build/test,
  rebase, merge, push to staging, claim or cleanup was performed.

Later lead-owned commands, **not executed**, inside the same prepared target
Nix environment, after accepted CI/product results and fresh claim/target/head
checks:

```sh
git -c core.hooksPath=/home/aither/workspace/ai/vpsfree.cz/repos/vpsadminos.git/worktrees/vpsadminos-merge-target/hooks merge --ff-only 64e137c27c4a0840c3e2f84ae4f61c195e11391a
git -c core.hooksPath=/home/aither/workspace/ai/vpsfree.cz/repos/vpsadminos.git/worktrees/vpsadminos-merge-target/hooks push origin HEAD:refs/heads/staging
git ls-remote --heads origin refs/heads/staging
```

Enter the target's `nix develop --option max-jobs 0 --option builders ''`
environment before the claim; the lead's body owns acquire/fresh checks, these
ordinary commands, remote equality proof and explicit release. Both mutations
must retain the shown command-local hooks path and repository Nix/Gemfile
environment. Inspect required hook outcomes before push even if Git exits zero.
A moved target, hook intervention or uncertain mutation returns to the selected
coordination recovery procedure; no rebase is prepared while the original product
operation remains active. Target and feature worktrees are retained.

## Accepted product outcome and final identity evidence

Lead handed back native monitor operation
`cbf21059-91ec-4139-91bf-271417493e59` as terminal PASSED: native command session
25331 joined with exit 0, reported elapsed 22,218,000 ms. The batch body above
ran unchanged against OS `64e137c27c4a0840c3e2f84ae4f61c195e11391a` and Linux
`51d3bf4c5324ac7d915770e82bba230dcd67959d`, after the no-findings final review
in [review.md](review.md). No source changes followed review. The log ends with
`SOURCE_EXIT_STATUS=0`; this evidence assembly started no build, test or watcher.

Full batch output is `kernel-product-checks.log` in this receipt's directory.
The three existing state directories beneath
`/tmp/2026-11-30-vpsadminos-kernel-update-64e137c-tests` contain `config.json`,
`test-result.txt`, `test-runner.log` and the normal machine console, shell and
process logs:

| Exact test ID | State directory basename | Completed result |
| --- | --- | --- |
| `zfs/boot-modes` | `os-test-zfs__boot-modes-d33d2152` | 2/2 examples; expected_success; 1105.23 s |
| `kernel/module-autoload` | `os-test-kernel__module-autoload-c6f165d1` | 16/16 examples; expected_success; 1055.72 s |
| `osctl/nfs-cancellation` | `os-test-osctl__nfs-cancellation-e35cd711` | 66/66 examples; expected_success; 6730.95 s |

All three configurations have `attempts = 1`, `expectFailure = false`, with no
skipped/pending examples in these results. The existing module-autoload scheduler
warned that its two guests exceeded the momentary 14.7 GiB shared-memory budget;
it ran alone and completed successfully. No retry or changed test input was used.

### Realized closure and exact kernel outputs

`os/result/toplevel` resolves to
`/nix/store/c9r0sjfh2h0c2q1vklw7asbcsjnm0ff9-vpsadminos-system-vpsadminos-26.05.git.64e137c`,
the output of the previously evaluated exact closure derivation
`/nix/store/23f5cplj9fiw22ssnpjlb7b8fkv9r54w-vpsadminos-system-vpsadminos-26.05.git.64e137c.drv`.
Its stored security evidence identifies OS `64e137c27c4a0840c3e2f84ae4f61c195e11391a`,
`revisionDirty = false`, kernel version/module release `6.12.120`, Linux revision
`51d3bf4c5324ac7d915770e82bba230dcd67959d` and Nixpkgs
`9aa1957a97793db1ac0df0b9f6a9d1da286a24f9`.

Read-only inspection of the existing derivations and output links confirms:

| Output | Realized store path |
| --- | --- |
| Builtin-mode Linux (`8g0d4br…` derivation above) | `/nix/store/kgqjdx7ll88babnbihrk8915y2mhn5yq-linux-6.12.120` |
| Its dev output; closure `kernel-dev` | `/nix/store/20cd59j90r23rnpiixqvsvv709w4w3nj-linux-6.12.120-dev` |
| External/builtins-config Linux (`rr86nwq…` derivation above) | `/nix/store/sjqz3q45yx3nmr14nmpm7rxrpa2c2djh-linux-6.12.120` |
| Its dev output; closure `kernel-for-builtins-config-dev` | `/nix/store/lnv22g6ag2pvj5nmfrw45sic6kp6dfnm-linux-6.12.120-dev` |
| External ZFS (`pld70cf…` derivation above) | `/nix/store/b8r02iq71y4313n736mlsvs9zj7xzzvw-zfs-kernel-2.3-vpsadminos-6.12.120` |
| Builtin-mode module tree | `/nix/store/8wchsa91rcs8xy37b5my5dpp14c1mf6f-linux-6.12.120-modules` |
| External-mode module tree | `/nix/store/jqs6bj4cp91cqz91qpp9gk35b7nxph03-linux-6.12.120-modules` |

Both Linux derivations use the exact realized archive
`/nix/store/cmm7hchgbbhckfgci7zn1lrnl5fg9cyq-51d3bf4c5324ac7d915770e82bba230dcd67959d.tar.gz`.
The complete source/input graph, archive-byte hash, ZFS source and package-layer
decisions remain those already recorded above; no input refresh occurred.

### Existing guest identity assertions and their limits

Every guest's `config.json` kernel path matches its process log's `KERNEL` field
at QEMU launch. The four builtin-mode guests use `kgqjdx7…/bzImage`; external ZFS
uses `sjqz3q45…/bzImage`. Their exact configured system outputs are:

| Guest | Toplevel store output |
| --- | --- |
| `builtin_zfs` | `/nix/store/sazx36i4rqd4vzznjhb62pl3473gjc63-vpsadminos-system-vpsadminos-26.05.git.64e137c` |
| `external_zfs` | `/nix/store/bblqnbf0cb7bn42fxlq3z01pdxmv22zq-vpsadminos-system-vpsadminos-26.05.git.64e137c` |
| `autoload_disabled` | `/nix/store/kbg1y7g82zfdk1q8bc6c00siaqa3rxbc-vpsadminos-system-vpsadminos-26.05.git.64e137c` |
| `autoload_enabled` | `/nix/store/idgzjd0wiwydvy0xr7kcp8qb93w4m33l-vpsadminos-system-vpsadminos-26.05.git.64e137c` |
| NFS `machine` | `/nix/store/zxl1l73x7qg2mjd0r72lfdnf489ldhfb-vpsadminos-system-vpsadminos-26.05.git.64e137c` |

Each stored guest security-evidence.json names OS `64e137c…`, release `6.12.120`,
Linux `51d3bf4…` and the same locked Nixpkgs revision. The runner's captured
repository output is
`/nix/store/hfj58dm9dmfmd1i788cj02dksv7j8sp7-test-runner-repository-source`, pointing
to `/nix/store/ak4m1zfa2kgblr96110z0ffmg6v8c7ic-source`. Its `revisionDirty = true`
is retained truthfully: this path snapshot includes ignored `.gems`,
`Gemfile.lock`, `result` and `site`. A bounded static comparison using the reviewed
commit's native `git ls-tree -rz` inventory and Git blob hashing found all 2509
tracked blob contents and executable modes equal, with zero mismatches. The
feature checkout remains clean at the same final head. No dirty source edit or
new kernel source/configuration is hidden by the metadata difference.

- Both ZFS shell transcripts assert `uname -r` equals configured `6.12.120`.
  Builtin `modinfo` resolves exactly to
  `/nix/store/kgqjdx7ll88babnbihrk8915y2mhn5yq-linux-6.12.120/lib/modules/6.12.120/kernel/fs/zfs/zfs.ko.xz`;
  external resolves exactly to
  `/nix/store/b8r02iq71y4313n736mlsvs9zj7xzzvw-zfs-kernel-2.3-vpsadminos-6.12.120/lib/modules/6.12.120/extra/zfs.ko.xz`.
  `/proc/modules` and sysfs checks establish loaded ZFS; module-provider checks
  establish configured resolver provenance, without claiming a hash of the
  already-loaded module bytes. Snapshot, clone, rollback and send/receive payload
  integrity checks and their dataset cleanup passed in both modes.
- NFS `machine-shell.log:133` executes
  `test "$(uname -r)" = 6.12.120 && uname -r`, returning release `6.12.120` and
  status 0. At line 151, the exact `kernelSourceRevision` grep against
  `51d3bf4c5324ac7d915770e82bba230dcd67959d` succeeds; its returned JSON also names
  the reviewed OS head. All protocol/lifetime/isolation/stress examples passed.
- Module-autoload has no direct runtime release/source assertion. The retained
  quiet/loglevel-4 consoles omit a Linux version banner. Successful boot and
  policy/module operations, exact configured and launched `kgqjdx7…/bzImage`,
  its proven derivation/archive identity and stored guest evidence bind both
  guests to this target. No extra `uname`, banner or source assertion is claimed.

### Batch effects and retained resources

All five machine process logs record `qemu_exit` status 0 followed by native
destroy completion; consoles end with power down. Their QEMU PIDs (2748118,
2787596, 2867689, 2925167, 3025583) are absent. All five virtiofsd logs report
client disconnect/shutdown and their pidfile PIDs (2748082, 2787550, 2867665,
2925087, 3025485) are absent. Read-only process inspection found no remaining
command referencing this exact test-state root. No sockets, disk images or
guest subdirectories remain there. The repository-source lease directory
`/run/user/1000/os-test-runner-repository-sources-1000` is empty.

The retained state root contains only 37 evidence/configuration/lock/pid files;
these and the batch log are preserved for acceptance. Ignored build/result links,
Nix store outputs and the existing scratch/backup source resources remain.
No live guest/service needs an owner stop; no files, worktrees, refs or session
resources were removed during evidence assembly. There was no host deployment,
profile activation, integration claim or session lifecycle action.

## Final Linux version publication

After the no-findings final review and the exact-head successful product outcome,
the fresh SSH check of `refs/heads/vpsadminos-6.12.120` returned no ref, exit 0.
Publication then used the same proven nonpromisor object view and canonical SSH
origin, without changing shared configuration:

```sh
GIT_NO_LAZY_FETCH=1 git --git-dir=/tmp/2026-11-30-kernel-acquisition.tJyG5m ls-remote --heads origin refs/heads/vpsadminos-6.12.120
GIT_NO_LAZY_FETCH=1 git --git-dir=/tmp/2026-11-30-kernel-acquisition.tJyG5m push origin 51d3bf4c5324ac7d915770e82bba230dcd67959d:refs/heads/vpsadminos-6.12.120
GIT_NO_LAZY_FETCH=1 git --git-dir=/tmp/2026-11-30-kernel-acquisition.tJyG5m ls-remote --heads origin refs/heads/vpsadminos-6.12.120 refs/heads/2026-11-30-vpsadminos-kernel-update
```

The ordinary push (native command session 29304, Git PID 4093458) was joined with
exit 0 and `[new branch]`. It took local Git processing time before completing;
no duplicate attempt or promisor/config workaround was introduced. Fresh SSH
readback completed with exit 0 at the 2026-11-30T21:22:56Z checkpoint:

```text
51d3bf4c5324ac7d915770e82bba230dcd67959d refs/heads/vpsadminos-6.12.120
51d3bf4c5324ac7d915770e82bba230dcd67959d refs/heads/2026-11-30-vpsadminos-kernel-update
```

Remote: `git@github.com:vpsfreecz/linux.git`. Tested/published Linux head:
`51d3bf4c5324ac7d915770e82bba230dcd67959d`, tree
`2e82febdba65eae5d5607d0e0e3a263270f6261f`. Consuming OS catalog revision:
`64e137c27c4a0840c3e2f84ae4f61c195e11391a`,
`os/packages/linux/catalog/6.12.120.nix`, retaining that full SHA and archive-byte
hash `sha256-TsKx9JuHExFiZ40YfscNXNoU1I4XPx6KPv6NKm/Nsxc=` for
`https://github.com/vpsfreecz/linux/archive/51d3bf4c5324ac7d915770e82bba230dcd67959d.tar.gz`.

The dated candidate and both canonical dated backup refs remain unchanged.
Linux is published, not merged: no default/series ref or downstream tag was
changed, and no existing version ref was repointed or forced. All owned commands
are joined. OS staging integration remains with the lead after main CI and Q
qualification acceptance; this publication makes no Q qualification, hardware
verification or deployment claim. No source fixes or new product checks remain
in I on the supplied outcome.

## Original main CI failure: preserved evidence and accepted diagnosis

The later terminal failure of original CI run
[46470027272](https://github.com/vpsfreecz/vpsadminos/actions/runs/46470027272),
workflow 162100852, attempt 1, is at the unchanged OS head
`64e137c27c4a0840c3e2f84ae4f61c195e11391a`. The existing local exact-kernel closure,
84 VM examples and Linux publication remain passing evidence. No rerun was used
to diagnose or replace this failure.

One bounded acquisition preserved the attempt's jobs, complete workflow log
archive, artifact metadata and complete native test-log artifact under the
Git-ignored, untracked `ci-original-46470027272/` beside this receipt:

- `jobs.json`: `gh api --paginate --slurp repos/vpsfreecz/vpsadminos/actions/runs/46470027272/attempts/1/jobs`.
- `logs.zip`: `gh api repos/vpsfreecz/vpsadminos/actions/runs/46470027272/attempts/1/logs`;
  220120 bytes, SHA-256 `8be3a6717adbcc8d18bcb897f4a456d2369ad1ac3d5a6750a233803010e0a4c1`.
- `artifacts.json`: `gh api --paginate --slurp repos/vpsfreecz/vpsadminos/actions/runs/46470027272/artifacts`.
- `artifact-15438342359.zip`: `gh api repos/vpsfreecz/vpsadminos/actions/artifacts/15438342359/zip`;
  artifact `os-test-logs-46470027272-1-native`, 3216508 bytes, 864 members.
  Downloaded SHA-256 `6c499ee0e01e405a069a575077586fe328def6a691f8c2e9c8088332000ad0b6`
  equals the API artifact digest. All four requests completed with exit 0.

Build/cache job 142029075565 passed, including ZFS parity, toplevel build,
binary-cache copy and CI profile generation. Failed job
[142119553214](https://github.com/vpsfreecz/vpsadminos/actions/runs/46470027272/job/142119553214)
ran on `gh-runner2.int.vpsadminos.org`: step 5 **Run tests** exited 1; step 7
**Evaluate test results** correctly propagated one unexpected failure. Upload,
summary and native test-state cleanup passed. The native aggregate completed
319 scripts of 112 tests: 111 tests passed; the sole failed test was
`kernel/livepatch-set@production-manager-private-stack`.

The artifact's relevant prefix is
`os-test-kernel__livepatch-set__production-manager-private-stack-ca0167c9/`.
Its `test-runner.log` reports two failed examples out of eight:

1. **rolls back and reloads the tip, then returns to native**:
   `machine-shell.log:461` runs `live-patches unload`; it fails after 2.4 s with
   `cannot read state file /sys/kernel/livepatch/lp_612120_2_2d407721984d/replace`.
   State diagnostics then show enabled/transition/replace all missing and
   current release `6.12.120.1`, the expected rollback from ordinal 2.
2. **keeps a verified prefix when the next admitted module cannot load**:
   the previous example left ordinal 2 `disabled-present`, so `load 2` refuses
   that residue before attempting insertion. The example expected a fresh
   failed insertion and `partial/inconsistent`. Its state assertion therefore
   fails as a consequence of the interrupted unload cleanup.

Root cause is a production userspace time-of-check/time-of-use race, exposed on
the new stable target, rather than a runner/build/input failure. In
`os/modules/services/livepatches/default.nix:1063`, the reverse-wait loop tests
that `patch_dir` exists, then calls `read_runtime_state` at line 1068. That helper
separately reads `enabled`, `transition` and `replace` (lines 769–776);
`read_boolean` also separates its file test and `cat` (lines 587–595). The kernel
can finish reversal and remove this sysfs directory during those reads. The
loop treats that expected completion as a hard collection failure and returns
before `finish_unload_cleanup` at line 1101 can remove the module and its owned
release link/marker.

The existing artifact proves this boundary: `machine-failure-diagnostics.log`
records ordinal-2 unpatching complete at 23:02:00 +0100, matching the failed read;
the next status reports ordinal 2 disabled-present and the predecessor release.
Its initial `uname -r` is `6.12.120`; this private fixture uses generated modules
`lp_612120_1_e9f9de222e44`, `lp_612120_2_2d407721984d` and
`lp_612120_3_bcb3cf6ad393`. The fixture's native disable/real sysfs path exercises
the production manager. There is no evidence here of a Linux replay defect or
an invalid archive. The other six examples, including all boot/switch policies,
passed. The four fixture guests exited QEMU with status 0 and native destroy
completion in their preserved logs.

Q successor `d63539ec7305aafa5aba0c19422197caabd46747` inherits the same manager
and private fixture: native base-to-successor filename comparison contains
neither path. The Q scheduling changes do not repair this race, so a green
rerun alone would not resolve it. No Q source, receipt, branch or runtime reader
was modified or duplicated during diagnosis.

Smallest repair proposal: only when state collection fails inside the reverse
wait, recheck whether the exact patch directory has disappeared. If absent,
require the existing expected rollback-release verifier before following the
existing ownership-checked cleanup; if present, unreadable or malformed state
remains a hard failure. Keep load/preflight/identity/lock/deadline and cleanup
checks intact. Extend the existing synthetic fixture in
`os/modules/services/livepatches/tests/default.nix` with deterministic removal
between state reads, plus present-directory failure and wrong-release controls.
After quick fixture checks and final independent review, use only the exact
private-stack runtime fixture to validate this repair; do not repeat the full
kernel or 84-example campaign without changed inputs or contradiction.

Lead accepted this diagnosis and assigned the separate narrow repair phase M
to implementer0, with architect-owned amendment and lead release required before
manager/test edits. I diagnosis is delivered; original source/publication and
all acquired evidence remain intact. M has its own `livepatch-unload.md` receipt
and isolated checkout; it does not change the meaning of I's passing evidence.

