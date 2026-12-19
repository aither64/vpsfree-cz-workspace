# Linux 6.12.123 replay evidence

See [design](design.md) for scope and acceptance gates.

Exact packaged predecessor `94fd94e70368d92109f5191be0ca9c37cbf208fd`; backup `refs/port-backups/2026-12-19-stable-kernel-update/linux-6.12.122`.
Upstream kernel.org stable refs, checked by `git ls-remote`, deliberately fetched under `refs/port-bases/2026-12-19-stable-kernel-update/`, and checked again locally:

- `v6.12.122` tag `52d76480c23a0f35e4329e8fe2c3fd50e8103e30`, peeled `d55bde4653692400e0cbb40c5400b295da34bf82`.
- Final `v6.12.123` tag `86795ebaf6b9a32bd972308347895fead946de25`, peeled `013075f5de70b3c9e3d12bd3fd15e18faad91552`.

Makefiles report 6.12.122 (old base/packaged head) and 6.12.123 (new base), all with empty `EXTRAVERSION`. Old base is an ancestor of both heads; predecessor span is linear (52 commits, no merges).

## Predecessor catalog

```nix
{ lib }:
{
  dateAdded = "2026-12-14";
  builds."1" = {
    nixpkgs = {
      rev = "58ac2f0e900fb9d4929b18f4e4c5864aeabeb978";
      narHash = "sha256-cYyke1a3amlesLdu33moyhg7741pkxk5mSHfta6kYyo=";
    };
    recipe = "v2";
    rev = "94fd94e70368d92109f5191be0ca9c37cbf208fd";
    sha256 = "sha256-u1n5xcc6x5IHmK2mqRtAPSVRdgVVSeX9NSUJExBm+r0=";
    zfs = {
      rev = "481845fca6ae3f61ca2262c1a5693a58ae364650";
      sha256 = "sha256-/zeZH5EJYa0zaNcbMUoeHp6UnHNAMUrjgok/VgWI88A=";
      patches = [ ../../zfs/zfs235-free-account.patch ];
    };
    kernelPatches = [ ];
  };
}
```

## Ordered inventory before replay

