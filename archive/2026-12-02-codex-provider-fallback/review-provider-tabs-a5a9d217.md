# Independent final review: provider tabs and Session actions

**Disposition: two Important findings; no Blocking findings. One Advisory.**
Findings apply to commit `a5a9d217433bd6e60c0b0a6b17ef816f0e9c252d`.

1. **Important — general/risk/scope: a workspace default acquires a member
   identity.** `portal/internal/web/static/app.js:1986–1991` accepts snapshots
   without a scoped providerInfo route by substituting currentThreadId. On the
   workspace index both thread IDs are empty, so the ordinary global
   `/api/codex-limits` response sets selectedMemberProviderID. The shared tab
   renderer then labels that provider **Selected member** and may initialize
   member-tab selection, although no member is selected there. This contradicts
   the committed-route-only marker contract and the guide's no-guess rule.
   Preserve ordinary limits rendering, but set the marker/member initialization
   only for an authoritative scoped current-member provider response. An index
   or other unproved snapshot must clear the marker. Add the no-member/index
   case to the existing actual-renderer fixture.
2. **Important — general: an invalid reset timestamp aborts tab rendering.**
   `static/codex-providers.js:129` accepts any finite resetsAt;
   `static/app.js:2375–2376` immediately calls Date.toISOString. A finite epoch
   such as9000000000000 seconds is outside JavaScript Date's range and throws
   RangeError. Native RateLimitWindow.ResetsAt is an int64 passed through without
   a date-range check, so the renderer does not have a stronger input guarantee.
   This interrupts the shared renderer instead of omitting the invalid reset
   row as specified. Validate representable date milliseconds before formatting
   and omit only that row; extend the existing renderer/helper test with this
   no-throw case. No wider timestamp framework is needed.
3. **Advisory — risk/compatibility: the binding revision changes the generation
   used to detect its own regression.** `web/codex_providers.go:294` includes
   BindingRevision in the generation hash. The browser's same-generation
   revision check at `static/codex-providers.js:86–91` therefore cannot reject a
   lower binding revision emitted with the same package/incarnation/identity:
   it looks like a new generation. Keep the generation tied to the admitted
   package/runtime identity and carry revisions separately, or explicitly
   reconcile the intended regression contract. Existing tests use a synthetic
   constant generation and do not expose this producer/consumer mismatch.
   Counts remain display-only; no effect authorization is granted here.

The two Important findings were delivered promptly under
`be77d402-d4cc-47c7-bebd-afd63b826597`; the reporting connector acknowledged them.
Owners retain corrections. Focused fixes within these boundaries can be checked
directly by the lead under the skill's narrow-remediation rule.

## Scope and identity

Direct all-four-lane review, HIGH risk for current route/count authority,
provider identity and lifecycle controls. Verified retained reviewer0:
ready/review/read_only, saved `gpt-6.1-sol`/`xhigh`, actual thread
`01a23733-d37f-74d2-9243-b19659110cb5`. Current initiative and roster match.
No overrides, authorship or nested agents. Mandatory-change-review/all four
references and applicable unchanged workspace/repository guidance were applied.
Only this report/evidence was written; no tests/build/eval/browser/CI/profile/
live/native/deployment or source action ran.

Reviewed complete authored range
`d314e4543259f913d600ca5616c22088f70dcdde..a5a9d217433bd6e60c0b0a6b17ef816f0e9c252d`,
tree `f86071fc2ea78b9dbb8b445e3c79efca217eeeea`: one commit,15 paths,
723 additions/126 deletions. Exact parent/tree/clean worktree/index match.
Computed binary patch SHA256 matches
`b3375b228e6c15a1a0fadaa7b3d1cabcf5fc70cfebee11793417ba96a62778af`;
ready receipt matches
`066dd0933bd0581cfe26f3abb5c583f3f9f0dfb52d87d40567a287947184d67b`.
CW remains exact2cd41c4/tree0d39ae7f.

## Remaining lane conclusions

