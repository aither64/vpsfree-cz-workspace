# Daybreak at session creation

The operator selects an unchecked checkbox on New session, beside Sensitive,
to start the lead and selected team with Daybreak. Each worker keeps its own
provider, model, effort, instructions and policy. Cover initial requests,
interrupted starts, retries, old receipts, Pi forms and later roster changes.
The creation selection is limited to the initial workers. Existing settings
provide the operator's per-worker control afterwards.

## Commits

| Repository | Base | Final head |
| --- | --- | --- |
| dev-workspace | c360567db432eb33fc7633094ec1f0e0489f7039 | f9f9fbe542e4df7fa705e7ea03ffb1619292bf0b |
| workspace | 09129a4c7da909081a505552cef0467583ad03fa | 28f10018751691b383a2a2271cc08a8b5e4b7c81 |
| vpsfree-cz-configuration | 904b1953087aaa8ac501277338d94da7e35a5ede | 62e66d3e7d142e90ec5695be25f35b17001035b6 |

All three trees are under worktrees/2026-12-11-daybreak-new-session/.
The runtime series comprises Numtide Codex 0.175.0, manual worker selection
and then the creation checkbox. Its first two commits and the matching
codex-web head 9a4c299e were reviewed in the predecessor initiative
2026-12-11-daybreak-codex-update. Each consumer has one generated pin update
from its default branch. The predecessor branches remain published separately.

## Review and verification

High risk because requests, receipts and native thread settings persist across
restarts. Use the general, architecture, scope and compatibility lanes. Assess
the entire series and pin history. The local host operator is trusted and the
browser request is untrusted. There is no database or batch state migration.
The browser's opt-in draft uses envelope 6. Older readers reject it. Readers
must preserve old Codex and Pi formats. The creation flag is omitted when
unchecked. Earlier packages cannot continue a new opted-in creation.

Quick checks passed for the real creation form, Pi switching and attachment
recovery, posted form parsing, Ruby journals and retries, native team settings,
catalog rejection and worker recovery. A Codex 0.175 loopback App Server
received daybreak_blue on the first goal with gpt-6-sol and high effort.
The two consumer pins passed the deployment contract. The Pi browser fixture
advertises its projected Solo model so the upload regression can submit.
The operator how-to is dev-workspace/docs/codex-providers.md.
Changes to automatic refusal handling, production activation and default
branch integration are outside this checkbox delivery.
