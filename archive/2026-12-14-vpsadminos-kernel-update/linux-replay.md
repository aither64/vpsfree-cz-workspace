# Linux 6.12.122 downstream replay

The 6.12.121 build 1 catalog in vpsAdminOS at
`4150aa5a9d529d190cbd6780fd080666b4f35110` pins Linux
`06c6191d104083b0d667f12bc3b7e9df20f2c397`. This was the clean checkout of
`2026-12-14-vpsadminos-kernel-update` before replay.

Kernel.org stable and the Greg Kroah-Hartman GitHub mirror advertised identical
tag and peeled commit identities.

| Upstream release | Tag object | Commit |
| --- | --- | --- |
| v6.12.121 | `da50981d0dc596f463670330baee92a59aa2a020` | `9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4` |
| v6.12.122 | `52d76480c23a0f35e4329e8fe2c3fd50e8103e30` | `d55bde4653692400e0cbb40c5400b295da34bf82` |

## Original packaged series

Generated with `git log --reverse --format='%H %s' old_base..old_head` before
the replay. The packaged head descends from the verified old base. Both
Makefiles report 6.12.121. The range contains 50 commits and no merges.

```text
cab1610c87eb2c6871f804947f10bf7f983ef93c memcg: skip root parent updates during rstat flush v2
af4097556586203e81ebba9290c9d0dacdacb29c sched: include mmu_context.h for task_cpu_possible() v2
19d963c2039798ecb090a00c8ffcf715f53e389e [vpsAdminOS] Treat CDDL modules as GPL-compatible v2
c96193785a24026ce3ac9b63687fa09567adb60d [vpsAdminOS] Common functions v3
ee6e13c62089789a5466451b834ff695a24569b8 [vpsAdminOS] Allow mknod in user namespaces v3
2b9f53d00623945f91752183032b546cc04856bd [vpsAdminOS] Allow Ceph mounts in user namespaces v2
ed69a881fe751a1e1ce780eeffd29ad8f9813804 [vpsAdminOS] Allow NFS mounts in user namespaces v2
c690eca7235635e9c76013b7d8743fcd66a406c4 [vpsAdminOS] nfsd: continue after unknown export words v2
c47d2b35e2663dfa40761956a63f724f0414e228 [vpsAdminOS] NFS: force soft mounts in containers v2
3c7f489b75b61b150936452584e3b41c4b38b70c [vpsAdminOS] SMB: force soft mounts in containers v2
4fca73bd70f3672c3a7ee197a3ad59447a6dd41b [vpsAdminOS] Allow trusted xattrs in first-level user namespaces v2
0e77b8f00f158b22dac47ed3c06f60b51077d4e8 [vpsAdminOS] Ignore sync() from non-init user namespaces v2
c8a08ed7835a69a09458bef36c19cc305ffd4acc [vpsAdminOS] fork: let container root bypass RLIMIT_NPROC v2
b8e7b1b02e73e6ce9f9faa41974cee7d4aeccce1 [vpsAdminOS] proc: allow container OOM score floor updates v2
43c58e348d8e4d90d75e4d748e0302f30643bcdd [vpsAdminOS] Protect container init and lxc-start from OOM v2
e76ba628615a08c137601f5a8fd06870d43353c7 [vpsAdminOS] vmstat: virtualize oom_kill for containers v3
719af19c33a424f156bc341ffc6b3be5ea0f10ae [vpsAdminOS] memcg: kill allocating task as OOM fallback v4
ca60c2aa32ee4a9d4dab32892f4488060eba0f7e [vpsAdminOS] netfilter: isolate conntrack sysctl storage v2
30bdba5319716bf5f2180cc81bbdc60d8a95d40e [vpsAdminOS] taskstats: allow user-namespace administration v2
19a7f96b22b7dbc02c0ce6ac336f46a24e7cfef0 [vpsAdminOS] dump_stack: print memcg path v3
9e73df3cbe0f63c3f1a63a9528c2b42796f8ad45 [vpsAdminOS] Silence module lists in diagnostics v2
1c47e22b95a68019115ddb6218252a4fbb8f5589 [vpsAdminOS] Virtualize module parameters v2
303ae550767bb5a9309e0f7375a038ea35919b24 [vpsAdminOS] IPVS: allow user-namespace administration v2
b5d805f17b05358818cbb1c6895cf7dc9ae2bbf2 [vpsAdminOS] Allow container admin to renice tasks v3
09539eca3610c14511d1064f647afc659e279fc0 [vpsAdminOS] procfs: hide uid_map from Docker v3
7da9802f70dfb2da9cbe9cae46e8f3c22b5c5a91 [vpsAdminOS] sysctl: virtualize vm.swappiness v2
fa3f176a734dc804834550d8a5d4813598c6547f [vpsAdminOS] Allow NFS server mounts in user namespaces v2
f69fad881c5aa0a63af6d72cc2e44fe3432163f6 [vpsAdminOS] Map ping_group_range sentinel to container GID v7
c0edaa7acf17940313ba1f4300ea4eacf5962381 [vpsAdminOS] tmpfs: size defaults from memcg limit v4
157862106a24e7e96ccc2e678a30f84e16f23d4a [vpsAdminOS] tmpfs: show IDs in the current user namespace v2
950f5f04952871c7526f867a612a70e0695f1171 [vpsAdminOS] memcg: skip slab reclaim when kmem is disabled v2
554385ed2efe2520b785c16bfe8e5ed9da976f6b [vpsAdminOS] Cache /proc/cpuinfo output v2
f89b17802f969c700337ece15a9bb993552c0e62 [vpsAdminOS] proc: allow first-level root to read task stacks v2
a9b3b130dd87fcaad7e52d233bb9408681ef7e9d [vpsAdminOS] Honor immutable capability in first-level userns v2
18687d0f20d2debab9231f8c46bca14870fb0dc4 [vpsAdminOS] syslog_ns: v23
1fd0f7d15175720bd6f82d917f31579d8c9026f6 [vpsAdminOS] Limit visible CPUs for containers v37
d2573a801799a55c34df5c420671a011cc10798e [vpsAdminOS] Create /sys/fs/vpsadminos v2
1a16a08be1809a77b1f60ecbb6bdb2d3734283de [vpsAdminOS] Hide slabinfo outside the initial user namespace v2
e48a901193b3a418b71f8ab36c04744cdf1a1752 [vpsAdminOS] Hide diskstats outside the initial user namespace v2
b938fbf7cb5b54a9bb9979782a76e4cb0da24fe7 [vpsAdminOS] Add configurable no-reclaim kvmalloc mode v2
caf51fd6d65e02aa11c031c6af5051760e43c573 [vpsAdminOS] Reduce BPF time precision in user namespaces v2
a53f81df1afdcd5955075d66c6b1ed955ceb4d18 [vpsAdminOS] Expose IPsec sysctls in first-level userns v2
eac185fb107a945d4afb6716eddb5dcfc00ca0e7 [vpsAdminOS] Virtualize meminfo and swaps v6
9a348990fa99d5cdbf627bcee9bb57e0bd530a31 [vpsAdminOS] Virtualize loadavg v20
66c67415cebbaed0953a2ac2893024b96820cafa mm: memcg: protect reclaim iterator ancestor walk v2
7ae28f4796337e691976e960cf6a51f43350226f [vpsAdminOS] NFS: tolerate a cold NLM client during sysfs shutdown v2
d7ad4495373d0bc6162d65ae9346aa7a8f0a955d NFS: Use nlmclnt_shutdown_rpc_clnt() to safely shut down NLM
acc088436429a662bbb3c29d79573fff3f5c0e63 lockd: stop retrying NLM CANCEL after client shutdown
e55db5bc7753a56c35f8e0733370dd4c9c82b33d NFS: drain server sysfs before releasing client state v2
06c6191d104083b0d667f12bc3b7e9df20f2c397 [vpsAdminOS] NFS: port namespace tree cancellation to 6.12.117 v3
```

