# Superseded PHP WebUI candidate screenshots

`804bafb5` is superseded by the dark-only contrast scope. These images record the earlier light and dark palette changes.

| Page | Baseline dark | Reviewed dark | Reviewed light |
| --- | --- | --- | --- |
| Member Overview | [PNG](../php-overview-baseline-dark-desktop.png) | [PNG](php-overview-final-dark-desktop.png) | [PNG](php-overview-final-light-desktop.png) |
| Member History | [PNG](../php-history-baseline-dark-desktop.png) | [PNG](php-history-final-dark-desktop.png) | [PNG](php-history-final-light-desktop.png) |

All six PNGs are full-page 1440 × 900 Chromium captures from the signed-in
PHP app. Baseline and final use the same synthetic content, browser, viewport,
scale and theme controls. The 820 px desktop check found the same 1150 px shell
and 330 px horizontal scroll on both revisions.

## Reviewed revision

Captured at 2026-12-15 19:26 UTC from vpsadmin
`804bafb5cd0c94d6b6ff2f8986a779c6bdc90659`, tree
`31db35ae2304f27aa5f75482e915410dc18f242f`. The archived `theme.css` matched
SHA-256 `7244fafc076febad5d05b4bc0514ea86a4ce2a5fbaeb563dc08bdb650101a2d2`.
The native PHP preview was registered as `php-contrast-final` under resource
`c891f95e-117e-470f-9606-9aa67571c93c`. The base-to-final diff touches the
theme stylesheet and two existing browser specs. The application and fixture
outside those paths came from the same Git archive workflow and the same
locked dependencies as the baseline. The intervening default-branch VPS
create change is outside both captures.

The final run verified saved Dark under OS Light, explicit Light and Dark
across navigation, and the account radio clearing the browser override. It
had zero JavaScript errors, browser console warnings, failed asset requests,
rejected fixture calls, missing fixture obligations, or API writes. One
background sidebar polling GET was canceled by Chromium during navigation or
teardown. The fixture completed 63 GETs and one OPTIONS. The successful run
had no PHP diagnostics. An earlier attempt logged one browser-canceled
sidebar poll and the same pre-existing PHP 8.4 pagination deprecation seen
during baseline setup.

The [final browser receipt](php-final-checks.json) records the RGB
pairs, clean screenshot checksums, four-sided border measurements and narrow
viewport results. The Object field and Show button use solid borders. A
sampled pixel at the midpoint of each side in both rest screenshots matched
its computed CSS color. Hover measurements use the actual computed control
fill and backing row after moving the browser pointer onto each control.
Keyboard focus was sampled after Tab moved from User session to Object.

| Text or fill sample | Reviewed light | Reviewed dark |
| --- | ---: | ---: |
| Version link, rest | 10.51:1 | 11.25:1 |
| Version link, hover | 16.48:1 | 16.85:1 |
| Overview table heading and PHP inline heading | 5.67:1 | 16.85:1 |
| Overview View all link, rest | 9.42:1 | 6.70:1 |
| Overview View all link, hover | 10.23:1 | 6.62:1 |
| Sidebar link | 8.18:1 | 8.33:1 |
| Completed transaction link | 9.36:1 | 7.90:1 |
| Edit profile link | 10.51:1 | 11.25:1 |
| Account dropdown link | 7.76:1 | 8.33:1 |
| History result member link | 11.17:1 | 8.33:1 |
| History Show label, rest | 5.87:1 | 9.77:1 |
| History Show label, hover | 4.78:1 | 7.58:1 |
| Overview ordinary to alternate row fill | 1.19:1 | 1.24:1 |
| Overview alternate to hovered row fill | 1.32:1 | 1.32:1 |

| History control and state | Light edge vs. fill / row | Dark edge vs. fill / row |
| --- | ---: | ---: |
| Object field, rest | 5.28 / 4.45 | 8.76 / 5.22 |
| Object field, hover | 5.28 / 3.38 | 8.76 / 3.94 |
| Show button, rest | 3.58 / 21.00 | 5.08 / 6.49 |
| Show button, hover | 4.40 / 13.42 | 3.94 / 3.94 |
| Object field keyboard outline vs. row | 9.42 | 6.70 |

Each ratio in the control table is expressed relative to 1. The main and
transaction cards and the account dropdown measure 4 px in both themes. The
joined sidebar title and list have 4 px outer corners and square touching
corners. The sampled dark View all link meets 4.5:1 and is below the 7:1 aim
for links on the main card. This capture covers two pages and sampled states.
The active-session Log link and other transaction status states are outside
this fixture.

## Baseline

Both PNGs are 1440 × 900. Playwright 1.59.1 drove headless Chromium
152.0.7977.75 at 1440 × 900 CSS pixels, device scale factor 1, OS appearance
Light, and English with UTC. It captured the full page from the header through
the footer, after the visible images and fonts loaded. Hover and focus checks
ran separately. The PNGs contain only synthetic member content. The WebUI’s
own session timer and API timing are live and can vary between otherwise
matched captures.

Captured at 2026-12-15 18:49 UTC from vpsadmin
`3adc0a46982b9ababfc22c580759da6c59e5fed0`, tree
`cd0bccac6f838c8295fe330186259e1236e197f1`. The app and fixture helpers came
from the exact Git archive. The native PHP 8.4.28 preview used the matching
Nix Composer dependencies and a private config mount. It was registered as
`php-contrast-baseline` under resource
`10c43233-78b8-403f-9abc-7cc2e8e8fbb5`. Browser and PHP sent API traffic only
to the loopback fixture.

