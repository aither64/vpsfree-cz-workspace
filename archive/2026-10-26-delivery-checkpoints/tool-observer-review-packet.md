# Tool-driven observer final review packet

User asks for small prompts, ordinary tools, targeted source inspection and working existing observers. Accepted plan includes application-only aitherdev deployment and one existing observer check. No merge authorization for this follow-up.

Read AGENTS.md and applicable procedures plus mandatory-change-review and all four lane references. High risk: persisted stock policy replacement and native unload/resume protocol; retain same reviewer gpt-6.1-sol/xhigh. Tracking-only session has no managed lead/roster (team list confirms no valid lead), so reuse independent standalone /root/delivery_review. Review directly; no nested agents.

Acceptance: compact context independent of plan/state/transcript volume; tools actually work after retained stock policy refresh; same thread/history/model/effort/custom policy preserved; no idle wake, manual/retry interference or daemon restart; v3 does not reject inspected judgments because initial evidence was incomplete. Preserve pre-v3 pending settlement.

Runtime owns observer scheduling and narrow workspacecodex refresh, using pinned codex-web RequireThreadIdle and native unsubscribe/resume. Workspace supplies catalog policy and composed package; configuration supplies matching devWorkspace selection. Extension, native Codex and unrelated pins unchanged. No public API or schema changes, no migrations in any repository. Optional old private schema-1 fields remain tolerated; pre-v3 pending checks retain old semantics. Forward-only package recovery remains unchanged.

Non-goals: full code review each observation, evidence framework, generic policy migration, custom-policy override, system/provider/native upgrade. Old packet-only Git helper/tests removed. Temporary fixture fixes folded into runtime commit; earlier released histories stay merged. One final pin per repository; no redundant unmerged update streams.

Quick checks passed in Nix: portal go test -mod=readonly ./internal/web ./internal/progressobserver ./internal/workspacecodex -run TestProgress -count=1 -v. Normal six-member prompt is 2617 bytes with oversized source contents excluded. Stock/custom refresh, retry/manual deferral, failed-refresh retry and warm native policy modeled. Catalog evaluation max instructions 3996 < 4096; whitespace and deployment matcher pass. Native smoke and composed build pending after review.

Docs: runtime docs/dev-sessions.md; site docs/agent-teams.md. Design/plan/state in this tracking directory; old release records below are historical. Application recovery through guarded forward switch. Local operator trusted per runtime AGENTS.md.

Assess complete branch history/final diff, all four lanes, explicit no-migrations and no-repeated-stream conclusions. Focus on actual contract defects; keep findings proportional. Save report to tool-observer-review.md only (no code edits).

## dev-workspace

Path: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-26-delivery-checkpoints/dev-workspace
Base: f8b94441a6b5066973a72284955b793b301c60ac
Head: 30411e02ffedd769e95ec3666ea0b91aa3c84f7a

```
30411e02ffedd769e95ec3666ea0b91aa3c84f7a progress: inspect session sources with a compact observer brief
```

```
docs/dev-sessions.md                             |  27 +++--
 portal/internal/progressobserver/instructions.go |  11 +-
 portal/internal/repository/progress.go           |  89 ---------------
 portal/internal/repository/progress_test.go      |  62 ----------
 portal/internal/web/progress_evidence.go         | 139 ++++-------------------
 portal/internal/web/progress_evidence_test.go    | 112 +++++++++++++-----
 portal/internal/web/progress_observer.go         | 124 +++++++++-----------
 portal/internal/web/progress_observer_test.go    |   9 ++
 portal/internal/workspacecodex/progress.go       |  45 ++++++++
 portal/internal/workspacecodex/progress_test.go  |  89 +++++++++++++++
 10 files changed, 325 insertions(+), 382 deletions(-)
```

## workspace

Path: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-26-delivery-checkpoints/workspace
Base: 0278f46318398c15d14759e1c6d9e9ac05b4ab5a
Head: de4a6fe0697a615bbeb2632bac4bb23474a33bd4

```
de4a6fe0697a615bbeb2632bac4bb23474a33bd4 inputs: select the tool-driven progress observer
d2ec7f2a463a7db99a1f3b066de5d80c6548e86a policy: let observers inspect session sources on demand
```

```
config/agent-teams.nix |  2 +-
 docs/agent-teams.md    | 20 +++++++++++---------
 flake.lock             |  8 ++++----
 flake.nix              |  2 +-
 4 files changed, 17 insertions(+), 15 deletions(-)
```

## vpsfree-cz-configuration

Path: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-26-delivery-checkpoints/vpsfree-cz-configuration
Base: 45334601b2da0a5aec7f2310fe112f54d29a4059
Head: 2d919470ad3c4091a5c853b5676c06290784eafe

```
2d919470ad3c4091a5c853b5676c06290784eafe inputs: set devWorkspace to 30411e02
```

```
flake.lock | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)
```

Workspace remote master is df4eeb633; extra baseline 0278f4631 is tracking-only archival. Inspect that baseline commit as needed, without treating it as observer feature code. Runtime behavior/tests/docs form one functional commit; workspace policy/docs form one commit plus one mechanical pin; configuration only generated pin, hooks passed.
