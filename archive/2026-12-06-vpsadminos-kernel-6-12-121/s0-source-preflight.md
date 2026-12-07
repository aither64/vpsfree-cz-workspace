# S0 public source preflight

Owner: implementer0. Completed 2026-12-06T21:02:44+00:00. Research only; ready for lead acceptance.

This evidence derives from public repository refs and source objects. No other
session's records or source checkouts were read for this package. The requested
stable replacement is Linux 6.12.120 to 6.12.121; implementation, product checks,
source publication, default-branch integration and deployment are outside S0.

## Identity and instructions

`dev-session current` from this session's tracking directory returned
`2026-12-06-vpsadminos-kernel-6-12-121`, matching the thread-bound workspace/session
identity. Both `DEV_SESSION_SLUG` and `DEV_SESSION_WORKSPACE` were absent.
The shared workspace root itself has no current-session result, so session
commands use the verified tracking directory. Live same-session roster verified
implementer0 and architect0 addresses/purposes and `workspace_write` access.

Read workspace AGENTS.md; project, session, Git/worktree, documentation and
verification procedures; docs/agent-teams.md; documentation/handoff skills; and
current public vpsAdminOS staging AGENTS.md, README.md,
`skills/update-kernel/SKILL.md`, `docs/os/kernel-updates.md` and
`docs/os/patch-series-policy.md` in full. Linux has no root AGENTS.md at the
packaged old head or upstream old base (empty `ls-tree` result).

The repository patch-series prose refers to a single agent. The workspace's
explicit team instructions and live roster govern orchestration; its logical
patch ownership, preservation and version/provenance rules remain applicable.

## Exact refs and selected predecessor

The canonical OS remote is `git@github.com:vpsfreecz/vpsadminos.git`.
Fresh `ls-remote origin refs/heads/staging`, repeated at completion, returned
`281e8cf0263119590c931325f65b04a5ac1ebe5f`. Local `refs/remotes/origin/staging`
already matched; no OS fetch or branch update was needed.

At that exact revision, `os/packages/linux/available-kernels.nix` selects stable
`6.12.120` and unstable `6.18.49`. The stable catalog is:

```nix
{ lib }:
{
  dateAdded = "2026-11-30";
  rev = "51d3bf4c5324ac7d915770e82bba230dcd67959d";
  sha256 = "sha256-TsKx9JuHExFiZ40YfscNXNoU1I4XPx6KPv6NKm/Nsxc=";
  zfs = {
    rev = "481845fca6ae3f61ca2262c1a5693a58ae364650";
    sha256 = "sha256-/zeZH5EJYa0zaNcbMUoeHp6UnHNAMUrjgok/VgWI88A=";
    patches = [ ../../zfs/zfs235-free-account.patch ];
  };
}
```

This packaged revision determines `old_head`; it was not selected from a
maintenance branch or a subject-prefix filter. The exact upstream identities
come from `https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git`:

| Release | Annotated tag object | Peeled commit / role |
| --- | --- | --- |
| v6.12.120 | `365082d7753d7bc2c5abe62252acfc50e1aaf8d7` | `fa3ff5a9ce6f5ada4510bda0d8b891018a0be4b7` / old_base |
| v6.12.121 | `da50981d0dc596f463670330baee92a59aa2a020` | `9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4` / new_base |

Both local tag objects are annotated tags pointing to those commits and identify
the matching stable release. Signatures are present; cryptographic signature
verification was not performed. Fresh public Linux origin
`git@github.com:vpsfreecz/linux.git` advertises
`refs/heads/vpsadminos-6.12.120` at `51d3bf4c5324ac7d915770e82bba230dcd67959d`;
no `vpsadminos-6.12.121*` head was advertised. No downstream ref was changed.

### Acquisition and object effects

Every source inspection/acquisition command used `GIT_NO_LAZY_FETCH=1`.
`cat-file -e old_base^{commit}` and `old_head^{commit}` succeeded.
The initial `new_base^{commit}` probe returned exit 128 (missing target).
The sole deliberate source fetch was:

```sh
GIT_NO_LAZY_FETCH=1 git --git-dir=repos/linux.git fetch \
  --no-tags --no-write-fetch-head --filter=blob:none \
  https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git \
  refs/tags/v6.12.121:refs/tags/v6.12.121
```

The new target tag was absent beforehand. The server warned that filtering was
unsupported; its index-pack command reported a 3,526-object pack. The operation
completed; subsequent exact `rev-parse`/`cat-file`/source reads succeeded, and
process inspection found no remaining fetch or index-pack process. No fetch
retry was launched to recover tool output. The target tag and peeled commit
match the authoritative identities above. Existing refs were preserved;
`FETCH_HEAD` was not written.

