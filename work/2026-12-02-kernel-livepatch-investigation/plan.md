# 2026-12-02-kernel-livepatch-investigation

## Goal

I'd like to be able to livepatch node5.brq and node25.prg, even though they suffered a kernel null pointer. see logs on log.int machine, it happened within the last month. it's the problem that 6.12.113.1 solves, but we won't be able to deploy that because of stuck processes:

```
[root@node5.brq.vpsfree.cz]
 ~ # cat /proc/1609635/task/*/stack
[<0>] kernfs_drain+0xd9/0x170
[<0>] __kernfs_remove.part.0+0xc6/0x200
[<0>] kernfs_remove+0x48/0x70
[<0>] __kobject_del+0x33/0xe0
[<0>] kobject_del+0x13/0x30
[<0>] nfs_free_server+0xb1/0xc0
[<0>] deactivate_locked_super+0x3e/0xe0
[<0>] cleanup_mnt+0xb9/0x150
[<0>] task_work_run+0x62/0xa0
[<0>] do_exit+0x32d/0xa80
[<0>] do_group_exit+0x2d/0xb0
[<0>] get_signal+0x8ac/0x8d0
[<0>] arch_do_signal_or_restart+0x40/0x260
[<0>] syscall_exit_to_user_mode+0xd5/0x140
[<0>] do_syscall_64+0xbb/0x1f0
[<0>] entry_SYSCALL_64_after_hwframe+0x77/0x7f
```

```
[root@node25.prg.vpsfree.cz]
 ~ # cat /proc/2055110/stack
[<0>] kernfs_drain+0xd9/0x170
[<0>] __kernfs_remove.part.0+0xc6/0x200
[<0>] kernfs_remove+0x48/0x70
[<0>] __kobject_del+0x33/0xe0
[<0>] kobject_del+0x13/0x30
[<0>] nfs_free_server+0xb1/0xc0
[<0>] deactivate_locked_super+0x3e/0xe0
[<0>] nfs4_delegreturn_release+0x60/0xa0 [nfsv4]
[<0>] rpc_free_task+0x3f/0x70
[<0>] __rpc_execute+0x483/0x4a0
[<0>] rpc_async_schedule+0x33/0x50
[<0>] process_one_work+0x18a/0x360
[<0>] worker_thread+0x15e/0x2f0
[<0>] kthread+0xe4/0x110
[<0>] ret_from_fork+0x38/0x50
[<0>] ret_from_fork_asm+0x1a/0x30
```

we could skip the .1 livepatch module and apply the others if possible. the nfs issue will remain unsolved, but there's nothing to be done about that. please investigate and suggest a solution. change your team members to use the daybreak blue model.

## Affected repositories

- vpsAdminOS and Linux: read-only livepatch catalog, loader and transition analysis.
- vpsFree.cz configuration: read-only host/log access and deployed input evidence.
- No application edits, builds, production changes, merges or deployment are authorized by this investigation request.

## Approach

Identify both NFS crashes on log.int during November–December 2026 and inspect the two nodes read-only. Compare the exact 6.12.113.1 fix and later livepatches, their build dependencies and activation order. Determine whether omitting the NFS patch permits the remaining fixes to converge without touching stuck tasks. Provide a concrete recommendation and state verification limits.

## Decisions

- User explicitly requested changing the existing team members to Daybreak Blue. Preserve member effort, access and instructions.
- Architect owns technical synthesis; implementer0 owns crash/runtime evidence; implementer1 owns livepatch-series and loader analysis. Other implementers remain unassigned unless evidence creates a separate necessary package.
- Do not force livepatch transitions, kill tasks, unload modules or repair kernel state during investigation.
- Current published modules require an unbroken standard lineage. Recommended engineering direction is a separately identified native-rooted selective sequence carrying .2–.5 payloads, with explicit omission of the NFS fix and preservation of staged TCP boundaries. No implementation or production activation is part of this request.

## Compatibility and deployment

Account for exact running kernel/build identity, already applied patches, cumulative versus independent patches, changed functions on stuck task stacks and future update/rollback behavior. Deployment requires separate direction after the recommendation.

## Documentation

Readers: the operator deciding how to patch these two affected nodes. Findings and proposed procedure belong in this session's design/evidence records. No reusable project documentation changes are planned.

## Testing plan

Bounded read-only production and source checks only. No kernel compilation or activation. Accept when crash identity, candidate module coverage/independence and transition constraints are supported by exact evidence; clearly identify any remaining activation test.
