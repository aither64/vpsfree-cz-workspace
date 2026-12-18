# Forced stop and terminal NFS cancellation

The lead owns design and execution. This standalone session has no retained team. Scope is the vpsadminos daemon and its existing specs and operator references.

## Contract

- Keep the payload freeze request before cancellation. In the bounded cancellation worker, look for a retained network namespace whose owning user namespace matches the pinned container run exactly. Use a private sysfs mount and the existing retry deadline. Only a completed shutdown_tree write authorizes skipping both host-wide process discovery and the freezer wait. The kernel prevents later client admission across the owner and descendants. Keep the LXC monitor runnable and call LXC stop synchronously after cancellation.
- Without proof of tree coverage, retain discovery and per-namespace or filesystem controls, the complete freeze and a second pass. Never infer coverage from a positive count or a failed write. Keep the recovery path that enumerates processes behind a complete freeze. Keep graceful shutdown, monitor cancellation, cancellation deadlines and oomd run guards intact.
- Keep error handling small. Report incomplete forced termination clearly when cancellation may persist. Never treat a failed stop as a completed exit. Keep thaw and cleanup ordering, avoid automatic retries or new lifecycle state. A fresh run restores NFS. Interrupted writes still need checking.
- No kernel, CLI, persisted format or deployment changes. Userspace can roll out independently and revert to previous ordering with the old daemon. No integration or production mutation requested.

## Acceptance

Cover proof crossing the worker pipe, exact ownership, scan avoidance, missing controls and errors, legacy order, frozen wait failure, direct kill and graceful fallback, failed native stop and a sibling client. Run focused and full osctld specs and hooks, then independent whole-branch review. Exercise the existing NFS cancellation VM suite if the pinned build is available. Preserve warnings on write loss and document what operators should check if termination fails.

## Legacy compatibility check

The lead owns this bounded follow-up. The 6.12.113 catalogue kernel has per-filesystem shutdown and neither namespace control. Its existing registration owns this test until the kernel retires. Use cgroup v1 to complement the stable VM's default v2. Check the boot source, both missing controls and the mounted filesystem's initial state. Hold the NFS mount from a private host mount namespace during a real osctl forced stop to check the same filesystem's shutdown flag afterwards, then remount after start and verify actual I/O. Use a single NFSv3 client and a reachable export to discriminate cancellation from kill alone without deliberately blocking legacy I/O. The stable VM covers outage and sibling isolation. Keep the separate namespace-only and freeze ordering cases in Ruby. No production hooks or configuration, no migrations. Removing the test and registration reverses this addition.

Verify parsing, formatting, Ruby and shell syntax and hooks, review the complete change and run the focused VM before publishing for branch CI. New standalone parent uses default scheduling cost 10 without data. Prior full stable parent is unchanged, cost 50 based on the 3935-second attempt.

## Freezer timeout regression

Also cover the user-requested failure boundary in the stable suite. Start a task in the payload which can be killed but cannot enter the cgroup v2 freezer while waiting for a test-only seccomp notification reply. Verify the incomplete freeze in the guest. Keep the NFS export mounted through the real forced stop. Check that the old run received tree cancellation, disappeared and was replaced by a run with working I/O. Bound the fixture lifetime independently of the daemon, keep production code unchanged and use the existing selector to run a negative control against the old stop ordering. This reproduces the freezer condition, without assuming the original task was waiting on seccomp.
