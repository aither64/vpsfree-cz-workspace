# PHP WebUI themes

## Scope and settled release boundary

Architect: `architect0`. Application base:
`433654d5a0bebb0a34fad695307415a54c19828d`, in the registered session
`vpsadmin` worktree. This brief implements the requested dark theme, preserves
the existing light appearance, and adds automatic/light/dark icon choices beside
the language controls before and after login. It does not redesign the page
layout, authentication, API, database or external applications.

Packages A–C were released by the lead to implementers0–2. Package D below now
has a sufficient brief and is ready for lead allocation to implementer3, whose
bounded tooling investigation is accepted and capacity confirmed. Implementer4's
environment/hook setup is accepted; KB assessment remains with that owner.
The lead allocates execution and exclusive commit windows.

## Existing architecture and reference

- `webui/template/template.html` is shared by guests and authenticated users.
  `#slogan_wrap` contains `#version` and `#langbox`; authentication controls are
  separately positioned in `#logbox`. Preserve language URLs, CSRF parameters,
  account menus, impersonation, login and logout behavior.
  The login action redirects to API-owned OAuth pages; those Ruby-rendered pages
  are a separate UI. This PHP package themes the guest landing/header and the
  authenticated PHP UI, preserving the choice across the OAuth round trip.
- `webui/public/template/css/main.css` owns layout plus some colors;
  `scheme.css` supplies the main light palette. Navigation, sidebar and section
  backgrounds include light raster images. `print.css` is separately loaded.
- `webui/lib/xtemplate.lib.php::table_td/table_tr` accept raw background/style
  strings. Callers use these for headings and semantic state highlights. The
  helper contract can remain unchanged: CSS variables work in those values.
- JavaScript updates transaction row classes. Styling those existing classes
  covers newly inserted/updated content without a DOM recoloring observer.
- `vpsf-status` remote-default reference
  `8e17ccb9728bed308bbe7d67126eb84dfdf8a81c` uses navy surfaces, pale text, amber
  links, semantic state colors, CSS system preference, a small early preference
  reader and native radio controls. Its `public/status.css`, `public/theme.js`
  and `templates/layout.tmpl` are design references, not dependencies. No other
  session's records or sensitive source content are used here.

## Browser preference and first rendering contract

- Storage key: `vpsadmin.webui.theme`. Store only `light` or `dark`; automatic
  removes the key. An absent, invalid or unreadable value means automatic.
- Root selector: `html[data-theme="light"]` / `html[data-theme="dark"]`.
  Automatic removes `data-theme`; do not store the resolved system color as an
  explicit user preference.
- Default automatic mode follows `prefers-color-scheme`. CSS media rules apply
  dark tokens to `:root:not([data-theme="light"])`; the explicit dark selector
  applies the same token values regardless of system preference. System changes
  therefore update automatic mode live without JavaScript media listeners.
  The user explicitly confirmed automatic as the default through the lead.
- Put a tiny guarded localStorage reader in `<head>` before screen stylesheets.
  It sets only a validated explicit root value. This matches the established
  inline-script policy and prevents a stored dark choice flashing light before
  first content. Do not fetch a preference from the API or wait for jQuery.
- `webui/public/js/theme.js` binds the controls after DOM parsing (deferred script
  is suitable). It updates the root and checked state immediately, then attempts
  storage. Storage exceptions must not prevent switching on the current page.
  Listen for same-origin `storage` changes to this key or storage clearing.
- Preference is browser/origin-local and persists across navigation, logout and
  account changes. It never writes a user preference or changes impersonated
  accounts. Blocked storage means there is no persistence promise across loads.
- With JavaScript unavailable, automatic CSS still follows the OS. Hide the
  nonfunctional switcher until its JavaScript handler is ready; language and
  authentication controls remain usable. Without media-query support, default
  to light. Theme switching targets browsers with CSS custom-property support;
  the existing WebUI already uses modern CSS (`grid`, `:has`). Do not claim new
  legacy-IE support from the conditional legacy stylesheet.

## Controls and accessibility contract

