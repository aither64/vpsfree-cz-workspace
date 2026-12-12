# Final resource coordination review

Review the complete committed deliverable directly; do not edit source, run long
checks, deploy, mutate sessions or launch nested reviewers. Write your report to
work/2026-10-20-coordinator-command-wrappers/claims-review-result.md.

Read /home/aither/workspace/ai/vpsfree.cz/AGENTS.md and every applicable procedure
route (projects, sessions, git, lifecycle, documentation, verification, deployment,
commits, knowledge-base), repository AGENTS.md in all three worktrees, the
mandatory-change-review skill and all four lane references in
/home/aither/.codex/skills/mandatory-change-review/. General, architecture,
scope/proportionality, and risk/compatibility all apply. Perform the review
yourself without subagents. Assess the trusted local operator boundary stated
in the generic runtime repository; remote clients remain untrusted.

## User outcome and boundary

The original merge preparation alternated Overcommit signatures in linked
worktrees, replayed checkouts and created new targets on retry. User questioned
hook-specific coordination and latency. After an implemented but unselected
wrapper alternative, the user agreed to resource ownership plus notification
only and explicitly requested implementation. Current accepted design is
work/2026-10-20-coordinator-command-wrappers/design.md. Read plan.md and the
current summary in state.md; later sections of state retain the old checkpoint.

New work only acquires repository/machine resources, waits, reads status,
releases or cancels. Sessions execute commands, manage hook trust and verify
effects. Claims persist until explicit release; no expiry, process supervision,
command logs/results, new payloads/worktrees, signing adapter or automatic
integration. This cooperative boundary is intentional. Legacy jobs, recovery,
reservations and uncertain effects retain their contracts and payloads.
Held claims block lifecycle cleanup until explicit release. Retained preparation
uses brief repository ownership so its hooks cannot race new claimed work.

The user separately authorized deploying aitherdev through
vpsfree-cz-configuration and verifying it. First rollout must use the selected
predecessor's ordinary jobs/reservation: system before matching application.
The initiative now has its normal real managed conversation; no owner was
manufactured. No rollout job or reservation has been admitted yet. No default
branch integration, other-session changes or cleanup is authorized.

## Exact branches, history and migrations

All worktrees are beneath
/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-20-coordinator-command-wrappers/.
Inventory claims-final-inventory.json contains exact bases/heads and full series;
*-claims-final-series.txt and *-claims-final.diff hold complete comparisons.

- dev-workspace: base 74ff349efc9238922a63a47af815504c305c9838,
  head 0238450c4b992d67ddfa5f198228fd8f30bbc10e. One functional commit;
  tests/docs and compatibility glue implement the same ownership contract.
- workspace: base 9439f4c5569997f465e51be2fb9459e4afd3e304,
  head 47a11e724c7eeacfea9d80cfcf4275231496d76f. A pre-existing tracking-only
  checkpoint a0c87119 on shared local master, then instructions a8be348b and
  generated runtime composition selection 47a11e72. Feature rebased onto current
  shared master as required; tracking checkpoint is history, not current design.
- vpsfree-cz-configuration: base b748fb08c3f5aac12b302414cc45936f663d1cbd,
  head 96a6c859def5d4a9b02c90cbc5b7faa2a2001903. Operations guide 2f903442,
  then confctl-generated channel pin 96a6c859. Keep generated message verbatim.

All three worktrees are clean. Runtime feature is published over SSH; final
workspace/config branches will be published. All feature content remains unmerged,
unreleased, undeployed and not externally consumed. The wrapper iteration was
only built/tested, never selected. Its code/schema/pins were removed from these
feature histories rather than retained as compatibility abstractions.

No database or state migrations. Claims schema 1 is introduced directly as an
additive separate store and package capability; old ledger/snapshot/integration
formats stay unchanged. Independently conclude full-branch history, obsolete
approach removal, no migrations, and repeated pin-stream consolidation.

There is one final runtime pin in workspace (direct nested override preserved)
and one configuration channel/role pin, both selecting runtime 0238450c with
matching narHash. Superseded f7ebc3e, cb05d6e and f26aea7 pins are absent from
final feature series. Extension 767dfd587e346168e1443e65ccdb67ce748f3fe3 and sibling
inputs/follows are unchanged. Configuration channel is dev-workspace, role/input
devWorkspace. Configuration selects the matching host module, not the app profile.

## Public interface, owners and consumers

