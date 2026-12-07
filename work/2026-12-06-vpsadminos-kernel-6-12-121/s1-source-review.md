# S1 Linux 6.12.121 source review packet

Owner: implementer0. Source implementation and quick checks complete; candidate
publication receipt is appended below. Independent review,
exact-head product qualification and final version-branch publication remain.
No Linux/default or series merge, OS integration or deployment was performed.

## Exact source and scope

- Old upstream base: `fa3ff5a9ce6f5ada4510bda0d8b891018a0be4b7`.
- Packaged old head: `51d3bf4c5324ac7d915770e82bba230dcd67959d`.
- New upstream base: `9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4`.
- Final head: `06c6191d104083b0d667f12bc3b7e9df20f2c397`.
- Final tree: `eabd50de24c416dd4772a32bb54363350eed1a6c`.
- CPU-view owner: `1fd0f7d15175720bd6f82d917f31579d8c9026f6` (v37).
- Canonical worktree: `worktrees/2026-12-06-vpsadminos-kernel-6-12-121/linux`.
- Dated branch: `2026-12-06-vpsadminos-kernel-6-12-121`.

Both old and new downstream ranges have 50 commits, no merges. All first 22
replayed commits retain their exact identities in the final ancestry. All 49
unadapted logical patches have identical stable patch IDs, subjects, per-owner
file paths, status and mode mappings. The CPU owner retains its old 16 paths and
adds `kernel/compat.c`; its only new behavior is implemented in that file,
`kernel/sched/syscalls.c` and `include/linux/sched.h`. Every generic patch is
retained. No patch was labelled upstreamed, omitted, added as a new owner or
reordered. The syslog header's rename/delete/add mapping is preserved.

The new base is an ancestor of the final head, so upstream 6.12.121 changes,
including SMT/core hotplug, sched_ext and cpuset-partition fixes, remain present.
Makefile reports 6.12.121 with empty EXTRAVERSION. See S0 for authoritative
annotated/peeled release tags and the independently public predecessor catalog.

## Native affinity implementation and provenance

The existing `sched_getaffinity(pid_t, struct cpumask *)` body and declaration
remain byte-identical to packaged old_head. Native and compat wrappers share
`sched_getaffinity_user`, declared normally in sched.h beside the old helper.
No module export, syscall ABI replacement, producer wrapping, renamed compat
body, GCC livepatch pragma or source-position balancing was introduced.

Behavior follows the independently public userspace-affinity patch
`243846693169adda697bd0c1661aa52b80affa2f`, as published by OS revision
`7e09ce8109683e7b16ce8b6b65672a1699a07427`. Public source was read from the
canonical repository objects; no other session's source or records were copied.
Original Pavel Snajdr authorship and Jakub Skokan co-development/sign-offs are
retained, with accurate native adaptation and public-source provenance.

The packaged 6.12 owner was v20. The current public 6.18.49 catalog at OS
`281e8cf0263119590c931325f65b04a5ac1ebe5f` pins Linux
`a770f5086fc500ca258852aea1cb3e209a342d2b`; its same logical CPU-view owner
`7a4ebd109a8bbf97893b824101b59d73ab666470` is v36 and explicitly records the
6.12-to-6.18 lineage. Therefore this owner advances to v37. Its message preserves
6.12 v16-v20 history and explicitly labels v21-v36 as parallel 6.18 provenance,
without claiming those separate implementations were backported. v37 retains
the 6.12 v20 implementation plus the fitting-buffer correction.

The exact public parallel head was deliberately fetched into a fresh isolated
object repository with depth 70 and blob:none, with lazy fetch disabled. No
canonical refs, configuration or shallow boundary were changed for that read.

## Source control-flow evidence

| Contract | Exact source evidence / runtime limit |
| --- | --- |
| Zero/alignment | Both wrappers reject zero and retain their original native-word or compat-word alignment before allocation, lookup or copy. |
| Host-sized behavior | The original unsigned `len * BITS_PER_BYTE` classification routes directly to the unchanged helper, including ESRCH and LSM error handling. |
| Wrapped-large lengths | A classified-short request must also be nonzero and strictly below `DIV_ROUND_UP(nr_cpu_ids, BITS_PER_BYTE)`; large values wrapping the unsigned product cannot qualify. |
| Target authority/lifetime | One `find_process_by_pid` under RCU and the existing `security_task_getscheduler` gate precede the sole target fake-affinity snapshot under pi_lock; no second lookup or caller/quota applicability probe. Target is unused after leaving the snapshot scope. |
| Short failures | Allocation failure, absent target, authorization denial, false fake result and any valid high bit return EINVAL before copy. Short LSM-hook invocation is a deliberate internal ordering change; runtime denial/fault injection remains unrun. |
| Fitting/sparse/empty masks | `find_next_bit(mask, nr_cpu_ids, len * 8)` bounds actual valid bit positions; it never uses popcount or truncation and handles an empty mask without treating a sentinel as a CPU index. |
| Host-only/uninitialized bytes | Full zeroed cpumask allocation remains; accepted copies contain the target's existing fake snapshot. No real-mask fallback is allowed for short nonvirtual requests. |
| Copy/raw byte return/free | Both ABI suffixes from `if (ret == 0)` through function exit are byte-identical to old_head: capped length, native copy_to_user or compat_put_bitmap, EFAULT, raw byte return and free. Bytes beyond returned extent remain untouched; pre-existing faulting-copy partial effects remain possible. |
| Helper/module/namespace contracts | Existing helper unchanged, zero-success contract retained, PID namespace/LSM authority retained, no task-layout/topology/quota/setaffinity change and no new exported module ABI. |

## Quick checks and commands

- `merge-base --is-ancestor new_base final_head`: exit 0. Old ancestry/tag/version
  checks are retained in S0. Both final ranges contain 50 commits and no merges.
- `log --reverse --format='commit %H' --no-ext-diff --no-renames --full-index -p`
  over both complete ranges, piped through `git patch-id --stable`: 49 exact
  matches and one intended adapted owner. Per-owner raw path/mode/status
  comparison also passed; first 22 commit identities match the saved checkpoint.
