# Final review packet

Review the complete committed deliverable for 2026-10-18-portal-message-recovery.
All four lanes apply: general, architecture/repetition, scope/proportionality,
and risk/compatibility. Read the mandatory review skill and every lane reference.

## Outcome and accepted boundaries

User requests explicit Retry original/Dismiss for unknown ordinary-message
receipts, shared grace for index snapshot warnings, and temporary timestamp
estimates delayed during metadata enrichment while exact times remain stable.
Do not automatically resend, discard send identity on dismissal, erase a revised
draft, change queue/plan recovery, or suppress ~ on a displayed estimate. The
server refresh deadline and Codex version/protocol stay unchanged. Timestamp
grace uses one existing shared notice per thread's metadata-loading episode.

## Sources and history

Read plan.md, design.md, state.md, branch-inventory.json and the three final
diffs in this directory. The inventory contains exact bases/heads and complete
series. Source has separate receipt, index, timestamp and browser verification
commits; tests and documentation stay with supported behavior. Config and
workspace each have one final pin commit. Superseded pin iterations and the
initial bundled source were consolidated; no intermediate revision was deployed,
released or a supported consumer boundary. No migrations in any repository.

Runtime is pinned by the workspace's existing nested application input and
configuration's dev-workspace/devWorkspace channel. Both select source
7ec8bf528e0030c9df3a43d8aed19d5e1ada3474. Extension revision, sibling inputs and
follows must stay intact. codex-web is a reference dependency, not a changed
repository; source pins 56ec377d81e86951865068e1905b7726cff33ddd and reuses its
refresh notice, transcript identity and timestamp formatter interfaces.

## Documentation and checks

Changed owning documentation: dev-workspace/docs/workspace-portal.md. Existing
configuration docs/operations/workspace-coordination-aitherdev.md owns rollout
operations. Temporary exact revisions and evidence stay here.

Quick Nix Node syntax checks and focused Go tests
TestIndexStatusDistinguishesColdLoadingFromRefreshFailure and
TestShippedBrowserClientMatchesSessionAPI passed at the final source (1.042s).
The latter runs actual shared-controller clock contracts. Configuration Nixfmt
hooks passed. Set DEV_WORKSPACES_CODEX_PROVIDERS to an absent TMPDIR-local path
for source tests to avoid the live host /etc provider catalog. Long Playwright,
packaged tests, CI and deployment checks await your review.

## Trust, compatibility and deployment

Overall risk: high because browser retry evidence is persisted and matching
deployment pins span repositories. Remote clients remain untrusted; local host
operator is trusted. Preserve exact origin/auth/capability and server dedup
contracts. Optional browser dismissed metadata is ignored by older clients;
old warnings can reappear. The additive index loading flag is optional. Old
servers without metadataPending keep immediate marked estimates. No server
receipt/journal/schema or database migration; retained exact times are page
memory only. Deployment is coordinated aitherdev system then user profile;
forward-only recovery. User explicitly authorized all three master merges after
deployment verification. Aitherdev is currently held by a foreign review owner.

## Reviewer selection and report

No eligible retained reviewer: the initiative is currently threadless and team
list refuses without a valid lead thread. Use the installed default catalog
review-purpose fallback: lead_reviewed/reviewer, gpt-6-astra, xhigh; digest
ffaf9deb97720995ad1d662badae7645eba1fede5068eef529c9024efa7e7376. Do not spawn
reviewers or edit project code. Report concrete findings by severity with
file/line evidence, and explicit conclusions for whole-branch history, repeated
pin streams and migration lineage. Read applicable workspace procedures and
each repository's AGENTS.md before review. Return the report to the parent.
