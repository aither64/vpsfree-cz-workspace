# Narrow closure: provider overview refresh safety

## Remaining finding

**Important — risk/recovery; finding3 is only partially closed.** In commit `347e080c83ea4bb86fdd40e68c58ee2dbafbfb07`, `portal/internal/web/static/codex-providers.js:154` assigns `catalogFailed = countScope ? !retryable : true`. After a successful catalog/raw account read, a 403 correctly latches failure and late raw success alone cannot clear it. However, a subsequent explicit catalog refresh that times out or returns 5xx sets `catalogFailed=false` without any successful catalog read. The retained raw account may still have `canReset=true`, so `state().failed` becomes false and the existing named/next/saved-retry handlers regain admission from the old catalog snapshot. The final server remains authoritative; no authorization bypass is claimed.

Keep the hard catalog/admission failure latched across later transient failures and late raw success; clear it only after successful current catalog validation or actual scope retirement. The existing successful-catalog path already clears it. Add a 403 → 503/timeout → late raw success case proving no confirmation/store/POST for named/next/saved retry, then successful-catalog recovery. This is the remaining part of original finding3, not a broader mechanism request.

**Disposition:** findings1 and2 closed; finding3 partially fixed with one remaining Important issue. No Blocking or Advisory findings. No unconditional PASS for head347e.

## Closed findings

- **Finding1 — cold transient retry:** retryable errors are now classified independently of `confirmedMemberCounts`; no-seed timeout/5xx schedules the 2s due attempt while retaining no fabricated display. Focused clock cases inspect the actual helper and cover due-time success.
- **Finding2 — invalidation ordering:** `memberCountsEpoch` fences both accepted responses and catches. Explicit invalidation increments it, cancels/drops only `catalogRead` and clears count loading/state. A requested refresh starts a new GET. Raw provider reads/cache/generation remain untouched. Existing identity/pointer checks prevent the old finally from clearing the newer gate. The delayed-known fixture verifies abort, new GET, old-reply rejection/no rearm and fresh acceptance.
- **Finding3 partial correction:** `state().failed` now includes the independent `catalogFailed` flag. The helper regression proves 403 survives late raw success; the real-handler modes prove failed-state refusal for named, next and saved retry with no confirmation/new store/POST. The sequence above remains uncovered.

## Exact scope and prepared inputs

Complete narrow range `9c7e582d974433a1f7e63b5f7b5418baf8835763..347e080c83ea4bb86fdd40e68c58ee2dbafbfb07`: one commit, two files, 91 additions/15 deletions; exact parent9c7e, full tree `074a70f9a4b6e916fffb996a9b90f0532a234cb1`, clean worktree/index. Narrow binary patch SHA256 `06d3e0389eedd23d26ea1d3f058ad46f3809da6ad1f32b5c740c81f9d84185ac`; complete4930..347e patch matches receipt `aea7b91a45a98545dcda15702898964c69e32e54a7e20ba91746714d6ca32f5f`.

Ready SHA256 independently matches `71d6c12cc65c7565877612364402536f332099f1edba2f879b98bb17a3dd1c38`. Final recipe/guard/launcher hashes match respectively `dc9ed3af52ca120eec04e8abfa573d2640d203942507d8c80730f48f8243bce5`, `91dc88c01e1ba4a5532b68ac6e36c94681a86c2a63ac5dbae0dc07de2f91ffb2`, `324e7c011267473641cac1f53ee3570f14a9877fd6d1ec0bbad2d91e5940ed7d`. Recipe and guard bind exact DW347e/CW2cd and unchanged version/source NAR/vendor through the original pdx/z391 factory. The sourced guard still falls through to the build. All three expected build outputs remain absent.

Accepted supplied changed selector **29/29, 398.578ms**, changed helper/fixture syntax and diff evidence only at that scope; no checks rerun. No server/cache/seed/docs/template/backend/CW or persisted-state changes occur in this narrow correction. No migration, obsolete alternate path or repeated dependency/pin/generated stream is introduced. Unchanged full-review findings/conclusions, compatibility and Chromium/build/deployment limits remain those of [the original report](review-provider-overview-cache-9c7e582d.md).

Reviewer reverified from the same-session roster: **reviewer0 / gpt-6.1-sol / xhigh / read_only**, purpose review, state ready, thread `01a23733-d37f-74d2-9243-b19659110cb5`. No overrides, nested agents, source edits, tests/build/eval/browser/CI/profile or live actions. Root owns disposition and further source/build/activation work.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/
