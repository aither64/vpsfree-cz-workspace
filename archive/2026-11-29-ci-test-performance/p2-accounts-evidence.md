# P2 accounts and search port evidence

Owner: implementer1. Lead accepted source authoring and quick component checks; runtime parity is pending. P1 remains parked/frozen until lead
reactivates its final inventory guard/mapping reconciliation after P2 registration.

## Revisions, scope and history

Original assertion/source base: `8df386afd5c32d8c03589fa4bd60f77509780a90`.
During authoring other owners advanced the shared feature HEAD through
`201db6d4b664a9a58f0e082abce5018ef7e9a3b4` to
`ca1d37e1419451582e1df80afe489d1dcf5789b0`. These six owned files remain
uncommitted; implementer1 has not touched the Git index, commits, refs or hooks.
The source package introduces no product behavior, database migrations or
persisted/protocol-format changes. Existing PHP and shared P2 session/transport
interfaces remain the subject under test. No integration, builds, pushes,
deployment or lifecycle actions were performed for this port.

Exclusive repository paths:

- `tests/playwright/webui/specs/users-self-service.spec.cjs`
- `tests/playwright/webui/specs/users-admin.spec.cjs`
- `tests/playwright/webui/specs/jumpto.spec.cjs`
- `tests/playwright/webui/lib/mock/scenarios/users-self-service.cjs`
- `tests/playwright/webui/lib/mock/scenarios/users-admin.cjs`
- `tests/playwright/webui/lib/mock/scenarios/jumpto.cjs`

No shared helper, scenario registry, metadata capture, VM definition or selection
file was edited. Implementer2 owns those dependencies and registered the three
factory names. Lead owns commit windows and independent final review.

## Assertion disposition

All **21** original named tests remain in order: self-service 11, admin 6,
search 4. A base-to-working-source comparison retained every original `expect(`
invocation line (78/92/8 respectively), with 6/1/0 additions. This is a source
parity guard, not proof the assertions execute successfully; the targeted diff
also retains their multiline values, selectors and helper calls.

| Existing journey | Replacement and preserved assertions | Actual backend proof home / limit |
| --- | --- | --- |
| Self-service timezone tip apply/dismiss/default/equivalence | Fixed accounts 21/22/23; actual PHP timezone/session endpoint and JS, finite user update + per-user setting persistence. No copied tip HTML. | Real user/API preference validation stays in existing resource tests; fixture state does not establish permissions. |
| Self profile/auth/session/MFA and password history | Same PHP forms; actor-specific bodies, shared current/touch references, language association retained; exact two password submissions and restored fixture password. | Real API authentication, protected fields, credential validation and MFA remain API/auth tests and the independent real wire contract. |
| Self public keys/session/device/mail/payment/token | Original success/edit/delete assertions with finite rows. Added invalid-CSRF zero API mutation, API rejection with retained input/error and successful retry. | Real API ownership and transaction/business invariants remain resource tests. The negative fixture is UI feedback proof. |
| Passkey cancellation and TOTP lifecycle | Same rendered controls, redirect/notification checks, edit/toggle/delete; added zero API mutation over registration cancellation. P2 supplied actual Ruby registration HTML/JS; source exists, browser runtime unrun. | Real authenticator/TOTP verification stays API tests. The previous TOTP-window wait was removed because this fixture accepts a shaped six-digit code; generation/visible form assertions remain. |
| Self admin-only URLs and cross-user resources | Every denied/hidden assertion retained, explicit failed cross-user cluster-resource response; added no API mutations across forbidden paths. | PHP presentation plus feedback only; real backend role/object enforcement remains API tests. |
| Admin filters/create/edit/hard-delete | Original isolated dynamic form values, fixed returned ID32, exact request shape and one mutation per operation. | Real user lifecycle and state semantics remain backend/API tests. |
| Admin password/auth/session/key/token | Original target31 journey, sessionless password history/client detail layout and administrator links; fixed finite state transitions. | Real API/account controls remain resource tests. |
| Admin packages/resources/environment/mail | Original add/edit/confirm-delete, CPU/resources, customize/reset and recipient controls; added no delete API call before confirmation. | Real package/environment/resource/account authority remains resource tests. |
| Admin finance/localization | Original date/payment/filter/state/assignment/history/income and exact Czech tables/options, locale restored to English. Explicit user1 language updates preserve real PHP behavior. | C4 real finance negative updates owned implementer3; fixed balances/state here are UI fixtures. |
| Admin approval and hard-deleted applicant | Existing approve/deny/ignore form actions and orphan raw-ID/no-action assertions; explicit per-request routes/finite rows. | C5 real resolve endpoint/state and no-mutation negatives owned implementer3. |
| Jumpto | Original ordinary-user denial plus exact User/Vps/DnsZone/Network/IpAddress/Export/TransactionChain rows/links; three exact admin searches. Global form opened from normal about page to avoid unrelated dashboard data. | C6 real heterogeneous joins and role checks owned implementer3. Fixture rows do not establish database search correctness. |

