# PHP WebUI checkpoint at df1fed681

This record preserves the corner-only Light comparison and its PNGs before the dark-link refinement.

The corrected revision changes the dark palette and the container corners.
The Light palette and control styling match the original base in both tested
ways of reaching Light.

| Page | Dark baseline | Reviewed Dark | Reviewed Light |
| --- | --- | --- | --- |
| Member Overview | [PNG](../php-overview-parity-baseline-dark-desktop.png) | [PNG](php-overview-final-dark-desktop.png) | [PNG](php-overview-final-light-desktop.png) |
| Member History | [PNG](../php-history-parity-baseline-dark-desktop.png) | [PNG](php-history-final-dark-desktop.png) | [PNG](php-history-final-light-desktop.png) |

| Matched Light pair | Baseline | Reviewed |
| --- | --- | --- |
| Overview, explicit Light with OS dark | [PNG](../php-overview-baseline-light-os-dark-desktop.png) | [PNG](php-overview-final-light-desktop.png) |
| History, explicit Light with OS dark | [PNG](../php-history-baseline-light-os-dark-desktop.png) | [PNG](php-history-final-light-desktop.png) |
| Overview, Auto with OS light | [PNG](../php-overview-baseline-auto-os-light-desktop.png) | [PNG](php-overview-final-auto-os-light-desktop.png) |
| History, Auto with OS light | [PNG](../php-history-baseline-auto-os-light-desktop.png) | [PNG](php-history-final-auto-os-light-desktop.png) |

## Capture setup and revisions

These full-page captures use headless Chromium 152.0.7977.75 with Playwright
1.59.1, a 1440 × 900 viewport and device scale factor 1. The native PHP 8.4.28
preview renders the actual member pages from a Git archive, using the existing
read-only Overview and History fixtures and cached synthetic API declarations.
The fixture uses the same member, node, news item, completed transaction and
History result across cases. No production service or data is involved.

The [new baseline receipt](../php-parity-baseline-checks.json) records
commit `3adc0a46982b9ababfc22c580759da6c59e5fed0`, tree
`cd0bccac6f838c8295fe330186259e1236e197f1`, CSS checksum
`93a192d790f54c1c00dc2be32a05daa3f0107b4a2aeb3f7c756b9d7fd096176e`,
the browser settings and sampled states. Explicit Light overrides a saved
Dark setting with the OS set to dark. Auto uses the actual signed-in Automatic
theme control with a saved Auto preference and the OS set to light. It leaves
the root `data-theme` attribute absent. Both browser overrides persist across
page navigation, and the account radio clears the override.

The baseline ran at 19:36 UTC through preview registration
`c59b5d17-ca92-43df-a59b-024658063bf4`. All expected CSS/JS and visible
images loaded. Across both fixture scenarios there were 74 GETs and two
OPTIONS, zero rejected requests, writes, browser errors or canceled sidebar
polls. PHP logged its existing pagination parameter deprecation. The Light
baseline preserves the legacy contrast, including the 2.32:1 table heading and
3.03:1 History Show label.

The reviewed commit `df1fed68148ee85caf34f56fbfc1cfda7ba07c8e` has tree
`7a1cb1093738cf34993ae5f1f64fb5f57f33a8e6` and stylesheet SHA-256
`1a2b7138017ba5b05a9c64f63d39613c3785c0520dd2fcfcf87c119acca3776c`.
The [final browser receipt](php-final-checks.json) records the six
PNG checksums and the measured styles. The final run began at 19:43 UTC through
preview registration `c41035dc-2b58-462b-bae8-b9760e87e04f`. It recorded
88 fixture GETs and two OPTIONS, with zero rejections, missing obligations,
writes, browser errors or canceled sidebar polls. All expected CSS/JS and
visible images loaded. The existing PHP 8.4 pagination deprecation occurred
once in the final preview. At 820 px the existing shell stays 1150 px wide on
both pages, leaving 330 px of horizontal overflow.

