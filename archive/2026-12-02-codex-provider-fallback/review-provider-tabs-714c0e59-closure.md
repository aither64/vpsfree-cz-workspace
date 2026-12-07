# Narrow review closure: provider tabs

**PASS — both Important findings and the Advisory are closed. No remaining
findings in this affected range.**

Directly inspected
`a5a9d217433bd6e60c0b0a6b17ef816f0e9c252d..714c0e598baf4ed1f95bbd70eaa8acc5c757c212`,
tree `0e952154bea3c7a95106a825ffc2af867db03d75`. Exact head/parent/tree and clean
worktree/index match. One additive review-fix commit,8 paths,30 additions/
13 deletions. Computed patch SHA256 matches
`c336256e6a87ca10dfbf369c2e1850ba0c07d8a23a6508d31436d991537c28f5`.

- **Important1 closed:** `static/app.js:1986` now requires a session/current
  thread and proved providerInfo thread before assigning the Selected member
  marker. Global/unproved limits still render, with no marker. Wrong old-route
  replies remain rejected. The actual-renderer regression starts on the index,
  proves global limits remain visible without member authority, then proves a
  scoped member route still acquires its correct marker.
- **Important2 closed:** `static/codex-providers.js:123` checks finite seconds
  and finite Date.getTime after conversion. Unrepresentable reset epochs become
  null, so the existing renderer omits the reset row while retaining the meter.
  Helper and actual-renderer regressions cover the out-of-range value without
  throwing.
- **Advisory closed:** `web/codex_providers.go:294` now hashes only package,
  runtime incarnation and observation identity. Binding revision remains an
  independent monotonic field. The producer assertion fixes that stable identity
  contract; the retained consumer regression check can now operate as intended.

Inspected supplied focused evidence: provider Node suite51 tests/0 failures,
targeted `TestProviderMemberCountsOptionalScope` and asset-version Go checks PASS,
plus syntax/diff-check PASS. These are existing results, not reviewer executions.
All three app.js consumers select v95 and all three provider-module imports
select v9. Asset changes are confined to serving these corrected bytes.

This is the requested mechanical closure under mandatory-change-review's narrow
remediation rule. All unchanged all-four-lane conclusions and outstanding limits
in [the original report](review-provider-tabs-a5a9d217.md) remain at their prior
scope; no whole-source or history audit was repeated. No new migration, persisted
format, dependency/pin stream, authority/effect behavior or documentation change
is introduced by this correction. Build, mounted-browser, activation and live
acceptance remain root-owned and unproved here.

Reviewer0 identity reverified: ready/review/read_only, saved
`gpt-6.1-sol`/`xhigh`, actual thread
`01a23733-d37f-74d2-9243-b19659110cb5`. Independence/settings retained; no nested
agents or source edits. Only this report was written. No tests/build/eval/
browser/CI/profile/live/native/deployment action ran.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/)
