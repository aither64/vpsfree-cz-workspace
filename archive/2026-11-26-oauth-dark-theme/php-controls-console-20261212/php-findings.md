# PHP controls/icon investigation — 2c69

Source-only package, implementer0; no application edits, commits, index/ref changes,
checks/builds/browser/runtime/CI actions. Session identity and retained settings
verified. Images6/7 viewed in place outside Git. Architect0 owns the final brief.
Immutable source: `2c69e2350ddea8cdc8df45594196ec65c80e19e9`;
feature starting revision: `e2f040390e5b8052ed2519f24ac1b1614e0cd0ac`.

## Transaction progress GIF

- Actual asset `webui/public/template/icons/transact_pending.gif` has identical
  bytes at base/current: Git blob `5b33f7e54f4e55b6b8774d86d96895db9af044b4`,
  1849 bytes, SHA256 `f6ecff617ec2ba7f559e6f535cad9b70a3f91120737535dab4d4548a6c83576c`.
  GIF89a, 16×16, twelve graphics-control records; first record has transparency
  enabled at palette index0. Other palette entries include opaque pale grays.
  The existing transparency/pixels were not rewritten by the theme feature.
- Initial producer `webui/lib/xtemplate.lib.php:1205–1236` selects this GIF for
  staged/queued, the existing PNGs for done/failed. This producer segment is
  byte-identical at base/current (SHA256
  `2b0bb4f27cd235b00f92884117c7b7068755898eb9dbfa261ea54b3350836d3d`).
- Dynamic producer `webui/public/js/transaction-chains.js:2–25` selects the same
  files; its entire file is base/current-identical, SHA256
  `24a01a76f3ab8e23ee9fa13cdbf1842df8725f22dd9476a2fb11ece26c721962`.
  `createChainRow:103–113` inserts it; `checkChanges:145–150` replaces the fifth
  cell's img when progress changes. Preserve state/progress semantics.
- Appearance changed around it: Light pending row is #FFF8DC; dark/Auto uses
  #493510 (`theme.css:153–155`, equivalent Auto block). No icon filter,
  background replacement or image scaling rule was found in the owning CSS.
  Pale opaque pixels are more conspicuous on the new dark backing; no new
  asset/transparency regression is evidenced. Exact replacement/adaptation is
  architect-owned, rather than a global filter or repaint of semantic rows.
- Existing regression seam: `transactions.spec.cjs:166` already exercises a
  dynamically inserted localized dashboard row through Dark→Light; retain
  its row/color assertions. Initial PHP icon markup can be covered in existing
  real-template PHPUnit. Whole theme/transactions are the owning later checks.

## Reinstall table/right edge

- Actual form `webui/pages/page_adminvps.php:1631–1653`, action=reinstall, uses
  ordinary table-style01, a colspan2 warning, distribution select, shared
  `vps_user_data_select_form`, and normal CSRF/submit helpers.
- `webui/forms/vps.forms.php:647–690` has two-cell label/control rows and a
  three-cell saved-data row: label, select, separate Manage user data link
  (667–679). Its banner spans2. No-configuration/custom rows remain two-cell.
  `webui/public/js/vps.js:8–20` hides/reveals those rows; it does not repair cells.
- Exact helper contract: `table_td:695–718` emits caller colspan/rowspan verbatim
  but counts one call regardless of colspan; `table_tr:726–765` resets counters
  and parses the supplied row, with no filler cells/normalization. Max-column
  count is used only by pagination:819, then reset in table_out:840. It does NOT
  inject an extra reinstall cell. Avoid changing generic counters for this issue.
- `template/template.html:226–239` emits a table with no outer frame; main.css:30
  collapses borders; scheme.css:21 draws 1px borders on th/td only. No owning
  rule removes the final cell's right border. This is a mixed-row/absent-frame
  seam, not an evidenced dark border-color removal. The exact screenshot paint
  mechanism in no-configuration mode remains unmeasured under source-only scope.
