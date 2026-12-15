# Per-user vpsAdmin appearance

**Current profile decision.** The [profile correction](#profile-correction-p--one-php-save)
supersedes the earlier separate PHP form, profile override notice and profile
reset button. Both profiles edit the account choice. Only the quick controls
offer the browser reset.

The profile sets the user's default in both WebUIs. Auto follows the current
system color scheme. Light and Dark force a scheme. Quick switches affect only
the current browser. No new palette, OAuth protocol, administrator setting for
another user, or changes to the provider, nodes or console router are in scope.

The design uses `vpsadmin` master at
`d1c0441950b5e8eca20a3d8f29689af4a83d88da` and `vpsadmin-webui` main at
`7d5866a24e15d63e01f216edc7326cbb277ecb9f`. The latter includes OAuth
appearance and console theme synchronization. Use these session worktrees.
The lead has assigned the four implementation packages below. Their interfaces
are settled. The checks are a verification plan, with results tracked in
[session state](state.md).

## Shared account contract and package A

**Settled and assigned by the lead to `implementer3`.**
In `vpsadmin` own only `plugins/webui/api/models/webui_user_setting.rb`,
`api/spec/api/plugins/webui/webui_user_setting_spec.rb`, a compact
`docs/webui-appearance.md` defining the durable account wire format and
compatibility for WebUI maintainers, and its link from `docs/README.md`.
The UI packages will refer to this document. Keep OAuth docs with PHP. Use the
first exclusive vpsadmin index/hook/commit window agreed with the lead.

* Reserve the existing WebUI plugin setting with namespace `ui`, key `theme`.
  The value is **one exact string** `auto`, `light` or `dark`. Example body
  for `PUT /v7.0/webui_user_settings/ui/theme` is
  `{"webui_user_setting":{"value":"dark"}}`. No second JSON encoding, object,
  numeric choice, whitespace folding or `system` alias. Use a strict scalar
  check plus membership on this key only. Keep the existing validation/error
  envelope, quotas, per-user lock, uniqueness and JSON storage.
* `plugins/webui/api/resources/webui_user_setting.rb` already defines authorized
  Index, Show, Set and Delete with the authenticated current user as owner.
  Index can filter by namespace and key. Read an exact row, never the first
  arbitrary result. Avoid any new identity argument, permission or user model
  field. Only a deliberate profile edit sends Set. Auto is an explicit value
  so it supersedes the older React setting. Existing Delete removes the row.
* On **absence** only, both UIs recover the existing authenticated
  `ui/settings` object's `theme` (also stored as a JSON string containing an
  object by React). Map `system` to Auto, keep `light` and `dark`. Otherwise
  default to Auto. Invalid canonical content falls back safely to Auto.
  Neither the API nor sign-in migrates or rewrites old rows. The separate key
  avoids PHP replacing unrelated settings, old React overwriting a new theme,
  and races with background language/dashboard/tip saves.
* The existing plugin migration `20260607190000` and allowed namespace cover
  this. No migration, backfill, seed, config, daemon, CLI, Terraform or new
  dependency expected. Prefer validating API workers first. Older workers with
  the plugin already accept the scalar but could store invalid values, so both
  consumers validate independently. A missing plugin disables account sync.
  Old UIs ignore the new key and retain their previous behavior. Rollback of
  code leaves all rows readable, including the independent legacy settings.
  Re-upgrade uses the canonical value even after an old UI changes its own copy.
* This is runtime validation of a key inside an existing required `Custom`
  parameter. No resource/parameter/route, metadata, permission, version or
  declared choice change is intended. HaveAPI 0.33.0 preserves scalar Custom
  values. The released TypeScript SDK 0.8.0
  (`src/generated/resources/webui_user_setting/actions/{index,set}.ts`) accepts the keyed path and
  non-null JSON input. No new SDK member or release is needed. Per
  `docs/api-schema-export.md`, record the exact base and final head, full
  branch declaration assessment including indirect sources, and reason for
  no change. Stop before export or Go, Rust or TypeScript generation if
  confirmed. Escalate a declaration change before expanding scope.

