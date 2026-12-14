# Remote-console theme investigation — 2026-12-12

Source-only finding, not runtime verification. Owner implementer2; design owner
architect0. No application edits, checks, network, token or console actions.

## Result and source boundary

Both PHP and React are affected. Their own document themes do not reach the
shared iframe renderer. The owner is `vpsadmin/console_router`, with vendored
xterm and simple-keyboard; no second console application is needed.

- PHP PRIMARY `2c69e2350ddea8cdc8df45594196ec65c80e19e9`:
  `webui/pages/page_console.php:25–45` constructs the session URL and iframe;
  `console_router/lib/vpsadmin/console_router/server.rb:27–41` checks the
  session and renders `views/console.erb`. That template loads `console.js`
  and `keyboard.js`; `vzconsole.js` is not loaded by the current template.
- React registered `dev/oauth-theme-20261126` at
  `3796b207d9276fd035f5c0c3b6edb37f36cd751e`:
  `src/pages/app/vps/VpsConsoleFrame.tsx:69–76` embeds that same document.
  `/app/vps/:id/console` and `/admin/vps/:id/console` share this page/frame
  (`src/routes/router.tsx:177,379`).
- Actual current interface: `/console/:id?session=...`; no theme parameter,
  postMessage sender or receiver exists in either embedding or the router.
  `console.js:7` uses `new Terminal()`; body has no theme rules. The vendored
  keyboard CSS uses light #ececec/#fff surfaces; local `keyboard.css` contains
  fixed selected-key colors. Parent CSS cannot style cross-origin contents.
- Transport is XHR POST polling at 50ms, not WebSocket. The feed fields are
  exactly width, height, keys and session (`console.js:97–130`). The Ruby CLI
  `client/lib/vpsadmin/cli/commands/vps_remote_console.rb` consumes only that
  feed, so it is an unaffected nonbrowser consumer.

## Existing theme and lifetime seams

React `src/app/theme.tsx:18–70` already provides `useTheme().effective` as
light/dark from preference and live OS changes. PHP `webui/public/js/theme.js`
applies/removes root `data-theme`; Auto is CSS prefers-color-scheme. A console
caller can observe only that attribute plus matchMedia without editing the
shared theme controller or persistence/auth logic.

React memoizes the console URL from token/server/VPS only (`VpsConsolePage.tsx:
158–160`), and the iframe key uses URL plus explicit reconnect nonce. Preserve
that lifetime. Token Show every15s retains a renewed session; theme updates
must not create/revoke tokens, reload the iframe, or restart the terminal.
Current onLoad sets loaded=true/problem=false (`VpsConsolePage.tsx:455–456`).
The child loads scripts synchronously and constructs the console/keyboard
before document load; send the latest theme on that load and on changes.
An early dropped theme message must be corrected by load resend, not polling.

PHP currently sets iframe src in markup and again via contentWindow.location.
The optional origin must be bound before the initial active navigation, not
appended later to a connected session. Attach its load sender before navigation.

React parent shells also hardcode black/white at VpsConsoleFrame42,52,56,73
and ConsoleViewport48. Existing `bg-code` is a theme-aware token through
`tailwind.config.js:61`/`src/styles/index.css`; reuse existing semantic
background/foreground roles for loading, fallback, iframe and letterbox.
Preserve 1280×920 layout/scaling, focus behavior and clipboard allow policy.

## Smallest compatible extension for architect disposition

Architect's optional stable `parent_origin=location.origin` bootstrap fits the
current route: only session is passed to router authentication. Bind exactly
one canonical http(s) serialized origin. Child accepts only its parent window,
that exact origin and a strict public light/dark theme payload. Parent sends
only to the actual frame URL's exact origin. No wildcard, session/input data,
new authentication authority or credential access belongs in this message.
No child/source CSP contradiction was found; live proxy framing was not probed.

No origin/invalid origin/standalone or old embedding retains legacy defaults
and ignores theme messages. Old routers ignore the additive query/message;
unsupported theming must not trigger auth errors or replacement sessions.
This deliberately leaves a possible legacy-colored first paint until load;
no prepaint synchronization or live framing claim is established here.

