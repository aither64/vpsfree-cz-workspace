---
lifecycle: active
---

# NFS hard mounts

The user directed transfer to a managed Snajpagent full team with six implementers. The target is [2026-12-30-nfs-hard-mounts-team](../2026-12-30-nfs-hard-mounts-team/state.md). This original initiative is an ordinary read-only reference after handoff. No competing implementation or CI. The team should use its own worktrees and fast-forward its Linux branch to the existing commit after registering the original base.

- [x] Inventory, scope, worktree registration and initial design
- [x] Local Linux 6.12.123 source change and tree verification
- [ ] Stable packaging and NFS tests
- [ ] Code-only policy livepatches and 6.12.113 cancellation
- [ ] Local verification, independent review and long checks
- [ ] Publication, integration and rollout decisions

Original checkout details follow. Branch 2026-12-30-nfs-hard-mounts in worktrees/2026-12-30-nfs-hard-mounts/{linux,vpsadminos}. Bases 22b531a15b21fb6631fecb059e1684163570d626 and cf0d9de03569c7c19d45c17d8ec2f3f64ed02d5d. See [design](design.md) and [plan](plan.md).

No existing session binding. Both CLI entry points rejected normal creation while validating unrelated portal preparations. Verified the new name was unused and created these records through dev-session worktree add, without altering others' preparations. No lead thread roster, session_tasks or monitor_operation tool here. Use local records, direct lead work and the installed review and utility catalog. Initial OS checkout registered but its post-checkout hook requested trust verification. Shared master has unrelated edits and diverges from freshly fetched origin/master (141/38). Preserve both histories and commit only owned tracking locally under the tracking lock. No workspace integration or push.

## Handoff evidence

Linux 9247251ccab9bf29ca3811515c5e2ea2ec2fba2e removes only the five forced-soft lines. The diff and kernel checkpatch passed. The original source has a backup ref. The canonical format-patch payload is nfs-honor-retry-policy.patch here. The isolated file:// bare depth-one backup.git passed fsck. Fetchgit from the pinned nixpkgs using its Git 2.56.1 produced sha256-alQnkq7dSzbvB74yn+RQFmZNn24LcmtBE3SYO2lMZyk= with Git tree cac98d1f180265031f67606c5df9fec936f71fd5, verified by read-tree, refresh and diff. The seed moved outside shared tracking to ~/.local/state/dev-workspaces/administrative-recovery/2026-12-30-nfs-hard-mounts/seed/source to avoid nested Git ignore exceptions. Recheck before importing. No archive, cache copy, builds, review or publication. OS clean at its base. Nix dev shell and hook trust prepared for that checkout.

The .120, .122 and .123 fs/nfs/fs_context.c blobs match. Expect nfs_get_tree in vmlinux. Verify in built artifacts. For .113 compare the NFS subset of 97f9df195^:os/livepatches/bp-6.12.95-production.patch, 3ff3dee5b and the current native 59b2921f2afb0cf3bfce26ece41d0a738d98c5c8. Check both .113.1 variants, NLM and the limits in os/livepatches/lib.nix and os/packages/livepatch-module/inspect.py. Historical outage tests in c55a08cd6 and 97f9df195^ can inform coverage. Update the stable test and runner assertions about forced soft. Product documentation belongs with the team's implementation. See vpsadminos docs/os/kernel-updates.md, docs/os/binary-cache.md and docs/os/livepatches/process.md.

The initial aggregate inventory showed ten .113.8, one .120.2, one .122.1 and one excluded .48.1. No .123 then. Labels alone do not prove stack identity. No approval for cache write, integration or deployment.

## Transfer confirmed

The authenticated portal accepted the request and reached ready on the first attempt. The installed CLI lacked a managed Snajpagent start option. Verified the exact brief in the saved creation request, lead activity, and the live roster of six workspace-write implementers, one architect, a reviewer and an observer. The [team session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-30-nfs-hard-mounts-team/) owns all further implementation, tests, review and reporting. Leave this reference and the original branches intact.