Generic runtime owns claims.json, claim-contract.json, CLI, shared legacy
admission, existing notification outbox, lifecycle/package guards and read-only
portal output. Workspace rules and policy injection consume the CLI contract.
Workspace-host profile activation consumes DEV_WORKSPACE_CLAIM_ID plus exact
session identity. Legacy extension adapter and exported command-library interface
remain unchanged. Inspect composition pins and retained integration paths as
representative consumers. Source-only general commands remain session-owned.

Owning docs: runtime docs/coordination.md, coordination-operations.md,
coordination-legacy.md and integration.md (now installed), README; workspace
AGENTS.md and docs/coordination.md plus git/deployment/verification procedures;
configuration docs/operations/workspace-coordination-aitherdev.md. Lasting behavior
belongs there; current rollout remains in session records. Main agent applied
vpsfree-user-facing-writing/humanizer-en to final technical prose.

## Quick verification and known limits

- Claims 16 cases / 80 assertions pass, including contention, atomic multi-resource
  ownership, queue order, aliases/common Git identity, cancellation/retry,
  disconnect/restart persistence, failed notification retry, legacy exclusion,
  retained preparation, lifecycle, malformed state and package capability.
- Profile forward recovery 1 / 16 passes, including refusal without a claim or
  with wrong session and preservation through failed/successful selection.
- Selected retained coordination checks 9 / 64 pass.
- Legacy background preparation-error regression 1 / 4 passes.
- Browser coordination 14 cases pass; affected Go policy packages pass.
- Configuration declared hooks and generated pin checks pass. Deployment contract
  checker passes final matching locks. Whitespace checks pass.

Intermediate CI cb05d6e failed on a legacy test double missing package_root after
new preparation selection checks; it now declares its legacy workflow explicitly.
A Go policy assertion still expected keeping the turn open rather than queued
notification; updated and verified. Full failed logs are retained. No blind
rerun is accepted. Final-head CI must be inspected separately. Cancellation of
superseded run 39461051377 returned GitHub 403 for token permissions; it cannot
supply final-head evidence. No credentials were changed.

After review: run packaged Ruby/Go/browser/host contracts, disposable signed
Overcommit fixture using ordinary session commands under claims, actual CLI and
coordinator queue/delivery integration, final system/application builds, then
owned predecessor rollout and live repository-only claim checks. Long checks
remain pending, under fresh installed-policy utility ownership. Do not start them
as reviewer.

## Reviewer policy

High risk: durable ownership, mixed-version admission, lifecycle cleanup,
package selection and deployment ordering. All four lanes are required. Live
same-session roster is null; no eligible retained review member exists. The old
standalone review identity is no longer available in the live agent list. Use
one fresh standalone reviewer from the installed default development team:
review-purpose reviewer, gpt-6-astra/xhigh; catalog ffaf9deb97720995ad1d662badae7645eba1fede5068eef529c9024efa7e7376,
selected package mdqyfwclfbjp43akmagd1r5qidfdpiny-dev-workspace-0.2.0,
execution_access full_access. This does not create or change a session roster.
Report findings with severity, concrete file/line/range and acceptance gaps.

## Concurrent verification evidence

Final-head CI 39461291567 exposed a stale installed-guide assertion expecting
`# Coordinated workspace operations`; the new guide is intentionally titled
`# Resource claims and session notifications`. This is a known one-line test
correction pending reviewer reconciliation, with full failed logs retained as
claims-ci-0238450-failed.log. No runtime behavior is inferred from that failure.

Native reviewer /root/claims_final_review is the authoritative independent
reviewer. A duplicate standalone CLI launch was stopped once the native review
reported progress. Its launcher/logs are diagnostic only and cannot supply final
review acceptance. Parent will reconcile the native findings and retain one
review report. No long checks or deployment has started.

The parent's focused remediation of the reported suspension mismatch deletes
only the refusal of held claims from workspace-host suspend. Existing suspended
ledger state prevents grants; ownership remains held through suspend/resume.
The profile recovery fixture now proves that retention. The installed-guide
assertion uses the new intentional heading. Focused checks: 2 cases / 31
assertions passed. These are direct narrow review/CI remediations; no executor or
new ownership semantics were added. The original reviewed baseline is retained
in the inventory until the final findings are reconciled.

Parent is folding the two narrow remediations into the single runtime commit:
removing the held-claim suspension refusal and updating the stale guide-heading
assertion, plus a suspend/resume retention check in the existing profile fixture.
The original runtime baseline 0238450 remains valid for the substantive review;
final inventory will bind its successor. The consumer pins will mechanically
follow that successor and remain one pin stream each. No other behavior or
contracts are being changed while review runs.