```text
e4a068b7d3ee81681b09cd6a534bdd028f826655 memcg: skip root parent updates during rstat flush v2
30f6de7c718da2c8200944993d9e3a99f168f293 sched: include mmu_context.h for task_cpu_possible() v2
bdac1b2b1b7904314fe1cea1bef19176e561d937 [vpsAdminOS] Treat CDDL modules as GPL-compatible v2
0ce8a7b8cc2475c8e24f572c90e16019b2994def [vpsAdminOS] Common functions v3
b3637364899938df648fed796d23b522ac5a1c66 [vpsAdminOS] Allow mknod in user namespaces v3
ce32d3afee036ab9a4ff3376549df0f5bef60ba3 [vpsAdminOS] Allow Ceph mounts in user namespaces v2
66e2d127935b43442187631a60336cebe8483aba [vpsAdminOS] Allow NFS mounts in user namespaces v2
9bf6a7f4db97dd882dc242012765bf979aa02c7c [vpsAdminOS] nfsd: continue after unknown export words v2
5341e6583b56df0853efa55404a38f5d05b3780a [vpsAdminOS] NFS: force soft mounts in containers v2
4ca67174aecb82d2796575c16894edf30b0ac4d1 [vpsAdminOS] SMB: force soft mounts in containers v2
808b5573840c448e0979c86f28319767198f2b3d [vpsAdminOS] Allow trusted xattrs in first-level user namespaces v2
7572c5f025a314455187a7a27f3ee25c29b55d65 [vpsAdminOS] Ignore sync() from non-init user namespaces v2
33be7731165ccb5455c50105e236c69f4bf99c22 [vpsAdminOS] fork: let container root bypass RLIMIT_NPROC v2
e1cc67155937e487046ca453795b61af46f198b4 [vpsAdminOS] proc: allow container OOM score floor updates v2
64b4f0e1d459e4990b37bf1c07071299677b699a [vpsAdminOS] Protect container init and lxc-start from OOM v2
c2aa9e2751e57b73e717782c9cfa36c58b8758dd [vpsAdminOS] vmstat: virtualize oom_kill for containers v3
e0a08b9127ea78ab41609761e6f2c2623a4a83e6 [vpsAdminOS] memcg: kill allocating task as OOM fallback v4
b8361acdb3e5ebb5bd701d94b522f541ec61d51e [vpsAdminOS] netfilter: isolate conntrack sysctl storage v2
1cce9372a088b962d3d7db5bd00aa3be680ae87b [vpsAdminOS] taskstats: allow user-namespace administration v2
e0401391cc96eacc9818735dafc779a3f059a46d [vpsAdminOS] dump_stack: print memcg path v3
e917f9c4d6eed4db03a349abfc8e231eeca6970c [vpsAdminOS] Silence module lists in diagnostics v2
2bff101de206df95c48cc4708d5890e7c683f260 [vpsAdminOS] Virtualize module parameters v2
22f83c01741f92a947ee22a4b10bfe85c7e36afc [vpsAdminOS] IPVS: allow user-namespace administration v2
214bcf577f05b76b349cc7698223f51edc025da1 [vpsAdminOS] Allow container admin to renice tasks v3
9651e20b92d8e88e99e587c85a85542825689ec5 [vpsAdminOS] procfs: hide uid_map from Docker v3
b07c8a2d9986c92b8def356e4227df47a32a5963 [vpsAdminOS] sysctl: virtualize vm.swappiness v2
64af48719ef89d119d6e56e2dd2330e1c2079b28 [vpsAdminOS] Allow NFS server mounts in user namespaces v2
a8fedb8bc9f07426ab0d022a087719b93801f7c9 [vpsAdminOS] Map ping_group_range sentinel to container GID v7
e6e1aa2fc006af5bb27b22bf21b87d0dbe1a1f5b [vpsAdminOS] tmpfs: size defaults from memcg limit v4
603a73a19400d6c56ddcb45f787abd2a51aacfbf [vpsAdminOS] tmpfs: show IDs in the current user namespace v2
d77deccfb3f6588db236f906a9e1972bf178e74c [vpsAdminOS] memcg: skip slab reclaim when kmem is disabled v2
e7d79b758ad1f21df0dc7ba6bc7d105f305edad5 [vpsAdminOS] Cache /proc/cpuinfo output v2
a36c55573f36b55572b517bdfb369ad87c4cc951 [vpsAdminOS] proc: allow first-level root to read task stacks v2
dc7a58abb269d78519f20ea6e67c3755d681aef4 [vpsAdminOS] Honor immutable capability in first-level userns v2
0c0ceabe6385410dc686125edc76fcf756e96a66 [vpsAdminOS] syslog_ns: v23
b9469483181b6e9d18975f3da24a65e62eac38b4 [vpsAdminOS] Limit visible CPUs for containers v37
aff5fb66d8d2281221f71355b9ef4d76268c30fd [vpsAdminOS] Create /sys/fs/vpsadminos v2
4eec085abb21d139266ef39b6bb2f0b2ee0aa3cf [vpsAdminOS] Hide slabinfo outside the initial user namespace v2
d98119ab49d5be59424935ef39920baa15390d01 [vpsAdminOS] Hide diskstats outside the initial user namespace v2
5815a9354f5462ec5e4f3db3988845b6eda69934 [vpsAdminOS] Add configurable no-reclaim kvmalloc mode v2
4e0c9057e0ebb28eb606065030b17425eba18465 [vpsAdminOS] Reduce BPF time precision in user namespaces v2
44662cb33f7caeef82088b59be15753dfcfd8776 [vpsAdminOS] Expose IPsec sysctls in first-level userns v2
71e97eb07598a89162f43ef372ff91bb271fc11e [vpsAdminOS] Virtualize meminfo and swaps v6
95dcd65fe1d0f1a0e08012cd06ebc18fe1c8d258 [vpsAdminOS] Virtualize loadavg v20
b6f2779282a75a51182d3f89fb05d4a6e90cb868 mm: memcg: protect reclaim iterator ancestor walk v2
9fb2424208dac4023c183ca469ed26def0270a4e [vpsAdminOS] NFS: tolerate a cold NLM client during sysfs shutdown v2
671c35b091bcf26c96094864e65e5d3ec773baf3 NFS: Use nlmclnt_shutdown_rpc_clnt() to safely shut down NLM
44f3efdd4e1b56677a727d99156d5f9dacab18e9 lockd: stop retrying NLM CANCEL after client shutdown
ff869f92c754a70c2c78eda11074cc85ca4dcea6 NFS: drain server sysfs before releasing client state v2
36e5266936bce294612791d92b1b0c56ea85a8fe [vpsAdminOS] NFS: port namespace tree cancellation to 6.12.117 v3
94dbb72c4b3a0c0dff5062e710206b688087d0ad [vpsAdminOS] lockd: keep generic NLM waiters on client polling
94fd94e70368d92109f5191be0ca9c37cbf208fd gcc-plugins: Always define CONST_CAST_GIMPLE and CONST_CAST_TREE
```

