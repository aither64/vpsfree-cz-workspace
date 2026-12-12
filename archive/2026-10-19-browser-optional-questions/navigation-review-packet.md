# Committed follow-up review: defaults and question navigation

The user requested recommended answers selected by default (Other was selected),
clickable question icons at the top of the carousel and arrows replacing Back/Next.
All intended changes are committed and quick checks passed. Review the affected
General, Architecture/repetition, Scope/proportionality and Risk/compatibility
lanes under /home/aither/.codex/skills/mandatory-change-review/SKILL.md. Read those
references and repository AGENTS before reviewing. Remain read-only, perform
review directly, no nested agents or long tests. Runner captures final response.

Initiative 2026-10-19-browser-optional-questions, workspace root
/home/aither/workspace/ai/vpsfree.cz. Same initiative/worktrees and docs as your
prior review. Retain gpt-6-astra/xhigh saved settings; no roster member exists.
Risk High because initial browser draft state and coordinated live deployment
are affected, although the change is bounded and uses existing schema/API.

Exact current base/head/full series: navigation-final-inventory.json in this
tracking directory. Full final diffs: navigation-{project}-final.diff for all four
projects; since-deployed diffs isolate this follow-up. Prior accepted review:
compact-focus-review.md and compact-review-reconciliation.md. Old exact deployed
heads remain published in each repository as
2026-10-19-browser-optional-questions-before-navigation. Review whole-branch
history and migration lineage explicitly while reusing unchanged prior review.
No migrations or wire/schema change. Codex stays0.163.0. No native lifecycle,
archive or naming source behavior changed from your accepted final review.

Shared owner: codex-web/conversation/assets/questions.js and conversation.css.
Both mounted conversation.js and portal/static/app.js consume it with refreshed
asset query keys. Initial untouched empty drafts select a suffix (Recommended)
option, otherwise first. Explicit structured Other, custom legacy text, choices,
answers and uncertain exact attempts are retained. Navigation adds compact
numbered circle buttons keyed by question ID, arrows with accessible labels,
current-step indication and focus recovery for removed navigation buttons.
Existing collapse/draft/neighbor semantics remain. Many icons scroll horizontally.
No automatic send and no new callback/public signature or persisted fields.

Tests: helper contracts cover default/reload/explicit Other/legacy text/retry.
Rendered portal fixture covers initially checked recommendation/send enabled,
arrows, direct question jumps, draft preservation and simultaneous external
removal/focus plus explicit blank Other reload. Browser tests are not yet run.
Quick evidence navigation-quick-checks.md. New Go vendor hash is computed from
owned go mod vendor scratch and will be independently checked by Nix build.

History: helper compact UI owning commit amended; no obsolete follow-up commit.
Runtime helper flake/Go/vendor update consolidated into its first dependency
commit; UI/cache/fixture/doc changes folded into the owning compact portal
commit. navigation-runtime-reconstruction.json proves identical final tree.
Workspace has one final runtime pin commit; config has one final channel pin.
Config update used declared confctl channel, then consolidated its repeated pin.
Generated changelog intentionally corrected to actual predecessor6ab3b48f and
full actual runtime range. navigation-config-reconstruction.json proves same tree.
No default branch history rewritten, exact deployed refs retained. Confirm these
history/pin/migration conclusions explicitly for the final whole branch.

Docs updated: helper docs/reference.md, runtime docs/workspace-portal.md.
Bounded design/verification brief is the follow-up section in plan.md; current
state.md tracks phase. Rollout evidence remains separate in rollout.md. Old
accepted Advisory about external last-question removal while focused on the
collapsed bar remains unchanged; do not demand unrelated work.

Deployment authorization persists in deployment-authorization.md and prior user
conversation. Matching config system then workspace user profile, no reboot,
under reservation90fb300f. Never mutate live sessions/worktrees or replay the
reported testing message. No default-branch integration or reservation release.

Return findings by severity with actual final heads, affected behavior/consumer
compatibility and explicit full history/pin/migration conclusion. If no blocking
findings say so. Do not edit code, tracking or report files yourself.
