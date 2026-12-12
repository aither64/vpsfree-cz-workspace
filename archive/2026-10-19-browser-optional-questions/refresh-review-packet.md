# Stale deployment refresh review packet

Review the affected general/history and risk/compatibility lanes. This is a
follow-up of an already completed independently reviewed optional-question
feature, refreshed to preserve newly integrated machine coverage. Overall risk
remains High because it will select system/profile artifacts and exposes native
question state. No design, scope, architecture or public contract expansion is
intended. Do not repeat unaffected review lanes or long tests.

## Outcome and boundary

The feature makes optional native questions answerable inline and in a pinned
panel, preserving ordinary composer input, durable authorized sends, drafts,
uncertain-attempt identity and inline answers. plan.md and design.md contain the
accepted contract. The explicit deployment-continuation.md handoff authorizes
stale baseline refresh and applicable checks/review, system switch then profile
activation on aitherdev. It does not authorize master integration, reboot,
reservation release, roster changes or session closure.

First system attempt 9a41c4fc-2f7e-4a75-99f9-52c6e93749b7 ended before mutation:
baseline_changed, prepared coverage would undo integrated machine changes.
Supported reconcile settled original job97db0a42 at revision6 failed/not_applied.
No initiative source was deployed, released or integrated. Preserve original
jobs/reservation and prepare new snapshots outside claims after review/checks.

## Exact history and artifacts

final-inventory.json gives every current base, head, complete series and clean
worktree. Each current range contains one logical feature or pin commit:

- codex-web c064ce09 -> 641907fb (unchanged).
- dev-workspace ea3f9d36 -> 1afca4ab.
- workspace f9541343 -> 7f2eb097.
- configuration 0067299a -> de66fb5b.

Full diffs are PROJECT-refresh.diff. Original final reviewed ranges are retained
in pre-refresh-inventory.json, independent-review.md, remediation-review.md and
final-pin-history-review.md. refresh-baselines.json lists incoming baselines.
runtime-refresh-range-diff.txt records the lead's Git patch-equivalence check
987a01b -> 1afca4ab; independently verify it and any interactions with the three
newly integrated runtime commits. The runtime rebased without conflict. Workspace
and configuration had only generated pin conflicts: obsolete pin commits were
removed during rebase and regenerated through their owning tools. No application
edits were made during refresh. No migrations exist in this feature, and no
earlier feature migration/source was merged, released, deployed or externally
consumed beyond publication for review/composition.

Dependency stream: codex-web641907fb stays bundled with the runtime consumer and
its exact module/source/vendor selections. Workspace and configuration each have
one final runtime pin; superseded pin commits are absent from their final series.
Workspace uses the direct nested runtime override; configuration uses confctl
channel dev-workspace, role devWorkspace. Both select 1afca4ab with the identical
content hash. The lead's semantic check found only runtime and codex-web nodes
changed from each new default baseline, with all node names/input relationships
preserved. Extension767dfd58 and all unrelated nodes remain unchanged. Codex must
stay0.163.0. No changes to existing durable ledgers, native protocols or storage
migrations are intended. System and application profile remain separate and ordered.

## Quick verification and documentation

On rebased runtime, `nix develop --command go -C portal test -mod=readonly
./internal/web -run 'Test(ShippedBrowserClientMatchesSessionAPI|ConversationMessageLimitMatchesTheRuntimeContract|BrowserClientIncludesFreeFormOtherInput|BrowserClientShipsMessageAndLifecycleInteractions)$'
-count=1` passed (1.443s test execution). Matching deployment contract passed at
1afca4aba648ff2517b9de31a940767ca198cf85 through the configuration Nix shell.
Configuration Overcommit pre-commit and commit-msg hooks passed; generated
changelog width warnings were retained under repository policy. All final
worktrees are clean, all feature refs published, no default branch modified.

Original full browser/native/package/CI checks passed at the retained old heads.
Their coverage is historical evidence, not claimed as exact-derivation reuse for
the changed baseline. After this review, fresh utility verification will cover
the rebased runtime/browser interaction and exact system/profile preparations.

Owning explanations remain codex-web/docs/reference.md and
dev-workspace/docs/workspace-portal.md. The feature patch is unchanged, so no new
feature prose was necessary. Current baseline deployment/lifecycle guidance and
configuration's docs/operations/workspace-coordination-aitherdev.md remain the
operations references; rollout.md/state.md hold this individual rollout.

## Reviewer selection

No live roster exists. The external parent's original standalone reviewer
/root/optional_questions_review is not reachable/identity-verifiable from this
native collaboration tree; its reports remain retained. Use the installed
default lead_reviewed review-purpose role: gpt-6-astra/xhigh, read-only,
catalog ffaf9deb97720995ad1d662badae7645eba1fede5068eef529c9024efa7e7376,
native behavior dw_cede8406d4e233c6df97d4829d8c32ccad739219a4913021.
Return findings plus explicit whole-branch history/pin consolidation and migration
conclusions. Review directly, without nested agents, edits, tests or deployment.