- `range-diff --no-dual-color old_base..old_head new_base..final_head`: only
  owner 36 differs; full result is below. No extra, missing or empty owner.
- `git diff --check new_base..final_head`: exit 0. New source has no conflict
  markers or livepatch producer remnants.
- Exact-final source comparison: unchanged old helper body and both copy/free
  suffixes; correct zero/alignment, zero allocation, allocation-error mapping,
  native declaration and no live scratch rebase/cherry-pick state. Passed at
  `06c6191d104083b0d667f12bc3b7e9df20f2c397`.
- Linux 6.12.121 `scripts/checkpatch.pl --no-tree --strict --no-signoff` on the
  native correction, with its exact spelling/const-structure files: exit 0,
  zero errors, warnings and checks. Three initial style findings were folded
  into the CPU owner before the final head.
- Linux declares no repository hook framework and has only Git sample hooks.
  No hook was disabled or bypassed. All commit messages use temporary files.
- No compilation, VM run, product CI, module or ZFS qualification was run in S1.
  Those require independent review and the exact OS/source/config/input closure.
  Native/real IA32 execution, runtime host/virtual controls, EFAULT, quota/topology,
  modules and both ZFS modes remain product qualification gates. Difficult LSM
  denial/allocation/sparse-mask cases retain explicit source-only coverage here.

No new permanent documentation or tests belong in Linux for this bounded port;
the helper comment explains its userspace-only contract, OS tests own runtime
coverage, and this packet owns individual source/recovery/check evidence.

## Recovery and history provenance

The canonical old-head backup is
`refs/heads/backup/2026-12-06-vpsadminos-kernel-6-12-121-old-head` at old_head.
The first worktree setup lacked the lazy-fetch environment guard; it was stopped
before replay. Its checkout child finished local population, the command joined
exit 1, and its own branch was retained at old_head. No network-fetch child was
observed. The guarded normal dev-session retry registered a clean owned worktree.
All subsequent source operations kept `GIT_NO_LAZY_FETCH=1`.

The prescribed rerere-disabled/no-update-refs/reapply-cherry-picks/empty-stop
rebase reached owner 23. The early status sample
`9e73df3cbe0f63c3f1a63a9528c2b42796f8ad45` was owner 21 (Silence module lists),
not the final stopped head. Its backup retains its original `-replay-22` name
without relabelling that identity. Stop/join reconciliation established its
direct child `1c47e22b95a68019115ddb6218252a4fbb8f5589`, owner 22 (Virtualize
module parameters), as the actual clean stopped HEAD/index/worktree. That head
has a separate `-reconciled-22` backup. The journal had consumed owner 23 IPVS
without committing it, so scratch continuation explicitly began at owner 23.
Complete stopped journal/index/heads were saved before repair.

All 263 old changed old/new blobs and all target-delta objects were available;
no missing-object fetch was justified. The expensive path was local promisor
classification in a canonical object directory with 46,750 packs and 46,741
promisor markers. Scratch used no remotes/promisor config, canonical objects as
read-only alternates and 118 sparse path patterns. Only remaining owners 23-50
were continued with rerere/rename detection disabled; complete patch-ID and
path/mode/status evidence above proves preservation including the header rename.
No semantic source conflict required a resolution or old-owner version bump
except the intentional CPU-view adaptation.

The CPU-owner style amendment also exposed a still-running automatic-maintenance
child after its ref update. A subsequent style amendment left the final owner
`1fd0f7d15175720bd6f82d917f31579d8c9026f6`; the earlier preliminary v37
amend was `de25003eb65c451f14b1a571ebb14607ffe3f7c3` and is outside final history. The exact owned
maintenance child was stopped and joined; scratch-only automatic maintenance
was disabled. Canonical configuration and peer worktrees were unchanged; no shared pack
maintenance was run.

After correspondence, native Git fetched the final scratch source into the
canonical `-candidate` backup ref. Its connectivity child enumerated shared
promisor refs; the same operation completed naturally, without another transfer
or interruption. A bounded imported new_base..head object traversal contains
410 objects and zero missing entries, and the imported tree matches scratch.
The canonical stopped rebase was quit only after saving and reconciling its
clean owner-22 state. Final dated-branch checkout/equality/clean-state proof is
recorded with publication below.

All raw public-source diagnostics and recovery artifacts remain under
`/tmp/kernel-6.12.121-s0-implementer0-o96mmiaz`; no cleanup was performed.
No default/merged history was rewritten. The final series contains no fixup,
squash, WIP or follow-up repair owner. No database or persisted-state migration
was introduced or rewritten. Existing published source refs and old recovery
contracts are preserved. The final candidate requires independent whole-series
review; no earlier review is represented as certifying this exact head.

## Complete correspondence

