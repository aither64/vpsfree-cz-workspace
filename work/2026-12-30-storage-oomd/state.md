---
lifecycle: active
---

# Storage node monitoring

Standalone lead, working on a bounded single-site setting. See [plan](plan.md).
The user requested storage oomd off, independent watchdog retained.

- [x] Confirm roles, service defaults and observed behavior
- [ ] Apply and evaluate the change
- [ ] Commit and obtain independent review
- [ ] Build, publish and check final branch
- [ ] Integration only if explicitly directed

The registered branch and worktree are 2026-12-30-storage-oomd in
worktrees/2026-12-30-storage-oomd/vpsfree-cz-configuration from
3983f6b874497642a85d29ecb20acfd844b5bd7c. The root checkout has unrelated
edits and divergent master history. Keep coordination local without
rewriting it. No current bound session, retained roster or Tasks tool.
dev-session start refused the missing portal preparation identity.
Administrative recovery used a separate unused slug. dev-session worktree
add created the expected branch, checkout and manifest despite a
post-checkout Overcommit error before installing local gems. Use the
repository Nix environment and verify the installed hooks before commit.

Central logs after the deployment showed 123 complete host samples with
zero guests, captures and actions. 622 successful probes remained below
0.5 ms. Routine monitoring output is independent of capture activity.
Checked configuration README and AGENTS, vpsAdminOS docs/os/oomd.md
and docs/os/rtnl-watchdog.md and the osctl-oomd module.
