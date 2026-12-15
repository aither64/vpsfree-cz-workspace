# PHP WebUI cyan checkpoint at be665d47

The later review uses amber and cream. These Dark PNGs retain the earlier cyan colors.

| Page | Dark baseline | Reviewed Dark | Reviewed Light |
| --- | --- | --- | --- |
| Member Overview | [PNG](../php-overview-parity-baseline-dark-desktop.png) | [PNG](php-overview-final-dark-desktop.png) | [PNG](../php-overview-final-light-desktop.png) |
| Member History | [PNG](../php-history-parity-baseline-dark-desktop.png) | [PNG](php-history-final-dark-desktop.png) | [PNG](../php-history-final-light-desktop.png) |

The four reviewed full-page PNGs are from vpsadmin
`be665d472f0fdeee3faa528b4a39b17eb89c4363`, tree
`fc3baab73dffbf967fcd886c131898dd3200856d`. The stylesheet SHA-256 is
`c2ab46bbd921f9e6952723156eabbc8a545f0508697f35ce9750e55d6d9477bb`.
The original dark baseline is `3adc0a46982b9ababfc22c580759da6c59e5fed0`.
The [previous checkpoint at `df1fed681`](../checkpoint-df1fed681/evidence.md)
preserves its six PNGs and all four comparisons showing that Light changes
were confined to the container corners after accounting for the changing
revision and timing text.

## Dark link contrast

| Actual PHP link | At rest | Row hovered, pointer off the link | Link hovered |
| --- | ---: | ---: | ---: |
| Overview View all on the alternate row | 8.06:1 | 6.09:1 | 7.33:1 |
| History member link on the ordinary row | 10.04:1 | 6.09:1 | 7.33:1 |
| Completed transaction link on the green row | 9.52:1 | 9.52:1 | 11.46:1 |

The rest color is `#92f0ff` and the link hover color is `#e4faff`. The green
completed row retains its backing color when hovered. Explicit Dark and Auto
under a dark OS matched on both pages in the sampled colors, controls and
hover states. The [browser receipt](php-final-checks.json) records
the resolved backing RGB pairs and exact PNG checksums. The fixture includes a
completed transaction and excludes active-session rows.

Compared with `df1fed681`, changing those two values in both dark blocks
reproduces the reviewed stylesheet byte for byte. The Light screenshots use
the actual Light radio under a dark OS. Both pages matched the previous
computed Light palette, control shapes, sampled link hover, and the History
Object field’s keyboard focus. The original Light contrast is intentional.
The full pixel comparison remains attributed to the
[`df1fed681` checkpoint](../checkpoint-df1fed681/php-light-parity.json).

## Capture provenance

Captured at 20:03 UTC on 2026-12-15 in headless Chromium 152.0.7977.75 with
Playwright 1.59.1, a 1440 × 900 viewport, device scale factor 1 and English
with UTC. The actual PHP 8.4.28 app and fixture helpers came from the exact
Git archive. It used the same read-only Overview and History fixture and
synthetic member as the prior comparison. The cached Composer vendor output
`/nix/store/cychnih4i98a6672jj94xdn0x0ini7nz-vpsadmin-webui` matched the
Composer lock SHA-256
`0f4922f3dfb8a4bc2d64e49401d46c0713564522ceeb048759971bae26e686a9`.
The [checkpoint record](../checkpoint-df1fed681/evidence.md#capture-setup-and-revisions)
lists the reused API and browser inputs. Both desktop screenshots depict an
unhovered page after its assets loaded. The browser honored account Dark,
explicit Light and Dark, and returning to the account choice.

Expected CSS and JavaScript returned HTTP 200 and visible images loaded.
The fixture recorded 71 GETs and one OPTIONS, zero rejections, missing
obligations, writes, or canceled polls. There were no browser errors. PHP
logged its existing pagination parameter deprecation once. The capture was
served only on loopback under registration
`cec52f48-58dc-4fb9-93d6-ccfb5716ca0f`.

The [retirement receipt](../php-link-preview-retirement.json)
confirms the preview stopped at 20:04 UTC and zero temporary services remain.
Its two listeners were closed. The owned scratch and seven roots under
`gcroots/php-links/` were removed after all current and retained PNG
checksums were verified.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-15-dark-theme-contrast/)