- **General:** Provider tabs use stable keyed native buttons with tab roles,
  roving tabindex, arrow/Home/End handling and one visible labelled panel.
  Known percentage and member counts are distinct from unknown values. The
  meter and reset select the same usage window. Missing credit/reset/window
  facts are omitted; real read failures and stale values retain a separate
  warning. Reset expiry keeps exact/partial tooltip semantics while shortening
  only its visible suffix. Reset confirmation/account/idempotency logic is
  preserved. Session actions retains original IDs, conditions, destructive/
  disabled states, confirmations and retry handlers; the disclosure closes
  before dialogs and restores focus to its visible trigger. Global hidden CSS
  still suppresses conditional actions.
- **Architecture/repetition:** Count hydration belongs to the existing
  call-local current-route reader. It resolves the lead once plus eligible
  ready logical members, excluding removed/retiring/non-ready rows and history/
  utilities. Duplicate identities/destinations and unresolvable routes refuse
  the whole aggregate. Missing roster is not silently an empty retained team.
  The existing provider GET alone adds optional count enrichment; mutation/
  recovery projections remain independent. Existing catalog/visibility/cache
  ownership drives tabs and counts; no new native read, poller or generic
  framework was introduced.
- **Risk/compatibility:** The web count path validates observation identity,
  takes transition SH/runtime SH/fail-fast team ownership in existing order,
  repeats admission, and checks final manifest/observation, binding incarnation/
  revision, roster revision and current host profile. Counts expose no member,
  thread, path or raw-error details and grant no permission. Non-known counts
  preserve the original catalog response. HTTP enrichment is optional/additive;
  old consumers ignore it and an old server yields unknown counts, not zero.
  Scoped provider read invalidation/late-response guards and same-route manual
  inspection are retained, subject to finding1. Original effect, receipt,
  cancellation and lock authority paths are unchanged.
- **Scope/proportionality:** The requested tabs, compact detail presentation,
  authoritative aggregate and native popover reuse existing owners and controls.
  No new lifecycle/provider transaction or optional subsystem is warranted.
  Findings request only corrections within the declared UI/input boundaries.

## History, documentation and verification limits

Complete d314..head history is one coherent authored UI/count/actions commit.
No obsolete authored approach/fixup chain, repeated dependency/pin/generated
stream or new migration exists. **No migrations or persisted-format conversion.**
Verified literal f0/db1, sealed-parent385 and d314 ancestors. Unchanged prior
operator/composer/timing/CW conclusions retain their prior scope; they were not
re-audited. Module/flake/Nix/native/helper/reporting/settings/claim/journal inputs
are unchanged. Rolling back selects prior source without state conversion and
does not roll back provider or lifecycle receipts.

Documentation placement is appropriate: the README-routed worker-provider guide
owns tab/count/omission/marker semantics; the portal guide owns Session actions
placement. Existing authority, pending-intent, recovery and partial-expiry limits
are preserved. Finding1 currently contradicts the guide's marker claim and must
be corrected in code. No KB page/screenshots or new public operator procedure
are implicated. Individual execution evidence remains in session records.

Inspected the supplied focused teamruntime/web Go PASS, JS syntax/diff-check and
56 Node tests/0 failures. Direct fixture source covers mixed membership, roster
revision drift, malformed/missing retained roster, duplicate refusal, optional
HTTP scope/busy/canceled/archived outcomes, known-count regression and selected
route success/failure rejection. The corrected route-key fixture tests member
activation after manual inspection; it omits the index case in finding1. It is
not a full backend fault matrix. Mounted Chromium/mobile/popover acceptance is
authored but unrun, including actual focus/geometry and lifecycle state variants;
no browser or live success is inferred from Node checks.

Read the exact unrun app/guards/launcher and independently matched their packet
hashes. The recipe asserts inherited pdx/z391, selects exact DWa5a9 and preserves
CW2cd source `/nix/store/iz4aj3knkxsm9q1gvc06z9gwxnfcc2cv-source`, version
`v0.0.0-20261205164710-2cd41c4f32b7`, source NAR KRKuBox7, vendor NAR KLE3CVGY
and module output h4xb0s5. Other factory arguments remain inherited. No system or
consumer pin changes. Build log/result/app link are absent; actual output/closure
and deployment effects are UNKNOWN. Root owns findings disposition, corrected
inputs, build/output checks, post-review browser selection and activation/live
acceptance. CPU/full managed/native/helper work remains separate and parked;
no default integration, release, lifecycle or cleanup is authorized.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/)