| # | Old commit | New commit | Disposition |
| --- | --- | --- | --- |
| 1 | `7e10cef4f89990174f6442e5afd294e10e731d56` | `cab1610c87eb2c6871f804947f10bf7f983ef93c` | unchanged: identical stable patch ID |
| 2 | `90da1d3655c8278ab52c21a4762a4dc7c51024f6` | `af4097556586203e81ebba9290c9d0dacdacb29c` | unchanged: identical stable patch ID |
| 3 | `77ef825b9b51d74288e2559b77071335af1d401d` | `19d963c2039798ecb090a00c8ffcf715f53e389e` | unchanged: identical stable patch ID |
| 4 | `2771c5ab8c30c574aee7179e7e64d9ffcd1d7423` | `c96193785a24026ce3ac9b63687fa09567adb60d` | unchanged: identical stable patch ID |
| 5 | `685eef3da274d1b911ad404f4d81123aa5e96825` | `ee6e13c62089789a5466451b834ff695a24569b8` | unchanged: identical stable patch ID |
| 6 | `8101b9afc2b56eecc89519d13bd9280ce82fda0d` | `2b9f53d00623945f91752183032b546cc04856bd` | unchanged: identical stable patch ID |
| 7 | `b225d098fc292a0bdb1cb602e0689c4da26ff565` | `ed69a881fe751a1e1ce780eeffd29ad8f9813804` | unchanged: identical stable patch ID |
| 8 | `38b7679dd13653f3fc96416c1602f9fd4cc8fe03` | `c690eca7235635e9c76013b7d8743fcd66a406c4` | unchanged: identical stable patch ID |
| 9 | `626d7a8589c85da535ec79f5683cabd55d479917` | `c47d2b35e2663dfa40761956a63f724f0414e228` | unchanged: identical stable patch ID |
| 10 | `39e7bc1ae32e12cdcc86f518a7c9c81a95e7023f` | `3c7f489b75b61b150936452584e3b41c4b38b70c` | unchanged: identical stable patch ID |
| 11 | `3fdba33c288d4f9c7431aae6a49fb44cb0ca8b32` | `4fca73bd70f3672c3a7ee197a3ad59447a6dd41b` | unchanged: identical stable patch ID |
| 12 | `e1e93ab5ceea8051017e61b5beb5ca31a782e9af` | `0e77b8f00f158b22dac47ed3c06f60b51077d4e8` | unchanged: identical stable patch ID |
| 13 | `f4b70448ab3f5087dde205d117ce3b0fe3b571e6` | `c8a08ed7835a69a09458bef36c19cc305ffd4acc` | unchanged: identical stable patch ID |
| 14 | `5abe3659046578a874bedbcb56dfcb78ca1e1bdb` | `b8e7b1b02e73e6ce9f9faa41974cee7d4aeccce1` | unchanged: identical stable patch ID |
| 15 | `0d7305a65f1d0782b0b45d6d99c5a8460e7c54a4` | `43c58e348d8e4d90d75e4d748e0302f30643bcdd` | unchanged: identical stable patch ID |
| 16 | `ffeccaae5e04c1833197815b1d809fd0da7aa555` | `e76ba628615a08c137601f5a8fd06870d43353c7` | unchanged: identical stable patch ID |
| 17 | `becbf6f65a9107a85331be023831422f1710a6c4` | `719af19c33a424f156bc341ffc6b3be5ea0f10ae` | unchanged: identical stable patch ID |
| 18 | `b9dcb5ff386162245eb1291cf3c2d82bda0bfa03` | `ca60c2aa32ee4a9d4dab32892f4488060eba0f7e` | unchanged: identical stable patch ID |
| 19 | `e8772be11ebbcf22036d05a92943900dbb1274d9` | `30bdba5319716bf5f2180cc81bbdc60d8a95d40e` | unchanged: identical stable patch ID |
| 20 | `b6bd6156ce72d656be76b03a0e69a27e2982763d` | `19a7f96b22b7dbc02c0ce6ac336f46a24e7cfef0` | unchanged: identical stable patch ID |
| 21 | `39928ead76ec3ac789e2ee2ca5affa066af12308` | `9e73df3cbe0f63c3f1a63a9528c2b42796f8ad45` | unchanged: identical stable patch ID |
| 22 | `4fa3bce1657c5d96fef6719ff99417f73af165ca` | `1c47e22b95a68019115ddb6218252a4fbb8f5589` | unchanged: identical stable patch ID |
| 23 | `5bd4f9b1a36531fdf7983246939d1c33f5a97ecb` | `303ae550767bb5a9309e0f7375a038ea35919b24` | unchanged: identical stable patch ID |
| 24 | `258b1821b26b86c64079810201fe497dfa0514ff` | `b5d805f17b05358818cbb1c6895cf7dc9ae2bbf2` | unchanged: identical stable patch ID |
| 25 | `8cd51e0bac839662d6e6cbef62c6b33ab795de17` | `09539eca3610c14511d1064f647afc659e279fc0` | unchanged: identical stable patch ID |
| 26 | `5316bb94767804e35010f1ef03352d2159e3fb51` | `7da9802f70dfb2da9cbe9cae46e8f3c22b5c5a91` | unchanged: identical stable patch ID |
| 27 | `dff86f82f2e06ced0f995b8b4c95261e1e78eefc` | `fa3f176a734dc804834550d8a5d4813598c6547f` | unchanged: identical stable patch ID |
| 28 | `e11943538f9b348d3f1e9fe389cb1de6058040c4` | `f69fad881c5aa0a63af6d72cc2e44fe3432163f6` | unchanged: identical stable patch ID |
| 29 | `e76d1f434c65e12c12763b9f15a0aa2ed93408b9` | `c0edaa7acf17940313ba1f4300ea4eacf5962381` | unchanged: identical stable patch ID |
| 30 | `e90ef43642aa707c77b9425a2bbc676ca72026d9` | `157862106a24e7e96ccc2e678a30f84e16f23d4a` | unchanged: identical stable patch ID |
| 31 | `97ac06873cd40d2023b5aa17ec41f67123569aa4` | `950f5f04952871c7526f867a612a70e0695f1171` | unchanged: identical stable patch ID |
| 32 | `e50be25368fda970a0de7005a0124aa6b29fe512` | `554385ed2efe2520b785c16bfe8e5ed9da976f6b` | unchanged: identical stable patch ID |
| 33 | `2222f1867654b7ccc47ce51aee8195a0884386ec` | `f89b17802f969c700337ece15a9bb993552c0e62` | unchanged: identical stable patch ID |
| 34 | `07b8aafa81fc7ae59c567cddaffd07f4284d7dc9` | `a9b3b130dd87fcaad7e52d233bb9408681ef7e9d` | unchanged: identical stable patch ID |
| 35 | `b1b7dcdb12a71ba1607eb398e530747bcd9d93f3` | `18687d0f20d2debab9231f8c46bca14870fb0dc4` | unchanged: identical stable patch ID |
| 36 | `81f52e7e5c9e15e54698a47bed9008c2622b5076` | `1fd0f7d15175720bd6f82d917f31579d8c9026f6` | adapted: CPU-view v37, native/compat fitting buffers |
| 37 | `3cc6bd6815a93f74da1e7a87bfe8794c0725048d` | `d2573a801799a55c34df5c420671a011cc10798e` | unchanged: identical stable patch ID |
| 38 | `d6100a013440e9f5e255b8675267be8cc7f0d484` | `1a16a08be1809a77b1f60ecbb6bdb2d3734283de` | unchanged: identical stable patch ID |
| 39 | `b8df74531cc4135cfd71cc1eb1c92f7fd1c95488` | `e48a901193b3a418b71f8ab36c04744cdf1a1752` | unchanged: identical stable patch ID |
| 40 | `2d9569bbad8e35e9f67e09eead47b0f70184f51d` | `b938fbf7cb5b54a9bb9979782a76e4cb0da24fe7` | unchanged: identical stable patch ID |
| 41 | `68d64c342d6057bd2d424b076102e9c032b6c5f8` | `caf51fd6d65e02aa11c031c6af5051760e43c573` | unchanged: identical stable patch ID |
| 42 | `1a6155f34a318feeecd8757bce6a62cd4f4f1c27` | `a53f81df1afdcd5955075d66c6b1ed955ceb4d18` | unchanged: identical stable patch ID |
| 43 | `a06a1fae7a6425d62013b284136549b49291d6c1` | `eac185fb107a945d4afb6716eddb5dcfc00ca0e7` | unchanged: identical stable patch ID |
| 44 | `2dedbfd2bdc65472f908b57bf9e9b6e454dd9f12` | `9a348990fa99d5cdbf627bcee9bb57e0bd530a31` | unchanged: identical stable patch ID |
| 45 | `401503f904c81f6fe215d974648af4bfb6861643` | `66c67415cebbaed0953a2ac2893024b96820cafa` | unchanged: identical stable patch ID |
| 46 | `16a158d19ced105db824808ea0f79f0954b03cc7` | `7ae28f4796337e691976e960cf6a51f43350226f` | unchanged: identical stable patch ID |
| 47 | `e8143939045f56146b7d022179d2d8aec2a30694` | `d7ad4495373d0bc6162d65ae9346aa7a8f0a955d` | unchanged: identical stable patch ID |
| 48 | `98a56e841ada8e4bc5505c6ec5ee318e7b017ad7` | `acc088436429a662bbb3c29d79573fff3f5c0e63` | unchanged: identical stable patch ID |
| 49 | `6cc3905a11c5a95294aae4fbf423c5d2b079e930` | `e55db5bc7753a56c35f8e0733370dd4c9c82b33d` | unchanged: identical stable patch ID |
| 50 | `51d3bf4c5324ac7d915770e82bba230dcd67959d` | `06c6191d104083b0d667f12bc3b7e9df20f2c397` | unchanged: identical stable patch ID |

