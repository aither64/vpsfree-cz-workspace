---
lifecycle: active
---

# vpsAdmin PHP WebUI theme contrast

## OAuth login follow-up

The user requested the same dark-theme link improvement in the vpsAdmin API
OAuth login form and full-page screenshots for confirmation. The earlier
PHP WebUI and configuration merges are complete. This follow-up is confined
to the vpsAdmin repository.

- [ ] Confirm scope and implementation brief in the actual OAuth renderer
- [ ] Implement and verify dark contrast and light parity
- [ ] Complete independent review and publish the feature branch
- [ ] Show the full-page screenshots for confirmation

Architect0 owns the design on Astra at xhigh. Implementer1 is preparing the
real synthetic OAuth screenshot fixture. Implementer0 will implement from
the scoped brief. The clean feature worktree is
`worktrees/2026-12-15-dark-theme-contrast/vpsadmin-oauth`, on branch
`2026-12-15-dark-theme-contrast-oauth` at `59db04ae745cfbc4abde4eb7bac176c35e7b9c1c`.
The ambient post-checkout hook could not find the signature. The worktree
and portal registration succeeded, and implementer0 is preparing isolated
Nix hook dispatch before committing.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-15-dark-theme-contrast/)

## Status

Both approved updates are merged and verified over SSH. `vpsadmin/master`
is `1e3980d47dfa8f142138d75d3863ab61a22a6f00`.
`vpsfree-cz-configuration/master` is `2bb6d35880e70b8f35e771c5b41a9e2d98d08327`
and its `vpsadmin` channel pins that exact vpsAdmin revision. Both merge claims
were released. A supplemental cumulative CI run is still observed separately.

- [x] Improve dark contrast and use shared 4 px container corners with 3 px inset corners
- [x] Confirm untouched light styling apart from the shared corners
- [x] Capture the Overview and History pages in both themes
- [x] Audit the application-supplied amber link backgrounds and verify the feature
- [x] Merge the exact verified vpsAdmin head
- [x] Update, evaluate and merge the configuration channel
- [x] Retire the two temporary merge target checkouts

