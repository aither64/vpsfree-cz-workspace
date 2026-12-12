# Resource ownership and waiting-session notifications

Implement the accepted design in design.md. The user approved removing command
wrappers: the coordinator owns atomic resource claims, owners/waiters, status and
notifications; sessions execute commands, handle environments and hook trust,
verify effects and explicitly release ownership. Keep one primitive for both
repository mutations and machine review holds. Claims persist across disconnects
and have no automatic expiry. No new command executor, payload preparation or
automatic integration is in scope.

Affected projects remain generic dev-workspace, workspace rules/composition and
vpsfree-cz-configuration deployment guidance/module selection. Preserve existing
legacy jobs, reservations, integration journals, payloads and uncertain-effect
recovery, with shared admission/exclusion. Add bounded claim metadata and explicit
package capability checks. Preserve ordinary hooks and explicit user merge gates.

Use dedicated existing worktrees and branches. Consolidate the unselected wrapper
approach and repeated runtime pin streams before final review. Verify syntax and
focused claim/UI/profile/lifecycle checks; commit intended changes and run
mandatory independent final review before longer disposable integration/package
checks. Review the full branch history and migration provenance, then publish
feature branches and inspect exact-head CI.

The user's earlier authorization to deploy aitherdev through
vpsfree-cz-configuration remains applicable. Build/copy outside mutation claims,
use the predecessor's original owned jobs and machine reservation for the first
rollout, deploy the matching system/module then application profile and verify
identities, portal/coordinator/Codex health and repository-only live claim use.
Do not integrate any default branch or recover/clean another session. Retain the
legacy rollout reservation and receipts for user review and forward recovery.

Documentation readers: workspace agents and operators. Generic runtime guides own
claims, cooperative locking, notification and recovery contracts. Workspace rules
and site operations own concrete workflows. Session records retain designs,
review packets, test/CI evidence and exact rollout facts. No database migrations
or external service protocol changes are planned; old persisted formats remain.

Availability corrections requested during rollout: ordinary collection shares generation admission with creation, while a separate payload guard excludes preparation and resource grants during deletion. Package switching retains exclusive generation admission. Production naming errors, invalid output and timeouts fall back to an atomically collision-suffixed development-session name, preserving original input, files, settings, diagnostics and cancellation. No new persisted naming schema was added. Disposable and live acceptance passed; exact results and selected revisions are in claims-rollout-result.md. Future runtime-selection guidance requires these availability regressions before selection.

## Approved follow-up: merge-only locks (2026-10-21)

Independent session feature work must never require repository ownership. Update generic runtime policy/docs, workspace instructions and site operations consistently. Keep claim API/schema/queue unchanged. Prepare and verify outside ownership; claim one repository only for fresh preflight, merge/hooks, push and exact remote proof. Release before CI, recording evidence or cleanup. Stale preparation returns to unlocked work. Machine ownership remains a separate deployment reservation. User explicitly authorizes aitherdev deployment and verified master integration in dev-workspace, workspace and configuration. Preserve current citation runtime and unrelated host changes. No session migration, hook adapter, clones or command executor.
