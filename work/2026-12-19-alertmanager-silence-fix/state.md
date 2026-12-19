---
lifecycle: active
---

# Alertmanager shutdown silences

## Current status

- [x] Scope: the reported HTTP 401 on both Alertmanager peers during the node1.stg shutdown hook.
- [ ] Investigation and design: assigned to architect0 in the native Team room.
- [ ] Implementation and quick checks: implementer0 available; awaiting the accepted design and isolated configuration worktree.
- [ ] Independent review and representative configuration build.
- [ ] Integration and staging rollout are not part of local verification; none performed.

Repository: `vpsfree-cz-configuration`. Remote default inspected at `24d5ab39dad1cfc6e078285010e3bc639f3e7d93` after fetch. The installed legacy team-list endpoint returns HTTP 409 for this native session; team routing uses the live session-owned IRC room and preserved roles.