Some diff reads were slow while classifying local partial-clone objects. They
completed successfully without a lazy download. A diagnostic isolated bare
repository was created at
`/tmp/kernel-6.12.121-s0-implementer0-o96mmiaz`, with no remotes/promisor config
and a read-only alternate to the canonical Linux object directory. It contains
no source checkout or replay. Canonical configuration was unchanged. No missing
objects remain for the bounded S0 reads; complete replay/build object availability
has not been claimed.

## Makefile and ancestry

```text
old_base:
# SPDX-License-Identifier: GPL-2.0
VERSION = 6
PATCHLEVEL = 12
SUBLEVEL = 120
EXTRAVERSION =
NAME = Baby Opossum Posse
old_head:
# SPDX-License-Identifier: GPL-2.0
VERSION = 6
PATCHLEVEL = 12
SUBLEVEL = 120
EXTRAVERSION =
NAME = Baby Opossum Posse
new_base:
# SPDX-License-Identifier: GPL-2.0
VERSION = 6
PATCHLEVEL = 12
SUBLEVEL = 121
EXTRAVERSION =
NAME = Baby Opossum Posse
```

`git merge-base --is-ancestor old_base old_head` returned exit 0;
`merge-base old_base old_head` returned `fa3ff5a9ce6f5ada4510bda0d8b891018a0be4b7`.
`merge-base --is-ancestor old_base new_base` also returned exit 0.
The complete old range has **50 commits, zero merges**: 44 with `[vpsAdminOS]`
subjects and six independent/generic subjects. Upstream `old_base..new_base`
has 557 commits.

## Upstream scheduler/compat finding

**6.12.121 does not contain the requested short-buffer affinity correction.**
Native `SYSCALL_DEFINE3(sched_getaffinity)` remains at
`kernel/sched/syscalls.c:1354`; compat remains in `kernel/compat.c`. Both reject
`(len * BITS_PER_BYTE) < nr_cpu_ids` before `sched_getaffinity(pid, mask)`.
Native uses native-word alignment and `copy_to_user`; compat uses compat-word
alignment and `compat_put_bitmap`. Both zero-allocate a full cpumask, cap the
returned bytes at `cpumask_size()`, and map copy failure to `EFAULT`.

These source blobs are identical in both upstream releases:

```text
100644 blob 534c74b14fab511709be06ae1491b9922a66841b	arch/x86/entry/syscalls/syscall_32.tbl
100644 blob 7093ee21c0d1c0410dbf17a77cb70a6bc6736f04	arch/x86/entry/syscalls/syscall_64.tbl
100644 blob b1221da477b7438bf7a562fbbec3069b254addc0	arch/x86/include/asm/compat.h
100644 blob 8da0a15c95f4e0f335a3220b0c8f6debf5ac593c	include/linux/compat.h
100644 blob 9278a50d514f9b49f66f4e2d9f6126394e1ecadb	include/linux/cpumask.h
100644 blob fb50f29d9b361db607391c0228c9ee9a6f713b38	kernel/compat.c
100644 blob 8b26c2b3404a9cf7f0e8494a91679f0b31c61769	kernel/sched/syscalls.c
```

The exact related delta was inspected rather than inferred from subject names:

| Commit | Relevant effect / port implication |
| --- | --- |
| `fe59920f3cad66169cb12f7857ab9750fd9e11c0` | Scheduler-core SMT iteration now excludes siblings whose runqueue has not joined the shared core/lock during CPU hotplug. Retain the new iteration helpers and core accounting. |
| `46860827fcc1c0f71f842ddb3d20227ee202bc5e` | sched_ext online state is gated by completion of ops.cpu_online; offline handling moves queued tasks appropriately. `sched_cpu_deactivate` failure reactivates scx. Preserve this CPU-hotplug ordering. |
| `7733405879ad0fe091fd0d3f1b36b66d2732f54b` | sched_ext finite slices on nohz_full require a tick; adjusts tick dependency/load average transitions and stale outgoing-task handling. |
| `35541c2e595843acc7720a015f9a9f6842d91738` | cpuset partition root/isolated transitions exclude child-partition exclusive CPUs from the parent's isolated mask; includes selftest rows. This changes partition isolation bookkeeping, not syscall buffer sizing or container CPU remapping. |
| `06b9dfa0dcb4415f37b76348f2c7446d53fe1a1d` | Adds task_struct in_nf_duplicate bit for netfilter duplicate-packet recursion tracking; no affinity contract change. |