Use a compact native radio group `#theme-controls`, with input
`name="webui-theme"` and values `auto`, `light`, `dark`, next to `#langbox` in
the shared header. Use a group label and individual accessible labels through
the existing gettext/PHP template assignment path. Proposed source labels are
`Theme`, `Automatic theme`, `Light theme`, `Dark theme`; the lead owns final
English/Czech wording before commit. Titles may supplement but never replace
accessible labels. Inline SVG system/sun/moon icons use `currentColor` and are
decorative (`aria-hidden`); no icon font, network dependency or raster generation.
The lead's settled Czech labels are `Vzhled`, `Automatický vzhled`,
`Světlý vzhled`, `Tmavý vzhled`.

Native radio semantics provide selected state and arrow-key navigation. Keep
the actual inputs focusable even if visually transparent; show focus on the
visible icon tile. Selection needs a border/check or comparable non-color cue.
Targets should be at least 28 CSS pixels, with 44 pixels for coarse pointers
where header space permits. Fit the group beside the existing flags without
colliding with login, session countdown, account switcher or admin search.
Preserve the fixed-width page convention; this task is not a responsive redesign.
Hide theme controls in print. Keep OS forced-color behavior usable.

## Semantic palette and CSS ownership

Use `--vpsadmin-*` custom properties. Existing light literal values remain the
fallback at each declaration/callsite, preserving current differences. New
`theme.css` is loaded after `scheme.css`, with `media="screen,projection"`.
It owns dark token definitions and switcher styling. The CSS owner may replace
existing main/scheme literals with `var(--vpsadmin-TOKEN, OLD_VALUE)` and use
dark-only token definitions, which avoids forcing slightly different existing
light shades to one value. Do not define those dark-only properties in light
mode. Light declarations, raster backgrounds and native controls remain as-is.
Use screen-only color-scheme declarations; printing remains light, and inline
fallback colors still work because dark tokens are absent from print media.

Core dark palette (CSS owner may refine shades after contrast/visual evidence
without changing token meaning):

| Token suffix | Dark value | Purpose |
| --- | --- | --- |
| page | `#111f33` | Outside page background |
| surface | `#1f3959` | Main content/panels |
| raised | `#294565` | Sidebar, menus and raised surfaces |
| text | `#f8fafc` | Main text |
| muted | `#c3cede` | Secondary text |
| link | `#ffb16c` | Ordinary links |
| link-hover | `#ffd2aa` | Link hover/focus |
| border | `#93a6c0` | Borders/dividers |
| focus | `#ffb16c` | Visible keyboard focus |
| header-bg | `#111f33` | Existing dark brand/header |
| heading | `#f8fafc` | Headings |
| table-heading-bg | `#294565` | Table and inline heading cells |
| table-heading-text | `#f8fafc` | Heading text/links |
| row-alt | `#243e5e` | Zebra rows |
| row-hover | `#35516f` | Ordinary row hover |
| input-bg | `#162b44` | Inputs/selects/textareas |
| input-text | `#f8fafc` | Form values |
| success-text | `#86efac` | Positive/changed text |
| success-bg | `#163b2b` | Positive state fill |
| warning-text | `#fcd34d` | Warning text |
| warning-bg | `#493510` | Warning/pending state fill |
| danger-text | `#fca5a5` | Error text |
| danger-bg | `#4b232b` | Error/destructive state fill |
| info-bg | `#1b3658` | Perex/help/info fill |
| disabled-bg | `#3b4658` | Disabled/unavailable rows |

Inline caller contract uses these exact suffixes: `table-heading-bg`,
`table-heading-text`, `surface`, `muted`, `success-text`, `success-bg`,
`warning-bg`, `danger-bg`, `disabled-bg`. Activity/recency highlights retain
their ordered shades with additional tokens `activity-1-bg` (`#163b2b`),
`activity-2-bg` (`#1d4531`), `activity-3-bg` (`#244b37`), and `activity-4-bg`
(`#28583c`), from least to most prominent. CSS owner defines these in both dark
selector blocks. Caller owner uses the original literal as the variable fallback.
For example `var(--vpsadmin-warning-bg, #FFE27A)` or
`var(--vpsadmin-table-heading-bg, #5EAFFF); color:var(--vpsadmin-table-heading-text, #FFF); ...`.
Additional CSS-only tokens are allowed; new shared caller tokens need direct
architect/CSS-owner clarification first.

