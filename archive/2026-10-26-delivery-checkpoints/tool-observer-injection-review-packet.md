# Affected-lane follow-up review

Same requested outcome, settings and four-lane risk context as tool-observer-review-packet.md. Review only the changed native policy application and new baseline interaction, plus final series/pin identities. Earlier pending-v2 finding fixed narrowly (tool-observer-review-disposition.md).

Authenticated native smoke proved unsubscribe does not unload promptly. Official App Server docs https://developers.openai.com/codex/app-server document a 30-minute no-subscriber grace period. The original unload loop is removed. Existing pinned client already uses thread/inject_items developer messages for headless bootstrap; observer refresh now retains the idle/retry guards, activates its same thread/settings, and appends its replacement policy as a developer message before saving roster instructions. No inference, native close, archival or daemon restart. A lost response/save may cause the identical bounded policy to be appended again; accepted harmless repetition rather than a new migration journal. Custom policy untouched.

Native smoke with isolated CODEX_HOME copied private subscription login (removed with fixture) passed: same native thread/history, actual commandExecution calls and exact random file value not provided in prompt. Earlier unauthenticated attempts failed 401 before testing the feature; the corrected authenticated unload prototype revealed the real 30-minute behavior. Native developer-item prototype then passed (tool-observer-native-injection.log). Focused full TestProgress suites pass with final injection path (tool-observer-injection-quick.log). No new verification framework.

Session-UI d08c8f9c and workspace 116671cb3 are now merged default baselines and their machine claim released. Ours was cleanly rebased; range-diff is identical for observer before the narrow injection change. Preserve those deployed UI/retry fixes. Configuration origin baseline also freshly fetched. Native version/provider and all unrelated dependency inputs unchanged.

Update final report tool-observer-injection-review.md. Read-only; same verified reviewer/settings, no nested agents or builds. Explicitly assess native protocol/persistence/idle contracts and whether the small change introduces any new material risk. Do not repeat unrelated review lanes or ask for generic test campaigns.

## dev-workspace

/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-26-delivery-checkpoints/dev-workspace
Base d08c8f9c62f7afce5f21ef4c43ff1a7e0c2d7a48
Head 7e6d7c9cdb3388ab7abc720c034c15c21afbd686

7e6d7c9c progress: inspect session sources with a compact observer brief

docs/dev-sessions.md                             |  29 +++--
 portal/internal/progressobserver/instructions.go |  22 +++-
 portal/internal/repository/progress.go           |  89 -------------
 portal/internal/repository/progress_test.go      |  62 ----------
 portal/internal/web/progress_evidence.go         | 139 ++++-----------------
 portal/internal/web/progress_evidence_test.go    | 151 ++++++++++++++++++-----
 portal/internal/web/progress_observer.go         | 130 ++++++++++---------
 portal/internal/web/progress_observer_test.go    |   9 ++
 portal/internal/workspacecodex/progress.go       |  28 +++++
 portal/internal/workspacecodex/progress_test.go  |  93 ++++++++++++++
 10 files changed, 371 insertions(+), 381 deletions(-)

## workspace

/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-26-delivery-checkpoints/workspace
Base 116671cb38abc463c85af7478efd6718c3054c65
Head c00fa4b3b36b41666d4c9210b6ae730bc83e27a4

c00fa4b3b inputs: select the tool-driven progress observer
7fafbbfea policy: let observers inspect session sources on demand

config/agent-teams.nix |  2 +-
 docs/agent-teams.md    | 20 +++++++++++---------
 flake.lock             |  8 ++++----
 flake.nix              |  2 +-
 4 files changed, 17 insertions(+), 15 deletions(-)

## vpsfree-cz-configuration

/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-26-delivery-checkpoints/vpsfree-cz-configuration
Base 45334601b2da0a5aec7f2310fe112f54d29a4059
Head 880a6253f8d6cc1368e633f936b174792e86bff7

880a6253 inputs: set devWorkspace to 7e6d7c9c

flake.lock | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

No migrations in any range. Runtime remains one behavior/test/doc commit; workspace one policy/doc and one pin; configuration one generated pin. No repeated update streams or obsolete unmerged iterations.
