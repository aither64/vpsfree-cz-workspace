**Advisory — Configuration commit retains a superseded predecessor in its changelog.** Commit `46187dec` says `devWorkspace: 8183559c -> 2a4e48ef`, but its parent actually selects `2483b4eb`. The [lockfile change](/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-16-portal-session-request-fix/vpsfree-cz-configuration/flake.lock:126) is correct. Correct the generated changelog’s predecessor/range to describe the consolidated upgrade accurately.

No Blocking or Important findings remain. The previous Important finding is resolved: `377796eb → 5daae414` adds exactly the missing `thread/read` specimen, with no implementation change. Prior architecture, scope and implementation conclusions remain applicable.

The independently inspected complete own and target-relative series match [initial-metadata-heads.json](/home/aither/workspace/ai/vpsfree.cz/work/2026-10-16-portal-session-request-fix/initial-metadata-heads.json):

| Repository | Base | Sole unmerged commit |
|---|---|---|
| codex-web | `a0561fad` | `5daae414` |
| dev-workspace | `2483b4eb` | `2a4e48ef` |
| configuration | `29a9589f` | `46187dec` |
| workspace | `dc932cb8` | `b6a62d27` |

All four worktrees are clean and match their local published-branch refs. **History is consolidated:** one logical commit per repository, no superseded pin commits or obsolete implementation paths in the final series, and no redundant repeated-update streams. Previously integrated UI/allowlist history is preserved.

**Exact input composition is consistent.** Runtime Go/Nix selections identify library `5daae414`, with its matching pseudo-version and updated vendor hash. Both consumers select runtime `2a4e48ef` with identical locked hashes; their recursively resolved runtime graphs match the runtime’s own lock. Only the intended runtime/library nodes change. Extension `767dfd58`, sibling nodes, follows paths and channel mapping remain unchanged.

Runtime creation code is byte-identical to reviewed `2483b4eb`. Its durable first-submission guard remains intact. **No migrations:** migration lineage is empty, with no new state formats or transitional compatibility stream.

Recorded library package checks and native Codex 0.163 metadata-before-turn regression passed at `5daae414`; library CI `38956713625` is recorded successful. The superseded runtime failure matches the corrected corpus-count issue. Runtime CI `38957142725`, final consumer package, exact-host and consumer acceptance remain pending. Original-release successes do not verify these new heads.

The stopped `ubuntu-container-build` request still needs separately scoped, proof-based recovery; ordinary retry remains conservatively blocked. Deployment must precede merges, and codex-web integration needs its separately scoped authorization.

Frozen original evidence hashes remain unchanged. No edits, tests, activation, retries, session mutations or nested agents were performed.