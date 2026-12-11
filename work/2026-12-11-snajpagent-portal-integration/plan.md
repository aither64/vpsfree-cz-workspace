# 2026-12-11-snajpagent-portal-integration

## Goal

Plan full integration of [snajpagent](https://github.com/snajpa/snajpagent)
as a workspace portal backend. The completed integration includes the shared
portal workflows, CLI attachment to the same managed sessions, team IRC,
provider switching, native subscription fallback with Daybreak, custom
codex-lb, shared goals, and per-session process and scratch accounting.

## Affected repositories

- [snajpagent](https://github.com/snajpa/snajpagent) for its managed worker
  contract and any upstream changes required to expose it.
- [dev-workspace](https://github.com/aither64/dev-workspace) for the portal,
  session runtime, adapter registration, and lifecycle integration.
- [codex-web](https://github.com/aither64/codex-web) if shared conversation or
  goals contracts need extension. Confirm the boundary against the goals work.
- The site workspace for package selection and local provider and IRC profile
  configuration. Add the snajpagent host prerequisite to the site configuration
  if the installed host module needs an update.

## Approach

[Implementation and verification plan](design.md) starts with bounded worker,
attachment, and provider proofs. If they establish a viable path, continue
through native capability work, shared portal workflows, opt-in team IRC, and
a single-workspace pilot to full acceptance. Stop at a failed feasibility
checkpoint if a required behavior has no viable implementation within scope.

## Decisions

- Portal and CLI access to the same managed conversation are both required.
  Preserve one native owner, transcript and input controller. Provider switching
  stays within that conversation.
- Run all snajpagent workers and their local subprocesses for a workspace
  session in one dedicated cgroup and mount namespace. Show per-session
  resource use and temporary disk usage in the portal.
- Use Pi's implementation as a reference. Keep Pi-specific changes,
  compatibility work and migration out of this initiative. Use Codex and
  snajpagent to verify any new shared workflow contract.
- Treat direct Codex subscription and custom codex-lb as distinct provider
  profiles. Verify native `/fallback` with the subscription and Daybreak.
- Enroll the workspace's direct Codex subscription once using snajpagent's CLI
  device login. Share the managed credential store across all session workers
  in that workspace. Defer browser sign-in UI and show provider readiness in
  the portal.
- Managed fallback covers eligible provider availability failures. Provider
  safety decisions stay terminal. Account and model entitlements are verified
  during an authorized pilot.
- This initiative currently requests planning. Forking, package changes,
  provider account use, and IRC traffic belong to implementation and validation.

## Compatibility and deployment

Keep existing session bindings compatible. Record snajpagent session identity
separately from owner incarnation and retain native history through archive and
revive. Select a package through the workspace user profile and keep a
compatible package available for any retained snajpagent sessions on rollback.
Keep the host runtime prerequisite compatible with the selected application and
keep temporary storage separate from durable history and credentials.

## Documentation

Keep the design and implementation order in the initiative. Implementation can
add the backend contract and supported workflow to the owning repository, with
site-specific configuration recorded beside its eventual configuration.

## Testing plan

Use deterministic worker and protocol tests, shared portal consumer and browser
tests, and an isolated host fixture for process ownership, namespace isolation,
resource accounting and cleanup. Follow with lifecycle and rollback checks and
pilot probes for authentication, codex-lb compatibility and Daybreak entitlement.