The accounts files already use serial groups. Jumpto now explicitly uses serial
mode so its finite three-search journey and teardown share one scenario.
`mockJourney` fills the retained fixtures object before tests; the admin managed
fixture lookup moved from module initialization to runtime. Fresh browser cookie
contexts remain Playwright's normal behavior; the scenario resets only after
the complete file.

## Fixture and metadata contract

Factory exports are `usersSelfService`, `usersAdmin`, `jumpto`; registry keys are
same-name filenames. Source-predicted private route inventories are **60/69/3**.
These counts are not executed browser requests or runner counts. The shared
normal user identity now has captured role level1; admin target31 remains level2
because the original filtering assertion explicitly uses2. The shared
session composes ordinary PHP current/touch/configuration/metadata/OAuth routes.
All mutated `session.userRows` are the same objects returned by shared reads.

Self-service declares user2 and timezone21/22/23 synthetic identities. Admin
requires only admin1; managed31 and created32 are target rows, not extra issuer
accounts. Search declares admin1 and user2, with `cluster.search` only in the
admin metadata closure. Anonymous domain actions are explicitly empty.
The exact action closures live once in each factory's `session` declaration and
are consumed by P2's projection; they are not duplicated here.

Sources checked for method/path/body and rendering dependencies include
`webui/pages/page_adminm.php` (member forms/actions, package/environment,
payment/approval handlers), `webui/forms/users.forms.php` (password history,
session, resource rows, deleted-applicant fallback, passkey/TOTP),
`webui/pages/page_jumpto.php`, `webui/lib/functions.lib.php:1269` (income users),
`webui/lib/tips.lib.php`, `webui/public/js/tips.js`,
`webui/lib/gettext_lang.lib.php:284`, and actual captured role metadata at base.
No product source was changed.

P2 confirmed packaged HaveAPI PHP client `Client.php:369–405,500–540`: empty
POST/PUT/DELETE bodies are `{}`, metadata query namespace is `_meta`, boolean
query values are literal `true`/`false`; response helpers are RAW envelopes,
always wrapped by `{json: ok(...)}` / `{json: failure(...)}` transport.
Resolved associations/list items use shared `resourceRow` with actual
`_meta.resolved`/`path_params`; root object envelopes also declare `path_params`.
For nested keys/devices/mail those are `[user,id]`; package items use `[612,id]`.
PHP domain mutation routes require their declared Bearer actor; browser tip
writes require `X-HaveAPI-OAuth2-Token`, as actual JS client lines 2188–2192 use.
Mutation bodies allow only each form's declared keys/values and max one call;
reads have explicit finite bounds and selected source-derived query fields.
Missing, unknown, malformed, extra or out-of-order calls cannot silently pass.

## Quick checks and observed results

Commands ran in the worktree using the repository-pinned Node:

```sh
nix shell --inputs-from . nixpkgs#nodejs -c node -
git diff --check -- tests/playwright/webui/specs/users-self-service.spec.cjs \
  tests/playwright/webui/specs/users-admin.spec.cjs \
  tests/playwright/webui/specs/jumpto.spec.cjs
```

The Node stdin diagnostics loaded all six files with `vm.Script`, instantiated
all factories through `Scenario`, and projected each actual role's captured
metadata in English and Czech. All passed; every unfinished definition reports
missing required calls rather than green. Explicit anonymous OPTIONS succeeds
through shared session composition. The final metadata/syntax check includes
self60/admin69/search3 routes.

A separate **33 focused contract groups passed** against `Scenario.dispatch`,
without an HTTP server or VM. These exercised actual fixture functions with:

- anonymous/role/locale metadata; unfinished journey detection;
- shared user-row identity, boolean and language shape preservation;
- rejected key leaves state unchanged, successful add/edit/delete, duplicate
  deletion rejected, extra update field rejected without mutation;
- browser-token timezone setting persistence and subsequent PHP list read;
- isolated member create/edit/hard-delete; incorrect finance amount rejected
  without balance changes; expected payment and incoming assignment states;
- denied approval keeps contact unchanged, orphan user stays null/raw ID;
- package edit before add rejected without creating state;
- all three search responses complete exactly; unknown query and wrong actor
  fail instead of returning empty success.