## Complete range-diff

```diff
 1:  7e10cef4f8999 =  1:  cab1610c87eb2 memcg: skip root parent updates during rstat flush v2
 2:  90da1d3655c82 =  2:  af40975565862 sched: include mmu_context.h for task_cpu_possible() v2
 3:  77ef825b9b51d =  3:  19d963c203979 [vpsAdminOS] Treat CDDL modules as GPL-compatible v2
 4:  2771c5ab8c30c =  4:  c96193785a240 [vpsAdminOS] Common functions v3
 5:  685eef3da274d =  5:  ee6e13c620897 [vpsAdminOS] Allow mknod in user namespaces v3
 6:  8101b9afc2b56 =  6:  2b9f53d006239 [vpsAdminOS] Allow Ceph mounts in user namespaces v2
 7:  b225d098fc292 =  7:  ed69a881fe751 [vpsAdminOS] Allow NFS mounts in user namespaces v2
 8:  38b7679dd1365 =  8:  c690eca723563 [vpsAdminOS] nfsd: continue after unknown export words v2
 9:  626d7a8589c85 =  9:  c47d2b35e2663 [vpsAdminOS] NFS: force soft mounts in containers v2
10:  39e7bc1ae32e1 = 10:  3c7f489b75b61 [vpsAdminOS] SMB: force soft mounts in containers v2
11:  3fdba33c288d4 = 11:  4fca73bd70f36 [vpsAdminOS] Allow trusted xattrs in first-level user namespaces v2
12:  e1e93ab5ceea8 = 12:  0e77b8f00f158 [vpsAdminOS] Ignore sync() from non-init user namespaces v2
13:  f4b70448ab3f5 = 13:  c8a08ed7835a6 [vpsAdminOS] fork: let container root bypass RLIMIT_NPROC v2
14:  5abe365904657 = 14:  b8e7b1b02e73e [vpsAdminOS] proc: allow container OOM score floor updates v2
15:  0d7305a65f1d0 = 15:  43c58e348d8e4 [vpsAdminOS] Protect container init and lxc-start from OOM v2
16:  ffeccaae5e04c = 16:  e76ba628615a0 [vpsAdminOS] vmstat: virtualize oom_kill for containers v3
17:  becbf6f65a910 = 17:  719af19c33a42 [vpsAdminOS] memcg: kill allocating task as OOM fallback v4
18:  b9dcb5ff38616 = 18:  ca60c2aa32ee4 [vpsAdminOS] netfilter: isolate conntrack sysctl storage v2
19:  e8772be11ebbc = 19:  30bdba5319716 [vpsAdminOS] taskstats: allow user-namespace administration v2
20:  b6bd6156ce72d = 20:  19a7f96b22b7d [vpsAdminOS] dump_stack: print memcg path v3
21:  39928ead76ec3 = 21:  9e73df3cbe0f6 [vpsAdminOS] Silence module lists in diagnostics v2
22:  4fa3bce1657c5 = 22:  1c47e22b95a68 [vpsAdminOS] Virtualize module parameters v2
23:  5bd4f9b1a3653 = 23:  303ae550767bb [vpsAdminOS] IPVS: allow user-namespace administration v2
24:  258b1821b26b8 = 24:  b5d805f17b053 [vpsAdminOS] Allow container admin to renice tasks v3
25:  8cd51e0bac839 = 25:  09539eca3610c [vpsAdminOS] procfs: hide uid_map from Docker v3
26:  5316bb9476780 = 26:  7da9802f70dfb [vpsAdminOS] sysctl: virtualize vm.swappiness v2
27:  dff86f82f2e06 = 27:  fa3f176a734dc [vpsAdminOS] Allow NFS server mounts in user namespaces v2
28:  e11943538f9b3 = 28:  f69fad881c5aa [vpsAdminOS] Map ping_group_range sentinel to container GID v7
29:  e76d1f434c65e = 29:  c0edaa7acf179 [vpsAdminOS] tmpfs: size defaults from memcg limit v4
30:  e90ef43642aa7 = 30:  157862106a24e [vpsAdminOS] tmpfs: show IDs in the current user namespace v2
31:  97ac06873cd40 = 31:  950f5f0495287 [vpsAdminOS] memcg: skip slab reclaim when kmem is disabled v2
32:  e50be25368fda = 32:  554385ed2efe2 [vpsAdminOS] Cache /proc/cpuinfo output v2
33:  2222f1867654b = 33:  f89b17802f969 [vpsAdminOS] proc: allow first-level root to read task stacks v2
34:  07b8aafa81fc7 = 34:  a9b3b130dd87f [vpsAdminOS] Honor immutable capability in first-level userns v2
35:  b1b7dcdb12a71 = 35:  18687d0f20d2d [vpsAdminOS] syslog_ns: v23
36:  81f52e7e5c9e1 ! 36:  1fd0f7d151757 [vpsAdminOS] Limit visible CPUs for containers v20
    @@ Metadata
     Author: Pavel Snajdr <snajpa@snajpa.net>
     
      ## Commit message ##
    -    [vpsAdminOS] Limit visible CPUs for containers v20
    +    [vpsAdminOS] Limit visible CPUs for containers v37
     
         Container CPU views must reflect their cgroup quota without exposing host CPU
         capacity. Virtualize visible masks and accounting from the container cgroup,
    @@ Commit message
         either cgroup mode. Intersect broad affinity requests with the fake mask while
         still rejecting an empty result.
     
    -    This owner consolidates Pavel Snajdr's C2 commits 6b546b1170f0 and
    +    A userspace affinity query sized from the container's visible CPU width can
    +    be shorter than host nr_cpu_ids. Let the native and compat syscall wrappers
    +    accept such a buffer only when the target's actual virtual mask fits. Keep
    +    sched_getaffinity() and its in-kernel zero-success contract unchanged. A
    +    host-sized request still calls that helper. A genuine short request performs
    +    one PID-namespace lookup and scheduler-security check, then one fake-affinity
    +    snapshot under the task pi lock. Reject nonvirtual targets and any valid bit
    +    outside the buffer rather than truncating a sparse or stored fake mask.
    +
    +    Preserve unsigned length classification, including wrap, while preventing a
    +    wrapped-large length from entering the short exception. Retain ABI alignment,
    +    zeroed allocation, capped copy/return lengths, compat bitmap conversion and
    +    EFAULT behavior. Short lookup, authorization, nonvirtual, allocation and
    +    high-bit failures remain EINVAL without a copy. Aligned short queries may now
    +    invoke the security hook, but denial reveals neither task existence nor fake
    +    state. Leave quota, topology, setaffinity and task layout unchanged.
    +
    +    The original owner consolidates Pavel Snajdr's C2 commits 6b546b1170f0 and
         699f4b58c14a, the two per-CPU RCU hunks from 510d62a0620b, and Jakub
         Skokan's affinity work from abc8b218e9f9. The cpuinfo cache and loadavg
         virtualization remain separate owners.
     
    +    The fitting-buffer logic follows Jakub Skokan's public userspace-affinity
    +    patch 243846693169adda697bd0c1661aa52b80affa2f, published in vpsAdminOS
    +    7e09ce8109683e7b16ce8b6b65672a1699a07427. Integrate it as native source
    +    with a normal shared declaration, without livepatch syscall wrapping, body
    +    renames, compiler pragmas or source-position balancing. Source comparison
    +    preserves the existing helper and both syscall copy/return/free paths.
    +    Exact-head kernel and native/IA32 runtime qualification remain required.
    +
         Development history:
         - v16: Port visible-CPU virtualization to the maintained kernel.
         - v17: Stabilize the cgroup before deriving its per-CPU state.
    @@ Commit message
         - v20: Restore Jakub's affinity contribution and document provenance,
           boundaries, and unchanged-source validation.
     
    -    The patch is unchanged from C2 owner
    -    3bd9e5a612060c2f6aef49dc57802271eea28657. The reconstructed 46-owner tree
    -    is exact 4cc187e0982ca98dca001264ef45047366bbda05. No owner-specific runtime
    -    test was added or rerun for this message-only revision.
    +    The following versions belong to the parallel Linux 6.18 lineage, recorded
    +    by public owner 7a4ebd109a8bbf97893b824101b59d73ab666470 (v36). They
    +    establish the version floor; their implementations are not backported here:
    +    - v21: Port quota, accounting, procfs, sysfs and affinity to Linux 6.18.
    +    - v22: Derive the effective CPU limit from the target task's cgroup.
    +    - v23: Correct synthetic mask intersection and retain Jakub's credit.
    +    - v24: Clear mask snapshots and bound CPU iteration by nr_cpu_ids.
    +    - v25: Move CPU-segment and sysfs filtering into this logical owner.
    +    - v26: Consolidate fake-sysfs completion, explicit unlimited fallback,
    +      initialized outputs, shared snapshots and saturating accounting.
    +    - v27: Fix configuration-dependent cputime, serialize fake affinity,
    +      restore scheduler-security checks and complete rstat allocation rollback.
    +    - v28: Revalidate stored affinity against the current active fake view.
    +    - v29: Compile CPU virtualization out without its cgroup prerequisites.
    +    - v30: Make quota sampling atomic, close CPU sysfs visibility gaps,
    +      bound CPU maps and complete initial per-CPU accounting.
    +    - v31: Integrate checked task/cgroup snapshots from the authority guard.
    +    - v32: Restore affinity ownership to this patch and its build boundary.
    +    - v33: Normalize CPU-mask and synthetic-cputime continuation alignment.
    +    - v34: Move authority integration dependencies to their actual owner.
    +    - v35: Preserve hidden CPU submounts during shared dentry revalidation.
    +    - v36: Remove authority-guard dependencies while retaining native
    +      refcounted quota, accounting, cpuset and affinity behavior.
    +
    +    - v37: Retain the Linux 6.12 v20 implementation on 6.12.121 and fold in
    +      fitting userspace virtual-affinity buffers for both native and compat
    +      syscalls, with normal native declarations and unchanged in-kernel helper.
    +      Advance beyond the maintained parallel v36 without importing its separate
    +      Linux 6.18 quota, accounting, authority or sysfs changes.
     
         Co-developed-by: Jakub Skokan <jakub.skokan@havefun.cz>
         Signed-off-by: Jakub Skokan <jakub.skokan@havefun.cz>
    @@ include/linux/sched.h: struct task_struct {
      #ifdef CONFIG_PREEMPT_RCU
      	int				rcu_read_lock_nesting;
      	union rcu_special		rcu_read_unlock_special;
    +@@ include/linux/sched.h: static inline bool vcpu_is_preempted(int cpu)
    + 
    + extern long sched_setaffinity(pid_t pid, const struct cpumask *new_mask);
    + extern long sched_getaffinity(pid_t pid, struct cpumask *mask);
    ++long sched_getaffinity_user(pid_t pid, struct cpumask *mask, unsigned int len);
    + 
    + #ifndef TASK_SIZE_OF
    + #define TASK_SIZE_OF(tsk)	TASK_SIZE
     
      ## include/linux/vpsadminos.h ##
     @@
    @@ kernel/cgroup/rstat.c: void cgroup_rstat_exit(struct cgroup *cgrp)
      }
      
     
    + ## kernel/compat.c ##
    +@@ kernel/compat.c: COMPAT_SYSCALL_DEFINE3(sched_getaffinity, compat_pid_t,  pid, unsigned int, len,
    + 	int ret;
    + 	cpumask_var_t mask;
    + 
    +-	if ((len * BITS_PER_BYTE) < nr_cpu_ids)
    +-		return -EINVAL;
    +-	if (len & (sizeof(compat_ulong_t)-1))
    ++	if (!len || (len & (sizeof(compat_ulong_t) - 1)))
    + 		return -EINVAL;
    + 
    + 	if (!zalloc_cpumask_var(&mask, GFP_KERNEL))
    +-		return -ENOMEM;
    ++		return (len * BITS_PER_BYTE) < nr_cpu_ids ? -EINVAL : -ENOMEM;
    + 
    +-	ret = sched_getaffinity(pid, mask);
    ++	ret = sched_getaffinity_user(pid, mask, len);
    + 	if (ret == 0) {
    + 		unsigned int retlen = min(len, cpumask_size());
    + 
    +
      ## kernel/fork.c ##
     @@ kernel/fork.c: static struct task_struct *dup_task_struct(struct task_struct *orig, int node)
      		tsk->cpus_ptr = &tsk->cpus_mask;
    @@ kernel/sched/syscalls.c: long sched_getaffinity(pid_t pid, struct cpumask *mask)
     -	cpumask_and(mask, &p->cpus_mask, cpu_active_mask);
     +	if (!fake_affinity_cpumask(p, mask))
     +		cpumask_and(mask, &p->cpus_mask, cpu_active_mask);
    ++
    ++	return 0;
    ++}
    ++
    ++/* Userspace-only length handling; keep sched_getaffinity() unchanged. */
    ++long sched_getaffinity_user(pid_t pid, struct cpumask *mask, unsigned int len)
    ++{
    ++	struct task_struct *p;
    ++	bool fake;
    ++
    ++	/* Keep the original unsigned-expression classification, including wrap. */
    ++	if (!((len * BITS_PER_BYTE) < nr_cpu_ids))
    ++		return sched_getaffinity(pid, mask);
    ++
    ++	/* Only genuinely short lengths may take the virtual-affinity exception. */
    ++	if (!len || len >= DIV_ROUND_UP(nr_cpu_ids, BITS_PER_BYTE))
    ++		return -EINVAL;
    ++
    ++	{
    ++		guard(rcu)();
    ++		p = find_process_by_pid(pid);
    ++		if (!p || security_task_getscheduler(p))
    ++			return -EINVAL;
    ++
    ++		guard(raw_spinlock_irqsave)(&p->pi_lock);
    ++		fake = fake_affinity_cpumask(p, mask);
    ++	}
    ++
    ++	if (!fake)
    ++		return -EINVAL;
    ++
    ++	/* Check actual IDs, not weight: never truncate a sparse virtual mask. */
    ++	if (find_next_bit(cpumask_bits(mask), nr_cpu_ids,
    ++			  len * BITS_PER_BYTE) < nr_cpu_ids)
    ++		return -EINVAL;
      
      	return 0;
      }
    +@@ kernel/sched/syscalls.c: SYSCALL_DEFINE3(sched_getaffinity, pid_t, pid, unsigned int, len,
    + 	int ret;
    + 	cpumask_var_t mask;
    + 
    +-	if ((len * BITS_PER_BYTE) < nr_cpu_ids)
    +-		return -EINVAL;
    +-	if (len & (sizeof(unsigned long)-1))
    ++	if (!len || (len & (sizeof(unsigned long) - 1)))
    + 		return -EINVAL;
    + 
    + 	if (!zalloc_cpumask_var(&mask, GFP_KERNEL))
    +-		return -ENOMEM;
    ++		return (len * BITS_PER_BYTE) < nr_cpu_ids ? -EINVAL : -ENOMEM;
    + 
    +-	ret = sched_getaffinity(pid, mask);
    ++	ret = sched_getaffinity_user(pid, mask, len);
    + 	if (ret == 0) {
    + 		unsigned int retlen = min(len, cpumask_size());
    + 
     
      ## kernel/vpsadminos.c ##
     @@
37:  3cc6bd6815a93 = 37:  d2573a801799a [vpsAdminOS] Create /sys/fs/vpsadminos v2
38:  d6100a013440e = 38:  1a16a08be1809 [vpsAdminOS] Hide slabinfo outside the initial user namespace v2
39:  b8df74531cc41 = 39:  e48a901193b3a [vpsAdminOS] Hide diskstats outside the initial user namespace v2
40:  2d9569bbad8e3 = 40:  b938fbf7cb5b5 [vpsAdminOS] Add configurable no-reclaim kvmalloc mode v2
41:  68d64c342d605 = 41:  caf51fd6d65e0 [vpsAdminOS] Reduce BPF time precision in user namespaces v2
42:  1a6155f34a318 = 42:  a53f81df1afdc [vpsAdminOS] Expose IPsec sysctls in first-level userns v2
43:  a06a1fae7a642 = 43:  eac185fb107a9 [vpsAdminOS] Virtualize meminfo and swaps v6
44:  2dedbfd2bdc65 = 44:  9a348990fa99d [vpsAdminOS] Virtualize loadavg v20
45:  401503f904c81 = 45:  66c67415cebba mm: memcg: protect reclaim iterator ancestor walk v2
46:  16a158d19ced1 = 46:  7ae28f4796337 [vpsAdminOS] NFS: tolerate a cold NLM client during sysfs shutdown v2
47:  e8143939045f5 = 47:  d7ad4495373d0 NFS: Use nlmclnt_shutdown_rpc_clnt() to safely shut down NLM
48:  98a56e841ada8 = 48:  acc088436429a lockd: stop retrying NLM CANCEL after client shutdown
49:  6cc3905a11c5a = 49:  e55db5bc7753a NFS: drain server sysfs before releasing client state v2
50:  51d3bf4c5324a = 50:  06c6191d10408 [vpsAdminOS] NFS: port namespace tree cancellation to 6.12.117 v3
```