Both revisions used the Nix Composer lock SHA-256
`0f4922f3dfb8a4bc2d64e49401d46c0713564522ceeb048759971bae26e686a9`
and cached HaveAPI prepared-suite metadata source
`a5c0318f0fa71addd3ebb29097265ae182ebe37da27885a01b7d47b338088e86`.
The exact Nix outputs are listed in the [earlier capture record](../superseded-804bafb5/evidence.md).
The preview uses a seeded signed-in PHP session and the normal browser
controls. The active-session Log link and other transaction status states are
outside these two pages. Packaged browser and CI checks are tracked separately.

## Light parity

The [pixel and computed-style receipt](php-light-parity.json) compares
each screenshot with the same mode at the base. The original PNGs are full-page
and unmodified. It counts RGB changes in measured container-corner rectangles,
revision glyphs, and changed or displaced footer glyphs. The session timer
showed 20 minutes in every capture and contributed zero differing pixels.
Individual glyph rectangles account for static footer text that shifts with
the rendered API time and abbreviated revision. The footer band and other
content remain in the comparison.

| Pair | Corner pixels | Header revision pixels | Footer text pixels | Other differing pixels |
| --- | ---: | ---: | ---: | ---: |
| Overview, explicit Light | 372 | 461 | 1,626 | 0 |
| History, explicit Light | 244 | 461 | 1,613 | 0 |
| Overview, Auto | 372 | 461 | 1,624 | 0 |
| History, Auto | 244 | 461 | 1,611 | 0 |

All four pairs matched for root state, sampled colors, native controls, focus,
held hover, status fills and geometry apart from the designed radii. Normalizing
the loopback port of the nav background resolved to the same asset bytes.
The sampled Light table heading remained 2.32:1 and the History Show label
3.03:1. The Light History Object field retained its 2 px inset border, and
its painted edge pixels matched on all four sides. The main and transaction
cards use 4 px corners. The open account menu changed from 6 px to 4 px.

A repeat capture of the exact base exercised the comparison before the final
run. It found 785 changing or displaced API timing glyph pixels and 15
one-level RGB differences at existing rounded edges, with no other differences.

## Dark measurements

| Sample | Baseline | Reviewed |
| --- | ---: | ---: |
| Overview View all link at rest | 5.12:1 | 6.70:1 |
| Sidebar completed transaction link | 5.88:1 | 7.90:1 |
| History Show border against its fill and row on hover | 2.64:1 | 3.94:1 |
| History Object field Tab focus outline against the row | 5.12:1 | 6.70:1 |
| Overview ordinary to alternate row fill | 1.09:1 | 1.24:1 |
| Overview alternate to hovered row fill | 1.10:1 | 1.32:1 |

The reviewed Dark Version link measured 11.25:1 at rest and 16.85:1 on hover.
The Dark Object field’s solid edge measured 8.76:1 against its fill and 5.22:1
against the surrounding row at rest, and 3.94:1 against the hovered row.
Its painted pixels and the Show button’s painted pixels matched the computed
border color on all four sides at rest. The Dark View all link clears 4.5:1
and remains below the 7:1 design aim.

The original [dark Overview](../php-overview-baseline-dark-desktop.png)
and [dark History](../php-history-baseline-dark-desktop.png) PNGs remain
available with their [browser measurements](../php-baseline-checks.json).
The four screenshots from `804bafb5` are historical evidence of a superseded
candidate. [Superseded screenshots and receipt](../superseded-804bafb5/evidence.md)

## Preview retirement

Both runs ended and their exact preview registrations were retired at 19:46
UTC. The [retirement receipt](../php-parity-preview-retirement.json)
shows zero active services. The four preview listeners closed. The owned
disposable snapshots, browser runtime and seven roots under
`gcroots/php-parity/` were removed after all 18 PNG checksums, including the
preserved earlier comparison, were verified.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-15-dark-theme-contrast/)
