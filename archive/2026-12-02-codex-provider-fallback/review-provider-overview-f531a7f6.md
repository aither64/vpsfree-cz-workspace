# Independent final review: quiet provider overview

**Important — general/test integration: update the extracted composer fixture.**
Commit `f531a7f6bcab0c90a5e7096b83f30d2a8f8a6103` adds
`bindSelectedMemberProviderRoute()` to `static/app.js:6318` inside renderThread.
`portal/internal/web/composer_handoff_contract_test.cjs:68` extracts that exact
prefix, but its context at lines24–52 does not define the new collaborator.
The existing changed-thread case at line446 invokes observeThread from
thread-1 to provider-current-child, so it reaches a ReferenceError before the
original stale-page/receipt assertions. The standalone maintained Go entry is
`TestComposerHandoffRetainsOriginalIntent`.

Update this existing fixture with the faithful new marker collaborator or its
extracted owning helper; preserve all changed-thread, worker-generation and
receipt assertions. Verify through its established focused check. No production
workaround, broader harness or repeated provider suite is needed. This finding
is established by the source/extraction trace; no check was run by this reviewer.

No other Blocking, Important or Advisory findings. Source presentation, scope,
compatibility and declared-input conclusions below pass subject to this fixture
correction. The initial alert49e654fa was acknowledged by the connector. Correction
to that alert's scope: browser_contract_test imports composer_retry, which reuses
this fixture, but does not itself call this changed-thread branch. The definite
failure path is the standalone composer handoff contract, not a claimed observed
aggregate failure.

## Identity and exact scope

All four mandatory lanes applied directly at MEDIUM risk. Read the review skill
and all four references; applicable workspace/repository guidance and prior
unchanged reads retained. Verified reviewer0 ready/review/read_only, saved
`gpt-6.1-sol`/`xhigh`, actual thread
`01a23733-d37f-74d2-9243-b19659110cb5`. Initiative/roster match. Independent,
no settings override, source authorship or nested reviewer.

Complete new-package range
`0587a74aad558b4e17dfd409ce9c100cbd6c0e6d..f531a7f6bcab0c90a5e7096b83f30d2a8f8a6103`,
tree `458ba0aa52ff5c22ea4598a5901cbd5c4c62ca21`, one commit/10 paths,
129 additions/144 deletions. Exact parent/head/tree and clean index/worktree match.
Computed binary patch SHA256 matches
`75b288d64338eb7488cf857ac8f0ae5a8b68fb4e2f528d6d682c8e89201df6af`;
ready receipt matches
`e4e1f64f6a69bbc8bca2cbe0fa19ef09ed39815738f96d0fd9bd191fa419a1dd`.

## Four-lane conclusions

- **General:** All configured providers render together in stable catalog order
  as noninteractive keyed sections. No tab roles, selection/manual-activation
  state, hidden alternate panels or per-provider details controls remain.
  Known remaining percentages/meters, same-window reset time, quantity facts,
  explicit zero/no-credit/unlimited values and selected-member marker remain.
  Empty credit objects no longer fabricate No credits. Missing value rows are
  omitted; real provider limits failures retain their separate stale/error text.
  Count loading/failure banners are removed exactly as requested; absent counts
  stay absent and last-confirmed same-scope counts stay with the existing reader.
- **Architecture/repetition:** This removes presentation state rather than
  introducing another owner. Provider catalog/cache/admission/count/limits/reset
  readers and transactions are byte-unchanged. The heading information icon is
  the sole details affordance and its existing labelled selector still chooses
  exact provider details. Rendering the overview never selects a provider or
  mutates assignment. Marker provenance and old-route rejection remain; current
  thread replacement now clears the marker before awaiting the new route.
- **Scope/proportionality:** The small overview restores the requested pre-tabs
  visual conventions: simple name/percentage rows, quiet secondary text, subtle
  separators and plain credit/reset spans. It removes transient count-status
  layout and duplicate buttons without another UI framework, polling mechanism
  or height-measurement system. Stable metadata space keeps marker movement
  from conditionally adding a row. New metric content may naturally resize.
- **Risk/compatibility:** Quiet ellipsis trigger retains Session actions title,
  aria-label, ID and native popover target. Action IDs, conditional Revive/retries,
  handlers, confirmations, authority and focus behavior are untouched. Scoped
  CSS explicitly supplies readable normal/hover/focus foreground/background,
  preserves destructive red, excludes disabled controls from active hover and
  retains focus outlines. Compact labels remain visible in the open popover.
  No backend, schema, persisted format, protocol, CW/native/helper/settings or
  lifecycle behavior changes. Forward/rollback packages read the same state;
  returning to supported0587 restores its UI without state or receipt rollback.

## History, documentation and evidence

Complete new history is one coherent authored UI/docs/test commit with no
obsolete new-package approach, fixup chain or repeated dependency/pin/generated
stream. **No migrations.** Consumed0587/profile336 and its reviewed fixes remain
the supported boundary; unchanged prefixes were not reopened. Exact CW2cd and
operator/timing/composer/sealed-parent/reporting/claim/journal inputs are preserved.

Documentation placement and preservation pass. Existing README-routed
`docs/worker-provider-settings.md` now explains simultaneous overview, silent
last-confirmed counts, marker and sole information control;
`docs/workspace-portal.md` explains the compact labelled ellipsis. Copy agrees
with the new presentation and preserves independent submits, confirmed/pending
routes, partial expiry, recovery and permission restrictions. No KB or public
upgrade procedure is affected. Session-only rollout facts remain in records.

Supplied checks: combined provider/reset Node56/56, changed-input provider51/51,
Go asset contract0.093s, usability syntax, diff/input guards PASS. Actual-renderer
fixture checks stable groups/order, count loading/failure silence, no fabricated
zero, meter/expiry, no duplicate detail button, marker/refusal/late route and zero
provider-selection effects. These focused results do not cover the extracted
composer path identified above. Chromium/layout/hover contrast/focus/mobile
acceptance remains unrun. Removed tab assertions appropriately follow the new
contract; durable reset/reload/same-request safeguards remain in the browser fixture.
App consumers consistently select v96, session/index CSS v35/v23; unchanged
provider module imports remain v9.

Read exact unrun app/guards/launcher and independently matched their packet
hashes. The asserted inherited pdx/z391 factory receives exact DWf531 and CW2cd
via immutable Git revisions, pseudo-version
`v0.0.0-20261205164710-2cd41c4f32b7` and vendor KLE3CVGY. Lock/source NAR binding
remains KRKuBox7; all other factory arguments are inherited. No ephemeral old
module output is treated as an input and no offline-only retrieval is imposed.
Build log/result/app link are absent. Actual app output/closure is UNKNOWN;
root owns corrected fixture acceptance, build, bounded browser checks,
compatible activation and natural UI/effects acceptance. CPU and parked full
managed/native/helper work remain separate; no third attempt, default merge,
release, lifecycle or cleanup is authorized.

Only this review report was written. No tests, builds/eval, browser, CI, profile,
live/native or deployment action ran.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/)
