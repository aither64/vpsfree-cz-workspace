# Follow-up review: Codex allowance and transcript controls

Review the accepted follow-up only, from the deployed baseline heads below.
The prior portal/trusted-host redesign completed four-lane review, integration
and live deployment. Its history remains on these unmerged feature branches.
Do not reopen that prior change unless this follow-up causes a concrete defect.

## Request and acceptance criteria

- Main Codex allowance in both portal sidebars: percentage remaining, meter and
  local reset time. Hide an absent 5h window; do not show model-specific buckets.
- Select the main `rateLimitsByLimitId.codex` snapshot, with main/unlabelled
  legacy fallback, and identify windows by 300/10080-minute duration.
- Reusable typed provider read via `account/rateLimits/read`; session-independent
  portal `GET /api/codex-limits`, containing only selected windows/snapshot time.
  Cache successful reads for 30 seconds and coalesce concurrent requests.
- Refresh browser on load/refocus and every minute while visible. Failures retain
  prior values marked stale; no prior snapshot shows Limits unavailable.
- All transcript entries in both renderers get a small accessible copy control,
  copying original Markdown, command plus full available output, file paths and
  patches, or other summary/details. No timestamps or interface labels copied.
  Collapsed details copy full loaded content; streaming copies current content.
- Copy button then timestamp at the bottom right for every entry. Preserve
  approximate-time marker, date separators and full timestamp tooltip.
- Fixed sidebar panel above actions and outside scrolling content; narrow
  layouts use a compact indicator opening a native popover.

## Scope, ownership and consumers

Initiative `2026-09-11-portal-trusted-host`; plan/state in the shared workspace
`/home/aither/workspace/ai/vpsfree.cz/work/2026-09-11-portal-trusted-host`.
All worktrees under `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-09-11-portal-trusted-host`.
All retained feature branches use the initiative slug. No merges or closure.

- codex-web owns public typed Go account read and reusable browser source-copy
  helpers/button. Its standalone renderer and dev-workspace consume the helpers.
  The conversation-bound public Client interface does not gain account access.
- dev-workspace owns allowance selection, account endpoint/cache and sidebar;
  its workspacecodex client embeds the concrete codex-web client. App Server
  connection comes from configured workspace authority, never browser input.
  Portal consumes provider Go module plus the pinned embedded browser assets.
- vpsfree-dev-workspace pins generic runtime and packages organization tools.
- workspace pins organization package and supplies site configuration.
- vpsfree-cz-configuration pins matching generic host module through confctl;
  app is deployed by user-profile switch, not system application configuration.

## Commit ranges

| Worktree | Baseline | Review head |
| --- | --- | --- |
| codex-web | b01063d805b5604b91bc0ad9b9e32800ad9429cc | 269962eb65007581ba69c205634f9e6c14cc39d3 |
| dev-workspace | ab4f3dd90aaca4330d656111cf848a95f76cf05d | bcbaf825d71285cbbd05b56e78bc386f2df480bd |
| vpsfree-dev-workspace | 467de83922b387cb4ef5b6af26d5fc5aa10ebb68 | 0a9c974994746e2a6d9d74e83cde8abbf0e65f0a |
| workspace | 007e9906a2bca262127e096765b77bb4aec16a21 | b5e74dd42ccd520ce9381a874b94f431720387c0 |
| vpsfree-cz-configuration | dddcab2cc8236ece6a21e345342af2fb8745b918 | 165b05a7a1e8f32fc4ac087ba660014c0864c843 |

Commit split: provider account API separate from transcript copy/footer;
consumer provider pin separate from limits backend/UI and transcript controls;
downstream generated input selections separate in each repository. Tests and
API documentation stay with the behavior they explain. These are new follow-up
commits after a deployed, accepted review checkpoint, so previous deployment
pins/history remain intact for rollback and review of the prior work.

## Risk, compatibility and explicit boundaries

High classification because this is an App Server protocol/public provider API,
consumer pin and deployment change. Every lane uses gpt-5.6-sol at xhigh.
General, architecture, scope and risk lanes all apply; no nested reviewers.

Additive APIs only; no persisted state, schema, runtime authority, host module,
TLS/credential, activation, migration or instruction edits in this follow-up.
Codex remains 0.154.0. Old versions ignore the additive API and can reload all
state; previously deployed profile 20/system 140 remain available. Browser
provider import is versioned to avoid cached pre-copy exports on deployment.
Provider -> generic -> organization -> workspace pin order; matching host pin
updated using confctl. Deployment to aitherdev is authorized; default-branch
integration and session closure are not.

The generic/local organization AGENTS explicitly trust the development host's
operator. Do not add hostile-local filesystem checks. Other repositories,
remote clients, authentication, credentials, state integrity and guest/host
boundaries retain their existing rules. No new instruction edits are in scope.
No model-specific allowance panel, push subscription framework, persistent
limit storage, clipboard HTML conversion or new frontend framework requested.

## Verification

Provider quick full flake checks passed: Go, JS browser contracts, protocol
request coverage and generic-source. Full protocol corpus passed against schemas
generated by installed Codex 0.154.0, including null account-read params.
Portal focused backend race checks passed for window/bucket selection, cache,
errors, cancellation/coalescing and missing client. Frontend API/browser and
session-page focused checks, JS syntax and diff checks passed with local provider.
Final pinned portal full `go test ./...`, JS syntax and diff checks passed.
Workspace/configuration deployment-contract check passed at the final pins.
Provider and generic worktrees are clean; configuration only has preexisting
untracked Nix shell directories. All intended changes are committed.

After findings are reconciled: packaged focused suites/CI, synthetic real Firefox
checks at desktop/laptop/exact 390px, clipboard paste and failure, stale/both/
empty allowance states, both renderers and live deployment health. Prior host
and migration VMs need no repeat because their source/contract is unchanged.