Use the existing xterm `term.options.theme` setter in place. Committed source-map
sources `browser/public/Terminal.ts:127–134` expose the options setter;
`browser/services/ThemeService.ts:113–127` subscribes to theme-option changes
and updates foreground/background/cursor/selection. Do not recreate Terminal,
fitAddon, keyboard or transport. No reliable xterm semantic version is declared
in the tracked component; its xterm.js SHA256 is
`32900c1a490da904f7042f1257c54c259d05c21d220624854c87829fb018e106`.
The keyboard CSS header identifies simple-keyboard3.7.64. Add only owning
`keyboard.css` overrides under an explicit theme root for body/container/keys,
active/selected states; retain empty-space specificity and input handlers.
Keeping current console.js/keyboard.css avoids adding asset-route machinery.

## Existing verification seams and boundaries

No checks were executed. Existing homes for the later brief:

- `console_router/spec/vpsadmin/console_router/server_spec.rb`: session gate,
  API-credential query exclusion and exact feed request/response semantics.
- PHP `tests/playwright/webui/render_console.rb` +
  `lib/mock/console.cjs`: actual ERB/xterm/keyboard with finite feed fixtures.
  The existing theme spec covers parent preference/storage, not console colors.
- React `e2e/specs/app/vps_console_viewport.spec.ts` supports
  `E2E_CONSOLE_ROUTER_SOURCE` to load actual renderer assets. Its default geometry
  fake is not theme evidence. Console page/lifetime specs retain session,
  read-only validity, revoke/uncertainty/reconnect safeguards.
- Acceptance should cover initial load, explicit light/dark and Auto OS changes
  with differing host/OS selections, same iframe/Terminal/input buffer/session,
  no extra token mutation or frame navigation, actual body/keyboard/xterm colors,
  wrong source/origin/malformed message rejection, old/no-origin fallback,
  and unchanged narrow scaling/clipboard/input. Tests must stay synthetic unless
  separately authorized; no real VPS is needed for cosmetic/theme assertions.

The PHP Rescue Boot/Generate password controls belong to page_console.php,
not the renderer. No literal consoleBoot id exists in these sources. React
rescue uses VpsConsoleRescueDialog's normal ConfirmDialog/confirmLoading and
shared controls. Owner0 handles PHP control padding; architect confirms it will
not edit page_console.php concurrently. Console source and React caller are
otherwise disjoint. Architectural protocol and execution release remain with
architect/lead. Preview/config/profile/machine state remains unchanged.

## Implementation handoff

React Stage 1 is committed and clean on `dev/oauth-theme-20261126`.
The complete range is `3796b207d9276fd035f5c0c3b6edb37f36cd751e` to
`7d5866a24e15d63e01f216edc7326cbb277ecb9f` (tree
`d14560b66859474e19a153ccfc255686560a4fa3`). One feature commit touches
`VpsConsoleFrame.tsx`, `ConsoleViewport.tsx`, the existing console viewport
spec, REQ-020, the console workflow and the two work-log entries. It adds no
migration or input update. The React flake lock still selects vpsAdmin
`a65a4df` for its existing purposes. Use `E2E_CONSOLE_ROUTER_SOURCE` with the
reviewed router successor when testing the cross-origin renderer.

Node 24.21.0 in the declared offline `nix develop` shell passed app typecheck,
strict E2E typecheck (including after the final test adjustment), Tailwind
and pattern lint, structural and design-doc audits, and 33 focused unit
cases (`consoleToken` and `uiSettings`). The normal Vite build passed in
27.76s using an ignored output under `node_modules/.cache/console-theme-quick-build`.
Vite reported dependency externalization and chunk-size warnings. The build
predates the commit and the final two browser-test-only lines. The committed
product files match the build inputs. Whitespace checks passed. The checkout
has no declared or active hook framework, and the commit used ordinary Git.

The lead applied the public writing pass to the React docs. Browser checks
and visual captures await the complete reviewed two-repository source. The
vpsAdmin mutation window remains with owner0 until the lead hands over the
affected worktree and index. No branch publication or deployment occurred.
