---
lifecycle: active
---

# osctl ct top: daemon restart survival

## Current status

Phase: implementation preparation, authorized by user on 2026-12-30 10:40:39Z ("ok, acceptable. proceed with implementation"). No merge/deploy approval.
Next: initial tracking commit, release approved brief, freshly fetch/register isolated vpsadminos worktree; implementer0 executes complete package. Architect0 handles baseline design delta and clarification. No application changes or checks performed yet.

## Package table

| Deliverable | Owner | Acceptance / dependencies | Status | Evidence / next |
| --- | --- | --- | --- | --- |
| Investigation and corrected UI proposal | architect0 | Safe offline roster, initialized/active-pool gate, races, compatibility, all loads visible | Accepted | [design.md](design.md); source samples confirmed |
| Approved sufficient implementation brief | architect0 | User approval, unchanged invariants, fresh-baseline confirmation | Assigned | Release implementation brief and bounded delta |
| Complete source/spec/docs/check/commit/evidence package | implementer0 | Initial tracking commit + released brief + fresh base; retain JSON behavior/loadavg, safe reconnect | Assigned; capacity confirmed | Read guidance now, worktree setup after lead release |
| Independent final review | reviewer0 | All intended commits + quick checks + full history/migrations packet | Not assigned yet | Mandatory final review before long integration |

## Phase checklist

- [x] Investigation and suggested design
- [ ] Implementation
- [ ] Quick checks and mandatory hooks
- [ ] Independent final review
- [ ] Long integration/PTY usability and JSON regression checks
- [ ] Feature publication and exact-head readiness
- [ ] Integration/deployment (not authorized)

## Findings and accepted constraints

Initial source basis: canonical local `origin/staging` f5686f310b1f58af0f0ca6e2d9377489cd35fd25, identified by local origin/HEAD, not deployed-version proof.
- Event coverage becomes unavailable and cannot recover; two failed inventory reads project an empty CT row set.
- `self_status.initialized` means startup auto-import ended or was skipped, not universal import success.
- Client-only TUI recovery; separate connection generation and proven local sampling, conservative unknowns and fresh rate baselines. Preserve JSON fail-closed behavior.
- Require initialized plus relevant active stable pool before pruning managed absences; retain unresolved pools across subsequent sweeps. Subscribe before fresh inventories and converge through invalidation/rereads, not blind event replay.
- User explicitly requires all node loads remain visible/updating. Compact status uses spare title cells or existing blank row between Containers summary and headings, no replacement of metrics.
- No daemon protocol change, persisted state or migrations planned. No default branch integration/deployment approval.

## Identity and evidence

- `dev-session current` and compact same-session roster verified exact trusted session binding; design/implementation owners workspace_write verified.
- Initial design accepted after reading design.md and targeted canonical source: `osctld/lib/osctld/daemon.rb:154-180`, `commands/self/status.rb:5-13`, `osctl/lib/osctl/cli/top/partial_model.rb:595-615`. Corrected UI inspected at `top/tui/main.rb:435-465,636-651,1124-1143`.
- Git exists in `/home/aither/.nix-profile/bin`; append profile bin to tool shell PATH. Installed skills behind symlinks read through shell.
- Shared workspace is master with unrelated dirty paths and no staged paths at preflight. Fresh fetch found 151 local-only / 38 remote-only commits. Under the workspace administrative-recovery rule, preserve this pre-existing divergence rather than rebasing/resetting other sessions: create only a local session-record checkpoint under tracking lock, no shared-master push. This is a bounded departure from ordinary pre-commit reconciliation, not approval to integrate unrelated history. Stage only owned records; normal isolated feature work follows.
- Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-30-ct-top-reconnect/

## Repositories / checks

vpsadminos worktree/branch/base pending fresh registration; design source reference above is not a new branch base claim. Quick/integration checks not run. No services or runtime operations started.

## Documentation

[plan.md](plan.md) and [design.md](design.md) contain scope/brief. Implementer owns necessary existing CLI user-guide/man update; lead performs main-agent user-facing prose pass before commit. No product documentation changed yet.

## Blockers / risks / next

No blocker. Main risks: incomplete imports must not erase retained rows; event/snapshot races and runtime identity changes must not publish stale rates or actions. Initial tracking/brief release gates are pending ready work, not blockers. Future independent review and long checks remain mandatory before readiness.