## Final carried-source file inventory

```text
A	Documentation/ABI/testing/sysfs-fs-nfs-cancellation
M	MAINTAINERS
M	arch/x86/kernel/cpu/proc.c
M	block/genhd.c
M	drivers/base/cpu.c
M	fs/ceph/super.c
M	fs/ioctl.c
M	fs/kernfs/dir.c
M	fs/lockd/clntproc.c
M	fs/lockd/host.c
M	fs/namei.c
M	fs/nfs/client.c
M	fs/nfs/fs_context.c
M	fs/nfs/internal.h
M	fs/nfs/netns.h
M	fs/nfs/nfs4client.c
M	fs/nfs/nfs4proc.c
M	fs/nfs/nfs4state.c
M	fs/nfs/super.c
M	fs/nfs/sysfs.c
M	fs/nfsd/export.c
M	fs/nfsd/nfsctl.c
M	fs/overlayfs/inode.c
M	fs/overlayfs/xattrs.c
M	fs/proc/base.c
M	fs/proc/cpuinfo.c
M	fs/proc/kmsg.c
M	fs/proc/loadavg.c
M	fs/proc/meminfo.c
M	fs/proc/namespaces.c
M	fs/proc/stat.c
M	fs/proc/uptime.c
M	fs/smb/client/fs_context.c
M	fs/super.c
M	fs/sync.c
M	fs/sysfs/file.c
M	fs/xattr.c
M	include/linux/bpf.h
M	include/linux/cgroup-defs.h
M	include/linux/cgroup.h
M	include/linux/license.h
M	include/linux/lockd/bind.h
M	include/linux/memcontrol.h
M	include/linux/nfs_fs_sb.h
M	include/linux/nsproxy.h
M	include/linux/printk.h
A	include/linux/printk_ringbuffer.h
M	include/linux/proc_ns.h
M	include/linux/sched.h
M	include/linux/slab.h
M	include/linux/sunrpc/clnt.h
M	include/linux/syslog.h
A	include/linux/syslog_namespace.h
M	include/linux/user_namespace.h
A	include/linux/vpsadminos.h
M	include/net/net_namespace.h
M	include/net/netfilter/nf_log.h
M	init/Kconfig
M	init/init_task.c
M	kernel/Makefile
M	kernel/bpf/helpers.c
M	kernel/bpf/syscall.c
M	kernel/cgroup/cgroup.c
M	kernel/cgroup/cpuset.c
M	kernel/cgroup/namespace.c
M	kernel/cgroup/rstat.c
M	kernel/compat.c
M	kernel/exit.c
M	kernel/fork.c
M	kernel/module/main.c
M	kernel/nsproxy.c
M	kernel/printk/internal.h
M	kernel/printk/nbcon.c
M	kernel/printk/printk.c
M	kernel/printk/printk_ringbuffer.c
D	kernel/printk/printk_ringbuffer.h
M	kernel/printk/printk_safe.c
M	kernel/sched/core.c
M	kernel/sched/cpuacct.c
M	kernel/sched/sched.h
M	kernel/sched/syscalls.c
M	kernel/sys.c
M	kernel/sysctl.c
A	kernel/syslog_namespace.c
M	kernel/taskstats.c
M	kernel/ucount.c
M	kernel/user.c
M	kernel/user_namespace.c
A	kernel/vpsadminos.c
M	kernel/workqueue.c
M	lib/bust_spinlocks.c
M	lib/dump_stack.c
M	lib/dynamic_debug.c
M	mm/memcontrol.c
M	mm/oom_kill.c
M	mm/shmem.c
M	mm/slub.c
M	mm/swapfile.c
M	mm/util.c
M	mm/vmscan.c
M	mm/vmstat.c
M	net/bridge/br_private.h
M	net/core/net_namespace.c
M	net/ipv4/sysctl_net_ipv4.c
M	net/netfilter/ipvs/ip_vs_ctl.c
M	net/netfilter/ipvs/ip_vs_lblc.c
M	net/netfilter/ipvs/ip_vs_lblcr.c
M	net/netfilter/nf_conntrack_standalone.c
M	net/netfilter/nf_log.c
M	net/netfilter/nf_log_syslog.c
M	net/sunrpc/clnt.c
M	net/sunrpc/netns.h
M	net/sunrpc/rpc_pipe.c
M	net/sunrpc/sched.c
M	net/xfrm/xfrm_sysctl.c
```

