---
lifecycle: active
---

# Shared model presets

The lead prepared the [implementation plan](plan.md) for user review.
The user requested shared configuration with independent backend choices
and removal of the obsolete automatic Codex fallback. The next step is
to confirm provider support and implement the shared settings once the
user proceeds. No implementation or deployment has started.

- [x] Compare installed presets and inspect creation and fallback behavior.
- [x] Record the proposed settings, affected components and acceptance checks.
- [ ] Implement and run quick checks.
- [ ] Complete independent review, integration checks and rollout verification.

## Evidence and scope

- The active portal service uses the paired viewer with `blue-v2` offered.
  The selected user profile still specifies `gpt-6-sol`. Compared all eight
  installed teams with `workspace-portal team-preset`. Reviewed the viewer's
  `teamruntime/daybreak_preset.go`, `pi_presets.go`, New session form,
  managed direct provider selection, CLI and receipt checks.
- Compared installed Pi direct routes and Aitherdev's direct subscription
  and gateway menus. Both need additional model support. Account entitlement
  and native launches remain unverified. The user reported the alias is
  obsolete. The installed policy matches the single rule in
  [site configuration](../../config/provider-fallback.nix).
- Planning references include the [team catalog](../../config/agent-teams.nix),
  [viewer policy](../../config/portal-serving-forward.nix),
  [fallback guide](../../docs/operations/provider-fallback.md) and
  [runtime selection](../../docs/agent-instructions/deployment.md#workspace-runtime-selection).
  Workspace baseline `f6cbc6ea8`, runtime pin `f7c54ce6f` and local host
  configuration reference `50809eec`. Refresh sources before implementation.
- Expected feature worktrees under `worktrees/2026-12-25-shared-model-presets/`
  are `workspace`, `dev-workspace` and `vpsfree-cz-configuration`, each on
  the initiative branch. None created or registered. No product documentation,
  code, configuration, CI, application tests, review or deployment in this phase.

## Tracking

The conversation had no current initiative or session Tasks tool. Both
public launchers rejected tracking-only creation with
`invalid portal session preparation identity`. After checking for collisions,
the lead created only this new tracking directory, its schema-1 manifest
and empty worktree group under the session creation, session and tracking
locks. No other request or session was changed. The launcher issue remains
outside this plan. No conversation, team or tmux session was started.
`dev-session list` and `dev-session url` recognized the record.

Shared master and origin/master had diverged before this work. After fetch,
`git cherry HEAD origin/master` marked all nine remote commits patch-equivalent.
Keep the tracking checkpoint local and preserve the shared history and
unrelated changes.