Palette calculation (sRGB relative luminance, 2026-12-10): core text/links on
surface are 11.23:1 / 6.58:1, and on row-hover 7.85:1 / 4.60:1. Activity shades
were darkened before implementation release to retain normal-link contrast as
well as text contrast. Browser verification still checks actual cascaded colors.

B's measured refinement of border from `#7186a2` to `#93a6c0` is accepted:
the original missed 3:1 against raised/hover surfaces. Independently calculated
new contrast is 4.73:1 on surface, 3.96:1 on raised, 3.31:1 on row-hover,
3.84:1 on disabled and 5.78:1 on input. Both dark token blocks use the new
value; token semantics and all original light fallbacks remain unchanged.

Caller mapping confirmed with implementer2: recency `#99FF66`, `#66FF33`,
`#33CC00` use activity 2/3/4; privilege fills `#BBFFBB`, `#66FF66`, `#22FF22`
use activity 1/2/4. Current/open-session fills reuse the corresponding recency
mapping. Paid-state `#66FF66` uses success-bg. In
`table_tr('#fff', '#fff', 'nohover')`, only the first value is a background;
preserve the existing second class argument and identify it in the residual
inventory rather than changing unrelated class behavior.

Replace light raster surface images in dark mode using theme-owned variables
with original-image light fallbacks (or equivalent scoped overrides). Keep
branding, flags and semantic action icons intact; no blanket image inversion.
Inspect text/link contrast on every semantic fill, especially activity levels,
white unpaid-user links and table headings. Dark ordinary text/links should meet
WCAG AA 4.5:1; control boundaries/focus need 3:1. State colors supplement the
existing labels/icons; do not erase error/warning/success distinctions. Preserve
existing light contrast rather than making an unrelated light redesign.

Cover body/header/navigation/sidebar/footer, headings/perex/tips, tables and
zebra/hover/state rows, native form controls/disabled states/placeholders,
dropdowns, pagination, timestamp tooltips, overlays and heatmap-window chrome.
Explicit light mode on a dark OS must also retain light native form controls.

Bounded B follow-up confirmed with implementer1: rendered administrator incident
Overview/History load `admin-incidents.css` from
`forms/admin_incidents.forms.php::admin_incidents_layout()` via `{SCRIPT}`, after
theme.css. Its card white fill/border and narrow-layout white fill need dark
overrides. Keep them in B-owned theme.css, using explicit/automatic dark root
prefixes for sufficient specificity over the later page stylesheet. Change only
`.admin-incidents-view .admin-incident-entry` background and border-color; for
`body[data-admin-incidents] #cols .main`, override background only at
`max-width:700px`, preserving the desktop sidebar gradient and all page layout.
No page-stylesheet or PHP ownership expansion is needed. D receives the routes
`?page=incidents&action=overview` and `action=history` for visual coverage where
the existing strict fixture permits it. Do not silently build a new incident
fixture; report that coverage limit if the existing scenario does not serve them.

## Hardcoded source, vendor and chart boundary

Current caller inventory is confined to the following files:

- `webui/lib/functions.lib.php`: node/sysctl availability warnings.
- `webui/forms/{cluster,dataset,dns,networking,node,oom_reports,security_advisory,users,vps}.forms.php`:
  headings, disabled/state rows, changed values, paid/activity indicators.
- `webui/pages/page_{adminm,index,networking}.php`: activity/state rows and inline
  heading cells/links.

Change presentational color expressions only, preserving labels, escaping,
branches, calls, sorting, validation and authorization. Keep `table_td/table_tr`
signatures and behavior unchanged. Do not add a magic color translator in the
helper or parse arbitrary style strings. Preserve caller layout declarations.
Update exact-string expectations in `NetworkAvailabilityTest.php` and
`NodeEvidencePagesTest.php` as needed; their behavioral assertions must survive.

