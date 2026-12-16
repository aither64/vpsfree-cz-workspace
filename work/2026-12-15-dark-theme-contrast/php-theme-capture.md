# PHP WebUI theme screenshots

| Page | Original Dark | Reviewed Dark with amber links | Retained Light |
| --- | --- | --- | --- |
| Member Overview | [PNG](screenshots/php-overview-parity-baseline-dark-desktop.png) | [PNG](screenshots/php-overview-final-dark-desktop.png) | [PNG](screenshots/php-overview-final-light-desktop.png) |
| Member History | [PNG](screenshots/php-history-parity-baseline-dark-desktop.png) | [PNG](screenshots/php-history-final-dark-desktop.png) | [PNG](screenshots/php-history-final-light-desktop.png) |

The two new Dark PNGs come from vpsadmin
`5a237e45d4c264eb1e1cde2cc4a05bce95999f8c`, tree
`4d5edd502d2f5bdc31b9103c3a86100644e92773`. The stylesheet SHA-256 is
`e64d35c4ded59254a37707691c5b21d0ebd6a5df788e8cdd7ef078e93115a4f1`.
The original Dark baseline is `3adc0a46982b9ababfc22c580759da6c59e5fed0`.
The retained Light PNGs are from `be665d472f0fdeee3faa528b4a39b17eb89c4363`.
The earlier [cyan checkpoint](screenshots/checkpoint-be665d47/evidence.md)
includes its two Dark PNGs and four-image receipt.

## Dark link contrast

| Actual PHP link | At rest | Row hovered, pointer off the link | Link hovered |
| --- | ---: | ---: | ---: |
| Overview View all on the alternate row | 8.24:1 | 6.23:1 | 7.51:1 |
| History member link on the ordinary row | 10.26:1 | 6.23:1 | 7.51:1 |
| Completed transaction link on the green row | 9.73:1 | 9.73:1 | 11.73:1 |

The links use amber `#ffe19a` at rest and cream `#fff9e0` on direct hover.
The sampled links retain their underline, and the completed row retains its
green backing. The fixture covers the completed status. The
[browser receipt](screenshots/php-final-checks.json) records the RGB samples,
exact PNG checksums, and results.

## Light evidence

Replacing the two link values in both Dark blocks of the cyan stylesheet
reproduced the final stylesheet byte for byte. The final Overview spot check
used the Light radio under a dark OS and matched the cyan checkpoint's root
state, table heading, and striped and completed-row links at rest and on
hover. The two Light PNGs retain the cyan revision label. The earlier
[`df1fed681` full Light comparisons](screenshots/checkpoint-df1fed681/evidence.md)
remain attributed to that revision and cover both explicit Light under a dark
OS and Auto under a light OS.

## Capture provenance

Captured 2026-12-15 20:15 UTC in headless Chromium 152.0.7977.75 with
Playwright 1.59.1. Both images are uncropped, full-page 1440 × 900 at device
scale factor 1, in English with UTC. The actual PHP 8.4.28 app and fixture
helpers came from the exact Git archive. The preview reused the previous
read-only Overview and History fixtures and Composer-lock-matched
dependencies. It used the browser Dark override and verified that returning
to the account choice cleared the override. Hover measurements ran separately
from the clean PNGs.

Expected CSS and JavaScript returned HTTP 200 and visible images loaded.
The fixture recorded 40 GETs and one OPTIONS, zero rejections, missing
obligations or writes. One sidebar polling GET was canceled. The browser
recorded no other errors. PHP logged its existing pagination parameter
deprecation once. The capture was served only on loopback under registration
`c548c11e-456c-4c8f-aad9-c60fa509a7ab`.

The [retirement receipt](screenshots/php-amber-preview-retirement.json)
confirms the preview stopped at 20:16 UTC and zero temporary services remain.
Both preview listeners closed. The owned scratch and seven temporary Nix roots
were removed after verifying all current and retained PNG checksums.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-15-dark-theme-contrast/)