Stable session portal:
<https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-06-vpsadminos-kernel-6-12-121/>.

## Candidate publication and canonical receipt

- Canonical dated branch and HEAD:
  `06c6191d104083b0d667f12bc3b7e9df20f2c397`.
- Canonical and scratch tree equality:
  `eabd50de24c416dd4772a32bb54363350eed1a6c`.
- Canonical worktree/index clean, no live rebase/cherry-pick/sequencer state;
  the saved owner-22 state was reconciled before quitting its stopped rebase.
- Candidate remote: `git@github.com:vpsfreecz/linux.git`.
- Exact candidate ref:
  `refs/heads/2026-12-06-vpsadminos-kernel-6-12-121`.
- Fresh `ls-remote` equality: the candidate ref advertises exactly final_head.
  The final `refs/heads/vpsadminos-6.12.121` was not advertised or published.
- SSH command: `git -c maintenance.auto=false -c gc.auto=0 push
  --no-follow-tags origin
  06c6191d104083b0d667f12bc3b7e9df20f2c397:refs/heads/2026-12-06-vpsadminos-kernel-6-12-121`.
  Remote acceptance is confirmed. The same local push process (tool session
  51499) joined with exit 0; no repeat push or cancellation was performed.
  All S1-owned tool sessions/children are joined and no source mutation remains
  active. Final source implementation is ready for lead acceptance/review.
