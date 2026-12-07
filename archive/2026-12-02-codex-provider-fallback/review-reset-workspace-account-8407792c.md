# Review: reset eligibility for the workspace account

**PASS — no Blocking, Important or Advisory findings.** All four lanes covered. Risk **HIGH** because eligibility governs consumption of banked reset credits and exact-account retry/recovery.

## Scope and evidence

Reviewed exact additive `a69f3f3ab971d04fdd5dc94c37f1ff70c8dd6696..8407792c866fa7ad5131860ddb2862b20a4ec241`, parent a69, tree `5ff3501b3b4f0eb7e086f2e3268f9a3a46614cf5`, plus the complete `abbb6e91b9b7c663c379e0385c8588668b085a63..8407792c866fa7ad5131860ddb2862b20a4ec241` series/final scope. Head, parent, tree and clean index/worktree matched. Narrow binary patch SHA256 independently matched `9c03a1aa8e9d80d1cc159a101d4ce0b96c415faea9a4dd47ae2fe414a85c3cb1`; full patch matched `f435bbf9c9855ff6955edc84bbe6b2fa0aaaa452f6d6b600bf3cfe7d551e848d`.

Read `design.md:7577`, the refreshed ready receipt and complete unrun recipe/guard/launcher. Reused the literal unchanged findings and conclusions from [the original four-lane review](review-provider-in-use-3b25f8d3.md) and [60ae closure](review-provider-in-use-60ae84a9-closure.md); independently inspected intervening a69 and the reset delta. Mandatory skill/lane and applicable workspace/repository guidance remain unchanged from those reads.

Reviewer reverified from the current same-session roster: **reviewer0 / gpt-6.1-sol / xhigh / read_only**, purpose review, state ready, thread `01a23733-d37f-74d2-9243-b19659110cb5`. No overrides, nested agents or source authorship.

## Correctness, compatibility and authority

Production changes are confined to the two eligibility comparisons in `portal/internal/web/static/app.js:2059` and `:2121`, changing session-scoped `catalog.active` to workspace-scoped `catalog.default`, with explanatory comments. The unchanged `providerSessionView` sets `Default` from workspace `state.Active` and independently resolves session `Active`; unchanged `loadProviderLimits` permits reset only for the active workspace subscription and nonreserved operation. The correction aligns the UI with that existing backend contract.

A present catalog with missing/mismatched default refuses a valid raw provider ID; it never falls back to active, selected-member route, count or sidebar membership. The no-catalog legacy path remains. Raw `canReset`, successful-read status, exact preview/raw/admitted provider, snapshot identity, account scope, current dialog/revision, conversation/thread/generation context, native capability and reserved-operation guards are retained. The renderer and event-time admission both use the same corrected account rule.

Named/next redemption still checks credit validity and freezes primitive account/credit input before asynchronous lock/confirmation waits. The unchanged reset helper reloads durable state under the origin lock, requires confirmation/storage, saves one request ID before POST, retains uncertain attempts, and retries the original ID/account/credit without creating a second attempt. Saved-attempt UI still requires exact account and current context. The unchanged server retains transition/provider admission, subscription/operation validation, reset mutex, fresh native account comparison, original request/credit and post-attempt read invalidation. Browsing another provider cannot retarget a saved intent.

## Architecture, scope, history and documentation

This is the smallest conventional scope correction; it adds no reader, cache, abstraction, backend/protocol/CW/count/sidebar/scheduler behavior or settings change. Existing shared/reset helpers remain owners of coordination and recovery. No provider-name inference or duplicate reset mechanism is introduced.

The complete current series has four commits: 3b25 in-use filtering; 60ae supported Pi-summary correction; a69 browser-fixture alignment with the confirmed one-card subset; 840 workspace-account reset eligibility. The narrow corrections are separately inspectable and leave no obsolete alternative runtime implementation, protocol or compatibility path. The a69 diff removes the contradictory two-card expectation while preserving the authoritative one-card assertion, first-card spacing, wrapping/separator and unused-provider dialog checks. There are **no migrations**, state conversions, dependency/channel/input updates, generated-artifact streams or redundant pin streams. Abbb/a69 and these package checkpoints are unconsumed; profile338/DW2a68/CW2cd remains the supplied deployed recovery boundary. Unchanged earlier operator, composer, timing, sealed-parent and action lineage conclusions remain at their previously verified scope.

`docs/worker-provider-settings.md:62–64` is the appropriate existing user reference, reachable through the README/provider guide. Its concise workspace-subscription account clarification matches the code and preserves confirmation, account checks and recovery; no execution evidence is presented as product reference. Existing reset/partial-expiry/unsupported-adapter and recovery instructions remain. No new operation, KB page, screenshot contract or documentation destination is needed. All app entry templates and the asset fixture advance together to **v100**; unchanged module/CSS/reset-helper bytes need no new versions.

## Verification and prepared deployment limits

Accepted supplied affected syntax/diff results, combined provider/reset Node **63 tests, 0 failures, 788.5ms**, and exact Go origin/account/idempotency, invalidation and asset selectors **0.098s**, only at those scopes. Inspected actual extracted-handler tests: mixed-default named/next/frozen and saved retry, matching-default and legacy paths; missing/mismatched default, absent raw capability, reserved operations, provider/account/context/revision/generation/read/expiry refusals. Original reset-helper storage, multi-tab lock, uncertain outcome and duplicate-click coverage remains. The browser fixture now explicitly selects the workspace subscription under session `active=pool`, retaining stale-handler, other-provider, lost-response reload/retry and exact-attempt assertions. Its prior missing-Playwright environment failure is retained, not counted as browser success.

Ready receipt SHA256 independently matched `19f63b24285a53282f6ca646245612b472e7680549f9d074212a6ea07e5597cc`. Prepared hashes matched: recipe `97bb7319d685fb9496585bfcf2dcfef3967a3ed6e24b1b6e8968cc398e44d8a3`; guard `419cd95b28b896b51d3c1a773989457c88ea1f772bf2dc666b6ec6a4ea4f5ee5`; launcher `cd1b352f7557182b73fa93d51587016cd0df070331045141d4011cd6a7b9ba9e`.

Recipe/guards bind exact DW840 and unchanged CW2cd/version/source NAR/vendor through the original pdx/z391 factory. The guard has no terminal exit; application/build follows successful sourced guards. Superseded receipts retain their rejected/historical identities. `build-only.log`, `build-only-result.json` and `app-root` remain absent. Wire requests and saved attempts are unchanged, so old/new clients and rollback require no data conversion; rollback restores the old eligibility limitation without clearing attempts.

No checks, tests, eval, CI, browser, build, live reads or reset/native actions were run by this reviewer. Root owns affected Chromium, build, selection and live acceptance. No deployment, CPU, helper/full-upgrade, merge, release or lifecycle success is inferred.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/