The inspected first-party JS does not draw local canvas/SVG charts or set color
values. Transaction updates use existing CSS classes. Munin graphs are external
raster images emitted by `webui/lib/munin.lib.php`; heatmaps and console are
external iframe content. Keep those data images and remote documents unchanged,
with legible surrounding chrome and a light image backing where necessary.
The WebUI cannot recolor a remote chart's axes/legend safely; never invert data
series or inject into cross-origin frames. Existing jQuery/MooTools/vendor code,
unused sample `template/index.html`, AppleDouble `._*` files and legacy IE-only
CSS are not a theme-refactoring target. Inspect any newly discovered rendered
color owner and report it rather than silently broadening scope.

## Implementation packages

| Package / proposed owner | Exclusive files and deliverable | Dependencies / acceptance |
| --- | --- | --- |
| A / implementer0 | `webui/template/template.html`, `webui/public/index.php`, new `webui/public/js/theme.js`, WebUI gettext catalogs; controls, bootstrap, localized labels, stylesheet/script inclusion | Stable root/storage/control contract above. Coordinate selector-only details with B. No API/session preference. Demonstrate all modes and graceful storage failure; no auth/language regression. |
| B / implementer1 | `webui/public/template/css/{main,scheme,print}.css`, new `theme.css`; palette, existing selectors/images and controls styling | Stable A markup selectors and C token names. All listed UI surfaces, semantic states, light parity and print behavior; measure dark contrast and inspect header fit. No PHP/template edits. |
| C / implementer2 | Exact PHP caller inventory above plus affected existing PHPUnit expectation files; semantic variables in presentational strings | Stable shared tokens from this brief; independent of A/B execution because fallbacks preserve light. Enumerate residual literal matches and explain intentional ones; preserve all data/action behavior. No helper contract change. |
| D / implementer3 | Theme spec/scenario, transaction refresh assertion, minimal artifact export and CI registration; exact boundary below | Brief ready for lead release. Runtime execution depends on A–C and environment setup. Own behavior assertions, screenshots, selections and follow-up failures. No application edits. |
| E / implementer4, after setup acceptance/capacity | Bounded KB impact and final verification evidence assembly; exact source files only if impact demonstrates need and lead allocates | Do not create a contracts branch merely to occupy capacity. Assess affected existing captures/claims; deliver impact decision to lead. Long-check execution and evidence can remain with D if that avoids duplication. |

Every package supplies changed paths, exact base/head, check commands/results,
limitations and any deviations. Commit/index/rebase windows are lead-owned and
serialized; disjoint file edits proceed concurrently. Routine technical questions
go directly to actual same-session peers. Scope/ownership changes go to the lead.

## Package D: browser behavior and evidence

Owner: implementer3. Exact new files: `tests/playwright/webui/specs/theme.spec.cjs`
and `tests/playwright/webui/lib/mock/scenarios/theme.cjs`. Use existing
`mockJourney`, `withSession` and actual packaged PHP rendering; register the
factory in `lib/mock/scenarios/index.cjs` and the literal `theme = [ "theme" ];`
script in `tests/suite/webui-mock.nix` (runner ID `webui#theme`). Reuse
`readonlyOverview()` data where useful, but do not instantiate whole existing
journeys and relax their finite request requirements. Keep theme fixture method,
path/query, body, role and cardinality declarations explicit. Avoid copied HTML,
application test seams, generic fixture expansion or a new screenshot harness.
Reusing `readonlyOverview()` data does not grant anonymous access to its full
action set: expose only the existing public stats/status/news metadata for
guests, following the auth fixture convention. Authenticated node/location/
environment actions remain in their corresponding role metadata.

D explicitly retains a browser-coverage gap for the administrator incident
cards and their 700px layout override: its focused scenario has no such fixture,
and the existing incident spec does not establish those routes. This is a
reported limitation, not passing runtime evidence or an instruction to expand
the fixture. The lead decides whether further verification is needed.

