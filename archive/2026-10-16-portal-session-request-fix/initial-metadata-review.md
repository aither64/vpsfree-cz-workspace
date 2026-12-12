**Important — New RPC call is missing from the protocol corpus.** In commit `377796eb`, [client.go:5235](/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-16-portal-session-request-fix/codex-web/codex/client.go:5235) adds a `thread/read` call without updating `test/codex_protocol_contract.py`. There are now ten implementation call sites but nine corpus entries. The validator requires exact counts, and [flake.nix:24](/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-16-portal-session-request-fix/codex-web/flake.nix:24) runs it before packaged Go tests. Packaged verification will therefore fail. Add the corresponding request specimen to the corpus. This conclusion comes from source inspection; I did not run the check.

No other findings across general, architecture, scope and risk lanes.

The generic behavior belongs in codex-web. The new path requires the caller’s first-submission grant, a complete empty turn page, and matching fresh idle root metadata. Matching initial history returns without resubmission; conflicting, partial and unknown-outcome cases remain blocked. Turn options remain confined to the initial submission. `HistoryMaterialized` and persistent formats are unchanged, and the reference documentation explains the revised contract.

The runtime `2483b4eb` consumers are compatible: creation holds its existing lock, durably publishes `initial_goal_attempted` before invoking the helper, and grants first submission only when that flag was previously false. Existing thread identity, retained team settings and recovery ownership remain enforced.

**Additional recovery work remains for the user’s failed request.** Its old attempt already consumed the grant. Ordinary retry passes false and will still reject its metadata-only history. Deployment alone will not recover that session. Completing it requires a separately scoped recovery path proving the original submission was never accepted while preserving its goal and team identity. Empty history alone must not justify clearing the attempt marker or resending.

**Whole-branch history is clean:** the complete `a0561fad → 377796eb` series contains one focused commit covering implementation, regressions and documentation. The worktree is clean and matches its local published-branch ref. No obsolete unmerged approach or repeated dependency-update stream remains. Original integrated runtime/UI history is preserved.

**No migrations.** Migration lineage is empty; no journal, schema, ledger or persisted-history conversion is introduced.

Reported focused checks passed. Packaged verification, the native `SetName` regression, final consumer pin/artifact checks and successful end-to-end portal creation remain pending. Previous rollout results do not verify this follow-up.

No edits, tests, deployment, session mutations or nested agents were performed.