| Package | Owner | Accepted result |
| --- | --- | --- |
| Theme assessment and background audit | architect0 | GPT-6.3 Astra at xhigh. [Design and full background audit](design.md#amber-link-background-audit) |
| CSS, browser specs and rebase | implementer0 | GPT-6.3 Astra at xhigh. [Exact patch and checks](review-packet.md) |
| Browser captures | implementer1 | [Four full-page screenshots](php-theme-capture.md). Amber Dark from `5a237e45`, Light from the equivalent Light CSS at `be665d472`. Previews retired |
| Verification and retention evidence | implementer2 | [Amber native run](browser-verification/5a237e45/native-summary.txt) and [fixture comparison](browser-verification/1e3980d4/fixture-comparison.txt) |
| Independent review | reviewer0 | GPT-6.3 Astra at xhigh. Cleared source and its equivalent rebase, plus the generated config pin history |
| Configuration channel | implementer3 | [Exact pin and evaluation provenance](config-preflight/pin-review.txt) |

## Integration approval

The user wrote “ok, well, see if this color is good enough for all the
backgrounds it appears on. if so, you can merge it, update channel vpsadmin
in vpsfree-cz-configuration and merge that, too.” This approved `master`
in both repositories conditional on verification. The background audit
confirmed the amber and cream colors on all shipped steady-state backgrounds.
The Astra reviewer confirmed the audit and patch equivalence after rebase.
The configuration pin follows the exact verified merged source.

## Amber link verification

- Architect0 traced the application-supplied dark link backgrounds and
  checked the CSS cascade in Chromium. The weakest shipped, steady-state
  backing measured 6.23:1. Operator-authored HTML can set its own styling,
  and transient row fades are outside that result.
- Reviewer0 on GPT-6.3 Astra at xhigh cleared the complete range
  `3adc0a46..5a237e45` in the general and architecture/repetition lanes.
  One consolidated commit with no obsolete history, migrations or
  repeated update streams. The adjacent CSS differs only in the two
  dark link colors in each dark selector. The three matching RGB test
  expectations are the only other changes.
- The [full-page capture report](php-theme-capture.md) links the dark PNGs
  at `5a237e45` and the visually equivalent light PNGs from `be665d472`.
  The actual PHP amber samples matched the reviewed ratios. “View all”
  measured 8.24:1 at rest, 6.23:1 while hovering elsewhere in its row and
  7.51:1 on direct hover. The completed green status link was 9.73:1
  resting and 11.73:1 hovered, with its backing and underline intact.
- Runtime observers are registered for [cumulative CI](https://github.com/vpsfreecz/vpsadmin/actions/runs/49637129483),
  [i18n health](https://github.com/vpsfreecz/vpsadmin/actions/runs/49637129948)
  and [WebUI PHPUnit](https://github.com/vpsfreecz/vpsadmin/actions/runs/49637130014),
  all attempt 1. PHPUnit and i18n passed on `5a237e45`. Cancellation was requested for the `be665d472`
  cumulative run while its self-hosted job was queued.
- The final `webui#theme` and `webui#transactions` batch on `5a237e45`
  passed at exit 0. Native monitor `c5195304-d0e3-4032-9cdf-83049d0b040e`
  verified both cases (156.67 s and 63.08 s). Current-target preparation
  identified unrelated VPS allocation changes between bases. Rebase proof
  and the targeted check of new shared prepared-suite inputs passed.
  The [native summary](browser-verification/5a237e45/native-summary.txt)
  identifies the old VM config and prepared-suite inputs. The completed
  runner was removed. Its comparison suite was retained through the rebase
  input comparison, then its root was removed.

## Integration

- vpsAdmin fast-forwarded from `452904723` to
  `1e3980d47dfa8f142138d75d3863ab61a22a6f00`. The SSH remote
  `refs/heads/master` matched the verified final head after the push.
  The ordinary hooks ran and claim `b3fa0165-3d4c-44b3-baf2-6007acc940a9`
  was released. The public feature branch retains the equivalent reviewed
  `5a237e45` checkpoint and the portal comparison records the new base/head.
- The source verification included the independent amber background audit,
  exact pre-rebase browser cases, fresh post-rebase quick checks, independent
  patch/history assessment and the new prepared-suite build plus 146 passing
  mock component tests. Neither backend application logic nor the matched
  WebUI inputs changed in the feature replay.
  The [fixture comparison](browser-verification/1e3980d4/fixture-comparison.txt)
  records both input identities and result scope. Temporary suite roots
  were removed after the comparison.
- The merged-head [WebUI PHPUnit](https://github.com/vpsfreecz/vpsadmin/actions/runs/49643345883)
  and [i18n health](https://github.com/vpsfreecz/vpsadmin/actions/runs/49643346264)
  passed. The [merged-head cumulative run](https://github.com/vpsfreecz/vpsadmin/actions/runs/49643345923)
  is registered with runtime observer `221c9df8-d2b0-43bb-8af4-6c25292c598e`.
  Its selection passed and the self-hosted job is queued. The superseded
  amber feature run was queued and canceled in favor of master coverage.
- Confctl updated `vpsadmin/vpsadmin` from `452904723` to `1e3980d47`
  in configuration commit `2bb6d35880e70b8f35e771c5b41a9e2d98d08327`.
  The [pin receipt](config-preflight/pin-review.txt) confirms the full
  lock diff, source archive identity and preserved follows. The feature
  branch is published. Native monitor `8d2b167a-558a-4be7-92d8-ea807abfda37`
  passed the exact four API and PHP WebUI toplevel and rollback
  derivation evaluations. Reviewer0 independently confirmed the full
  config history, generated lock-only diff, no migrations or repeated
  updates and unchanged follows.
- Configuration fast-forwarded from `d0c51cff` to
  `2bb6d35880e70b8f35e771c5b41a9e2d98d08327` with normal hooks. Fresh SSH
  proof matched both default branches and the merged config pin points to
  `1e3980d47`. Claim `c9b8cb91-576d-43e4-b938-7bb82dce0417` is released.
  The two detached integration checkouts were removed. Both feature
  worktrees and branch refs are retained. Configuration was evaluated
  without deployment.

## Cyan link checkpoint verification

- The four production color values apply only in the two equivalent dark
  blocks. Browser probes confirmed 8.06:1 for View all on the stripe,
  6.09:1 on the hovered row and 7.33:1 when hovering the link.
  Active-session Log measured 6.32:1 and 7.61:1 hovered. The same
  independent reviewer recomputed the ratios and confirmed identical
  Light CSS outside the seven shared radius edits.
- In the actual Overview and History pages, dark rest/hover samples
  reproduced 8.06/7.33 for View all, 10.04/7.33 for the History member link
  and 9.52/11.46 for the completed transaction. Auto/dark matched explicit
  Dark. Explicit Light under OS dark matched the corrected checkpoint
  in its palette, native controls, link hover and keyboard focus.
- Both `webui#theme` and `webui#transactions` passed at `be665d472`
  in 595.54 seconds. Native monitor
  `44fdcbfa-1402-4c28-a91d-10f402c17748` recorded exit 0.
  The state owner retained the [native summary](browser-verification/be665d472/native-summary.txt)
  and removed the completed runner's disposable state.
- Registered final-head observers for [cumulative CI](https://github.com/vpsfreecz/vpsadmin/actions/runs/49634788994),
  [i18n health](https://github.com/vpsfreecz/vpsadmin/actions/runs/49634788995)
  and [WebUI PHPUnit](https://github.com/vpsfreecz/vpsadmin/actions/runs/49634788893),
  all attempt 1. Cancellation was requested for the preceding
  `df1fed681` cumulative run while its self-hosted job was queued.

## Prior corrected checkpoint verification

- The corrected screenshots are from `df1fed68148ee85caf34f56fbfc1cfda7ba07c8e`.
  Overview and History matched the original light mode after allowing the
  intended corners and dynamic version/timing glyphs. Both explicit Light under
  a dark OS and Auto under a light OS passed. No unexplained pixels or measured
  style differences. Dark comparison confirmed 5.08:1 on the Show edge at rest
  and 3.94:1 hovered, from 2.64:1 on the base.
- The focused `webui#theme` and `webui#transactions` batch uses short owned
  state `/tmp/dtc.eNZ5Ed`. Native monitor `2a547f33-a318-4562-b86d-19b950c96773`
  reported exit 0 in 498.68 seconds. Both scripts passed in the packaged mock
  VM. The owner retained the [native summary](browser-verification/df1fed681/native-summary.txt)
  and removed the completed runner's disposable state.
- Runtime observers are registered for [cumulative CI](https://github.com/vpsfreecz/vpsadmin/actions/runs/49630639498),
  [i18n health](https://github.com/vpsfreecz/vpsadmin/actions/runs/49630639387)
  and [WebUI PHPUnit](https://github.com/vpsfreecz/vpsadmin/actions/runs/49630639550)
  on the corrected SHA, attempt 1. Both hosted component checks passed.
  The self-hosted cumulative run was canceled while queued after the
  subsequent revision was published.

## Superseded candidate verification

- Packaged `webui#theme` and `webui#transactions` at `804bafb5` use one
  short-path runner state `/tmp/dtc.ugP7hc`. Native monitor
  `ef45e932-eef3-4f4e-9ef6-439a8bbfe7e5` launched the verified
  Luna/low utility. Both scripts passed in 490.07 seconds. The authoritative
  terminal event and [native summary](browser-verification/804bafb5/native-summary.txt)
  apply to that superseded source. The owner verified that the runner was
  quiescent and removed the obsolete owned state and config root.
- [Hosted cumulative CI](https://github.com/vpsfreecz/vpsadmin/actions/runs/49626980822)
  and [i18n health](https://github.com/vpsfreecz/vpsadmin/actions/runs/49626980811)
  at attempt 1 are registered with runtime CI observers
  `4fd0a470-d2de-4371-a232-8b972c6fcad3` and
  `921fd11d-a416-4898-9d79-e4cc744f76fb`.
  The i18n workflow passed. Cancellation was requested for the superseded
  cumulative run while its expensive native job was queued. These checks
  cover the superseded candidate.
- GPT-6.3 Astra at xhigh reviewed `3adc0a46..af10a192` in the general and
  architecture/repetition lanes. Both Important fixes were accepted on
  `804bafb5`. The unmodified older light member-only unpaid label was
  recorded as advisory. The prior candidate and captures document this review
  cycle only.