The fixture uses the existing read-only Overview and History scenarios with
one synthetic member, node, news item, completed transaction, History result
and saved account preference. The reused projected HaveAPI declarations and
configuration are from the prepared-suite output
`/nix/store/9rppfg1zvyvwgmzalcpd2sfbk9ijirjz-webui-prepared-suite`, source ID
`a5c0318f0fa71addd3ebb29097265ae182ebe37da27885a01b7d47b338088e86`.
Composer lock SHA-256 is
`0f4922f3dfb8a4bc2d64e49401d46c0713564522ceeb048759971bae26e686a9`.
The capture seeds the ordinary signed-in PHP session. It checks the account
Dark fallback under OS Light, the explicit Light and Dark radio choices
across navigation, and the account radio clearing the browser override. The
browser captures and contrast samples cover the selected pages and states.
The packaged VM, OAuth login, forced colors and backend behavior are outside
this capture.

## Baseline browser checks

All three screen stylesheets, the theme and HaveAPI scripts, jQuery and PHP
configuration JavaScript returned HTTP 200. There were zero JavaScript errors,
browser console warnings, failed asset requests, rejected fixture calls, missing
fixture obligations or API writes. The fixture recorded 62 GETs and one OPTIONS.
The successful capture has no PHP warnings, notices or fatal errors. The setup
attempts exposed a browser socket path limit and missing session metadata. Both
were corrected before the successful run. The first attempt also logged a
pre-existing PHP 8.4 implicit-nullability deprecation in `pagination.lib.php`.

Ratios use the computed foreground and nearest opaque background of each
sample. The [browser receipt](../php-baseline-checks.json) contains
RGB pairs, PNG checksums, corner radii and the keyboard and hover results.

| Sample | Baseline light | Baseline dark |
| --- | ---: | ---: |
| Overview table heading and PHP inline heading | 2.32:1 | 15.83:1 |
| Overview View all link | 2.52:1 | 5.12:1 |
| Overview View all link hovered | 2.73:1 | 6.46:1 |
| Overview sidebar link | 2.99:1 | 5.57:1 |
| Completed transaction link | 2.50:1 | 5.88:1 |
| Edit profile link | 5.52:1 | 8.37:1 |
| Open account menu link | 2.84:1 | 5.57:1 |
| History result member link | 2.99:1 | 5.57:1 |
| History Show label, default and hovered | 3.03:1 | 9.41:1 |
| History Object field edge versus surrounding cell | 3.83:1 | 4.14:1 |
| History Object keyboard focus versus surrounding cell | 16.05:1 | 5.12:1 |
| Overview ordinary to alternate row fill | 1.19:1 | 1.09:1 |
| Overview alternate to hovered row fill | 1.32:1 | 1.10:1 |

The main and transaction cards were 8 px, the joined sidebar title and list
had 8 px outer corners and square touching corners, and the account dropdown
was 6 px in both modes. At 820 × 900 in desktop Chromium, both pages kept
the existing 1150 px fixed-width shell and scrolled 330 px horizontally. The
sidebar starts at x=850 and the theme controls fit within the full-width header.
The bounded check used desktop rendering and produced no additional PNG.

## Capture handoff

Preview commands and source snapshots stayed outside the vpsadmin worktree.
The package changes only the capture evidence. The packaged browser checks
remain in the lead-coordinated verification scope.

Both registered previews were stopped at 19:28 UTC. The
[retirement receipt](../php-preview-retirement.json) confirms their
IDs and zero active services. The four owned loopback listeners were closed.
The disposable snapshots, browser runtime and seven independent GC roots were
removed after verifying that all six published PNGs matched their checksums.

The following cached inputs were rooted on the workspace host at
`work/2026-12-15-dark-theme-contrast/gcroots/php-capture/<name>` for the
comparison. The baseline and final preview used the same outputs.

| Root | Nix store output |
| --- | --- |
| metadata | `/nix/store/9rppfg1zvyvwgmzalcpd2sfbk9ijirjz-webui-prepared-suite` |
| vendor | `/nix/store/40n6bp5mngy0wdj2d9n3ri47id5da8n2-vpsadmin-webui` |
| node | `/nix/store/l07gdbxylzfl8pbx9pxy6fyg95w4hjwy-nodejs-24.19.0` |
| bubblewrap | `/nix/store/1hdv13fdl67zzkjaydylpmnlxvfmcgf2-bubblewrap-0.12.0` |
| locales | `/nix/store/3690zlfi7xknfmnccwrvh5i4bhmax9xs-glibc-locales-2.42-100` |
| browser | `/nix/store/789yhb4v2kq51jwl4acmmjvxs7mfrlhv-chromium-152.0.7977.75` |
| playwright | `/nix/store/i1q9sm7fvpbls76s3wdsz35kfk6s9gg0-vpsadmin-webui-mock-node-modules` |

The vendor package also rooted the PHP runtime
`/nix/store/cc1v0h3rik5qjx5nbjkkqrjxyzd3qznn-php-with-extensions-8.4.28`.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-15-dark-theme-contrast/)