Additional owned test/registration files:

- `tests/playwright/webui/specs/transactions.spec.cjs`: extend its existing
  dashboard-updater case to select dark before refresh and check actual inserted
  rows/readable computed colors, then light again. Preserve its existing
  localized refresh assertions and finite transaction scenario. This is the
  dynamic-state check; do not make a second transaction simulator in theme.cjs.
- `tests/ci-inventory.json`: add `webui#theme`, test_name
  `vpsadmin-webui-mock`, layer `mock`, operations `["ui-theme"]`, core `false`.
- `tests/ci-selection.yml`: exact spec/scenario mappings and actual shared helper
  consumers (auth/webui helper imports, plus navigation-readonly if importing
  `readonlyOverview`). Existing `ui-shared` union still selects all mocks.
- `tests/ci-selection-test.rb`: exact new private-consumer checks and shared
  consumer expectations. `tests/ci-tags.nix`: extend existing script-tag mapping
  only as its convention requires; exact case tag derives from inventory.
- `tests/suite/webui-mock.nix`: bounded export of specifically named successful
  visual PNGs through the existing `pull_file`/SharedDir mechanism. Do not copy
  private rejection receipts or create a separate artifact subsystem.
- `.github/workflows/ci.yml`, after lead releases this additional file boundary:
  add only the narrow theme-PNG path below to the existing `upload-test-logs`
  step's `with.paths`. Retain its action/ref, name, conditions, upload and cleanup
  behavior; no new action, encoding format or artifact framework.

The parent is already discovered; no new parent or generated-metadata commit.
`tests/webui-prepared-suite.nix` discovers files automatically. It builds
metadata/rendered auth with temporary MariaDB/Rack, while browser VM has only
PHP/nginx/strict fixtures (4 vCPU, 2048 MiB). Parent cost remains default 10,
unmeasured here; do not claim fast cold preparation or tune cost without evidence.

Use a bounded matrix rather than multiplying every state by every page:

1. Guest normal `/` and `/?page=login` both expose the shared controls before
   authentication. Bare `page=login` does not redirect; only `action=login`
   requests OAuth. Fresh contexts in both OS schemes select Auto and show the
   corresponding computed palette. Change OS while Auto is selected and verify
   live update. Explicit Light/Dark override the opposite OS; reload retains it.
2. Verify invalid preference falls back to Auto; localStorage read/write failure
   still permits switching the current page; a same-origin second tab and
   storage clear update mode. Do not promise persistence when storage is denied.
3. Use native keyboard navigation and assert names/checked state/focus cue.
   Capture English/Czech guest headers, with flags and login button unobstructed.
4. Perform the existing real PHP/OAuth login/logout helper flow using the tiny
   theme scenario's finite session scaffolding. Assert preference on returning
   to PHP, authenticated header/account menu, language change and after logout.
   Do not assert theme propagation to API-owned OAuth pages. Include admin header
   fit, notably its search, session countdown and account controls.
5. Use real public overview tables and `/?page=history` (without `list=1`) for
   the real user-session filter form. The latter renders inputs/checkbox/submit
   without object-history list calls; expose its metadata explicitly. A callback
   with `error=access_denied` can exercise the real PHP error perex without a
   mutation. Check representative surfaces, form values, headings, status rows,
   menu and feedback in both themes. Theme assertions supplement existing
   behavioral tests rather than reproducing every application workflow.
6. With JavaScript disabled, load `/?page=about` in a fresh dark-OS context:
   automatic dark colors work, theme controls are hidden and language/login
   controls remain available. No OAuth completion is needed for this case.
   Emulate print with explicit Dark and verify light content and hidden switcher.

Take successful screenshots using `testInfo.outputPath(...)` as in the existing
admin-cluster spec, with mode/OS/locale/page in filenames. Save representative
guest English/Czech, authenticated overview/form and admin header pairs; shared
color surfaces can be combined in these captures. View the actual exported PNGs
and record visual findings. Failure-only screenshots/retained traces remain the
normal diagnostics. Confirm host export paths in the completion report; VM-only
screenshots are not a reviewable visual artifact. Keep files untracked under the
session's artifact root. External raster/iframe content needs no new fixtures.