- Followed HTTPS HEAD to
  <https://github.com/vpsfreecz/linux/archive/06c6191d104083b0d667f12bc3b7e9df20f2c397.tar.gz>
  returned HTTP 200. P1 owns exact archive-byte prefetch/hash and selected-source
  realization; no unpack/NAR hash is substituted here.
- Source review is ready at this exact committed public head. Independent review,
  exact-head compilation/runtime/module/ZFS/ordinary-CI qualification and final
  version-branch publication remain, with their existing owners/authorization.

Terminal S1 report: 2026-12-06T21:41:30+00:00; candidate push joined exit 0. No new package started; source review fixes and later final version publication remain S1-owned when released.

## Final version-branch publication (S3)

Publication release: 2026-12-07T03:43:44+00:00.
The lead released final source publication after independent full-source review
of unchanged Linux head `06c6191d104083b0d667f12bc3b7e9df20f2c397` and accepted
exact-head product qualification. This closes the Linux source publication gate;
the kernel head is **published**, not merged into a default or series branch.

- Canonical SSH remote: `git@github.com:vpsfreecz/linux.git`.
- Final full ref: `refs/heads/vpsadminos-6.12.121`.
- Reviewed, tested and published Linux SHA:
  `06c6191d104083b0d667f12bc3b7e9df20f2c397`.