## Replay recovery

The runbook rebase completed 35 commits, then stalled at patch 36 at sustained
CPU with lazy fetch disabled. The owned command was stopped and joined. Its
`done` list had consumed patch 36, but detached HEAD was still
`d01f42d6381866d5511f1f481d7efb5e4f1b7d47` (35 commits above the new base),
the topical ref still pointed to the packaged predecessor, and index/worktree
diffs and unmerged entries were empty. Saved the prefix at
`refs/port-backups/2026-12-19-stable-kernel-update/linux-replay-prefix-35`.

The parent, patch and current blobs touched by patch 36 all existed when probed
in a non-promisor scratch repository. That repository used the canonical object
store as read-only alternates; the canonical promisor settings were unchanged.
Checked out the saved prefix in the scratch checkout and replayed the remaining
17 commits, starting with `b9469483181b6e9d18975f3da24a65e62eac38b4` despite
its presence in `done`, using `cherry-pick --allow-empty --empty=stop` with rerere
disabled. All 17 completed without conflicts or an empty replay. Aborted only
the owned canonical rebase back to the exact predecessor, then imported the
scratch-local object pack with `git index-pack --stdin`, verified head/tree/base
and preserved it at `refs/port-backups/2026-12-19-stable-kernel-update/linux-replay-import`.
Moved only the owned dated topic to that same verified head. Canonical promisor
configuration stayed unchanged; no rebase metadata or dirty files remained.

Pushed only `refs/heads/2026-12-19-stable-kernel-update` to `vpsfreecz/linux`
(non-force) and independently confirmed the exact SHA with `git ls-remote`.
The version branch and the OS topic were not pushed by this preparation step.

## Exact candidate correspondence

Candidate `3a5b415a9f267ea289cb5b208c2f5ffe9f1ec1df`, tree
`bd6c7c3ec76536a5db33d3a468ceffec81b04846`, based on final upstream
`013075f5de70b3c9e3d12bd3fd15e18faad91552`.

`git range-diff` found 52 equal pairs in original order; independent stable
patch ID comparison found all 52 equal, and the complete ordered author names,
emails and dates match. No adaptations, omitted/upstreamed patches, added
prerequisites, or merges. The predecessor and candidate downstream diffs each
have the same 116 paths; candidate totals 3,493 insertions and 449 deletions.
`git diff --check` and added conflict-marker scan passed. No fixup/squash/WIP
subjects or migration changes. Reviewed patch correspondence directly with
Git and compared upstream/downstream hunk locations at the 11 shared paths:
VFS/NFS, BPF, cgroup/fork/scheduler/workqueue, reclaim and bridge changes occupy
distinct areas (including separate call sites in `copy_process`). The port adds
no new downstream behavior. Runtime and mixed-product checks are separate gates.