CI image retention is direct PNG upload, not Base64 text companions. The first
successful focused run at `0aee956424563b2fef5280e83a8d541871cce3f6`
passed theme 9/9 and transactions 5/5, but proved that transfer alone is not
retention: pinned osvm SharedDir teardown deletes `shared-dir`, including all ten
pulled PNGs. Logs established that copies existed before teardown; no images
survived for visual acceptance. The earlier SharedDir upload glob is superseded
by the following bounded correction inside D's existing owned export block.

Keep the exact ten-basename allowlist, then immediately copy each `pull_file`
result to `<native-test-state>/theme-visuals/<original-approved-basename>.png`
using ordinary Ruby FileUtils. In the observed pinned path,
`<native-test-state>/shared-dir/pull/<encoded-name>`, three parent directories
from the file reach the native test state. Confirm the `shared-dir/pull` shape
before deriving that destination; do not assume the random encoded filename
preserves the original basename. Derive the target name from the already
allowlisted guest path. Create only the `theme-visuals` sibling, outside the
SharedDir subtree that teardown destroys. Compare source/copy SHA256 and log
the retained destination while both files exist; fail export on missing or
unequal bytes. No change to native cleanup or lifecycle behavior is needed.

Replace the previous single PNG path in the existing workflow upload list with:

```yaml
${{ steps.prepare-tests.outputs.state-directory }}/**/theme-visuals/theme-visual-*.png
```

The private native-state directory and original filename prefix narrow selection
to deliberate theme captures; generic `**/*.png` would be unnecessarily broad.
The existing upload action passes these paths directly to upload-artifact;
following CI cleanup already depends on upload success. After this correction,
one complete theme-script run is justified to produce and verify retained images;
unchanged passing transaction behavior does not need another run solely for
images. After native teardown, verify all ten actual PNG files still exist with
matching hashes, copy them to ignored session storage and view them before
claiming the user image deliverable complete. For CI retention, also inspect the
exact run/attempt's test-log artifact. A pre-teardown copy log or an artifact
containing only logs does not prove image retention. Existing KB screenshots
and pins remain untouched. This is a local export fix, not a new screenshot
framework, serialization format or reason to disable ordinary cleanup.

Quick checks, before final review:

```sh
nix shell --inputs-from . nixpkgs#nodejs -c node --check PATH_TO_CHANGED_JS
nix shell --inputs-from . nixpkgs#ruby_3_4 -c ruby tests/ci-selection-test.rb
nix shell --inputs-from . nixpkgs#ruby_3_4 -c ruby tests/ci-qualification-test.rb
nix shell --inputs-from . nixpkgs#ruby_3_4 -c ruby tools/select_ci_tests.rb --check-inventory
nix shell --inputs-from . nixpkgs#actionlint nixpkgs#shellcheck -c actionlint
./test-runner.sh ls 'webui#*'
./test-runner.sh ls --filter 'tag=ci-case-webui..theme'
```

Feed new private spec/scenario and shared runtime filenames into the existing
selector to prove exact private selection and unchanged shared unions. Syntax
checks do not qualify the browser. After intended commits, quick checks and lead
independent review, use monitored execution for `./test-runner.sh test
'webui#theme'`, then `./test-runner.sh test 'webui#*'` for shared header/CSS
coverage. If the full retained batch includes the exact focused script and no
prior diagnosis requires a focused run, the lead may run it once rather than
duplicate passing work. The ordinary selected CI run may be that single browser
batch now that it retains PNGs; do not run a duplicate local full suite solely
for images. Record actual complete-branch selection: D's inventory/selection
policy changes can also select wire and reviewed core tests, so do not claim
the branch necessarily selects only mocks. Follow documented prepared-suite/three Node component
checks when selected; building the prepared suite is not assumed to be quick.
Strict missing/unexpected requests or parser/preparation failures require bounded
diagnosis before another costly run. Backend/wire/node suites are not necessary
to establish a browser-local color preference; ordinary selected CI obligations
still apply. Stop at this coverage unless changes or failures justify more.

