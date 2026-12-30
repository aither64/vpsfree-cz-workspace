---
lifecycle: active
---

# NFS hard mounts — managed Snajpagent team

Phase: design and worktree setup. The live team has an architect, six workspace-write implementers, an independent reviewer and an observer. The original session is read-only reference. [Plan](plan.md) · [Design](design.md) · [Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-30-nfs-hard-mounts-team/)

- [x] Verify managed session, team, Tasks and handed-off local refs; assign independent packages.
- [ ] Register distinct Linux and vpsAdminOS worktrees and release settled briefs.
- [ ] Implement and quick-check stable packaging, the two additive policy releases and test/documentation changes.
- [ ] Resolve .113 cancellation-first feasibility without delaying other targets.
- [ ] Review exact committed heads independently, then run long checks and record qualification gaps.
- [ ] Exact-source publication as permitted; seek separate cache approval before OS CI can run.

| Package | Owner | Current status |
| --- | --- | --- |
| Technical design and release briefs | architect0 | In progress |
| .123 stable build 1, exact checker and archive proof | implementer0 | Initial audit; worktree setup |
| .120.3 and retained .120 consumers | implementer1 | Initial audit |
| .122.2 and emitted module evidence | implementer2 | Initial audit |
| .113 cancellation-first, existing clients and reversal | implementer3 | Feasibility investigation |
| NFS outage/integrity and terminal cancellation tests | implementer4 | Fixture inventory |
| Activation/reversal tests and operator/docs | implementer5 | Fixture and documentation inventory |

## Repositories

Use canonical `repos/{linux,vpsadminos}.git` and new branch/group `2026-12-30-nfs-hard-mounts-team`. Linux base `22b531a15b21fb6631fecb059e1684163570d626`; handed-off commit `9247251ccab9bf29ca3811515c5e2ea2ec2fba2e` has that exact sole parent. OS base `cf0d9de03569c7c19d45c17d8ec2f3f64ed02d5d` matches the local `origin/staging` snapshot. Remote `staging` advertised `f5686f310b1f58af0f0ca6e2d9377489cd35fd25` at intake: retain the user-selected start and assess upstream before final delivery. No project edits or publication yet.

Shared workspace `master` is already diverged and dirty; preserve local and upstream histories, index and unrelated edits. Next: path-only local tracking commit under the workspace lock; register both explicit base worktrees. No merge, cache write, deployment, production activation or OS CI.