| # | Old commit | New commit | Disposition | Evidence |
| --- | --- | --- | --- | --- |
| 1 | `e4a068b7d3ee81681b09cd6a534bdd028f826655` | `ad4d4d8b6cfb17afee6264a81fb8da19e66bc31b` | Unchanged | Equal range-diff, patch ID and author/date. |
| 2 | `30f6de7c718da2c8200944993d9e3a99f168f293` | `56baf78bbd517a4afeb696198f7da6b1f64db56f` | Unchanged | Equal range-diff, patch ID and author/date. |
| 3 | `bdac1b2b1b7904314fe1cea1bef19176e561d937` | `3a048dd88f8cd20dfb015b874ecf8bd9da39c3db` | Unchanged | Equal range-diff, patch ID and author/date. |
| 4 | `0ce8a7b8cc2475c8e24f572c90e16019b2994def` | `7cf586d40f7a6728c8bb0fc39ea9a1e37ef8e024` | Unchanged | Equal range-diff, patch ID and author/date. |
| 5 | `b3637364899938df648fed796d23b522ac5a1c66` | `82459ae6aa73446dd22c7ac6ef2e1d0e9f58c84f` | Unchanged | Equal range-diff, patch ID and author/date. |
| 6 | `ce32d3afee036ab9a4ff3376549df0f5bef60ba3` | `1afd3a59f865ffdd6aad30619e9aca22e3f00f92` | Unchanged | Equal range-diff, patch ID and author/date. |
| 7 | `66e2d127935b43442187631a60336cebe8483aba` | `13b7f435c3bbde9286310672da8f305368796960` | Unchanged | Equal range-diff, patch ID and author/date. |
| 8 | `9bf6a7f4db97dd882dc242012765bf979aa02c7c` | `64e4046dd923f89ef70c6ecf00b864bff7f9a909` | Unchanged | Equal range-diff, patch ID and author/date. |
| 9 | `5341e6583b56df0853efa55404a38f5d05b3780a` | `0e908ae9a08a0d2f72fb3fbd48b25b1f4c77bcf3` | Unchanged | Equal range-diff, patch ID and author/date. |
| 10 | `4ca67174aecb82d2796575c16894edf30b0ac4d1` | `edb6f202c70dba4cdf3d85012aeecb1d19abbce0` | Unchanged | Equal range-diff, patch ID and author/date. |
| 11 | `808b5573840c448e0979c86f28319767198f2b3d` | `504a75a108346a63e543d19635a114995b8949c9` | Unchanged | Equal range-diff, patch ID and author/date. |
| 12 | `7572c5f025a314455187a7a27f3ee25c29b55d65` | `f06c44d4e8aa28efac288ad608d2be849966a815` | Unchanged | Equal range-diff, patch ID and author/date. |
| 13 | `33be7731165ccb5455c50105e236c69f4bf99c22` | `4d68ea0c5a6c3b38b383759e0eac085edeb08ebc` | Unchanged | Equal range-diff, patch ID and author/date. |
| 14 | `e1cc67155937e487046ca453795b61af46f198b4` | `d05ee331967474a6866f760fb0226d9cd5f8ddc5` | Unchanged | Equal range-diff, patch ID and author/date. |
| 15 | `64b4f0e1d459e4990b37bf1c07071299677b699a` | `6f501318f89a9272cceef81852b389695e075b15` | Unchanged | Equal range-diff, patch ID and author/date. |
| 16 | `c2aa9e2751e57b73e717782c9cfa36c58b8758dd` | `73c52ae7b38b797c3d76cf3d13cae4ded8907880` | Unchanged | Equal range-diff, patch ID and author/date. |
| 17 | `e0a08b9127ea78ab41609761e6f2c2623a4a83e6` | `1d1adf274333936eedb234f954d308c9d6c3b874` | Unchanged | Equal range-diff, patch ID and author/date. |
| 18 | `b8361acdb3e5ebb5bd701d94b522f541ec61d51e` | `a8c79a0f86d62b49e23ef36cbc83fb9025a1fef1` | Unchanged | Equal range-diff, patch ID and author/date. |
| 19 | `1cce9372a088b962d3d7db5bd00aa3be680ae87b` | `f9ca6ab963fece1377cabd8e3110299c9efbae8b` | Unchanged | Equal range-diff, patch ID and author/date. |
| 20 | `e0401391cc96eacc9818735dafc779a3f059a46d` | `9027c0df91ac9f529b674c0cdc42d9cdf1f5507c` | Unchanged | Equal range-diff, patch ID and author/date. |
| 21 | `e917f9c4d6eed4db03a349abfc8e231eeca6970c` | `e351f3c8ea578882250e43658438f0e6eadf43b1` | Unchanged | Equal range-diff, patch ID and author/date. |
| 22 | `2bff101de206df95c48cc4708d5890e7c683f260` | `a57f186501fd5d3c90a1d54d655f36b7dd90daec` | Unchanged | Equal range-diff, patch ID and author/date. |
| 23 | `22f83c01741f92a947ee22a4b10bfe85c7e36afc` | `337ec4611a41f467ce62f4f8ef8585a12d21a873` | Unchanged | Equal range-diff, patch ID and author/date. |
| 24 | `214bcf577f05b76b349cc7698223f51edc025da1` | `9edaaa69aa572592f22e6ae850a812ec9157781d` | Unchanged | Equal range-diff, patch ID and author/date. |
| 25 | `9651e20b92d8e88e99e587c85a85542825689ec5` | `fd78fbf109bcff6171289069872f17d35ca2b0d8` | Unchanged | Equal range-diff, patch ID and author/date. |
| 26 | `b07c8a2d9986c92b8def356e4227df47a32a5963` | `67ef8bb149e33ddc7b3322264d8d9011bedd4c1c` | Unchanged | Equal range-diff, patch ID and author/date. |
| 27 | `64af48719ef89d119d6e56e2dd2330e1c2079b28` | `012c7883950638c6135f9526964b7da571b17b53` | Unchanged | Equal range-diff, patch ID and author/date. |
| 28 | `a8fedb8bc9f07426ab0d022a087719b93801f7c9` | `6d7719adcad897cc25dceb22616fbae9b35ed319` | Unchanged | Equal range-diff, patch ID and author/date. |
| 29 | `e6e1aa2fc006af5bb27b22bf21b87d0dbe1a1f5b` | `0f89dd00cb06c96be91e2d2f41553484ac7860a2` | Unchanged | Equal range-diff, patch ID and author/date. |
| 30 | `603a73a19400d6c56ddcb45f787abd2a51aacfbf` | `5cc24cdc26d7c05b74d709d351a3b2ff8a19e4bd` | Unchanged | Equal range-diff, patch ID and author/date. |
| 31 | `d77deccfb3f6588db236f906a9e1972bf178e74c` | `6a99492eddfd07db6e777ecb41b9b14fbfa47a72` | Unchanged | Equal range-diff, patch ID and author/date. |
| 32 | `e7d79b758ad1f21df0dc7ba6bc7d105f305edad5` | `65367a9061eca6bedaee85f90c785d60967176ad` | Unchanged | Equal range-diff, patch ID and author/date. |
| 33 | `a36c55573f36b55572b517bdfb369ad87c4cc951` | `8115965243e9ab62db8eda61419a50c608d31562` | Unchanged | Equal range-diff, patch ID and author/date. |
| 34 | `dc7a58abb269d78519f20ea6e67c3755d681aef4` | `532b913b1f7a51a1c79a9bafec6e53593765ccf6` | Unchanged | Equal range-diff, patch ID and author/date. |
| 35 | `0c0ceabe6385410dc686125edc76fcf756e96a66` | `d01f42d6381866d5511f1f481d7efb5e4f1b7d47` | Unchanged | Equal range-diff, patch ID and author/date. |
| 36 | `b9469483181b6e9d18975f3da24a65e62eac38b4` | `b0ad976fd9c089cdf9ef51dd9b4f268f58a837fc` | Unchanged | Equal range-diff, patch ID and author/date. |
| 37 | `aff5fb66d8d2281221f71355b9ef4d76268c30fd` | `baf428c2ebe0500c23560a431af196d2656e25d9` | Unchanged | Equal range-diff, patch ID and author/date. |
| 38 | `4eec085abb21d139266ef39b6bb2f0b2ee0aa3cf` | `867851dad22a4583606047de995a85da8c3e5ec3` | Unchanged | Equal range-diff, patch ID and author/date. |
| 39 | `d98119ab49d5be59424935ef39920baa15390d01` | `76658cdcf035fcef4cc31beb47120a35abc45a16` | Unchanged | Equal range-diff, patch ID and author/date. |
| 40 | `5815a9354f5462ec5e4f3db3988845b6eda69934` | `096c766dee9045c52ccab077dbfc237d12416548` | Unchanged | Equal range-diff, patch ID and author/date. |
| 41 | `4e0c9057e0ebb28eb606065030b17425eba18465` | `7f5fec2a2f38eae5abfba0072d7bf347df38fbd5` | Unchanged | Equal range-diff, patch ID and author/date. |
| 42 | `44662cb33f7caeef82088b59be15753dfcfd8776` | `7171a59f662f0739fc73032f4a55fad59eb209a2` | Unchanged | Equal range-diff, patch ID and author/date. |
| 43 | `71e97eb07598a89162f43ef372ff91bb271fc11e` | `10b491c66b4df285d93289f02efa5f3d944f04a6` | Unchanged | Equal range-diff, patch ID and author/date. |
| 44 | `95dcd65fe1d0f1a0e08012cd06ebc18fe1c8d258` | `e8d2648d8d5d642f89b110ab7d027aff3d34efb8` | Unchanged | Equal range-diff, patch ID and author/date. |
| 45 | `b6f2779282a75a51182d3f89fb05d4a6e90cb868` | `47ecf274749307b7bffb3effcf22e9aca2d1dfc4` | Unchanged | Equal range-diff, patch ID and author/date. |
| 46 | `9fb2424208dac4023c183ca469ed26def0270a4e` | `0cd8813a668287a7e374f0d5378ad66957525b34` | Unchanged | Equal range-diff, patch ID and author/date. |
| 47 | `671c35b091bcf26c96094864e65e5d3ec773baf3` | `48f5e67afc0e60051acc23ba1454b6316809db2d` | Unchanged | Equal range-diff, patch ID and author/date. |
| 48 | `44f3efdd4e1b56677a727d99156d5f9dacab18e9` | `c81dce48d2d2b65d8d72e74676fe1f2864461fd7` | Unchanged | Equal range-diff, patch ID and author/date. |
| 49 | `ff869f92c754a70c2c78eda11074cc85ca4dcea6` | `40f299aee89fc35017876e3ba35c643b6844f398` | Unchanged | Equal range-diff, patch ID and author/date. |
| 50 | `36e5266936bce294612791d92b1b0c56ea85a8fe` | `59b2921f2afb0cf3bfce26ece41d0a738d98c5c8` | Unchanged | Equal range-diff, patch ID and author/date. |
| 51 | `94dbb72c4b3a0c0dff5062e710206b688087d0ad` | `c9014f67f05b839359c8b4cc43a736b006dddb6e` | Unchanged | Equal range-diff, patch ID and author/date. |
| 52 | `94fd94e70368d92109f5191be0ca9c37cbf208fd` | `3a5b415a9f267ea289cb5b208c2f5ffe9f1ec1df` | Unchanged | Equal range-diff, patch ID and author/date. |

Row 52 retains the independent upstream GCC compatibility patch as the final
commit with original subsystem subject and authorship. Package construction
patch order and duplicate checks are tracked with the OS candidate.

<details>
<summary>Complete candidate path inventory</summary>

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
M	fs/lockd/svclock.c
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
R100	kernel/printk/printk_ringbuffer.h	include/linux/printk_ringbuffer.h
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
M	scripts/gcc-plugins/gcc-common.h
```

</details>
