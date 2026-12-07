# Final narrow closure: provider overview cache

**PASS — the remaining Important finding is closed. No remaining Blocking, Important or Advisory findings at the reviewed scope.** Findings1/2 remain closed as recorded in [347e closure](review-provider-overview-cache-347e080c-closure.md); unchanged full-review conclusions and limits remain those of [the original review](review-provider-overview-cache-9c7e582d.md).

## Direct closure

`portal/internal/web/static/codex-providers.js:154` now sets `catalogFailed=true` only for a nonretryable failure and leaves its existing value untouched on timeout/transport/5xx. Hard 403 therefore remains latched through later transient failure and raw-limit success. `state().failed` still includes that independent catalog flag, preserving the shared admission predicate for named, next and saved retry. A successful current catalog validation clears the flag at line121; actual session-scope retirement clears catalog/raw state at line173. Selection, raw success and transient failure cannot clear it.

The changed actual-helper/actual-handler fixture exercises both 403 → timeout and 403 → 503, followed by delayed raw success. It asserts the hard flag persists, the named reset control stays disabled, invoking its real handler produces **zero confirmations, durable stores and POSTs**, and a subsequent fresh valid catalog clears failure and restores the guarded control. The retained real-handler modes cover next-available and saved-attempt refusal under the same failed-state predicate; no alternate reset handler or guard was weakened.

## Exact evidence and scope

- Complete narrow range `347e080c83ea4bb86fdd40e68c58ee2dbafbfb07..ced7f41c44f607e51f294db3cdbc355a06ab6e6c`: one two-file commit, `portal: latch provider catalog refusal`, 42 additions/18 deletions. Exact parent347e, full tree `98d3741cd62bf01b61efa1180a4ca39a36671720`; worktree/index clean at inspection. Narrow binary patch SHA256 `0d4a7205acddc1615b9251bdd61ab939da89e088698ef1163fd0ef4608a3d9d9`; complete4930..ced7 patch matches `c42fbf5be27b1738ec075fde5e6d46fa4335065741fbaf5e7bb727eecc031004`.
- Updated ready SHA256 independently matches `6bffd2ab41f2de64dc085a80b990c8d24b79f58c94bea8baecae897bbb5dcdb2`. It distinguishes review-fix347e **29/29** from final-closureced7 **27/27, 391.909ms**, plus scoped syntax/diff PASS. These supplied results were accepted without rerunning checks or combining them into a new aggregate claim.
- Prepared recipe/guard/launcher hashes independently match `08799c69281f0be496fc9f1d14d609227840d8336cef35c861bec6681de7119a`, `833d61b13959ca0243b22f4191a3c8043ea9517e5b5f70f277bc0244cf9ed9cb`, `9acdd68d9546c6ee7e5cb66fc00cc63b2b38b054654b0220d88166cf9bca5b96`. Source/tree/parent and recipe bindings select exact DWced7 plus unchanged CW2cd/version/source NAR/vendor through the original pdx/z391 factory. The sourced guard still falls through to the build. All three expected build outputs remain absent.

This direct guard correction introduces no server/cache/seed/docs/template/backend/CW change, migration, obsolete alternate path or repeated dependency/pin/generated stream. Compatibility, owning documentation, helper11/app102, full history and rollback conclusions are reused only at their unchanged scope. All three original Important findings are now resolved; prior failed dispositions/evidence remain historical.

Reviewer reverified from the current same-session roster: **reviewer0 / gpt-6.1-sol / xhigh / read_only**, purpose review, state ready, thread `01a23733-d37f-74d2-9243-b19659110cb5`. No overrides, nested agents, source edits, tests/build/eval/browser/CI/profile or live actions. Chromium, build, selection and live acceptance remain root-owned and unrun; no deployment/CPU/helper/full-upgrade success is inferred.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/
