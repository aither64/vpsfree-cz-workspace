---
lifecycle: active
---

# 2026-12-05-update-vpsfree-ipv6-config

## Status

- Phase: design/inventory. Session identity verified against thread binding and
  both environment markers.
- User owns deployment and later removal of the old host IPv6. No integration
  approval has been given.

## Phases

- [ ] Implementation
- [ ] Local quick checks
- [ ] Independent final review
- [ ] Feature branch publication / handoff
- [ ] Deployment and live usability checks (user)
- [ ] Integration (requires explicit approval)

## Packages

| Deliverable | Owner | Acceptance | Status |
| --- | --- | --- | --- |
| IPv6 reference inventory and sufficient brief | architect0 | Exact scope, transition invariants, focused checks | Assigned |
| Configuration change, checks, commit and evidence | implementer0 | Accepted brief, no unintended address removal | Pending design |
| Independent final review | reviewer0 | Complete committed range, history and migration conclusions | Pending quick checks |

## Next actions

- Commit initial tracking and prepare the isolated configuration worktree.
- Accept architect brief and assign the single implementation package.

## Documentation

## Repositories

- Intended: `repos/vpsfree-cz-configuration.git` and
  `worktrees/2026-12-05-update-vpsfree-ipv6-config/vpsfree-cz-configuration`.

## Commands run

- `dev-session current`: verified exact bound slug.
- `dev-session team list ... --as-is`: Full team; architect0 and implementer0
  have workspace_write, reviewer0 is independent/read_only; saved settings kept.

## Results

- Team dispatch initially refused during a provider transition. Read-only status
  confirmed it became applied; unchanged UUID retry dispatched architect0.
- Shared workspace has unrelated edits; preserve them and stage only owned paths.

## Open questions

## Cleanup
