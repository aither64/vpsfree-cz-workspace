# Mock API tests and the legacy PHP WebUI

Investigation only, 2026-11-29. Owner: implementer2. No application changes,
clones, builds, services, tests, CI reruns or benchmarks were performed.

## Conclusion

The newer WebUI already has extensive browser tests with mocked API responses.
They are Playwright browser interceptors with test-local fixtures, not a fake
HTTP API service that the legacy PHP application can use unchanged. They prove
the newer React UI's behavior, not the legacy PHP UI's behavior or real API
authorization and node effects.

For reducing legacy per-push work, first pilot a **small services-only browser
lane with the real PHP UI, API and database, and no container-node VM**. The
repository already boots a services-only topology. The current WebUI harness
does not: its shared preparation and fixtures require node1 and real VPS work.
This is a source-supported direction, not an existing selectable node-free
WebUI test or a measured saving.

If a still lighter mock lane is useful, pilot PHP plus a **strict, narrowly
scoped HTTP fixture endpoint** for one page/form, success and API-error cases.
It must serve PHP's API calls as well as the browser's calls and reject unknown
requests. Do not build a general fake backend. Keep a small real integration
contract lane, and select node-backed scenarios only for changes that need
their guarantees. Adding a mock suite while retaining every existing test on
every push would not address runner contention.

## Exact inspected sources

GitHub repository/default-ref reads on 2026-11-29 established:

| Repository | Default / exact revision | Evidence scope |
| --- | --- | --- |
| `vpsfreecz/vpsadmin-webui` | `main`, `ae58f7f3119c3223d1b9eafde3e243071a67a048` | GitHub API source; no peer worktree content retained |
| `vpsfreecz/vpsadmin` | `master`, `8df386afd5c32d8c03589fa4bd60f77509780a90` | Fresh GitHub default SHA, exact objects read from canonical bare repository |

The canonical bare vpsAdmin repository's local `master` was a different retained
head; all legacy claims below use the explicit GitHub default SHA above. Read
both repository `AGENTS.md` files, relevant workspace procedures, legacy testing
and development procedures, the documentation entry points, and newer E2E
documentation. Current workflow and package source take precedence where the
newer E2E prose is stale.

## What the newer WebUI actually provides

