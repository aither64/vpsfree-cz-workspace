---
lifecycle: active
---

# NFS hard mounts — managed Snajpagent team

Phase: source implementation and .113 feasibility. The live team has an architect, six workspace-write implementers, an independent reviewer and an observer. The original session is read-only reference. [Plan](plan.md) · [Design](design.md) · [Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-30-nfs-hard-mounts-team/)

- [x] Verify managed session, team, Tasks and handed-off local refs; assign independent packages.
- [x] Register distinct Linux and vpsAdminOS worktrees and release the settled, disjoint briefs.
- [ ] Implement and quick-check stable packaging, the two additive policy releases and test/documentation changes.
- [ ] Resolve .113 cancellation-first feasibility without delaying other targets.
- [ ] Review exact committed heads independently, then run long checks and record qualification gaps.
- [ ] Exact-source publication as permitted; seek separate cache approval before OS CI can run.

| Package | Owner | Current status |
| --- | --- | --- |
| Technical design and release briefs | architect0 | A–E released; F remains under investigation |
| .123 stable build 1, exact checker and archive proof | implementer0 | Source edits released; fresh unused-build/rollback evidence required |
| .120.3 and retained .120 consumers | implementer1 | Source edits released; emitted closure still to prove |
| .122.2 and emitted module evidence | implementer2 | Source edits released; emitted closure still to prove |
| .113 cancellation-first, existing clients and reversal | implementer3 | Feasibility only; no source release or policy switch |
| NFS outage/integrity and terminal cancellation tests | implementer4 | Source edits released; legacy .113 untouched |
| Activation/reversal tests and operator/docs | implementer5 | Source edits released, including separately bound target selectors |

## Repositories

Registered against canonical `repos/{linux,vpsadminos}.git`, branch/group `2026-12-30-nfs-hard-mounts-team`. Linux fast-forwarded locally from `22b531a15b21fb6631fecb059e1684163570d626` to the unchanged direct child `9247251ccab9bf29ca3811515c5e2ea2ec2fba2e` (tree `cac98d1f180265031f67606c5df9fec936f71fd5`, only five deletions from `fs/nfs/fs_context.c`); exact comparison captured. The published `vpsadminos-6.12.123` remains at `3a5b415a9f267ea289cb5b208c2f5ffe9f1ec1df`; `-2` was unoccupied on lookup and must be rechecked before publication. OS stays based on requested `cf0d9de03569c7c19d45c17d8ec2f3f64ed02d5d`. Fetched `origin/staging` is one flake-lock update newer at `f5686f310b1f58af0f0ca6e2d9377489cd35fd25`; no retained .123 catalog, recipe, pinned toolchain or ZFS files changed in that diff. Evaluate the final compatibility implications without silently moving the base.

Shared workspace `master` is already diverged and dirty; the initial path-only tracking commit is `0bc13a9a1`. Preserve local and upstream histories, index and unrelated edits. No project push, cache write, deployment, production activation or OS CI. Next: accept owners' source/check reports and serialize the OS index and commit windows. Defer long tests to committed, quick-checked, independently reviewed heads.