Changed nearby paths are `include/linux/sched.h`, `kernel/sched/core.c`,
`kernel/sched/core_sched.c`, `kernel/sched/ext.c`, `kernel/sched/sched.h` and
`kernel/cgroup/cpuset.c`, with the cpuset selftest. No change was found to
native/compat affinity syscalls, cpumask helpers or x86 syscall/compat plumbing.
An all-commit message search for `affinity|compat|cpumask` also surfaced interrupt,
tracing, workqueue and peripheral changes; none implements the virtual-mask
short-buffer behavior. Architect0 received the exact source result directly.

## Complete generated old range

Generated with no subject filter:

```sh
GIT_NO_LAZY_FETCH=1 git --git-dir=repos/linux.git log --reverse \
  --format='%H %s' \
  fa3ff5a9ce6f5ada4510bda0d8b891018a0be4b7..51d3bf4c5324ac7d915770e82bba230dcd67959d
```

```text
7e10cef4f89990174f6442e5afd294e10e731d56 memcg: skip root parent updates during rstat flush v2
90da1d3655c8278ab52c21a4762a4dc7c51024f6 sched: include mmu_context.h for task_cpu_possible() v2
77ef825b9b51d74288e2559b77071335af1d401d [vpsAdminOS] Treat CDDL modules as GPL-compatible v2
2771c5ab8c30c574aee7179e7e64d9ffcd1d7423 [vpsAdminOS] Common functions v3
685eef3da274d1b911ad404f4d81123aa5e96825 [vpsAdminOS] Allow mknod in user namespaces v3
8101b9afc2b56eecc89519d13bd9280ce82fda0d [vpsAdminOS] Allow Ceph mounts in user namespaces v2
b225d098fc292a0bdb1cb602e0689c4da26ff565 [vpsAdminOS] Allow NFS mounts in user namespaces v2
38b7679dd13653f3fc96416c1602f9fd4cc8fe03 [vpsAdminOS] nfsd: continue after unknown export words v2
626d7a8589c85da535ec79f5683cabd55d479917 [vpsAdminOS] NFS: force soft mounts in containers v2
39e7bc1ae32e12cdcc86f518a7c9c81a95e7023f [vpsAdminOS] SMB: force soft mounts in containers v2
3fdba33c288d4f9c7431aae6a49fb44cb0ca8b32 [vpsAdminOS] Allow trusted xattrs in first-level user namespaces v2
e1e93ab5ceea8051017e61b5beb5ca31a782e9af [vpsAdminOS] Ignore sync() from non-init user namespaces v2
f4b70448ab3f5087dde205d117ce3b0fe3b571e6 [vpsAdminOS] fork: let container root bypass RLIMIT_NPROC v2
5abe3659046578a874bedbcb56dfcb78ca1e1bdb [vpsAdminOS] proc: allow container OOM score floor updates v2
0d7305a65f1d0782b0b45d6d99c5a8460e7c54a4 [vpsAdminOS] Protect container init and lxc-start from OOM v2
ffeccaae5e04c1833197815b1d809fd0da7aa555 [vpsAdminOS] vmstat: virtualize oom_kill for containers v3
becbf6f65a9107a85331be023831422f1710a6c4 [vpsAdminOS] memcg: kill allocating task as OOM fallback v4
b9dcb5ff386162245eb1291cf3c2d82bda0bfa03 [vpsAdminOS] netfilter: isolate conntrack sysctl storage v2
e8772be11ebbcf22036d05a92943900dbb1274d9 [vpsAdminOS] taskstats: allow user-namespace administration v2
b6bd6156ce72d656be76b03a0e69a27e2982763d [vpsAdminOS] dump_stack: print memcg path v3
39928ead76ec3ac789e2ee2ca5affa066af12308 [vpsAdminOS] Silence module lists in diagnostics v2
4fa3bce1657c5d96fef6719ff99417f73af165ca [vpsAdminOS] Virtualize module parameters v2
5bd4f9b1a36531fdf7983246939d1c33f5a97ecb [vpsAdminOS] IPVS: allow user-namespace administration v2
258b1821b26b86c64079810201fe497dfa0514ff [vpsAdminOS] Allow container admin to renice tasks v3
8cd51e0bac839662d6e6cbef62c6b33ab795de17 [vpsAdminOS] procfs: hide uid_map from Docker v3
5316bb94767804e35010f1ef03352d2159e3fb51 [vpsAdminOS] sysctl: virtualize vm.swappiness v2
dff86f82f2e06ced0f995b8b4c95261e1e78eefc [vpsAdminOS] Allow NFS server mounts in user namespaces v2
e11943538f9b348d3f1e9fe389cb1de6058040c4 [vpsAdminOS] Map ping_group_range sentinel to container GID v7
e76d1f434c65e12c12763b9f15a0aa2ed93408b9 [vpsAdminOS] tmpfs: size defaults from memcg limit v4
e90ef43642aa707c77b9425a2bbc676ca72026d9 [vpsAdminOS] tmpfs: show IDs in the current user namespace v2
97ac06873cd40d2023b5aa17ec41f67123569aa4 [vpsAdminOS] memcg: skip slab reclaim when kmem is disabled v2
e50be25368fda970a0de7005a0124aa6b29fe512 [vpsAdminOS] Cache /proc/cpuinfo output v2
2222f1867654b7ccc47ce51aee8195a0884386ec [vpsAdminOS] proc: allow first-level root to read task stacks v2
07b8aafa81fc7ae59c567cddaffd07f4284d7dc9 [vpsAdminOS] Honor immutable capability in first-level userns v2
b1b7dcdb12a71ba1607eb398e530747bcd9d93f3 [vpsAdminOS] syslog_ns: v23
81f52e7e5c9e15e54698a47bed9008c2622b5076 [vpsAdminOS] Limit visible CPUs for containers v20
3cc6bd6815a93f74da1e7a87bfe8794c0725048d [vpsAdminOS] Create /sys/fs/vpsadminos v2
d6100a013440e9f5e255b8675267be8cc7f0d484 [vpsAdminOS] Hide slabinfo outside the initial user namespace v2
b8df74531cc4135cfd71cc1eb1c92f7fd1c95488 [vpsAdminOS] Hide diskstats outside the initial user namespace v2
2d9569bbad8e35e9f67e09eead47b0f70184f51d [vpsAdminOS] Add configurable no-reclaim kvmalloc mode v2
68d64c342d6057bd2d424b076102e9c032b6c5f8 [vpsAdminOS] Reduce BPF time precision in user namespaces v2
1a6155f34a318feeecd8757bce6a62cd4f4f1c27 [vpsAdminOS] Expose IPsec sysctls in first-level userns v2
a06a1fae7a6425d62013b284136549b49291d6c1 [vpsAdminOS] Virtualize meminfo and swaps v6
2dedbfd2bdc65472f908b57bf9e9b6e454dd9f12 [vpsAdminOS] Virtualize loadavg v20
401503f904c81f6fe215d974648af4bfb6861643 mm: memcg: protect reclaim iterator ancestor walk v2
16a158d19ced105db824808ea0f79f0954b03cc7 [vpsAdminOS] NFS: tolerate a cold NLM client during sysfs shutdown v2
e8143939045f56146b7d022179d2d8aec2a30694 NFS: Use nlmclnt_shutdown_rpc_clnt() to safely shut down NLM
98a56e841ada8e4bc5505c6ec5ee318e7b017ad7 lockd: stop retrying NLM CANCEL after client shutdown
6cc3905a11c5a95294aae4fbf423c5d2b079e930 NFS: drain server sysfs before releasing client state v2
51d3bf4c5324ac7d915770e82bba230dcd67959d [vpsAdminOS] NFS: port namespace tree cancellation to 6.12.117 v3
```