## Replay and recovery

The 6.12.122 tag was acquired from the corroborating GitHub mirror into the
local `refs/dev-session/2026-12-14-vpsadminos-kernel-update/linux/upstream-v6.12.122`.
The tag object and peeled commit matched kernel.org, the checked-out target
Makefile reports 6.12.122, and both starts descend from the peeled 6.12.121
commit. No Linux `AGENTS.md` exists at the old or new release roots or at the
packaged head. The exact predecessor is retained in
`refs/dev-session/2026-12-14-vpsadminos-kernel-update/linux/pre-replay-v6.12.121`.

The canonical partial clone received the target commit and trees. Its target
checkout initially lacked the Makefile and 268 other needed blobs. A direct
one-object fetch stalled in the canonical repository's promisor walk. An
isolated object-only bare repository fetched and verified all 825 distinct
new blob IDs in the 591-commit upstream increment by exact object ID. Native
`pack-objects` and `index-pack` imported those blobs. Lazy fetching stayed off
and the shared Git configuration stayed intact.

The runbook rebase first reached patch 29 before the diagnostic timeout. Its
index was clean and the sole interrupted worktree file, `mm/shmem.c`, had the
exact old patch's postimage. The 28 completed picks were saved at
`c1930b8c824d3123c3dde8bd8a1eb34b807f4c0b` and the owned rebase restarted from
the saved packaged head. It then became CPU-bound on pick 44. HEAD contained
43 completed picks, the index and worktree were clean, and the original
inventory matched the concatenated done and todo lists in order. The done list
included pick 44 although its commit had not been made. The seven remaining
patches' parent, output and current blobs were available locally.

The head at 43 picks, `71e97eb07598a89162f43ef372ff91bb271fc11e`, is retained in
`refs/dev-session/2026-12-14-vpsadminos-kernel-update/linux/replay-prefix-43`.
After returning the registered checkout to the exact packaged head, the seven
remaining picks, including the interrupted loadavg pick, were replayed onto that
prefix in a non-promisor scratch checkout using read-only canonical alternates.
Both legs used the merge rebase with rerere disabled, `--no-update-refs`,
`--reapply-cherry-picks`, and `--empty=stop`. The two completed legs had zero
conflicts and zero empty or omitted picks.

## Final correspondence and checks

The replay range is
`d55bde4653692400e0cbb40c5400b295da34bf82..36e5266936bce294612791d92b1b0c56ea85a8fe`.
Its final tree is `5590a856e68fd173958628880cc5e89cd03cf529`. It descends from
the verified target commit and contains 50 logical commits, with no merges.
Both full ranges were compared in order. All 50 pairs have identical changed
lines and file modes using zero-context diffs, and the complete author names,
emails, dates, messages and sign-offs match in order. No patch needed adaptation,
absorption or a logical version increment. There are no migrations or
superseded final-history commits.

`git range-diff` reports 49 equal pairs and a context change on the BPF timing
patch. Upstream `904647858668e08f8983f817e97fc356c2ff931e` inserts the
`bpf_map_sum_elem_count` declaration nearby. Both declarations are in the
final header, and the paired zero-context timing patch, file modes and
commit message match exactly.

