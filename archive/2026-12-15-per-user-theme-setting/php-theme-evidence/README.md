# PHP theme screenshots

The [revised profile screenshots](revised-profile/README.md) show Default theme in the Member form, below Language. The profile images below record the earlier layout.

The profile screenshots show a saved Dark theme while the browser is using a Light override.
The signed-in headers show the account choice selected. The signed-out headers show the three browser controls.

| View | English | Czech |
| --- | --- | --- |
| Profile, desktop | [English](profile-theme-en-desktop.png) | [Czech](profile-theme-cs-desktop.png) |
| Signed-in header, desktop | [English](signed-in-header-en-desktop.png) | [Czech](signed-in-header-cs-desktop.png) |
| Signed-in header, mobile | [English](signed-in-header-en-mobile.png) | [Czech](signed-in-header-cs-mobile.png) |
| Signed-out header, desktop | [English](signed-out-header-en-desktop.png) | [Czech](signed-out-header-cs-desktop.png) |
| Signed-out header, mobile | [English](signed-out-header-en-mobile.png) | [Czech](signed-out-header-cs-mobile.png) |

Desktop uses a 1440 × 900 viewport. Mobile uses a 390 × 844 viewport at device scale factor 2.
The PHP layout retains its 1150 px viewport. Chromium scales it to fit the device, and the mobile PNGs retain that scale. The mobile screenshots are cropped to the header without resizing.

## Source and verification

- PHP source, assets and mock scenario came from a Git archive of `8e443712b0669023eca95c3afbe63c479ad6dd90`, tree `cd005b5b14de15130ce19e40a79dbd0bf0cf7326`. The app ran on PHP 8.4.28 with HaveAPI PHP client 0.33.0 from candidate Composer lock SHA-256 `0f4922f3dfb8a4bc2d64e49401d46c0713564522ceeb048759971bae26e686a9`.
- The existing `users-self-service` mock scenario used cached generated API descriptions from `/nix/store/9rppfg1zvyvwgmzalcpd2sfbk9ijirjz-webui-prepared-suite`, metadata source `a5c0318f0fa71addd3ebb29097265ae182ebe37da27885a01b7d47b338088e86`. This cache predates the candidate lock and supplies API declarations and synthetic configuration. All executed PHP and scenario source came from the candidate. The preview used disposable fixture-user PHP sessions and the ordinary profile route.
- Chromium 152.0.7977.75 and Playwright 1.61.0 covered both languages and sizes. The checks confirmed the three signed-out and four signed-in choices, localized account labels, saved Dark selection, and a Light browser override. The profile reset restored Dark and cleared local storage. The mock recorded four account theme reads, four tips reads, zero API writes and zero rejected requests.
- Captured at 2026-12-15 16:49 UTC through the registered loopback preview `8dd43678-2b4d-42b8-aa28-6b3f1c913aa5`. This was a browser capture of the native PHP preview. Packaged VM and OAuth journey verification are separate.

## PNG checksums

| File | Pixels | SHA-256 |
| --- | --- | --- |
| `profile-theme-cs-desktop.png` | 828 × 492 | `0959d8f8d41e3963d75748e383c29a5fe5e1c0c501ccf8be13e17474c1e45ea3` |
| `profile-theme-en-desktop.png` | 828 × 492 | `b3ea9212f8fe4e5048e6e6aac3f9ea7d913a1b3233bcbe34a9c725dbed7f7ec0` |
| `signed-in-header-cs-desktop.png` | 1440 × 142 | `f6380503a307c3580e31e81ddcc8f42d85562c6223068de2af961b0546bfe8dc` |
| `signed-in-header-cs-mobile.png` | 780 × 105 | `711c2ab57ad2838207244a10f86546504d24ba1a43a390e01bce48b8c45e479c` |
| `signed-in-header-en-desktop.png` | 1440 × 142 | `0128f07c506493c229700d5a6a3dd2a1e48c15d49b6bd7da1756c0ad2a444fad` |
| `signed-in-header-en-mobile.png` | 780 × 105 | `5273310b024a6dca8ca489b14aef657027993abaf8c5a5117f9dd50c0171e684` |
| `signed-out-header-cs-desktop.png` | 1440 × 142 | `6a80adc713efa4d6d0a88e53b89fa37e7a424e357dfeb38017e3b53ec4d377bf` |
| `signed-out-header-cs-mobile.png` | 780 × 105 | `e83f9a06815e8b020009a6308bbd6d788ce53897bc1eab2a58e2ce8c108937bc` |
| `signed-out-header-en-desktop.png` | 1440 × 142 | `e8d797bb3ff2bc2e04b10a81abed4d641da50662a83630ef713fc97f243e5aad` |
| `signed-out-header-en-mobile.png` | 780 × 105 | `76802c023f4eb6f8121fed7071ad6b9e4682764a29cc81ea9f4566dd8816c73c` |