## Command/result summary and limits

- Fresh public `ls-remote` checks: OS staging exact head stable across both reads;
  authoritative upstream annotated+peeled IDs; downstream version-branch checks.
- `cat-file -e`, tag object reads and exact `rev-parse`: required commits/tags
  available after the one exact target fetch.
- `show <commit>:Makefile`: 6.12.120 predecessor/base and 6.12.121 target; empty
  EXTRAVERSION for all three.
- `merge-base --is-ancestor`: old_base is ancestor of both old_head and new_base.
- `log --reverse`, `rev-list --count`, `rev-list --merges`: all 50 old commits
  listed, no merges; 557 upstream update commits.
- `log` over scheduler/compat/x86 paths, full adjacent source diffs, full-range
  related-message search and identical `ls-tree` blobs: source finding above.
- No kernel builds, tests, replay, source edits, branch rewrites, source
  publication, catalog changes or integration. No pre-existing refs removed.
- No blocker for S0. Package-layer effective build/config/toolchain/ZFS behavior,
  replay correspondence and product qualification remain later owners' work;
  the catalog ZFS pin above is inventory, not compatibility evidence.
- Capacity: S0 execution is complete and submitted for acceptance; no next
  package started. Source replay requires architect brief release and lead
  allocation after S0 acceptance.

Stable session portal:
<https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-06-vpsadminos-kernel-6-12-121/>.
