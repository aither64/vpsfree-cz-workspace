# Test authoring and CI documentation implementation plan

Owner: implementer4, 2026-11-29. This is the assigned investigation/planning
deliverable; no project source changes or checks were executed. Architect0 owns
the whole implementation plan and lead owns acceptance. Documentation changes
below are part of that implementation, with the relevant code package, rather
than a later cleanup task.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-ci-test-performance/>

## Authority and evidence

The current user-supported policy is the fastest faithful verification of needed
changes, weekly full regression, and mock-backed PHP browser success and failure
flows with actual backend guarantees tested below the browser. Earlier hour
estimates are historical context, not a minimum, deadline or pass/fail gate.
This file proposes the authoring/maintenance contract needed to implement that
policy. It does not describe it as current behavior or authorize implementation.

Fresh GitHub `commits/master` read returned vpsAdmin
`8df386afd5c32d8c03589fa4bd60f77509780a90`. All repository paths/line references
below refer to that immutable revision, read from `repos/vpsadmin.git`.
The unchanged flake input pins vpsAdminOS to
`e9d55bada43c888ae91139d549d156a0831817de`; no upstream runner change is assumed
by this documentation package. Required workspace and vpsAdmin instructions,
development/testing guides, and documentation/handoff skills were read.
Live same-session roster verified the assigned addresses and workspace-write
access. Technical clarification came directly from implementer1 (inventory and
selection), implementer2 (browser boundary), and architect0 (whole-plan owner).
Their detailed evidence belongs in their reports, not another audit here.

Current source intentionally differs from the proposed policy:

- `tests/README.md:88–114`, `docs/agent-instructions/testing.md:32–41`, and
  `tests/ci-selection.yml:1–11,32–59` require conservative full-suite fallback
  for unknown/shared runtime inputs. The workflow also converts zero selected
  tests to full (`.github/workflows/ci.yml:118–137`).
- `tests/README.md:10–15,51–71,149–153` and
  `docs/agent-instructions/development.md:20` present the current cluster-backed
  browser runner as the browser entry point.
- `tests/ci-tags.nix:5–6` and `tests/README.md:109–114` require file-local `ci`
  and centrally derived domain tags; current name tags are not always exact
  identities: `ci-tags.nix:123,130–134` makes `vps-migrate` a case name and a
  family tag.
- `tools/select_ci_tests.rb:41–74,107–117` unions every matching rule. A narrow
  rule cannot override a broad matching rule. Existing selector tests freeze
  the full/shared behavior (`tests/ci-selection-test.rb:50–62,90–108`).

## Smallest authoritative edit map

| Reader / owner | Authoritative path | Required implementation edit |
| --- | --- | --- |
| Test authors and CI maintainers; browser/selector package owners reconcile together | `tests/README.md` | Keep this as the single authoring and qualification contract. Revise Running tests, Webui Playwright coverage, CI test selection, and Test layout. Add concise layer choice, required lane/identity/consumer mapping, strict fixtures, real-backend boundaries, measured cost evidence, ordinary failure semantics, and exhaustive weekly accounting described below. Preserve the database-isolation explanation and cluster setup instructions for actual node tests. |
| Agents planning or changing tests/selection; selector package owner | `docs/agent-instructions/testing.md:7–43` | Require reading the README contract; replace unknown-full and cluster-only browser instructions with short current-policy statements and links. Retain payload-preservation requirements, packaged HaveAPI documentation check, and the complete API topic contract below this section. Do not copy the full authoring contract here. |
| Agents before test/CI work; same owner as routed-guide edit | `AGENTS.md:19,23–28` | Extend the existing test route to require the README authoring/selection contract when adding or moving tests, fixtures/helpers, or lanes. Existing route already covers test/CI planning; keep the change a pointer, not a second policy. Preserve exact-once API topics, data preservation and normal repository rules. |
| Developers looking up commands; browser package owner | `docs/agent-instructions/development.md:20` | Replace the single `test webui` command with the implemented mock-browser command and a link to the README for real API/node/extended runs. Use actual final commands; do not invent an interface in the plan. |
| Developers entering through project docs; documentation edit owner | `docs/README.md` Topics | Add one link to `../tests/README.md` for test authoring, qualification and CI. Root `README.md` already links to this index; no second root policy is needed. |
| Maintainers editing selection metadata; selector package owner in the source change | `tests/ci-selection.yml:1–11`, `tests/ci-tags.nix:1–10` | Reconcile comments with actual ordinary/weekly modes and central lane/case tags. Keep the existing README link. `tools/select_ci_tests.rb:3–8` already links to the right contract and only needs changing if the final interface makes that comment inaccurate. |

No new documentation framework, cost database, standalone metadata audit, or
separate mock-authoring manual is needed. Put finite fixture-authoring details
in a subsection of the existing README, next to the browser commands.

