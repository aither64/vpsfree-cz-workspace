---
lifecycle: active
---

# 2026-12-19-vpsadmin-snapshot-destroy-queue

## Status

- [x] Intake and bounded discovery assignments sent to the selected Full team.
- [x] Architect-owned design and verification brief accepted; four edit packages released.
- [ ] Implementation and regression tests committed.
- [ ] Quick checks passed; exact branch reviewed independently.
- [ ] Applicable integration checks and branch publication.
- Not authorized: default-branch merge, deployment, production changes or live queue actions.

## Next actions

Coordinate focused checks and serialized project commits in D → A → B → C
order. The native `#team` is available; the legacy team-list wrapper returns
HTTP 409.
Managed worktree admission was unavailable; the exact worktree was created
with local Git under the prescribed path and recorded in the portal manifest.
Implementer3 owns preparing the declared Overcommit signature; the lead will
edit the draft operator docs before the D commit.

| Package | Owner | Status |
| --- | --- | --- |
| Design and verification brief | architect0 | Accepted |
| A: Runtime destroy routing and queue specs | implementer0 | Released |
| B: Separate worker candidate windows and SQL specs | implementer1 | Released |
| C: MariaDB-backed scheduler and reservation regression | implementer2 | Released |
| D: Queue defaults, config specs, documentation and hook preparation | implementer3 | Released |

## Documentation

- [Design and verification brief](design.md).

## Repositories

- vpsAdmin: `worktrees/2026-12-19-vpsadmin-snapshot-destroy-queue/vpsadmin`,
  branch `2026-12-19-vpsadmin-snapshot-destroy-queue`, base
  `13a56ac5269139bdf66dce406d48d9e23a5d5b02` (local checkout ready;
  repository entry recorded in `portal.yml`).

## Commands run

- `dev-session current`; native team room checked against the selected roster.
- Fetched workspace and vpsAdmin `master` over SSH; the workspace tracking
  branch contains its remote base.

## Results

## Open questions

## Cleanup
