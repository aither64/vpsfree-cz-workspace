# Review packet: portal and trusted-host simplification

Plan: work/2026-09-11-portal-trusted-host/plan.md
State: work/2026-09-11-portal-trusted-host/state.md
Workspace: /home/aither/workspace/ai/vpsfree.cz
Worktrees: worktrees/2026-09-11-portal-trusted-host/<project>
Branch in every repository: 2026-09-11-portal-trusted-host

## Outcome and boundaries

Implement the full accepted plan: persistent left portal navigation, bottom
composer/queue, subtle timestamps, correct following, live repositories/artifacts
and index updates; simplify host reconciliation and disproportionate VM CI.
User explicitly narrowed instruction edits to generic dev-workspace and the
organization extension's local guidance. DO NOT change global workspace AGENTS,
shared review skills/references, codex-web AGENTS or configuration instructions.
No such changes are included. Do not request these changes as remediation.

The local development operator is trusted with host administration. Hostile
local-owner bind-mount/hardlink/inode/ancestor attacks are explicitly outside the
host substrate contract; remote clients, rendered content, guest/host boundaries,
credentials, concurrency, data integrity, partial failure and rollback remain
in scope. This trust premise does not extend to developed projects.

No persistent schema/layout migration or credential cleanup. Keep current CA,
password, weekly renewal, root/nginx ownership and retained legacy state. Browser
submission ledgers/acknowledgement behavior remains in place. Approximate turn
fallback timestamps explicitly accepted by user; no new timestamp database or
fork-lineage reconstruction. Full labels on desktop, compact always-visible
rail on small screens; session list only on index; composer only in Codex.
Deployment authorized; default-branch integration and archive not included.

## Revisions

| Repository | Base | Head |
|---|---|---|
| codex-web | `7a05da0cd79b19f3c9a0a8fa23b7043a1f984d4e` | `2866c57d09ce20b7c6ab08ccfc64084868e0c764` |
| dev-workspace | `823a699258f443ec20d6c23d36474e0432f1feab` | `7a1a0e8c954f964a3cc695d20f2db3a827b7252c` |
| vpsfree-dev-workspace | `e97d396a60e7a114e7e1c621df2557dc78450576` | `f7448573c82eecc7efbbb6a749c0e5aaead5a566` |
| workspace | `f879837134e8bd873fab6efdb4249ad5b7c3383e` | `7eed3e5ebfd0ec0db2e976de1af5ba5d6f06c66b` |
| vpsfree-cz-configuration | `94b6cca76e212a81d24c853ba1cd1edb144b534d` | `ee53e805dce461b6f6f25975a6eb95a3847ea8d6` |

## Ownership and consumers

codex-web owns Go transcript metadata, shared browser formatter and standalone
renderer. Generic dev-workspace consumes it through both portal/go.mod and the
Nix input, owns richer portal templates/CSS/JS and the new read-only session
`details` endpoint (repositoriesHTML/artifactsHTML/counts), plus host module.
Organization extension consumes generic mkPackage and owns namespace migration,
KB tools/providers and unmodified shared skills. Workspace selects organization
package/site settings. Configuration independently pins generic host module;
check-dev-workspace-deployment proves matching runtime revision and site identity.

## Commit shape

codex-web: timestamp source/optional fields/shared formatter/renderer/tests/docs
are one feature. Generic: host trust/reconciliation and corresponding test/CI
contract; a separate codex-web pin precedes the portal UI commit. Portal groups
shell/DOM changes, extracted fragments, refresh selectors and chat interaction
updates across one consumer. Organization: local migration policy/CI scheduling,
then separate runtime pin. Workspace and configuration contain pins only.
Review the series as well as final trees; report any concrete cohesion problem.

## Quick verification

- codex-web: full `nix flake check`, Go suite, Node browser contracts/protocol
  request coverage/generic-source passed; timestamp tests with race detector pass.
- generic: all portal Go packages and browser contract passed against exact new
  Go pin; node --check and focused follow-state regression pass; generated
  host reconciler/path contract and generic-source Nix builds pass.
- host/organization: no-build flake evaluation, Nix formatting, actionlint,
  smoke-test Python AST parse and organization-source pass. No VM was run yet.
- workspace deployment contract: actual configuration runtime/site comparison
  passes; sandbox check 3 tests/14 assertions passes.
- configuration: confctl pin commit ran declared Overcommit hooks; only generated
  message TextWidth warning (message intentionally kept exactly generated).
  confctl lists aitherdev correctly and SSH access is verified.
- Real Firefox with synthetic sessions: 150+ entries with timestamps; desktop,
  laptop and exact 390px BiDi viewport; background output retains scroll; own
  send from old history follows response with no acceptance banner; long queue
  and approvals leave composer visible; artifact additions refresh and preserve
  selection; index new-session membership preserves draft, archive starts closed.
  Source/results/screenshots in initiative tracking. Temporary Go fixture removed
  from project before review. First fixture archive lacked finalized_at; fixed
  the synthetic data and complete rerun passed. This was not a product defect.

## Risk and rollout

High risk due host persistent-state reconciliation, TLS/auth substrate, rollback,
and reusable transcript/browser interface. All required review lanes:
general, architecture/repetition, scope/proportionality, risk/compatibility.
Model gpt-5.6-sol at xhigh for every lane. No nested reviewers.

Fast CI runs on feature pushes. Host/migration VM jobs run on master or manual
dispatch; manual feature dispatch is deliberately deferred until this review.
After findings are resolved/accepted, run focused VM/migration and full package
checks, inspect Actions results, deploy profile and dry-activate/switch NixOS,
verify TLS/auth/portal/App Server/renewal and rollback compatibility. Live root
metadata inventory confirms legacy PKI/current/leaves/markers and retained TLS
pairs; preserve them. Current profile19 and NixOS system139 are rollback baseline.

## Final reconciliation and deployment

All four review lanes completed; findings and accepted advisories are recorded
in state.md. General commit-message fixes, shared session-card markup, partial
discovery rendering and installed-schema lifecycle fixtures were narrow remedies.
Risk inspected the final production implementation directly; scope confirmed the
architecture changes did not expand the accepted boundary. No reruns required.

Final revision table and live rollback evidence are in deployment-results.md.
Workflow-only follow-up changes use the existing, documented llm-agents cache.
The exact selected Codex output and signature were verified; actionlint passed.
Fresh final GitHub jobs passed in 2:05 generic and 2:22 organization, compared
with the prior 61–72 minute Codex source compilation. See ci-results.md.

Generic and organization suites, both KVM VMs, final deployment contract/builds,
aitherdev deployment, live profile/system rollback and restoration all passed.
Instruction edits remain confined to the two approved repository-local files.
The deployed feature branches and this session remain open for user review.