Checked related product documentation: `docs/webui-backup-cleanup.md:41–46`
already separates browser visibility/confirmation/rendering from storage
data-preservation assertions. Preserve that explanation; update its test-name
reference only if implementation changes that identity. The storage fixture
README describes topology capture/replay and sanitization, not selection policy. API topic
guidance remains authoritative in `docs/agent-instructions/testing.md:48–175`
and is not replaced by the integration-lane contract.

## Proposed test authoring contract

Choose the cheapest existing layer that can prove the claimed guarantee:

| Claimed guarantee | Test home / required boundary |
| --- | --- |
| Pure helper logic, validation/rendering helpers, source guardrails | Existing Ruby specs or `webui/tests/` PHPUnit. Do not boot nodes or a browser to test an isolated helper. Source guards alone do not prove runtime enforcement. |
| PHP page/form/navigation, submitted options, roles as presented, session/CSRF handling, localized output, JavaScript, accepted/rejected API feedback | Playwright against the real packaged PHP application with finite HTTP fixtures. Keep real PHP rendering and normal PHP session/CSRF behavior. A fixture demonstrates client behavior; it does not establish server authorization or persistence. |
| API permissions, tenant/object scope, validation, locking, persisted transitions, transaction construction | Existing real API/database resource/component specs or a services-only API test where packaging/wire behavior matters. Cover relevant full/core plugin modes and existing topic membership. Mock responses cannot establish these guarantees. |
| PHP HaveAPI metadata/authentication interoperability | A bounded nonbrowser packaged PHP client against the real packaged API: metadata decoding, OAuth exchange/revoke and user/context behavior. Keep actual API auth/recovery rendering or real render/component tests for Ruby-rendered pages; copied fixture HTML is not renderer coverage. |
| Actual host/node effect, data transfer/preservation, osctl interaction, network/DNS response, cleanup or recovery after partial failure | Existing real API/node integration scenario with the necessary topology and payload assertions. Assert resulting state/data, not only API acceptance or a transaction becoming done. |

For every new, renamed or moved executable integration case/browser script:

1. Register it in the existing discovery definition and assign its lane and
   unique selectable identity in the same change. Keep one central declaration
   in the existing metadata machinery, not parallel copies in a new registry.
   Selector owner proposes namespaced case/operation/core tags in
   `tests/ci-tags.nix`; final names must match implementation and be documented.
   A family tag must not masquerade as an exact case identity.
2. State the guarantee and actual production/test-helper consumers in the test
   description or nearby existing documentation. Map their changed paths to the
   required case/operation identities in `tests/ci-selection.yml`. A subject
   label such as “VPS” does not establish an affected consumer relationship.
3. Test-owned edits select their actual script/case and helper consumers.
   Application runtime edits select the guarantees they can affect. Private
   helper edits fan out to their actual consumers; shared helper/config edits
   fan out to all consumers, including separate API/node coverage where needed.
   Narrowing requires removing overlapping broad rules because matching tags
   union. Keep the consumer mapping with existing rules/tests; no dependency
   engine or second graph is necessary.
4. Assign ordinary/core, affected-operation, or extended/weekly eligibility
   explicitly under the final selector design. Ordinary eligibility needs a
   representative guarantee and cost evidence on the intended runner class.
   Exhaustive variants, repeated/soak cases and larger topologies may be extended
   where a named ordinary case preserves the core guarantee. Do not move a
   unique authorization, failure/recovery or data-safety guarantee out of
   qualification merely because it is slow. Show any deliberate weekly residual
   in selection output rather than claiming it ran in ordinary qualification.
5. Reuse the smallest fixture/topology that proves the assertion. A page-form
   test should not create/start real VPSes merely to obtain table rows or task
   states. Real transfer/migrate/reinstall/replace/backup/restore tests retain
   known payload/checksum assertions before and after the operation. Reuse is
   appropriate only when cases remain isolated and required failures observable.
6. Supply measured or explicitly unmeasured runtime/resource delta in the normal
   PR/review evidence: exact revision, command/run and lane, selected parents and
   scripts, builds/cache context, elapsed execution, runner occupancy and VM
   CPU/RAM/topology where relevant. Separate queue time and overlapping child
   durations. Compare the same meaningful scope; do not claim parallel child
   sums as elapsed runner-hours. Use this evidence to optimize qualification,
   fixtures and resource use; it does not impose a per-test or aggregate time
   budget or pass/fail criterion.

Complete passing required tests remain green regardless of duration. Actual test
failures or missing required coverage still fail qualification; do not trim
assertions or selected work to improve the clock. Keep queue/build/execution
attribution and runner-work growth visible as optimization evidence.

A generous hang/runaway timeout is an operational safeguard, separate from
performance goals and based on execution evidence rather than a new arbitrary
number. Preserve completed logs, results and check receipts even when later work
is cancelled or reaches that timeout. Missing required work prevents a complete
qualification claim, but does not invalidate completed passing evidence within
its proven scope. Never discard results or repeat unchanged passing checks solely
because of elapsed time; reuse remains subject to the existing input and scope
requirements.

