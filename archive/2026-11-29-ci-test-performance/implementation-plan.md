# Whole-suite CI qualification and mock-backed PHP WebUI plan

Status: implementation authorized by the user's “implement it”; execution
packages are assigned by the lead. The [release addendum](#implementation-release-addendum)
records current owners and settled interfaces. Design owner: `architect0`.
Commit/index/hook/push operations require the lead's exclusive windows; no
merge, default-branch push, deployment or lifecycle action is authorized.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-ci-test-performance/>

## Decision and scope

Implement the selection overhaul as one coordinated scope, including all
integration families, all legacy browser scripts, the necessary real contract
tests, workflow accounting and authoring documentation. Sequencing below handles
dependencies; this is not a proposal to stop after a small pilot.

The user accepts replacing real-cluster WebUI tests with mocked UI tests where
underlying operations are properly tested, and allows weekly full regression.
The primary objective is the fastest faithful verification of the needed
changes with minimal runner work. Earlier 1–2–3-hour guidance is historical
context, not a desired minimum, deadline or passing criterion. Reduce unnecessary
work and runner reservation per feature push. A completed run with all required
checks passing remains green regardless of its duration; actual failures and
missing required coverage still fail. Performance improvements remain unmeasured.

Replace cluster-backed browser execution with actual packaged PHP/nginx and a
strict HTTP fixture in one minimal test VM: no real API, database or VPS nodes
in that target. Retain real-node operation tests, add missing real API/component
assertions and a nonbrowser PHP-to-real-API protocol contract, and run all real
backend scenarios weekly. Do not retain a real-browser/services-only lane as the
intermediate design goal. The earlier scheduling-first and no-node-browser-first
proposals in [design.md](design.md) are superseded.

Scope is primarily `vpsfreecz/vpsadmin`. The newer `vpsadmin-webui` supplies
reference patterns only; its React tests are not legacy PHP coverage. Existing
vpsAdminOS filtering/resource admission should suffice; no generic dependency
engine, cost scheduler, shared mutable cluster or runner rewrite is planned.

## Evidence and conditional feasibility

All source coverage statements below are inspections, not fresh passing tests.
The inspected vpsAdmin head is `8df386afd5c32d8c03589fa4bd60f77509780a90`;
vpsAdminOS is pinned to `e9d55bada43c888ae91139d549d156a0831817de` and the newer
WebUI reference is `ae58f7f3119c3223d1b9eafde3e243071a67a048`.

| Evidence owner / record | Established boundary |
| --- | --- |
| implementer1: [selection-plan-evidence.md](selection-plan-evidence.md) | Complete declared inventory, source-derived lane/family map, exact-ID tagging and changed-path/baseline rules. |
| implementer2: [webui-coverage.md](webui-coverage.md) | All 19 scripts/20 specs mapped to UI, API/auth/protocol and operation assertions; mock migration interfaces and named retirement gaps. |
| implementer0: [storage-coverage.md](storage-coverage.md) | All 42 storage parents, real data/cleanup/failure assertions and specific gaps; browser-to-underlying crosswalk. |
| implementer3: [operation-coverage.md](operation-coverage.md) | Nonstorage operation coverage, actual payload/source-removal assertions, dependencies and limits. |
| implementer4: [test-authoring-doc-plan.md](test-authoring-doc-plan.md) | Authoritative documentation edits and future-test integration contract. |
| Prior [run](run-findings.md) and [non-WebUI cost](nonweb-cost-findings.md) evidence | Long work is not just a late WebUI tail: observed non-WebUI spans include 7h20m in the worst run and 4h40m in a successful full run. |

Source predicts 123 declared parents/141 scripts: 122 backend parents with one
script each, plus 19 WebUI scripts. Current `tag=ci` covers only 120/138. Three
declared backend scenarios lack that tag: `storage/dataset-migrate-with-exports`,
`vps/migrate-with-descendants`, `vps/migrate-interrupted-rsync`. Inspect their
enablement, expected failures and current execution before calling the new
weekly lane exhaustive. Do not silently omit them or call pending expectations
passing guarantees. The new mock browser inventory is separate from the 122
backend scenarios.

**Conclusion: feasible with explicit gap closure; not already certified.**
Strong real storage/migration/clone/swap/evacuation/DNS tests exist. Similar names
do not establish equivalent assertions. Browser retirement depends on the
following bounded matrix and the detailed script crosswalk, not a blanket claim
that every underlying behavior is already tested.

| Guarantee | Existing evidence / target home | Required disposition |
| --- | --- | --- |
| PHP layout, defaults, localized confirmation, navigation, form errors and outbound request shape | Move every relevant assertion from all 20 specs to actual PHP with deterministic HTTP fixtures; retain PHP regression safeguards | Complete script/assertion disposition and mock parity before retiring the cluster browser target. UI visibility is not authorization. |
| PHP client metadata, OAuth code/state/token flow, current user, refresh/revoke, context token, read/write/error/receipt wire behavior | Existing Rack/API tests and PHP callback tests cover parts, with stubs at different boundaries | Add the joined **nonbrowser packaged PHP↔real API HTTP contract** (C1); real DB/API, no VPS nodes. Cover the missing join rather than build another broad end-to-end suite. |
| Ruby-owned OAuth/recovery HTML and password-display JavaScript | Old browser auth script exercises actual Ruby-rendered pages | Move assertions to real Ruby template/rendered-output DOM/JS fixtures plus applicable Rack provider/recovery tests (C2); fake pages are not parity. |
| PHP sessions, CSRF, callback/redirect/context behavior | Existing PHP regression and API tests, plus browser assertions | Preserve normal PHP session/CSRF paths in mock UI and nonbrowser contracts (C3); any synthetic issuer/session boundary is explicit. |
| User requests, heterogeneous search, force-power/options completion | Resource/operation tests exist but some exact browser assertions have no established equivalent | Close C5 deny/ignore state/no-unwanted-change, C6 search result/scope types and C7 exact option/completed-effect gaps in their API/node/component homes before dropping corresponding browser proof. |
| Storage ownership and mutation rejection | Strong resource and physical operation tests; some negative mutation cases not explicitly established | Add bounded cross-owner snapshot create/delete/rollback, dataset mutation and snapshot-export negatives identified in G1, with unchanged-state assertions; add finance role negatives from C4. These strengthen the boundary without launching a general security audit. |
| Transfer/restore/download/export data and failures | Real payload, interruption/retry, descendant/history and cleanup coverage is substantial | Preserve existing physical assertions; make the bounded G3/G4 readback/payload additions in the relevant existing scenarios. G2's NFS client-enforcement expansion is a disclosed pre-existing limit, not a blanket browser-retirement prerequisite; separately assign it only if an affected replacement contract requires that proof. |
| Physical node/console/network outcomes | Real-node tests and API/component tests cover distinct parts | Preserve affected real tests. An API status check is not guest state, shaper config is not measured traffic, and fake completion is not execution. Existing combined-console-negative or other unrelated gaps are disclosed rather than made blanket retirement gates. |
| Expected/pending known failures | Existing scenario contracts include pending cases | Preserve expected-failure semantics and list residuals. No skipped/pending case counts as a proven guarantee; unrelated product repairs are separate scope decisions. |

If implementation finds a genuinely unique old-browser guarantee without a
replacement, add its focused real assertion before retiring that coverage. Do
not expand this into repairing every historical weakness merely to prepare the
overhaul. The accepted reports distinguish mandatory parity gaps from bounded
strengthening and pre-existing debt.

## Selection and lane contract

Use explicit checked-in sets and the existing selector/tag filter. Keep one
authoritative membership definition, not a runtime dependency graph.

1. **Backend inventory:** assign every declared nonbrowser scenario to a backend
   suite tag independent of old `ci` membership. Derive a namespaced exact-case
   tag with a collision check. Existing plain name tags are not always exact:
   `vps-migrate` also denotes a family. Use disjoint namespaces for exact cases,
   operation groups and the bounded core.
2. **Ordinary:** select relevant cheap component/API checks, affected mock UI
   scripts and real-node operation probes/families. Pure UI/test-only changes
   do not automatically run unrelated storage or migration work. Preserve the
   existing API full/core topic inventory and aggregate; this project does not
   silently weaken those independent checks.
3. **Known shared inputs:** replace broad full-on-seed/lock/config behavior with
   an explicit bounded critical profile plus named affected cheap checks. The
   ordinary result declares the exact scope and weekly residual. Shared engine,
   transfer, tree/reference or command-base changes promote their required
   cross-family probes; a rare variant whose implementation changed is not
   automatically deferred merely because it is expensive.
4. **Unknown runtime/test paths:** fail qualification promptly with the unmapped
   path and authoring instructions. Core diagnostics may run, but there is no
   narrow green result or automatic multi-hour full fallback. New tests and
   helpers need an explicit consumer/lane disposition in the same change.
5. **Weekly and manual exhaustive:** include every backend scenario and the
   full migrated mock-browser suite, plus real contract checks. Verify actual
   selected inventory equals the declared inventory; execution completeness
   must also match. Keep full/manual available for explicit risk escalation.
   Weekly residual coverage is not a mandatory exact-head full gate on every
   feature. Its delayed-regression risk is accepted policy and must be visible.

The selector's reviewable output should contain source/base/head and policy
identity, changed paths and reasons, exact required scripts per layer, and named
weekly-only/deferred coverage. Use the existing job summary/artifact mechanism
and a small structured output; do not introduce an independent controller,
database or sprawling metadata system. Final aggregation rejects missing,
duplicate, failed, cancelled or unexpected required execution; a successful
subset cannot masquerade as complete qualification.

Use the [selection blueprint](selection-plan-evidence.md) for the complete
inventory and proposed core/operation sets. Important dependency examples are:

- Migration includes swap and node evacuation callers, data checks and relevant
  failure/descendant variants when affected; the UI migration wizard is in
  `vps-admin-ops`.
- Backup includes restore/rotation/shared-base consumers. Transfer, rollback,
  tree/reference and deletion paths cross storage, VPS, exports and downloads.
- A DNS leaf command can select DNS lifecycle/transfer cases; shared command
  dispatch/auth/signing needs cross-domain probes.
- Test-only files select their exact case; private helpers select consumers;
  common auth helpers select all consuming UI scripts. Preserve unions for
  genuine mixed changes. Renames/deletions account for both old and new paths.

The candidate core is a reviewed set of actual critical guarantees. Finalize
its exact members from the supplied operation/storage tables, measure them and
keep rationale beside membership. Use the slowest selected work to identify
redundant setup, narrower valid qualification or a cheaper faithful assertion
home. Do not drop required checks, fail a passing run or require manual extended
execution solely because it took longer than a prior estimate.

## Safe supersession and baseline

Per-push `event.before..HEAD` is insufficient when prior pushes are cancelled.
Use the newest successful qualifying ordinary ancestor for the branch, with
compatible policy and recorded scope, as the cumulative diff base. It certifies
ordinary qualification only, not weekly exhaustive coverage. Include all changes
since that base; resolve both sides of renames/deletions and mapping changes.
Failed, cancelled, partial or unknown-path runs cannot advance it.

For a new/reset branch, use an independently verified qualifying default-branch
ancestor or a deliberately recorded bootstrap baseline. If neither is available,
fail baseline qualification explicitly; do not use an empty/self diff or guess
that only the latest commit matters. Policy changes require compatible baseline
evidence or an explicit bootstrap; no custom long-lived baseline service.

Only after cumulative selection/receipts are proven may ordinary same-branch
obsolete runs be cancelled automatically. Keep weekly/manual full runs in
separate concurrency groups. A replacement must include the cancelled work's
unvalidated paths. Equal source SHA alone does not prove equivalent event,
selection or input coverage. Reuse GitHub run/artifact metadata with bounded
queries and ordinary workflow concurrency; no new queue coordinator.

## Mock PHP and real-contract interfaces

Use existing packaged PHP-FPM/nginx configuration in **one minimal fixture VM**.
Its `/etc/vpsadmin/config.php` is generated normally; set both internal PHP and
external browser API URLs to the test HTTP fixture. No real API, DB, nodectld or
container node runs in this browser target. This avoids a product-only test
configuration seam and keeps real PHP routing/rendering/assets in the test.

Implement a small scenario-local HTTP fixture using the existing Node/Playwright
toolchain and built-in HTTP support. It supplies only consumed HaveAPI metadata,
synthetic issuer/session prerequisites, response envelopes and declared state
transitions. Both PHP and browser requests are checked for method, path, query,
body, required ordering/cardinality and missing calls. Unknown calls fail; do not
copy the newer React fixture's empty-success fallback. Reset fixture state and
PHP session state per scenario; maintain serial prerequisites where existing
specs depend on earlier actions. Avoid generic CRUD, permissions, token or
orchestration simulation.

Migrate all 19 scripts/20 specs with their role, locale, error, retry, confirmation
and request assertions. Move physical outcome checks to real backend tests;
script names may change only with an explicit old-to-new disposition. Select
whole script/spec units initially; arbitrary example grep must not break serial
workflows. Newer React bootstrap/routes/SDK objects are reference material, not
reusable PHP proof. Do not clone its nine-job browser matrix. Start with a small
bounded execution topology and measure work before adding concurrency.

Separately, add the nonbrowser real PHP↔API contract with temporary isolated API/DB
and the actual packaged PHP client/session helpers. It must test real wire and
authentication behavior omitted by synthetic UI responses. Ruby-owned auth-page
render/JS fixtures use actual templates, not copies authored in the fake API.
Backend declaration changes are not intended; assess the final API diff and only
invoke generated-client synchronization if a declared contract actually changes.

## Implementation packages, ownership and dependencies

All execution owners below are **to be assigned by the lead**, not assignments
to today's evidence owners. Architect owns cross-package contracts. Reuse the
existing team; keep each package's checks, fixes, documentation and review
follow-up with its assigned implementer.

| Package / owner to assign | Deliverables and file boundary | Dependencies / acceptance |
| --- | --- | --- |
| P1 Selection and inventory / one implementer | `tests/ci-selection.yml`, `tools/select_ci_tests.rb`, `tests/ci-selection-test.rb`, `tests/ci-tags.nix`; narrow inventory guard integrated with existing checks | Explicit backend/core/operation/exact identities; ordinary vs weekly sets; unknown failure and cumulative-base output. Consume P3/P4 guarantee sets and P2 browser IDs. No orphaned declared tests, plain-tag collisions or hidden full fallback. |
| P2 Whole mock-browser migration and real protocol / one implementer, with disjoint script subpackages only if lead allocates them | `tests/suite/webui.nix` replacement/minimal fixture definition, `tests/all-tests.nix`, `tests/playwright/webui/{specs,lib,playwright.config.cjs}` and new bounded HTTP fixture; real PHP/API contract and Ruby-render fixtures in their existing test homes | All 19/20 disposition, no real backend/node sidecars in mock target, C1–C3 closed, C5–C7 coordinated with API/node owners. Browser retirement waits for replacement guarantees, not just green mocked responses. |
| P3 Storage/API coverage / one implementer | Focused `api/spec/api/resources/*` negatives; identified `tests/suite/storage/*`, helper/readback assertions and applicable PHP regression specs | Preserve strong physical guarantees, close G1 and bounded G3/G4 payload/readback additions, assess the untagged storage scenario and pending contracts. G2 NFS expansion keeps the explicit residual/conditional disposition above. No unrelated storage redesign or blanket debt repair. Supply exact ordinary/affected/weekly membership to P1. |
| P4 VPS/cluster/node/network and API gaps / one implementer | Identified `tests/suite/{vps,cluster,node,network,dns,...}` and focused API/component specs for C4–C7; preserve console/auth component homes | Close unique retired-browser effects, retain direct consumers and data checks, assess two untagged migration cases. Distinguish DB/API state from physical proof and existing debt. Supply operation promotion sets to P1. |
| P5 Workflow, measurement and rollout / one implementer after P1/P2 contracts settle | `.github/workflows/ci.yml`, narrow existing helper scripts/result handling, safety-timeout/artifact/summary integration; related API-workflow edits only when needed for new spec coverage | Complete required passing coverage stays green regardless of duration; no incomplete green. Preserve completed results/receipts through interruptions; cumulative supersession, weekly exhaustive coverage, observed runtime/work and bounded concurrency. Hang/runaway safety limits are independent of optimization goals. No new CI scheduler or automatic production deployment. |
| P6 Authoring documentation / one implementer or explicit owner within preceding packages | `tests/README.md` authoritative contract; `docs/agent-instructions/{testing,development}.md`, routed `AGENTS.md`, `docs/README.md`; selector/tag header comments owned with P1 | Required deliverable with implementation. Commands, lane names, coverage limits and resource policy match final source. Preserve API topic and data-safety obligations. See the exact [edit inventory](test-authoring-doc-plan.md). |

P1 may establish inventory and mapping interfaces while P2/P3/P4 work on disjoint
files. The lead owns short shared-file/index/commit windows: `tests/all-tests.nix`,
`ci-tags.nix`, workflow and overlapping API/resource/helper changes need explicit
owners. P2 owns the replacement browser harness, P1 owns selection data, P5 owns
workflow wiring, P6 reconciles prose after interfaces settle. Do not have several
packages independently rewrite `tests/README.md` or the selector.

Relevant contracts are sufficiently settled for this plan. Implementation
release still requires user authorization, named execution owners, refreshed
base/source identity and exact affected-spec ownership. Unknown current test
outcomes and runtime cost are verification obligations; they do not justify
another broad investigation before accepting the plan.

## Verification, duration and acceptance

Quick checks precede long work: repository hooks and syntax/lint; selector table
cases; exact inventories and no missing/duplicate case IDs; shared/private helper
consumers, multi-file union, old/new rename paths, unknown failure, baseline and
supersession fixtures; fixture HTTP unknown/missing/request-shape failures; real
API/PHP component contracts and rendered Ruby auth fixtures. Use established
repository shells/checks, not a new test framework. Preserve meaningful errors
and first failures; missing evidence or pending status is not a success.

After intended source/docs changes are committed and quick checks pass, run
independent final review under mandatory-change-review, including whole history,
migration conclusion, coverage disposition, docs placement and selection policy.
Then run focused integration against changed real interfaces and a complete
migrated mock-browser run. The first exhaustive backend/weekly qualification
must evaluate all 122 scenarios, including the three formerly outside `ci`, and
record unexpected failures and existing pending dispositions. Do not fix
unrelated product behavior silently to manufacture a green inventory.

Measure one bounded representative ordinary set for each material path class:
UI-only/private helper; API-only; DNS leaf; migration; storage/backup; known shared
seed/lock/config. Reuse valid unchanged evidence with exact inputs; no repeated
full campaigns per small fix. Retain selection counts, actual completed IDs,
phase time, assigned-job sum, peak admitted VM resources and real operation
count where available. Source-based predictions are not timing measurements.

**Runtime and result contract:** optimize for the shortest faithful run, with
no numeric duration gate for ordinary or weekly qualification. A run that
completes all required checks successfully stays green even if it exceeds a
previous estimate. Actual assertion failures and missing required coverage
remain failures; runtime alone is neither failure nor reason to escalate to a
manual/full run.

Retain generous, separate hang/runaway safety limits where needed. Choose their
values from operation limits and execution evidence, not from a performance
target. Genuine cancellation or a safety timeout may leave required work
incomplete, but must not discard already completed logs, per-case results or
source/input/check receipts. Preserve and reuse passing evidence within its
proven compatible scope; do not rerun unchanged passing checks solely because
time elapsed or another stage was interrupted. Incomplete aggregate coverage
must remain visible without relabelling completed passing cases as failures.

Measure queue delay, preparation, execution and creation-to-final-result time
separately. Assigned-job sums and actual selected work measure runner cost;
more parallelism alone does not establish a reduction. Use these observations
to improve qualification, fixtures and resource use, not impose an arbitrary
cutoff. No numeric runner-hour budget or pending weekly deadline policy remains.

Keep weekly single-flight with bounded runner ownership rather than flooding
the fleet with a large matrix. Weekly failures are visible and triaged, and
affected ordinary selection is corrected if it missed a relevant regression.
There is no automatic full-exact-candidate requirement for every feature.

Acceptance requires: complete old-to-new browser assertion disposition;
mandatory real-contract gaps closed; all backend scenarios accounted for;
ordinary scopes and weekly residuals explicit; no production-side mock hooks;
unknown/incomplete cannot go green; documented authoring rules and verification;
and measured duration/workload results showing where the overhaul removes work
and where further optimization remains. Duration is evidence, not an acceptance
cutoff or permission to truncate verification.

## Authoring contract and recovery

Every new/moved test or helper must identify its actual guarantee, cheapest
faithful layer, exact scenario/script identity, operation consumers and ordinary
promotion/weekly membership in the same change. New private helpers must not
accidentally fan out to all scripts; shared helper dependencies must remain
complete. UI mocks must preserve real PHP and declare simulated boundaries;
authorization and physical effects keep appropriate real tests. Prefer cheap
fixtures for pure planning/normalization, preserve data-survival assertions for
transfer/restore operations, and avoid recreating costly history unnecessarily.

Before merge, check inventory/selector changes and measure the new test's actual
runtime/resource impact in the relevant lane. Record command/input/result and
limits; no invented per-test budget or cost database. Review unnecessary work
and fixture fanout when tests grow, without weakening needed assertions,
weekly inventory or completeness requirements. Preserve completed evidence
through genuine interruptions. Documentation is part of package completion,
not later maintenance.

Roll out the final selector/workflow/browser conversion together only after
coverage acceptance. Revert selector, lane definitions and browser target wiring
together to the prior configuration if qualification loses coverage or fixture
behavior is wrong; retain useful real regression additions. Existing source
history preserves the old browser path for recovery without keeping it on every
push. There is no production schema, protocol, client or deployment migration
intended. Test-only fixture state is disposable; no production credentials or
data enter fixtures. Session servers, if later authorized for implementation,
use normal registered service ownership. Integration and deployment need their
separate explicit approval; this document authorizes neither.

## Implementation release addendum

Verified base: `8df386afd5c32d8c03589fa4bd60f77509780a90`; branch
`2026-11-29-ci-test-performance`, worktree
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-ci-test-performance/vpsadmin`.
The architect verified a clean worktree at release start. Later disjoint edits
belong to their assigned owners; do not reset or absorb them.

Actual owners: implementer1 selection/inventory; implementer2 mock/browser and
real wire; implementer0 storage/API gaps; implementer3 other operation/API gaps;
implementer4 workflow/documentation; architect0 these design records only.
The lead allocates further work, accepts results and grants exclusive Git/index
windows. Independent backend gap packages are already released and do not wait
for browser bootstrap or result-parser implementation.

### P1/P5: inventory, selection and receipt

Settled interface, owned jointly at its boundary by implementer1/implementer4:

- `tests/ci-inventory.json` is schema 1 and the one explicit membership source
  consumed by Ruby and Nix. Cases use exact runner script IDs with `test_name`,
  `layer` (`backend`, `mock`, `wire`), operation groups and core membership.
  Preserve `webui#<existing-script-name>` for all 19 browser scripts. Add the
  separate `webui-protocol` real API/PHP parent as `wire`; it is additional to
  the previously counted 122 backend scenarios.
- Generate disjoint `ci-case-*`, `ci-op-*`, core and suite tags. Proposed exact
  tag encoding replaces `/` with `.` and `#` with `..`, rejecting literal dots
  in source identities and any collision. Do not change runner filter syntax.
- Selector CLI keeps changed-file input and exposes mode `auto|full|weekly`,
  base/head, JSON output and GitHub output. JSON schema 1 includes `mode`
  (`selected|skip|error|full`), `filter`, `reason`, `tags`, `changed_paths`,
  `required_ids`, `deferred_ids`, `weekly_ids`, `matched_rules`, `unknown_paths`,
  `base`, `head`, `policy_version`, `policy_digest`. Source inventory and policy
  inspection commands stay small (`--check-inventory`, `--inventory-json`,
  `--policy-digest`). Unknown paths return nonzero, never zero-match full fallback.
- `selection.json` is the exact pre-execution request; `qualification.json`
  records schema/repository/head/base/policy identity, required IDs, completed
  result statuses, actual source/input identity and aggregate outcome. The
  workflow retains original per-case results/logs even when qualification fails.
  A successful receipt requires required-result completeness, valid expected
  statuses and the real command exit status. Expected pending behavior remains
  explicit and never becomes proof of its unmet assertion.
- `policy_digest` is provenance of the selector/inventory/rules/tag bytes;
  `policy_version` is the semantic baseline epoch. It must change when old
  qualifying receipts cannot safely anchor current verification. Ordinary
  mapping or new-test edits do not require matching digests or automatic full
  bootstrap, but **current policy** must union changed test/helper/config
  obligations, including newly required checks. Add fixtures for widened
  mappings/new tests, incompatible old epochs and changed-policy receipts.
- Choose the newest compatible successful ancestor receipt by bounded GitHub
  run/artifact reads; validate source, head, selection and result provenance.
  No guessed legacy success or empty/self diff. One explicit successful manual
  exhaustive run after final review establishes the first baseline. Compatible
  full receipts can anchor ordinary qualification. Routine feature changes do
  not create a new mandatory full-run gate.
- Keep ordinary `cancel-in-progress: false` until cumulative-baseline selection
  and receipt tests plus verification are accepted. Weekly/manual concurrency
  stays separate. No elapsed-time passing gate or result discard is introduced.

Exact structured result capture remains implementer4's bounded implementation
diagnosis. Prefer an existing public runner extension callback. If the pinned
runner lacks one, a repo-local run-scoped preload adapter may observe existing
structured result objects only after its method/input/attempt boundary is
documented and tested: no runner control-flow changes, result mutation, private
implementation copying or generic adapter framework. Preserve completed script
partials atomically and distinguish attempts from final parent aggregation.
Do not parse human logs as authoritative successful-result accounting. This
detail does not block P1's inventory/selection work or other packages.

Additional P1/P5 obligation discovered during implementation: `component_checks`
names required API/PHP/component/quick checks as well as runner IDs. An
integration-only receipt cannot certify the whole ordinary baseline. Existing
independent workflows use event-local push filters, so a later UI-only push may
not rerun a failed API check inherited from an earlier push. The lead accepted
the following bounded orchestration correction within P5's existing package:

1. A hosted selection job emits the one cumulative selection and exact required
   component keys. Conditional reusable workflow calls run only required suites;
   the integration job executes required backend/mock/wire IDs. A hosted final
   job uses GitHub `needs` outcomes and retained integration accounting to issue
   the qualifying receipt. No API polling/dispatch controller, self-hosted
   result wait or all-components-on-every-push policy.
2. Implementer4 additionally owns these **eight exact workflow files**:
   `.github/workflows/api-specs.yml`, `api-migration-specs.yml`,
   `webui-phpunit.yml`, `client-specs.yml`, `libnodectld-specs.yml`,
   `console-router-specs.yml`, `download-mounter-specs.yml`, `rubocop.yml`
   (all relative to `.github/workflows/`). Add conventional `workflow_call`
   inputs where needed, preserve PR/manual/schedule entrypoints and remove
   duplicate push ownership after CI becomes the caller. Disable conflicting
   callee cancellation until cumulative behavior is verified. Check official
   current action refs before editing `uses`; do not broaden to unrelated upgrades.
3. Exact reusable check keys are `api-specs`, `api-migration-specs`,
   `webui-phpunit`, `client-specs`, `libnodectld-specs`,
   `console-router-specs`, `download-mounter-specs`, and `lint` (RuboCop).
   Explicit local check keys `selector`, `inventory`, `workflow` and
   `mock-component` must have real commands/results. Eliminate generic
   `component-specs` and the phantom `packages` pass. Selected service/wire
   derivation receipts describe only their actual packaging/build scope.
4. Implementer1 owns a finite additive `check_paths` map applied **after** path
   qualification; a broad component prefix must not make an unknown path known.
   Preserve relevant original dependency triggers: Ruby version, flake inputs,
   API schema/DB setup and workflow files themselves, not just component source
   directories. Widened mappings/new tests use current policy obligations.
5. Keep the API's 26 full/core topic jobs and internal coverage aggregate
   semantics unchanged. Preserve the external exact check name
   `API specs - topic coverage` with a caller compatibility alias requiring the
   actual reusable API aggregate's success. If API is required, a skipped,
   cancelled, failed or missing callee cannot satisfy it. If API is not selected,
   skip the alias and do not pretend it ran.
6. Migration calls receive the cumulative base/head and explicit all/affected
   mode. Do not use `event.before` or a zero-length event diff to certify inherited
   migrations. Full/weekly requests cover all declared migration specs; known
   shared dependency/fixture changes requesting migration checks must select
   an actual justified scope rather than a green empty selection.
7. The final `qualification.json` names required component checks and their
   exact head, policy/input context and outcomes alongside runner IDs. Only
   that complete successful receipt advances the shared baseline; the earlier
   integration result is explicitly partial and cannot masquerade as it.
   Preserve all completed evidence if another component fails or is cancelled.

Required quick fixtures include inherited API/component changes after an earlier
failed/cancelled push, skipped/failed/cancelled required callees, no component
request on unrelated changes, old dependency-trigger preservation, stable API
aggregate naming, and full/affected migration input selection. This is one
ordinary workflow graph, not a new cross-workflow coordination framework.

Review clarification at `763c83e`: for test-helper-only changes, P1 replaces
core-only or operation-family guesses with the complete finite consumer cases
established by its source diagnosis. Remove unrelated core additions for those
paths; retain inventory/component obligations and matching-rule unions for
mixed changes. A widely consumed helper legitimately selects all its consumers
(P1 reports 108 for the remote helper); runtime goals do not permit substituting
a smaller core. This correction belongs in `tests/ci-selection.yml` and existing
selector regressions, without inventory or engine changes.

P1's diagnosed task leaves map explicitly: `authentication.rb` and
`user_session.rb` to `auth-session-housekeeping`; `dns.rb` to both
`reverse-record-check` and `secondary-transfer-errors`; `prometheus.rb` to
`prometheus-export`. Replace the generic `tasks/**` qualification catchall with
explicit already-classified leaf/shared-harness paths. The accepted bounded-core
policy applies to declared shared inputs, not an unclassified task leaf;
remaining unknown paths fail actionably until mapped. Focused regressions prove
complete helper consumer sets, these task mappings, mixed-change unions,
unknown helper/task rejection and unchanged declared shared-input behavior.
P1 owns the concrete cases/evidence; lead owns review-fix release and acceptance.

### P2: strict fixture and real wire contract

Settled first implementation seam, implementer2 owns shared files:

- One minimal VM, packaged PHP-FPM/nginx and built-in Node HTTP fixture bound
  to loopback port 18990. Internal/external API and synthetic auth/console
  origins route locally; no real API/DB/nodes in the mock target.
- Test control endpoints are `POST /__fixture/begin` with a registered scenario
  name, `GET /__fixture/state`, `POST /__fixture/verify` and
  `POST /__fixture/reset`. Require a per-run token from a mode-0600 local file
  available only to the fixture controller. Never inject that token into PHP,
  browser configuration, ordinary API responses or logs. One active scenario
  and one Playwright worker initially; no cross-scenario shared state.
- Domain modules export a scenario factory with origin/seed inputs and explicit
  fixture data, state and route expectations: route ID, method/path, query/body/
  header matchers, minimum/maximum counts, ordering constraints and response.
  Keep only finite scenario-specific state transitions; no fake backend engine.
  Bounded polling/background routes are explicit. The fixture journal records
  unexpected, missing, ordering and cardinality failures even if PHP catches
  the resulting HTTP error. Verification captures evidence before reset.
- Scope fixture and PHP cookie/session reset together: per independent case,
  or one explicitly serial journey. Do not reset in every `beforeEach` when the
  existing serial journey depends on earlier state. Use normal PHP sessions,
  CSRF and callback paths with finite synthetic issuer responses; no React
  `window.vpsAdmin` substitute.
- Consumed role metadata is derived/captured from the actual isolated API test
  fixtures, with API/client source provenance and sanitized synthetic values.
  Validate consumed metadata/request contracts against the real API; do not
  hand-maintain a full description or copy production data. Exact parser and
  bootstrap mechanics remain owner implementation work, not another audit.
- `webui-protocol` is a separate services-only real API/DB runner parent using
  actual packaged PHP via nonbrowser HTTP. It closes the metadata/OAuth/token/
  context/read/write/error/receipt join. Actual Ruby auth template/JS fixtures
  close the external auth-page assertions. Neither is a second real-browser
  cluster suite.

The isolated `webui-protocol` fixture may set PHP-FPM's `session.save_path` to
`/var/lib/webui-protocol-sessions`, created by tmpfiles with mode 0700 and owner
`vpsadmin-webui`. Its CLI component explicitly uses that same path and the
session ID obtained through the actual HTTP callback. This preserves normal
PHP session storage while avoiding FPM's private `/tmp`; keep `PrivateTmp`
enabled and leave production modules/configuration unchanged. Enable
`issue_refresh_token` only for the isolated test OAuth client. This permits
real token refresh/rotation/replay/revocation checks on callback-issued tokens;
it is not a fabricated login or evidence that the production HTTP refresh
trigger ran. Runtime proof follows the committed-source/quick-check/final-review
gate below.

Review diagnosis at `763c83e` identifies a captured-auth-page freshness gap.
The bounded P2 correction uses existing `mock-auth.test.cjs` to validate the
recorded product-source and captured-view hashes. The mock VM supplies current
authentication/locale source files through a static Nix link farm, with an
explicit product root and no API/DB service. Missing inputs/provenance or hash
mismatches fail; captured copies cannot replace current product inputs.
Historical capture-helper paths remain provenance rather than current-file
requirements. Full EN/CS locale hashes intentionally overinvalidate some
unrelated locale edits. Keep the existing immutable captures and check ID;
P1 maps all recorded product inputs and renderer/view/provenance changes to
`mock-component`. This establishes freshness only for the recorded dependency
set and HTML integrity, with real auth/protocol guarantees still separate.
Lead controls implementation release from the current diagnosis-only freeze.

The first milestone is the shared harness, metadata seam and one actual PHP
anonymous/login/read/error scenario. That milestone releases independent ports;
it does not complete the whole 19-script migration. Before releasing a domain,
its scenario fixture API and auth/session assumptions must be stable enough
that unrelated domains cannot invalidate the work.

Source-authoring release checkpoint: P2 reports the lead-accepted isolated API
capture passed, all 12 metadata/configuration hashes matched provenance at base
`8df386afd5c32d8c03589fa4bd60f77509780a90` with HaveAPI 0.32.2, and the actual
packaged PHP parser accepted all six role/locale descriptions without network.
Strict fixture unit checks also passed. This is sufficient to release disjoint
domain fixture/request-contract authoring through the lead; it is not a passing
PHP login, browser journey or VM integration result. Shared synthetic issuer and
normal PHP session bootstrap remain P2-owned and unfinished at this checkpoint.
Do not hold independent domain source work for every auth case.

The concrete port API is `mockJourney(test, 'domain')` from
`lib/mock-journey.cjs`, paired with `lib/mock/scenarios/<domain>.cjs`: begin and
populate the retained `readFixtures()` object once for an explicitly serial
file, then verify and reset after it. Original test names/assertions and fresh
browser cookie contexts remain. Independent cases may use `lib/mock-test.cjs`
and `scenario(name)`. A scenario factory returns `{fixtures, routes, state}`;
`metadata({role, language, actions})` projects actual captured declarations.
P2 alone owns shared adapters, registration index, metadata/control/server and
auth primitives. Domain owners edit only their allocated spec/scenario files.

Lead-accepted metadata disposition: track deterministic projections of the
final consumed-action union, small UI configuration fixtures and derived
provenance. Preserve the original 25 MiB synthetic API-test capture and its
provenance byte-for-byte only in verified Git-ignored, untracked evidence in
this session. Do not commit or gzip the full snapshots. Each domain declares
its action closure; the union retains the actual PHP client's required nested
resources, types, associations, metadata and actions. This remains a bounded
fixture derivation within P2, without a generic export/capture framework.

After all ports settle, derive the final union and record the consumed set,
derivation command, raw/derived hashes and API/PHP client source identities.
Freshly verify the derived hashes and run the actual packaged PHP parser on
every projected role/locale profile. The raw-capture parser result above does
not prove the final projection. P2 owns this implementation and evidence;
domain source work remains released while it proceeds.

### Browser domain partitions and sequencing

Proposed disjoint execution boundaries below are **not new assignments**.
The lead assigns them only after each candidate owner reports its current
package for acceptance and confirms capacity. Implementer2 retains fixture
server/control code, shared helpers, minimal VM, metadata/protocol harness and
global Playwright configuration; other owners request shared changes directly.

| Domain port | Exclusive scenario/spec boundary | Dependencies / acceptance |
| --- | --- | --- |
| Storage (1 spec) | `storage-backup-export.spec.cjs`; corresponding `storage-backup-export` scenario module | Storage guarantee disposition and stable fixture API. Preserve UI defaults/errors/confirmation and every retained assertion; backend checks remain real. |
| VPS/network (8 specs / 7 scripts) | `userns`, `vps-lifecycle`, `vps-user-core`, `vps-user-ops`, `vps-admin-core`, `vps-admin-ops`, `networking`, `dns` spec files; scenario modules use the first six names plus `networking-dns` | Operation gap disposition; preserve exact payload/options and browser outcomes with real replacements for unique completed effects. Keep networking/DNS's existing two-spec script grouping. |
| Accounts/search (3 specs) | `users-self-service`, `users-admin`, `jumpto` spec files and same-name scenario modules | Real API gap owners agree C4/C5/C6 resource-spec ownership; preserve roles, denied/error paths and serial journeys. |
| Support/admin/read views (7 specs) | `incident-escalation`, `support-pages`, `security-advisories`, `misc-pages`, `admin-cluster`, `navigation-readonly`, `transactions` spec files and same-name scenario modules | Preserve finite read/write/error states, localization and serial state transitions. No fake incident/transaction engine or helper rewrites. |
| Auth/common (1 spec) | `auth.spec.cjs`, `auth` scenario module and actual Ruby auth renderer/JS fixtures; shared session/control remains implementer2-only | Implementer2 retains ownership until an explicit disjoint handoff; real protocol and PHP CSRF/session requirements remain release gates. |

Spec basenames above are under `tests/playwright/webui/specs/` with the
`.spec.cjs` suffix. Scenario modules use matching script names beneath the
single fixture-scenario directory owned by implementer2; confirm that directory
at domain allocation rather than creating competing trees. This partitions all
20 spec files/19 scripts exactly once. Use the detailed assertion crosswalk in
[webui-coverage.md](webui-coverage.md) at allocation. Split only at existing
spec/scenario boundaries. No team changes,
implicit future backlog, broad duplicate audit or independent helper rewrite.

### Post-review execution without duplicate campaigns

The focused-interface, complete mock/wire and first exhaustive-backend
requirements are coverage obligations, not mandatory separate local runs.
After the final native inventory check, complete commits/quick checks and
independent final review, prefer one explicit manual full CI run of the
published reviewed feature head, using P5's existing entry point:

```sh
gh workflow run ci.yml --repo vpsfreecz/vpsadmin --ref 2026-11-29-ci-test-performance -f mode=full -f stop_on_failure=false
```

The full selection must account for all 122 backend cases (including the five
changed operation parents), all 19 mock scripts and the wire case, together
with all 12 exact component obligations. Confirm against its actual selection and
results; counts alone do not prove coverage. One successful complete run may
satisfy both delivery verification and the initial qualifying baseline. The
prepared local commands in owner receipts are diagnostic alternatives, not a
prerequisite campaign before this run. A reviewer finding or concrete unresolved
interface failure can justify a focused check; absent that reason, do not run
local full verification and then repeat it in CI.

Retain the exact run/attempt/head, selection, input/derivation receipts, per-case
results and final qualification. Use existing run timings and selection previews
for evidence; ordinary end-to-end timings remain unmeasured until observed on
those actual scopes. Do not launch a separate measurement campaign or impose a
clock gate. Failures require diagnosis and the smallest affected recheck;
preserve compatible passing evidence. Diagnostic reuse does not itself combine
separate attempts or heads into a successful qualification: the existing result
accounting must establish complete required coverage before a baseline advances.

At `8f72dc5`, attempt-derived downloads prevent failed-job-only retries from
finding retained successful selection/native artifacts. The bounded correction
below supersedes the earlier all-jobs-rerun fallback as the normal recovery
plan. It must be implemented and checked before final review. Native per-case
resume and cross-run/head reuse remain outside this correction.

### Same-run successful prerequisite reuse

Owner: implementer4, within P5. Exact source boundary: `.github/workflows/ci.yml`,
`.github/workflows/api-specs.yml`, `tools/ci_qualification.rb`,
`tests/ci-qualification-test.rb` and the retry contract in `tests/README.md`.
Use the existing helper, job graph and check IDs; no coordinator, polling,
prior-attempt search or new state store. Lead retains release/commit windows.

P5 verified the [official GitHub rerun contract](https://docs.github.com/en/actions/how-tos/manage-workflow-runs/re-run-workflows-and-jobs):
failed/specific-job retries rerun dependants, excluded jobs retain their outputs,
and the run keeps its original SHA/ref. Therefore downstream jobs can address
the exact successful producer artifact instead of guessing the current attempt.

1. Selection and integration expose their upload's artifact ID/name and producer
   attempt as job outputs. Keep attempt-suffixed, immutable artifacts. Selection
   adds a small context receipt binding repository/run, event/ref, source
   head/tree/flake-lock hash, policy version/digest, selection and inventory
   digests. Native evidence retains its existing source/input/result receipt.
2. Download by the explicit producer output, scoped to this repository/run.
   Keep selection and native artifacts in separate directories so one cannot
   overwrite the other's selection or inventory before comparison. Require the
   corresponding effective `needs` success, valid nonempty artifact reference,
   matching producer kind/run/name/context and origin attempt in
   `1..current_attempt`. The retained graph outputs and success are the producer
   authority; no additional job-history API query is needed. Missing/expired
   artifacts or failed/cancelled/skipped required producers remain incomplete;
   never search for an older success to override them.
3. Validate source against the clean current checkout and policy/inventory
   against that source. Validate artifact/context digests, full parsed selection
   equality (including base, mode/filter, required/deferred/weekly IDs, changed
   paths and component obligations), and agreement with effective selector
   outputs. Re-run existing complete native record/input-byte accounting; do
   not trust `native_complete` alone. Different source, inputs, scope, run or
   malformed provenance fails closed.
4. Issue a final receipt for the current aggregate attempt, with explicit
   selection/native producer artifact IDs and original attempts preserved.
   Do not silently relabel the old native receipt as a current execution.
   Required component `needs` outcomes and the stable API aggregate must still
   succeed. Baseline validation continues to require the current successful
   run/attempt and complete coverage. A zero-native selection requires only
   its valid selection/local-check proof and required components.
5. The API's four manifest/result upload steps also need attempt suffixes:
   their current immutable attemptless names collide on failed-topic retries.
   Keep payload filenames and every attempt's evidence; do not overwrite.
   The existing aggregate validates every manifest variant, then groups by the
   same 26 logical full/core topic identities. Accept cross-attempt variants
   only when contents agree; reject unknown/future attempts, extra/missing
   topics, duplicates within an attempt, conflicting contents and all existing
   malformed/overlapping/untracked manifest cases. Preserve both matrix-success
   requirements, exact-once topic coverage and the stable check name. Manifests
   from a failed job cannot substitute for its successful current effective
   job outcome. This is manifest handling, not test-case result stitching.

Focused checks use the existing qualification tests and actual API aggregate
logic with fixtures: attempt-1 select/native success retained when a component
passes on attempt 2; retained selection with rerun native success; aggregate-only
retry; zero-native scope; missing producer output/artifact, wrong repository/run/
head/tree/lock/policy/inventory/full selection, future or mismatched origin,
and failed/cancelled/skipped producers despite old artifacts. Verify final
current-attempt baseline acceptance and preserved native origins. API fixtures
cover identical variants, a failed topic later succeeding, conflicting variants,
duplicate/extra/missing variants and matrix failure with complete manifests.
Run normal Ruby style/syntax and actionlint checks, commit under the lead's
window, then include the correction in final independent review. No exhaustive
run is required to author this correction; real CI retry behavior remains a
verification limit until exercised by the existing campaign/recovery path.

### Feature-branch registration and verification gate

Browser-retirement acceptance above is a delivery gate, not a requirement to
prove VM runtime parity before committing its replacement. Final source wiring
must exist for the inventory guard, documentation and independent review:

1. Finish the replacement source and disposition of every old assertion across
   all 19 scripts/20 specs, including its required real-contract home. Complete
   the applicable quick fixture/parser/component checks. Preserve the full
   old-to-new source inventory and mark runtime proof still pending.
2. P2 may then replace the public browser registration and remove the old
   cluster target on this feature branch. P1 completes whole-source inventory
   equality against that final registration; P5 completes documentation parity.
   These checks follow the wiring change rather than blocking it. Under the
   lead's commit windows, commit all intended source, fixtures and docs and
   pass the complete quick-check batch.
3. Run mandatory independent final review, then the required long mock-VM,
   real-wire and backend checks. Runtime parity and coverage acceptance remain
   prerequisites for delivery/integration; a committed target or green source
   inventory is not runtime evidence. Failures return to their owners for fixes
   and applicable re-verification under the existing review procedure.

This sequence changes no default branch and grants no merge approval. The old
target remains recoverable from history; retain the coordinated wiring rollback
described above. No temporary duplicate target or new guard framework is needed
to resolve this dependency.

### Checks, expected cost and reporting

Quick deterministic checks cover selector fixtures/inventory encoding, result
receipt accounting/attempts/partials, strict fixture unknown/missing/order
behavior, syntax and repository hooks. Owners supply exact commands and measured
or explicitly uncertain duration; no invented speed budgets. Known quick checks
may run inline. For >1-minute or uncertain checks, follow dev-session-monitor
and request lead registration when required; the watcher observes, owners
diagnose. Completed compatible passes remain usable after an interruption.

No long integration run starts before all intended changes are committed, quick
checks pass and mandatory independent final review completes. The first
mock-VM/protocol and complete backend verification follows that gate. Package
delivery reports exact files, base/head, checks/results/gaps, deviations and
history/no-migrations evidence; owners retain follow-up fixes. Missing checks
remain explicit. No test generation, source edit, commit or operational action
is performed by this architectural release record itself.
