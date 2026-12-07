# 2026-12-02-codex-provider-fallback

## Current request: deployment-tooling repair plan

The user requested a plan for the four issues exposed during the completed
Codex 0.174 deployment. The accepted source-grounded brief is
[deployment-tooling-repair-plan.md](deployment-tooling-repair-plan.md), linked
from [design.md](design.md#deployment-tooling-repair-plan-2026-12-07).

One implementer should own the related repairs: resolve Codex homes from
workspace authority across callers/workers; give new preparations a bounded
300-second pause allowance without changing retained deadlines; use the manifest
root for terminal admission while resuming its validated current binding; and
restore recorded terminals independently of repository/window synchronization.

The brief specifies focused positive/negative regressions, committed quick
passes followed by mandatory independent review, one combined disposable
maintenance acceptance, and the predecessor-owned control-plane bootstrap.
Future authorized deployment must pass usability acceptance before integration.
No new schema/migration or CW/native change is expected. Current delivery and
its completed journals remain intact; this request authorizes planning only.
Implementation and live operations have not started. The original delivered
provider-fallback plan is retained below for context.

## Goal

I'd like you to change workspace portal, so that:

- each worker in a session can have its own provider (subscription, codex-lb as it is now)
- I can still switch provider for the whole session as it is now, but I should also be able to switch individual workers
- implement an automatic fallback mechanism to switch provider on error. for example, a session will be using codex-lb. when a worker will encounter cybersec errors, I want it to switch to codex subscription & the daybreak model automatically. as it is, the daybreak model can be used only on my subscription, not through codex-lb. this rule can be configured in workspace nix configuration, we don't have an UI for that. similarly, if a worker is already using codex subscription provider, but not the daybreak model, I want it to switch to that model. I'd like it to be implemented using a generic fallback mechanism, which could for example also be used to switch providers when we'll run out of usage.

session 2026-11-22-pi-provider-fallback has already been implementing something similar, so you can look it over and reuse whatever you like. the other session will not continue.

my primary target for this feature is codex. pi could support it, too, but don't waste too much time on it.

look it over and create an implementation plan.

## Affected repositories

- `dev-workspace`: portal controls, worker provider authority/switch transactions,
  automatic fallback and retry admission, package contracts and configuration.
- `codex-web`: shared worker provider operation and exact hidden-model discovery.
- Coordination workspace: concrete Nix fallback rules and downstream package
  selection when implementation is authorized.
- `vpsfree-cz-configuration`: matching host runtime channel only if required by
  changed helpers/contracts. `vpsfree-dev-workspace` needs no expected source edit.

## Approach

The user authorized implementation with "implement it" after the Blue and
reasoning-preservation clarifications. The retained architect owns the technical brief in
[design.md](design.md). The lead owns scope, acceptance and session tracking.

Implement in the technical brief's package order: A shared operation/discovery;
B worker bindings and switch; C typed policy and safe continuation; D worker UI;
E site composition and final evidence. A/B start independently; C execution
and D mutations consume their settled contracts. Owners are assigned in state.md;
E prepares site rules independently, then composes the final committed inputs.

Milestones: establish existing behavior and reusable prior work; settle worker
selection and fallback contracts; deliver ordered implementation packages with
acceptance, compatibility, recovery and verification criteria.

## Decisions

- Codex is the required first backend. Pi support must remain a small compatible
  extension or explicit follow-up.
- Preserve session-wide provider switching and add worker-specific controls.
- Manual switching must remain available after any provider error, without
  category restrictions, clearing the error, restarting, or automation enrollment.
- Individual selection and fallback affect one stable worker identity. The
  explicit all-session switch updates the session default and clears worker
  overrides through the existing transaction. A worker can return to the session
  default; new members inherit that default, not the lead's fallback.
- Automatic fallback rules belong in workspace Nix configuration, without a new
  configuration UI. Required case: cybersec errors select subscription plus the
  Daybreak model, including when subscription is already selected.
- Match authoritative failed turns with typed `cyberPolicy`. Source-backed
  target is Daybreak Blue `gpt-daybreak-blue-latest`, following the user's
  access clarification; implementation must
  validate the exact destination provider's hidden-model catalog and effort.
- Automatic fallback preserves the worker's reasoning setting. Rules select
  provider/model without an effort override. Carry the authoritative source
  setting through validation, switch and continuation; unsupported destination
  effort holds fallback with an explanation, without silent clamping or defaults.
- Recovery must create a visible continuation with a new admitted destination
  proof and stable receipt; do not replay original input or reuse the pre-switch
  retry proof. Uncertain native submission retains exact reconciliation.
- Keep the mechanism general enough for usage exhaustion, without speculative
  backend or policy infrastructure.
- Inspect the user-named prior session read-only; do not adopt its identity,
  mutate its work or communicate with its team.
- Implementation, final review, integration and deployment are separate phases;
  implementation authorization grants no merge or deployment approval.

## Compatibility and deployment

Current activation correction: preserve built-in automated pause/upgrade/resume
for active workers. The idle-only first-upgrade workaround and completion-wait
plan are cancelled. Architect0 is settling a two-phase ordinary upgrade: a
minimal native-preserving control-plane repair on the selected source lineage,
then a managed pause/full target activation/resume owned by that repaired source.
Exact native/helper/reporting equivalence, provider fencing, original recovery
owners and Stop/cancel behavior must be proved; no journal-owner rewrite or idle
assumption is permitted. Existing full-target checks are reused within scope.


The technical brief must cover existing session defaults, persisted worker
overrides, old state, concurrent manual and automatic changes, resume/retry
safety, provider/model validation, package ordering and rollback.

Use the existing provider fork transaction and durable retry machinery. Version
the mixed-provider authority/readers and gate old packages; no eager migration.
Deploy shared interface support before runtime consumers and final composition.
After new-format state exists, recover with a compatible forward package;
disabling rules stops new automation without removing pending recovery records.

## Documentation

Readers: maintainers implementing the portal/runtime and operators configuring
fallback rules. Current intent belongs here; source-backed contracts and package
boundaries belong in `design.md`. Implementation should update the owning runtime's
existing provider/configuration documentation and site configuration examples.

The completed [technical brief](design.md) is authoritative for interfaces,
package/file boundaries, invariants, deployment/recovery and acceptance.
[Error/model findings](codex-error-model-findings.md) records selected source
provenance and the continuation limitations underlying that brief.

## Testing plan

Planning uses bounded read-only source inspection. No application checks or builds
are needed yet. The brief will specify focused unit/interface/UI checks, independent
final review after committed implementation and quick checks, then longer runtime
verification, with explicit stop conditions.


## Current deployment preparation

The user requested preparation of aitherdev through vpsfree-cz-configuration.
Preparation is complete for configuration `1b8b3b42364b8e17c9772fa25eda1ac9ec0fe8fc`
and built generation `2026-12-03--19-52-25`; the exact system and rollback-helper
closure are already available on the target, so no copy is needed.

The [prepared plan](deployment-preparation-ed817/plan.txt) contains explicit-generation
confctl dry activation and no-reboot switch commands, the current/candidate
comparison, normal health/60-second rollback settings, verification of both live
system and system profile, and recovery boundaries. Those actions remain unexecuted.
The workspace application profile is a separate activation; the retained state
requires the documented exact composed-candidate entry if that update is later
authorized. Activation, reboot, integration and session lifecycle actions are
outside preparation authority. Existing accepted source, review, checks, full native
result, roots, generations and recovery evidence remain intact.


## UI feedback and performance followup

The user requests separate worker provider and model/reasoning submissions, live
provider-switch progress using the existing session pattern, one pending message,
and per-provider sidebar cards for mixed teams. Cards need compact usage labels,
reset counts and earliest-expiry warnings using actual provider data. Monitors,
reporting/command lock contention, and observed portal CPU above400% require
bounded diagnosis and correction with real process/interface evidence.

The architect owns sufficient briefs; current owners and acceptance boundaries are
in state.md. Preserve the operator-recovered page schema6/7 fix in every successor.
Preserve provider authority, manual switching after any error, retained-state
recovery and native/conversation continuity. Source changes need quick checks and
independent final review before affected longer verification. Aitherdev remains
held for UI review; merges and release stay paused until explicit new direction.
