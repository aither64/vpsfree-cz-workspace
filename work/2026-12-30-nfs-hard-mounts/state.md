---
lifecycle: active
---

# NFS hard mounts

- [x] Inventory, scope, worktree registration and initial design
- [ ] Native 6.12.123, packaging and NFS tests
- [ ] Code-only policy livepatches and 6.12.113 cancellation
- [ ] Local verification, independent review and long checks
- [ ] Publication, integration and rollout decisions

Lead owns the work. Branch 2026-12-30-nfs-hard-mounts in worktrees/2026-12-30-nfs-hard-mounts/{linux,vpsadminos}. Bases 22b531a15b21fb6631fecb059e1684163570d626 and cf0d9de03569c7c19d45c17d8ec2f3f64ed02d5d. See [design](design.md) and [plan](plan.md).

No existing session binding. Both CLI entry points rejected normal creation while validating unrelated portal preparations. Verified the new name was unused and created these records through dev-session worktree add, without altering others' preparations. No lead thread roster, session_tasks or monitor_operation tool here. Use local records, direct lead work and the installed review and utility catalog. Initial OS checkout registered but its post-checkout hook requested trust verification. Shared master has unrelated edits and diverges from freshly fetched origin/master (141/38). Preserve both histories and commit only owned tracking locally under the tracking lock. No workspace integration or push.

Next, verify checkout and hooks, produce the minimal Linux change and its canonical payload. No nodes report the current stable release in Prometheus. Check rollback and configuration scope before delivery. No approval for cache write, integration or deployment.
