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
| dev-workspace | c360567db432eb33fc7633094ec1f0e0489f7039 | 546e513e0555e9d5688f63866cc873c72abb5913 |
| workspace | 09129a4c7da909081a505552cef0467583ad03fa | a17fa69b1c5ebd3f90dbe2c17062d0f27eefea7e |
| vpsfree-cz-configuration | 904b1953087aaa8ac501277338d94da7e35a5ede | 921745489ecc444c0e7050af6dfb8500b9f5c3bc |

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

## Revised review

The complete runtime series is 144638e0 (package), 3ff50d7f (per-worker
setting) and 546e513e (creation). The first two commits are also consumed by
the published per-worker candidate. The original creation implementation was
amended before release and both consumers have a single final pin commit.
Compare the table's entire base-to-head ranges with git diff and git log.

The first review of f9f9fbe5 found three issues. The revised host understands
the new retained creation fields and requires codexDaybreakCreationPolicy 1
on transition targets whenever an opted-in preparation, receipt or active or
ready journal needs it. Preparation validation precedes durable reservation
and attachment ownership. A definitive model rejection unlocks the draft.
CLI checks precede journal creation and its example specifies a usable team.
The protocol reference for maintainers is docs/session-preparations.md.
The native, host, Go, Ruby and browser regression checks passed, including a
real rejected submission and a corrected retry. Two stale RPC doubles from
initial CI run 48799065155 were fixed and both affected tests passed locally.
The deployment contract passed for both revised consumer heads.

The same standalone independent reviewer (gpt-6.2-sol, xhigh) owns the
re-review. The session has no retained lead or reviewer. Focus on the host
reader, transition compatibility, pre-reservation validation, retry behavior,
two RPC fixtures and the whole-branch history and migration inventory.

## Concurrent discovery correction

The review of e4223af5 confirmed the preceding three fixes. It found that
provider lookup held the global upload/creation lock in both HTTP POST
paths. Compare e4223af5 to 546e513e for the correction. The preparation
handler looks up models outside both locks, then checks current identity,
capacity, frozen settings and discovery results under lock. Plain POST
rechecks the slug after discovery, including when discovery failed.
Accepted requests still follow their original replay rules. The Go regression
holds the catalog response open while an ordinary submission claims the same
identity. Both POST paths return the correct conflict after discovery fails.
The admission, recovery and capacity checks and the Playwright creation form
passed again. The final consumer deployment contract passed.