The complete downstream path inventories match with rename detection disabled.
The two tree comparisons, old upstream to new upstream and old packaged head to
new downstream head, have identical changed lines and modes on all 561 upstream
paths. On the ten paths touched by both ranges, inspection confirmed the
preservation of the cgroup parser, cpuset memory-mask retry, scheduler deadline
ranking, fork error cleanup, chroot-aware namespace join, workqueue cancellation,
conntrack confirmation and BPF changes alongside the downstream behavior.
The NFS client/SunRPC cancellation implementation, the three lockd/NLM and
NFS server lifetime fixes, and the main memory-control and OOM paths have
identical file contents to the packaged predecessor. The upstream NFS timestamp,
NFSD callback and server-side lock changes remain present in their own code
paths.

`git diff --check` passed on both downstream ranges. The final patch adds no
merge markers. The repository has no active Linux hook wrapper. Product
compilation and runtime coverage belong to Package O after independent review.

| # | Original commit | Replayed commit | Disposition | Preserved behavior |
| --- | --- | --- | --- | --- |
| 1 | `cab1610c87eb2c6871f804947f10bf7f983ef93c` | `e4a068b7d3ee81681b09cd6a534bdd028f826655` | Unchanged | Root rstat stops before parent aggregation. |
| 2 | `af4097556586203e81ebba9290c9d0dacdacb29c` | `30f6de7c718da2c8200944993d9e3a99f168f293` | Unchanged | The scheduler still includes the architecture MMU-context declarations. |
| 3 | `19d963c2039798ecb090a00c8ffcf715f53e389e` | `bdac1b2b1b7904314fe1cea1bef19176e561d937` | Unchanged | The CDDL license path retains its existing treatment and diagnostic. |
| 4 | `c96193785a24026ce3ac9b63687fa09567adb60d` | `0ce8a7b8cc2475c8e24f572c90e16019b2994def` | Unchanged | The shared vpsAdminOS helpers and build wiring carry forward. |
| 5 | `ee6e13c62089789a5466451b834ff695a24569b8` | `b3637364899938df648fed796d23b522ac5a1c66` | Unchanged | First-level user-namespace device-node and filesystem mount gates carry forward. |
| 6 | `2b9f53d00623945f91752183032b546cc04856bd` | `ce32d3afee036ab9a4ff3376549df0f5bef60ba3` | Unchanged | The Ceph user-namespace mount flag is retained. |
| 7 | `ed69a881fe751a1e1ce780eeffd29ad8f9813804` | `66e2d127935b43442187631a60336cebe8483aba` | Unchanged | The NFS/NFSv4 user-namespace mount flags are retained. |
| 8 | `c690eca7235635e9c76013b7d8743fcd66a406c4` | `9bf6a7f4db97dd882dc242012765bf979aa02c7c` | Unchanged | Export parsing still continues after unrecognized words. |
| 9 | `c47d2b35e2663dfa40761956a63f724f0414e228` | `5341e6583b56df0853efa55404a38f5d05b3780a` | Unchanged | Container NFS soft retry policy and host behavior carry forward. |
| 10 | `3c7f489b75b61b150936452584e3b41c4b38b70c` | `4ca67174aecb82d2796575c16894edf30b0ac4d1` | Unchanged | Container SMB soft retry policy and host behavior carry forward. |
| 11 | `4fca73bd70f3672c3a7ee197a3ad59447a6dd41b` | `808b5573840c448e0979c86f28319767198f2b3d` | Unchanged | Trusted xattr handling and the overlayfs fallbacks carry forward. |
| 12 | `0e77b8f00f158b22dac47ed3c06f60b51077d4e8` | `7572c5f025a314455187a7a27f3ee25c29b55d65` | Unchanged | The non-initial-user-namespace sync guard is retained. |
| 13 | `c8a08ed7835a69a09458bef36c19cc305ffd4acc` | `33be7731165ccb5455c50105e236c69f4bf99c22` | Unchanged | The RLIMIT_NPROC exception remains distinct from upstream task MM cleanup. |
| 14 | `b8e7b1b02e73e6ce9f9faa41974cee7d4aeccce1` | `e1cc67155937e487046ca453795b61af46f198b4` | Unchanged | The namespace-specific OOM score floor rules remain in procfs. |
| 15 | `43c58e348d8e4d90d75e4d748e0302f30643bcdd` | `64b4f0e1d459e4990b37bf1c07071299677b699a` | Unchanged | The OOM selection protection for container init and lxc-start carries forward. |
| 16 | `e76ba628615a08c137601f5a8fd06870d43353c7` | `c2aa9e2751e57b73e717782c9cfa36c58b8758dd` | Unchanged | The container oom_kill counter view is preserved. |
| 17 | `719af19c33a424f156bc341ffc6b3be5ea0f10ae` | `e0a08b9127ea78ab41609761e6f2c2623a4a83e6` | Unchanged | The allocating-task OOM fallback remains at the same decision point. |
| 18 | `ca60c2aa32ee4a9d4dab32892f4488060eba0f7e` | `b8361acdb3e5ebb5bd701d94b522f541ec61d51e` | Unchanged | Per-netns sysctl backing stays distinct from the new unconfirmed-entry display guard. |
| 19 | `30bdba5319716bf5f2180cc81bbdc60d8a95d40e` | `1cce9372a088b962d3d7db5bd00aa3be680ae87b` | Unchanged | The taskstats namespace authorization and accounting checks carry forward. |
| 20 | `19a7f96b22b7dbc02c0ce6ac336f46a24e7cfef0` | `e0401391cc96eacc9818735dafc779a3f059a46d` | Unchanged | The memcg and worker diagnostics coexist with the upstream workqueue cancellation change. |
| 21 | `9e73df3cbe0f63c3f1a63a9528c2b42796f8ad45` | `e917f9c4d6eed4db03a349abfc8e231eeca6970c` | Unchanged | The module-list suppression in diagnostics is retained. |
| 22 | `1c47e22b95a68019115ddb6218252a4fbb8f5589` | `2bff101de206df95c48cc4708d5890e7c683f260` | Unchanged | The module-parameter handling and per-userns storage carry forward. |
| 23 | `303ae550767bb5a9309e0f7375a038ea35919b24` | `22f83c01741f92a947ee22a4b10bfe85c7e36afc` | Unchanged | IPVS still applies its downstream namespace administration policy. |
| 24 | `b5d805f17b05358818cbb1c6895cf7dc9ae2bbf2` | `214bcf577f05b76b349cc7698223f51edc025da1` | Unchanged | The scheduler syscall still applies the existing container renice policy. |
| 25 | `09539eca3610c14511d1064f647afc659e279fc0` | `9651e20b92d8e88e99e587c85a85542825689ec5` | Unchanged | The procfs UID-map behavior carries forward independently of the new join guard. |
| 26 | `7da9802f70dfb2da9cbe9cae46e8f3c22b5c5a91` | `b07c8a2d9986c92b8def356e4227df47a32a5963` | Unchanged | The vm.swappiness namespace-specific value is retained. |
| 27 | `fa3f176a734dc804834550d8a5d4813598c6547f` | `64af48719ef89d119d6e56e2dd2330e1c2079b28` | Unchanged | The nfsd and RPC pipefs user-namespace mount flags are retained. |
| 28 | `f69fad881c5aa0a63af6d72cc2e44fe3432163f6` | `a8fedb8bc9f07426ab0d022a087719b93801f7c9` | Unchanged | The ping-group sentinel mapping carries forward independently of the new join guard. |
| 29 | `c0edaa7acf17940313ba1f4300ea4eacf5962381` | `e6e1aa2fc006af5bb27b22bf21b87d0dbe1a1f5b` | Unchanged | The memory-cgroup tmpfs default sizing logic is retained. |
| 30 | `157862106a24e7e96ccc2e678a30f84e16f23d4a` | `603a73a19400d6c56ddcb45f787abd2a51aacfbf` | Unchanged | The tmpfs IDs still use the current user namespace for reporting. |
| 31 | `950f5f04952871c7526f867a612a70e0695f1171` | `d77deccfb3f6588db236f906a9e1972bf178e74c` | Unchanged | The kmem-disabled direct slab reclaim guard and kswapd boundary are retained. |
| 32 | `554385ed2efe2520b785c16bfe8e5ed9da976f6b` | `e7d79b758ad1f21df0dc7ba6bc7d105f305edad5` | Unchanged | The CPU-info cache and procfs integration carry forward. |
| 33 | `f89b17802f969c700337ece15a9bb993552c0e62` | `a36c55573f36b55572b517bdfb369ad87c4cc951` | Unchanged | The procfs stack check retains its first-level root policy. |
| 34 | `a9b3b130dd87fcaad7e52d233bb9408681ef7e9d` | `dc7a58abb269d78519f20ea6e67c3755d681aef4` | Unchanged | The first-level userns immutable-capability check is retained. |
| 35 | `18687d0f20d2debab9231f8c46bca14870fb0dc4` | `0c0ceabe6385410dc686125edc76fcf756e96a66` | Unchanged | The namespace ownership, reference paths, namespace entry points and logging wiring carry forward. |
| 36 | `1fd0f7d15175720bd6f82d917f31579d8c9026f6` | `b9469483181b6e9d18975f3da24a65e62eac38b4` | Unchanged | The fake affinity and quota view coexist with upstream cpuset retries and deadline ranking. |
| 37 | `d2573a801799a55c34df5c420671a011cc10798e` | `aff5fb66d8d2281221f71355b9ef4d76268c30fd` | Unchanged | The shared vpsAdminOS sysfs directory is retained. |
| 38 | `1a16a08be1809a77b1f60ecbb6bdb2d3734283de` | `4eec085abb21d139266ef39b6bb2f0b2ee0aa3cf` | Unchanged | The slabinfo visibility guard is retained. |
| 39 | `e48a901193b3a418b71f8ab36c04744cdf1a1752` | `d98119ab49d5be59424935ef39920baa15390d01` | Unchanged | The diskstats visibility guard is retained. |
| 40 | `b938fbf7cb5b54a9bb9979782a76e4cb0da24fe7` | `5815a9354f5462ec5e4f3db3988845b6eda69934` | Unchanged | The opt-in kmalloc reclaim constraint and its sysctl carry forward. |
| 41 | `caf51fd6d65e02aa11c031c6af5051760e43c573` | `4e0c9057e0ebb28eb606065030b17425eba18465` | Unchanged | The BPF header has new map-accounting context. Timing symbols, helper bodies and sysctl edits are identical. |
| 42 | `a53f81df1afdcd5955075d66c6b1ed955ceb4d18` | `44662cb33f7caeef82088b59be15753dfcfd8776` | Unchanged | The first-level IPsec sysctl policy carries forward. |
| 43 | `eac185fb107a945d4afb6716eddb5dcfc00ca0e7` | `71e97eb07598a89162f43ef372ff91bb271fc11e` | Unchanged | The memcg CSS references, capacity calculations and reporting paths carry forward. |
| 44 | `9a348990fa99d5cdbf627bcee9bb57e0bd530a31` | `95dcd65fe1d0f1a0e08012cd06ebc18fe1c8d258` | Unchanged | Load and uptime accounting, task lifecycle hooks, and cgroup integration carry forward. |
| 45 | `66c67415cebbaed0953a2ac2893024b96820cafa` | `b6f2779282a75a51182d3f89fb05d4a6e90cb868` | Unchanged | The reclaim iterator still holds RCU across the ancestor walk. |
| 46 | `7ae28f4796337e691976e960cf6a51f43350226f` | `9fb2424208dac4023c183ca469ed26def0270a4e` | Unchanged | Cold NLM sysfs shutdown still tolerates an absent RPC client. |
| 47 | `d7ad4495373d0bc6162d65ae9346aa7a8f0a955d` | `671c35b091bcf26c96094864e65e5d3ec773baf3` | Unchanged | NLM RPC shutdown still holds the host mutex and marks the client shut down before cancellation. |
| 48 | `acc088436429a662bbb3c29d79573fff3f5c0e63` | `44f3efdd4e1b56677a727d99156d5f9dacab18e9` | Unchanged | The NLM CANCEL callback still checks shutdown before rescheduling. |
| 49 | `e55db5bc7753a56c35f8e0733370dd4c9c82b33d` | `ff869f92c754a70c2c78eda11074cc85ca4dcea6` | Unchanged | The NFS client still drains server sysfs before releasing client state. |
| 50 | `06c6191d104083b0d667f12bc3b7e9df20f2c397` | `36e5266936bce294612791d92b1b0c56ea85a8fe` | Unchanged | The namespace tree request still drives host-authorized NFS/SunRPC shutdown with terminal-state handling. |