- Source worktree was clean at that exact SHA immediately before publication.
- Fresh pre-publication `ls-remote origin refs/heads/vpsadminos-6.12.121`
  returned no ref. The prescribed absent-ref normal push was used, without
  force, ref replacement, history rewrite, tags or default/series alias updates.
- Exact single SSH mutation command:
  `GIT_NO_LAZY_FETCH=1 git -c maintenance.auto=false -c gc.auto=0 push
  --no-follow-tags origin
  06c6191d104083b0d667f12bc3b7e9df20f2c397:refs/heads/vpsadminos-6.12.121`.
- Fresh post-publication `ls-remote` returned
  `06c6191d104083b0d667f12bc3b7e9df20f2c397 refs/heads/vpsadminos-6.12.121`.
- The same push tool session `98262` joined with authoritative exit 0 and
  reported creation of `vpsadminos-6.12.121`. All S3-owned tool sessions and
  command children are joined; no source mutation remains active. No second
  push or notification retry was launched. Dated and backup refs are preserved.

The consuming reviewed/tested OS catalog revision is
`5464ed3bc5265d48bf3879ec674e34c150c66f13`:
[6.12.121 catalog](https://github.com/vpsfreecz/vpsadminos/blob/5464ed3bc5265d48bf3879ec674e34c150c66f13/os/packages/linux/catalog/6.12.121.nix).
Its immutable Linux revision is the published SHA above and its fetchurl archive
byte hash is `sha256-rBATvrQYoj7zXp6rf9Sdtjl+s9wIugVYNqCzpCX20yQ=`.
The catalog was read at this exact OS revision before the publication command;
no catalog or OS default was changed by S3.

Qualification prerequisite accepted by lead: ordinary CI run `47710950744`,
attempt 1, exact OS `5464ed3bc5265d48bf3879ec674e34c150c66f13`, passed build/cache
and all 114 tests. Existing CPU-view execution passed 165/165 examples including
10 native/real-IA32 affinity controls with exact source/release/no-livepatch
runtime guards; module-autoload passed 16/16, builtin/external ZFS passed 2/2.
The V1 receipt `v1-ci-qualification.txt` retains its execution evidence and limits;
V2 owns the final published dev/config byte receipt. S3 did not rerun tests,
compile, deploy, integrate OS/default branches or perform session lifecycle work.
No Linux source change occurred after independent review/product validation.

[Published final source](https://github.com/vpsfreecz/linux/tree/vpsadminos-6.12.121).

S3 terminal publication receipt: 2026-12-07T03:44:22+00:00; exact push exit 0, remote equality verified, source package quiescent. No next package started; capacity available.