Known shared inputs use the explicitly designed bounded core plus declared
weekly residual. Unknown runtime paths fail qualification early with the missing
mapping identified; they do not silently skip or launch an unbounded full run.
An empty or nonexistent tag selection is a qualification error, not permission
to fall back to full. Mixed changes union obligations; skips apply only to the
skip paths. Renames/deletions retain both affected old and new path obligations.
Changes since the last successful qualifying ancestor remain covered across
pushes/cancellation; a new push must not erase unvalidated predecessor changes.
These are proposed selector-owner semantics, not current guarantees.

## Strict mock fixture obligations and coverage retirement

Serve the fixture over HTTP to both server-side `INT_API_URL` and browser-side
`EXT_API_URL` consumers. Browser-only request interception misses PHP-originated
HaveAPI traffic. Use finite per-spec metadata/user/CRUD/action-state responses;
do not build an auth/token/node simulator.

Each scenario declares expected method/path/body/relevant headers and response.
Unexpected requests fail and remain visible; teardown verifies required calls
and cardinality. Polling/background calls need explicit bounded allowances.
Exercise success and rejected/transport/malformed-response paths as applicable,
and verify the normal UI feedback/redirect/retry behavior. Cancelled, invalid-CSRF
and forbidden form flows must make zero mutation calls. Avoid a generic success
fallback: the newer UI helper's permissive default is a reference limitation,
not an acceptable legacy-PHP mock contract.

Before removing any real-cluster browser assertion, map it to its new real-PHP
mock assertion and to real API/node coverage for the underlying guarantee, or
close the named gap in that layer. Implementer2 owns the complete 19-script /
20-spec matrix and PHP/API wire gap; operation/storage owners own real-backend
evidence. The end state can retire cluster-backed browser tests after that
mapping and gap closure; “mock passes” alone is insufficient. Preserve actual
Ruby auth/recovery template and JavaScript coverage separately where it is not
rendered by PHP.

## Existing guards to extend and review acceptance

Extend existing `tests/ci-selection-test.rb` and the existing list/preview step,
not a new audit framework:

- Replace tests for full-rule precedence and unknown-full (`:50–62`) with the
  final known-shared core/residual and unknown-path error semantics. Retain and
  extend mixed skip/runtime (`:42–48`) and multi-area union (`:129–141`) cases.
  Add known+unknown, shared+specific, rename/delete, new-branch/missing or
  nonancestor baseline, and superseded-push cumulative-coverage cases at the
  component that owns each behavior.
- Replace blanket shared/all-browser expectations (`:90–108`) where actual
  consumers are narrower; preserve full mock-browser fanout for genuinely shared
  entrypoints. Check that a private helper/spec does not select unrelated
  backend families and shared helpers still select every real consumer.
- Use existing `testsMeta` / runner discovery for inventory equality and exact
  tag resolution. Reject missing/duplicate identities, unknown tags, empty
  selected manifests, unclassified declarations and unassigned lanes. Compare
  selected/completed result identities; actual failures or missing required
  results prevent an ordinary or full coverage claim. Preserve completed
  evidence through cancellation or hang timeout and retain its proven scope;
  duration alone must not turn complete passing coverage red. Tests should
  exercise missing, extra, duplicate and incomplete cases, not only generated
  happy-path output.
- Weekly full must reconcile all supported declared backend scripts and all
  mock-browser scripts against completed results, independently of ordinary
  eligibility. Per implementer1's source inventory, `tests/all-tests.nix:24–148`
  currently declares 123 parents: 122 single-script parents plus the 19-script
  WebUI parent (141 scripts predicted from source). Current `ci` reaches only
  120 parents / 138 scripts. Missing `ci`: `storage/dataset-migrate-with-exports`,
  `vps/migrate-with-descendants`, `vps/migrate-interrupted-rsync`. Resolve their
  actual supported/enablement status before claiming exhaustive weekly coverage;
  never treat `tag=ci` as proof of declaration completeness. After browser
  retirement, the proposed backend inventory is the 122 single-script parents,
  with full mock-browser coverage accounted separately. These are source counts,
  not a new Nix-evaluated inventory or permanent hardcoded expected counts.
- Strict fixture tests must demonstrate unexpected request failure, missing
  required call failure, bounded polling, success/failure UI outcomes, and zero
  mutation on cancellation/CSRF/forbidden paths. Real-backend checks establish
  the guarantees removed from browser integration; mocks do not replace them.

Implementation acceptance and independent final review must check the final
commands/links, route discoverability, tags and reader placement against code;
all old full-fallback and cluster-only instructions must be reconciled together.
Require the complete browser retirement crosswalk, preserved data/API contracts,
ordinary cost evidence and exhaustive weekly accounting. Include the docs paths
with their source packages in the review packet. Existing exact-once full/core
API topic checks remain in force. This planning package itself adds no check,
commit or review gate and claims no measured speedup.
