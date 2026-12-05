# Complete legacy WebUI browser migration coverage

Owner: implementer2. Original assessment: 2026-11-29. The source references and
gap analysis below describe the original baseline. Current implementation and
quick-check evidence are in [p2-evidence.md](p2-evidence.md), with disjoint
[storage](p2-storage-evidence.md), [accounts](p2-accounts-evidence.md),
[VPS/network](p2-vps-evidence.md) and [support/admin/read](p2-support-evidence.md)
records. All 20 specs retain their original tests and UI assertions; real
backend waits/readbacks have explicit finite browser observations and the real
contract homes identified below. Runtime parity remains pending.

The accepted [feature-branch registration gate](implementation-plan.md#feature-branch-registration-and-verification-gate)
permits final mock source registration after complete source dispositions and
applicable quick contracts. Inventory/docs then reconcile that registration;
all intended commits and quick checks precede independent review and long
mock-browser/real-wire/backend verification. Source wiring alone does not
establish browser retirement acceptance or permit default-branch integration.

## Decision and evidence boundary

**Plan the entire legacy browser suite against mock HTTP fixtures. Retain no
real-cluster browser lane after migration acceptance.** Keep actual operation,
authorization, transaction and protocol guarantees in real API/component/backend
tests. The earlier no-node-real-browser-first suggestion in
[mock-api-findings.md](mock-api-findings.md) is superseded by this user direction.
A nonbrowser PHP-to-real-API contract is consistent with this separation.

**Current coverage is partial for unconditional retirement.** There is extensive
real API and backend coverage, but the PHP/client/auth wire join is not established
by Ruby resource specs or stubbed PHP tests. Some backend weaknesses also need
explicit disposition before saying all operations are properly tested. These are different
from assertions the current browser actually proves; the distinctions below
prevent inventing equivalence or crediting old browser tests with guarantees
they never had.

All vpsAdmin links use exact current remote `master`
**`8df386afd5c32d8c03589fa4bd60f77509780a90`**, refreshed in this investigation
series and independently reconfirmed by the operation owners. The newer UI
reference remains `main` **`ae58f7f3119c3223d1b9eafde3e243071a67a048`**.
Read-only canonical Git objects and same-session owner reports were used; no
peer-session content was retained. Required workspace procedures, documentation
skill, repository AGENTS, testing/development and API contract assessment were
read. There is no API declaration diff and no client regeneration is needed
for this planning-only deliverable.

**Existence, selection and pass evidence are separate:** the source references
establish assertions that exist; [selection-plan-evidence.md](selection-plan-evidence.md)
owns future selection; no fresh successful execution is claimed here. Existing
historical timings do not certify the proposed fixture harness or gap tests.

## All 19 scripts and 20 spec files

The runner mappings are literal calls in
[`tests/suite/webui.nix:4959`](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/webui.nix#L4959).
`networking-dns` alone maps to two files. Every other row maps to one file;
no script or file is omitted. `Yes` below means the named real API assertions
were found in source, not a fresh pass or blanket domain certification. `Partial`
names a boundary or gap; **all rows still require mock parity and C1 below**.
All UI text, fields, links, defaults, confirmations, errors, role visibility,
navigation and localization described here remain assertions against actual PHP.

| Runner script → spec, assertion source | Actual browser guarantees to preserve under mocks | Underlying real evidence and sufficiency |
| --- | --- | --- |
| `incident-escalation` → [incident-escalation.spec.cjs:54](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/playwright/webui/specs/incident-escalation.spec.cjs#L54) | VPS/report navigation; two policy forms; saved counts versus current limits; scoped unsaved drafts; omitted/null override resets; local invalid-number feedback; shared shutdown permission; member POST forbidden; historical/retired/foreign policy privacy; Czech/plural labels. | **Yes, API policy boundaries:** `incident_escalation_spec.rb:32–84` tests member restrictions, atomic audited overrides and independent permission; `incident_policy_read_spec.rb:14–52` tests admin-only metadata/read paging and invalid-input no-write; `incident_report_spec.rb:550–574` tests owner-epoch privacy. Actual incident mail/shutdown remains [operation-coverage.md](operation-coverage.md). A mock must not invent policy evaluation. |
| `auth` → [auth.spec.cjs:29](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/playwright/webui/specs/auth.spec.cjs#L29) | Anonymous language/about/news; OAuth callback error; actual auth-origin invalid password, required-reset and recovery pages; labels, password reveal/mask and branded expired/invalid links; login/logout; menu/direct-route role gates; switch-user/remembered username; drop/regain admin; context switch; language preference. | **Partial: C1/C2/C3.** Real provider/recovery/session logic is strong (A1). PHP callback PHPUnit uses fake provider/login; resource auth commonly uses Basic. Ruby-owned auth pages are not PHP pages: preserve their real renderer/JS under C2, not copied HTML. |
| `userns` → [userns.spec.cjs:24](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/playwright/webui/specs/userns.spec.cjs#L24) | User/admin namespace filtering and output differences; stable/editable map forms; map create/rename/delete; UID/GID entry add/edit/reset/delete and return-list changes. | **Yes, API ownership/CRUD:** `user_namespace_spec.rb:98–241`, `user_namespace_map_spec.rb:196–778` cover owner/admin scope, create/update/delete and in-use refusal. Actual map application is a separate backend guarantee in operation coverage, not shown by changing rows. |
| `vps-lifecycle` → [vps-lifecycle.spec.cjs:18](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/playwright/webui/specs/vps-lifecycle.spec.cjs#L18) | User create/manage path; running/stopped presentation; admin detail/actions; normal-user absence of admin controls. | **Partial physical join:** `vps_read_spec.rb`, `vps_write_spec.rb` and real create/start/stop probes mapped by operation owner. Preserve submission/state presentation in mocks; real guest effects remain backend tests. |
| `vps-user-core` → [vps-user-core.spec.cjs:53](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/playwright/webui/specs/vps-user-core.spec.cjs#L53) | Create wizard variants/invalid steps; running/stopped row actions; hostname/resources/password/autostart/etc. forms; reinstall/distribution/auto-update/rescue controls and accepted result paths. | **Partial:** API resource/chain and real reinstall/boot/key/userdata probes exist; exact sent options and real effect gaps are in operation coverage. Mock successful task transitions cannot prove guest disk or password changes. |
| `vps-user-ops` → [vps-user-ops.spec.cjs:55](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/playwright/webui/specs/vps-user-ops.spec.cjs#L55) | Clone/swap/delete forms and admin gating; console iframe/session URL; generated root-password feedback; rescue and restart/reset/shutdown/start/poweroff sidebar feedback. It also performs a real terminal root login and arithmetic command (`console.cjs:123–144`). | **Partial:** operation owner maps real clone/swap/delete/power/console probes. Existing `vps_console_token_spec.rb:99–338` already covers token ownership, expiration and revocation; router invalid-token behavior is separate. Move actual terminal transport/guest assertion to backend console probe; stub terminal/feed for browser control behavior, not fake proof of a real shell. |
| `vps-admin-core` → [vps-admin-core.spec.cjs:166](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/playwright/webui/specs/vps-admin-core.spec.cjs#L166) | Admin owner selection/create variants, list filters and row links, detail/admin-only forms and submission outcomes. | **Partial:** real API owner/role/parameter cases plus backend operation maps; keep admin-specific fields in strict request assertions. An admin mock response cannot establish real API authority. |
| `vps-admin-ops` → [vps-admin-ops.spec.cjs:98](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/playwright/webui/specs/vps-admin-ops.spec.cjs#L98) | Change-owner preview/cancel/confirm; cross-node migration options; clone owner/node/flags; swap preview/admin-only flags; replace expiration/backups/start/reason; lazy and hard-delete choices. | **Partial:** migration/swap/replace/owner/delete API and physical assertions are authoritative in operation/storage reports. Preserve every option/preview/cancel and one-submit behavior with finite fixtures; no fake migration model. |
| `users-self-service` → [users-self-service.spec.cjs:113](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/playwright/webui/specs/users-self-service.spec.cjs#L113) | Time-zone tip/apply/dismiss/equivalent zone; self-only profile fields; password current/new forms; public-key CRUD; session/known-device/token/mail/payment views; passkey list/cancel; TOTP create/confirm/edit/enable/disable/delete; direct admin actions forbidden. | **Yes for named backend rules, C1/C3 still needed:** A2/A3 real API tests cover self-update/protected fields/password errors, cross-user key/session/device/MFA/token/mail restrictions. Browser passkey cancellation does not prove real authenticator registration; `webauthn_spec.rb:244,411` uses the fake WebAuthn client against real endpoint logic. Keep that boundary explicit. |
| `users-admin` → [users-admin.spec.cjs:128](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/playwright/webui/specs/users-admin.spec.cjs#L128) | Isolated user create/edit/delete; filters; another user's password/auth/session/MFA/key/token controls; password history/client metadata; package assignments/env reset/mail recipients; finance filters/localized states; change-request approve/deny/ignore and hard-deleted applicant display. | **Partial C4/C5:** A2/A3 cover user/account ownership and admin changes; A4 covers packages/env/mail; A5 covers many finance/request rules. Missing negative finance Update cases and exact change-request deny/ignore endpoint assertions identified below. Preserve deleted-user fallback and no action links. |
| `storage-backup-export` → [storage-backup-export.spec.cjs:237](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/playwright/webui/specs/storage-backup-export.spec.cjs#L237) | All three tests: backup/snapshot/download lists/actions; dataset properties/inherit/mount/export/host forms; admin-only cleanup capability, scoped POST/CSRF/confirm/defaults and EN/CS. Cleanup test deliberately does not submit destructive cleanup (413–414). | **Partial:** authoritative complete action/API/physical map and G1–G5 in [storage-coverage.md](storage-coverage.md). Preserve `DatasetDisableBackupsTest.php` gates, scoped CSRF, one call/no retry and error/transport semantics. No storage byte guarantee is proven by fake download/task responses. |
| `networking-dns` → [networking.spec.cjs:105](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/playwright/webui/specs/networking.spec.cjs#L105) **and** [dns.spec.cjs:212](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/playwright/webui/specs/dns.spec.cjs#L212) | User/admin network/address/export-purpose filtering, selectors/admin columns/forms; IP release bulk exemptions/notices/manual release. DNS zone/record/resolver/server/transfer/TSIG/PTR/DNSSEC/log controls, role fields and toggles. Several DNS cases render forms/links without submitting create/delete; do not call these physical DNS proofs. | **Partial:** API network/interface/IP-release/DNS resources plus real network/BIND probes in operation coverage. Preserve exact purpose filters and multi-object IDs in fixtures; API tenant/role enforcement and actual DNS answers stay separate. |
| `support-pages` → [support-pages.spec.cjs:71](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/playwright/webui/specs/support-pages.spec.cjs#L71) | User/admin incident filters/fields/new-form visibility; OOM report/rule controls; public/user/admin outage visibility and affected tabs; admin attrs/entities/update/state submissions; monitoring filters/details/acknowledge/ignore. | **Yes for API CRUD/read/privacy:** A6 covers report/rule ownership, outage staging/fields/state validations and monitored-event owner/state mutations. Physical report ingestion/notifications/enforcement remain operation tests; stub-monitor API specs do not prove a real monitored failure. |
| `security-advisories` → [security-advisories.spec.cjs:92](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/playwright/webui/specs/security-advisories.spec.cjs#L92) | Public published-only/user affected views; admin draft/CVE/translations/node statuses/time; publish; silent original correction; stale-revision error without refresh; affected-VPS refresh after node changes; explicit node membership/removal; updates; outage links; confirmed scoped-CSRF silent retraction/delete. | **Yes for named real API/DB semantics:** A7 tests public/owner privacy, revision and lifecycle preconditions, atomic corrections and silent publication identity, node eligibility/removal, update CRUD and outage-link permissions. Mail is stubbed in some API cases; do not infer delivery from UI or those stubs. Keep finite old/new revision fixtures and exact failure-without-write assertions. |
| `misc-pages` → [misc-pages.spec.cjs:116](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/playwright/webui/specs/misc-pages.spec.cjs#L116) | Reminder/lifetime gates/admin state forms; userdata create/edit/deploy/delete; console/sidebar rendering (conditional skip if no console); user/admin NAS views; redirect known targets versus unsupported paths/role leakage. | **Yes API userdata CRUD/ownership/deploy planning:** `vps_user_data_spec.rb:186–781`; actual deployment/lifetime effects in operation coverage. Redirect/OpenRedirect PHP regressions retained. Make both console-present/absent fixtures explicit, not a fixture-dependent skip. |
| `admin-cluster` → [admin-cluster.spec.cjs:222](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/playwright/webui/specs/admin-cluster.spec.cjs#L222) | Overview/lists; one-setting save/localized choices; confirmed network availability while preserving inventory; resolver CRUD; env/location edit/create; resource-package/item CRUD; location-network/IP forms; OS-template edits/node form rendering; evidence/history layout and provenance/scoped links; maintenance/news/help-box CRUD. | **Yes API admin/CRUD/read boundaries in A4/A8, partial propagation:** node evidence/specs establish read scope, but fake reports do not prove collection. Real network/node/admin propagation remains operation coverage. Preserve exact single-setting save and wrong-node/member evidence refusal. |
| `navigation-readonly` → [navigation-readonly.spec.cjs:22](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/playwright/webui/specs/navigation-readonly.spec.cjs#L22) | Packaged revision/version link or fallback, news/stats/node links; node system-history display; object-history filters; owned transaction drilldown; admin edit links/filter/user column. | **Yes API data/visibility:** A8 node/history/stats and A9 object/transaction reads. Keep build-info/revision fixture identity tied to packaged PHP, not fake API revision. Real reporting/transaction execution is separate. |
| `jumpto` → [jumpto.spec.cjs:40](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/playwright/webui/specs/jumpto.spec.cjs#L40) | Normal user forbidden/no form; admin text finds user/VPS/DNS; IP search finds network/IP/export; numeric chain result and resource links. | **Partial C6:** `cluster_spec.rb:321–447` verifies admin/support/user search gates and user/DNS matching, not all other browser result categories. Add precise real API result/association cases; fixture rows alone would lose actual heterogeneous search proof. |
| `transactions` → [transactions.spec.cjs:28](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/playwright/webui/specs/transactions.spec.cjs#L28) | State/name/chain/success/done filters; user/admin session/user columns; detailed input/output; Czech chain/concern labels; dashboard JS updater uses localized concern. | **Yes API ownership/filter/label rules A9.** Chain/transaction specs test state/lock/engine separately; preserve real engine tests in operation coverage. Mock progressing/done/failed/rollback displays are authored states, not proof a command committed. |

## Direct API/PHP evidence register

Paths in this register are relative to the same exact source head, under
[`api/spec/`](https://github.com/vpsfreecz/vpsadmin/tree/8df386afd5c32d8c03589fa4bd60f77509780a90/api/spec).
Resource specs call the real `VpsAdmin::API.default.app` with Rack::Test
([support/app_helper.rb:10,41](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/api/spec/support/app_helper.rb#L10));
they exercise real request/DB rules. They often do not execute node transactions.
The common [auth helper](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/api/spec/support/auth_helpers.rb#L4)
uses HTTP Basic, so those cases do not cover the PHP OAuth client by implication.

- **A1 real auth logic:** `lib/vpsadmin/api/authentication/oauth2_config_spec.rb`
  126–755 renders/localizes actual authorize/MFA/reset branches; 782–1044 tests
  code exchange, token replacement, lifecycle/race refusal and client-scoped
  revocation; 1249–1430 cookies/metadata/races. It uses fake provider request/
  response/Sinatra wrappers around actual logic. `api/routes/password_recovery_route_spec.rb`
  128–1268 drives real recovery routes including CSRF, TOTP/passkey completion,
  branded invalid/expired states and revocation. `models/operations/user_session/`
  `new_oauth2_login_spec.rb:20–46`, `resume_oauth2_spec.rb:9–198`,
  `close_spec.rb:9–34` exercise DB/session/token logic. These are useful retained
  contracts; they do not make the packaged PHP/network join redundant.
- **A2 user/profile/admin:** `api/resources/user_read_spec.rb:53–207`,
  `user_write_spec.rb:237–768` cover real ownership/admin/protected fields,
  time-zone validation, own/current/admin password changes, stale authentication
  generation and lifecycle changes. Some user-create planning uses a stubbed
  chain (`user_write_spec.rb:349`); real provisioning belongs operation coverage.
- **A3 credentials/sessions:** `user_public_key_spec.rb:89–438`,
  `user_session_spec.rb:159–460`, `user_known_device_spec.rb:125–333`,
  `metrics_access_token_spec.rb:115–333`, `user_totp_device_spec.rb:135–611`,
  `user_webauthn_credential_spec.rb:371–431` include owner/admin/other-user
  boundaries; TOTP confirmation tests invalid codes and secret handling.
  `webauthn_spec.rb:126–474` covers challenge/credential authorization and fake
  authenticator success/refusal against real endpoint logic.
- **A4 packages/config/mail:** `user_cluster_resource_package_spec.rb:306–675`,
  `cluster_resource_package_spec.rb:157–611`, `user_environment_config_spec.rb:112–363`,
  `user_mail_role_recipient_spec.rb:64–302`, `user_mail_template_recipient_spec.rb:150–378`
  cover owner/admin separation, writes, resets and invalid addresses/input.
- **A5 finance/requests:** plugin `payments/user_payment_spec.rb:176–504`
  covers own reads/admin writes/duplicate assignment; `user_account_spec.rb:61–130`
  and `incoming_payment_spec.rb:95–169` have admin write positives and index
  access gates; `payment_stats_spec.rb:47–70` has admin-only estimate checks.
  Plugin `requests/change_spec.rb:141–497` covers request privacy, orphan
  identity, approved state/change application and repeat refusal. Generic
  `models/transaction_chains/plugins/requests/resolve_spec.rb:18–78` tests
  approval dispatch with a stubbed action, and ignored state/mail policy;
  registration denial is in `registration_spec.rb:608–733`. These do not prove
  every change-request deny/ignore endpoint action.
- **A6 support/status:** `incident_report_spec.rb:262–574`,
  `oom_report_spec.rb:414–938`, `oom_report_rule_spec.rb:182–488`; plugins
  `outage_reports/outage_spec.rb:159–871`, `outage_update_spec.rb:109–327`,
  `monitoring/monitored_event_spec.rb:335–776`. Monitoring installs stub monitors
  (11,90), so real sensor/notification effects remain separate.
- **A7 advisories:** `api/resources/security_advisory_spec.rb:298–1750`
  covers declared revisions, public/owner read privacy, draft/published mutation,
  stale revision/lifecycle/atomic correction, node membership and updates;
  plugin `outage_reports/security_advisory_spec.rb:172–308` tests link CRUD,
  admin restrictions, duplicates and concurrent deletion. Some mail calls are
  explicitly stubbed (`security_advisory_spec.rb:1636,1673`).
- **A8 cluster/node:** `system_config_spec.rb:131–546` tests localized/typed
  settings, visibility/admin writes and invalid no-write inputs;
  `environment_write_spec.rb:79–272`, `location_write_spec.rb:89–288`,
  `os_template_spec.rb:169–635`, `cluster_spec.rb:126–567` include actual admin
  gates/stats/maintenance. `node_read_spec.rb:111–397`,
  `node_kernel_history_spec.rb:35–141`, `node_kernel_evidence_spec.rb:173–755`
  test sanitized versus admin evidence and wrong/inactive/service-node scope.
  Plugin `webui/help_box_spec.rb:160–432` tests admin CRUD/public-page visibility;
  `webui/webui_user_setting_spec.rb:155–290` tests current-user-only settings.
  Remaining physical/admin/news/DNS details are in operation coverage.
- **A9 history/transactions:** `object_history_spec.rb:190–370`,
  `transaction_chain_read_spec.rb:217–409`, `transaction_read_spec.rb:197–346`
  cover owner/support/admin scope, filters, paging/count, absent records and
  localized labels. Separate chain/engine tests are not replaced by these reads.

## Named closures and what would otherwise be lost

**C1 — packaged PHP ↔ real API wire contract, required migration closure.** Add
a bounded **nonbrowser** HTTP/component suite using actual packaged PHP
HaveAPI client plus real isolated API/DB. No container node or production target.
Verify consumed OPTIONS/resource/action/parameter metadata for anonymous/user/
admin profiles; dynamic client dispatch, nested IDs, query/filter and body
encoding, nullable/choice values, status/error/receipt decoding and language.
Verify the real OAuth handoff/code/state/token exchange into PHP session,
cached description after login/context change, logout/revocation and borrowed
context token creation/cleanup. Include one controlled expired-token/refresh
path if the packaged client handles renewal. This is a small request/client
contract, not a second browser suite or fake token engine. Existing resource
tests own endpoint business behavior; record each consumed interface group
and reuse their role/DB fixtures instead of re-testing all node operations.

Why required: PHP [index.php:74–128](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/webui/public/index.php#L74)
creates/authenticates `HaveAPI\Client` server-side; [login.lib.php:56–87,196–263](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/webui/lib/login.lib.php#L56)
stores tokens/descriptions/role flags and switches/revokes borrowed sessions.
PHP [OAuthCallbackErrorHandlingTest.php:49–74,140–178](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/webui/tests/Regression/OAuthCallbackErrorHandlingTest.php#L49)
tests ordering/errors with fake provider/login functions. A1 tests Ruby logic;
neither independently proves the cross-language wire compatibility that real
browser login currently traverses. Every UI domain additionally needs its
consumed metadata/request fixture checked against real API declaration/response
contracts; a fixture copied from an outdated client is insufficient.

**C2 — actual Ruby auth-view and JavaScript coverage, required relocation.**
`auth.spec.cjs:29–301` crosses to `auth.vpsadmin.test`: the auth/recovery HTML
belongs to Ruby. Keep existing real Rack/provider/recovery tests, and preserve
labels/accessibility, show/hide password behavior, recovery context/cookies,
branded error states and localization by rendering actual Ruby templates and
shipping their actual JS/assets into deterministic view/component fixtures.
Browser DOM checks may use that rendered fixture output without a real API/
cluster. Do not store copied HTML as the product under test. The PHP browser
login handoff may use a synthetic issuer redirect/code/token scenario; its
validity is bounded by C1, not by a fake OAuth implementation.

**C3 — actual PHP session/CSRF negative-path parity, required in mocks/PHP
components.** Keep normal PHP sessions, role flags and CSRF generation/checking.
Retain [CsrfContextSwitchTest.php:23–105](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/webui/tests/Regression/CsrfContextSwitchTest.php#L23),
`CsrfStateFormsTest.php:88–167`, `LogoutExpiredSessionTest.php:143–216`,
`LoginRedirectTargetTest.php`, `OpenRedirectTargetsTest.php`,
`ConsoleIframeCredentialsTest.php:83–145`, `WebauthnRegistrationCredentialsTest.php:73–145`
and other current PHPUnit regressions. They use stubs for selected boundaries;
do not describe them as real API exchanges. Add rendered/session-path negative
fixtures for missing/wrong/expired CSRF, GET-for-POST-only, forbidden member and
cancel/unconfirmed mutations; assert **zero outbound mutation calls** as well
as native feedback. Preserve context-switch/regain behavior and session-expired
logout. This improves already partial negative-path browser coverage, rather
than alleging the old browser had exhaustive CSRF checks.

**C4 — finance direct mutation negatives, bounded backend strengthening.**
`payments/user_account_spec.rb:108–130` and
`incoming_payment_spec.rb:154–171` test admin mutation, but their unauthenticated/
normal-user denials are under Index. Add real API Update refusal for anonymous,
normal and support roles with unchanged money/state/user expiration. Reuse the
positive cases, do not duplicate them. Source inspected here does not prove
those exact negative writes; this is not an observed vulnerability, and the
old browser's admin-success and hidden-link checks did not prove them either.

**C5 — change-request resolution endpoint alternatives.**
`users-admin.spec.cjs:653–655` submits approve/deny/ignore. Change resource specs
422–481 prove approve/duplicate; generic chain tests prove ignored state/mail
policy while approval dispatch is stubbed; registration denial is a different
request type. Add focused real change-request API deny/ignore success, reason/
state and unchanged requested user fields, plus forbidden/repeated resolution
where not already covered. This preserves the actual endpoint alternatives
formerly traversed by the browser. Reuse existing generic mail-policy proof.

**C6 — heterogeneous search results.** `jumpto` exercises user/VPS/DNS/network/
IP/export/chain links. `cluster_spec.rb:321–447` currently asserts user/DNS
search plus access gates. Locate or add real API cases for the remaining result
types, exact resource identity and associated targets. Mock links preserve PHP
mapping but cannot alone preserve the real query/association result guarantee.

**C7 — exact completed options, required where the browser uniquely proves them.**
`vps-user-ops.spec.cjs:94–100` and `console.cjs:147–161` await actual completed
rescue/power actions and running/stopped status, including force restart/stop.
The ordinary nonbrowser power parent does not exercise force flags. Preserve
the browser controls/payload/feedback under mocks; locate or add the bounded
force-action completion assertions in an existing real backend scenario. During
porting, do the same outcome check for admin swap/replace/owner and other option
combinations: a sent option is a mock/API/command contract; an otherwise-unique
asserted completed effect needs a real component/backend home. Do not invent
new guest/packet guarantees the old browser did not assert.

**Operation gaps remain owned, not re-investigated here:**
[storage-coverage.md](storage-coverage.md) G1–G4 distinguishes API negative
mutation gaps, NFS client content/options, archive/transfer readback and weaker
restore/export-migration payload variants; G5 owns UI parity. It accounts for
42 storage parents (41 currently `ci`) and pending history contracts.
[operation-coverage.md](operation-coverage.md) owns VPS/node/network/DNS/console/
transaction physical evidence and remaining gaps. Retain its real guest/data/
source-cleanup/rollback/report/transport assertions. In particular API console
token ownership/expiry/revoke is already tested in `vps_console_token_spec.rb`;
do not incorrectly add an entire replacement API suite. The separate router's
wrong/expired/revoked-token transport has component evidence and a remaining
combined-live-test limitation. The old browser did not prove that negative
transport matrix, so it is not an automatic retirement gate. Other unclosed
physical gaps need explicit accepted dispositions, never silent replacement
with a success fixture.

Mandatory migration closures are original UI assertion parity, C1/C2/C3 and
any actual endpoint/option outcome lost without C5/C6/C7. C4 and the bounded
API-negative/readback strengthening in the storage report are small requested
coverage improvements, with exact owner and disposition. Pre-existing NFS
client enforcement, throughput/packet proofs, namespace isolation, real AXFR
failure, unproved rollback combinations and pending product debt are not all
automatic new implementation prerequisites. Record their limits and whether
they are accepted residual coverage or separately assigned work. Never mark a
pending assertion passed or claim those gaps were covered by the old browser.

## Practical complete mock-browser target

The architect-selected initial runtime is **one minimal fixture VM**, using the
existing packaged PHP-FPM/nginx WebUI module plus one local strict HTTP fixture
server and packaged Playwright. No real API, database, container-node VM,
RabbitMQ, Redis, supervisor or real operation executor is part of this browser
target. This preserves the hardcoded `/etc/vpsadmin/config.php` path; no product
test-config hook or copied PHP implementation is necessary.
[webui.nix:96–109,216,301–325](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/nixos/modules/vpsadmin/webui.nix#L96)
already provides independent internal/external API URLs, PHP pool and generated
config. Source inspection found no requirement in that WebUI module to run a
real API/DB. A future normal Nix check must prove the complete minimal config;
it has not been evaluated here. A native launcher is optional only if measured
fixture-VM overhead warrants it, not a prerequisite or second framework.

Proposed bounded files/interfaces, for architect/lead package allocation:

| Package / proposed files | Contract / acceptance |
| --- | --- |
| Fixture transport: `tests/playwright/webui/lib/mock-api.cjs`, `.../mock/scenarios/*`, `.../mock/metadata/*` | One small Node built-in HTTP server, finite per-spec handlers and state. `beginScenario(name)`, request journal and `assertSatisfied()` are test-control interfaces, not product endpoints. Domain owners author consumed metadata, required/optional calls and responses. No generic resources/ORM/authorization/queue emulator. |
| Runtime: new `tests/suite/webui-mock.nix` and minimal `tests/configs/nixos/webui-mock.nix`, existing Playwright packaging | Import only needed WebUI/nginx/PHP/browser/fixture dependencies. Configure both `INT_API_URL` and `EXT_API_URL` to fixture-reachable origins; auth/console endpoints and trusted origins are local fixture domains. Preserve locale/build-info/package sources. Do not import current real-cluster `webuiTestScriptCommon`, broad model fixtures or transaction idle waits. |
| Scenario fixture adapter: extend `lib/fixtures.cjs` compatibly; retain useful `lib/pages/*.cjs`; move all 20 current specs | Keep existing locator/form helpers. Supply deterministic fixture IDs/accounts/relations without real DB seeding. Reset scenario and PHP session/cookie state per test or explicitly scoped serial journey; no cross-script fixture dependency or assumed concurrent mutation. Remove long backend waits only where replaced with authored finite task states and matching visible assertions. |
| Auth separation: actual Ruby view/component fixtures plus C1 nonbrowser contract files under existing PHP/API test homes | Keep actual PHP session path in browser auth scenarios; ordinary domain tests may use an explicit test session bootstrap only if C1/C3 cover the bypassed auth. Do not replace PHP session state with `window.vpsAdmin` injection. Actual Ruby auth DOM/JS assertions relocate under C2. |
| UI domain migrations | Port disjoint domains with complete assertion inventory. Domains: auth/users; VPS/console; storage; network/DNS; cluster/status/advisory/history. Backend owners close C4–C6 and operation gaps in parallel; final retirement is coordinated after all domains pass. No nine-job browser matrix or duplicate full workload by default. |
| Selection/docs/retirement: `tests/all-tests.nix`, `tests/ci-tags.nix`, `tests/ci-selection.yml`, workflows, `tests/README.md`, routed docs | Preserve 19 logical script identities and both networking/DNS consumers where useful. Route PHP/UI-only changes to relevant mocks; consumed API/client/auth/metadata changes to C1 + relevant real API tests + consumer mocks; operation changes to real probes. Retire real-cluster browser registration only at final parity gate, including weekly full; retain full mock browser and all real backend contracts. Exact source selection inventory belongs implementer1. |

Strict transport/scenario rules:

1. Handle **both PHP server HTTP and browser API HTTP** through the same scenario
   service. Browser `page.route` alone cannot intercept PHP. The newer helper's
   unmatched-request success `{}` behavior is explicitly unsuitable.
2. Match exact method/path, relevant query/filter/include/meta parameters, JSON/
   form encoding, nested identity, auth/language headers and body shape. Serve
   the minimal consumed HaveAPI description including role-dependent resource/
   action/parameter/choice metadata; validate it against C1/API source contracts.
   Derive legacy role values from its PHP/module/API fixtures, not newer React
   helper thresholds.
3. Unexpected calls fail the scenario and are recorded even if PHP catches the
   HTTP error and renders a friendly page. Teardown must reject any unexpected
   call and any missing required call/cardinality/order. Explicitly allow only
   named, bounded background polls/keepalives; avoid brittle ordering of
   unrelated reads or a catch-all response.
4. Negative cases assert no mutation on cancellation, invalid confirmation,
   invalid CSRF, disallowed role or validation failure. Mutation success is
   exactly once where appropriate; response/transport failure never implicitly
   retries a destructive action. Finite refetch states support persistence
   presentation; the fixture does not calculate backend policy.
5. Every migrated success/confirmation flow gets its relevant API rejection/
   malformed or missing receipt/transport failure presentation, with ordinary
   perex/navigation behavior retained. Preserve existing stale revision,
   translated labels, absent optional data, owned/other-user and console-absent
   variants. Distinguish added coverage from equivalence to existing tests.
6. Use no production credentials/data or network. Fixture control is local/test
   only, state resets are isolated and deterministic, and unserved external
   network/WebSocket calls fail unless a named console component stub needs
   them. Browser tests may inspect mock terminal controls/hand-off; real router/
   terminal/guest transport proof stays in backend/component tests.

## Dependency order and retirement gate

This is a coordinated complete migration, not a pilot-only deliverable:

1. Accept exact per-script assertion split, C1/C2 auth boundary and owner operation
   maps. Freeze small transport/scenario/runtime interfaces. One fixture/server
   owner; domain scenario files are disjoint. Shared runtime/helpers/index edits
   use lead-owned short sequencing windows.
2. Implement strict fixture runtime and request accounting, actual Ruby auth
   render fixtures and C1 real nonbrowser contract. Build a first vertical slice
   only to validate the shared harness, then release all remaining UI domain
   ports without treating that slice as task completion.
3. Migrate every row above, retaining all original browser UI assertions or
   recording their new component/backend assertion home. Replace only real
   operation/guest waits with finite fixture observations and a named real
   operation test. Close the required C3/C5/C6/C7 lost-contract gaps or locate
   exact existing equivalents; complete the assigned bounded C4/request-negative/
   readback improvements. Give all other operation-owner limits an explicit
   accepted residual or separately assigned disposition. Unpreserved original
   assertions and client/protocol/render joins block retirement; pre-existing
   limitations remain visible without expanding into general backend hardening.
4. Follow normal committed quick-check/independent-review/long-verification
   order. Record exact new head, complete 19-script/20-file parity inventory,
   strict unknown/missing-request failures, fresh applicable API/component and
   real backend probe results, plus full mock browser coverage. Existing test
   names or a green mock run alone are insufficient.
5. Update selection and weekly full coverage atomically with removal of the
   real-cluster browser target. Require no missing/doubled scripts, no hidden
   skips and explicit retained pending/non-`ci` backend contracts. Test relevant
   dependency fanout: known shared inputs select the documented bounded core
   plus named affected/residual obligations; unknown/unclassified paths fail
   selection with an actionable missing-mapping error. Do not silently turn an
   unknown path into a full expensive ordinary-push run or a narrow guess. The final
   default and weekly lanes contain **mock-backed browsers plus separately
   selected real backend/component tests, no real-cluster browsers**.

Do not run both complete browser topologies permanently: that would add work.
Temporary parity verification is an implementation acceptance cost, with scope
and duration bounded by the lead. No saving or feedback-time budget is measured
by this report. The complete design and workload policy remain architect0's
deliverable; storage/other physical assertions and selector specifics remain
with their assigned owners.
