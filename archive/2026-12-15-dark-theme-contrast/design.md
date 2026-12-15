# PHP WebUI contrast and corners

[Session and evidence](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-15-dark-theme-contrast/)
· vpsadmin base `3adc0a46982b9ababfc22c580759da6c59e5fed0`

## Amber link background audit

**Pass for the shipped PHP screen styles at
`5a237e45d4c264eb1e1cde2cc4a05bce95999f8c`.** The brightest steady backing
is row hover `#335471` (relative luminance 0.08237). Even there amber
measures **6.23:1** and cream **7.51:1**. Amber meets 4.5:1 up to a
background luminance of about 0.13321. Keep both tokens and Light unchanged.

The [PHP captures](php-theme-capture.md) show View all on the stripe
(8.24:1), the History link on the panel (10.26:1) and both hover states.
The [XTemplate probe](review-packet.md#warm-dark-links) covers active,
warning and completed rows. I traced `scheme.css` anchors, `main.css`
pagination, `theme.css` overrides and PHP/JS fills. An offline Chromium 152
probe of representative markup with the exact styles in template order
confirmed the exceptions below in explicit Dark and Auto/dark, including
the later admin incident sheet at 650px and the entry at 1280px.

| Additional backing or state | Effective link colors and calculated contrast |
| --- | --- |
| Content, incident articles, tables, live network rows, sidebar and help cards | Panel `#1b324c` and stripe `#27415d` pairs below. Page `#0a1220` gives a darker fallback (14.72 / 17.74). |
| Perex, tip, heatmap window header | Amber / cream on `#27435f` (8.03 / 9.68). Pagination starts here and hovers near-white on row hover (7.58). |
| Members, sessions, disabled networks and mounts | Activity 1–4 use `#163b2b`, `#1d4531`, `#244b37`, `#28583c` (minimum 6.46 / 7.79). Disabled `#294565` gives 7.73 / 9.32. |
| Transactions, DNS, VPS, node, mount and payment states | Success `#163b2b`, warning `#493510`, danger `#4b232b` pairs below. Inline and sidebar status fills persist. Main transaction rows switch to `.bg` on hover. |
| Version and profile, account menu, footer | On `#0d192b` version/profile use amber then near-white (13.84 / 16.85), footer muted then cream (12.58 / 16.69). Account menu goes from panel amber to row-hover cream. |

Navigation uses muted or near-white. Table and legacy section headings, the inline
cgroups link and unpaid links use near-white. Ordinary links retain the
underline, including on warning brown. Pagination and `#l_form` omit it.
Keyboard focus retains its separate 2px outline.

Checking XTemplate row/cell arguments across PHP found generated snapshot
colors only under numeric history IDs (`dataset.forms.php:594`). Download
and Export occupy separate cells. Plain plugin links use the host panel or row.
Custom HTML in notices, index info, news, sidebar or help can supply
arbitrary styling. This bound excludes such overrides, fading or obscured
content, icon artwork, embedded documents, print and forced colors.

## Dark link refinement

The user found cyan too close to the navy background. Use warm amber
`#ffe19a` for `--vpsadmin-link` and cream `#fff9e0` for
`--vpsadmin-link-hover`. Both improve on cyan even on the brightest rows.
Ordinary links keep their underline, which also distinguishes them from
yellow warning text on the brown warning fill.

Settled for lead release against `be665d472f0fdeee3faa528b4a39b17eb89c4363`.
**implementer0** changes only those two values in each dark block in
`theme.css` and the existing exact RGB assertions in `theme.spec.cjs` and
`transactions.spec.cjs`. Keep every other CSS byte, including focus, fills,
header and navigation exceptions, muted footer, shared corners and light
mode. No new selectors, scenarios or infrastructure.

| Calculated sRGB contrast | Amber at rest | Cream on hover |
| --- | ---: | ---: |
| Panel or sidebar | 10.26 | 12.37 |
| Alternate row | 8.24 | 9.94 |
| Hovered row `#335471` | 6.23 | 7.51 |
| Active session `#28583c` | 6.46 | 7.79 |
| Warning `#493510` | 9.16 | 11.04 |
| Done / failed | 9.73 / 10.47 | 11.73 / 12.63 |

Check the four CSS substitutions, dark block equivalence and unchanged
light bytes. In the existing quick probe compare explicit and system Dark,
including View all at rest, row hover away from the link and direct hover.
Keep the 6:1 default and 7:1 hover targets on bright rows. Check the
transaction link and warning-row underline. Retain the review sequence
below and reuse unchanged light evidence at its recorded revision.

## Corrected release boundary

The user limited light mode to the corner changes. This section supersedes
the earlier light palette and KB estimates. Published candidate
`804bafb5cd0c94d6b6ff2f8986a779c6bdc90659` is superseded. The original base
above is the light appearance reference. Only dark mode gets contrast changes.

* **Light invariant.** In shared and light CSS restore the base exactly apart
  from the seven radius edits on the account menu, content/sidebar cards,
  joined title, menu, fragments and two perex variants. Use 4px outer and 3px
  inset with square touching edges in both schemes. No other light changes to
  tokens, fallbacks, header/version, navigation, footer, links, focus, form
  edges or button states, status or hover behavior. Keep the original root
  `color-scheme: light` and theme tile rule.
* **Dark invariant.** Retain the improved dark appearance from the candidate
  in the existing explicit-dark and system-dark blocks only. Keep both
  equivalent. Check formerly shared overrides for real dark effects before
  moving only what dark needs. Preserve bright header/version and profile
  links at rest and on hover, legible table links, status/hover rules, control
  and focus cues, distinct enabled and disabled buttons, and solid native-width
  text input edges inside content and sidebar. Respect checked theme tiles and
  forced-color indicators. Keep explicit Light isolated even under a dark OS.

## Packages and dependencies

Both briefs are settled for lead allocation. Use our vpsadmin worktree only.
The base already has the saved account theme and the revised member form.
Preserve the theme radios, account fallback and local override, keyboard and
language behavior, labels, doc IDs, permission and action flows, CSRF, perex
feedback and the existing desktop dimensions. No PHP, templates, JS, API,
settings, separate OAuth, remote console, React, image, translation or print
changes. No new dependencies, runtime files, fixtures or CI lanes.

* **implementer0** owns `webui/public/template/css/theme.css`,
  `tests/playwright/webui/specs/theme.spec.cjs` and the link assertions in
  `tests/playwright/webui/specs/transactions.spec.cjs`. Own the feature index and
  commit window under the lead, hook checks, tests and fixes. Start after lead
  release. Provide the exact tested CSS and head to the lead for review.
* **implementer1** owns session-local synthetic PHP preview resources, browser
  evidence and full-page PNGs under this session's tracking directory. No source
  or index edits. Prepare the base independently. Use a separate immutable
  snapshot for each revision and register any temporary service via
  `dev-session service run`. Final pictures depend on the lead-confirmed
  reviewed revision.
  Keep the original synthetic fixture and preview method constant between runs.
* **reviewer0** independently reviews the corrected committed range after
  quick checks. Check the original light cascade and dark effects, both
  theme selection paths, coverage, scope, complete history and migration
  evidence. The superseded candidate's review does not cover this revision.
* Routine implementation and evidence questions go directly among these owners
  and architect0. The lead accepts releases, coordinates checks and publication,
  and routes scope changes. KB media qualification is separate from preview work.

## Visual choices

`webui/template/template.html` loads `main.css`, `scheme.css`, then `theme.css`.
Keep screen/projection scope and identical dark overrides for explicit dark and
system dark unless forced light. Preserve native control semantics, forced
colors, coarse targets, reduced motion and no-JS Auto. Light keeps the
original CSS and PHP variable fallbacks. Return the shared tile border
to its original token.
If a dark rule changes that border, keep checked and forced-color rules
effective. A more specific dark border can hide those cues.

The small type, square table grid, compact 3px theme tiles and 4px pagination
make heavy rounding conspicuous. Keep grouping and a slight radius in both
themes. Use 4px on the content, sidebar cards and account dropdown, 3px on
the inside of the 1px card edge at the perex. Keep the perex-only case closed
on all four corners, normal perex rounded only above, and all joined menu,
title and optional fragment seams square. Keep the transaction clip and empty
fragment behavior. Retain the 1150px wrapper, 838/300px columns, 12px gap,
14px content padding, fonts, touch targets and spacing. No new shadows.

**Dark** keeps the navy hue. Retain the reviewed darker panels, increased
row separation, brighter secondary text, links and control edges.

| Roles | Target |
| --- | --- |
| page, surface, raised/info | `#0a1220`, `#1b324c`, `#27435f` |
| row-alt, row-hover | `#27415d`, `#335471` |
| input-bg, table-heading-bg | `#0d192b` |
| muted, link, link-hover | `#d0dbe8`, `#ffe19a`, `#fff9e0` |
| control-border, focus, danger-text | `#a4b9d1`, `#9dd5ff`, `#ffb6b6` |

Retain near-white text and headings, header/nav/footer bands, decorative
grid, success/warning colors, status and activity fills. Use the control
border on actual editable and button edges including legacy `#input`,
`#button`, `.button` and header submit where the cascade would use the grid.
Keep ordinary and hovered action fills distinct. Avoid brightness changes
that erase the enabled/disabled cue.

## What the complaint could reflect

The reported page and monitor are unknown. The base is already strong for
ordinary dark text. The smallest margins are links on brighter fills and
the similarity of adjacent rows. `webui/forms/users.forms.php` puts a Log
link on the active session row, where the base falls below 4.5:1. The
Overview in `webui/pages/page_index.php` combines real headings, inline
heading cells and links. `webui/lib/xtemplate.lib.php` alternates `.oddrow`
with unfilled rows, and the template swaps in `.bg` for hover. The History
filter, member settings, sidebar actions and transaction log exercise the
same compact table and control patterns.

In dark mode retain status fills through hover wherever the row keeps
its semantic class or inline status background, including the sidebar
`#transactions`. The main transaction list in `webui/pages/page_transactions.php`
uses the standard table helper. Its template replaces the state class with
`.bg` until pointer exit. Preserve that existing hover, readable state label
and links, and restoration of the original state. Do not select by inline
event-handler text or change the helper.

## Acceptance and evidence

1. **Quick checks by implementer0.** Compare the diff to the original base.
   Excluding only the seven radius changes, shared/light rules and the
   forced-color, coarse-pointer, reduced-motion and print handling must match.
   Normalize the two dark selectors and compare the dark blocks. Check
   computed styles in the actual stylesheet order. In the two specs replace
   the superseded light contrast, solid-border and changed hover assumptions
   with base appearance checks. Preserve the existing dark, keyboard, theme
   precedence, print, no-JS and forced-color coverage. Run the existing hooks,
   `git diff --check`, touched spec Node syntax checks, selector inventory
   and affected-path selection. Supply base/head, changed files, whole-range
   history and migration inventory, commands, results and limits.
2. **Light parity by implementer1.** Compare the original base and corrected
   head on signed-in Overview and populated History at 1440 × 900, scale 1.
   Pair explicit Light under OS dark with the same base case. Pair Auto
   under OS light with its own base case. Check the selected radio, root
   attribute and resolved scheme. Compare full-page pixels after accounting
   precisely for live session timer, API timing and revision fields. Only
   corner pixels may otherwise differ. Verify matching computed styles and
   geometry for native field edges, keyboard focus, buttons, headings, links
   including version and account menu, status rows, hover, sidebar and footer.
   The original low light ratios are expected. Record any unexplained
   difference as a regression.
3. **Dark verification.** implementer0 retains checks for the active-session
   link, ordinary and inline headings, bright header links at rest and on
   hover, readable status and ordinary row hovers, the History Show button
   and keyboard focus. Check explicit Dark under OS light and Auto under OS
   dark. Verify solid painted text-field edges on all four sides as Chromium
   can darken inset edges despite computed colors. Use 4.5:1 for sampled
   normal text/links and 3:1 for essential control edges and visible focus
   against adjacent surfaces. Adjacent dark ordinary, alternate and hovered
   row fills should differ by roughly 1.2:1, a design target only. Reuse
   [prior measurements](review-packet.md) as context, keeping each result
   attributed to its tested head.
4. **Full-page evidence by implementer1.** Use Playwright with the actual PHP
   app, existing synthetic scenarios and real theme radios. Deliver corrected
   head Overview and History in both themes from header through footer. Wait
   for fonts and images, avoid accidental hover and keep interaction checks
   separate. No credentials, real data, token fragments, crops or restyling.
   Record paths, dimensions, browser/viewport, source and fixture identity,
   computed comparisons, exceptions and errors in the
   [capture record](php-theme-capture.md). Preserve earlier provenance and
   label superseded captures. Keep the new images distinct.
5. **Packaged smoke after independent review.** The lead coordinates
   `./test-runner.sh test 'webui#theme' 'webui#transactions'` at the exact
   corrected final head per the monitor procedure. Retain normal cumulative
   CI selection. The `ui-shared` rule in `tests/ci-selection.yml` maps
   `webui/public/**` to the mock layer. No new backend, wire or node behavior.

## KB impact

Reassessed `vpsfree-kb-contracts` at
`80dcb9796fe94d11136646cc951420aba860178b` under
`docs/webui-change-workflow.md`. Its light captures pin vpsadmin
`8df386afd5c32d8c03589fa4bd60f77509780a90`, before the current cards. The
older light colors remain unchanged. The earlier palette-based refresh
estimate is withdrawn. No existing bitmap shows the current rounded edge.
There is no new label, workflow, landmark, claim or runtime contract.

For a future refresh on the current layout, check these three scenarios in
both locales for visible corners. Actual pixel changes remain unverified.

* `getting-started/members-list` and `getting-started/vps-list` use
  `navigationTitleAndFirstTable`. The crop spans navigation and the top
  of the main panel, with the sidebar hidden.
* `rescue-mode/vps-console-boot` includes the sidebar heading and rescue
  table alongside the iframe. The upper sidebar edge can enter the crop.

Ordinary content crops use the inner heading, table or form with 8px
padding inside the panel's 14px inset. `console/web-console` targets the
inner perex heading and frame without the sidebar. Terminal and CLI captures
do not include panel edges. See `lib/capture-session.cjs`,
`scenarios/getting-started.cjs` and `scenarios/console.cjs`. No contracts
pin, media generation or publication is part of this correction. Future
refreshes require the exact-source bilingual workflow. Session previews
remain separate from KB media.

## Compatibility and recovery

The CSS is compatible with the existing selectors and both preference paths.
No on-disk, schema, seed, protocol, generated clients, CLI, Terraform, module
or deployment ordering changes. Mixed deployments or cached assets may show
the older appearance. Reverting the WebUI package or restoring the previous
stylesheet restores the prior look without touching member data. No deployment,
integration or wiki write is part of this package. The account preference
contract in `docs/webui-appearance.md` is unchanged.