**Acceptance and checks.** Exercise real authenticated Set/Index round trips for
each scalar and changing one to another. Prove rejected invalid inputs leave a
valid value intact, including arrays, objects, double-encoded strings, wrong
case and the legacy alias. Cover missing/current versus other user, unauthenticated
access and preservation of arbitrary JSON for other keys including `ui/settings`.
Reuse the existing plugin examples and spec topic. No additional CI topic.
From `VPSADMIN_PLUGINS=all nix develop .#api` in the API shell run
`bundle exec rubocop ../plugins/webui/api/models/webui_user_setting.rb spec/api/plugins/webui/webui_user_setting_spec.rb`
and `bundle exec rspec spec/api/plugins/webui/webui_user_setting_spec.rb`
with the isolated test DB. Use existing full/core plugin CI for wider coverage
after review. Supply scoped diff, exact revisions, commands/results, limits,
documentation and no-migration evidence. Lead settles reader-facing prose
before commit and coordinates long or uncertain checks.

## Selection in both UIs

| Situation | Selection and lifetime |
|---|---|
| Authenticated, no explicit override | Current account's `ui/theme`, then the legacy server fallback above, then Auto. A completed load with neither setting always gives Auto. |
| Quick Light, Dark or Auto in a signed-in UI | Explicit local override, including Auto even over a forced account value. Apply immediately, with no API write. |
| Use account theme | Clear the override, immediately follow the currently loaded account choice. No setting is deleted or updated. |
| Save in own profile | Show and update the saved choice independently. Apply on confirmed success if following the account. Preserve an active override. |
| Guests | Retain the three local controls. Light or Dark sets an override. Guest Auto clears it and follows the OS. No private settings call. |
| Unavailable account feature | Keep the local controls usable, expose no working account save, and never present a local save as an account change. |

Quick choices persist in localStorage until changed, reset or site data is
cleared. They belong to the browser profile and WebUI origin, so a deliberate
override survives reload, expiry, logout and account switches on that origin.
This keeps public sign-in continuity without sharing storage across the two
hosts. A saved preference follows the user across hosts and browsers, taking
effect on the next authenticated page load or settings refresh. There is no
polling, synchronization between origins, or requirement to push account
updates to open tabs. An override may remain even when its value matches the
account. Distinguish the selected source in the quick controls. The profile
shows the saved value without an override notice or local reset button.
Storage failures leave the current document usable in memory.

Never infer an override from loading an account, the absence of a setting,
the OS's effective color or an unchanged sign-in. Keep Auto distinct from
the current OS result and preserve live OS changes, keyboard selection, focus,
forced colors, print behavior and effective console theme without reconnection.
The identity is the authenticated principal, independent of the member being
viewed or administrator scope. No account theme editing in impersonation.
Do not transfer a prior principal's loaded value, draft or pending write to
another account. Validate all stored values at both client boundaries.

**OAuth.** Preserve opt-in and the validated one-use, 120-second appearance
handoff. Send the preference, including Auto, never a resolved OS color.
Only a successful returned selection **different from the initiating value**
constitutes an OAuth edit. Apply that edit as a local override, including
returned Auto. An echo, missing, invalid or unsupported return supplies no
new override and cannot mask a saved account preference. Retain initiating
appearance during the flow, on failure and for fallback before account data
is available. A direct login parameter, failure or cancelled exchange cannot
persist a preference. No OAuth event writes the API. This supersedes React's
prior behavior of merging the returned theme into the next aggregate save.
Keep existing authentication, state, retry, callback and redirect checks.

## Package P — PHP

**Assigned to `implementer1`.** Work in `vpsadmin`. A's declared interface is
already present on the base. Follow the lead's sequencing for worktree edits
and use the next exclusive vpsadmin index/hook/commit window after A.

* Own `webui/public/index.php`, `webui/pages/page_adminm.php`,
  `webui/lib/login.lib.php`, `webui/pages/page_login.php`,
  `webui/template/template.html`, `webui/public/js/theme.js` and only necessary
  adjacent theme styles/helpers. For a new `webui/lib/theme.lib.php` include
  it from index and cover it in `tests/ci-selection.yml` under `ui-shared`.
  Own matching gettext PO/POT sources, `docs/oauth-appearance.md`, relevant
  `webui/tests/Regression/` tests, existing Playwright `theme` and
  `users-self-service` specs and their same-name mock scenarios, and the
  focused PHP wire assertion below.
* Use the authenticated PHP client after normal setup. For an ordinary
  signed-in account with a WebUI settings resource and Index, load the UI
  namespace once per **request** and reuse for profile and template. Use
  `$api->webui_user_setting->list(['namespace' => 'ui', 'limit' => 64])`
  (64 is the existing per-user quota). Scope any request cache to the current
  identity. Check exact namespace/key and strict value, decoding only the
  legacy settings object if needed. Keep the existing tips request separate.
  Avoid cross-request/session theme caches. Skip in context switch, after
  logout, or without identity or resource. A failed optional lookup cannot
  break the page or make a guessed default look saved. Indicate unavailability
  in the profile and suppress the save when unsupported or unreadable. Keep
  the fourth radio for clearing a local choice during this failure, falling
  back to Auto until the next successful read. In context switch keep only
  local choices and omit the account theme row.
