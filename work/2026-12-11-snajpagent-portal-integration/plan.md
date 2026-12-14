# 2026-12-11-snajpagent-portal-integration

## Goal

Integrate [snajpagent](https://github.com/snajpa/snajpagent)
as a workspace portal backend. The completed integration includes the shared
portal workflows, CLI attachment to the same managed sessions, team IRC,
provider switching, native subscription fallback with Daybreak, custom
codex-lb, shared goals, and per-session process and scratch accounting.

## Affected repositories

- A [temporary snajpagent fork](https://github.com/vpsfreecz/snajpagent)
  for changes intended for [upstream](https://github.com/snajpa/snajpagent).
- [dev-workspace](https://github.com/aither64/dev-workspace) for the portal,
  session runtime, adapter registration, and lifecycle integration.
- [codex-web](https://github.com/aither64/codex-web) for shared conversation
  rendering, optional previews and the shared goals interface.
- The site workspace for the selected user-profile package and native input.
- [vpsfree-cz-configuration](https://github.com/vpsfreecz/vpsfree-cz-configuration)
  for the matching Aitherdev host module, verified owner UID, provider
  configuration and explicit workspace permissions.

## Approach

[Implementation and verification plan](design.md) starts with bounded worker,
attachment, and provider proofs. If they establish a viable path, continue
through native capability work, shared portal workflows, opt-in team IRC, and
a single-workspace pilot to full acceptance. Stop at a failed feasibility
checkpoint if a required behavior has no viable implementation within scope.

## Decisions

- On December 13 the user asked to implement the full design first,
  then review it together. Use one working branch per product and reuse
  the existing portal. Stop separate component reviews, intermediate
  qualification runs and optional polishing. Use focused development
  checks as needed. Review the completed implementation before final
  integration tests. Keep all requested functionality and safety checks.
- Base snajpagent on upstream `master`. Pin an exact tested revision for
  packaging, including any required integration patches.
- On December 12 the user clarified that every native change must be
  suitable for later upstream submission. Apply this to the existing
  series as well as future work. For each change, explain the native
  problem, why the existing interface falls short and how to verify the
  fix without our portal. Keep workspace policy, configuration and UI
  in the consumers. Drop unnecessary patches and group the rest into
  independently reviewable changes with their tests and documentation.
  Once upstream provides the required behavior, verify that build and
  remove the temporary source override. Upstream submission is separate.
- Portal and CLI access to the same managed conversation are both required.
  Preserve one native owner, transcript and input controller. Provider switching
  stays within that conversation.
- For plan handoff, the native owner has no plan mode. Require the operator
  to select and approve a verified final answer as the proposal. Bind the
  action to that exact text, source turn and history boundary. A preview or
  a reply that merely reads like a plan cannot authorize implementation.
  Fork separately requires a fresh native session with inherited context.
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
- A custom gateway owns its model names. Require the exact authorized
  source, model and effort when selecting a primary. A name alone grants
  no access program. Use an ordinary subscription model and explicit
  consent for Daybreak fallback. Preserve the existing vocabulary for
  New and its saved receipts until compatible readers are available.
- For the managed multi-goal implementation, count each lead turn's usage
  and active time once in the session total. Apply that full usage to the
  budget of each goal participating at the start of the turn, consistent
  with native turn counts. A wording edit carries the existing budget and
  usage forward even if the native operation replaces the goal ID. This is
  the lead's implementation choice. The per-goal counts overlap and must
  never be summed for billing. Separate worker usage stays separate.
- The finalized scope is in implementation. Start with disposable fixtures.
  Keep deployment and default-branch integration under their explicit
  approval gates.
- On December 14 the user approved one bounded check using both real
  providers, fallback and return in one managed conversation, conditional
  on the disposable tests passing. It must leave the active workspace
  unchanged. No deployment or default integration is included.
- At 20:50 UTC on December 14 the user asked to prepare for an
  Aitherdev trial on December 15 through `vpsfree-cz-configuration`.
  Prepare the host prerequisites and matching workspace user-profile
  selection, first use, trial checks and recovery. No deployment,
  enablement on the live host or default integration was requested.
- The lead owns the first-use determination and coordination. Use the
  actual site and project evidence. Protect working sessions. Keep
  operator approval for deployment separate from the technical checks.

## Compatibility and deployment

Keep existing session bindings compatible. Record snajpagent session identity
separately from owner incarnation and retain native history through archive and
revive. Select a package through the workspace user profile and keep a
compatible package available for any retained snajpagent sessions on rollback.
Keep the host runtime prerequisite compatible with the selected application and
keep temporary storage separate from durable history and credentials. Use the
[combined package decision](design.md#package-source-slice) for both first
use and later reads. Keep the existing gateway-only format separate. Never
convert a retained store as part of package selection.

## Documentation

Keep the design and implementation order in the initiative. Implementation can
add the backend contract and supported workflow to the owning repository, with
site-specific configuration recorded beside its eventual configuration.

## Testing plan

Use deterministic worker and protocol tests, shared portal consumer and browser
tests, and an isolated host fixture for process ownership, namespace isolation,
resource accounting and cleanup. Follow with lifecycle and rollback checks and
pilot probes for authentication, codex-lb compatibility and Daybreak entitlement.