- Small structural candidate for architect: combine saved select + existing
  Manage user data link in its second td via form_select_html (xtemplate:1020),
  leaving this shared section consistently two columns. An outer table border
  is another narrow CSS candidate, but it affects all table-style01 tables and
  does not normalize the ragged grid. Do not mask overflow, widen tables or
  rewrite generic colspan bookkeeping without a concrete reason.
- Existing faithful seam: vps-lifecycle.spec.cjs uses reinstallVps at43;
  pages/vps.cjs:850–889 already obtains the actual reinstall form and selects
  saved data. Check table-edge/visible column alignment in existing none/saved/
  custom form states, retain confirmations, CSRF, submitted values and finite
  fixture calls. No live reinstall or extra account campaign is needed.

## Opt-in icon variants / bug.png

- Four exact bug consumers: networking.forms.php:182 and1018,
  vps.forms.php:2136, page_adminm.php:405. Three table icons have localized alt
  and title; the member sidebar icon has localized title adjacent to link text.
  Keep each anchor/query/return URL, attributes and locale contract.
- Original bug PNG is base/current-identical: blob
  `44c7ae1ed3140738c15fb87880d3bdff0418e552`, 733 bytes, SHA256
  `2fecf3e53ec0fa9c22b37276e92cf754fbbf113d91f22e7c4014fb97d5ee4305`.
- No generic icon helper or helpers.php exists in this revision. Shared helpers
  are in `webui/lib/functions.lib.php`, loaded by public/index.php:32 (after
  xtemplate:31, before forms/pages); specific maintenance_lock_icon:568 and
  boolean_icon:615 return raw imgs. This is the conventional small helper home.
- theme.js:13–26 sets root data-theme and radio/login values; CSS follows OS in
  Auto. There is no custom theme event, matchMedia listener or mutation observer.
  Existing explicit-dark/Auto CSS families can select an opt-in two-image class
  for initial, dynamic and no-JS markup, with ordinary original img fallback
  when no variant is supplied. Architect is settling the exact markup/attributes;
  no global replacement of unrelated icons or new observer is required.
- Dynamic pending markup currently returns one img with src; initial markup
  has src plus trailing space. If a pair wrapper is selected, checkChanges:150
  must replace a single stable wrapper, not every child img, to avoid duplicates.
  Preserve done/failed fallback files and use appropriate accessible text for the
  one visible variant. CSS alone should switch Auto on OS changes.
- Nearest tests: existing actual-template PHPUnit, theme preference/storage/
  Auto/no-JS cases, transaction updater case above; networking-dns/member/admin
  paths already own actual icon-bearing views. Do not grow a global icon suite.

## Compact control padding (architect owns final values)

- Main reset is `* {margin:0;padding:0}` (main.css:22). Ordinary content input,
  select and button controls have no common positive author padding. The dark
  rules (theme.css:161–183, Auto equivalent) change colors/borders/focus, not
  geometry; #input is also used by select/radio helpers, so padding that ID
  indiscriminately would affect checkbox/radio controls.
- Existing exceptions: header text inputs4px and submits3px 5px
  (main.css:153–154); logout reserves22px right for its SVG (theme.css:16);
  .webui-tip buttons3px 7px, close0 5px!important (main.css:188–190).
  Theme radio overlay and32/44 targets must stay intact. Shared td padding
  remains3px 7px, with max-width750 and overflow-x:auto (main.css:32).
- Small target: shared screen rules scoped to #content/#aside, low specificity,
  explicit text-like input types/select/button/submit/reset; exclude hidden,
  checkbox/radio and icon controls, preserve header/logout and explicit compact
  exceptions. Architect's settled assessment is buttons2px 6px and ordinary
  text/select2px 4px; this report makes no broader geometry/type decision.
- Existing theme expectGeometryParity:170–203 and member form/admin header
  cases own cross-theme metrics/838/300/12 layout and header fit; vps-lifecycle
  owns actual reinstall controls. Preserve auth28rem/32-44 theme targets and
  all footer/panel/nav/locales/permissions/CSRF/finite fixture contracts.

Source-only sufficiency reached. Remaining exact border paint measurement is
explicit; architect decides the smallest structural/CSS remedy. No checks were
executed and no application/source/index/ref/runtime was changed.
