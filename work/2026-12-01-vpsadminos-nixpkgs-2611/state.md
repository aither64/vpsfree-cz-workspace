---
lifecycle: active
---

# vpsAdminOS nixpkgs 26.11 port

## Current status

Investigation/design phase. Verified session identity matches both thread binding
and environment: `2026-12-01-vpsadminos-nixpkgs-2611`, workspace
`/home/aither/workspace/ai/vpsfree.cz`. Source session is read-only reference.
Initial substantive tracking is being committed before project-code commits or
external mutations. No merge, production deployment or lifecycle approval.

## Phases

- [ ] Prior-work assessment and sufficient design/verification brief
- [ ] Implementation in this session's own worktrees
- [ ] Quick checks and committed final deliverable
- [ ] Independent final review, history and migration conclusions
- [ ] Longer integration checks and CI
- [ ] Deployment/usability assessment where applicable
- [ ] Ready for integration; explicit merge approval and remote integration

## Packages

| Package / deliverable | Owner | Acceptance / dependencies | Status / next report |
| --- | --- | --- | --- |
| Prior-work assessment and design.md | architect0 | Exact source provenance, current release target, compatibility/recovery, sufficient packages and bounded checks | Executing; initial source/base/package report |

## Repositories

No project worktrees registered yet. Create own worktrees after the architect
establishes the appropriate base. Never mutate the source session's checkout.

## Evidence and decisions

- `dev-session current`: exact bound slug; both environment markers agree.
- Live same-session roster: `delegated_5`; architect0 and implementer0..4 have
  workspace_write, reviewer0 and observer0 have read_only saved access.
- Read workspace procedures for sessions, projects, teams, documentation, Git,
  commits, verification and deployment; applied documentation/handoff skills.
- Architect assignment accepted with message UUID
  `97d8a130-d12d-4c62-9f31-f6915ae20101`.
- Shared checkout contains unrelated changes; preserve them and stage only owned
  paths. No declared workspace hook framework or active Git hook was found.

## Next

Commit initial tracking, accept the architect's worktree/base recommendation and
release bounded independent packages. Maintain this table and link detailed
implementation/check/review evidence without duplicating it.

## Risks and cleanup

Unreleased nixpkgs may change during the port; bind verification to exact inputs.
Prior work needs reassessment against current upstream. No owned temporary
services, machines or test data yet. Keep the session open.
