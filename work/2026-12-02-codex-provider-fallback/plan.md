# 2026-12-02-codex-provider-fallback

## Goal

I'd like you to change workspace portal, so that:

- each worker in a session can have its own provider (subscription, codex-lb as it is now)
- I can still switch provider for the whole session as it is now, but I should also be able to switch individual workers
- implement an automatic fallback mechanism to switch provider on error. for example, a session will be using codex-lb. when a worker will encounter cybersec errors, I want it to switch to codex subscription & the daybreak model automatically. as it is, the daybreak model can be used only on my subscription, not through codex-lb. this rule can be configured in workspace nix configuration, we don't have an UI for that. similarly, if a worker is already using codex subscription provider, but not the daybreak model, I want it to switch to that model. I'd like it to be implemented using a generic fallback mechanism, which could for example also be used to switch providers when we'll run out of usage.

session 2026-11-22-pi-provider-fallback has already been implementing something similar, so you can look it over and reuse whatever you like. the other session will not continue.

my primary target for this feature is codex. pi could support it, too, but don't waste too much time on it.

look it over and create an implementation plan.

## Affected repositories

- `dev-workspace`: expected owner of portal controls, worker runtime and fallback policy plumbing; architect to confirm exact boundaries.
- `codex-web`: inspect adapter error and model/provider contracts; change only if the existing interface is insufficient.
- Coordination workspace: concrete Nix fallback rules and downstream package selection when implementation is authorized.
- `vpsfree-dev-workspace`: assess composition compatibility; avoid unrelated extension changes.

## Approach

This turn delivers investigation and an implementation plan, not application changes.
The retained architect owns source investigation and the technical brief in
[design.md](design.md). The lead owns scope, acceptance and session tracking.

Milestones: establish existing behavior and reusable prior work; settle worker
selection and fallback contracts; deliver ordered implementation packages with
acceptance, compatibility, recovery and verification criteria.

## Decisions

- Codex is the required first backend. Pi support must remain a small compatible
  extension or explicit follow-up.
- Preserve session-wide provider switching and add worker-specific controls.
- Automatic fallback rules belong in workspace Nix configuration, without a new
  configuration UI. Required case: cybersec errors select subscription plus the
  Daybreak model, including when subscription is already selected.
- Keep the mechanism general enough for usage exhaustion, without speculative
  backend or policy infrastructure.
- Inspect the user-named prior session read-only; do not adopt its identity,
  mutate its work or communicate with its team.
- Implementation, final review, integration and deployment are separate phases;
  this planning request grants no merge or deployment approval.

## Compatibility and deployment

The technical brief must cover existing session defaults, persisted worker
overrides, old state, concurrent manual and automatic changes, resume/retry
safety, provider/model validation, package ordering and rollback.

## Documentation

Readers: maintainers implementing the portal/runtime and operators configuring
fallback rules. Current intent belongs here; source-backed contracts and package
boundaries belong in `design.md`. Implementation should update the owning runtime's
existing provider/configuration documentation and site configuration examples.

## Testing plan

Planning uses bounded read-only source inspection. No application checks or builds
are needed yet. The brief will specify focused unit/interface/UI checks, independent
final review after committed implementation and quick checks, then longer runtime
verification, with explicit stop conditions.