| Concern | Source-backed behavior |
| --- | --- |
| Transport | [`e2e/fixtures/haveapi.ts:142`](https://github.com/vpsfreecz/vpsadmin-webui/blob/ae58f7f3119c3223d1b9eafde3e243071a67a048/e2e/fixtures/haveapi.ts#L142) installs `page.route` for `/api` and nested paths. Handlers match method plus relative/absolute path. There is no listening HTTP backend in this helper. |
| Authentication/bootstrap | [`bootstrap.ts:33`](https://github.com/vpsfreecz/vpsadmin-webui/blob/ae58f7f3119c3223d1b9eafde3e243071a67a048/e2e/fixtures/bootstrap.ts#L33) injects `window.vpsAdmin` before the app starts, with synthetic session token, API version and description. Default current-user response has a supplied role level. This bypasses real OAuth login. |
| Metadata | [`haveapi.ts:3`](https://github.com/vpsfreecz/vpsadmin-webui/blob/ae58f7f3119c3223d1b9eafde3e243071a67a048/e2e/fixtures/haveapi.ts#L3) supplies only metadata namespace and token header in the default description; root/version `OPTIONS` returns its success envelope (206–215). This is not a captured full legacy resource/action description. |
| Request assertions | Handlers receive method, URL/query, headers and parsed JSON (230–259); malformed JSON throws. Individual specs can check exact payloads or throw, but the helper does not validate actions against the real API schema or enforce authorization. |
| Unknown requests | **Permissive by default.** `fallbackResponse` defaults to `{}` (172), and unmatched calls or handlers returning `undefined` receive HTTP 200 `{status:true,response:{}}` (261–276). Paths outside the API base fall through (201–204). There is no shared failure-on-unmocked-request guarantee. |
| State | Mixed static responses and test-local stateful closures. [`dns_records_crud.spec.ts:24`](https://github.com/vpsfreecz/vpsadmin-webui/blob/ae58f7f3119c3223d1b9eafde3e243071a67a048/e2e/specs/app/dns_records_crud.spec.ts#L24) keeps a records array; create prepends, update maps and delete filters it (57–95). This supports refetch/render workflows without database transactions. It is not a generic stateful API model. |
| Errors/asynchrony | Helpers support failure envelopes and arbitrary HTTP fulfill options. [`vps_lifecycle_tab_actions.spec.ts:34`](https://github.com/vpsfreecz/vpsadmin-webui/blob/ae58f7f3119c3223d1b9eafde3e243071a67a048/e2e/specs/app/vps_lifecycle_tab_actions.spec.ts#L34) fabricates running action states; later cases assert payloads, failure feedback and missing-task-ID handling. Those states are authored test inputs. |

The [documented workflow matrix](https://github.com/vpsfreecz/vpsadmin-webui/blob/ae58f7f3119c3223d1b9eafde3e243071a67a048/e2e/README.md#useradmin-workflow-matrix)
covers dashboard/admin landing, VPS list/detail/navigation, power/access/create
payloads, task/action-state/transaction presentation, storage mount actions,
role-dependent action visibility, requests, and stubbed console/token flows.
DNS CRUD is a concrete additional inspected example. This is substantial
existing UI coverage; it is not evidence of legacy-PHP parity or exhaustive
backend contract coverage.

The default no-cluster execution setup is Node/Vite plus Playwright browsers:
[`playwright.config.ts:4`](https://github.com/vpsfreecz/vpsadmin-webui/blob/ae58f7f3119c3223d1b9eafde3e243071a67a048/playwright.config.ts#L4)
defaults to localhost, starts Vite when requested, and uses two workers. In CI
it uses the E2E dev server; the [package commands](https://github.com/vpsfreecz/vpsadmin-webui/blob/ae58f7f3119c3223d1b9eafde3e243071a67a048/package.json#L48)
provide tagged PR/broad/full layers. Real live checks remain separate and opt-in.

Current workflows differ from portions of `e2e/README.md`: [PR smoke](https://github.com/vpsfreecz/vpsadmin-webui/blob/ae58f7f3119c3223d1b9eafde3e243071a67a048/.github/workflows/e2e-smoke.yml)
has three file shards for each of Chromium, mobile Chrome and mobile WebKit;
[broad smoke](https://github.com/vpsfreecz/vpsadmin-webui/blob/ae58f7f3119c3223d1b9eafde3e243071a67a048/.github/workflows/e2e-broad-smoke.yml)
runs on PRs and all branch pushes; [nightly](https://github.com/vpsfreecz/vpsadmin-webui/blob/ae58f7f3119c3223d1b9eafde3e243071a67a048/.github/workflows/e2e-nightly.yml)
runs full desktop plus mobile broad smoke. These are descriptions of the newer
repository, not a recommendation to copy its nine-job PR matrix.

## Existing timings, with limits

One readily available successful newer-default run was inspected through the
GitHub jobs API, attempt 1, exact head `ae58f7f…`. No new run was requested.

| Existing run / job | Job duration | Browser command step |
| --- | --- | --- |
| [Broad mobile Chrome](https://github.com/vpsfreecz/vpsadmin-webui/actions/runs/46021947397/job/140583527513) | 3m32s | 2m38s |
| [Broad desktop Chromium](https://github.com/vpsfreecz/vpsadmin-webui/actions/runs/46021947397/job/140583528010) | 7m14s | 6m26s |
| [PR smoke, nine browser/file jobs](https://github.com/vpsfreecz/vpsadmin-webui/actions/runs/46021947145) | Individual browser jobs 13m41s–30m48s | 12m19s–29m07s |

Broad workflow creation-to-final-update was 7m17s; PR smoke was 30m56s. These
are different suites, browser matrices and hosted runners from the legacy VM
tests. They establish that useful mocked coverage already runs without a
cluster, and that broad mock suites can themselves consume substantial work.
They do not predict a legacy speedup, justify copying the matrix, establish
test-case counts/retry costs, or isolate why PR smoke took longer. No new log or
artifact investigation is needed to answer the transport question.

## Why browser interception alone cannot replace the legacy API

The PHP process constructs `HaveAPI\Client(INT_API_URL, API_VERSION, …)` and
restores its cached API description in
[`webui/public/index.php:74`](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/webui/public/index.php#L74).
It authenticates from PHP session tokens, fetches cluster state and touches the
user (112–128). [`login.lib.php:56`](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/webui/lib/login.lib.php#L56)
fetches the current user, stores OAuth data and role flags, refreshes the
description, and keeps it in the PHP session. Logout revokes tokens (134–151);
context switching obtains a real user-session token (196–235).

The [Nix module](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/nixos/modules/vpsadmin/webui.nix#L96)
already separates `api.internalUrl` (server-side) and `api.externalUrl`
(browser), emitted as `INT_API_URL` and `EXT_API_URL` (301–305). Thus a
PHP-reachable mock HTTP endpoint is possible through an existing configuration
seam; no browser interceptor can receive PHP's outbound requests.

There is also a browser API leg:
[`config.js.php:23`](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/webui/public/config.js.php#L23)
emits the external URL, real session token/description and CSRF data, creates the
JS HaveAPI client, and includes keepalive and transaction-chain scripts. Browser
interception can mock that leg, but leaves server-rendered data and form actions
dependent on PHP's API connection. Intercepting the PHP HTML response instead
would remove PHP rendering from the test.

The legacy [Composer manifest](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/webui/composer.json)
requires `haveapi/client` 0.32.0; the lock identifies source
`d0d51d09ada7beb863d2cd726ca446504312579a`. Compatibility of the newer minimal
description with this dynamic PHP client was not executed or established.
The mock pilot must supply the required description/actions and observed HTTP
envelopes for its chosen route, rather than assuming the newer bootstrap is enough.

## Reuse and maintenance cost

Directly available in the legacy repository: its Playwright runner, Chromium
packaging, locators/page helpers and PHP regression-test lane. The newer
TypeScript `page.route` helper can inform or be adapted for legacy browser-side
requests after version/path differences are checked. Its synthetic bootstrap,
React routes/test IDs, SDK calls and app-specific fixture objects are not
drop-in legacy coverage. There is no existing general HTTP fake backend in the
inspected newer fixture architecture to reuse.

Useful reference patterns are method/path handlers, deterministic envelopes,
small role seeds, explicit request assertions, local state transitions and
separate quick/broad/live layers. Before claiming contract coverage, replace
the permissive fallback with recorded unexpected-request failures and explicit
expected method/path/body checks; use the real API to verify the small fixture
contract periodically and on relevant API/client/schema changes.

Cost grows with API descriptions, auth/token behavior, background polling,
resource relations, filters/pagination, async task states and error variants.
An API and a mock authored from the same mistaken assumption can both pass.
Keep mocks minimal and scenario-specific; do not reproduce authorization or
node orchestration. Effort and maintenance savings remain unmeasured.

## Smallest practical legacy pilots

**A. Prefer an immediate real-API/no-node vertical slice.**
[`tests/suite/services-up.nix:26`](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/services-up.nix#L26)
already defines only a services VM, using
[`vpsadmin-services.nix`](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/configs/nixos/vpsadmin-services.nix#L183)
with API/database/OAuth/WebUI services and configurable seeds. No container-node
VM is necessary for that existing smoke topology. It still has supporting
services and seeded node records, including the mailer; “no node VM” does not
mean no infrastructure or no database node rows.

First browser scope: anonymous language/rendering, one real login/logout path,
and one user-preference form roundtrip with success/reload and a validation
error. The existing time-zone self-service test is a concrete behavioral
reference ([users-self-service.spec.cjs:113](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/playwright/webui/specs/users-self-service.spec.cjs#L113));
the real auth spec covers OAuth redirects and anonymous rendering
([auth.spec.cjs:29](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/playwright/webui/specs/auth.spec.cjs#L29)).
Prefer this bounded read/profile slice before moving whole scripts.

Required harness changes are concrete: current
[`prepare_webui_playwright:497`](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/webui.nix#L497)
always starts services and node1, waits for nodectld/node/pool readiness,
unlocks signing and creates the broad fixtures. The shared before-suite invokes
it (609–611). `baseMachines` imports a two-node cluster (4920), and the Ruby
fixture script loads real models and populates shared resources (613 onward).
Extract minimal accounts/OAuth/preferences fixtures and fixture JSON for the
chosen examples; do not call the broad fixture builder or node readiness
helpers. [`run_playwright:549`](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/webui.nix#L549)
also waits for global transaction-chain idleness before/after each script.
Check which service-only transactions the slice requires rather than carrying
unrelated node-chain waits. Keep the existing login/page helpers where their
fixture inputs fit. These changes have not been implemented or run; hidden
node-derived setup assumptions remain the feasibility check.

**B. Conditional lightweight PHP/HTTP-mock experiment.** Choose one read/form
route from that slice, use the actual PHP application with its API URLs pointed
at a disposable test HTTP endpoint, and implement only its observed metadata,
auth/session prerequisites, background calls and success/error responses.
Preserving real login may make A smaller; seeding a test PHP session is an
alternative only if explicitly scoped as bypassed auth coverage. A tiny
test-local mutation state can support reload assertions. Fail on unknown
calls, assert expected calls, reset state per example and verify those fixtures
against the real isolated API. Compare its total runner work with A before
expanding it. No existing source proof establishes that B is cheaper to build
or maintain than A.

## What can move, and what must remain real

| Assertion | Suitable cheap lane | Guarantee retained elsewhere |
| --- | --- | --- |
| PHP layout, navigation, fields, confirmation, displayed role gates, escaped output, error feedback | Actual PHP + strict HTTP fixtures; services-only API also works | Newer React mocks do not cover PHP; UI-hidden controls do not prove authorization |
| PHP session, CSRF, OAuth callback, logout, context switching, real metadata/client compatibility | Real API services-only contract slice where node-independent | Synthetic session/token fixtures cannot certify the real auth exchange or revocation |
| Filter/payload correctness, pagination rendering, retry/loading/transaction presentation | Strict request assertions and authored response/state scenarios | Real API filter/validation/pagination semantics and task provenance need real API tests |
| User/profile/plugin CRUD that does not dispatch node commands | Real API/database, no node VM, after dependency qualification | Actual API authorization, tenant isolation, validation and DB integrity must stay real |
| Transaction locks, commit/rollback, queue/signing, supervisor/nodectld protocol and recovery | Real component/API tests and focused node integration as applicable | Fabricated finished/action-state responses cannot establish execution or rollback |
| VPS boot/power, console connectivity, migration, network effects, storage/backup/restore and data survival | Focused real node-backed integration | Mocked UI receipts establish submission/presentation only |

A staged workload reduction should move UI-only assertions to the cheapest
faithful lane, qualify node-independent API checks separately, retain focused
node-backed end-to-end contracts for relevant changes, and keep broad scheduled
coverage. Do not remove an existing assertion merely because a superficially
similar newer React test exists. The legacy selector owner maps exact script
dependencies in [qualification-findings.md](qualification-findings.md).

Remaining uncertainty: no pilot was executed, no replacement coverage parity
was established, no quantified saving is claimed, and no full newer endpoint
inventory or fake API framework is needed for this recommendation.