After P2 established actual resource serialization, the affected six-file
syntax, all role/locale metadata, anonymous OPTIONS and unfinished-journey checks
passed again on the final source (60/69/3). A warning-as-error **actual packaged
PHP network-free parser** also passed root user/language, nested public keys and
mail roles/session user, environment/CPU/package associations, nested action-path
binding, and the orphan user/null/raw-ID record. Exact probe artifacts are
`/tmp/p2-accounts-parser.mP8D6Y/{probe.php,responses.json}` (disposable). Command:

```sh
/nix/store/cc1v0h3rik5qjx5nbjkkqrjxyzd3qznn-php-with-extensions-8.4.28/bin/php \
  /tmp/p2-accounts-parser.mP8D6Y/probe.php \
  /nix/store/4g3ibpq7ydg13ri2gs2i5lrhfdmsy3l2-vpsadmin-webui/vendor/autoload.php \
  /tmp/p2-accounts-parser.mP8D6Y/responses.json
```

The probe first attempted a nonexistent public `getArguments` inspector and
failed; invoking the actual client's path preparation through reflection kept
the diagnostic network-free and proved the intended bound paths. This changed
only the disposable probe.

The first ad-hoc Node command mixed CommonJS require with top-level await and
failed before loading source. Wrapping the diagnostic in an async function
fixed the invocation; the 33 groups then passed. No product defect or long run
was involved. All checks were known quick inline checks. No browser, PHP runtime,
VM or real API/node test was started by this owner.

## Remaining gates and handoff

1. P2 reports the actual Ruby WebAuthn registration/cancel asset and finite
   routes have landed; runtime browser parity remains pending. Browser-origin
   API traffic needs P2's strict declared preflight/CORS handling (reported and
   being finalized), not a generic successful OPTIONS fallback.
2. The lead-authorized feature-branch registration gate may replace the old
   target after all source assertions and quick contracts are accounted for.
   Runtime parity remains pending; P1 source inventory follows that wiring.
3. Commit only these six paths in the lead's exclusive window. After all intended
   commits and quick passes, independent review precedes long verification.
4. Required runtime commands after review are exact browser scripts
   `./test-runner.sh test 'webui#users-self-service'`,
   `./test-runner.sh test 'webui#users-admin'`,
   `./test-runner.sh test 'webui#jumpto'`; the separately owned real-wire/API
   guarantees must pass as assigned. Duration is unmeasured. Complete passing
   coverage stays green regardless of elapsed time; no clock-only reruns.

Lead/impl4 own maintained test-authoring documentation; `tests/README.md` already
states fixture authority boundaries. This file records package-specific source
and quick evidence, not a second permanent authoring guide. Tracking/state edits
remain lead-owned.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-ci-test-performance/)

## Final owned source hashes

At feature HEAD `ca1d37e1419451582e1df80afe489d1dcf5789b0` (uncommitted
owned source), SHA256:

```text
75b2347caaee21f4edcdd77ff6dc4e5b2e3cc0b01dd58bb963363d81410514ee specs/users-self-service.spec.cjs
ad73113195c4d57c76063fd8e110dc10323dedc5236321cd052c6df7bbd0a3a8 lib/mock/scenarios/users-self-service.cjs
fa3c2bebfa77b038f3d4f877552ed3da5e9a38647d3dd6977f22c43c2a1e90b4 specs/users-admin.spec.cjs
4bdb0bf5018b56f1f592ef8e4be64eb07ec229efdc5431ab0eb79c0095a645e7 lib/mock/scenarios/users-admin.cjs
2efeab2c5c1b0d63bd18ac3c2598f5d4c640b5ae60e9666b48b4732988d5bf2e specs/jumpto.spec.cjs
3572f576505d4e5c32e543707709e0584d55274c08ba5aaecf92175104fdc0ff lib/mock/scenarios/jumpto.cjs
```

Paths above are relative to `tests/playwright/webui/`. These identify exactly
the source quick-checked; other owners' later commits are independent.

### Narrow serializer correction after source-ready report

Targeted comparison with actual captured `user_payment` output showed it declares
`incoming_payment` as a Resource, not a literal `incoming_payment_id` field.
The private payment fixture now uses that nullable/resolved association so PHP's
computed `_id` getter works without warnings. A further affected-only packaged
PHP warning-as-error probe passed both unassigned-null and assigned711 payment
rows, user/accounted-by associations (`payments.php`/`payments.json` beside the
probe above). No assertions/cases/routes were added and no unchanged checks were
rerun. The updated users-admin source hash above includes this correction.
Port is parked for the coherent P2 harness commit/lead window; owner retains
review and runtime fixes.
