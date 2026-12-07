# Narrow closure: in-use provider review

**PASS — both Important findings are closed. No remaining Blocking, Important or Advisory findings in this closure.** Unchanged four-lane conclusions and limits remain those of [the original review](review-provider-in-use-3b25f8d3.md).

## Direct closure findings

1. **Pi presentation preserved — general and risk/compatibility.** `portal/internal/web/static/app.js:2205–2209` now suppresses raw fallback only when a catalog exists or the session has `data-native-controls="true"`. Pi has native controls disabled and no catalog owner, so its existing scoped provider label and usage/status remain visible. Codex session overviews still suppress unconfirmed raw fallback. The actual-renderer regression in `codex_providers_browser_test.cjs:622–633` models Pi faithfully with a truthy session slug, `providers:null` and native controls disabled; it asserts both visibility and retained provider/unavailable text. The existing native fixture now declares native controls enabled. The fix adds no provider reads, backend branch or authority path.

2. **Build control flow and final input binding corrected — general and risk/recovery.** The sourced `build-preparation/bound-input-guards.sh` has no terminal exit; successful completion falls through to the launcher's `build_stage=application` and `nix build` at lines 33–34. The launcher binds the refreshed guard digest. The recipe and guards select exact DW `60ae84a983507883efeec10a50f5092c5abc1c97` and unchanged CW `2cd41c4f32b71179eae80ff1f6c2fc749195cb39`, retaining the pdx/z391 inherited factory, CW pseudo-version/source NAR/vendor and existing ancestry assertions. The refreshed receipt retains the rejected original ready/guard/launcher identities and intermediate correction identities explicitly as superseded; it does not relabel them as final inputs.

## Exact evidence and scope

- Reviewed complete additive range `3b25f8d3e23ac4d26d07b68c835751715c5b0192..60ae84a983507883efeec10a50f5092c5abc1c97`: one commit, `portal: preserve non-native provider summary`, two paths, 16 additions/3 deletions. Exact parent 3b25; actual full tree `661d2fe9df983507f6d86126e9c6a94d2f5ebd1d`; worktree/index clean. Narrow binary patch SHA256: `5e82f8a852564051b9aa19478d8cf87a25287e7d297c223ee92f25833a7c3b35`. Complete abbb..60ae patch matches receipt SHA256 `7f1dc34fbf0d1c96b729e20c184155f029b8eb35feed0a11a8fe5121187df70e`.
- Refreshed ready receipt independently matches assigned SHA256 `21bd66e0ad7e573f7c09bc13eb8f7e8d4da8a5c541d88d47227f25071d1ee48b`.
- Final preparation hashes independently match: recipe `649d912257176064bbb37d1ed12e7ea79356a3893fc7055269dea55ae274c57e`; guard `0ab924ba75443b421673587e54adea1ed40a36bc3a86ea9f048f80f2c37e61f5`; launcher `b1bfcdcc17eadbff54cd62c91f21391509b06c675f29354133ef999a986dfb0e`.
- Accepted supplied affected syntax/diff results, provider fixture **51/51, 731.8ms**, asset selector **0.063s**, sourced-guard return and launcher syntax/reachability evidence only at their stated scopes. No checks were rerun.

## Retained conclusions and limits

The correction is proportional and directly addresses the reviewed capability regression. It introduces no abstraction, obsolete implementation path, migration, persisted/API/schema change, dependency/pin/generated update stream or documentation change. The full current package has the original filtering commit plus this narrow correction; inherited history, owning guide, v99 asset selection, abbb spacing/shared-credit line, count/stale/contradiction behavior and operator/CW lineage remain unchanged. No conversion or deployment ordering requirement is introduced; rollback compatibility is unchanged.

`build-only.log`, `build-only-result.json` and `app-root` remain absent. Structural build reachability is not build success. Browser, build, selection and live acceptance remain root-owned and unrun for this package; no CPU, helper or full-managed-upgrade closure is inferred.

Reviewer identity/settings reverified in the current roster: **reviewer0 / gpt-6.1-sol / xhigh / read_only**, purpose review, state ready, thread `01a23733-d37f-74d2-9243-b19659110cb5`. No overrides, nested agents, source edits, test/build/browser/CI/eval or live actions.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/