## Verification, compatibility and recovery

Quick checks: owned PHP syntax and JavaScript syntax, repository hooks, relevant
existing PHPUnit regressions, gettext health for A, CSS diff/light-fallback audit
for B, and selector/inventory validation for D. Use the existing Nix shells;
implementer4 supplies exact setup commands. Browser testing belongs in the
existing packaged PHP/nginx mock lane, not a new preview framework or real-node
test. D's exact commands and execution order are recorded above.

Browser acceptance covers fresh auto in light/dark OS, live system changes in
auto, explicit override against opposite OS, storage persistence across reload,
language/navigation/login/logout, invalid/blocked storage, cross-tab preference,
keyboard radio/focus/checked accessibility, no-JS automatic fallback, print,
guest/member/admin header fit, state tables, forms and dynamic transaction rows.
Collect representative light/dark screenshots (English and Czech header/login,
member VPS/detail/form, admin state table). Visually inspect them; computed color
assertions alone do not prove a good theme. Keep raw screenshots/logs untracked.

Independent final review follows all intended commits and passing quick checks,
before long browser/integration runs. Reuse unchanged evidence and stop after the
chosen acceptance batch; unexpected kernel builds require stopping and diagnosis.

No persisted server state, migrations, API/client/daemon protocol or Nix options
change. Old/new backends remain interchangeable. Browser preference contains no
secret and old WebUI ignores it on rollback. Deploy the ordinary WebUI asset
package together; retain normal asset behavior and inspect cached-page behavior.
Rollback restores the prior WebUI package; no migration or storage deletion is
needed. This design authorizes neither deployment nor integration/lifecycle work.

## KB relevance assessment

Implementer4's bounded read-only assessment used freshly verified
`vpsfree-kb-contracts` remote master
`80dcb9796fe94d11136646cc951420aba860178b`, whose existing contract pins target
vpsAdmin `8df386afd5c32d8c03589fa4bd60f77509780a90`. Findings:

- 47 semantic controls and 38 paths contain no theme instruction. Existing
  `session.login` and `member.edit-profile` intents, routes and labels remain
  unchanged. Fingerprints cover normalized landmark snippets with one context
  line, not entire template files; new unrelated header markup alone does not
  justify updating them.
- Four managed bilingual page families (firewall, KVM, Guix, GRE) have no
  theme-dependent claims or runtime tests.
- 60 capture concepts (54 WebUI, five console, one CLI) use explicit content,
  navigation, form or terminal crops. None targets header/langbox/logbox.
  `lib/capture-session.cjs` clips to target unions; its usual helpers target
  `#content-in` or `#nav`. The assessor visually inspected existing English
  members-list and Czech ip-address-list media and confirmed header exclusion.
- `lib/browser.cjs` creates fresh capture contexts with locale, timezone and
  viewport but no explicit colorScheme/preference. A future deliberate recapture
  against automatic-theme source must explicitly qualify/select Light for the
  existing light concepts. Existing media retains its original source provenance.

Design decision: no contracts branch/pin/prose/media edit is currently required.
Use D's already-planned light visual evidence to confirm unchanged in-crop layout,
labels and colors. Reopen this decision only for actual light crop drift or a
separately chosen theme documentation claim. Optional dark appearance alone does
not require duplicating existing KB images. No contract check or new capture was
run by this assessment, and no existing media is represented as recaptured.
Production KB writes remain separately approval-gated.

Explicit user direction relayed by lead: “KB screenshots should remain as they
are, i.e. use the light theme”. Preserve existing KB media and pins. New dark
screenshots are session verification artifacts only. If verification discovers
unexpected light layout or semantic drift, report it to the lead; do not
recapture or update KB media under this package.

Durable developer explanation is limited to inline maintenance comments near
the owned CSS/JS: preference semantics, token/fallback convention and external
image boundary. The lead accepted this destination; no general product page is
needed. Session-specific commands and screenshots remain here.