* Use the [shared member form](#profile-correction-p--one-php-save) and call
  `$api->webui_user_setting->set('ui', 'theme', ['value' => $value])`.
  Check the successful matching receipt. Use normal `notify_user` and
  redirect back to the profile on success. Use existing perex feedback,
  retain a valid rejected draft and the surrounding profile on error. No
  automatic replay on ambiguous failures. Unrelated profile actions must
  never dispatch theme writes.
* Render the allowlisted account light/dark attribute on the root for no-JS
  users, omitting it for Auto. Before CSS, resolve the override or authenticated
  default, removing the attribute for Auto. Pass only validated enums and
  availability to JS, escaped via existing helpers. Keep
  `vpsadmin.webui.theme` for explicit choices, preserving old light/dark
  entries. Use absence to follow the account. Add an authenticated account
  radio to the existing icon group, with an accessible label/title. Keep the
  three guest choices, native keyboard behavior, hidden no-JS controls,
  storage event handling (including clear) and login hidden input aligned.
  Preserve the selected source even for Auto. Carry initiating and selected
  enums or a validated change flag through the existing PHP handoff so the
  default `auto` return cannot overwrite a saved dark theme every login.
* Link the shared account reference from the PHP section of
  `docs/oauth-appearance.md` and correct the storage and OAuth semantics.
  Preserve existing navigation landmarks, label anchors and other profile tables.

**Acceptance and checks.** Extend PHP helper/continuity cases and the existing
strict mock journeys. The self-service fixture already advertises Index/Set
for tips, so explicitly distinguish the two namespace reads. Use finite
identity, query, payload, order and count expectations. Cover saved choice,
explicit local Auto, clearing, reload, OAuth echo/change, no-JS, CS/EN header
fit, denied storage, old API absence, other member/context switch, bad input
and CSRF, Set rejection and retry with normal feedback. Negative paths and
quick controls produce zero writes. Add a minimal `tests/php/webui-protocol.php`
Set/Index check for raw scalar interoperability against the isolated real API
if the plugin is present in that topology. Keep scope outside live accounts.

From `nix develop .#webui` run `php -l` on changed PHP files, `composer install`
as needed, `composer test`, `lang/scripts/locales-update`, and
`lang/scripts/locales-update --check`. Check modified JS and CJS with
`node --check` using the pinned Node shell. For selector changes use the
Ruby 3.4 selector, qualification and inventory commands in `tests/README.md`.
Check existing whole-parent scheduling costs with existing evidence. After
review target `./test-runner.sh test 'webui#users-self-service'`,
`./test-runner.sh test 'webui#theme'` and `./test-runner.sh test webui-protocol`
in the root shell or use equivalent selected CI evidence. Preserve affected
mock/real coverage and stop unexpected local kernel builds. Return test and
fixture limits, screenshots, changed paths and revision/history evidence to
the lead. Coordinate the combined vpsadmin history and declaration assessment
with A after both commits.

## React packages R and V

**Assigned for disjoint edits.** Use the same `vpsadmin-webui` worktree
after the lead's upstream/PR and dependency preflight. R owns settings and
transport. V owns the visible interface and browser evidence.
Use one root `npm ci` installation. R owns the first exclusive index/hook/
commit window and inventory generation, V the second and final integrated
checks. Keep V's browser outputs and TypeScript build checks separate from
concurrent mutation of those outputs. No BFF, deployment, dependency, CSP,
route, OAuth exchange, token handling, or console implementation edits planned.

### Provider interface

Retain `UiThemePreference = 'system' | 'light' | 'dark'` internally. Convert
at the API and OAuth boundaries. Keep `useUiSettings().settings.theme` as
the current **display preference** for the public UI, sign-in links,
`ThemeProvider`, help and console. Keep `setTheme(value)` for a deliberate
quick choice. Add these members to the same context.

| Member | Contract |
|---|---|
| `accountTheme` | Saved `UiThemePreference`, including the default after a successful empty read. Use `null` before availability, during account changes or with no usable account. |
| `themeOverride` | Explicit browser `UiThemePreference` or `null` when following the account. |
| `clearThemeOverride(): void` | Reset browser choice without any API write. |
| `saveAccountTheme(value: UiThemePreference): Promise<void>` | Save directly once, update the saved selection only on confirmed success, reject failures. |
| `savingAccountTheme: boolean` | Disable concurrent changes while that save is pending. |

Keep the existing load/error/retry and general settings controls. A broad
React **Reset WebUI preferences** resets ordinary settings and clears the local
override on success. It **preserves** the separate account theme, including
the legacy server fallback. Say so in both reset confirmations. This keeps
reset to a single existing write with its original failure/retry behavior.
Choosing Auto in the account field resets the account choice deliberately.
Disabling server persistence keeps a local-only UI. An error must not turn a
failed account save into a reported success.

### R — settings, browser state and SDK adapter

**Assigned to `implementer2`.** Own `src/app/uiSettings.tsx`,
`src/app/uiSettingsModel.ts`, `src/lib/api/webuiUserSettings.ts`, focused
adjacent helpers and unit tests, `src/pages/oauth/OAuthCallbackPage.tsx` and
`OAuthPages.test.tsx` if needed to keep failures transient. Own the generated
design inventory and the UI record and OAuth sections in
`docs/design/CONFIGURATION.md`. Reference the shared account contract.

* Keep `RouteProvidersLayout`'s server-enabled authenticated app/admin gate
  and explicit local-only configuration. Require a known current user before
  loading or saving the account theme. Account switches and expiry must
  cancel pending reads/queued saves, invalidate stale responses and allow a
  fresh current-user load. Preserve the existing expiry event guard even
  before React receives the new auth state. Use the existing impersonation
  helper to suppress account theme reads and edits during impersonation.
  Retain ordinary keyed aggregate behavior there. Member/admin mode
  switches alone do not change ownership. Do not log or persist credentials.
* Use the existing canonical-path guard, `getApi()` binding, generated
  `webui_user_setting.index` and `.set`, abort signals and
  `narrowApiResult`. Prefer one bounded UI namespace Index for the default
  settings pair, checking identities and using the model quota as the limit.
  Keep the existing configurable aggregate path/namespace/field behavior for
  other consumers. A custom aggregate may need a separate lookup. Keep
  both `ui/theme` and its `ui/settings` fallback fixed. Reject a collision with
  `ui/theme` before writing. Distinguish missing plugin (Index 404 or denied)
  from an empty collection. Preserve sync error feedback and retry.
* Neither `parseStoredValue`'s JSON decoding nor `saveWebuiUserSetting`'s
  JSON encoding is correct for the raw theme scalar. Reuse transport and
  narrowing while keeping the legacy aggregate codec intact. Validate the
  canonical received value strictly, including exact identity and value on
  Set acknowledgement. No automatic replay. Retain the old saved choice and
  reload to reconcile an uncertain result. Report failures through the
  current profile feedback. Do not drop a local edit made while data loads.
* Keep the aggregate's backed-up theme separate from display. Preserve only
  its server-loaded legacy theme on subsequent aggregate saves/reset (or
  omit it when absent). No quick, profile or OAuth theme changes dirty the
  aggregate. In particular `setSettings({...ui.settings, ...})` from DNS or
  dashboard, debounced saves, missing-record edits and reset must not copy
  a display choice into the server record. Preserve language, dashboard,
  DNS settings, help placement and tips behavior.
* Keep the existing `index.html` bootstrap contract. Store the displayed
  preference in local `vpsadmin.uiSettings.v1.theme` as the existing cosmetic
  cache. Record a strictly validated **local-only** `themeOverride: true`
  alongside it only for a deliberate override. Never infer the marker from
  server data or from an old unmarked cache. The existing prepaint and public
  paths can show the last appearance through expiry/logout. This cache can
  transiently precede the new account read and has no account authority. On
  an authenticated empty load use Auto absent an explicit override. During an
  in-place identity change drop stale resolved state. Keep cache and marker
  consistent on reset, explicit Auto, real account load and failed storage.
* Preserve the BFF and legacy `selected.initiating` handoff, single consumption,
  StrictMode handling, and denied-storage guards. Replace the old
  `pendingThemeRef` aggregate merge/writeback with the shared local rule.
  In particular the callback error handler's existing `setTheme` call must
  not mark an initiating theme as a new user choice. Preserve prepaint,
  sign-in/retry links, failure appearance and the validated exchange.

**Acceptance.** Use transport tests for the exact envelope, fixed key, custom
configuration, malformed data, 404, rejection and no replay. Provider tests
must exercise two accounts and an expired or stale request, a quick edit
during load, unchanged and changed OAuth (including Auto), cookie consumption,
denied storage, public/local/impersonated contexts, reset/retry, and the absence
of hidden writes even after the existing debounce and unrelated edits. Update
auth mocks to supply real synthetic IDs. Use `npm test -- src/app/uiSettings.test.tsx src/app/uiSettingsModel.test.ts src/lib/api/webuiUserSettings.test.ts src/pages/oauth/OAuthPages.test.tsx src/lib/auth/oauthTheme.test.ts`
and `npm run docs:inventory` in the locked Node shell. Share focused check and
input evidence with V. Regenerate no SDK artifacts.

### V — React controls, documentation and browser acceptance

**Assigned to `implementer4`.** Own `src/pages/app/profile/ProfilePreferencesCard.tsx`,
directly related profile helpers/controls, `src/components/layout/AppLayout.tsx`,
`AppHeader*.tsx`/`AppHeaderTypes.ts`, `HeaderPreferenceSelector.tsx` as needed,
adjacent component tests, `src/i18n/locales/{cs,en}/{common/navigation,profile/prefs}.ts`,
`e2e/fixtures/uiSettings.ts`, affected `e2e/specs/{app,public}/` cases,
`docs/design/{REQUIREMENTS,WORKFLOWS,PRODUCT_DESIGN,EVIDENCE_MATRIX}.md`,
`WORK_LOG.md` and one dated `docs/work-log/` entry. Avoid changing unrelated
catalogs and fixtures. R owns settings, including the provider type and all
its unit tests. Use the agreed context above to work in parallel.

* Reuse the existing profile row, named and described select, localized help,
  loading, toasts and visible retry/error patterns. Show the saved value in
  the authenticated profile, retaining the native change-to-save behavior.
  Keep confirmed and failed choices distinguishable. Block duplicate saves,
  preserve the draft on rejection and allow deliberate retry. If settings
  are unavailable keep the local control explicitly labelled browser-only,
  including keyboard access on sync failure. Do not briefly expose an
  account editor during load or in a selected member's admin form.
* Reuse the signed-in nickname menu's three-choice `PreferenceSelector` and
  add a clear local action such as a labelled button immediately below it
  when overridden. Keep the local reset in the quick controls. Retain
  public three-icon selection, the sidebar and drawer,
  keyboard and Escape handling, layout at 320px and long Czech labels. Keep
  `system` identifiers and selectors stable while displaying Auto. Preserve
  language semantics and unrelated scope actions. Make diagnostics truthful.
* Track REQ-005 (supersede OAuth writeback), REQ-009, and pertinent REQ-004,
  REQ-010 and REQ-040 semantics. Record the locked terminology revision
  `a65a4dfeb92a59df4a80a737a20bcbf8558793ff` resolved from this flake.
  Include scoped prepared versus verified status and evidence limits. Keep
  REQ-020 console synchronization intact.
* Update real preference browser scenarios whose expectations currently
  require a quick PUT or resetting the legacy theme. Prove negative writes
  and actual profile persistence with distinct keys, reload/fresh local
  storage, public expiry and local override reset. Explicit local-theme
  fixtures can set the new marker, keeping a separate unmarked legacy-cache
  test and genuine account/default tests. Keep `profile_preference_sync_error`
  keyboard/contrast coverage, and the console case's real router and
  no-reconnect assertions. Capture implemented interface screenshots on
  desktop and mobile in both languages with synthetic data during work and
  for the final review handoff.

**Integrated checks and evidence for V.** In `nix develop`, after R's
provider is present, run `npm test -- src/components/layout/AppHeader.test.tsx src/components/layout/AppLayout.test.tsx src/components/layout/PublicLayout.test.tsx`
and any new component tests. Check `npm run typecheck`,
`npm run typecheck:e2e:core`, `npm run audit:i18n`,
`npm run audit:design-docs`, `npm run audit:csp` and applicable scoped
quality checks before review. Resolve setup and fast failures together.
Coordinate longer checks with the lead. Use `npm test`, `npm run build` and
the normal PR checks, reusing passing results within the same input scope.
After review, use targeted Playwright with the sibling theme-aware
`console_router` working tree and the existing synthetic feed.

```sh
E2E_CONSOLE_ROUTER_SOURCE="$PWD/../vpsadmin/console_router" \
  npm run e2e -- --project=chromium --project=mobile-chrome \
  e2e/specs/app/ui_preferences_persistence.spec.ts \
  e2e/specs/app/profile_preference_sync_error.spec.ts \
  e2e/specs/app/account_controls_direct.spec.ts \
  e2e/specs/app/vps_console_viewport.spec.ts \
  e2e/specs/public/theme_switcher.spec.ts \
  e2e/specs/public/theme_language_bootstrap.spec.ts
```

Use an isolated free local port, no live target or credentials. Follow the
registered-service procedure for any session-owned local server. The npm
wrapper enables a child Vite server, so coordinate its registration with the
lead or use the underlying runner against the registered local Vite target.
Supply whole-branch base/head, logical commits, files, no migration, locked
SDK version/integrity from the manifest and lock, checks, screenshots and
remaining gaps. Fixtures establish WebUI behavior only. Report unmet
dependencies to the lead. Integration, publishing, live operations and
release decisions remain outside these packages.

## Member-facing text for lead review

Use the existing PHP Czech noun *vzhled* and React *téma*. PHP choices are
*Automatický*, *Světlý*, *Tmavý*. React choices are *Automatické*, *Světlé*,
*Tmavé*. Both show *Auto*, *Light*, *Dark* in English. Keep the existing
language selector wording. These are suggestions for the lead's writing
pass in context before commits.

| Purpose | English | Czech (PHP) | Czech (React) |
|---|---|---|---|
| Profile | Default theme | Výchozí vzhled | Výchozí téma |
| Quick control | Theme in this browser | Vzhled v tomto prohlížeči | Téma v tomto prohlížeči |
| Clear local choice | Use account theme | Použít vzhled z účtu | Použít téma z účtu |
| Auto help | Auto follows your system settings. | Automatický vzhled se řídí nastavením systému. | Automatické téma se řídí nastavením systému. |
| Confirmed save | User updated (PHP) or Account theme saved (React) | Uživatel aktualizován | Téma účtu bylo uloženo. |
| Read failure | Couldn’t load the account theme. | Vzhled účtu se nepodařilo načíst. | Téma účtu se nepodařilo načíst. |
| Save failure | Couldn’t save the account theme. | Vzhled účtu se nepodařilo uložit. | Téma účtu se nepodařilo uložit. |

For both React reset confirmations, keep the existing question about settings
and any tips. Suggested addition in English is “This clears the theme choice
in this browser. Your account theme stays the same.” In Czech, “Volba tématu
v tomto prohlížeči se zruší. Téma v účtu zůstane stejné.” For local-only
reset, omit the sentence about the account. Reuse the current controls for
saving, retrying and dismissing errors.

## KB assessment

No KB text, media, contract branch or pin change is indicated. Checked
`vpsfree-kb-contracts` master at `80dcb9796fe94d11136646cc951420aba860178b`
with its vpsAdmin pin `8df386afd5c32d8c03589fa4bd60f77509780a90`. The
navigation, annotation and page inventories, managed pages, scenarios and
tests contain no member theme instructions or dependency on this setting.
Read-only checks of `navody:vps:uzivatele` and `manuals:vps:users` found
the same profile, mail, two-factor and session paths. Keep the landmarks
for `member.edit-profile.open`, `member.sessions` and `session.login`.

The relevant `captures.json` entries and `scenarios/account.cjs` select the
email roles, multifactor status and session settings tables by text.
`lib/capture-session.cjs` crops to the locator, excluding the header and
first member form. Compare the final UI changes against these labels,
table bounds and default rendering. If they affect a documented instruction,
fixture or crop, revisit `docs/webui-change-workflow.md` in the contracts
repository and report the resulting scope to the lead. No captures were
regenerated and no wiki writes were made.

## Joint acceptance and recovery

On an available isolated stack with the plugin, save Dark in PHP, then use
the same test account in React on a fresh origin or clean browser profile.
Expect Dark after loading. Save Auto in React, reload PHP without an override
and change the OS appearance. Both should follow it. Repeat with a local
Light choice on one origin. Verify it survives reload, sign-out and a switch
to another account there. Clearing it must reveal the current account's own
choice immediately. Count theme and aggregate writes across each step.
Quick changes, reset to account and OAuth must cause none. Distinguish any
unrelated existing writes. If a combined stack is unavailable, state the
coverage of real API and client fixtures separately and record the untested
cross-UI path.

For a future rollout, prefer A first, then PHP and React in either order.
Ship the React provider and controls together. Keep each UI's templates,
scripts and styles from the same build. Roll back the affected application
and assets together, leaving stored rows intact. Older PHP treats an explicit
local Auto like an absent choice. Older React can discard the local marker
when rewriting its cache. A user may need to reselect a browser choice on
upgrade. A stale or unusable appearance handoff expires without changing the
account. No OAuth, console, host configuration or database rollback step is
required for the new setting.

## Review correction R — bind settings to the authenticated session

**Settled with `implementer2` for the lead's dispatch.** React baseline
`65f671485cf8086e498271f3290842b59cae45ec`. The current-user query treats a
cached user as fresh for 60 seconds. The executor reads live authentication at
dispatch. A user ID alone cannot establish that these refer to the same
login. Protect the current-user lookup and its settings operations together.

* In `src/app/auth.tsx` and a small adjacent helper, associate the existing
  `['user', 'current']` query with an opaque in-memory session generation.
  Suffixing the query key preserves current invalidations and the user data
  shape. Pass that same generation into `fetchCurrentUser` in
  `src/lib/api/users.ts` and return it through authenticated context only
  with the corresponding successful user. Never attach a fresh generation
  to a previously cached user. Keep it stable on ordinary rerenders, profile
  refetch and validated same-session BFF renewal.
* Compare API base/version, runtime mode, effective auth kind, impersonation
  and session identity. For OAuth with a validated `getBffSessionKey()`, use
  this stable key. Otherwise compare the exact effective OAuth or session
  credential privately in memory. Treat logout, replacement, different or
  missing session keys and entering or leaving impersonation as changes.
  Retain only the current comparison state. Never include credentials in
  query keys, errors, serialized data, logs, session guard options or React
  context. The existing transport still supplies its authentication header.
* In `src/lib/api/sdk.ts` and `apiRequestPolicy.ts`, allow an optional
  session expectation on a generated binding. An uncached scoped executor
  closure can reuse existing discovery and policy without mutating shared
  clients. After discovery, compare the expectation synchronously against
  **the same runtime config object used to build the actual auth header**.
  Remove the second config lookup from `authHeaders`. Fail closed before
  sending on mismatch. Preserve public and unscoped callers, complete
  generated specs, signal handling, and the existing API base check.
* Recheck validity before accepting results, handling expiry or starting
  recovery, after recovery awaits, and on retry completion. Suppress stale
  expiry wherever a replacement is visible, including the auth query error
  effect and the last synchronous check before cleanup. Only safe reads
  can retry after valid same-session renewal,
  using one new checked config for both comparison and headers. Never replay
  a write. Preserve the distinction between pre-dispatch rejection and
  post-dispatch uncertainty.
* In `src/app/uiSettings.tsx` include the authenticated generation in
  `SettingsOwner` and its lifetime. Require a live match before using the
  owner and before applying results. Use the existing timer cancellation,
  abort and stale-view protections. Carry the expected generation and user
  ID through `src/lib/api/webuiUserSettings.ts` for provider-owned reads
  (including custom, impersonated and reconciliation), theme Set and
  aggregate writes (debounce and reset). Ensure the stale view cannot submit
  again until the normal current-user query rebinds. A shared-storage change
  may prompt a rerender for standalone local persistence. Dispatch must be
  safe without any notification.
  Preserve local controls, sidebar tips and other unscoped callers.
* Check the optional generated `user.id` on Index rows and Set receipts
  against the expected positive user ID through `narrowApiResult`. Reject
  malformed or mismatched supplied IDs and retain response evidence. Empty
  lists and partial associations without an ID still rely on the checked
  dispatch. No extra current-user request per save, global cache purge,
  authentication redesign, wire change or BFF edit.

**Expiry boundary.** Preserve REQ-007 logout and expired-session cleanup.
The checked dispatch snapshot fixes the identity of each request even if
shared storage changes later. In standalone local storage, the existing
automatic expiry cleanup has no atomic compare-and-remove. A concurrent
login that lands between the last check and removal could still be signed
out. This limitation also applies to eager removal of timed-out records in
`tokenStore.ts`. Changing shared credential storage or coordinating all
login and expiry writers is outside this settings correction.

**Acceptance.** Use synthetic unit fixtures for cached and pending user
changes, including before React rerenders and during asynchronous SDK setup.
Require zero stale sends, no stale state or expiry effects, fresh binding
after a genuine switch, matching/missing/malformed/foreign owner evidence,
ordinary same-key BFF rotation, bounded safe read retry and no mutation
replay. Cover pending aggregate saves, reconciliation, expiry and unchanged
unscoped behavior. Run focused `npm test -- src/app/auth.sessionLogin.test.tsx src/app/uiSettings.test.tsx src/app/uiSettingsOAuth.test.tsx src/lib/api/sdk.test.ts src/lib/api/apiRequestPolicy.test.ts src/lib/api/webuiUserSettings.test.ts`
plus new focused tests, typecheck, applicable quality checks, inventory and
design audit in the existing Nix shell. R owns these focused tests, the
affected `docs/design/API_CONTRACTS.md` settings and request policy text and
the update to `docs/work-log/2026-12-15-account-theme.md`. Coordinate any
inventory output and the React commit window with the lead. Return exact
patch/head, checks and remaining gaps for review. This correction adds no
durable state. Keep the reviewed React build blocked until resolved. If
recovery is needed, use the known prior build without account theme saves.

## Profile correction P — one PHP Save

**Settled for `implementer1` on published `vpsadmin`
`8e443712b0669023eca95c3afbe63c479ad6dd90`.** Leave the live-mounted
worktree frozen until `implementer0` releases the browser run and the lead
opens P's edit window. React profile layout is a separate assignment.

* In `webui/pages/page_adminm.php` put the native labelled `account_theme`
  select immediately between Language and Time zone in `print_editm`.
  Reuse `edit_member`, its CSRF field, Save and redirect. Remove `edit_theme`
  and the separate form. Remove the profile notice/button and their handlers
  in `webui/public/js/theme.js`. Keep the account radio, quick overrides
  and bootstrap unchanged. Both profiles show the account choice independent
  of the browser. No new interaction or API change.
* Only ordinary self, including an admin editing self, can see the row.
  Require a successful request-local Index and Set capability to edit.
  Otherwise keep read-only saved value if known or unavailable feedback
  and emit neither theme field. Use `form_set_hidden_fields` for the
  displayed enum baseline and clear it after this `form_out` so later forms
  cannot inherit it. It records intent only. Never trust it for identity.
* Before mutation require POST and a nonempty string form token checked
  with `csrf_check`. Both theme fields absent means ordinary profile save,
  including older forms. For either field require both exact allowlisted
  strings, `webui_theme_account_id()`, strict matching target and matching
  fetched user. Reject invalid, other-user and context-switch theme inputs
  before **any** write. Preserve existing non-theme edit permissions.
  Validate posted member field shapes and normal form requirements first.
  Never pass theme fields to User Update.
* Equal to the rendered baseline means no theme edit, even for legacy,
  default, concurrently changed or temporarily unreadable preferences.
  A changed selection needs a fresh readable setting and Set support before
  any write. Skip Set if already at the requested value. For a theme edit,
  skip User Update if the ordinary fields match the retrieved user, including
  on retry. Compare normalized checkbox booleans, language ID, empty versus
  null time zone, and admin-only fields when applicable. Retain the normal
  member-only save path and the separate changed-payment check.
* Order is User Update when needed, existing self session locale/API
  description and time-zone refresh, changed admin payment via
  `user_account->update`, then one `ui/theme` Set if needed. Stop on any
  prior failure. Preserve normal validation and error perex. Keep the exact
  positive Set receipt check for success, namespace, key, current owner and
  raw enum. Only complete success uses the existing User updated notification
  and profile redirect. No automatic replay, compensating write or claim of
  atomicity across calls.
* On failure use the same profile and perex. Distinguish confirmed prior
  saves, rejection and uncertain outcomes. Keep valid unsaved drafts with
  their actual baseline. Re-render an untouched theme from the fresh account
  read. Never promote a rejected selection into the saved theme or header.
  After member success render confirmed member fields.
  If a later step fails, tell the user what saved and what remains. On the
  next explicit Save reread the target and current theme before deciding
  which writes remain. Example perex for a mixed save with an uncertain
  theme result is “Profile saved. Couldn’t confirm the theme change.”
  In Czech, “Profil byl uložen. Změnu vzhledu se nepodařilo ověřit.”

P also owns narrowly needed helpers in `webui/lib/theme.lib.php`, gettext
catalogs and the existing `AccountThemeTest.php`, `users-self-service` spec
and mock scenario. Check PHP syntax, `composer test`, locales update/check
and `node --check` as above. Assert one member form, exact row order,
no profile override UI, header reset, no-JS, ordinary-only saves with no
Set, stale unchanged baseline, unavailable settings, invalid input and
ownership, theme-only saves, earlier failure stopping Set, mixed partial
success and retry with finite ordered mutation counts. Include admin
payment ordering and malformed receipt cases in focused tests. After review
target `webui#users-self-service` and affected theme/admin coverage. Check
both languages and the existing KB profile landmarks. The first member
table is outside the three documented table crops. No KB or pin change
expected. Return the revised head, evidence, any unverified cases and
updated screenshots to the lead.
