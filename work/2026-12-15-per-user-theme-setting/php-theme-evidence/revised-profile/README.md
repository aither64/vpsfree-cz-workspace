# Revised PHP profile screenshots

**Default theme:** and **Výchozí vzhled:** sit directly below the language selector in the Member form, above the time zone selector and the existing Save button. The screenshots show a saved Dark theme with a Light browser override.

- [English profile](profile-theme-en-desktop.png)
- [Czech profile](profile-theme-cs-desktop.png)

## Capture provenance

Captured 2026-12-15 17:54 UTC at vpsadmin `3adc0a46982b9ababfc22c580759da6c59e5fed0`, tree `cd0bccac6f838c8295fe330186259e1236e197f1`. The PHP app, assets and `users-self-service` mock scenario came from a Git archive of that commit. Chromium 152.0.7977.75 through Playwright 1.61.0 used a 1440 × 900 viewport and captured the Member form. The PHP 8.4.28 preview used disposable synthetic fixture-user sessions and cached projected API descriptions from `/nix/store/9rppfg1zvyvwgmzalcpd2sfbk9ijirjz-webui-prepared-suite` with source ID `a5c0318f0fa71addd3ebb29097265ae182ebe37da27885a01b7d47b338088e86`. The session service registration was `363dca13-6d3e-4128-9067-9e9d5997cf01`.

In both languages the browser verified the exact accessible name with the trailing colon, the label association, row order, and one Save. The form showed the saved account theme while the header selected a Light browser override. The header's account reset restored Dark. The capture recorded zero API writes, rejected mock requests and page errors.

The earlier combined-save browser smoke at `862fe16ffc694029c4500fa16138e3e41b2fe49e` used service `c6221478-46ae-49e1-ada8-deed174d57c0`. It exercised a rejected User Update, a successful User Update followed by a rejected theme Set, and a theme-only retry. The fixture recorded those four ordered writes with zero rejected mock requests. On partial success the browser showed the confirmed member update and kept the theme draft for retry.

| PNG | Pixels | Bytes | SHA-256 |
| --- | --- | --- | --- |
| `profile-theme-en-desktop.png` | 828 × 449 | 36,842 | `8bfc93c9220c72164eb219b23ebad7d5cc58c1859dbd7259eb2bbe3b36d00805` |
| `profile-theme-cs-desktop.png` | 828 × 449 | 40,526 | `7bd505eaec2bf0f5bf4210852b9b0efc1a955361f94b98db7f1695a4c77b3763` |
