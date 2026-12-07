# Independent final review: roomy provider layout

**Important — general/accessibility: compact overview opener remains hidden.**
In commit `597543a1e757e5ac2e2d0370ca5f0dbc761b0205`,
`portal/internal/web/static/app.js:2209` sets the limits toggle hidden whenever
a catalog exists; `:2433` unconditionally hides it after rendering providers.
The new mode owner at `:2346–2362` makes the overview a native popover in compact
mode, but never unhides its sole opener. The removed compact inline-card CSS no
longer supplies another route to these controls. `style.css:391` gives [hidden]
display:none!important, overriding compact display:flex. Thus a loaded catalog
leaves mobile/constrained-sidebar users unable to open the provider overview or
reach its information button. The authored390px click will encounter the hidden
button.

Let the mode/CSS owner control opener visibility, removing or conditioning both
renderer assignments so configured compact mode keeps its opener. Add a focused
existing-fixture assertion after catalog rendering that the compact opener is
available; retain the bounded Chromium acceptance already planned. No new UI or
reader is needed. This is a direct source trace, not an observed browser run.
The connector acknowledged prompt finding report
`a2d0ffce-e9f9-4be8-8ba2-45c77336e778`.

**No other Blocking, Important or Advisory findings.** The conclusions below
are subject to this correction; build/deployment clearance is not claimed.

## Scope and reviewer

All four mandatory lanes applied directly at MEDIUM risk. Read the review skill
and all four references; applicable unchanged workspace/repository guidance
retained. Verified current initiative and reviewer0 roster: ready/review/
read_only, saved `gpt-6.1-sol`/`xhigh`, actual thread
`01a23733-d37f-74d2-9243-b19659110cb5`. No override, authorship or nested reviewer.

Complete authored range
`3255daa6f6d08937c2b004ef4a080fcd33928dbf..597543a1e757e5ac2e2d0370ca5f0dbc761b0205`,
tree `c0af39eaaa060eeb74437f2cad9d7b07517fbc22`: one commit/10 paths,
161 additions/84 deletions. Exact parent/head/tree and clean index/worktree match.
Computed binary patch SHA256 matches
`6509c14950d86e71aa7e3e76167c6f3930fb7df89ff6d2125768650427f1ffc9`;
ready receipt matches
`3c183a37bee43020014f3f609e7dd9f749b93fade6093f67934d76ebb94abd98`.

## Four-lane conclusions

- **General:** Provider names occupy a separate muted heading, followed by the
  known window/remaining line, full-width meter and quiet reset/account lines.
  Percentage duplication is removed. Known zero/no-credit/unlimited facts remain;
  empty/unknown facts stay silent. All configured groups remain noninteractive,
  stable and simultaneous. The green dot is fixed-size, visible only for the
  proved selected route, with tooltip/role-img accessible label and aria-hidden
  when absent. Existing route identity, refusal and late-response checks remain.
  Reset representability, matching-window time and partial-expiry qualification
  are preserved. Source follows the design's screenshot hierarchy; actual visual
  comparison, spacing and contrast are still browser acceptance facts.
- **Architecture/repetition:** Existing provider/read/count/cache/reset owners
  are untouched. Responsive overview mode reuses native popovers and the single
  information dialog; no backend abstraction, new polling or layout measurement
  system appears. Focus return records the real primary/menu opener and uses an
  enabled visible fallback. The visibility conflict above is the one integration
  gap between the new mode owner and retained renderer behavior.
- **Scope/proportionality:** The package is confined to the requested hierarchy,
  route-dot presentation, responsive disclosure and Archive split arrangement.
  Archive/Revive are real existing primary controls, with an adjacent More session
  actions chevron. No proxy/default destructive effect, replacement lifecycle
  state machine or optional subsystem is introduced.
- **Risk/compatibility:** Original action IDs and state conditions are retained
  exactly once: active Archive, Retry archive, archived Revive, pending Revive,
  and dropdown-only states when the original primary is unavailable. Fork and
  Delete retain their existing eligibility/destructive/confirmation paths.
  Busy/disabled, retry target/journal/receipt and recovery logic are unchanged.
  Primary capture records the opener; menu capture closes before dialogs and
  returns to the chevron. Escape/outside-click positioning behavior is retained.
  Scoped CSS preserves ordinary/destructive foregrounds, focus outlines and
  disabled hover exclusions. Compact28/24px split controls fit the52px grouping.

## History, documentation and evidence

Complete new history is one coherent authored UI/docs/test commit. No obsolete
new-package approach, fixup chain or repeated dependency/pin/generated stream.
**No migrations**, schema/persisted-format/backend/CW/settings/native/helper or
lifecycle-contract changes. Supported consumed3255 and prior operator/timing/
sealed-parent/delivery/claim/journal inputs are preserved. Unchanged prefixes and
their earlier conclusions were not re-audited. Rollback selects retained3255
source with the same state and receipts; no data rollback/conversion is needed.

Documentation placement/preservation passes. Existing README-routed
`docs/worker-provider-settings.md` owns dot/tooltip and compact overview behavior;
`docs/workspace-portal.md` owns Archive/Revive primary plus secondary actions and
focus return. Independent provider/model submits, authority, pending/recovery and
reset qualifications remain. Compact overview prose becomes accurate after the
finding is fixed. No KB change is implicated. Screenshot and individual rollout
evidence appropriately remain session-local; no pixel-equivalence claim is made.

Inspected supplied JS syntax, provider51/51, reset5/5, exact Go asset/composer
selector0.902s and diff PASS evidence. The first combined run's five identical
synthetic limitsPanel.addEventListener failures are retained; the fixture now
supplies the actual DOM collaborator and the affected provider selector passes.
No production workaround or weakened assertion followed. Renderer tests retain
all-provider/dot/missing-zero/stale/late-route/no-selection checks. Asset URLs are
consistent: app97 in all three consumers, session CSS36/index CSS24, provider9
unchanged. Actual popover reachability is not covered by the synthetic fixture,
which is why its pass does not resolve the finding.

Read exact unrun app/guards/launcher and independently matched their packet
hashes. The asserted inherited pdx/z391 factory binds DW597 and unchanged CW2cd
via immutable Git refs, version `v0.0.0-20261205164710-2cd41c4f32b7`, source NAR
KRKuBox7 and vendor KLE3CVGY. Other factory arguments remain inherited. Build
log/result/app link are absent; actual output/closure is UNKNOWN. Root owns
narrow remediation acceptance, bounded Chromium visual/mobile/action-state and
focus checks, build, selection and live continuity/UI acceptance. CPU/full managed
upgrade remain separate; no default merge, release, lifecycle or cleanup authority.

Only this review report was written. No tests/build/eval/browser/CI/profile/live/
native/deployment actions ran.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/)