## Candidate publication and hooks

Native pack/index-pack imported the seven scratch commits. The registered
topic was updated from its clean, saved predecessor and checked out at the
same verified head and tree. Its index, worktree and rebase state are clean.

The SSH candidate push created
`git@github.com:vpsfreecz/linux.git` branch
`refs/heads/2026-12-14-vpsadminos-kernel-update`. A fresh
`git ls-remote --heads origin` returned exactly
`36e5266936bce294612791d92b1b0c56ea85a8fe` for that ref. The final version ref
`refs/heads/vpsadminos-6.12.122` was absent at this checkpoint.

The vpsAdminOS worktree is clean at
`4150aa5a9d529d190cbd6780fd080666b4f35110`. Its existing executable hook
wrappers were owned by the workspace user; the only difference from the
Overcommit 0.76.0 template was explicit UTF-8 config reading, which the usual
hook update installed. The committed .overcommit.yml and hook sources were
inspected before signing in the repository Nix shell. Signature verification
remains enabled. Post-checkout, empty-index pre-commit
(KernelEntryCorrectness), and empty-input pre-push all passed.

## Archive byte hash

`nix store prefetch-file --json` succeeded without unpacking on the canonical
[GitHub archive URL](https://github.com/vpsfreecz/linux/archive/36e5266936bce294612791d92b1b0c56ea85a8fe.tar.gz)
after transient HTTP 429 responses. A concurrent direct fetch of the confirmed
codeload redirect exhausted retries with HTTP 429. Use the canonical URL and
the separately verified flat SHA-256
`sha256-e2kzGFV4guG7/1viL+xgmh6dpydgO0MnzAdlYcZQOeM=`.
`nix hash file --sri` independently returned that hash for the 247,014,455-byte
archive, and its Makefile reports 6.12.122.

The source is rooted on the current aitherdev Nix daemon store at
`/nix/store/k8drcr3rk1r7kwk1w1cmhlfj2id3wi50-36e5266936bce294612791d92b1b0c56ea85a8fe.tar.gz`.
The Git-ignored root
`gcroots/linux-source/linux-36e5266936bce294612791d92b1b0c56ea85a8fe.tar.gz`
was verified with `nix-store --query --roots`. Package O can reuse the archive
when it realizes the kernel package's own fixed-output source. Reassess the
temporary root after that source is independently protected for the product
checks.

## NFSv3 compatibility follow-up

The sections above record the first Linux candidate,
`36e5266936bce294612791d92b1b0c56ea85a8fe`, and the first OS candidate,
`e45fff3c7085e992a370f3afac89a5315f411485`. The two commits remain reachable
through session-local `first-reviewed-candidate` refs in their respective
repositories. Their original packet and product results remain attributed to
those exact heads. [First review packet](review-packet-first-candidate.md) ·
[Runtime failure and diagnostic](verification.md#candidate-diagnostic-confirms-the-retained-nlm-waiter)

The exact candidate trace confirmed that nfs2 unlocked the exported tmpfs
inode. The same nfs1 request then became a server write lock after that client
stopped. The CANCEL task ended with EIO and no matching server dispatch was
recorded in either intact trace window. The initiated grant callback tried
to resolve the stopped peer's lock service. The surviving client still
could not reacquire. The exact 6.12.121 staging case passed.

The revised range is
`d55bde4653692400e0cbb40c5400b295da34bf82..94dbb72c4b3a0c0dff5062e710206b688087d0ad`
and its tree is `55cbc2f6b84b872a82545a48f85d1d76489bddfe`. The original 50
replayed commits retain their exact SHAs and order. The 51st commit,
`94dbb72c4b3a0c0dff5062e710206b688087d0ad`, has the first candidate as its
direct parent. It changes only `fs/lockd/svclock.c` with eight insertions and
three deletions around `nlmsvc_lock`.

Both NLM decisions now use a single explicit `FOP_ASYNC_LOCK` value. Generic
POSIX files and custom handlers without the flag keep client polling.
A contended waiter still receives NLM blocked and a contended nonblocking
call receives denial. GFS2 and OCFS2 still set the flag explicitly. The
shared capability helper and the NFSDv4, lockd client and SunRPC shutdown
paths have identical blobs to the first candidate. Linux waiters can take
one polling interval to acquire an available lock. The lead accepted the
predecessor limitation for clients that rely exclusively on a callback.

Final range and delta `git diff --check`, conflict-marker check, exact
51-commit count, empty merge list, patch-order comparison, version checks,
and `scripts/checkpatch.pl` passed. The source change is a single new
vpsAdminOS-owned patch. It has no migration. The local message-only amend
of `3c17952c0093fc49a6c5016c4c4a5abeb99ed6b4` corrected the provenance
reference format and retained the same source tree. Only the final
repair commit was published.

The dated Linux topic advanced without force from the first candidate to
`94dbb72c4b3a0c0dff5062e710206b688087d0ad`. An SSH read of the exact ref
`refs/heads/2026-12-14-vpsadminos-kernel-update` at
`git@github.com:vpsfreecz/linux.git` returned the revised head. Product
builds and runtime acceptance for the repaired head follow independent
review.

Nix prefetched the revised canonical archive without unpacking. The archive
is 247,012,118 bytes and its independently verified flat SHA-256 is
`sha256-oeFLtGS3Ay70IpatDNymgS4g7tetk6X8oEgx8oW7EXo=`. Its Makefile reports
6.12.122 and the archived `fs/lockd/svclock.c` matches the committed Git blob.
[Revised archive](https://github.com/vpsfreecz/linux/archive/94dbb72c4b3a0c0dff5062e710206b688087d0ad.tar.gz)

The revised archive is protected in the aitherdev Nix daemon store as
`/nix/store/sbl9495aqikxk43x44mbzybvy718h0ad-94dbb72c4b3a0c0dff5062e710206b688087d0ad.tar.gz`.
The Git-ignored root
`gcroots/linux-source/linux-94dbb72c4b3a0c0dff5062e710206b688087d0ad.tar.gz`
was verified with `nix-store --query --roots`. It protects the archive for
the final OS source check and product verification. The first candidate
root also remains for the prior diagnostic and recovery evidence.

## GCC 16 plugin backport in Linux

Package K moved the previously qualified OS-layer GCC 16 fix into the Linux
source. The local dated topic is clean at
`94fd94e70368d92109f5191be0ca9c37cbf208fd`, tree
`fa2dab181a30c149c8f7a5961edaa55241e54a23`. Its only parent is the released
NLM fix `94dbb72c4b3a0c0dff5062e710206b688087d0ad`, tree
`55cbc2f6b84b872a82545a48f85d1d76489bddfe`. The complete range from peeled
6.12.122 `d55bde4653692400e0cbb40c5400b295da34bf82` has 52 commits and zero
merges. Its first 51 commits have the same object IDs and order as the released
range. `Makefile` still reports 6.12.122 and the NLM repair and all other source
paths retain their blobs and modes.

The backport preserves Kees Cook's original author and date, subject, body
and trailers from the local upstream object
`905c559e51497b8bfdbb68df8be56d2f70f0de8e`. It adds the full upstream reference,
a context note for 6.12's GCC >= 6 closing `#endif` and the downstream sign-off.
The upstream code changes and the committed OS patch have identical added and
removed lines. This generic compatibility backport changes only
`scripts/gcc-plugins/gcc-common.h` with three added lines and one removed line.
The mode is `100644` and the blob changes from
`70c67061cc448b2f0fbdfd7e2961839ae4ea51e0` to
`a2365b442487c40ea6dd3658d1cf65cfe454f59e`. The applied header matches the
zero-fuzz result of OS staging `038600925b8137e9d94cc870d6f173da6deabc05`'s
`os/packages/linux/kernel-specific/6.12.122/gcc-plugins-gcc16.patch`, blob
`d16c216e9bad91cfb24848a069c7b9c6cc2b15bc`. The changed C++ casts are in the
debug compatibility wrappers. The STACKLEAK passes, erasure, hardening and
configuration remain as in the OS patch-backed construction.
[Upstream commit](https://github.com/torvalds/linux/commit/905c559e51497b8bfdbb68df8be56d2f70f0de8e)

### Effective source equivalence

The rooted 94dbb72c canonical archive was rehashed to
`sha256-oeFLtGS3Ay70IpatDNymgS4g7tetk6X8oEgx8oW7EXo=`. A streaming archive
comparison matched all 86,747 Git paths, blob IDs and modes. In isolated
scratch, the three old archive inputs received the exact bridge, GCC and
seed patches in their old order. The three corresponding candidate Git blobs
received only the same bridge and seed patches in order. The patches target
disjoint files. The GCC hunk and seed patch applied with zero fuzz. The locked
bridge patch had the same known fuzz 2 and offset 14 in both paths.

| Effective path | Mode | Blob in both pipelines |
| --- | --- | --- |
| `net/bridge/br_private.h` | `100644` | `d9205cb9d82da3e2f267c6e2c5c418a1f83cebe9` |
| `scripts/gcc-plugins/gcc-common.h` | `100644` | `a2365b442487c40ea6dd3658d1cf65cfe454f59e` |
| `scripts/gen-randstruct-seed.sh` | `100755` | `7bb494dd2e18a077ab6c1938f0a1ef1c08d8f741` |

Bridge patch SHA-256 is
`53d467696157b4ca71535a3021d8b9d8db3fa765ea2f8db01fbf2e607e6032e5`
from locked native nixpkgs `ff8c1669a92f2e940794464130164ea73ed8c9a6`.
Seed patch SHA-256 is
`cc19d1c516342cd8728b98538819067a6cd0e5d20460a75b85f1e1727812cb03`
from the exact OS staging tree. After substituting those effective blobs,
the complete 86,747-entry manifests compare byte for byte, SHA-256
`10c2fca8255e7da039a0c2274e40c653833757deb9c7ed501e85ef4067bdf75a`.
The prior exact-OS evaluation establishes the shared patch ordering in both
kernel and configuration derivations. The OS successor will bind the actual
new archive and recheck both modes.
[Prior two-mode evaluation](artifacts/package-c1-gcc16-plugin/final-evaluation.json)

### Quick checks and publication boundary

Reads and Git operations used `GIT_NO_LAZY_FETCH=1` and
`GIT_NO_REPLACE_OBJECTS=1`. The registered Linux worktree has only sample
Git hooks and no configured hook override. The backport used normal commits
with the upstream author and downstream sign-off. An intermediate local
commit `3d59e4489394a41e8f127bc27eab3348baa70bc9` was amended only to format
its provenance reference for `checkpatch.pl`. The tree is identical. Whole
range and incremental `git diff --check`, conflict markers, file and mode
checks, and ancestry passed. Plain kernel 6.12 `checkpatch.pl` reports the
same six diagnostics for the exact upstream C++ template casts when run on
both source diffs. The final commit passes with zero errors and warnings
when only the confirmed `SPACING` and `COMPLEX_MACRO` false positives are
suppressed. The one source-only commit has no state or schema migration.
Earlier plugin compile/load evidence stays attributed to the equivalent patch
and OS head. This package ran no new compile or product check.
[Prior plugin evidence](artifacts/package-c1-gcc16-plugin/plugin-smoke-final.log)

The lead published the dated topic over SSH. A fresh exact-ref read before
prefetch returned the new candidate on `refs/heads/2026-12-14-vpsadminos-kernel-update`,
`94dbb72c4b3a0c0dff5062e710206b688087d0ad` on `refs/heads/vpsadminos-6.12.122`,
and no `refs/heads/vpsadminos-6.12.122-2`. The separately released archive
step used `nix store prefetch-file --json --option download-attempts 1` on
the canonical URL without unpacking. The first bounded attempt succeeded.
`nix hash file --sri` independently matched the flat hash
`sha256-u1n5xcc6x5IHmK2mqRtAPSVRdgVVSeX9NSUJExBm+r0=`. The store object is
a 247,018,581-byte regular file with mode `0444` at
`/nix/store/2yd4yr11jl591lhqphp8hjhnszqx5qxh-94fd94e70368d92109f5191be0ca9c37cbf208fd.tar.gz`.
`nix-store --query --roots` confirmed the session link
`gcroots/linux-source/linux-94fd94e70368d92109f5191be0ca9c37cbf208fd.tar.gz`.
[Candidate archive](https://github.com/vpsfreecz/linux/archive/94fd94e70368d92109f5191be0ca9c37cbf208fd.tar.gz)

A streaming comparison of the fetched archive matched the final Git commit's
86,747 paths, blobs and modes. The bridge and seed from the table above were
applied to the actual archived inputs. The result matched the complete old
archive-plus-patches manifest, including the three effective mode and blob
records above and manifest SHA-256
`10c2fca8255e7da039a0c2274e40c653833757deb9c7ed501e85ef4067bdf75a`.
The lead accepted this archive for the OS pin. Final Linux version publication
follows joint review and product verification.
[Archive evidence](artifacts/package-k-source-ownership/archive-tree.log)

### Consuming OS source pin

The local vpsAdminOS range is
`038600925b8137e9d94cc870d6f173da6deabc05..08a124559f26e27a22cf866db7f16e82f297bb9e`.
It consists of the original docs commit `da2d8055fd8520575a2e9d7a2ce19948cd24b33c`
and the atomic catalog and checker commit `08a124559f26e27a22cf866db7f16e82f297bb9e`.
The base, docs and final trees are `9f3dd5212948f1289b95c4dd9694f12f1983c59e`,
`e3dd48ac57c22353f83e06f7a6b5a69b3416f744` and
`4edcd1d19dfac44dc01e52ace096fc35e6eda5b3`. The one 6.12.122 build remains r1.
Its source pins the dated Linux candidate above. The version-owned package
patch and its marker were removed together. The catalog moved from `100644`
blob `06dc8a7176ce32f190fe3d46e326a54494b8b7fd` to `100644` blob
`a8622224088265e8568c01a8bdafc09eb3b2d7e8`.

The checker replaces the spent migration with that exact forward comparison.
It requires the original private patch and owner blobs and modes and their
absence from the successor. The retired patch is removed only from this
build's old protected paths. Other owners and surviving inputs retain normal
immutability checks. The user confirmed that the exact replaced build was
unused. No persisted-state or schema migration is required under that premise.

The source-only package realization with all builders disabled returned the
same rooted flat archive at the same URL with the same byte hash. The fixed
output derivation is
`/nix/store/hq04cz238122dccwggm5kl3dgvnr76ar-94fd94e70368d92109f5191be0ca9c37cbf208fd.tar.gz.drv`.
The root lock and native v2 pin still select
`ff8c1669a92f2e940794464130164ea73ed8c9a6`, tree
`/nix/store/plv709pf2qpqbqbzs22ymisasyxryy4k-source`. Rehashing the actual tree
returned `sha256-8pBgmprtVWV3hA7J31K7NwHl9W8G9B27mjrBEAHa/yM=`. The independent
fresh unpack attempt hit its transfer limit. Expected-hash prefetch through the
canonical URL resolved the already present exact tree.
[Package archive derivation](artifacts/package-o-source-ownership/os-source-derivation.json)

Normal Overcommit hooks, staged and committed comparisons against staging and
the docs parent, whitespace, the 12 checker tests, the 35 offline retention
tests, the selected kernel build plan and the ZFS package parity sentinel
passed. The actual retained private package inventory loses only 6.12.122's
owner. The known aggregate negative Nix fixture remains outside the focused
checks. Product verification remains separate from the source ownership proof.
[OS commit hooks](artifacts/package-o-source-ownership/os-commit.log)

Exact-head metadata matched the stable default, version-only selection and
explicit r1, with r2 rejected. Ordinary CI retained the corrected built-in
kernel and both per-version outputs retained their expected alias and cache
roles. The unstable selection and retained build definitions match staging.
Both modes preserve the nonblank configuration requests, GCC 16.2.0, binutils
2.46 and paired ZFS. The plain kernel, both final kernels and their config
derivations apply bridge then seed. The former private patch is absent from
those inputs and cache links. The JSON includes the exact config, dev, module,
provider and toplevel paths. Its SHA-256 is
`a517b0d2b3e9ec942185541abe4a17de12d122ce4d280fd9dff648a3e2488d26`.
The new source path changes derivation identities. Generated and installed
configurations, ABI and signed/guest runtime evidence are pending.
[Exact OS evaluation](artifacts/package-o-source-ownership/final-evaluation.json)

### OS refresh onto the staging lock update

Staging advanced from `038600925b8137e9d94cc870d6f173da6deabc05` to its direct
child `a3ddc6dd5cbebc868c5b5947a42d3067076c3a8c`. The sole baseline change
updates the system, container-stable and unstable nixpkgs inputs in
`flake.lock`. The refreshed candidate carries that exact lock blob
`9a03eddb31b00f5f88cd9869513d4bf24e8c6276`.

| Revision | Commit | Tree |
| --- | --- | --- |
| Prior staging | `038600925b8137e9d94cc870d6f173da6deabc05` | `9f3dd5212948f1289b95c4dd9694f12f1983c59e` |
| Prior docs | `8e348bccb4434db18d7b4f0dd063c754d0f63e59` | `e1fe59e9df0fd762d6396b285515048d9e5b674b` |
| Prior published O | `3ed15b672bd273de48bbf290c18cb7a09f334af7` | `444098f9ee088ade1be4d477ddbd8a4e6f1d9c1a` |
| Refreshed staging | `a3ddc6dd5cbebc868c5b5947a42d3067076c3a8c` | `c2a79a63841db37913f6f003b0d3e2af62055c17` |
| Refreshed docs | `8e8664f84a225901fed2570720fa068d9670b4ee` | `e8c5eb75b24215ebf8d466a6c40c3f9484028cae` |
| Refreshed O | `076f9fd81b54a5b5c9106c84ac09d8ee8f36d4ae` | `aeb985873e0716aaa88c303ac9ec21861ae46166` |

The docs patch, author metadata and message were replayed unchanged. The two
candidate tips differ only in the inherited lock, 6.12.122 catalog, checker
and checker fixture. The refreshed feature diff keeps the same two private
patch-file deletions. The registered refresh branch is clean and its history
is two commits without merges. The original local and remote topic and its
verification evidence are preserved at `3ed15b67`.
[Range comparison](artifacts/package-o-lock-refresh/range-diff.txt)

The catalog's `100644` blob `fa137250d3ecb18ccb84669f8399dce478623977` keeps
sole r1 and selects the root system edge `root.inputs.nixpkgs → nixpkgs_2`.
It pins `58ac2f0e900fb9d4929b18f4e4c5864aeabeb978` with unpacked SRI
`sha256-cYyke1a3amlesLdu33moyhg7741pkxk5mSHfta6kYyo=`. Fresh canonical unpacked
prefetch and an independent hash of the resolved flake input tree
`/nix/store/pq1cfy9q5cwsa1k02jmvab13cqsv8pr1-source` returned that same SRI.
The Linux `fetchurl` source-only check with all builders disabled returned
the previously rooted archive and matched its URL and flat byte hash.
[Root Nixpkgs prefetch](artifacts/package-o-lock-refresh/nixpkgs-prefetch.json)

The checker permits only the exact staging `06dc8a71` catalog and old evaluated
native pair to transition to `fa137250` and the refreshed evaluated pair. It
keeps the original source, deletion, mode and normalized-field constraints and
the narrow exception for the removed patch in that build's path set. Fixtures
reject the obsolete destination, obsolete-to-new and reverse transitions and
wrong, mixed or unchanged evaluated native pairs under the exact catalog blobs.
Stage and committed comparisons passed against fresh staging and the docs
parent. Normal hooks passed on both commits. All 12 checker and 35 offline
retention tests passed. The retained private owner inventory loses only the
retired package patch's owner. The 23 local documentation links and anchors
and the affected lock lookup and source examples passed. The temporarily
missing hook-shell inputs were restored from the configured cache and the
bounded plan realized only the small shell environment.

Exact-head evaluation passed for both ZFS modes, ordinary CI, version-only
and explicit r1 selections, r2 rejection, retained build inventory and CI
input roles. Both modes select the refreshed Nixpkgs source. Their effective
GCC 16.2.0, binutils 2.46, kernel, config, module and ZFS derivations match the
prior topic. The configuration requests match staging after removing blank
lines. The plain, final and configuration paths apply the bridge and seed
patches, and the CI roles contain no reference to the retired private patch.
The focused kernel plan evaluated and the ZFS parity sentinel passed.

| Evaluated CI output | Store path |
| --- | --- |
| Built-in ZFS | `/nix/store/hmz10hr408cs7mzdb6x4qpjis02knk9d-vpsadminos-system-vpsadminos-26.11.git.076f9fd` |
| External ZFS | `/nix/store/z0sx8r4gc1h1fslp6irrwk7nck7c1jmc-vpsadminos-system-vpsadminos-26.11.git.076f9fd` |
| Ordinary | `/nix/store/ii6q8yifb8rww7z0py8z1rpcfgzhy7jp-vpsadminos-system-vpsadminos-26.11.git.076f9fd` |

The exact evaluation receipt SHA-256 is
`1b13601ae8a7c4922d5a4945e6c6f755884c5c5cbfb7b209f6683f1396d56d95`.
The prior review, signed outputs and runtime receipts remain bound to
`3ed15b67`. Package V owns refreshed product comparisons.
[Exact refresh evaluation](artifacts/package-o-lock-refresh/final-evaluation.json)

[Development session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-14-vpsadminos-kernel-update/)

[Development session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-14-vpsadminos-kernel-update/)
