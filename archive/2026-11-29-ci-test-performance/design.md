# vpsAdmin CI performance investigation and recommendations

Status: historical investigation and staged proposals retained as evidence.
The authoritative next-step design is now the
[whole-suite implementation plan](implementation-plan.md), following the user's
request for the complete overhaul, mocked legacy PHP browser tests, the fastest
faithful verification of needed changes with minimal runner work, and weekly
exhaustive regression. Earlier hour estimates and deadline proposals below are
historical, not a duration floor, ceiling or passing criterion. The corrected
plan preserves completed results and keeps complete passing coverage green
regardless of runtime. It supersedes both scheduling-first and staged
services-only-real-browser-first recommendations.
The user subsequently authorized implementation. The
[implementation release addendum](implementation-plan.md#implementation-release-addendum)
now records assigned owners, settled interfaces and verification sequencing.
The [current fixture-generation follow-up](#current-follow-up-generate-browser-fixtures-from-source)
below supersedes its committed generated-metadata/auth-snapshot maintenance
strategy, subject to the lead's bounded implementation release.
Architect0 owns design records only; the lead owns scope, allocation, acceptance
and exclusive commit windows. No integration, deployment or lifecycle action
is authorized.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-ci-test-performance/>

## Scope and evidence ownership

Explain the reported twelve-hour CI delay, determine whether integration-test
selection is defective or insufficient, and recommend the smallest useful
improvement. This assignment authorizes read-only source/run investigation and
session documentation. It does not authorize application/workflow changes,
reruns, cancellations, deployment, integration or session lifecycle actions.

| Package | Owner / file | Dependencies and acceptance |
| --- | --- | --- |
| Run timing and bottlenecks | `implementer0`, `run-findings.md` | Bounded recent-run sample; exact run/head/attempt and job/step links; distinguish elapsed time, pre-job delay and occupied runner time; state limits of available logs. |
| Workflow and selection diagnosis | `implementer1`, `selection-findings.md` | Exact current and slow-run revisions; compare selection intent, implementation and observed execution; label defects, policy and hypotheses. |
| Synthesis and first-package proposal | `architect0`, this file | Reconcile both evidence reports; rank wall time, runner occupancy and coverage risk; name acceptance and measurement without claiming an unmeasured speedup. |

The lead owns `plan.md` and `state.md`. Evidence owners retain diagnosis and
follow-up questions; this document does not duplicate their collection work.
See [run/job/step evidence and the complete sample](run-findings.md) and
[source diagnosis and immutable references](selection-findings.md) for the
authoritative timing, selection, scheduling and compatibility evidence. Both
packages were accepted by the lead before this final synthesis.

## Measurement contract

For each run, retain its URL, SHA, event, attempt, conclusion and observation
time. For a completed single-job run:

- Workflow wall time in this sample is `updatedAt - createdAt`, an elapsed-time
  proxy including queueing/finalization; the API field is not a dedicated
  completion timestamp.
- Pre-job delay is job start minus workflow creation time. Call it scheduling
  delay unless evidence establishes a narrower cause; timestamps alone do not
  show runner capacity, scheduling eligibility or workflow throttling.
- Occupied job time is job completion minus job start only when runner
  assignment/execution is evidenced. Jobs with `runner_id=0`, empty runner name
  and no steps are never-assigned records: their timestamps do not establish
  runner occupancy. Exclude them from occupancy totals. Sum assigned-job
  durations only for runner-time accounting, never as elapsed wall time. This
  is a proxy for runner occupancy, not GitHub billing or host CPU time.
- Attribute the critical path to reported step times, then distinguish Nix
  build/substitution, guest setup and test execution where logs permit. A
  workflow step named `Run tests` does not by itself prove tests consumed all
  of its duration.

Separate success, failure, cancellation and active-run observations. Compare
like-for-like selections, source/input identity, runner capacity and cache state;
retain full-suite and selective baselines separately. Do not interpret fewer
tests as a valid optimization unless required coverage remains intact.

## Settled compatibility and coverage constraints

The inspected current default is
[`8df386afd5c32d8c03589fa4bd60f77509780a90`](https://github.com/vpsfreecz/vpsadmin/commit/8df386afd5c32d8c03589fa4bd60f77509780a90).
Its [testing procedure](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/docs/agent-instructions/testing.md)
requires unknown runtime paths to fall back to full `tag=ci` selection and
prefers broad tags over omitted affected tests. API specs separately require
exact-once eligible-file coverage in both full/core plugin modes, with a stable
aggregate check. API topic partition changes are outside this proposal unless
the run evidence demonstrates that workflow is the relevant bottleneck.

Any eventual CI-only package must retain failure visibility, per-run source
identity, meaningful artifacts and manual full-suite reproduction. Product API,
persisted data, database schema, generated clients and deployment ordering are
unchanged by the investigation. A future package must state its actual files
and compatibility scope before release; a recommendation is not authorization.

Push selection compares the event's `before` SHA with its head. Therefore bare
branch-level `cancel-in-progress` is not coverage-preserving: if push A changes
storage and push B changes only WebUI, cancelling A does not cause B's selector
to include storage. Safe supersession must cover all unvalidated changes (for
example from a verified successful baseline), or force the superseding run to
full coverage. Unknown/unavailable baselines must not produce an empty diff.
Exact-input duplicate suppression is narrower, but needs proof of equivalent
event selection, source, dependencies and coverage; equal head SHAs alone may
not establish this. This investigation recommends no cancellation action.

## Findings

The reported twelve-hour delay is credible, but combines scheduling delay and
execution. The dominant observed execution problem is a long WebUI parent test
starting late, then running browser scripts serially. Selection is active;
the inspected long runs intentionally select the full suite.

The bounded sample comprises 30 completed `ci.yml` runs created November 26–29,
2026. After excluding six never-assigned cancellations, 24 assigned jobs consumed
94.68 runner reservation hours; 98.8% was in `Run tests`. This is an integration
workflow sample, not a distribution covering every vpsAdmin workflow or a
measurement of CPU work.

| Run | Measured result | Interpretation |
| --- | --- | --- |
| [45903067333](https://github.com/vpsfreecz/vpsadmin/actions/runs/45903067333), `e046879320e1e362d525462eeca3a33761246dc5` | 12.44h wall; 5h02m12s before job; 7h24m27s assigned job | Both scheduling and substantial execution contribute. |
| [46230309922](https://github.com/vpsfreecz/vpsadmin/actions/runs/46230309922), `cd5f2c65c3b548f5f920495ef2c3dc5805c27558` | 9h39m35s assigned job; WebUI starts about 6h03 after dispatcher, takes 211.44min and finishes 2h14 after the other tests | Late placement of a long serial parent creates a large end-of-job tail. |
| [46193471520](https://github.com/vpsfreecz/vpsadmin/actions/runs/46193471520), `0fd224ed2145eb2f213ebc2624d15728d008942f` | Successful 6h53m28s job; WebUI takes 160.54min with a 2h09 tail after other tests | The tail exists in successful execution, not just failing-test timeouts. |

The [decisive artifact](https://github.com/vpsfreecz/vpsadmin/actions/runs/46230309922/artifacts/15317202478)
is `vpsadmin-test-logs-46230309922`; the retained explanation identifies its
[exact members, hash and timing derivation](run-findings.md#decisive-failed-run-artifact).
In that run, WebUI starts at 12:01:49Z, reaches its first script at
12:04:58Z and executes 19 scripts sequentially until 15:32:28Z; the parent ends
at 15:33:15Z. Three scripts fail; two contain 15-second locator-click timeouts.
These failures need ordinary diagnosis but do not explain all multi-hour work.

The 120 test logs contain 356 unique local derivation build lines, no repeated
derivation and no kernel build. Test-start to first-script time has median
58.56s and maximum 188.56s (WebUI). The 131.43-minute sum across parallel test
children includes building and setup; it is neither wall time nor isolated Nix
build time. The evidence does not support multi-hour compilation as the dominant
cause of this run. Resource allocation initially approaches the runner's declared
budget (about 88/91GiB and 68/72 vCPUs); actual CPU use, memory pressure and
contention were not measured.

Source inspection confirms filtering before test configuration builds. No
unselected VM-image build bypass is established. Metadata evaluation covers all
test metadata, and preview/test each evaluate it; that is a smaller candidate
overhead, not the observed main delay. The existing prebuild option is disabled;
enabling it is unmeasured and does not address serial WebUI execution directly.

The slow full selections match explicit shared seed, package-lock or migration
rules. Selective runs execute 27 scripts/22 parents or 107 scripts/100 parents
in the [two measured examples](run-findings.md#selection-and-actual-execution).
Rule tags are unioned, so a broad
matching rule is not narrowed by a second, more specific rule. Tag-policy tuning
can reduce work only when affected coverage is shown to remain sufficient.

The current and sampled runs pin vpsAdminOS
[`e9d55bada43c888ae91139d549d156a0831817de`](https://github.com/vpsfreecz/vpsadminos/commit/e9d55bada43c888ae91139d549d156a0831817de).
Its [executor shuffles selected parents and their scripts](https://github.com/vpsfreecz/vpsadminos/blob/e9d55bada43c888ae91139d549d156a0831817de/test-runner/lib/test-runner/executor.rb#L160),
then [admits workers within resource limits](https://github.com/vpsfreecz/vpsadminos/blob/e9d55bada43c888ae91139d549d156a0831817de/test-runner/lib/test-runner/executor.rb#L190).
There is no existing parent-order CLI flag. The [filter handoff](https://github.com/vpsfreecz/vpsadminos/blob/e9d55bada43c888ae91139d549d156a0831817de/test-runner/lib/test-runner/cli/command.rb#L59)
and [documented script concurrency](selection-findings.md#runner-handoff-builds-resource-scheduling-and-cache-limits)
explain why this is an ordering improvement to a functioning selection path,
not an existing YAML switch or a filter repair.

## Initial priorities (superseded by follow-up qualification work)

| Priority / proposal | Wall time and runner occupancy | Coverage and limits |
| --- | --- | --- |
| 1. Start the long WebUI parent early within the existing runner | Candidate reduction in the idle tail and occupied job duration; may ease queue pressure. Does not inherently reduce underlying CPU work. | Preserve selected tests, script randomization, resource limits and failure reporting. The observed 2h09–2h14 tails are not a promised speedup: contention can move the critical path. |
| 2. Narrow unnecessarily broad domain/Playwright selection using explicit dependency coverage | Can reduce actual test work and occupied job time on affected selective pushes. | Retain conservative unknown/shared-input full fallback; inventory before/after and test representative changes. Do not cut full-suite coverage merely to meet a time target. |
| 3. Suppress redundant work with coverage-preserving supersession | Can avoid whole obsolete jobs and their runner time, reducing queue pressure. | Conditional on cumulative coverage or full superseding runs. Bare branch cancellation is unsafe with event-local push diffs. |
| 4. Consider independent WebUI sharding after proving scenario isolation | Could shorten the serial parent, but additional jobs/VMs may increase runner-hours and compete for capacity. | Preserve setup/state dependencies and exact-once script inventory. This is a larger follow-up, not the first package. |

Do not first add runners, increase automatic concurrency, raise timeouts or
enable prebuild on the assumption that builds dominate. None is supported as
the remedy by this sample. Capacity and timeout decisions can follow measured
behavior after the smaller scheduling change.

Push-trigger omissions for `download_mounter/**` and `test-runner.sh` are separate
coverage defects identified by the source owner. They are not causes of long
runs and should be tracked separately without expanding this investigation.
The source report also records a `VERSION` trigger omission and a missing-before
case that can compare the default head with itself and skip; these are separate
correctness follow-ups, not reasons for the measured full-suite cost.

## Initial scheduling package (retained as an optional follow-up)

Status: proposal, not released for implementation. Design owner: `architect0`;
the lead must assign an execution owner after implementation authorization and
a fresh capacity check, and accepts scope and results.

The boundary spans the generic vpsAdminOS runner and its vpsAdmin consumer; the
current CLI has no suitable flag. A small optional parent-priority list is a
suitable interface: vpsAdmin requests `webui`, and the runner moves that parent
to the front only if already selected. An absent/unselected entry is a no-op;
it must never broaden the filter. Keep default random parent scheduling for
callers supplying no preference, randomize the remaining parents, and preserve
existing per-parent script randomization, resource admission, result accounting
and expected-failure behavior. Naming/syntax of the option remains a release
detail; vpsAdmin-specific test names belong only to the consumer.

Expected files: vpsAdminOS `test-runner/lib/test-runner/cli/app.rb`,
`cli/command.rb`, `executor.rb` within that same library, existing runner specs
and runner option documentation; vpsAdmin `.github/workflows/ci.yml`, its
`vpsadminos` input in `flake.lock`, and `tests/README.md` for reproduction. No
selection tags, test scripts, database fixtures or API-spec topic files need
change. One execution owner should own both sides/pin through verification,
with normal repository commit sequencing. Do not split scripts/jobs or add a
timing database/adaptive scheduler for this single demonstrated tail.

Settled: selected inventory and resource contracts, general-purpose runner
boundary, unchanged default behavior, measurement and recovery requirements.
Release blockers: implementation is not authorized, an execution owner is not
assigned, and the lead has not accepted an exact option/pin delivery brief.
Other unmeasured optimization candidates do not block this package's future
design once those conditions are satisfied.

Acceptance and quick checks before expensive verification:

1. At the exact base and candidate, selected parent/script inventories are
   identical for a full run, a selective run including WebUI, and a selective run
   excluding it. Missing WebUI must not cause unrelated work to be selected.
2. With WebUI selected, a deterministic scheduler/ordering check shows it is
   considered early and resource limits remain enforced. Other parents are
   neither lost nor duplicated; existing script randomization stays unchanged.
3. Failure exit status, cancellation cleanup and existing artifacts remain
   intact. Run applicable syntax/selector/workflow checks and required hooks;
   record exact source and vpsAdminOS input identities. If imported action refs
   change, verify official current compatible versions as required.
4. Complete independent final review of committed changes before any longer
   integration check. No timing benchmark is required during this investigation.

For later approved verification, use one representative full-suite run after
quick checks/review. Retain selection/runner capacity/input identity, WebUI
dispatch time, last-other-test completion, WebUI completion, total assigned-job
duration, scheduler allocation and conclusion. Report cache/build evidence and
any host contention limits. Compare with both observed full-suite baselines,
without treating unrelated heads or cache states as a controlled speedup test.

Success requires unchanged coverage and correct resource/failure behavior; the
performance result must show whether earlier placement reduces the tail and
job occupancy without a compensating slowdown elsewhere. If it does not, stop
and reassess using that result rather than stacking more parallelism. Report
runner reservation hours separately from CPU work. There is no justified numeric
speedup target from these logs alone.

## Verification and recovery boundaries

This investigation uses source inspection and completed GitHub evidence only.
No performance rerun is necessary to produce suggestions. For a later approved
package, start with quick selector/workflow checks and explicit selection
equivalence, then independent final review of committed changes before longer
integration checks. Measure existing comparable runs where possible; use one
bounded representative verification run for each materially changed path rather
than replaying the entire history.

No deployment or rollback has occurred. The proposed runner option remains
backward-compatible for existing callers; vpsAdmin's new invocation requires the
new runner pin, so update/revert invocation and pin together using the repository's
normal input-update procedure. This test-runner-only package needs no coordinated
production-node update or data migration. Reversion cannot restore cancelled
work, so any later cancellation policy needs its own bounded event/ref contract.

## Revised proposal: reduce work per feature push

The user clarified that even the original roughly four-hour CI run was too
long, particularly with multiple features competing for runners. The primary
objective is therefore less real work and occupied runner time per ordinary
push. Earlier WebUI dispatch and sharding unchanged work are optional latency
improvements, not the main recommendation. No numeric feedback budget or
measured saving follows from this investigation.

The [non-WebUI evidence](nonweb-cost-findings.md) establishes why: the worst run's
119 non-WebUI parents span 7h20m34s; even a successful full run has a 4h40m
non-WebUI span. Storage and VPS scenarios account for 71.4% of summed child
duration, with substantial real snapshot, rollback, transfer and cleanup work.
These parallel child durations are not runner-hours. Repeated setup does not
make their distinct safety assertions redundant.

Follow-up evidence: [qualification mappings and consumer proofs](qualification-findings.md)
by implementer1; [newer UI mocks and legacy feasibility](mock-api-findings.md)
by implementer2; [retained non-WebUI cost/guarantees](nonweb-cost-findings.md)
by implementer0. They use vpsAdmin `8df386afd5c32d8c03589fa4bd60f77509780a90`,
newer UI `ae58f7f3119c3223d1b9eafde3e243071a67a048` and the earlier exact-run
artifact/source head where noted. Counts predicted from source are identified
as such; no pilot or replacement-coverage test was executed.

### Affected-test qualification first

Keep the existing selector and tag mechanism. Correct overly broad mappings,
then map runtime paths to their actual consumers. A more specific rule currently
adds tags to a broad match; it does not override it. Remove or split the broad
matching rule where its coverage is unjustified, rather than adding a supposedly
more-specific rule that changes nothing. Genuine multiple changes must continue
to select the union of all affected checks.

| Change example | Proposed qualification | Coverage that must remain |
| --- | --- | --- |
| Only legacy browser `auth.spec.cjs` | Select `webui-auth` rather than the broad `auth` domain | The changed browser script; other changed paths still add their checks. This is not qualification for authentication implementation changes. |
| Only the security-advisory page helper | Select `webui-security-advisories`, removing the blanket helper wildcard for this sole-consumer helper | All importing scripts; a truly shared auth helper used by all 20 specs still selects all 19 browser scripts. |
| Only `tests/suite/dns/server-zone-lifecycle.nix` | Select its existing `dns-server-zone-lifecycle` name tag instead of `dns,network,webui-networking-dns` | The changed real DNS scenario, including runtime answers; runtime DNS files keep their broader mapping. Shared imports/configs still add all consumers. |
| VPS migration implementation | Migration family plus direct swap, evacuation, data-check consumers and the admin migration-wizard browser script | Swap calls migration; the wizard is in `webui-vps-admin-ops`. Generic `admin-core` or one transfer smoke is insufficient. |
| Backup implementation | Backup plus restore consumers and relevant UI storage scripts | Restore fixtures call Backup. `storage-backup` alone would under-select. Physical retention, retry and data checks remain real where affected. |
| Leaf node DNS command | Its DNS runtime/lifecycle consumers; relevant DNS browser checks when the frontend contract changes | Shared command base, transport and daemon changes remain broad. A directory name alone is not a safe dependency map. |
| Topology diagnostic/fixture normalization only | Existing offline replay/fixture coverage | Live capture/roundtrip remains for changed DB/ZFS capture semantics; mocks do not prove the captured state is real. |

The first three rows form the [bounded three-group YAML pilot](qualification-findings.md#pilot-exact-beforeafter-mappings):
split auth test paths, explicitly list current shared helpers while isolating
the private advisory helper, and map the three existing DNS test files to their
own name tags. A 12-case temporary selector diagnosis established proposed
filter output, not Nix-evaluated inventory or runtime success. Other rows are
runtime qualification candidates, not safe automatic reductions. Current tags
select test-runner scripts; they
do not select individual Playwright cases inside a script. Each selected script
may still run a whole spec and expensive setup. Case-level splitting is a later
choice requiring dependency/isolation evidence, not a capability to claim now.

### Separate UI contract work from node integration

Use existing cheap checks where they prove the relevant assertion. Do not build
a universal dependency engine or fake vpsAdmin backend.

| Layer | Intended checks | What a pass cannot establish |
| --- | --- | --- |
| Unit/API/fixture tests | Pure validation/planning, response contracts, database permissions where a real API/DB test exists, offline topology diagnostics | Real node execution, physical transfers or production deployment. Existing API full/core topic coverage remains intact. |
| Browser UI with strict synthetic API responses | Rendering, controls, form requests, known rejection/error display and UI response to supplied states | Server authorization, real authentication, accepted transactions, persisted mutation or data integrity. |
| Browser + real API/DB, without VPS nodes | UI-to-API protocol, genuine role/permission and DB-only read/write behavior for qualified scenarios | Operations that require nodectld, osctld, real storage/network or completion of asynchronous node chains. |
| Selected real cluster integration | Changed execution families: transfers, source removal, retained backups, irreversible failure/retry, real DNS/lifecycle effects | Unselected residual scenarios; these retain explicit extended coverage. |
| Full regression | Complete inventory, including rare history/interruption/descendant combinations | Every change already received this coverage; record exact head and outcome separately. |

The newer React UI demonstrates a useful synthetic-browser pattern, not a
drop-in legacy backend. At newer WebUI
[`ae58f7f3119c3223d1b9eafde3e243071a67a048`](https://github.com/vpsfreecz/vpsadmin-webui/commit/ae58f7f3119c3223d1b9eafde3e243071a67a048),
[HaveAPI fixtures](https://github.com/vpsfreecz/vpsadmin-webui/blob/ae58f7f3119c3223d1b9eafde3e243071a67a048/e2e/fixtures/haveapi.ts#L142)
use Playwright `page.route` and synthetic window session setup. Its DNS CRUD
example owns a small test-local collection. Legacy
[PHP constructs its HaveAPI client](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/webui/public/index.php#L74)
with `INT_API_URL` and makes server-originating HTTP requests, including API
description/auth setup; browser interception cannot replace those calls.

Do not copy the newer fixture's permissive unknown-request behavior: it can
return HTTP 200 with an empty successful response for unmatched API requests.
A useful legacy pilot must record and reject unexpected API method/path/query/
body combinations and fail on missing required calls. Reuse the request/response
assertion pattern and synthetic data discipline. Legacy already owns Playwright,
Chromium packaging and page helpers. React session/bootstrap data and routes are
not drop-in legacy coverage; there is no general HTTP fake backend here to reuse.
The newer real run examples include browser steps of 2m38s/6m26s for broad
mobile/desktop and 12m19s–29m07s across a different nine-job PR matrix. Those
[different selections/runners](mock-api-findings.md#existing-timings-with-limits)
show feasible no-cluster execution, not predicted legacy duration or permission
to copy an expensive parallel matrix.

### Staged packages and acceptance

All packages remain proposals. Architect0 owns this design; the lead assigns
execution owners only after implementation authorization and capacity checks.
Unrelated unresolved mock feasibility does not block the bounded qualification
package. Existing evidence owners retain their source conclusions.

| Stage / file boundary | Deliverable and dependencies | Acceptance and verification plan |
| --- | --- | --- |
| A. Low-risk qualification: `tests/ci-selection.yml`, `tests/ci-selection-test.rb`, `tests/README.md` | Implement the three bounded auth-spec/private-advisory-helper/DNS-test mapping groups above using existing tags. Preserve shared-helper full browser coverage and unknown/shared-input fallback. No new rule engine, runtime changes or fixture deletion. | Before/after selected parent+script inventories for representative paths; mixed-change union, renamed/deleted paths, shared helpers and unknown paths; explicit required/forbidden selections. Quick selector checks first, final committed-change review before affected integration checks. This package does not cure the long package-lock/seed/migration full runs. |
| B. Runtime consumer qualification: selector/tags, dependency rationale and focused existing API/fixture specs | Map one costly runtime family at a time, starting from identified consumers rather than broad domains; retain transfer/data-safety variants. Promote already-covered pure planning/diagnostic assertions to cheap checks. | A source-to-consumer table names every removed scenario and why it is unrelated, or the replacement assertion and residual real coverage. Migration includes swap/evacuation; backup includes restore. Compare inventories; run affected real guarantees once after review. No blanket `storage`/`vps` removal. |
| C. Smaller real UI lane: `tests/suite/webui.nix` helpers, one new services-only suite entry/spec, minimal fixtures, `tests/all-tests.nix`, selection/tags and `tests/README.md` | Extract a vertical slice: anonymous language/rendering, one real login/logout path and one time-zone/preference roundtrip with reload and validation error. Reuse existing services-only topology and page helpers, with minimal accounts/OAuth/preferences fixtures. No node readiness or broad fixture builder. | Preserve genuine PHP/client/API auth and request behavior; verify setup and cleanup require no node VM or fake successful node-chain completion. Scope transaction waits to required service-only work. One focused script; compare startup/runner allocation and result evidence. Existing whole auth/self-service scripts are not already node-free. |
| D. Bounded mock feasibility pilot: test-only PHP configuration/launcher, strict HTTP fixture and one browser spec | Run real PHP against a local HTTP fixture at its configured internal API boundary; serve only required description/auth/one-page responses. Start with rendering plus a rejection case for one narrow route. Add no generic CRUD engine, token service or backend model. | Unexpected/missing API calls fail; requests and errors match the pinned client contract; production config unchanged; no real credentials/network targets. Exercise the normal PHP path. A pilot pass proves UI behavior only; retain corresponding real API coverage. Stop/reconsider if description/session scaffolding demands a broad simulator. |

The [existing services-only topology](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/services-up.nix#L26)
already boots PHP/API/database/OAuth without a container-node VM. The proposed
browser slice reuses that foundation, but needs new minimal fixtures: current
[WebUI preparation](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/webui.nix#L497)
always starts node1, prepares pools/signing and broad objects. The
[time-zone roundtrip](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/playwright/webui/specs/users-self-service.spec.cjs#L113)
is a concrete assertion reference, not a claim its entire current script can be
reused without nodes. Services-only still includes supporting services and
seeded node records; it does not mean infrastructure-free.

The [existing internal/external API URL configuration](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/nixos/modules/vpsadmin/webui.nix#L96)
is the mock seam. Use one route from the same profile slice for the conditional
HTTP pilot, serving both PHP-originating and browser API calls through the
configured internal/external URLs. A seeded PHP session would deliberately bypass real authentication
and must be labelled as such; preserving login may make the real-API lane smaller.
That lane likely needs less new infrastructure than the HTTP mock, but this is
a scope estimate, not measured effort. The PHP client's required metadata,
hidden fixture dependencies, replacement parity and new-lane performance remain
untested. Do not migrate the entire browser suite first or merely add both new
lanes while retaining every old scenario on every push: qualification must
actually remove unrelated work while accounting for its residual coverage.

### Full regression and residual coverage policy

Retain existing manual full execution and the current scheduled full regression.
Unknown paths, common runtime inputs and shared framework changes retain their
conservative full fallback in Stage A. The current full rules for seeds,
migrations and package inputs explain several very long ordinary pushes;
test-only qualification alone will not eliminate those costs.

A faster default for those broad inputs is a conscious second policy decision:
propose relevant API/DB checks and real smoke on feature pushes, with all residual
extended scenarios explicitly recorded and a successful full run on the exact
integrated candidate before delivery. Scheduling full coverage less often trades
immediate feedback for delayed regression discovery; a weekly run alone cannot
certify an intervening candidate. The user has not approved a new cadence,
delivery gate or waiver here. Present the affected guarantees/cost before
changing that policy; never silently classify unresolved changes as cheap.

Rare-history, interruption, concurrency and descendant checks may be deferred
only when their implementation is unaffected under the reviewed dependency map,
or when an approved deferred-coverage policy accounts for them. They must still
run immediately when relevant. A cheap topology replay cannot replace live
capture, one migration cannot prove evacuation concurrency, and a mocked backup
receipt cannot prove retained data or cleanup recovery.

Record each candidate's selected scripts/parents, fixture/API/cluster boundary,
reason for selection and explicit deferred scenarios. Compare assigned-runner
time, VM allocation and number of real operations for comparable changes; keep
queue delay separate. A shorter browser trace or more parallel jobs alone does
not demonstrate the requested work reduction. Safe supersession still requires
cumulative coverage across unvalidated pushes, as established above.

### Recovery and release boundary

No production API, schema, credentials, deployment or storage format changes are
proposed. Qualification rollback restores the old selector; fixture/lane
rollback restores the original browser target while retaining real coverage.
Do not remove cluster assertions until the replacement and residual contract is
accepted and verified. Prototype services, if later authorized, need normal
session-owned registration and isolation; none is launched by this design.
Final package release needs exact files/interfaces, an execution owner, accepted
coverage policy and the applicable repository verification brief. No additional
source collection or CI runs are needed to decide this investigation's direction.

## Current follow-up: generate browser fixtures from source

Design 0022, source assessment at `016f79fc`; implementation remains frozen until
lead release. The user prefers eliminating the large committed generated fixtures
to repeatedly refreshing them. Choose one conventional Nix preparation derivation
using the existing capture, render and projection scripts. Remove generated API
metadata/auth HTML and their generated provenance from tracked source once the
replacement is wired. Keep finite handwritten scenarios, action declarations and
assertions. This supersedes the proposed committed-snapshot comparison and manual
refresh machinery; it does not change real API/wire/backend coverage.

P2's bounded assessment establishes the required seams. The packaged API exposes
its Ruby environment, but its runtime config/plugin links target `/run/vpsadmin/api`;
those are unsuitable inside a normal builder. Existing capture needs RSpec/Rack
test gem groups. Explicit test database configuration supports a Unix socket;
the current automatic DB launcher also enables TCP and is not Unix-only unchanged.
Sandbox execution is an implementation check, not established runtime evidence.

### One producer and one prepared suite

P2 owns `tests/webui-prepared-suite.nix`, exported as the flake package
`webui-prepared-suite`, plus adaptations to its existing scripts/readers and Nix
test wiring. The derivation declares current API/plugin/test seed/config source,
existing frozen Gemfile/lock/gemset with required test groups, MariaDB, Node,
packaged PHP/client, renderer/template/locale sources, suite/scenario declarations
and generator scripts as inputs. It resolves no dependencies from the network.
Use a writable temporary repository-shaped stage so existing Ruby relative
requires still find `api/spec/spec_helper`. Do not load packaged runtime `/run`
links, mutate the worktree, or use a session/production database.

The builder owns one disposable socket-only MariaDB and uses existing schema/seed
bootstrap with `RACK_ENV=test`, `VPSADMIN_PLUGINS=all`,
`VPSADMIN_TEST_DB_AUTO=0` and staged `api/config/database.yml`. Verify the actual
loaded full-plugin profile and intended synthetic role/seed setup; a profile
label alone is insufficient. API calls use Rack in process, without an HTTP API
server. Keep DB state and socket inside builder temporary storage and terminate
the builder-owned process on exit.

Generate into a fresh stage in this explicit order:

1. Run existing `render_auth.rb`, `render_webauthn.rb`, then `render_recovery.rb`
   with `VPSADMIN_WEBUI_AUTH_RENDER_DIR` pointing into that stage's
   `tests/playwright/webui/lib/mock/auth-views`. Preserve all 19 rendered views
   and their assertions. Do not leave the order to randomized RSpec execution.
2. Run `capture_metadata.rb` with `VPSADMIN_WEBUI_CAPTURE_DIR` pointing at a
   separate raw staging directory: anonymous/user/admin, each in EN/CS, with
   description and UI configuration responses. Enforce the declared roles and
   full-plugin seed profile rather than borrowing another role's metadata.
3. Run the staged `lib/project-metadata.cjs RAW_DIR PROJECTED_DIR`, retaining
   every currently declared consumed action and required types/associations.
   Auth views must already exist because scenario registration reads them
   eagerly. Preserve contract fields; do not normalize away required parameters,
   routes, availability, types, defaults or configuration changes.
4. Emit one current generated provenance manifest for each artifact family,
   including exact output hashes, source/helper/seed/profile identities and
   effective dependency versions/lock hashes. Remove hardcoded historical Git
   revisions and prior-provenance self-hashing. Nix inputs/content hashes provide
   source identity without requiring `.git` inside the builder. Validate output
   inventories and parse every projected profile using the actual packaged PHP
   client. Missing actions or files fail preparation.

The output root contains the completed current `tests/playwright/webui` tree,
with generated files at its existing relative `lib/mock/{metadata,auth-views}`
paths, and `php/webui-metadata.php`. Raw captures and the DB are build intermediates,
not output artifacts or committed snapshots. Do not install generator/API/DB
services in the browser guest. The fixture service's `fixtureTree`, browser suite
and component checks all consume this one output. Pass it to the fixture module
through the existing test-only module argument seam rather than constructing a
second independent guest-side generator. Root the whole output in the guest
closure; the PHP parser must be reachable there, not merely named in host script
text. Supply the existing auth guard's current product-source root explicitly.

The ordinary `./test-runner.sh test 'webui#*'` entry point realizes this dependency
automatically. It needs no CI-produced artifact or manual refresh beforehand.
Local component preparation and CI use the same output:

```sh
nix build --no-link --print-out-paths .#webui-prepared-suite
```

Run the existing three Node test files from that returned root, with
`VPSADMIN_WEBUI_AUTH_SOURCE_ROOT` bound to the current product sources. P5 owns
the narrow existing `mock-component` command binding; P1 owns affected selection
entries if new paths require them. No new check ID, workflow or cache manager.
All 19 scripts share one realized preparation. Normal Nix input identity/cache
rules apply; independent hosts may each realize it when no shared cache is
available. Do not promise one global build or eliminate inputs to improve reuse.

### Maintenance, verification and limits

`tests/README.md` must document the single build command, output layout and
existing Node/PHP commands, full-plugin/role/locale inputs, and failure ownership.
There is no routine fixture refresh/commit step: a changed declared input
regenerates the prepared suite through Nix. Developers update real source,
scenario expectations or consumed-action declarations as appropriate and rebuild.
Preparation errors must name the role/locale, missing action/file or failing
stage. Generation does not make handwritten scenario responses authoritative for
backend behavior; real API authorization, wire/session and physical data checks
remain necessary. Outputs cover the declared roles/locales/action closure, not
every API state or role.

Quick checks cover script syntax, projection preserving a changed consumed
parameter/type/default and rejecting a missing action, complete output manifests,
and renderer provenance excluding its own prior record. After committed fixes and
required review, the focused no-guest preparation check builds the actual output,
runs existing Node/PHP checks against it and verifies current source/dependency
identity. Compare two fresh-stage generations under the same declared inputs
within that bounded preparation to establish deterministic semantic outputs;
do not count a cache hit as reproducibility proof. Confirm relevant source changes
change the derivation inputs and generated contract, without a production edit.
Then inspect the realized fixture toplevel's requisites for the prepared suite
and parser. Serialized test JSON alone does not establish guest closure membership.
Lead/runtime owns uncertain-duration generation/build checks; no full backend
replay is required for this fixture-preparation correction.

This design has no remaining invocation or DB-ownership decision. Remaining
uncertainties are the declared test-gem environment, full-plugin bootstrap and
MariaDB socket behavior in the actual Nix sandbox. P2 diagnoses those through
the bounded build. If a concrete blocker prevents ordinary sandbox generation,
report it before replacing this path; a CI-only artifact cannot substitute for
local runner support. A host-side fresh preparation step would need the same
local/CI entry point and explicit Nix input handoff, and would lose automatic
build isolation/cache behavior. It is not the selected fallback or an excuse to
add a fixture-management framework.

Historical generator checks in [P2's evidence](p2-evidence.md#actual-completed-checks)
took 90.9s for metadata, 30.6s for base auth rendering, 60s for WebAuthn and 33.3s
for recovery. These were separate checks with their own setup; they are not a
measurement or additive forecast for the new derivation. Treat an uncached build
as uncertain, potentially multi-minute work plus dependency preparation. Measure
its actual cost in the necessary build; do not introduce a timing campaign.

### Performance statement for the current candidate

There is no measured speedup yet. The successful old full WebUI parent took
160.54 minutes; observed older samples ranged roughly 76–211 minutes with
different scopes/cache conditions. Run 0017 failed after 1917.12s: all 19 browser
scripts failed before Playwright because the parser file was absent from the
guest closure, and wire setup failed before the PHP contract because the CLI
had not loaded plugin models. Its approximately 32 minutes cannot be compared
as a passing replacement. Preserve the actual descendants pass and previous
API/backend evidence; their work does not need repeating for these setup fixes.

The next useful performance evidence is the first complete passing 19-script
mock run plus the real wire check. Record their preparation/generation/build,
execution, queue and runner/resource/cache context separately using existing
receipts. Compare matched scope with the old parent and disclose the new separate
wire/preparation cost. Whole-suite/ordinary-push improvement remains unmeasured
until observed on those scopes. No duration gate or numeric saving is implied.

## Current follow-up 0062: actual PHP consumer contracts

Bounded assessment of held `15a293e3` / tree `ca494b4e`, following failed run
0024 (all 20 scripts, 47.7 minutes). Input/accounting evidence remains valid;
the failures are not passing performance evidence. Reuse P2's accepted 0056
actual `loginUser` probe and P3's accepted 0059 four-function probes. The parser
proves that declared metadata is readable, not that declarations contain every
action called by a product helper. No projection engine or permission fallback
is needed: correct the finite authored consumer sets.

| Released correction | Required finite contract |
| --- | --- |
| P2 0056 shared session | Anonymous `language.index` plus its exact bounded language-list GET, because actual `loginUser` calls `user_language_code` before authenticated metadata reload. Preserve an authored domain language route when present. Existing projector already consumes the central anonymous set; no projector change. |
| P2 0063 support pages | User `ip_address_assignment.index`; required role-scoped `oom_report.task/usage/stat.index` and `monitored_event.log.index`; anonymous `outage.handler.index` and `outage_update.index`, with typed finite nested reads. Actual generated metadata must expose each action for that role; never copy another role's permission. Accept only the demonstrated additional affected-VPS/export include values `vps` / `export` in the existing exact query predicates. |
| P2 0065 incident-escalation companion | User `ip_address_assignment.index` and admin `mailbox.index`, with exact authored GETs. This scenario reaches the same actual `incident_list` as both roles; `IncidentReport` declares both inputs as `Resource`, whose form helper calls `index` unconditionally. Its existing `vps.index` remains sufficient. |

The companion finding is source-backed at `webui/forms/incidents.forms.php:99`,
`:105`, `:116`, `webui/lib/functions.lib.php:723`,
`api/lib/vpsadmin/api/resources/incident_report.rb:12` and `:48`, and
`incident-escalation.spec.cjs:58`, `:78`, `:195`, `:248`; its scenario's action
and route declarations omit those two selectors. The directly analogous
networking scenario already declares assignment index, and advisory admin outage
declares handler/update index: no companion change is justified there. Inspection
stops here; this is not a certificate for every domain's helper calls.

P2 owns the coherent correction through the existing 0056/0063/0065 boundaries:
`webui-protocol-refresh.php`, `mock/session.cjs`, `mock-session.test.cjs`,
`mock/scenarios/support-pages.cjs` and `mock/scenarios/incident-escalation.cjs`
under their current test directories. Preserve normal session lifetime and the
wire fix's actual HTTP status observation. P3's settled diagnosis is input to
that work, not a second reproduction assignment. No product helper changes,
blanket index promotion, new route fallback, generated snapshots or dependency
discovery framework. Lead owns scratch/source release, commits and acceptance.

**Next check:** use the existing disposable actual-product entrypoints against
the corrected scenario descriptions/responses: real `loginUser` (assert normal
logged-in state and CSRF bootstrap), the four support functions, both incident
list roles, and the two affected-outage GET predicates. Load real PHP forms,
functions, pagination, XTemplate and HaveAPI; replace only the finite transport.
Require the function to reach its rendering result and observe the newly needed
calls. Validate their requests against the authored strict predicates; do not
lower unrelated full-journey cardinality or substitute empty-success fallbacks
to make a partial probe pass. These checks establish helper/render/request seams,
not FPM/HTTP/OAuth/browser behavior, backend authorization or mutations.

Use the candidate prepared output, or exact relevant source/dependency equality
receipts as in 0056/0059. Their cached-package proof covered named source files
and dependency outputs, not whole-package equality. Reproject only from retained
raw bytes with proven compatible inputs; otherwise use a fresh current prepared
output after normal release. Same derivation with changed metadata bytes remains
valid-current/no-preflight-reuse unless the original bytes exist. Do not regenerate
historical inputs or repeat backend, descendants or reproducibility checks.

The four proven disposable support probes took less than a second; the comparable
helper batch should be seconds with ready inputs, while a needed fresh preparation
can take minutes and remains uncertain. Reuse retained baseline failures and
prove the corrected candidate; no duplicate baseline probes or new permanent
test framework/check ID is required. Lead/runtime owns any uncertain preparation
or service/HTTP work; none is launched by this recommendation.

After the actual-product checks, committed corrections and normal review, the
smallest recommended native scope is `webui#support-pages`,
`webui#incident-escalation` and `webui-protocol`. Both browser journeys exercise
the shared login, so no separate login-only VM batch is needed. Native cost is
unmeasured; 0024's failed 47.7 minutes is not a forecast. The other 17 browser
scripts remain pending and still need their required proof before whole-suite
acceptance. Preserve compatible results without claiming unsupported cross-run
receipt merging. At the first completed unexpected script/example failure, the
existing watcher must immediately report the failed assertion/log and running
command while continuing observation; root-cause diagnosis is not a prerequisite
for that report. No second watcher or elapsed-time cutoff is introduced.

## Current follow-up 0078: finite journey correction and visible teardown

Source remains `642c3332f33122683f31e76f18059f88d7f46866`, tree
`80b368e3442c15619a1cd51faf69d3396ad82e82`. Terminal 0027 correctly recorded
support-pages and incident-escalation failures, wire success and 1099.93s elapsed.
Reuse accepted [support 0074](p2-evidence.md#support-pages-diagnosis0074-completed0027-boundary),
[wizard 0075](p4-evidence.md) and [accounting 0076](p5-evidence.md#terminal0027-three-script-accountingbinding-0076).
No parser, accounting or generic session failure explains these new boundaries.

The settled support boundary is P2's released source/quick package 0082; its
start dependency is satisfied by this record. It does not wait for the separate
diagnostic recommendation below. Settled scenario edits are all in
`tests/playwright/webui/lib/mock/scenarios/support-pages.cjs`:

- Match the unchanged user OOM spec's ignore→notify create/edit sequence,
  preserving exact fields, identity, ordering and CRUD assertions.
- Add real user `component.index` using the existing finite component rows;
  add only the two demonstrated affected-tab include strings
  `vps,user,environment,location,node` and
  `export,user,environment,location,node`, retaining accepted detail variants.
- Complete that one authored export row with resolved
  `host_ip_address: resourceRow(502, { addr: '203.0.113.50' })`. This is an
  explicit synthetic export address, not the node's address. The API's Export
  association labels HostIpAddress by `addr`, and actual
  `outage_affected_exports` consumes it inline. Owner2's actual-client check
  establishes that even resolved associations need the target `show` descriptor.
  The precise metadata companion, for lead release, is `host_ip_address.show`
  in support's user/admin closure only, preserving its existing `index`. Put it
  in support `readActions`, inherited by `adminActions`, not shared
  `supportVpsReads`. The real API exposes Show to both roles and scopes member
  association access to owned IP/VPS/export rows. No extra GET, route, fallback
  or projection-engine change is needed. The existing actual-function check
  must render the address and export path with zero warnings, retain the same
  emitted request sequence, and accept every request through strict dispatch.
- Declare the demonstrated user's own show/update contract and finite
  `/users/2` language persistence (CS 2 / EN 1). Update the same typed user row
  read by subsequent current/show calls. Keep arbitrary fields/users forbidden,
  preserve authorization, and do not promote admin/global session permissions.
  Account for both authored CS→EN cycles, not just one isolated helper call.
- In shared `supportVpsReads`, additionally accept exactly
  `_meta[includes]=cluster_resource` for the existing member-resources read.
  Preserve `environment,cluster_resource`. Actual `print_newvps_page1` emits
  the shorter value; rejection prevents the location-12 radio from rendering.
  No incident scenario, product helper, metadata permission or engine change is
  needed for this wizard correction.

These edits are independent of the still-unclassified admin-monitor teardown
and exact final browser locale/redirect sequence. Their original logs did not
retain enough detail to label either passing or a separate product defect.
The prior six read-render probes remain valid in their scope; they did not
exercise these mutations, selectors, tabs, language state or whole-journey minima.

Separate diagnostic recommendation, pending lead allocation: add only the
missing diagnostic at the existing fixture/controller/journey
boundary: `mock-api.cjs`, `mock-controller.cjs`, `mock-journey.cjs`, with the
nearest existing `mock-api.test.cjs` and `mock-session.test.cjs` regressions.
`Scenario.result()` can expose structured missing obligations
`{id,min,max,count}` and a rejected-request count. Carry a bounded allowlisted
summary of those fields plus verify/reset/dispose phase and safe error class
into the visible outer error. Preserve original error objects, failure status,
required counts/order and verify→reset→dispose attempts. Do not parse human
failure strings or print raw `failures`, `error.message`, request/state bodies,
headers, tokens, queries or URLs. The owning verify log must use the same safe
summary if changed. Bound display volume with an explicit omitted count; never
truncate verification. Test missing calls, verify/reset/dispose failure, cleanup
continuation and a secret sentinel absent from serialized diagnostics. This is
six existing source/test paths in total, no reporting framework or new check ID.

**Cheap check package:** use the existing actual PHP/HaveAPI probes and strict
dispatcher with corrected candidate inputs. Cover OOM mutation positives and
wrong body/method/query negatives; actual authenticated outage list, affected
VPS/export tabs, `Lang::persistUserLanguage` through typed state changes; and
actual `print_newvps_page1` with its emitted reads, completed form/location-12
radio and no new warnings. Preserve both valid resource include variants.
Use a complete explicit support request sequence derived from these actual
helper requests and the unchanged eight authored spec steps, including both
language cycles, through `Scenario.dispatch`, then inspect `result()`.
This can expose local matching/state/order/minimum defects without a VM. Do not
set counts directly, visit every route merely to satisfy minima, invent omitted
steps, or relax constraints. Any missing obligation needs an authored caller or
an explicit remaining evidence gap. A passing replay proves that sequence's
consistency; it does not prove browser emission, navigation or lifecycle.

Run those focused commands against one new shared prepared output when changed
inputs require it, binding actual product/dependency and generated bytes. Reuse
unchanged preparation and prior valid helper evidence; do not repeat baseline
reproductions or generation reproducibility. The 0074 dispatcher/helper probes
took roughly 60/261ms and 0075 less than a second; a complete replay should be
small but has no measured cost yet. Any needed generation remains uncertain,
lead/runtime-owned work. Same-drv metadata drift stays valid-current with no
preflight reuse absent original bytes; no historical reconstruction.

Next observable milestone is the coherent candidate's focused helper/dispatcher
and diagnostic checks, followed by normal hooks, coherent history and affected
independent review. The next native scope is only `webui#support-pages` and
`webui#incident-escalation`. Retain the passing wire result/input and unaffected
backend/descendant proof; do not replay them without changed relevant inputs.
The other 17 browser scripts remain pending. Native duration and speedup remain
unproven. Continue the existing first-completed-failure escalation while the
same watcher observes the original command; 0027 already exercised that reporting
path, so no reporting-only test is required. No execution is authorized by this
design record; lead owns source and operation release.

## Current follow-up 0106: complete VPS info consumer checks

0078 is accepted/terminal. Source is held at published
`e39ff2a620f8c1f8364ee50f927c348070ecc606`, tree `2822d238…`.
Accepted [0104](p4-evidence.md#0104-incident-escalation-post-create-diagnosis-after-operation0031)
proves the incident post-create info read rejects an actual product include
string. Owner2's independent 0103 proves the same omission in the support user's
info read. Both are finite scenario defects; neither establishes the cause of
all rejected requests. [0105](p5-evidence.md#0031-terminal-accountingcurrent-input-reconciliation-0105)
confirms failed0031 accounting/current inputs, with metadata identity drift and
`preflight_reuse:false`. Preserve0030's narrower checks and original evidence;
do not reconstruct historical metadata or infer a signing-key-only difference.

**Sufficient independent release:** proposed owner3 owns
`tests/playwright/webui/lib/mock/scenarios/incident-escalation.cjs`: add only
`node__location__environment,user,os_template,user_namespace_map` to the existing
per-row101/102 include alternatives. Existing variants, methods, query/body
constraints, roles, counts, order and browser assertions remain. No product,
locator, metadata, permission or shared-helper correction follows from0104.
This source/check package can start on lead allocation without waiting for0103.

Owner2 retains `lib/mock/scenarios/support-pages.cjs` under the same WebUI tree:
add that exact alternative only to `support.vps`. It also owns
`specs/support-pages.spec.cjs`: at the existing user info navigation around103,
use exported `gotoVpsDetail(page, s.vps.id)` and assert
`expect(await detailValue(page, 'Hostname')).toBe(s.vps.hostname)` before the
unchanged zero-new-incident-link assertion. The helper already checks the
`VPS #<id>` heading and performs the same single navigation. The actual details
title and Hostname table row are existing UI conventions. This closes the
demonstrated false positive where an Action failed page satisfied only an
absence assertion; it neither weakens that assertion nor proves backend access.
These stable support corrections are independent of the unclassified nine
rejections; lead allocates them within owner2's current work.

Regression additions belong in existing `lib/mock-session.test.cjs`, without a
new test framework: exact incident101/102 and support101 positives, preservation
of prior include variants, and unknown include/query/method rejection. Sequence
this shared path explicitly: owner3's incident addition first, then path release
to owner2 for support; disjoint scenario/spec edits may proceed independently.
No owner edits the other's scenario or product helpers.

**Faithful cheap check:** extend the existing disposable PHP/HaveAPI-to-Scenario
probe to include the actual complete `pages/page_adminvps.php` with
`action=info`, normal owning helper/template includes and finite authenticated
context. Exercise incident admin102 after the unchanged authored create request
has passed strict dispatch, and support user101. Use current role metadata and
real packaged client/rendering functions; do not replace product helpers or
stop at the first extracted `vps.find`. Require return through the complete
info renderer, meaningful VPS heading/Hostname output, no new warnings/error
render, and every emitted request accepted by the owning strict Scenario. Keep
the recorded library startup deprecation distinct from rendering warnings.
The support check also retains the absent new-incident link. Read-only route
regressions cover saved101; this is not a whole incident-journey claim.

Bind relevant actual source/dependency and candidate scenario bytes using the
existing equality/probe machinery. Do not set state/counters directly or add
unobserved requests just to satisfy minima. Inspect result counts/rejections;
unreached later journey obligations remain explicit, not relaxed. Update the
support modeled info step from the old pool include to the actual emitted
request, preserving the original163-step evidence as historical. A complete
renderer can emit additional real reads: stop at the first demonstrated missing
action/row/query and return that exact boundary to design/lead, rather than
repairing unrelated domains. Expected no-guest cost is seconds to minutes;
full-renderer cost and success are not yet measured. Source syntax and focused
existing regressions accompany the owner package, not another VM diagnosis.

**0112 maintenance-window clarification:** accepted0108 crossed the corrected
read and14 strict GETs, then stopped at the actual info page's `windows->first()`
on the empty authored list. Full renderer return/heading/Hostname remain
unproved. Owner2 may receive the following shared-helper correction within0109;
owner3 does not edit `support-pages.cjs`.

Replace only each `vps.<id>.maintenance` empty response in `supportVpsReads`
with seven separate, deterministic rows ordered by `weekday`0 through6. Each
has exactly the declared values `weekday` (integer), `is_open: true` (boolean),
`opens_at: 0`, `closes_at: 1440` (integer minutes), plus normal wire metadata.
This is an explicitly synthetic all-week window, consistent with the real API
resource/model/spec seed and the existing VPS fixture's daily-window convention;
one dummy row would leave the real weekly form incomplete. Use per-parent row
identity: synthetic `windowId = vpsId * 10 + weekday + 1`, and row
`_meta: { resolved: true, path_params: [vpsId, windowId] }`, following the current
resource's `Show.resolve` parent/model-row identity convention. Keep `weekday`
separate; do not add an undeclared `id`, `open`, `close` or VPS association field.
The collection envelope has `total_count: 7` and `path_params: [vpsId]`.
These are finite read-response identities, not real database ownership or a
newly supported child lookup/update route. Preserve existing exact path/query,
GET method, min0/max100, request ordering and all other helper responses.

No action-descriptor addition is needed: the actual packaged
`ResourceInstanceList` constructs each item with the existing `index` action,
and this page reads only its four primitive output fields. The separate
resolved-Resource-association `show` requirement does not apply here. Keep
`vps.maintenance_window: ['index']` and existing role boundaries; no metadata
fallback, global permission promotion, product guard or warning suppression.

The complete direct helper inventory is support-pages (101),
incident-escalation (101/102), and security-advisories (101), all inheriting these
same finite reads. No misc consumer was found. Owner2's current exclusive
`mock-session.test.cjs` window owns the focused row/type/order/per-parent-path
and strict-query/method regression for these consumers; no other scenario file
needs editing for the shared data change. Security-advisories' browser proof
remains pending within the remaining17, not silently certified by inheritance.
Owner4's two diagnostic paths remain independent.

After owner2 freezes and sends the helper bytes, owner2 continues the complete
support user101 info check and owner3 resumes its stopped complete admin102
info check after the unchanged authored create. Require actual return through
the page, VPS heading/exact Hostname, all seven daily controls and unified
values, no new rendering warnings/error page, and accepted actual requests.
The support test's original absent-new-incident-link assertion remains after
the positive anchors. Preserve original0108 failure and unvisited minima;
stop and report the next concrete missing action/row/query without guessed
repairs. This is read-only preparation planning, not candidate success or
authorization to execute. New source/helper bytes require current-input binding
under the already settled preparation/review/runtime sequence.

Owner2's subsequent0109 stop is a separate unresolved input to this acceptance:
the actual user101 info renderer reaches `in_rescue_mode`, authored in the shared
row but absent from current user index/show output metadata (present for admin),
and warns in ResourceInstance before reaching maintenance windows. Owner2 made
no field/metadata correction and claims no completed render. The0112 finite
maintenance data does not resolve that role/typed-row boundary; preserve the
stop for lead disposition without inventing user permissions, dropping fields
or suppressing warnings. No additional diagnosis is part of0112.

**0115 role-response disposition:** this is an authored response/role-descriptor
mismatch, not a missing captured action/field or a demonstrated product defect.
Current `api/lib/vpsadmin/api/resources/vps.rb` declares `in_rescue_mode` in
status/all, but both Index and Show explicitly whitelist nonadmin output without
it. Retained0109 user metadata has49 parameters, versus58 in0108 admin metadata;
the captures agree with that source. `ResourceInstance::__get` performs its typed
lookup only when the raw response contains the attribute. With the field absent,
it delegates to `Resource::findObject`, which returns false for this non-action/
non-resource name. The current page's conditional therefore does not take the
rescue branch. The retained probe promotes the malformed-row warning to an
exception; normal PHP warnings need not terminate rendering, but tolerating or
suppressing this warning would hide the fixture mismatch. Keep that strict probe
policy. No actual product rescue behavior or backend authorization is proved by
these source observations.

The sufficient fixture-only boundary for lead release is owner2's existing
`support-pages.cjs` and current `mock-session.test.cjs` window. Keep canonical
`supportSeed().vps` and its admin representation unchanged. Only the existing
`support.vps` response selects a finite member copy using the established
synthetic user/admin request identities; no new route, count, matching, session
or permission rule. The member copy omits exactly the currently authored fields
that the real member whitelist excludes: `in_rescue_mode`, `autostart_enable`,
`autostart_priority`, `map_mode`, `info`, `remind_after_date`. The retained
admin-minus-user descriptor difference also contains `config`, `cpu_limit` and
`onstartall`, but the current row does not author them; do not add them. This
finite exclusion is source-required wire serialization, not deletion of fixture
state or removal of an assertion. Preserve every other value/reference and row/
envelope path identity. Attach the response callback to this existing route;
leave the general read helper, other responses and shared consumer data alone.
Do not add a generic metadata-driven filter that silently trims future mistakes,
borrow admin metadata, or use an unknown identity as privileged fallback. The
existing API/client schema is unchanged; no export or generated-client work is
triggered by this test-only disposition.

Owner2's focused regression must bind that exact exclusion set to real current
user/admin output declarations, prove the member response omits it, the admin
response and canonical row retain it, and existing strict route/count/query
contracts remain. This is a bounded check of these role differences, not a claim
of complete schema validation for every scenario response. The next faithful
consumer check is the already prepared complete actual user101 info page with
this response and the independently released0114 maintenance rows, unchanged
current user metadata, real client/helpers/templates and warning-as-error policy.
Require full return, exact heading/Hostname, the original permission-absence
assertion and seven daily controls; all emitted calls still use strict dispatch.
Stop at a new evidenced boundary. No probe was rerun in0115 and complete rendering
is still unproved. Preserve the original0109 result and reuse unchanged admin
proof only within its actual input scope. This cannot explain the historical
nine rejections or the second incident failure entry.

The second incident rejection and support's nine rejections remain unknown;
28 incident minima followed abort and are not28 separate defects. Owner2's0103
is terminal; its concrete evidence gap is addressed by the separate0110 brief
and owner4's0111 allocation below. Guest trace paths alone are not retained host
artifacts. That diagnostic change does not hold these settled source boundaries.

After coherent fixes/normal hooks and committed affected independent review,
bind one fresh prepared output where inputs changed and repeat the affected
complete-consumer checks against it. The next browser scope remains exactly
support-pages and incident-escalation when their supported corrections and any
necessary diagnostic boundary are ready. Preserve passing wire/backend/
descendant evidence;17 other browser scripts remain pending. Single-notification,
navigation, later policies and whole-journey teardown still require browser
proof. Keep first-completed-failure escalation while the same watcher continues;
there is no elapsed-time qualification gate or passing speedup claim. This
design record authorizes no source edit or execution; lead owns allocation and
runtime release. Test-fixture corrections have no deployment/schema change;
recover by reverting the owning test patch with original failed evidence intact.

## Current follow-up 0110: safe rejection provenance

0106 is accepted and released to owners3/2. Accepted
[0103](p2-evidence.md#completed-support0031-diagnosis0103-reached-ui-rejected-traffic-unresolved)
establishes the remaining evidence gap: nine support failure entries and the
second incident rejection cannot be attributed from retained logs. They are not
known to be nine calls, retries or missing minima. Preserve0031's failed outcome,
current-input evidence and `preflight_reuse:false`; no historical reconstruction.

**Sufficient independent package for owner4:** edit only
`tests/playwright/webui/lib/mock-api.cjs` and `lib/mock-api.test.cjs` in the same
WebUI tree. Add safe structured provenance where each existing failure entry is
recorded, and extend the existing `verificationSummary`. Controller/ journey
already propagate that summary to the visible outer AggregateError; their source
does not need changing. Their cleanup tests remain unchanged in
`mock-session.test.cjs`, whose owner3→owner2 window is preserved. Owner4 can test
new controller/outer-summary propagation from its own existing mock-api test
file using the current in-memory request harness, without opening a listener.

Each appended failure gets one `rejectionDetails` entry, in failure-entry order:
positive integer ordinal, stage (`dispatch`, `preflight`, `transport`), a finite
category, optional allowlisted HTTP method (unknown becomes `OTHER`), and any
already-evaluated authored candidates. Candidate fields are only route `id`,
finite category and numeric `min/max/count` at rejection. IDs come from validated
scenario route objects, never requests or exception text. Categories describe
the failing existing check, not a guessed domain cause:

| Stage | Categories from the owning control flow |
| --- | --- |
| dispatch | parse, route, candidates, response; candidate mismatch: query, body, headers, state, maximum, order |
| preflight | origin, allowance, headers, route, query |
| transport | url, read, dispatch, response |

Record the current check before invoking it; never parse `error.message`, rerun
predicates, change matching order or add a second matching engine. For several
method/path candidates, retain each first mismatch only when none is accepted;
an earlier candidate miss followed by a match is not a new rejection. A response
failure records the selected route without undoing its existing count/state.
Early parse/origin/transport failures may have no candidate; do not invent one.
Transport failures still count separately when the existing path appends them:
the ordinal counts failure entries, not unique requests. Keep existing status,
private failure result, cardinality/order, preflight allowance and cleanup
semantics unchanged. No new endpoint or authorization behavior is introduced.

The visible summary validates enums, ID syntax/length (existing80-character
limit) and nonnegative safe integer counts. Show at most10 rejection entries
and10 candidates per entry, preserving order, with explicit omitted counts.
Retain the complete existing failure/count verification regardless of display
limits. Keep `rejected` as the existing total and prove one structured entry per
newly recorded failure. The new fields are additive when structured provenance
is present; older/synthetic summary inputs without it keep their current shape.
Missing/malformed provenance must never turn a failed result into success.
Do not print scenario names, raw errors/messages, values, queries, URLs, bodies,
headers, tokens or state; method is a fixed enum, not copied arbitrary text.
Use this same sanitizer for fixture verify stdout and controller outer errors.

**Focused quick proof:** extend the nearest existing classification and
secret-sentinel tests for parse/no-route, candidate query/body/header/state/max/
order mismatch, later-candidate success, response failure, preflight rejection
and server transport failure. Exercise the latter with the existing synthetic
Readable/server request harness. Verify one-to-one failure/detail accounting,
bounded display/omissions, invalid-field filtering and no secret sentinel from
any request/error/state field in serialized visible output. Pass an actual safe
result through MockController verification and the existing outer-error helper;
prove details remain visible, original errors retained and reset still attempted.
Existing journey tests retain verify→reset→dispose and cleanup-failure coverage;
no shared test edit is needed. These are existing Node no-guest checks, expected
seconds; their result and final changed-input binding remain owner evidence.

An artifact collector is not the smaller fix: no current host export is known,
and copying a trace/private verification response risks retaining unrelated
request data while still requiring classification.0031 already proves the outer
safe summary reaches the native failure log. Failure-evidence acceptance is that
the next legitimate affected failure identifies its stage/category, authored
candidates/counts when known, and omitted totals there. It need not expose raw
values or automatically establish the domain root cause; unclassified entries
remain explicit. No reporting-only guest campaign or historical replay is needed.

Lead may release this package independently of the two domain fixes. After all
intended fixes, normal hooks, coherent commits and affected independent review,
use changed-input preparation and the same support-pages/incident-escalation
browser scope. Preserve prior wire/backend/descendant proofs and17 pending
browser scripts. First completed failure is escalated while the same watcher
continues; diagnose the newly exposed boundary from its real evidence. No clock
gate, source execution or runtime release is authorized by this design record.
There is no production/schema change; retain original failed evidence on revert.

## Current follow-up 0130: incident locale contract and private rejected paths

0115 is accepted/terminal. Source remains held at reviewed/published
`6be0a4535e9f03d891383d223c600d744e7fc56d`, tree `2bd42ba3…`. Accepted0128
establishes0035's exact two failed scripts/one parent/attempt0, quiescence and
complete0033 input equality, including all15 preflight receipts:
`preflight_reuse:true` is supported. Preserve the immutable monitor's INCOMPLETE
report separately from the completed source execution. The unresolved evidence
is the rejected GET endpoints, not accounting or input drift. Accepted
[0127](p2-evidence.md#completed-support0035-diagnosis0127-eight-unmatched-gets-paths-unavailable)
and [0129](p4-evidence.md#0129-completed0035-incident-locale-boundary-and-retained-gaps)
record eight support and two incident dispatch/route/GET rejections without
candidates. They do not identify distinct endpoints, callers or chronology.

**Sufficient independent incident package for lead allocation:** owner3 owns
`tests/playwright/webui/lib/mock/scenarios/incident-escalation.cjs` and the
incident regressions in existing `lib/mock-session.test.cjs`. Add only the real
member `language.index` and `user.update` descriptors, preserving existing
language.show/user.show/available_ips and admin contracts. Existing shared
languages GET and incident.member GET already supply the finite reads; do not
duplicate them or promote actions globally. Add two exact own-member PUT
obligations at `/v7.0/users/2`, CS then EN, each min1/max1, no query/extra fields,
member identity only and EN after CS. Mutate the existing shared userRows[2]
language reference to the authored resolved CS2/EN1 row so later current/show
reads observe persistence. Keep all other writes admin-bound: the existing
blanket non-GET header assignment must not overwrite these two member bindings.

The actual current PHP client `coerceTypedValue('Resource', …)` returns an
integer ID before namespaced JSON encoding. The source-derived bodies are
`{"user":{"language":2}}` and then1, not a string ID or code. Require the actual
client-emitted bodies in the faithful check below before accepting this contract;
do not use the shared string-coercing submitted predicate to accept unrelated
wire types. Negatives cover string/code/other IDs, another user, extra fields,
wrong method/query/identity, EN before CS and repeated writes, without mutating
state or relaxing other obligations. This models authored UI persistence, not
backend authorization.

Set only `incident.report.retired` to min1/max1: the unchanged spec visits it
once; later references assert links and never navigate to it. Preserve all UI
assertions and every other minimum/maximum. A partial failed journey must still
fail; do not reset counters, call every route or erase rejected requests to
manufacture completion. These two source-proven omissions do not explain either
unmatched GET, and support receives no guessed route correction.

**Faithful cheap acceptance:** reuse the existing disposable full-page PHP /
real HaveAPI / strict Scenario transport with current prepared role/locale
metadata and relevant product/dependency equality. Exercise the real logged-in
`Lang.change` path, including CSRF, session language, setLanguage/setup(true),
language.list, own-user show/update and real redirect/exit. Use owned session
storage and separate invocations as needed for that exit; do not replace the
product language helper or stop at extracted persistUserLanguage. Capture actual
finite emitted requests privately, prove the numeric PUTs, typed response and
subsequent own-user/current readback. Render the complete member102 info page
in EN and CS with positive VPS heading/Hostname and localized navigation anchors,
then the actual CS policies page and its EN return path: the authored EN click is
on policies, not info. Retain all current policy visibility/count/absence checks,
and the established strict rendering-warning policy. Use genuine prior authored
create/policy effects rather than directly editing scenario state. Check both
real return pages and meaningful text, not just metadata/property availability.

Focused Node regressions and this no-guest consumer proof should cost seconds
to minutes excluding preparation; no new timing target is asserted. Preserve
unvisited journey minima explicitly. Stop at a demonstrated new role-row,
action, query or rendering defect and return that exact boundary; do not borrow
admin metadata, suppress warnings or broaden matching. Bind one newly prepared
output after source inputs change and rerun these affected checks against it
before acceptance; unchanged wire/backend/reproducibility proof is not replayed.
Shared mock-session edits belong exclusively to owner3 for this package; any
later owner2 change needs explicit path handoff. The private evidence package
below uses separate files and does not hold this incident source/check release.

**0133 incident member-row disposition:** accepted
[0131](p4-evidence.md#0131-frozen-incident-locale-sourcequick-and-member-render-stop)
freezes incident source `ff86c2f4…` and shared tests `127589e9…`. Two focused
tests passed, but complete member102 EN rendering stopped after seven authored
setup mutations and one accepted info GET, with zero rejections. The typed
client's in_rescue_mode warning is a malformed fixture response, the same
boundary as0115; it is not missing member authority or an unknown-GET diagnosis.

Immediate source and retained actual yczd role-descriptor inspection establishes
the exact top-level authored-minus-member set for both saved101 and created102:
`in_rescue_mode`, `autostart_enable`, `autostart_priority`, `map_mode`, `info`,
`remind_after_date`, **`incident_warning`**. The first six are declared for admin
but excluded by the real member Show/Index whitelist. The seventh is inherited
fixture data absent from both current descriptors; it is not the real
`incident_warning_count`. The incident additions `incident_warning_count` and
`incident_stop_threshold_count`, and existing `incident_enforcement_enabled`,
are declared member outputs and must remain. Thus copying support's six-field
set would leave an extra undeclared member field. Do not add the three other
admin-only descriptors config/cpu_limit/onstartall, which these rows do not
author. This comparison covers these top-level responses only, not a global
schema audit or certification of every nested/admin field.

**Sufficient owner3 continuation for lead release:** only change the values
returned by existing `incident.vps.101` / `incident.vps.102` GET routes in
`incident-escalation.cjs`. For the established member identity, make a fresh
shallow copy of the current canonical row at response time and omit exactly the
seven named fields. Admin gets its unchanged canonical representation. Use the
existing authored Bearer / x-haveapi-oauth2-token identity convention; missing
or unknown identity must not select privileged output. Preserve row/envelope
path_params and every other field/reference. A precomputed member snapshot
would lose later created hostname or enforcement changes: read the live row on
every response. Keep canonical saved/created rows, admin create/update responses,
policy state, routes/includes, all counts/order, role/action descriptors and
browser assertions unchanged. Do not edit supportSeed/supportVpsReads, other
responses, product/client code or metadata; no generic/recursive field filter,
warning suppression or permission promotion.

The shared `mock-session.test.cjs` window was released by0131 and is available
for lead allocation back to owner3. Focused regression covers both101/102 under
member/admin identities: the exact seven exclusions agree with current real
member declarations; all other fields/path identity survive; canonical/admin
data stays unchanged; genuine create/permission callbacks remain visible in
subsequent member reads. Include unknown-identity and unchanged strict
query/method rejection, retaining the already passing locale/retired tests.
Owner4's capture0132 four paths are disjoint. No new framework, fixture capture
or source generation is part of this finite correction.

Continue the existing frozen0131 consumer with only the corrected scenario
bytes rebound; reuse its42 product/dependency equalities and actual metadata
where unchanged. Reapply the same seven genuine authored setup effects in a
fresh scenario, without assigning counts/state, then require complete member102
EN info return with heading/Hostname and strict accepted requests. Continue the
already required actual Lang.change/CSRF/reload/list/show/numeric PUT/readback/
redirect, member102 CS render and CS-policy→EN return checks above. Preserve the
original warning/result and33 unreached minima; this design is not a consumer
pass. Stop at a new concrete boundary without speculative fixes. Later fresh
prepared-output binding, hooks, committed affected review and the independent
unknown-route capture gate still precede browser execution. No backend/wire
replay, metadata promotion or public/private evidence rule changes follow.

**Private evidence package for lead allocation to owner4:** no host-retained
request journal/private verify response or supported historical trace recovery
is established for0035. Owner4 confirms the retained test-runner.log has only
the safe outer summary. Do not search/mount/restart old guests or assume their
trace paths are host artifacts. Existing0110 provenance remains useful, but a
route rejection with no candidate now requires the request pathname privately.

The smallest sufficient source boundary is `lib/mock-api.cjs`,
`lib/mock-controller.cjs`, existing `lib/mock-api.test.cjs`, and
`tests/suite/webui-mock.nix`. Owner4 owns these four paths independently of
owner3's scenario/shared-session-test window. Leave mock-journey, product PHP,
scenario matching, generated metadata, runner libraries and public-summary
fields unchanged. Use the existing source-keyed prepared output, not new
committed generated fixtures or a separate capture service.

At the existing recordRejection call sites, associate the parsed pathname with
that exact failure ordinal. Keep it private in the verify result; unavailable
or invalid URLs have no pathname. Do not zip result.requests to failures:
preflight/transport records differ, and a response failure can produce multiple
request records. Preserve stage/category/method and original failure accounting,
including separate transport entries. Public verificationSummary must continue
to select its existing fields explicitly and omit pathname and scenario.

MockController's existing verify-response boundary writes a small private
receipt before checking status/throwing and before reset. Bind it to the
successfully begun scenario, a fresh begin identity, current prepared-suite
identity, rejected total and original ordinals/stage/category/method. Record at
most100 rejection entries and512 pathname bytes per entry, with explicit omitted
and redacted counts; complete verification remains uncapped. No raw failures,
messages, requests array, query/fragment, authority, headers, body, token, state
or description values enter the receipt. A mismatch with the controller's begun
scenario is incomplete evidence, not a fallback to an older receipt.

Path privacy needs more than removing the query. Keep only the versioned API
pathname; redact opaque parameter/unknown components and auth/token paths.
Use literal path components of the current prepared API action descriptors as
the finite vocabulary, with decimal fixture IDs retained; nonnumeric parameter
positions stay redacted even if their text resembles a known resource name.
This is diagnostic path formatting only, never a request acceptance rule or a
second source of action permissions. Read the existing prepared descriptions;
do not persist a generated path catalog or add new metadata. An ordinary missing
authored GET whose path is present in those descriptions must retain enough
resource/child/ID context to identify the endpoint. Unknown/invalid/redacted
paths remain explicitly incomplete; do not infer their hidden content. Private
files and public output both exclude credential sentinels, including a sentinel
inside a path segment. Only the private file contains the resulting method/path.

**0135 redacted-path correlation clarification:** descriptor formatting alone
does not guarantee useful identification of the observed unmatched GETs. Nothing
in dispatch/route/candidates[] establishes that their path is versioned API or
appears in a descriptor. Retain the formatter/privacy boundary, and add one
private opaque pathname fingerprint to each available rejection entry before
formatting. This is a sufficient small extension of owner4's existing0132 four
paths, subject to lead acceptance; incident0134 remains independent.

Owner4 confirms0132 already exposes the full parsed pathname at the private
controller serialization boundary and records a fresh `begin_id` UUID on each
successful begin. Use that existing identity as a per-begin salt, with a
versioned fixed algorithm: SHA-256 over UTF-8 bytes of
`"vpsadmin-fixture-path-v1\0" + beginIdentity + "\0" + pathname`, where the two
`\0` markers denote actual NUL separators. Hash the exact parsed URL pathname
used by dispatch, including percent escapes; never decode, case-fold, strip
components or truncate it first. Method remains its separate validated field.
Apply equally to descriptor, opaque, auth and non-API paths, even when their
display is entirely redacted. Hash at most16384 pathname bytes; invalid/missing
or longer input gets an explicit unavailable reason, not a prefix digest. Query,
fragment, origin and all other request data are excluded. The fingerprint is
64 lowercase hexadecimal characters; its format identifier and existing begin
identity suffice for offline comparison. No extra salt/key file, persisted
catalog, permission source or transport change is needed.
Keep existing redacted pathname/`complete:false` semantics: a valid digest adds
correlation evidence, not an identified pathname or a complete capture claim.
The incremental implementation can stay in the existing controller and its
mock-api tests within owner4's four-path allocation; no new engine/transport
input is necessary. A script-wide salt is deliberately not introduced.

This gives equal fingerprints for the same normalized pathname within one
begin, and distinct fingerprints for different pathnames with ordinary SHA-256
collision resistance. Separate begin salts intentionally prevent direct
cross-scenario/run correlation; a concrete source-derived candidate can be
normalized with the same URL pathname semantics and hashed with each receipt's
begin identity for comparison. Query variants of one path intentionally match.
The digest cannot recover an unknown pathname, identify its caller, or prove
why it was requested. It is not encryption or anonymization: someone with the
private receipt can test guesses, which is the intended candidate comparison.
Keep identity/digests private under the same0600/0700 retention; none enters
public summaries, logs or uploads. No raw path secret enters the receipt, including
when it appears in a redacted/auth segment. Do not claim every future rejection
will now be diagnosed or retrospectively identify0035's eight/two entries.

Extend the already required no-guest capture proof, without a new campaign:
include two different valid non-API paths whose formatted values are identical
redaction, and two opaque/unknown-component paths as well as the existing two
descriptor paths. Verify distinct fingerprints, repeated-path equality within
the same begin, an exact source-candidate match/nonmatch, and separation across
fresh begins. Include a secret sentinel inside a path, query-only changes,
invalid/oversize input and receipt survival after reset. The private file must
exclude raw sentinels while carrying the fingerprint; public output must exclude
both sentinel and fingerprint. Bind every digest to the original rejection
ordinal/scenario and preserve limits, full verification, failure status and
cleanup. Passing only the two descriptor-path cases is insufficient for the
next browser gate. Actual host transfer remains first observed in the next
legitimate affected run under0132; no new runtime/search authority follows.

Use one fresh private guest file per script invocation, outside Playwright's
output/trace directory: a0700 directory and0600 bounded JSON-lines receipt,
selected by `VPSADMIN_FIXTURE_PRIVATE_RECEIPT` (an absolute file path). Append distinct
begin/verify records without overwriting earlier failures; bound total bytes
and report incomplete capture if exhausted. Configure this only for the actual
Playwright command, so the preceding Node self-tests cannot consume its receipt.
When unset, ordinary direct Node/controller use keeps its present behavior.
The existing local test-runner entrypoint supplies it automatically through
webui-mock.nix, with no user preparation or external collector prerequisite.

Host retention is an explicit part of that same wrapper, in an ensure block
after the Playwright command, even when it fails. The pinned runner's public
`fixture.pull_file(guest_file, preserve: true)` returns a host pathname via
OsVm::SharedDir. Read-only inspection establishes that API; it does not prove a
transfer occurred. SharedDir is removed by machine destroy, so immediately
copy the returned file into an owner-only host temporary directory outside it,
with exclusive0600 creation. Print only that generated host artifact location
and capture status in the existing runner log, never receipt contents. Keep the
private copy out of public CI uploads, ordinary Playwright attachments and Git;
owner4 records its actual path/hash/permissions and native script/attempt/input
binding in the existing private runtime packet. Local and hosted executions use
the same wrapper; hosted retention, if needed, must use restricted access rather
than silently attaching the private payload to a public Actions artifact.
No runner modification or private lifecycle helper is needed. No historical
extraction or new guest execution is authorized by this design inspection.

Capture/read/transfer failure preserves the original failing status and always
attempts existing verify/reset/dispose cleanup. Report only a bounded generic
capture-unavailable status, never filesystem/parser error messages containing
payload data. An otherwise passing test with required capture failure is not
accepted as diagnostic proof. Host loss or an unreachable guest can still leave
no receipt; retain that explicit limit and all original evidence.

**Quick proof and runtime gate:** owner4 extends the existing in-memory server /
controller tests plus disposable private-file checks. Send two unmatched GETs
with different real API paths absent from the scenario routes, interleave a
successful request and a preflight/transport failure, then verify/reset. The
private receipt must preserve exact ordinal/scenario binding and useful paths
after reset; the public summary stays path-free and the scenario still fails.
Cover response double-recording, success/reset/capture failures, malformed and
oversize input, repeated begin isolation, byte/event limits and credential
sentinels in every excluded field/path. Existing cleanup tests still prove
verify→reset→dispose; owner4 can use its own test file without shared-test edits.
Exercise the wrapper's ensure/copy logic with a disposable fake transfer result
and an injected original failure, proving0600/0700 host retention and original
failure preservation without guests. Static binding to the pinned public
pull_file implementation complements this check; actual guest-to-host transfer
is first observed in the next legitimate affected run, not a reporting-only VM.

Unknown-route capture proof is a gate before that run. After complete source
fixes, normal hooks, coherent commits, affected independent review and current
prepared-output consumer/capture checks, the smallest next browser scope remains
support-pages plus incident-escalation. Escalate the first completed failure
with its private receipt while the same watcher continues. Missing/invalid
receipt blocks another blind rerun and returns the concrete capture boundary to
owner4. Do not attribute the historical eight/two rejections retrospectively.
Then continue the remaining17 browser scripts and accepted hosted full
qualification; no repeated wire/backend/descendant/preparation campaign is
required solely for these test corrections. Preserve all earlier passing proof
within its inputs and scope, and retain every real assertion/other obligation.
No complete browser qualification or speedup is yet established. There is no
production/schema/deployment change; reverting the owning test patch retains
the failed runs and any private receipts. This design-only package launches no
check/runtime and grants no source, publication, integration or cleanup action.

## Current follow-up 0141: align before fresh preparation

**Recommendation:** align the feature before executing any new preparation or
focused04059 browser run, then use one aligned preparation for the two repaired
scripts, remaining17 and hosted bootstrap. The clean repaired head is
`040592322f7e52000e3d8923c8ec7bbbc933b979`, tree `a319f01d…`, on original base
`8df386af…`; the lead's fetched master snapshot is
`9b913695f58789a5d6cf1e10f2b587e101e696fc`. This is a timing recommendation,
not authority to rebase, publish or integrate. Current0137/0139 authoring and
accepted0140 review retain their immutable04059 scope until lead releases their
successors. No current recipe is silently retargeted.

The upstream delta is exactly two inspected commits:

- `31586a34…` changes libnodectld's cloud-init installation command to attempt
  index refresh on Debian/Ubuntu, Alpine and Chimera while preserving fatal
  installation failure. Its new component spec covers the four distributions'
  refresh/install status combinations. These two files are outside the prepared
  browser suite's explicit fileset and do not implement mock-browser behavior.
- `9b913695…` updates only mime-types3.7.0→3.7.1 and
  mime-types-data3.2026.1103→3.2026.1129, with gem hashes, in the API, client and
  download-mounter packaged lock/gemset pairs. HaveAPI, PHP/Composer, flake pins,
  API declarations, migrations, fixture generators and authored scenarios do
  not change in these commits. No schema export/client generation is justified
  by this declaration-neutral delta.

`tests/webui-prepared-suite.nix` explicitly includes the API lock/gemset in its
source fileset and uses that package's default/test/development bundlerEnv.
Thus alignment changes both producer source and dependency identity even if
rendered HTML or description semantics happen to stay equal. API/supervisor
runtime bundles also consume that gemdir; the client and download-mounter have
their own changed bundled inputs. In addition, packages/source copies the
repository and stamps the revision, and the fixture's packaged WebUI is imported
through that source. Unchanged PHP text does not establish an unchanged package
or fixture closure. Actual aligned store paths/cache hits require later normal
evaluation/realization; none was performed here. The flake/kernel input is
unchanged, so a surprise local kernel compilation remains a stop/investigate
condition, not an expected alignment cost.

A04059 focused run would still be useful as evidence of those old inputs. No
concrete need to isolate the repair on old MIME dependencies has been shown,
however, and its generation/closure/guest work would precede another known input
change. Do not incur that duplicate preparation or run a comparison campaign.
Retain0131/0134's real helper/locale results,0132/0136 capture/privacy/transfer
controls, normal-hook results and0140 review as scoped evidence. Pure unchanged
source logic and known failure diagnoses remain useful; old prepared identity,
wire/backend/descendant results and old native accounting do not certify new
dependency inputs. Reuse tests only within their demonstrated source/dependency
scope, never by SHA/tree equality or semantic expectation alone.

**Sufficient next package boundaries for lead allocation:** owner0 can own a
short exclusive feature-history window once owners2/4 have frozen their current
authoring handoffs. Preserve old heads/receipts, the original base and recovery
refs; replay the coherent feature series on the selected fresh upstream head.
No feature commit touches the eight upstream paths, so textual conflict is not
expected; actual replay/patch equivalence is still unproved. Require the exact
old/new range-diff or patch equivalence, complete series/tree comparison,
unchanged feature-owned hashes and explicit conflict/no-migration disposition.
A conflict or materially changed patch returns to its owner instead of a guessed
resolution. Keep upstream commits as inherited baseline, without copying their
dependency changes into a new feature update stream or merging into master.

Then owner2 refreshes the existing preparation recipe/source-contract binding
to the new exact head/tree and current packaged inputs; owner4 refreshes its
existing launcher against that handoff. Preserve04059 recipes and results as
historical, including protected old lock/raw identities, rather than weakening
guards to accept both. Update expected head/base/tree/guard and generated-input
identities through their owning contracts. Keep source operations, recipe
authoring and runtime release sequenced; no overlapping index/history writes.

Minimum follow-through is normal required hooks and source/recipe guard checks,
the new focused cloud-init spec in its declared component environment (or
already retained exact-input evidence), and the existing selector/accounting
quick checks affected by the new baseline/recipe binding. The libnodectld spec
already fits its component spec glob; package paths already trigger the shared
environment policy. Do not add a native case ID or an unrelated selector audit.
Have the same retained reviewer assess the aligned range and affected baseline/
dependency interactions after quick checks/commits. Preserve0140's unchanged
findings/lanes; avoid a complete domain rereview. The baseline includes a real
cloud-init behavior change, so do not claim automatic mechanical-review reuse
merely because the other commit is a generated dependency update. Lead owns the
applicable review/reuse decision and publication of the feature branch.

After that review, execute one normal aligned preparation: actual current
metadata/auth manifests, Node/parser checks, required real login/support/full
member locale consumers and actual fixture-toplevel closure binding. Old
producer-input equality cannot be asserted; no double fresh reproducibility
generation is needed solely because an unchanged generator gets new gems.
Existing recipe proof and protected old artifacts remain intact. Historical
0033 preparation took245s; this is context, not a prediction for current cache
availability. Quick component work is expected to be seconds/minutes outside
dependency setup; generation/closure cost remains unmeasured on the aligned
head. Do not add a new measurement campaign.

Proceed with the two affected browser scripts and first real private host-copy
proof, then remaining17 and the accepted manual full hosted qualification. The
hosted full run supplies current wire, exhaustive backend and component evidence;
do not repeat full local backend/descendant/wire campaigns before it. Every old
pass retains its old scope and every original failure remains recorded. Preserve
first-completed-failure escalation, strict capture/input binding and no clock
gate; no speedup or complete qualification is claimed yet.

The9b913695 snapshot is the latest fetched fact supplied here, not a promise
that master will remain fixed. Lead performs the normal fresh upstream check
when releasing alignment/publication and reassesses any additional delta.
Do not restart a running valid campaign solely because time passed or an
unassessed ref moved. Further integration still needs explicit user authority;
this package changes only this design record and launches nothing.

## Current follow-up 0145: strict inventory JSON parsing

0141 is accepted/terminal; aligned head `a6d322a6…`, tree `13a37442…`, base
`9b913695…` is committed/clean. Owner0's retained selector quick run reports
42 tests/466 assertions with one failure: duplicate case `one` is overwritten
before validation reports missing test_name. Accounting37/374 and the real
inventory check passed in their recorded scope. The inspected worktree/root
dependency environment used JSON2.21.2 both bundled and unbundled; this did not
establish the plain CI consumer's default JSON version. **0153 below supersedes
this section's parser/environment recommendation**, preserving its recorded
results and duplicate-rejection requirements. No fresh preparation/browser run
had started at this checkpoint.

**Sufficient owner1 source/test package for lead release:** edit only
`tools/ci_inventory.rb` and `tests/ci-selection-test.rb`. Parse inventory with
`JSON.parse(File.read(@path), allow_duplicate_key: false)` and ordinary Hash
objects; remove the now-unused UniqueKeys subclass/object_class option. The
installed gem's public documentation (`lib/json.rb:141–155`) explicitly provides
this option and JSON::ParserError behavior. Its parser checks duplicate decoded
keys itself; the current Hash#[]= override is not a reliable parser hook. Use
that supported per-call behavior, without a new parser, lexical pre-scan,
global setting/monkeypatch, dependency pin or permissive fallback.

Preserve all inventory validation, schema_version1, required fields, identities,
operation/layer/core rules, discovery and selection semantics. The existing
JSON::ParserError/KeyError rescue still exposes CiInventory::Error with the
`invalid CI inventory:` context; the existing CLI still reports qualification
failure and exits2. Duplicate diagnosis now uses the parser's `duplicate key`
and offending key, rather than the obsolete subclass's literal wording
`duplicate inventory key`. Do not parse/rewrite the gem's human error text to
recreate that wording or depend on exact line/column formatting. This is a real
parse-time rejection change, not an expectation-only repair.

Extend the existing inventory tests with otherwise schema-valid JSON containing
duplicate case names, a repeated root schema key, a repeated nested record field
and escaped-equivalent names such as `one` / `\u006fne`. Cover both identical
and different duplicated values. Require CiInventory::Error, parser-error cause
and a duplicate/key diagnostic, so missing-field validation cannot satisfy the
regression. At least the repeated-case test must use two individually valid
records that would otherwise silently change the inventory. No fixture should
depend on a generated Hash retaining duplicate keys; author these JSON inputs
as literal text.

Retain a valid inventory positive and a positive with repeated property names
in separate case objects, which are not duplicates within one object. Keep
malformed JSON, missing required keys, unsupported schema version and existing
invalid-classification guards, asserting their existing failure classes/context.
No blanket assert_raises-only substitute, warning suppression, schema weakening
or coverage deletion is acceptable. Tests exercise CiInventory itself, not a
mock expectation that JSON.parse received an option.

Quick acceptance is the existing complete selector suite, real
`tools/select_ci_tests.rb --check-inventory`, touched Ruby lint and normal
required hooks in the declared environment. The previous selector run took
about2.3s; these checks should remain quick, with environment startup separate.
Do not install/re-resolve gems or repeat backend/browser/accounting campaigns
for this parser correction. Preserve the accounting pass within its actual
scope; broader reruns need a changed-input or failed-check reason. Owner1
reports exact source/test hashes, commands/results and the original failed
receipt, then releases its source window before lead-owned history/review.

CiInventory's source participates in policy_digest, so the digest changes
naturally. The intended duplicate rejection contract is restored, not replaced:
do not bump policy_version, change inventory membership/check IDs or create a
new baseline mechanism. Owner2/4 final-head recipe binding remains held until
the fix is committed through normal hooks and the lead resolves applicable
affected review. Their final expected head/tree/policy digest must follow the
new source; do not weaken guards or rewrite old receipts. Previously accepted
repair/locale/capture proofs retain their own scopes. No API/migration/client/
deployment change or new runtime authority follows from this design record.

## Current follow-up 0151: remaining17 browser authoring brief

0145 is accepted/terminal. Source stays
`120499fd55201564d0180bf403c0c8b8ddbea178`, tree
`0840eaa1ba484462d5265cfa94c102efa0ae6abe`, base `9b913695…`. Review0150 is
independent. Authoring can start on lead allocation; execution requires passed
current0143 preparation, accepted real0144 support-pages/incident-escalation
passes and private guest-to-host receipt binding, plus the normal source-review/
publication release. Those future results are not assumed or inspected here.

**Owner4 deliverable:** one ignored derivative of accepted
`.gems/p5-focused-runtime-2-0144.sh`, with its existing accounting, input binding
and private manifest logic. Preserve0144 and all0143/0138/0147 maps/receipts.
No tracked source, capture/controller/wrapper change, scenario catalog, matcher,
collector, generator or guest extraction is required. Derive remaining IDs as
the current inventory's19 mock IDs minus the two accepted IDs and require exact
equality with this frozen set:

```text
webui#admin-cluster
webui#auth
webui#jumpto
webui#misc-pages
webui#navigation-readonly
webui#networking-dns
webui#security-advisories
webui#storage-backup-export
webui#transactions
webui#userns
webui#users-admin
webui#users-self-service
webui#vps-admin-core
webui#vps-admin-ops
webui#vps-lifecycle
webui#vps-user-core
webui#vps-user-ops
```

Use the existing exact case tags/native listing and selector. Feed the selector
the remaining existing spec files, including both networking and DNS, and
require its selected IDs to equal this set; do not force a mismatching selector
result to fit it. Whole scripts remain the unit:17 exact attempt0 script results,
one webui parent, jobs1/testScriptJobs1, same observer/native accounting and
ordinary timeout/fresh-state behavior. Update all two-script hardcoded coverage
checks, scope labels and remaining-ID fields coherently; exact ID equality,
not only count17, establishes completeness. Keep the prior two receipt references
separate from these17 results, with no imported script results or synthetic
combined parent. Local `qualified:false` remains; only legitimate hosted full
qualification can establish the baseline.

**Private binding adaptation is required:** immediate static calls show
storage-backup-export begins scenario `storage`; networking-dns runs networking
and DNS spec files, beginning `networking-dns-networking` and
`networking-dns-dns`. The other15 remaining scripts use own-name journeys.
Every spec uses mockJourney; the additional MockController instances only read
state. The current controller records a successful begin only after server-name
agreement and membership in its source-bound scenario registry. It records
verification for that same begin before reset. These trusted producer semantics
are sufficient; the host adapter must not execute a second registry or invent
a scenario-to-script catalog.

Continue binding native script→unique nonoverlapping current log interval→one
wrapper status/location→one exact private host file, using existing source,
suite, input SHA, attempt, permissions/UID/size/NOFOLLOW and same-file checks.
Remove `scenario == native script name`. Validate the authored scenario-name
syntax, then retain both scenario and begin_id as the active pair; a verify
must match both. Accept one or more sequential complete pairs per script
receipt. Begin IDs stay globally unique across these17 receipts; repeated
scenario names with new begin IDs are allowed, for example when Playwright
restarts a worker after failure. Do not require one pair per script, a fixed18
pair total, or networking/DNS execution order. Native outcomes and the frozen
script's spec selection prove browser execution; receipt pairing proves which
successful begins were captured, not that every intended test passed.

Reject overlapping/orphan/duplicate/mismatched pairs, reused IDs/files, ambiguous
intervals, missing wrapper output or stale suite/input identities as incomplete
binding. Keep capture limits and unavailable status handling; early failure
before any successful begin may honestly leave incomplete capture. A failed
journey never becomes passed because its receipt is paired. Preserve the0139
distinction: bound redacted evidence can have binding_complete=true and
diagnostic_complete=false, while invalid/missing artifact provenance makes
binding incomplete. Public summaries remain limited to safe flags/counts;
private scenario/begin/digest/path data stays in the existing ignored/untracked
owner-only host manifest, never uploads or printed payloads. No path search or
older-success fallback is permitted.

The successor keeps all0144 current-output guards: source and policy identity,
actual evaluated suite/fixture input, manifests and complete19auth/12metadata
inventories, product/PHP/locale/dependency identities and closure membership.
Reuse accepted0143 and the prior two-script output only when those actual
identities and receipt hashes agree; a same store path or source SHA alone is
insufficient. Do not regenerate to reconstruct old bytes. A new valid but
different input retains its own evidence and requires the owner/lead to resolve
preflight reuse before continued execution. If source changes after the two
passes, return the affected scope/binding decision rather than relaxing guards.
Do not replay wire/backend/descendant or a separate preparation campaign.

**0154 receipt-reference clarification:** the derivative may require a second
argument, `ACCEPTED_TWO_PACKET_DIR`, supplied by lead as the exact accepted,
completed two-script packet. Do not invent a future path, discover a substitute
or treat a directory's self-description as lead acceptance. Read its existing
`local-native.json` and owner-only `private-host-receipts.json`, requiring exact
support-pages/incident-escalation PASS coverage, native completeness, valid
preparation binding and complete private binding. Preserve diagnostic_complete
as a separate field. Compare source/policy and full preparation identities and
receipt hashes with the accepted current preflight; a known mismatch, missing
or invalid prerequisite refuses launch. Keep exact packet/file-hash references
in the existing private manifest, without copying prior results or private
payloads into the17 result/public summary. No new collector or recovery search.

For persistence across the run, the existing owner-only `local-native.json`
may temporarily hold `prior_two_reference` with just the supplied directory
and hashes of its two manifest files. Keep0600 file/0700 ignored, untracked
packet protection and exclude this field from every printed/exported view,
including failure handling. An interrupted intermediate receipt remains private;
its later removal is not the privacy boundary. At final accounting, recheck
the two files against the frozen hashes, write the reference to the existing
private manifest, then explicitly remove it before writing final local-native
output. A changed/missing reference or failed private write blocks evidence
acceptance without rewriting actual native outcomes. Existing pure controls
cover mutation between the gate and accounting, failed finalization and field
absence from final/public output. No extra persistent file or source helper.

Actual17 evaluated inputs come only from the ordinary native observer capture;
the prerequisite gate cannot certify those future bytes. Apply existing actual
input/output validation and reuse comparisons when captured. A valid difference
retains its own native outcomes and binding evidence, sets reuse false where
required, and returns the scope/reuse decision to lead; an invalid binding stays
incomplete. Do not relax equality or infer equivalence from unchanged source or
store paths. Report discovered mismatches promptly under the existing watcher
contract; no automatic retry, next campaign or hosted continuation follows.
No additional pre-run evaluator, observer or preparation run is needed. Extend
the existing pure authoring controls with accepted-reference, missing/failed/
mismatched prior packet and post-capture no-reuse cases; no real future artifacts
are needed to author these controls. Final source/preflight handoffs and actual
accepted two-run evidence remain execution dependencies.

**Authoring acceptance:** cached syntax checks and the existing pure launcher
controls, extended with synthetic17-script native/log/receipt inputs. Cover
storage's different scenario name; two distinct sequential scenarios in one
networking script; repeated same scenario with fresh begin IDs; and negative
wrong scenario at verify, duplicate begin, orphan/overlap, missing/extra script,
attempt1, reused file, wrong suite/input and interleaved interval cases. Preserve
redacted-versus-unbound flags and public secret/fingerprint exclusion. Controls
must exercise the actual derivative's binding/accounting code, without source
fixtures, services, Nix evaluation or guests. Expected cost is seconds/minutes;
owner4 supplies exact derivative/hash, original-byte preservation and results.

After the dependency gates, lead alone releases one monitored native17-script
operation using the existing monitoring skill. Escalate the first completed
failure promptly while the same watcher continues the original batch; retain
actual failures and completed passes without retries/count relaxation. No
reporting-only run, automatic next package, elapsed-time qualification gate or
speedup claim. All effects must be accounted for at terminal. The17 duration
is unmeasured; historical partial scopes do not predict it. Once the affected
two and remaining17 have legitimate accepted evidence, continue the already
authorized hosted full bootstrap through its separate lead-owned release;
neither local receipt alone nor stitching them earns hosted qualification.
This design-only record authorizes no launcher execution or source mutation.

## Current follow-up 0153: strict inventory parsing in actual CI Ruby

0151 is accepted/terminal; capacity and retained architect settings are confirmed.
R0150-B1 is a real compatibility failure at source `120499fd…`, tree `0840eaa1…`,
base `9b913695…`. Workflow `ci.yml:69,87,104,113–116,239,286,370` and README's
selector/accounting commands use plain `nix shell --inputs-from .
nixpkgs#ruby_3_4`, without the root bundle. The cached declared Ruby3.4.12 ships
JSON2.9.1, which ignores `allow_duplicate_key: false`; 0146's45/539 passing
result remains evidence for its JSON2.21.2 environment only. Owner1's0152
cached-executable diagnosis establishes both parser behaviors and shipped
Minitest5.25.4, not execution of the Nix-shell command. No architect probe or
check was run.

**Sufficient owner1 package for lead release:** only `tools/ci_inventory.rb`
and `tests/ci-selection-test.rb`. Use one `JSON.parse` call with **both**
`allow_duplicate_key: false` and `object_class: UniqueKeys`, where the local
Hash subclass's `[]=` rejects an already-present decoded key with
`JSON::ParserError` and otherwise calls `super`. Keep this class scoped to
CiInventory. The installed2.9.1 public `object_class` interface supplies each
decoded pair through that method before overwrite. In2.21.2 the native strict
option rejects duplicates before its postparse object-class conversion, when
the hook alone would be too late. Owner1 has demonstrated the combination
against both versions, including escaped/nested keys. Document this reason
briefly beside the call: neither defense alone supports both actual consumers.
No version comparison, global parser option/patch, lexical parser, new gem pin,
workflow/dependency change, extra parse or permissive fallback is needed.

The representation contract is Hash-compatible objects, not exact Hash class
identity. Immediate selector/accounting consumers use Hash operations,
`is_a?(Hash)` and JSON serialization; none requires exact class identity.
Rename the0146 plain-hashes positive and use `assert_kind_of Hash` for cases
and records, retaining its exact IDs/operation results and checking the emitted
inventory values. Do not add a recursive normalization layer to preserve that
implementation-specific assertion. Canonical inventory contents, discovery,
schema1, membership, selection, operation/layer/core validation and CLI output
shape remain unchanged. Preserve `CiInventory::Error`, its parser-error cause,
`invalid CI inventory:` context and qualification CLI exit2/empty stdout.
Both implementations must identify a duplicate key without depending on the
gem's exact punctuation/position text; no human-error-string rewriting.

Retain all literal duplicate fixtures: identical/different case values,
root keys, nested record fields and escaped-equivalent names such as `one` and
`\u006fne`. Require rejection before schema validation, including a duplicate
case with an otherwise-invalid replacement so a missing-key error cannot pass.
Keep distinct-object repeated-name positives and malformed JSON, missing-key,
unsupported-schema and classification controls. Exercise actual CiInventory
and CLI subprocess behavior; checking option presence is insufficient. No
duplicate test deletion, warning suppression or expected-error-only repair.

**Quick acceptance, owned by owner1 after release:** run the existing complete
selector suite, accounting suite and real `--check-inventory` through the
published plain Nix Ruby command, plus a representative selection CLI. Remove
ambient project/bundle/load-path injection and exclude this host's unrelated
user gems; if needed, standard RubyGems `GEM_HOME`/`GEM_PATH` may name only that
Ruby's shipped default gem directory for local isolation, inherited by CLI
children. Record that isolation and the effective Ruby executable, JSON and
Minitest versions/loaded paths alongside the commands. This uses shipped
JSON2.9.1/Minitest5.25.4, not `.gems`, `-I`, a test dependency adapter, installation
or lock resolution. The literal Nix-shell activation must actually run;
0152's direct cached-binary probes cannot stand in for it. Any activation
failure is a remaining acceptance gap, not permission to substitute the root
development shell.

Also retain the JSON2.21.2 side: run existing selector regressions in the
declared cached development gem environment with that effective version and
the shipped Minitest, and exercise actual inventory/duplicate/selection CLI
behavior under the existing root bundle. The root Gemfile excludes Minitest;
do not claim a bundled full-suite pass or inject its library with `-I`.
Bundled CiInventory/CLI controls need no Minitest. Record these secondary
environment results separately from clean CI. Required touched Ruby lint and
normal hooks remain. These are seconds-scale source/consumer checks; accounting
is justified by the newly covered activation boundary, not a backend replay.

Owner1 owns both files and reports exact changes, activation/results and any
gap before releasing the mutation window. Lead owns commit/history and affected
review disposition. The next observable result is the corrected two-path diff
with both real parser environments passing their scoped controls; this brief
does not grant source or execution authority itself. No further design blocker
remains. If either supported parser cannot enforce duplicates with this
combination, stop and return that concrete result before widening dependencies.

The parser source changes policy_digest naturally; policy_version remains1
because intended compatibility semantics are restored. No migration or product
deployment is involved. Keep0143/0144 recipes, earlier receipts and history/maps
immutable until a newly committed correction is handed off with its head/tree
and digest. Retain0038 cloud-init and unchangedP2/capture evidence within their
scopes; no automatic rebase, preparation, full-suite or browser replay follows.
Lead sequences normal hooks/review, current preparation, the affected two,
remaining17 and hosted qualification under the existing accepted gates.

## Current follow-up 0159: retain prepared outputs and early operation evidence

0153 is accepted/terminal; capacity and saved Astra/xhigh/workspace_write are
confirmed. Owner2's0158 establishes that0039's suite8rvamd9i and actual fixture
rzklzppw, including their recorded derivations, are now unavailable/Nix-invalid.
The products still present have unrelated retained roots. No deletion time,
actor or GC cause is established.0039's241s/61Node/fullPHP+locale result remains
historical proof.0041 exited1 before the native command, with no guest or native
results; its requested external log/exit files were not captured. Current
reviewed/published c5d4/source contracts/five locks/policy are unchanged.

**Sufficient preparation-authoring package for owner2 after lead release:** one
new ignored canonical successor of0156, preserving its original bytes and0039
receipts. Keep13 helpers,18 receipt names/schemas, measured Node-count logic,
actual PHP/locale/closure acceptance and all source/identity guards unchanged.
Use the operation's new acceptance directory for ordinary output roots:

- Build the suite with `nix build --out-link "$evidence/roots/prepared-suite"
  --json .#webui-prepared-suite`, replacing `--no-link` in the same invocation.
- Keep the separate kernel substitution-only step, adding
  `--add-root "$evidence/roots/kernel" --indirect` to its existing
  `nix-store --realise` command. Preserve `--max-jobs 0` and empty builders.
  This protects the interval before the actual fixture build.
- Build the existing actual fixture expression with
  `--out-link "$evidence/roots/fixture"` instead of `--no-link`; retain its
  evaluated-toplevel equality and recursive closure checks. The realized
  fixture closure retains its product/PHP/locale dependencies as well as suite.

Nix must create/register each root as part of realization, before that producer
invocation returns. A path string or later plain symlink is not a substitute.
Use fresh operation-owned root locations, never overwrite another operation's
links or recreate historical roots. Future real acceptance verifies link target
equals the same build receipt's output, Nix validity and actual fixture closure
membership; no extra derivation-retention scheme is needed for string-only
drvPath provenance. Keep the existing18 semantic receipts unchanged; name root
locations/ownership in the canonical authoring handoff. Roots establish lifetime,
not identity, reproducibility or acceptance.

Owner2 owns these named roots across preparation, both affected scripts,
remaining17 and their accounting/diagnosis. Do not remove them on producer exit
or error, or when an intermediate phase passes. Owner4's successors require
these exact root targets and existing full identity proofs before runtime and
at accounting; missing/replaced roots fail closed without a rebuild fallback.
For0161 ordering, a small embedded Ruby root-contract check may run through the
existing declared Ruby Nix-shell environment before runner build/list. Parse
only the existing receipt fields for suite/fixture/kernel, require the three
fixed named paths to be symlinks to their exact extant targets, and reject
missing/malformed receipts or mismatches. Reuse that same validation within the
existing accounting binding rescue; late failure retains native receipts and
marks binding incomplete. This is an early lifetime guard, not a second full
preflight or proof of root registration. Existing full identity/hash/closure
checks remain. No shell JSON parsing, new helper/file, evaluator, root creation
or repair is needed; no smaller safe seam precedes the listing-dependent block.
The runner's own build also uses a per-operation `--out-link` so its executable
cannot disappear between build, listing and native invocation. Lead records any
later disposal task only after dependent operations are joined and no retained
reuse/diagnosis requires the outputs. Disposal, if separately authorized, belongs
to the named owner and only the named links; no GC, store deletion, timer,
retention daemon or session lifecycle action is part of this package.

**Durable command capture:** owner2's canonical command and owner4's two/17
successors own their complete outer transcript and original exit. Establish an
exclusive operation evidence directory and0600 `operation.log` under0700/umask077
before source/hash/preparation guards, and announce its exact path once on the
original descriptor. Use ordinary shell descriptor redirection for subsequent
stdout/stderr; no new tee/process substitution/collector or background follower.
Reuse the existing acceptance/runtime packet where possible. Refuse collisions;
never append to or truncate an earlier operation. Failure to establish capture
must prevent expensive work and report on the original descriptor.

One integrated EXIT finalizer saves the original status immediately, before
guard checks or writes can replace `$?`, and writes an exclusive original-exit
receipt. Preserve a nonzero body status; a final guard/capture failure after a
zero body must still make the overall operation fail, with the original zero
and finalizer failure distinguished. Keep error context bounded to static phase,
status and script line if needed; no xtrace, command expansion or private JSON
printing. An interrupted/unwritable capture is incomplete evidence, never an
invented terminal receipt. No finalizer releases roots or other resources.

Owner4 preserves the existing native tee/test.log pipeline and separate
runner-exit/log-exit/account-exit meanings; the new outer FD capture covers the
previously unrecorded setup/accounting boundaries. The same assigned watcher
observes the announced durable operation log plus existing native event/state
files, escalating the first completed failure while continuing the original
operation. The source command remains launched once; watcher-created external
copies are no longer the sole evidence source. Keep all existing private receipt
and prior-two-reference exclusions, including interrupted intermediate packets.
No raw request/body/token/path-fingerprint payload is added to public output.

**Ownership, acceptance and handoff:** owner2 freezes the minimal canonical
successor and sends exact paths/hashes/root ownership to owner4. Owner4 then
freezes successors of the two immutable0154 launchers, changing only this
lifetime/capture setup and canonical paths/hashes. Preserve finalHEAD argv and,
for17, the required lead-supplied `ACCEPTED_TWO_PACKET_DIR`; the real accepted
two-run/current-preflight gate remains mandatory. Exact future command/CWD,
log/exit/root locations and unchanged source identity belong in each handoff.

Authoring checks are cached syntax and focused pure shell/contract controls:
producer commands register roots before return; kernel restrictions persist;
all semantic guards/helper bytes/receipt schemas remain; early guard failure
and body failure survive finalization; capture collisions/writes fail safely;
native status meanings/public exclusions hold; roots persist on success/error.
Model these interfaces without Nix/build/root creation/probes. No full control
campaign, application edit, new source review/history or runtime is required to
freeze the correction. A demonstrated interface conflict returns to lead.

The next observable milestone is owner2's rooted/captured canonical freeze and
owner4's corresponding launcher handoff. Lead separately releases a **fresh**
realization and complete current acceptance, then two/17/hosted under existing
gates. Never label imported0039 receipts as new output identity or reconstruct
deleted old bytes. Fresh manifest bytes may differ; existing full equality and
no-reuse rules decide acceptance. No source/pin/count/assertion relaxation,
historical replay, or automatic runtime release follows. Architect effects are
design.md only; no source/helper/check/Nix/root/runtime operation was performed.

## Current follow-up 0163: bind preparation consumer calendars to UTC

0159 is accepted/terminal; capacity and retained Astra/xhigh/design/workspace_write
are confirmed. Owner2's0162 (`.gems/p2-0162/diagnosis.json`, SHAa860e34d…) proves
the USER101 accounting GET used2026/11 against expected2026/12, rejected599
after five200s, with `vps.accounting` count0. Explicit PHP UTC and unbound Node
local calendar differ; effective Node zone/clock was not captured. No exact
host-zone/clock-change claim follows. Roots/capture and partial passes retain
their scopes; overall0042 remains FAILED1/no guest.

**Sufficient owner2 authoring correction after lead release:** create a separate
ignored canonical successor of0160. Export `TZ=UTC` before its first host PHP/
Node consumer command and retain it through locale precondition, Node units/
login, user/admin pages and member locale sequence. It must precede scenario
import/construction. Existing Node→PHP and Python→PHP children inherit it;
helpers keep their explicit `date_default_timezone_set('UTC')`, which is PHP's
authority rather than assumed TZ behavior. Earlier Nix producer/build inputs
need no change. Record UTC in the existing authoring receipt and a bounded
operation-log line. Preserve13 helper bytes,18 semantic schemas, measured test
counts, both LOCALE_ARCHIVE bindings/native gettext, full consumer checks and
0160 roots/capture/guards. Exact GET/path/year/month/VPS predicates, methods,
bounds, rejection behavior and all source/locks/metadata remain unchanged.

Immediate source inspection supports UTC as the intended fixture environment:
`tests/configs/nixos/webui-mock.nix:33` sets `time.timeZone = "UTC"`; the fixture
Node service has no TZ override. The WebUI module defaults its timeZone to the
system timezone and emits PHP `date.timezone`; the support/incident accounts
come from `apiUser` with `time_zone: 'UTC'`. The real WebUI entrypoint applies
that account timezone. No guest/source amendment is justified. These are source
declarations, not actual guest/browser parity proof; other user-selected
timezone behavior is outside this correction.

**Minimal authoring acceptance:** cached syntax plus pure environment/date
controls, without running a consumer helper, Nix, service or guest. Check the
actual successor export precedes all consumer launches and reaches a spawned
child despite an initially different caller TZ. With cached Node
and PHP date primitives at the same fixed instant `2026-12-31T23:30:00Z`, UTC
must produce year2026/month12 in both; a Node Europe/Prague control produces
year2027/month1. Use PHP's explicit UTC and timestamp argument to date, and
Node's local getters on the fixed Date value. This tests the execution contract,
not real dispatch/rendering; add no fake clock to helpers or extra campaign.

UTC alignment does not make separate reads atomic across a real UTC month/year
transition. That residual limit needs actual evidence before further changes;
no time framework, query wildcard or count relaxation is authorized.

Owner2 freezes the successor's exact command/CWD/environment/path/hash contract
and sends it to owner4. Owner4 may author separate0161 successors changing only
canonical preparation references/hashes needed for the handoff; root/private/
native accounting, finalHEAD argv and17's accepted-two packet gate remain.
Setting TZ on the host launcher is not a guest configuration change or substitute
for the canonical export. Original0160/0161/0042 artifacts stay immutable;
reviewed/published c5d4/tree47d7/source contracts remain frozen, with no history
or source-review replay. Lead separately releases the existing complete
canonical acceptance and, after success, affected two/17/hosted verification.
No success is imported from0039 or0042. Next observable milestone is the small
UTC successor plus cached control evidence and canonical owner4 handoff.
Architect changed only design.md; all design effects joined, with no source,
artifact, helper/check/probe, Nix/build/root/runtime/history mutation.

## Current follow-up 0168: use the supported private-receipt transfer

0163 is accepted/terminal; capacity and retained Astra/xhigh/design/workspace_write
are confirmed. Owner4's0167 directly joins both0045 receipt paths to failed
guest `cp -p` ownership preservation (EINVAL), before `pull_file` returns a
host path. Host copying/binding was not reached. Original native failures,
unknown support8/incident2 endpoints and unknown producer completeness remain;
this evidence does not establish an absent guest file or correlation defect.

**Sufficient owner4 source/quick brief after0167 terminal and lead allocation:**
change only `tests/suite/webui-mock.nix` to call the same public
`fixture.pull_file(private_guest, preserve: false)` explicitly. Pinned osvm
h85l5r0z `Machine#pull_file` forwards this supported option; SharedDir then uses
ordinary `cp` rather than `cp -p`. No runner/library, controller, matcher,
collector, scenario or dependency change is needed. Retain the guest0700/0600
creation, exclusive final host0700/0600 copy outside SharedDir, RDONLY/NOFOLLOW,
regular-file and1MiB checks before/after copying, bounded JSON validation,
original error object and capture-required failure behavior.

Transient privacy remains part of acceptance: a new ordinary-cp destination
uses the source0600 mode subject to umask without restoring guest ownership;
0165's host launcher uses077 and the guest source is already0600. Pinned
SharedDir setup has no independent explicit chmod. Preserve these creation
conditions and check simulated intermediate/final permissions; final-copy
chmod alone is not evidence that transfer was private. Do not chmod the
transport broadly or print/copy payloads to logs, Playwright output or uploads.
Keep the existing SharedDir disposal and independent durable-copy lifetime;
no new search, extraction or cleanup path. Actual virtiofs mapping/modes remain
part of the required real transfer proof.

Use a new ignored successor of `.gems/p5-0132-quick/fake-transfer.rb` against
the **exact extracted changed wrapper**, preserving original harness/evidence.
Its public API double must require `preserve: false` and one transfer attempt.
Retain the five cases: success, original failure, transfer loss with original
failure, passing transfer loss, malformed receipt. Verify original error
identity/nonzero outcome, safe unavailable/incomplete reporting, no sentinel/
payload leakage, exact copy bytes/modes and survival after simulated SharedDir
disposal. Cover symlink/nonregular/oversize rejection through the existing
NOFOLLOW/bounds seam if absent from the focused harness; no real machine call.
Cached Ruby syntax, Nix formatting and scoped whitespace complete quick checks.
These controls prove wrapper behavior, not guest cp/virtiofs success. Owner4
supplies changed hashes/diff/commands/results and releases its source window.

Commit through normal hooks, then obtain affected independent review of the
transfer/privacy and failure boundary before long execution. Lead owns history,
publication and final-head handoff; preserve c5d4 and frozen0164/0165/0045
evidence. No migration, pin refresh or unrelated review/test replay is needed.

**Preparation reuse is scoped, not all-or-nothing.** The wrapper is outside
`tests/webui-prepared-suite.nix`'s fileset. Retain0044's61Node and actual PHP/
locale/component proof when fresh current binding establishes the same suite,
fixture/product/PHP/locale/dependency identities, complete manifest/output bytes,
source inputs and named roots. Do not rerun the full preparation recipe merely
because a host wrapper changed. The new source head/wrapper hash and evaluated
testScripts bytes really change: old0044/native config receipts cannot certify
them. A successor must bind the exact reviewed wrapper delta and new evaluated
input while retaining original18 receipt hashes. Explicitly compare old/new
host-source contracts and require every unrelated field equal; do not skip
their checks or rewrite the old receipts. Existing whole-input
`preflight_reuse` stays false for the changed config/source; separately retain
the unchanged preparation scope. Any further differing input returns to lead
for its actual affected acceptance rather than an automatic broad campaign.

**Smallest legitimate next runtime:** after those gates, one whole
`webui#support-pages` script, one parent, attempt0, jobs1/testScriptJobs1, using
a narrow ignored successor of0165's existing native/accounting/private binding
launcher with exact one-script selection and labels. Keep assertions, required
calls, self-tests, timeout, roots, FD logs and native status semantics. This is
an actual affected journey that previously produced missing private evidence,
not a separate reporting-only VM. A guest is necessary to test the pinned
virtiofs copy that the fake cannot reproduce. Historical support native time
was83.47s (incident131.94s); new boot/setup/total cost is uncertain, likely
minutes, and these are not promised timings.

Require the real public pull to return, private copy to retain correct bytes/
permissions beyond SharedDir, and existing script/input/ordinal/begin/verify
binding to accept the current receipt. Inspect only that explicitly bound
private artifact for rejected-path evidence or existing opaque fingerprints;
redaction still limits identification. No old-artifact search or endpoint guess.
Native failure stays failure even if capture succeeds; binding_complete and
diagnostic_complete remain distinct. The same watcher escalates the first
completed failure and accounts for the original operation, then the domain
owner uses newly retained evidence. One script is not an accepted two-script
packet, does not certify incident transfer, and cannot release remaining17 or
hosted qualification. Lead selects subsequent affected work from actual results.

No source/quick/runtime allocation is made by this brief. Next observable
milestone: owner4's one-path correction and exact-wrapper control evidence,
followed by committed affected review and a narrowly bound runtime handoff.
Architect effects are design.md only, all joined; no source/artifact/test/probe/
helper/Nix/build/root/guest/runtime/history mutation was performed.

## Current follow-up 0174: finite absent-icon fixture response

Capacity and retained architect0/Astra/xhigh/design/workspace_write are verified.
Lead accepted0173's final diagnosis (SHA dc7a7351…) and0048's actual private
transfer/binding. Support and its parent remain FAILED; runner/log/account exits
are1/0/1. Retained preparation scope is true, whole-input reuse false. The secure
candidate comparison was read without exporting private fields. Its eight
current pathname matches establish neither caller/authority/query nor one call
per case, and identify none of the historical support8/incident2 entries.
Independent durable0700/0600 retention is proved; no new claim about transient
mount permissions or disposal follows. Capture needs no further correction.

**Response decision:** author a deterministic absent-resource response, not an
invented served icon. The actual OAuth template
`api/lib/vpsadmin/api/authentication/oauth2_authorize.erb` has no icon link;
its ordinary implicit root-icon candidate is `/favicon.ico`. The real auth
frontend in `nixos/modules/vpsadmin/frontend.nix` mounts only the auth, WebAuthn
and recovery locations, with no root-icon asset/location. The mock nginx proxy
instead forwards the whole root to the fixture. The WebUI's declared PNG at
`webui/template/template.html:34` is a separate asset, and the synthetic
`session.logo` is a logo, not an icon. Nothing inspected justifies serving either
as a root icon. Choose HTTP404, empty string body, and
`content-type: text/plain; charset=utf-8`, without a JSON/API envelope, image
bytes, redirect or special cache policy. This is the finite fixture's deliberate
negative response; no real-service404 body or successful production request was
observed or is claimed.

**Sufficient source/quick package for lead allocation, proposed owner2:** only
`tests/playwright/webui/lib/mock/session.cjs`, its existing
`tests/playwright/webui/lib/mock/scenarios/support-pages.cjs`, and
`tests/playwright/webui/lib/mock-session.test.cjs`. Keep the route at the existing
shared static-asset seam, with a specific optional `session.faviconMax` scalar.
Absent means no added route; a supplied value must be a positive safe integer.
Support alone supplies8. Add `session.favicon`, literal GET `/favicon.ico`,
query `{}`, parsed body `null`, plus an empty `rawBody` check so JSON `null`
cannot masquerade as an absent body. Use min0/max8 from that setting. Do not
change the logo, API routes, roles/actions, responses, counts, order or UI specs;
no origin/identity inference or new privilege rule follows from this public
asset response. There is no wildcard, general static-file handler, successful
unknown-path fallback, new engine or asset catalog.

The allowance comes from the unchanged support source: eight test-scoped page
contexts, each with exactly one `login` call (spec lines80,115,163,210,272,322,
442,516). `pages/auth.cjs` opens one credentials document, then valid submission
redirects to the WebUI; the current journey has no auth-page reload loop or
retry configuration. Author one optional implicit fetch per such navigation,
eight per whole-file scenario begin. This is a conservative authored budget,
not an observed caller mapping or a universal browser request maximum. Min0
allows caching or no icon fetch. A ninth call must still fail and return its
concrete evidence before any bound change. Do not copy the logo/auth max100,
add retry headroom or grant this route to every scenario. Other journeys have
not had their icon contract/budget established here. This small opt-in keeps
their request contracts unchanged without a scenario-name branch or inventory.

**Cheapest faithful regression:** extend the existing Node test file through
actual `withSession(supportPages())` and `Scenario.dispatch`. Observe the exact
404/header/empty-body response, zero new rejection for accepted calls, and
unchanged domain state/API counts. Dispatch eight genuine calls, then require
the ninth to fail599 with the favicon maximum candidate; never assign counts
or satisfy unrelated minima artificially. Zero calls adds no missing obligation.
Fresh negative instances reject HEAD/POST, nearby paths, any query, a nonempty
body (including literal JSON null), while the icon count stays unchanged.
Verify a session without the setting still rejects this path, invalid settings
fail construction, and an unrelated unknown API GET still fails. Retain all
existing UI assertions and complete verification/cleanup tests. No private
receipt fields, fingerprints or values belong in these public synthetic tests.
Use the existing declared/cached Node environment and current compatible
prepared metadata where needed, recording changed bytes and limits; focused
test/syntax/whitespace checks should take seconds, not a guest. This proves
the route contract, not browser emission or all eight saved requests' shapes.

Owner2 would own all three paths in one explicit window; owner4's completed
capture work stays frozen and disjoint. Lead allocates implementation and later
history/publication. Preserve normal hooks and committed affected independent
review of the opt-in, response and strictness before long execution. There is
no API/client/schema, product UI, dependency or deployment change. Recovery is
reverting the owning test patch with original failed/private evidence intact.

These three paths are inside `tests/webui-prepared-suite.nix`'s fileset, unlike
the0168 wrapper-only change. A new prepared suite and actual fixture closure
must be realized/bound under a separately released, rooted UTC preparation
successor;0044/0048 identity cannot certify the changed source. Keep frozen
recipes/receipts immutable and the existing actual-consumer acceptance,
measured test-count logic and all18 receipt contracts. Do not add a second
reproducibility generation, backend/wire replay or preparation framework.
Prior passing checks remain scoped to their exact inputs; unchanged capture
logic and the observed transfer mechanism need no separate requalification
campaign, but future private files still require current binding.

The smallest later browser scope is one whole `webui#support-pages`, attempt0,
one parent, jobs1/testScriptJobs1, after current preparation and review release.
It must retain all eight cases and their assertions, complete strict teardown,
and bound current private evidence. Native failure remains failure; binding_complete and
diagnostic_complete remain separate. A different request shape or excess count
is a new evidenced boundary, not permission to widen this route. Keep the same
watcher's first-completed-failure escalation. This is changed-behavior coverage,
not another count-only capture run. One support pass cannot certify incident
or satisfy the accepted-two gate for the remaining17/hosted sequence; lead
disposes that still-separate scope from actual evidence. No automatic run or
allocation follows. Next handoff is the three-path candidate and focused result.
Architect effects are design.md only, joined; no source/artifact/helper mutation,
check/Nix/build/root/guest/runtime execution or Git/index/ref/history action
was performed.

## Current follow-up 0176: complete the authored icon allowances together

0174 is accepted and owner2's0175 three-path implementation is independent.
Capacity/session/saved architect settings are verified; unchanged procedures
were reused. This source-only inventory covers the19 scripts declared by
`tests/suite/webui-mock.nix` and the existing registry's20 scenario factories.
Networking/DNS share a script but have separate begins. No private comparison,
native diagnosis or executable check was repeated. Current-only0173 matches
and all original failures retain their limits; no historical endpoint/caller
attribution follows from these declarations.

**Sufficient declaration package for lead allocation:** retain0174's exact
optional GET, empty-query/empty-body checks,404/body/content-type, min0 and
`session.faviconMax` validation. Set that scalar on each concrete definition
below; there is no shared default. Paths in the file column are relative to
`tests/playwright/webui/lib/mock/scenarios/`. Spec references are in the sibling
`specs/` tree. Values count authored top-level auth documents, allowing one
optional implicit icon request per document, not one guaranteed request per
test/context. Cache reuse can reduce requests; excess requests still fail.

| Script / scenario if different | Owning file | Max | Source derivation |
| --- | --- | ---: | --- |
| admin-cluster | `admin-cluster.cjs` | 13 | Eleven test logins plus member re-logins at spec413 and837; all13 calls are outside navigation loops. |
| auth | `auth.cjs` | 31 | Eleven `login` calls, two switch-user returns, and18 explicitly authored OAuth/recovery documents detailed below. |
| incident-escalation | `incident-escalation.cjs` | 2 | Admin login58, logout, then member login195 in the same authored test. |
| jumpto | `jumpto.cjs` | 4 | Four test logins at44,54,82,108. |
| misc-pages | `misc-pages.cjs` | 5 | Logins125,205,248,255,286; NAS deliberately logs in as both roles. |
| navigation-readonly | `navigation-readonly.cjs` | 6 | Six test logins25,60,85,111,144,159. |
| networking-dns / networking-dns-networking | `networking-dns.cjs`, networking return | 11 | Two role-expanded tests each run twice (4), two standalone user/admin tests (2), and five campaign sign-ins (5), including the explicit login-button/credentials sequence473–474. |
| networking-dns / networking-dns-dns | `networking-dns.cjs`, DNS return | 4 | Role-expanded selector test219 runs twice, plus user250 and admin335. |
| security-advisories | `security-advisories.cjs` | 18 | Admin beforeEach196 runs for16 tests in its enclosing describe; member login142 plus the separately created member context447 add2. |
| storage-backup-export / storage | `storage.cjs` | 3 | Three test logins253,331,409; locale iterations remain on WebUI pages. |
| support-pages | `support-pages.cjs` | 8 | Existing0174/0175 declaration; unchanged. |
| transactions | `transactions.cjs` | 5 | Five test logins31,62,99,146,167; state/language loops do not reauthenticate. |
| userns | `userns.cjs` | 3 | Three test logins32,94,193. |
| users-admin | `users-admin.cjs` | 6 | Six test logins144,191,266,355,464,610. |
| users-self-service | `users-self-service.cjs` | 13 | Twelve logins: four single-invocation timezone contexts, eight ordinary/re-login calls; one additional passkey-registration document at435–436. |
| vps-admin-core | `vps-admin-core.cjs` | 3 | Three test logins170,200,255. |
| vps-admin-ops | `vps-admin-ops.cjs` | 6 | Six test logins104,126,159,192,245,267. |
| vps-lifecycle | `vps-lifecycle.cjs`, concrete lifecycle factory | 3 | Three test logins28,50,80. |
| vps-user-core | `vps-user-core.cjs` | 4 | Four test logins57,99,129,181. |
| vps-user-ops | `vps-user-ops.cjs` | 2 | Two test logins59,84. |

Auth's additional18 are source-expanded as follows: completion login1 (spec32),
invalid credentials3 (initial form, error form, clicked recovery link;118),
required reset2 (credentials then reset form;134), forgot-password round trip3
(161), queryless recovery3 (request, sent page, clicked return;183), password
visibility form1 (205), expired recovery3 (password, rejected POST, clicked new
request;244), and Czech invalid-link2 (landing then its automatic form POST;
288). The existing recovery template's DOMContentLoaded submit and the authored
`auth.recovery-link`/`auth.recovery-link-rejected` responses establish the last
two-document path; do not count only explicit spec `goto` calls. The eleven
ordinary logins are at307,313,333,339,359,369,378,381,391,409,436. Switch-user
and remembered-account actions add one credentials document each. Context
borrowing and admin drop/regain stay in WebUI/session exchange and add none.
The recovery and registration templates, like OAuth, declare no icon link;
the same absent-root-icon response applies. Password visibility controls and
mere href assertions add no document.

The self-service password test logs out and logs in again at277, so it counts
twice; registration cancellation returns to WebUI after one auth document.
Security-advisory extra tabs reuse the authenticated context and visit WebUI,
so only the explicitly new member-context login adds a slot. Console views in
the inspected specs are embedded frames under the WebUI document, not additional
top-level auth navigations; no speculative frame/poll allowance is added.
Networking's repeated campaign-status reloads also remain on WebUI. Early abort,
skip or worker restart does not justify padding: each successful new begin has
fresh finite counts, and min0 permits a prefix that never reaches these visits.

No declared journey lacks source support for the listed allowance. The limits
are still precise: these are authored-document budgets, not a proof of browser
fetch scheduling, authority or all possible error/retry traffic. Unauthored
navigations, future scenarios and extra frame/background requests remain strict.
Do not raise a limit from a rejection count, copy logo100, infer API minima,
or change401/403/API responses to make a journey reach its icon budget. Every
existing assertion, role, action, query/body rule and other count stays intact.

**Ownership and smallest implementation:** proposed owner2 after lead release
owns the18 additional scenario files in the table (all except support) and an
extension of existing `lib/mock-session.test.cjs`. Wait for0175's explicit
shared-test handoff; do not edit its in-flight session implementation. Ordinary
factories add only the literal scalar beside existing session fields. For the
five VPS factories, obtain `f.definition()` once, set its returned session's
scalar in that concrete factory and return it; leave shared `vpsFrame` and its
`definition` interface/default unchanged. Networking/DNS set11 and4 in their
existing separate returns. No registry edit, runtime navigation counter, new
helper, spec change, metadata/policy change or documentation framework is needed.
The table is this design's rationale, not a new runtime catalog.

Extend the0175 focused regression in the same Node file to instantiate each
existing real factory/registry entry and check its exact bound through real
`Scenario.dispatch`: no icon missing obligation at zero, expected404s through
max, and max+1 rejected with the same route's maximum detail. Preserve unrelated
missing obligations and unchanged domain state/API counts; never visit other
routes or assign counters to obtain a whole-journey pass. Reuse0175's response,
method/path/query/raw-body and absent/invalid-setting negatives once, rather than
duplicate them20 times. Add a direct11-versus4 isolation assertion for the two
networking/DNS factories and cover concrete VPS factories without a shared
default. A local test expectation table is sufficient; do not generate a source
parser/catalog or add Playwright fetches solely to force asset emission.
These pure dispatch controls plus touched syntax/whitespace and required hooks
are seconds-scale with current compatible cached inputs. Actual outcomes and
any source contradiction belong in the implementer's normal evidence.

**Combined verification disposition:** complete0175 plus these declarations and
focused proof before freezing one coherent source candidate, normal commits/
hooks and affected independent review. Then perform one newly bound rooted UTC
preparation/actual-consumer acceptance with the existing receipt/test-count
contracts. All changed scenario/test files are preparation inputs; do not claim
0044/0048 equality for them or retarget frozen recipes. Owner4's later canonical
handoff uses that final source and prepared output; native/private binding,
multi-begin handling and capture code need no interface change. No separate
capture, backend/wire or reproducibility campaign is justified by these literals.

Replace0174's provisional support-only next step with the existing two whole
affected scripts, support-pages and incident-escalation, in one parent at
attempt0/jobs1/testScriptJobs1 after the gates above. This tests the repaired
support teardown and the independently source-supported incident allowance
without claiming its old two rejections were icons. After accepted real two
passes and private transfer/binding, use the existing17-script successor for
the remaining cases, then hosted full qualification. All19 remain affected
eventual coverage; two passes do not certify the other budgets, and focused
Node checks do not prove browser emission. This preserves the accepted-two/17
gate without another support-only cycle solely to rediscover the same asset
gap. Lead owns release/sequencing and any actual new failure disposition; the
same watcher reports the first completed failure while observing the original
batch. No automatic execution or allocation follows this design.

Recovery retains original failed outcomes/private evidence and reverts only
the owning fixture declarations if needed. No product/state migration or
deployment change is introduced. Next milestone is the batched literal diff
and focused result. Architect effects are design.md only, joined; no source or
artifact mutation, test/probe/helper/Nix/build/root/guest/runtime execution or
Git/index/ref/history action was performed.

## Current follow-up 0182: repair demonstrated remaining-journey contracts

Design-only on reviewed/published `a6a7a400` / tree `6c063fb5`. Identity and the
saved architect0 Astra/xhigh/design/workspace_write settings were verified.
Owner2/0181's completed diagnosis is accepted. Original0053 is now terminal:
15 failed scripts, jumpto/userns passed and one failed parent; source20385/
command217 calls joined, resolution1053 accepted. Its frozen evidence stays
immutable and the source freeze has ended. Lead accepted the auth/VPS unit
below and assigned owner0/0185 its exclusive three-path source/quick window.
0051's67 Node/full PHP+locale and0052's real support+incident/native/private
passes remain accepted within their inputs. This brief neither repeats packet
diagnosis nor attributes unknown private requests. Source reads and design.md
are the architect's only technical effects.

### Sufficient independent auth and shared VPS package

Accepted owner0/0185 ownership: one owner edits
`tests/playwright/webui/lib/mock/scenarios/auth.cjs`,
`scenarios/vps-lifecycle.cjs` and existing `lib/mock-session.test.cjs` (all paths
under `tests/playwright/webui/`). Other packages must explicitly hand off that
shared test file. No product, metadata engine, session helper or Playwright
assertion change is needed for these two settled contracts.

**0185 owning-frame extensions, accepted by lead:** the full member
wizard now reaches three accepted GETs then Response.php59 because both existing
`available-${userId}` responses are flat. Actual User::AvailableIps output is
hash layout with namespace `user`. Wrap the unchanged three integer values in
`ok({user: {ipv4:10, ipv4_private:10, ipv6:10}})` for the existing user2/3 loop.
Do not add resource identity fields or change values, metadata, routes, query,
roles, min0/max300 or mutations. Focused tests decode that exact envelope with
the bound real PHP Response and retain absent/wrong-namespace negative controls;
continue the complete member/admin wizard and clone consumers already assigned,
requiring both location radios/resource output and no new warning/rejection.

The same frame's `invalid-location` GET999999 must also accept the single exact
include `environment` emitted by actual new-VPS step2 at vps.forms.php154–157.
Use the existing location query predicate with only that include, preserving
its prior empty-query acceptance and original negative failure response/counts.
No successful location999999 row is added. Reject any other query/include/method;
the actual invalid step must produce the existing `Invalid location`
notification/redirect and then complete step1 with its positive location form.
This source correction covers all five frame consumers while its authored
negative journey is user-core. It is disjoint from the resource-include change
and part of owner0's same three-path window, not a new helper or permission.

* Auth: change only `auth.languages.max` from8 to15; retain min1, exact GET
  `/v7.0/languages`, empty query/body, finite EN/CS rows and every other bound.
  The source derivation is11 successful `login` calls in `auth.spec.cjs`
  (307,313,333,339,359,369,378,381,391,409,436), one language Resource selector
  while rendering the profile at411, one `switchUserContext`, and two logged-in
  `Lang.change` calls at440/449. `loginUser` and `switchUserContext` use real
  `user_language_code`; the typed-client fallback calls `lang_code_by_id` once.
  `page_adminm.php:155` / `api_param_to_form_pure` contributes one language index;
  `persistUserLanguage` contributes one `lang_id_by_code` list per flag change.
  Recovery/invalid-login pages never finish login, anonymous flag changes return
  before persistence, and regain/drop privileges add no such list. This15 is
  an authored-consumer allowance, unrelated to runtime count8 or favicon31.
  Keep the two numeric language PUTs, CS2 then EN1, and their state/role guards.
* VPS: in `vpsFrame`'s existing user2/3 resources collection loop, accept the
  single additional exact include `cluster_resource`, retaining the existing
  `environment,cluster_resource`. `forms/vps.forms.php:18–47`
  `format_available_resources` emits environment11 plus precisely that shorter
  include. The create-location renderer uses it for both finite locations12/22;
  the clone resource summary uses the same function. The three observed
  resources-2 query failures share this source contradiction. Preserve GET,
  environment restriction, rows/child identities, existing query predicate,
  roles/actions, min0/max300 and every create/mutation expectation. The shared
  frame's actual consumers are lifecycle, user-core, user-ops, admin-core and
  admin-ops; no support/incident helper edit follows.

Quick acceptance has two layers. Extend the existing dispatcher tests with the
real factories: auth's15th permitted read/16th rejection, original min and exact
method/query/body negatives; both VPS user IDs and include variants through each
of the five factories, rejecting an unrelated include/environment/query/method
without changing domain state. These boundary controls alone do not prove the
consumer sequence. Reuse the current compatible real PHP/HaveAPI helpers and
strict Scenario transport for representative actual login, profile selector,
context-switch and CS→EN language persistence, with source-expanded invocation
counts recorded above. Preserve numeric PUTs, CSRF/session/redirect behavior and
positive returned language state; never issue15 invented reads as consumer proof.
Run the complete actual create-location renderer for member/user-current and
admin/user-show with the changed frame, require completed `newvps-step2` and
both finite location radios plus resource text, and retain the clone helper's
same emitted-query coverage. Current descriptor/client/product bytes must be
bound; stop on the first new missing action/row/query or rendering failure.
Do not force whole-journey minima or substitute an extracted first expression
for completed owning-renderer success. Focused Node, touched syntax/whitespace
and normal hooks are the quick source controls; actual browser behavior remains
unproved until the later whole-script run.

### Sufficient networking/DNS and self-service contracts

0181's completed safe diagnosis is `.gems/p2-0181/diagnosis.json`, SHA256
`dccca65ae5dc347784b99c90ea80fe166be76487b939477457dafbbe7595ba4b`.
The following source findings are independent of unknown requests and transaction
detail behavior. Lead accepted these contracts and assigned owner2/0186
`scenarios/networking-dns.cjs` and `scenarios/users-self-service.cjs`, with the
same exclusive `lib/mock-session.test.cjs` handoff as above. These paths are
relative to `tests/playwright/webui/lib/mock/` except the shared test, which is
in its parent `lib/`. No changes to common query helpers or global actions.

* PTR: add only `ip_address__network,ip_address__network_interface__vps` to the
  existing per-host SHOW include list in `networking-dns.cjs:84`. It is emitted
  by actual `hostaddr_reverse_record_form` at `forms/networking.forms.php:1030`.
  Preserve all four old variants, finite host IDs, method/body/query validation
  and min0/max100. This owning loop is shared by the networking and DNS begins;
  both need the contract, including export-host807 with no VPS association.
  Tests cover the existing real member/admin PTR hosts and807, old/new variants,
  wrong include/query/method rejection, no mutation and unchanged limits.
  Complete real PTR-form proof must reach its final submit control with the
  correct address/reverse value and conditional VPS/interface display, using
  the bound client and each applicable role. A successful first SHOW alone is
  insufficient. Do not add a different host/address route or change ownership.
* DNS seed selector: only inside the DNS factory, add `vps.index` to the **user**
  consumed-action set, retaining `vps.show`; keep admin/networking action sets
  unchanged. `primary_dns_zone_new` renders the member Resource selector through
  `api_param_to_form_pure`/`vps.index()`; the admin branch renders a text input.
  Add one DNS-only exact GET `/v7.0/vpses`, empty query/null body, authenticated
  fixture member2, min1/max1. The source has one member primary-create visit
  (`dns.spec.cjs:289`); admin's visit performs no selector GET. Return the eight
  already-authored VPS identities601–608 as explicit `resourceRow(id,
  {hostname})` selector rows with total_count8. Use existing names, no invented
  ownership or new VPS state. Both fields are real user Index output fields;
  do not copy undeclared fixture convenience attributes into these wire rows.
  This is a new bounded selector expectation, not a reduction of any existing
  minimum. Keep every DNS mutation prohibition and form assertion intact.
  Focused tests require the user projection/index and exact one-call route,
  no admin/networking promotion, wrong identity/query/method and second-call
  rejection. Actual complete member primary-zone form must render `seed_vps`
  with all authored IDs/hostnames and its empty option; the admin form must
  remain complete with its text field and zero selector calls. Use actual
  current metadata/client, and stop if the emitted contract differs.
* MFA counts: alter only `totp-list` and `passkeys` in self-service. Each accepts
  exactly either the existing empty query or the full three-key query
  `{ '<namespace>[enabled]': 'true', '<namespace>[limit]': '0',
  '_meta[count]': 'true' }`, using `totp_device` / `webauthn_credential`.
  The bound product's HaveAPI `Client.php:499–530` converts boolean query values
  to literal `true`/`false`; no speculative `1` spelling is needed. The ordinary
  forms call list without arguments; `hasTotpEnabled`/`hasWebAuthnEnabled`
  request the full count form. Keep exact child paths/user2, GET/null body,
  existing min1/max120 and all create/confirm/toggle/delete/body/order checks.
  Empty-query responses retain the current finite list. Count-query responses
  have an empty row list (limit0) and integer total_count1 iff the current
  non-null device/credential has enabled===true, otherwise0. No confirmation,
  MFA-account flag or hidden state is substituted for that filter. Actual
  User::TotpDevice/WebauthnCredential Index count uses its same filtered query.
  Preserve child `_meta.path_params` on ordinary rows and all existing state.
  Test both shapes, missing/extra query fields, false/count/limit changes,
  wrong method/body, and state transitions absent→created-disabled→enabled→
  disabled→enabled→deleted through the existing authored effects. Passkeys start
  enabled; their edit/toggle/delete transitions supply the corresponding cases.
  Real `has*Enabled` calls must decode total_count correctly, and the complete
  profile renderer must return `edit_personal` with the expected MFA status.
* The two current unmatched self-service GETs are now classified by owner4/0183
  as TOTP collections for the existing `timeZoneTip.set` and `.dismiss`
  identities. This is current pathname/GET correlation only: query, authority
  and caller were not captured, and no historical linkage follows. Source
  independently supplies the missing contract: spec125–174 visits each own
  profile once, and `print_editm` calls both status helpers in sequence. For
  these two existing IDs21/22 only, add four exact GET expectations (TOTP and
  WebAuthn collection per ID), the full count query above, null body and the
  corresponding exact synthetic member authorization. Each has min1/max1,
  returning its named empty list plus integer total_count0: these isolated tip
  accounts have no authored devices, and must not borrow user2's passkey/state.
  No empty-query management-list allowance, create/toggle route, metadata/action
  change, UTC-account23 allowance or global identity matcher is justified.
  The adjacent WebAuthn reads are source-derived, not observed rejections.
  Extend the same source/test package: both tip profiles must complete with
  their actual timezone values and no-device MFA status; test wrong identity,
  query/body/method and duplicate read rejection, plus strict absent UTC routes.
  Preserve user2's independent stateful lists. Full renderer proof can now test
  all three authored profile identities without invented responses; any newly
  reached missing contract still stops and returns to lead.

**0186 profile proof stop:** complete user2 edit reaches page_adminm.php103
after current/mail-role reads (two accepted GETs, rejected0), then the strict
probe promotes absent user.index input `object_state` to ErrorException.
User::Index explicitly whitelists member inputs to from_id/limit; that omission
is correct, and the row's object_state is present. `print_editm` directly reads
the unavailable descriptor before passing it to `api_param_choice_label`;
`api_param_choices` already returns null for a missing descriptor and the caller
then returns the row's original value. This is a product warning boundary,
not a reason to promote input metadata, remove row state or change the count
fixtures. Owner2's nine actual count-helper calls, six PTR forms and two DNS
forms passed independently; full profiles remain unproved. Preserve the strict
failure and propose the same separately labelled normal-E_ALL warning-retaining
behavior check as the switch-context stop below, only after lead disposition.
Lead subsequently accepted this narrowly labelled normal-E_ALL observation for
the three profiles, preserving the original strict failures. No product edit,
metadata promotion, warning suppression or clean-warning claim follows; a new
failure beyond103 returns to lead. Local CSRF-bearing markup remains private.

That observation next stopped at page_adminm.php125: `$cfg_privlevel[1]` is
absent. The harness constants agree with actual nixos/modules/vpsadmin/webui.nix:
poor-user1, user2, power-user3, admin21, super-admin90, god99. config_cfg.php maps
all but poor-user1, while API User.role_for_level accepts levels1–20 as role user
and this fixture explicitly authors level1. This is not a harness constant
error or missing role metadata. Keep the fixture level and original strict/
normal failures; changing it to2 would alter frontend privileges to avoid a
warning. Lead accepted a separately labelled normal-PHP E_ALL observation of
the three profiles retaining only established103+125 warnings. Preserve both
the original strict and first normal failures; any other warning still stops.
No warning suppression, product/map/metadata/level change or clean-profile
claim follows. This immutable-overlay observation is independent of owner2's
completed source/shared-test window.

### Transactions: separate locale correction and role-row proof boundary

Owner2 reports rejected0 for first user detail failures; the exact FPM exception
was not retained. Actual `TransactionChain::{Index,Show}` blacklists `user` for
members, while the authored chain rows contain it. Product
`page_transactions.php:206` asks for `user_id`/`user` without a role guard.
The bound `ResourceInstance.php:88–101` aliases `_id` then reads the action's
output type when the row has that attribute; a missing attribute instead goes
to Resource lookup. This is a demonstrated fixture/role contradiction, but
not a recorded native exception or proof of a substantive product defect.
Actual Transaction Index/Show additionally blacklist member fields `user`,
`type`, `urgent`, `priority`, `input`, `output`; later renderer accesses make a
first-expression-only correction insufficient. The API declarations stay
unchanged and no member receives admin metadata or permissions.

The smallest next role check is source-neutral, using the existing disposable
complete PHP/strict-Scenario harness with the bound current member descriptions:
first reproduce the exact member chain810 failure, then exercise the candidate
**explicit role wire copies** which omit only chain `user` and the six declared
Transaction fields above. Include the nested transaction_chain's same omission;
retain canonical/admin rows, all IDs, state, concerns, timestamps, labels,
query predicates and cardinalities. This is the0115 principle applied to these
actual authored rows, never a generic metadata filter. Do not delete the `type`
input filter (the real member input still declares it). No product source edit
is authorized by this disposition. Require completed member chain810 and811
rendering plus the authored filtered/direct transaction821 path, real table/
filter/label/state positives, and unchanged admin811 details including type and
payload. Record ordinary missing-property behavior separately from genuine
warnings/errors; do not suppress either to pass the harness. Only a complete
successful candidate consumer result supports a subsequent fixture source
release in `scenarios/transactions.cjs` and focused shared tests. If the faithful
member row still fails or a preserved assertion requires admin-only output,
stop and return that exact product/coverage boundary to lead. A permission
promotion or weakened assertion is not a fixture correction. No duplicate
browser run is needed to classify this boundary.

**0186 decisive update:** owner2 reproduced the member810 baseline at actual
ResourceInstance.php101 (one accepted GET, rejected0), then completed all five
candidate consumers named above: member810/811, filtered811, direct821 with
type3 input retained, and unchanged admin811 details. Each used three accepted
PHP calls, rejected0 and zero consumer warnings; the existing pagination startup
deprecation is separately retained. Actual0051 metadata, qi3b product/client
and cc1v PHP are bound. This establishes the fixture-only boundary: the explicit
member wire copies above were accepted by lead in owner2's existing
transactions.cjs window, followed by focused role/row/strictness tests
after the shared-test handoff. Preserve canonical/admin and nested-row identities;
no new generic filtering, product edit or permission change. The raw local probe
result contains CSRF-bearing markup and is not copied into tracked records.

Independent locale source package in that same file is sufficient now, subject
to an exclusive file window: add only user `language.index` and `user.update`
to its current role set, retaining user.show and inherited language.show;
keep admin projection unchanged. Reuse the existing finite shared language GET
and real EN1/CS2 rows without changing its bounds. The two authored locale tests
at `transactions.spec.cjs:143–196` each change CS then EN. Add four ordered,
single-use PUT expectations at `/v7.0/users/2`, numeric bodies2,1,2,1, exact
member authorization/empty query, min1/max1 each, linked by existing `after`.
Update only that same userRows[2].language association with the real resolved
language row so current/show responses reflect the chosen language; do not
change transaction state or canonical labels. `persistUserLanguage` first
calls user.show, so add the corresponding exact member GET `/v7.0/users/2`,
empty query/null body, min4/max4 for these four invocations, returning that
same typed row/path identity. There is no existing domain user-show route;
login uses current. No unrelated action or fallback is needed.

Quick locale controls prove role projection, exact numeric ordered bodies,
wrong user/type/field/order/replay rejection and persisted CS/EN/current/show
readback. Actual `Lang.change` must exercise CSRF, metadata reload, list/show/
PUT, redirect and positive localized list/dashboard output, then EN restoration
for both cycles. Use the complete consumer and preserve the primary failure
before any finally/restoration error in its bounded check evidence. The native
locale failures reported EN restoration, which can mask the earlier body;
they do not establish which initial CS assertion failed. If detail return hits
the held role boundary, report it without counting locale as full-journey pass.
The locale source work and role proof can share one owner/window; no concurrent
transaction-file edits or new shared session behavior are justified.

**0186 localized concern update, accepted by lead:** the real CS
change now completes list/show/numeric PUT2/setup/redirect and the CS list shows
`Nové přihlášení`, but its preserved `Uživatel` assertion finds literal `User2`.
Current fixture concerns lacks `labels`. Actual `TransactionChain#format_concerns`
always supplies the per-class localized labels map, and its real API spec checks
`concerns.labels.User == 'Uživatel'` for CS. Both PHP
`transaction_concern_class` and `transaction-chains.js` consume that map; neither
translates fallback `User`. Extend only transactions.cjs's existing `localize`
response-copy function to supply `concerns.labels = {User: 'Uživatel'}` for CS
and `{User: 'User'}` for EN, preserving type=`affect`, objects=`[['User',2]]`,
all canonical state and the accepted member/admin wire exclusions. This is
finite fixture output matching its actual custom field, with no product text,
locale catalog, API declaration or general translation-helper change. Test both
list/show languages and unchanged canonical/role rows; rerun the stopped full
CS list/detail and the two real CS→EN sequences with the original concern/action
positives. Native dashboard AJAX semantics still need the whole script; no
new browser or backend campaign is implied by this row correction.

### Combined acceptance and remaining blockers

**0185 switch-context stop:** owner0's real `switchUserContext(2)` emitted five
accepted requests/rejected0, then warned at product login.lib.php244 before its
redirect. The function imports only `$xtpl,$api`, but reads `$cfg_privlevel`
defined at config_cfg.php top level. This is an existing product local-scope
warning, unlike0115's malformed fixture row; no fixture datum or descriptor can
correct it. Keep the failed strict result and do not modify product scope,
inject a local variable, suppress warnings or call that consumer clean. Its
language read already supports the15-read derivation. Independent CS/EN,
wizard and clone consumer checks can continue without depending on this call.
For lead disposition, the smallest remaining behavior check is a separately
labelled run with normal PHP warning handling and E_ALL, retaining warnings and
the actual session/notification/redirect result; do not replace the strict test
or add a blanket warning allowlist. It must prove whether the native configured
rendering can complete, and retain the incomplete privilege-label notification
as a product limitation. Lead subsequently accepted this specific normal-E_ALL
observation, preserving the original strict result; any other warning remains
a new stop. No product correction is granted. Once source/tests are frozen and
their effects joined, owner0 may hand the shared test file to owner2 without
waiting solely for this separate observation.

**0184 early independent additions, sufficient for lead allocation:** these
three scenario files are disjoint from0185/0186. A later shared-test window
must follow owner2's release. No other owner is assigned by this recommendation.

* `navigation-readonly.cjs`: change only the private `node.system-history`
  response row603's `cgroup_version` from numeric2 to `cgroup_v2`.
  `node_system_cgroup_version` accepts this enum and renders `v2`; the actual
  system-history table uses it. Leave `readonlyOverview`'s shared node and all
  routes/counts/roles unchanged. Test the actual dispatched row, enum formatter
  behavior (`cgroup_v1`, `cgroup_v2`, unknown) and complete real
  `node_system_history_table` with the original history-cell assertion.
* `security-advisories.cjs`: append only the exact full-info include
  `node__location__environment,user,os_template,user_namespace_map` to the
  existing `advisory.vps` query allowlist. Retain its old pool include, empty
  allowed domain-query fields, finite101 response, min1/max180 and roles.
  `vps_incident_read_params` adds nothing for this authored no-policy URL;
  do not infer new incident filters. The sidebar resource is already declared.
  Test old/new exact includes and wrong include/query/method rejection, then
  complete actual member VPS101 info with the sidebar security-advisory link.
  Preserve full renderer/role-row stopping rules; no heading-only substitute.
* `storage.cjs`: set the existing per-primary-dataset snapshot-list maximum
  to3, retaining min1, exact includes=mount, member authorization, stateful
  rows and all mutation/order/other limits. This covers primary IDs101–109.
  Derivation is exactly three NAS list renderings: explicit spec268 visit;
  `submitSnapshotRestore`'s NAS visit; then successful restore follows the
  original NAS return URL carried by `dataset_snapshot_list`'s form and its
  confirmation to `page_backup.php:102`. Each calls `backup_nas_form` once,
  which lists every primary dataset and its snapshots once. Other first-test
  snapshot/download/delete paths use explicit return `?page=backup`, whose
  default is the crossroad with no snapshot list; the rejection/invalid-CSRF
  paths do not redirect to NAS. The second test's dataset/export/mount pages
  do not call `dataset_snapshot_list`; the admin test visits VPS backups, which
  uses the separate hypervisor rows/routes. Thus this is a full authored-source
  budget, not observed2 plus padding. Test third acceptance/fourth rejection
  for all nine real routes, unchanged query/header/body negatives, and the
  actual NAS→restore selection→confirmation→successful return sequence with
  strict Scenario requests and preserved mutation receipt/cancel/CSRF checks.
  No storage effect or data-preservation backend claim comes from this proof.

Lead accepted those three contracts and assigned owner3/0187 their disjoint
scenario files. Owner1/0188's direct release and owner3/0187's necessary role
append are complete; shared final95cfb1d1 is released. Any further owner1
amendment uses a lead-renewed exclusive window.

**0187 full-consumer follow-up, sufficient for lead disposition:** the complete
real history table passed (two GETs, v2 and five headers). Security's accepted
include now reaches the same malformed member VPS row boundary as0115/0133:
page_adminvps.php1316 reads in_rescue_mode, which the row authors but the real
member Show descriptor excludes. In the existing `advisory.vps` response only,
return a fresh member copy omitting exactly `in_rescue_mode`, `autostart_enable`,
`autostart_priority`, `map_mode`, `info`, `remind_after_date`, `incident_warning`.
Immediate supportSeed row/real Vps::Show comparison establishes this seven-field
set; incident_warning is undeclared, not incident_warning_count. Preserve every
other reference/value and row/envelope identity, including declared
incident_enforcement_enabled. Admin and canonical shared rows stay unchanged.
Use the existing synthetic Bearer/x-haveapi identity convention, requiring
explicit authored admin1/member2; absent/unknown identity must not choose admin.
No supportSeed/supportVpsReads edit, general filtering or metadata promotion.
Keep the accepted exact includes and min1/max180. Focused tests bind the exact
exclusions to current real member output and unchanged admin/canonical values,
then complete actual member VPS101 info and advisory aside with zero consumer
warnings/rejections. Lead released this same-window correction. Owner3 now
reports its isolated role control passed and the complete actual member101
info/advisory aside passed with16 GETs, zero warnings and zero rejections.
The original strict row failure and history-table pass remain retained.

Storage's two complete NAS renders passed with20 GETs. Its restore confirmation
then stopped at page_backup.php125's actual `strftime` deprecation after two
accepted reads, before any restore mutation. This is a product PHP deprecation,
not an extra snapshot read or response-envelope mismatch. Preserve that strict
failure. Lead accepted a separately labelled normal-PHP E_ALL observation
retaining this exact deprecation, completing the
original confirmation/CSRF/restore/return sequence and third NAS rendering with
all mutation/read bounds intact. No suppression, product edit, clean-warning
claim or fourth-read allowance; any other warning/gap stops. Keep confirmation
markup/CSRF private. Source/tests need not hold a shared file solely for this
observation once their effects join.

**Consequential storage disposition after the new page100 stop:** owner3's
accepted observation completed confirmation with two GETs and the native
page125 deprecation; invalid CSRF made zero calls/zero restores. Valid CSRF
then made two GETs plus one accepted rollback POST (restore count1), before
the strict handler stopped on the newly reached page_backup.php100 strftime
deprecation. Notification arguments are evaluated before notify_user stores
them, so that result proves neither the notification nor redirect/third NAS
return. Keep the original strict failure, first normal result and this new
stop immutable; a rollback receipt is not a physical restoration claim.

The frozen actual qi3b product source supports one narrow observation extension
for **lead release**, owned by member3: retain native E_ALL handling/output for
only the strftime E_DEPRECATED occurrences at page_backup.php125 (NAS
confirmation) and100 (post-rollback notification). Match the bound file,
callsite and deprecation kind/function; do not tolerate every warning in that
file or every strftime call. All other warnings/errors remain stopping
conditions. No product, metadata, fixture state contract, assertion or strict
probe policy changes. Label this result normal-PHP with the two retained
deprecations, never warning-free or a replacement for the strict failures.

Immediate same-flow source comparison needs no further allowance: the sibling
strftime sites119/121 require a nonempty vps_id and are outside this authored
NAS flow. The captured NAS return is carried through the confirmation's hidden
return field to page102's redirect. backup_nas_form calls dataset_snapshot_list,
whose dates use tolocaltz/DateTime::format; notify_user/show_notification and
redirect add no strftime call. Thus no other deprecation callsite is justified
for this confirmation→submit→NAS-return path. This is bounded source evidence,
not a promise that an unexecuted return cannot expose another defect.

Use the existing isolated actual-consumer harness and a fresh logical fixture
instance; do not submit a second rollback into the already-mutated failed
instance or reset its counters by hand. Reuse the two prior complete NAS
proofs through the recorded20-read ledger dispatch exactly as already accepted,
without rerunning those two PHP renderers or importing their results as a new
return proof. Then complete confirmation, retain the invalid-CSRF zero-effect
control, submit the one valid rollback, require the ordinary Restoration
scheduled notification and original NAS redirect, and render that third NAS
page with the real PHP/client and original dataset/snapshot positives. Each
primary snapshot list must reach its authored third read, with the fourth
still rejected and restore count exactly1. Retain both deprecations, all real
request receipts and the unmodified failure status of the earlier observations;
keep CSRF/markup private. No new browser/preparation campaign or broader
warning catalogue is needed for this proof. Architect effects are these
immediate source reads and design.md only; execution still requires lead's
explicit extension of owner3's observation scope.

### Sufficient admin-cluster runtime help-box contract

This independent unit owns only `scenarios/admin-cluster.cjs` and the existing
shared `lib/mock-session.test.cjs` in an exclusive window. Lead assigned
owner1/0188; neither0185 nor0187 receives extra files implicitly.
The first login's verified `cluster.help` query rejection is explained by the
actual `get_helpbox()` footer call, not by the many unmet downstream mutations.
Preserve `cluster.help`'s current management query, state.help responses,
min1/max100 and all help CRUD routes. Add one separately identified runtime-view
GET on the same `/v7.0/help_boxes` collection, null body, exact synthetic admin
authorization, min1/max111. No user/anonymous consumed action is added.

The new predicate requires `help_box[view]='true'`, `help_box[limit]='1000'`
and `help_box[page]` with exactly the following page/action pairs. Action must
be absent for the two default pages; it must equal a listed value otherwise.
Reject extra/missing keys, empty-action substitutes, `_meta[includes]`, language
filters and cross-page action combinations. Use a private finite predicate in
this factory, not a shared matcher, page registry or fallback.

| Page | Permitted action |
| --- | --- |
| `about` | absent |
| `cluster` | absent; `vps`, `environments`, `locations`, `networks`, `ip_addresses`, `host_ip_addresses`, `sysconfig`, `sysconfig_edit`, `network_enabled`, `dns`, `dns_new`, `dns_edit`, `dns_delete`, `env_edit`, `location_new`, `location_edit`, `resource_packages`, `resource_packages_new`, `resource_packages_edit`, `resource_packages_item_edit`, `resource_packages_item_delete`, `resource_packages_delete`, `network_locations`, `location_networks`, `location_network_add_loctonet`, `location_network_add_nettoloc`, `location_network_edit`, `ipaddr_add`, `templates`, `templates_edit`, `template_register`, `newnode`, `node_edit`, `maintenance_lock`, `eventlog`, `log_edit`, `helpboxes`, `helpboxes_edit` |
| `node` | `kernel_parameters`, `sysctls`, `sysctl_history`, `kernel_history`, `software_versions`, `kernel_boot_evidence` |

Return the existing successful typed list envelope with `help_boxes: []` and
integer total_count0. This has a specific source basis: real HelpBox::Index
view mode filters page/action (including authored wildcards if present) and
language. The only created fixture box targets cluster/webui_cluster_admin,
which none of these authored visits requests; no wildcard box exists. Thus it
does not appear in these footer views, even between create/edit/delete. The
management list must still expose the current row and its updated content.
Do not return empty success for an unlisted tuple or change product help logic.

The maximum111 follows the complete successful authored journey, not runtime
counts or the old100. Each completed admin render calls the common footer once.
The eleven tests contribute, in source order:

| Authored test group | Footer calls including one post-login about page |
| --- | ---: |
| overview and seven lists | 8 |
| system config | 18 |
| network availability and locale return | 9 |
| DNS resolver CRUD | 8 |
| environment/location forms | 7 |
| resource package/item CRUD | 12 |
| location-network/IP flows | 17 |
| template/node forms | 7 |
| node evidence pages | 6 |
| boot history/evidence | 5 |
| maintenance/news/help CRUD | 14 |

For sysconfig, the17 post-login renders are one list, seven edit/warning visits,
four cancellation returns, three successful-save returns and two language
returns. The network test has two confirmation visits plus one reload, two
successful-submit returns and three language returns. Successful POST actions,
login callbacks and Lang.change call `redirect()` which exits before the
footer; count only their returned page. The two later member logins and member
forbidden visits have no help_box in the unchanged member projection. Logout
removes the admin session before its returned public page. No browser timing,
polling, resource IDs or request-count observation supplies this budget.

Cheapest faithful proof uses the existing real PHP/HaveAPI and strict Scenario
consumer: complete the logged-in about landing through its footer, then actual
`get_helpbox` calls for the finite tuples using the real query serialization.
Require no rejected request/warning and an empty `get_helpbox()` result for
those views. Preserve the normal admin Edit help box link appended by the
owning footer; the entire rendered admin footer is not expected to be blank.
Owner1/0188's complete actual about renderer plus contiguous owning-footer
consumer proves that scope, not full index bootstrap or browser login.
Keep complete management list/create/edit/delete behavior separate and prove
the created row remains visible there while runtime views remain empty.
Focused dispatcher controls cover both routes, exact method/body/admin header,
missing/extra/wrong view/limit/context, management-query isolation, unchanged
state,111th acceptance/112th rejection and an unused new route's minimum.
Boundary loops are not claimed as browser/whole-journey proof. Touched syntax,
focused Node and normal hooks precede review; the later whole admin-cluster
script owns navigation, all assertions and footer cardinality in the browser.
Stop on a newly reached source/role/query defect rather than widening this set.
This fixture-only unit changes preparation input, with no product/API metadata,
permission, database, capture or public-diagnostic change.

**0188 help-delete envelope, sufficient for lead release:** owner1 completed
all46 actual get_helpbox contexts, the about/footer consumer and management
create/edit/list/view isolation. Faithful DELETE transport then accepted one
request/rejected0 but stopped at Response.php59 because help.delete returned
an empty root response. The frozen0051 captured admin.en HelpBox Delete
descriptor explicitly declares output layout `object`, namespace `help_box`,
parameters `{}`. Bound actual Response::getResponse indexes that namespace for
object output. This is a malformed fixture envelope, not a tolerated product
warning. In `admin-cluster.cjs` change only this existing route's apply result
from `{}` to `{help_box: {}}`; the existing write helper wraps it in ok().
Preserve state.help clearing, after help.edit, exact DELETE95, admin identity,
query/body, status and min1/max1. Do not invent a deleted row/id/path metadata,
change the generic write helper or apply an unexamined rule to other deletes.
Keep the original strict failure. The focused regression binds the actual
captured object/namespace/empty-parameters contract, decodes the corrected
empty object through real HaveAPI without warnings, and retains missing/wrong
namespace negatives and unchanged mutation/ordering controls. Complete the
actual delete action through Help box deleted feedback and redirect, then the
empty management list and finite runtime view without old content leakage.
Reuse unchanged46-context/about evidence; no blanket recheck is required.
Source remains owner1's existing file; any shared-test amendment needs lead's
renewed exclusive owner1 window after owner3's final95cfb1d1 release.

**Immediate authored-flow consequence, sufficient for separate lead release in
the same file:** the footer budget includes five actual Lang.change calls.
Frozen0051 admin-cluster declares user.index/show but omits update and has no
own-user GET/PUT route. Actual gettext_lang.lib.php215–226/290–316 always persists
each logged-in change (including an already-selected EN value), using the
resolved numeric language ID and user.show/update. This is a source-proven
later closure gap, not the native first-login diagnosis. Add only admin
user.update, retaining its current actions; member/anonymous projections stay
unchanged. Add exact admin1 GET `/v7.0/users/1`, empty query/null body,
min5/max5, returning live userRows[1] with its existing path identity. Add five
ordered one-use admin1 PUTs to that path with exact numeric language bodies
2,1,1,2,1 (sysconfig CS→EN; network EN→CS→EN), min1/max1 each, empty query and
existing after ordering. Update only userRows[1].language to the existing typed
CS2/EN1 row. Keep cluster.languages, configuration rows and all their bounds;
no new language helper, user mutation allowance or context switch.
Focused checks preserve wrong identity/body/type/order/replay rejection and
current/show state. Require the real five CSRF/list/show/PUT/redirect sequences
and actual returned sysconfig/network localized positives under current PHP/
metadata; stop any new boundary. No unchanged browser rerun is needed to
establish this omission. Lead must explicitly extend the implementation scope;
the independent help-view unit stays releasable and its111 bound is unchanged.

**0188 network-list enum, sufficient for lead release:** owner1's corrected
authored network-list consumer now accepts its GET/rejected0 but stops at
cluster.forms.php234 indexing the role label map with `public`. That map uses
only public_access/private_access, exactly the real Network model's role enum
exposed by the resource's role choices. Change only the three existing private
admin-cluster network rows51/52/53 from role=`public` to `public_access`.
Preserve IDs, labels, addresses, enable/management state, quantities, every route,
query, method, count, role/action and browser assertion. Do not edit the renderer
or introduce an unknown-role fallback. Add a focused dispatched-row regression
against the real enum; complete the actual three-row network list with Pub
labels/controls and original enabled/available values, then the remaining
authored EN→CS→EN persistence/returned-list positives. Preserve both the earlier
missing-network-ID harness result as a harness gap and this separate strict
enum stop. Reuse the completed sysconfig CS→EN proof when inputs are unchanged.
This is owner1's existing admin-cluster source path, with any shared-test edit
only in its lead-renewed exclusive window; no source/run authority is conferred
by the design record.

### Sufficient private member-form closure packages

Owner1/0184's final classification establishes later missing consumed actions,
not the original PHP exception: misc's first member-edit HTTP failure and
users-admin's absent User-created notification both had zero rejected requests.
Do not label the latter as a failed create mutation. The separately established
profile103/125 warnings remain product limitations; no fixture role/descriptor
promotion follows. These private contracts are sufficient to author after lead
allocation, while a complete actual first blocked consumer is required before
claiming a repair of either native failure. The files are disjoint from0185/0186/
0187; their shared-test edits require the same exclusive later handoff.

* `scenarios/misc-pages.cjs`: add `language.index` while retaining language.show
  in this factory's existing readActions, which supplies both authored user and
  admin roles. Actual print_editm155–162 calls the language Resource index: the
  first test visits member2 once; the second visits managed3 as admin and again
  after its successful lifetime update returns to that profile. Thus both roles
  need it. Reuse unchanged `session.languages` and its existing typed EN1/CS2
  response/min0/max100; no new list route, budget copy or shared helper edit.
  Five authored logins and three profile selectors fit that existing contract;
  this does not add a language PUT or broaden any other role. Preserve existing
  profile MFA queries, lifetime/reminder state and every assertion/mutation.
  Test both role projections and unchanged anonymous behavior, real empty-query
  selector response/option IDs, and no new mutation/action. Complete actual
  member2 edit plus admin3 edit→lifetime update→returned edit with original form
  visibility and values. The member observation may need the already proven
  product103/125 normal-E_ALL policy, explicitly accepted for this package by
  lead; preserve the strict failure and retain only those warnings, never inject
  metadata/config/privilege changes. New warnings or missing consumers stop.
* `scenarios/users-admin.cjs`: add only `user.totp_device.index` and
  `user.webauthn_credential.index` to its existing **admin** consumed actions.
  Add four explicit count-only GET expectations for users31 and32, authenticated
  as fixture admin1, null body. Require the exact three-key enabled=true,
  limit=0, _meta[count]=true query with the respective child namespace, as in
  the settled MFA contract. Empty queries/ordinary lists and other IDs remain
  rejected. Return the typed empty child list with integer total_count0: neither
  profile owns a seeded or created device/credential, and toggling the account's
  MFA enable flag does not create one. Preserve all account flag state and its
  enabled-but-unconfigured feedback. No child write or member login is added.

  For each child kind, created32 has min3/max3: create success redirects to edit,
  one explicit gotoMemberEdit follows, then edit success returns there. Require
  member-create ordering and live state.created32; do not serve before creation
  or after hard-delete. Managed31 has min20/max22: the second test's two password,
  two auth-setting, two session-control and two MFA changes each render edit
  before and after submission (16); the fourth test adds two explicit edit
  visits and the role-recipient/template-recipient save returns (4). The extra
  two are solely the existing finally password-restoration branch's one edit
  visit and return if the try body fails after changing the password. It adds
  no new restore mutation/retry authority. Other helpers/pages never call
  print_editm; the admin1 history link is asserted, not followed. No admin1,
  hard-deleted request91 or arbitrary user count route is needed.

  Focused tests require current admin-only descriptors, both typed count shapes,
  exact ID/auth/method/body/query negatives, creation/deletion state guards,
  original flags/mutation receipts and count bounds. Cheapest faithful proof
  executes the actual existing create action with its normal CSRF/session,
  resolved32 response, notification and redirect, then the **complete** created
  profile. Also complete managed31 before/after MFA on/off and the four authored
  profile-return action families; do not replace rendering with standalone
  count helpers. Admin input includes object_state and these rows are level2,
  so member103/125 tolerance is not a blanket policy for this check. Stop any
  new exception/warning and return its exact source boundary to lead. Complete
  CRUD/role presentation and finally behavior remain whole-script obligations.

These are fixture/projection changes only, not API authorization claims or
product fixes. Existing PHP client/metadata must be used; no descriptor copying,
global action set, generic list success or assertion relaxation. After focused
Node, touched syntax/normal hooks and affected final review, include the two
whole scripts with the other affected scripts in one coherent preparation/run
batch. No separate browser run is needed merely to identify these source gaps.

**0188 member-create initial-form disposition, sufficient for lead release of
the observation only:** owner1's real initial GET stops at page_adminm.php34
after one config GET/rejected0, before any create call. The actual public/index
bootstrap establishes configuration, authentication, template, language and
SystemConfig, then dispatches adminm/new to print_newm. It does not initialize
the form's POST fields; neither the owning page prelude nor config_cfg supplies
them. A normal initial GET has an empty POST map. Preseeding its m_* keys would
hide a product warning, not restore missing faithful request setup. Keep the
normal session/CSRF/config/template initialization already used by the existing
actual consumer harness, real GET/empty POST and original strict result.

Proposed separately labelled normal-PHP E_ALL observation may retain only the
following **initial adminm/new GET** warnings derived from the complete owning
form and immediate value-formatting calls. These additional sites are source
predictions to be measured, not previously observed proof:

| Actual file/callsite | Exact warning boundary |
| --- | --- |
| page_adminm.php34,35,41,42,43 | Missing keys m_nick, m_level, m_name, m_mail, m_address respectively |
| page_adminm.php46 | Missing m_monthly_payment, only when real payments_enabled() renders the field; the current admin projection contains user_payment |
| page_adminm.php49 | Missing m_nick in the mailer-default condition; its false branch selects true and does not read m_mailer_enable |
| page_adminm.php51 | Missing m_info |
| lib/xtemplate.lib.php863 | strlen(null) E_DEPRECATED, only from this form's missing nickname/full-name values (page34/41), at most two occurrences |
| lib/xtemplate.lib.php1052 | htmlspecialchars(null) E_DEPRECATED, only from this form's missing m_info textarea (page51), at most one occurrence |

Match the bound product file/callsite, warning/deprecation kind and key/function,
with this initial-form call context. The eight missing-key sites are at most
once each (seven if payment controls are absent); retain native output and the
measured occurrences. h() already returns an empty string for null, so its input
rendering does not justify another null-argument allowance. No blanket missing
array-key, XTemplate, deprecation, page or POST-request policy is granted. Any
different warning/error stops. In particular these allowances do not apply to
new2 submission, an API-error redisplay or the created-member profile. Existing
separate startup warnings keep their original disclosure; none becomes a clean
warning claim or a hidden success condition.

The completed initial form must retain normal empty nickname/name/mail/address/
info/password values, selected privilege2, the real payment default300 when
present, checked mailer default, normal CSRF control and original submit action.
Then use the actual authored form controls/normal serialization for the existing
browser values (including empty info, the authored payment100 and unchecked
mailer), not manual synthetic defaults inserted before the GET. Continue the
real CSRF-protected create action, exact single existing API mutation, resolved
user32 response, User created notification and redirect, then complete its
ordinary profile and typed MFA counts. Require those later stages to produce
no new warning/rejection; preserve the first failing stage rather than calling
an initial-form warning a failed create. No product/config/metadata/fixture-level
edit follows. If the harness is missing actual session/CSRF/template/config
setup, reuse that existing setup; do not compensate by populating absent POST
keys. Execution remains an explicit lead extension in owner1's current scope.

Owner1 also reports misc member2 completed under its already accepted103+125
normal observation and managed3 admin profile/lifetime/returned-profile passed
without warnings. Those proofs stay distinct from this initial-form boundary.

Lead accepted and released owner1/0188 all help-view, admin-locale, misc and
users-admin contracts above. The concrete current shared-test order is
owner1's prior final direct freeze/release followed by owner3's completed role
append and final95cfb1d1 release. Any new help-delete/network regression now
requires lead's renewed exclusive owner1 window; no concurrent writer is assumed.
Lead allocated owner2/0186 the network/DNS, MFA and transaction corrections
in exactly their three scenario files. Its role/concern source is now frozen;
its final shared-test release was sent directly to owner0. Lead renewed0185's
existing vps-lifecycle source window for the accepted envelope/invalid-location
extensions; that earlier handoff is superseded by the current owner1→owner3
order above. No overlapping test-file ownership is inferred. Owner2's accepted
normal-profile observation continues only on its immutable overlay.
The provisional locale-results filename was overwritten by its affected rerun;
the initial stop report/source diagnosis remains, and any reconstructed summary
must be labelled. Do not claim those original provisional raw bytes survive.
The final successful eleven-invocation locale proof and original0053/frozen
packets remain separately retained.
Owner1/0184's completed eight-group diagnosis is accepted; the design above
uses its findings without repeating packet or private-evidence diagnosis.
No additional allocation is made by this design.
The two self-service GET identities are settled as above; their actual queries
and callers remain unobserved, with the finite request contract derived from
real source instead. Unmet obligations after an earlier failure are not
separate fixture defects. Batch the supported corrections and resolve the
remaining full-consumer proof boundaries before one new preparation/browser batch.
All changed scenario/test files are prepared-suite inputs: bind fresh rooted UTC
preparation and current helper/locale acceptance to the final coherent source;
do not relabel0051/0052 or import their results as changed-input proof. Preserve
capture/privacy/reset/dispose, native outcome and first-failure reporting while
the released batch's same watcher continues. Original0053 is terminal; no
automatic successor starts. No backend/wire replay, selector redesign,
metadata promotion, wildcard, count-derived padding or new framework follows.
Lead owns source allocation, hooks/commit/history, affected final review and
runtime release. No migration or product deployment compatibility change;
recovery keeps original failures and restores only owned fixture corrections.

The source-affected browser set from the sufficient contracts has fifteen scripts:
auth, transactions, networking-dns, users-self-service, vps-lifecycle,
vps-user-core, vps-user-ops, vps-admin-core, vps-admin-ops, navigation-readonly,
security-advisories, storage-backup-export, admin-cluster, misc-pages and
users-admin. Each has the `webui#` prefix in the inventory; networking and DNS
are one ID with two begins. Use those exact IDs, native
attempt0/jobs1/testScriptJobs1 and existing private/input accounting; first
completed failure escalates while the same watcher observes the batch. This
affected set does not automatically prescribe a new full17 campaign or import
0053 outcomes before final reconciliation. Existing accepted-two→17 gates stay
in force: after changed preparation, lead must explicitly establish compatible
prior-two source/input scope or obtain current two-script acceptance before the
remaining-script successor can launch. Do not weaken its exact-input gate on
the strength of this design. Preserve compatible unchanged0053 passes within
their recorded native scope and continue still-unproved coverage; local
qualification remains false until the legitimate hosted full run. There is no
new backend/wire, capture-only or timing campaign for these fixture changes.

**0182 sufficient design boundary:** all demonstrated groups now have either a
finite source contract or an explicit source-proven product-warning/proof limit.
The first native PHP exceptions in misc/users-admin are not retroactively
identified. Implementation allocation and the proposed warning-observation
extensions remain lead decisions. Next observable handoffs are the assigned
owners' complete actual consumer results and exclusive shared-test freezes,
followed by one coherent source/history/review/preparation disposition. Architect
effects are immediate source reads and this design document only, all joined;
no source/check/runtime/history or session-lifecycle action was performed.

## Current follow-up 0193: validate transaction fixture identities (R0192-I1)

Sufficient bounded design against committed HEAD
`5b458f2579937f0050e779a7226caa9357d14aad`, P2
`82143f2822ab47190e84159ef66e4d24f03f55a6`. Current session and saved architect0
Astra/xhigh/design/workspace_write settings were verified. Lead subsequently
reported independent0192 final with I1 only. This section does not authorize
implementation/publication/preparation; lead owns those releases.

**Owner and boundary:** implementer2, under lead's0194 release after reading
this sufficient brief, owns `tests/playwright/webui/lib/mock/scenarios/transactions.cjs`,
the transactions-only registration step in
`tests/playwright/webui/lib/mock/scenarios/index.cjs`, and the relevant existing
controls in `tests/playwright/webui/lib/mock-session.test.cjs`.
Lead grants the exclusive shared-test window; do not infer ownership from an
earlier release. No session.cjs, engine, product, metadata, other scenario or
browser-spec edit. No new authentication abstraction or dependency.

At the reviewed head, OR-based memberRequest silently treats absent/unknown identities
as admin and disagrees with session metadata for conflicting headers. Replace
it with one small local resolver that uses the **same existing session
precedence**: `request.headers.authorization?.replace(/^Bearer /, '') ||
request.headers['x-haveapi-oauth2-token']`. Require the effective token to be exactly
the existing fixture admin1 or member2 token; otherwise fail the fixture
contract with a constant error message that does not include credentials.
Return the known identity/role and use it for both wire-copy selections.
Transactions configures no borrowedTokens, so no borrowed-token or anonymous
case is added. Do not export the resolver or change session precedence.

Validate before acceptance as well as resolving the response role. Scenario
increments the selected route's count before calling its response, so a
response-only assertion would let invalid calls consume authored obligations.
Use the existing route.match seam on all13 affected reads: transaction.chains;
chain-810 through813; transactions-810 through813; transaction-820 through823.
At the four owning route constructions, apply the resolver as a guard; for the
transactions collection, compose it with the unchanged exact transaction_chain
ID condition. Both known roles must make that guard succeed. Response helpers
use the same resolver for admin/member selection, without mutating requests or
canonical rows. Invalid identity yields existing599/rejection accounting, no
success payload, no accepted route-count increment and no state change.
Leave transaction.nodes and own-language routes alone. Shared session source
stays unchanged; the single composed sidebar exception is specified below.

**0194 composition clarification — sufficient, recorded for narrow lead release:**
withSession appends session.sidebar after transaction.chains, and Scenario
continues after a candidate.match failure. Its exact GET limit10 query can
therefore accept an invalid identity as empty200 after the owning guard rejects.
Do not exclude this request from the invalid-identity contract or add a shadow
response route.

Use the existing factory registration in scenarios/index.cjs: compose
`withSession(await factory())` exactly once, then **only for name transactions**
attach the existing transaction.chains.match function to the existing
session.sidebar.match. Require exactly one of each route and a callable owning
match; a missing/ambiguous seam fails construction, never silently skips the
guard. The owning match remains the pure local identity guard above, with no
query/state/count condition added to it. This reuses the same resolver closure
without exporting it or introducing a callback/registry/authentication interface.
The composed sidebar is fresh per factory call; change only its match property.
Keep its ID, position, exact GET/path/query/body policy, empty response and
min0/max400. Preserve transaction.chains min8/max80 and every other route/state
reference. Other registry entries retain their existing composition. Raw
transactions() and its session/actions/userRows interface remain unchanged;
do not compose inside it, clear its session property, or append routes twice.

Extend the focused identity controls through the **production index factory**,
passing its already composed definition directly to Scenario. Existing raw
factory metadata checks may stay raw, but must not stand in for this composition
proof. On the exact limit10 request, the existing absent/unknown/conflicting/
empty-header matrix must retain its settled Bearer precedence: invalid effective
identity gives599/no payload with all accepted counts and state unchanged,
including both transaction.chains and session.sidebar. Known roles first get
the unchanged owning rows. Reach the owning80 maximum using ordinary accepted
dispatches, then show that invalid identities still reject while known roles
can use the existing empty sidebar response; retain its400 limit and reject the
next request without count change. Use both header transports and conflicting
known headers in this fallback state. Verify one sidebar, unchanged bounds,
wrong-method/query/body rejection with valid headers, and no counter injection
or altered minima/maxima to arrange these controls. No sibling investigation or
shared session/engine edit is required.

Owner2 reports the settled13 guards,21 credential combinations per read and
prior role/locale controls passing, plus the complete real EN member/admin811
details at three requests each with zero consumer warnings/rejections. Lead
confirmed that milestone. Retain those results for their exact inputs: this
composition addition changes only the sidebar match, not those detail consumers.
Run the new/affected production-factory Node controls and required touched-file
checks; no automatic PHP-detail or locale-cycle replay. The later browser scope
remains whole webui#transactions in the coherent batch; unchanged registry
consumers gain no new runtime obligation merely from this explicit name branch.
Normal source commit/hooks and affected review still precede lead's fresh
preparation/runtime release. Original packets and failures remain immutable.
Existing full19/selector obligations are not waived.

**Recorded inventory consequence (lead-confirmed):** scenarios/index.cjs was
absent from immutable0189's28 guards. Released0195 adds only this newly changed
prepared path, retaining every old guard and the same schema:29 guards comprise
26 prepared paths and3 outside paths. Locks, policy, helpers and18 consumers
stay unchanged. This is a settled one-path inventory handoff, not a new audit,
architect edit outside design.md or permission dependency.

**Header contract and focused controls:** exercise every guarded route/family
with the real factory/Scenario, using fresh instances where needed to preserve
the authored maxima. Missing/both-empty tokens, unknown Bearer, unknown browser
token and unknown/non-Bearer effective Authorization plus a known browser token
must reject. Bearer-only and browser-only admin/member requests remain accepted;
same-identity pairs remain accepted. Conflicting known pairs follow Bearer:
admin Bearer plus member browser token returns admin shape; member Bearer plus
admin browser token returns member shape. A valid Bearer ignores an unknown
secondary token, as session already does. An empty extracted Bearer falls back
to the browser header exactly as the existing `||` expression specifies; this
is not permission to fall back from an unknown nonempty token. Compare the
effective identity to withSession's current/description behavior in the same
focused test, without changing its code or adding a second precedence policy.
For each rejected request verify599, retained rejection, unchanged accepted
counts/state and no admin/member payload. Supply known-role headers to existing
wrong-method/query/body controls so the new guard does not mask their purpose.

Preserve all canonical/admin/member values, the explicit member chain user
omission and six transaction omissions, nested chain identity, type3 input
filter, row/envelope paths, concern translations and state. Existing EN/CS row
tests must still show unchanged admin values after member requests. Do not
change route predicates, min/max/order, numeric language PUTs or any assertion
to make the new guard pass. This is fixture request validation, not proof or
implementation of production authorization.

**Cheapest faithful proof:** run the affected existing Node role/identity and
strict-request tests plus touched syntax/whitespace and required normal hooks.
Reuse the already established actual PHP/HaveAPI harness with current descriptors
for one complete EN member811 detail and one complete admin811 detail; require
the actual emitted authorization headers to pass the guard, original output
positives, zero consumer warnings and zero rejected requests. The focused
dispatcher matrix covers all four response shapes and both header transports;
these complete renders confirm real-client interoperability without repeating
unchanged locale cycles or all prior renderers for confidence. Preserve prior
locale/role proof within its inputs; browser JavaScript/session behavior is
still a later whole `webui#transactions` obligation in the coherent affected
batch, not a new isolated campaign. New source changes preparation identity;
lead owns commit/history, affected review disposition and fresh-preparation
release after the current batch review. No database/API/client-schema migration,
product deployment or policy-version change is implied. Recovery retains the
original finding and changes only the owned fixture patch.

**0193 technical boundary:** source reads and design.md only, all effects joined.
No source/test/check/Git/runtime action or owner allocation by architect. Next
observable handoff is owner2's focused correction/results after lead release;
publication and fresh preparation remain held by lead.

## Current follow-up 0199: complete-action diagnosis after0056

Architect0 has capacity after accepted/closed0193 and retains the verified
Astra/xhigh/design/workspace_write settings. This brief uses current source
`955c6342c982a47513bda6ba1fd340e957835bf0`, tree
`5ff181f7138de516246eea2db4aa4bb0830cc084`. Accepted preparation0054
(config bda8be95/output af07a5d3) and accepted two0055 packet93puCtYv retain
their actual scopes. Completed0056 remaining17 failed14/passed3: transactions,
userns and jumpto passed; no aggregate pass follows. Original operation25409
is joined and its utility terminated per lead. Owner4/0198 owns the immutable
packet/input/private correlation; these design notes do not repeat it or infer
unrecorded PHP exceptions. All19 and hosted full remain required.
Owner4's finalized0198 safe receipt is .gems/p5-0198/diagnosis.json, SHA256
3cccf32ff65a6bea56a991b332afae0f3e9fab94413d727d1671d6d2a348645a.
It confirms18 raw/accounted events, current input/preparation/prior-two matches
and private binding/diagnostic true; no capture/input/root deficiency is shown.
The retained HTTP response-code errors establish neither status500 nor an exact
server exception. Keep both status and cause unproven unless an owning domain
obtains concrete evidence.

**Sufficient independent diagnosis/verification boundaries; no source correction
is released by this table.** Lead has named
the following domain owners. They may independently diagnose existing evidence
and the complete failing actions; this assigns no additional source/check scope.
Paths below are beneath tests/playwright/webui and identify the owning seams,
not permission to edit every listed file.

| Domain owner | Immediate owning seams | Precise remaining question and required consumer proof |
| --- | --- | --- |
| Owner0/0200: auth and five VPS scripts | lib/mock/scenarios/auth.cjs, vps-lifecycle.cjs, vps-user-core.cjs; lib/pages/vps.cjs and webui.cjs; authored auth/five VPS specs | Establish the exact admin-to-member HTTP failure, then full member/admin create submission, actual response envelope and state, notification/session redirect and returned VPS detail DOM. User-core route.list needs the exact source-supported query difference. A failed notification assertion does not prove a failed create. |
| Owner1/0201: admin/misc/users-admin | lib/mock/scenarios/admin-cluster.cjs, misc-pages.cjs, users-admin.cjs and corresponding specs/helpers | Identify the exact cluster.help/help-view query and userdata.create body difference through the real serializer; complete the owning action and returned page/state. Establish the Czech state-choice contract from the actual descriptor, owning renderer and option values/labels. No speculative field or enum addition. |
| Owner2/0202: networking/self-service | lib/mock/scenarios/networking-dns.cjs, users-self-service.cjs; specs/networking.spec.cjs, dns.spec.cjs, users-self-service.spec.cjs and their page helpers | Establish the admin user-top HTTP failure, actual admin DNS record-user control contract, and payment-instructions link visibility/target under the authored role and state. No fixture repair follows merely from an HTTP navigation error or an absent locator. |
| Owner3/0203: readonly/storage/advisory | lib/mock/scenarios/navigation-readonly.cjs, storage.cjs, security-advisories.cjs and corresponding specs/helpers | Complete the member chain detail with its actual role projection; distinguish storage's primary failure from the finally-language replacement; prove the not-affected note's exact authored state and returned DOM. The first two storage cases passed, not the whole script. |

**Shared VPS return contract already established from source:** new-submit in
page_adminvps.php124–204 performs the guarded create, queues “VPS create” plus
the resolved ID and boot/manual message, then redirects to that ID's info page.
notify_user/show_notification store and consume the real session notification;
XTemplate.perex appends a repeatable main.perex block. Multiple div#perex blocks
are therefore supported by the product. The current helper applies a scalar
toContainText assertion to all#perex. Owner0 now identifies the user-core second
block as **Action failed**, beside the expected create notice. A locator-only
change would conceal a returned-page error. No .first(), lowered count,
fabricated notification, manual session injection or skipped returned page is
released. The later complete-action results below supersede the initial unknown
mutation-stage limit without changing any native result.

**Common acceptance and evidence limits:** preserve all finite methods, paths,
queries, bodies, counts, order, state effects, role projections and real session/
CSRF handling. A candidate request mismatch is a diagnostic category until the
owning source and actual serialization establish its exact contract. No global
fallback, authentication/metadata framework, relaxed minima, permission
promotion or production warning repair. Existing exact normal-E_ALL warning
observations and original strict failures keep their recorded scopes; a new
warning or exception is a new stopping boundary, not an automatic allowance.

Before another whole browser batch, each changed boundary needs the cheapest
faithful existing check of the **complete failing action and returned page/state**:
use actual packaged PHP/HaveAPI, retained descriptors, authored inputs and normal
session/CSRF/redirect/notification behavior. Assert exact accepted mutation and
state, expected destination and DOM, plus zero unexpected/rejected calls and the
existing negative controls. Pure dispatcher/envelope tests supplement this;
isolated rendering or a fabricated successful response cannot replace it.
Preserve the first failure if a finally/restore action also fails. Missing server
exception evidence stays unknown until the bounded owner establishes it.
If the remaining uncertainty is browser-only DOM/JavaScript/timing, identify that
limit explicitly for lead's smallest affected browser release; do not label a
PHP-only check complete browser proof.

Independent corrections may be released as soon as their source contract and
complete-action proof boundary settle; unrelated unknown HTTP failures need not hold them.
Shared lib/pages/webui.cjs and mock-session.test.cjs changes require an explicit
lead-owned writer window and actual handoff, not concurrent domain edits. Keep
the batch coherent before fresh preparation. Existing successful PHP, locale,
Node and backend evidence is reusable only for unchanged inputs and proven
scopes; no unchanged fullNode/locale/backend replay for confidence. Later whole
affected browser scripts, normal commits/hooks, affected independent review,
publication and preparation/runtime remain lead-owned obligations. Fixture or
test changes alter source/preparation identity; do not relabel0054/0055 or any
original0056 result as proof of the successor. No product/API/persisted-state
migration or policy compatibility change is implied.

**0199 current sufficient boundary:** the next observable deliverables are the
four owners' bounded source/complete-action conclusions and exact candidate
contracts or first unresolved failure locations. The source correction remains
held wherever that evidence is absent; the three candidate categories alone do
not specify new accepted queries/bodies. Precise current uncertainties are in
the domain table, with no pending global design choice or infrastructure work.
Consequential owner facts return through architect/lead before widening source
scope; independent settled fixes need not wait for unrelated diagnoses.
Architect effects are immediate source/retained-design reads, this design.md
update and same-session clarification/report delivery only, all joined. No
source/test/helper/check/Git/Nix/runtime/history/lifecycle mutation or allocation
was performed by architect.

### 0202 source contracts and finalized proof limits

Owner2's early source facts correct user-top to the **admin** journey
(networking.spec.cjs314), not the member. page_networking.php484 passes the
network_interface_accounting.user_top action to Pagination, then563 invokes it;
the private networking projection currently retains only index. This is a
consumed-action omission. Owner2's complete admin page reproduces Pagination151
TypeError (false instead of Action), from page_networking482, before any API
call; it still does not establish the native HTTP status/first exception.
The smallest prospective repair belongs in networking-dns.cjs's admin action
projection and one finite actual user_top response contract, preserving member
index-only permissions and existing accounting.index. Exact endpoint, input
serialization, output namespace/fields and finite bound must come from the
captured admin descriptor and authored complete page; do not alias index,
invent a success body or broaden common actions. The frozen0054 descriptor has
only index and cannot provide this new action. It is the **consumed-action union
projection**, not full raw capture: project-metadata.cjs23–43 projects all
registered scenarios, and webui-prepared-suite.nix135–156 excludes raw full
descriptions from the output. Absence does not prove a producer/API defect.
Use the shared authoritative capture dependency below, not an invented alias
or a descriptor copied from another action.

The DNS record-user control has a separate source contradiction:
showDnsRecordUser(zone) is exactly isAdmin() && !zone.user_id, while the named
admin_record916 fixture is owned by member2. The authored admin zone-show and
record-edit checks explicitly require the User input. The smallest candidate
is **only that named zone's** consistent user:null/user_id:null ownership;
retain record ownership, IDs, linked zone references and every other zone.
Do not promote the caller, change product visibility, weaken the assertion or
convert all admin/member zones. Complete actual admin zone-show plus admin
record-edit must demonstrate those controls with the retained record value;
owned-zone and member contexts must preserve the absence of that admin-only
input. Preserve actual list/filter and role semantics for consumers of the
changed zone, all existing method/query/body/count bounds and forbidden writes.
Owner2's full baseline zone916 and edit1005 rendered with4+1 accepted GETs,
zero warnings/rejections and zero User inputs, confirming the condition. The
candidate contract is sufficient for lead's bounded source/proof release;
candidate complete-page proof remains required. No DNS rejection is attributed.

The payment link is gated by **resource presence**: payments_enabled() tests
$api->user_payment, and print_editm uses that condition for both the payment
row and sidebar. The private self-service projection includes
user.get_payment_instructions but omits user_payment. Existing metadata.cjs
already retains a captured resource for an entry with an empty action list;
therefore add the local user projection entry **user_payment: []**. Owner2
established both the captured member resource and real-client acceptance of
actions{}. This uses the existing interface,
adds no action permission, synthetic descriptor, payment read/write route or
general capability mechanism. The same actual PHP session completed the member
profile(5 GETs), its real link and instructions page(2 GETs): correct body,
payment route count1, rejected0 and no user_payment request. Profile warnings
are exactly the previously allowed103/125; target warnings0, startup151 separate.
This sufficient local correction preserves forbidden admin-finance controls and
zero mutation effects. The earlier separate-session target proof stays separately
limited. Final0202 safe receipt is .gems/p2-0202/diagnosis.json,
SHA aa13f89b05d5bc9dfc3bda4c26b5c3b7a34f02b202486de39fac4d0d0e75f23b.
Do not rerun this unchanged complete sequence merely for confidence; bind its
candidate to the source correction and run focused projection/strict controls.

### Independent0201 corrections, sufficient for lead release

Owner1 owns the following three local corrections and relevant existing focused
controls, after lead grants the source/shared-test windows. Its final0201 safe
receipt SHA is8724689572bc428d80cc5f3f586369ffe3298cc643a842b84666b7ae4d7119dd.
Native query/body bytes are unavailable under the retained privacy contract;
do not recover them or claim native byte equality. The actual-client source
proofs below establish corrections independently of that attribution limit.

* **admin-cluster.cjs:** extend only cluster.help-view's finite query predicate
  with page=login AND action=logout; retain exact view=true, limit1000, admin
  header, null body, empty result and min1/max111. Do not broaden other login
  contexts, management queries, roles or the bound. The complete real CSRF
  logout/revoke and actual footer reproduce this query rejection without a
  warning; it is not count exhaustion. Focused controls reject absent/wrong
  action, other page, extra key/body and wrong identity. Complete corrected
  logout through its returned login DOM and actual footer, preserving revoke,
  session destruction and normal login form; no earlier help CRUD/46-context
  replay. Include this one tuple in the existing finite-context test.
* **specs/users-admin.spec.cjs:** the Czech finance check owns exact option
  values and translations, not incidental JSON-map order. Assert exactly four
  unique value/label pairs: ignored/ignorováno, processed/zpracováno,
  queued/ve frontě, unmatched/bez shody. Compare pairs in a stable local order
  and retain exact cardinality/uniqueness, existing selected-value behavior and
  the processed row text; do not use partial containment or discard duplicates.
  No enum, locale, descriptor or product edit. Actual full finance mutations,
  feedback/returns and Czech list already passed9 PHP/15 accepted calls,
  two exact mutations, warnings/rejections0; retain that proof. Validate the
  amended assertion against those actual DOM pairs and touched syntax; no
  unchanged locale-cycle replay or generic assertion helper is needed.
* **misc-pages.cjs:** the authored textarea has two line endings; actual form
  submission and Client serialization preserve CRLF, while the strict fixture
  expects LF. Use the exact authored script serialized with CRLF as the create
  AND edit content expectation. Keep all other bytes, trailing newline, literal
  backslash-n, keys, label/format checks, ownership and state/order/counts.
  Do not normalize arbitrary incoming text, trim it, or accept mixed/bare CR
  and altered commands. Existing pure controls must accept that exact wire
  string and reject other content. Complete real create with session/CSRF,
  notification/redirect/list and the subsequent edit round trip before browser
  release. The original strict body failure/mutation0 and subsequent
  Response.php79 error-envelope warning remain failures; no envelope repair or
  warning tolerance is included.

### Independent0203 corrections and advisory limit

**Readonly:** navigation-readonly.cjs's chain701 row authors user although the
member descriptor omits it; complete member detail stops at client101 after
one accepted GET. In the three existing chain.list/chain.show/transaction.list
responses use explicit fresh member wire copies: omit chain.user and transaction
user/type/priority/urgent/input/output, including the nested chain.user. Keep
every other value, canonical/admin row, envelope, predicate and min/max/order.
Use the settled0193 Bearer-first effective-token rule locally for declared
admin1/member2, with a pre-count match guard on these three reads; missing or
unknown identity must not select admin. No exported auth helper or session/engine
change. Here chain.list allows limit25, so its accepted queries do not overlap
the unchanged shared sidebar's exact limit10 contract. Focused role/identity
and strict-request controls cover the three reads, then complete actual member
701 detail and unchanged admin detail. This is a sufficient bounded candidate
brief, not a claim that the unreached transaction fields already caused native
failure. No repeat unrelated history proof.

**Storage:** add only the admin's consumed language.index and user.update
projections in storage.cjs and finite preference routes for the authored third
test. Its successful path invokes Lang.change EN, CS, then finally EN: three
language-index reads, three user1 shows and three numeric PUTs with bodies
{user:{language:1}}, {user:{language:2}}, {user:{language:1}}, ordered/min=max1
per write. Use existing captured typed language/user rows and persist the same
admin row's language for current-user readback; exact admin identity/query/body,
no extra fields or member update permission. Language preference route IDs stay
outside storage.mutate.*, which measures the untouched storage effects; this
does not authorize any cleanup mutation. Confirm any additional actual
bootstrap read against owning source before adding an allowance. Full authored
dataset106/return pages already pass; complete the actual EN/CS confirmation
DOM and final restoration with native locale+session/CSRF, while all storage
mutation counts remain unchanged. Preserve first-body versus finally errors.
The missing language action is proven, but the original masked primary remains
unknown. Prior NAS125/100 observations are separate and do not widen this check.

**Advisory:** no note/row/predicate/locator correction is justified. The real
create/publication/not-affected POST/show sequence passed48 calls(8 writes),
zero warnings/rejections, with persisted node13 note and correct show DOM.
Native failure was still on the status form; text in a select is not proof of
a completed POST/redirect, and note input.value is not show-page text. The
smallest remaining browser check is that one authored submission from its
prerequisite state: inspect native form validity, whether a POST occurs, actual
outcome/URL/perex and returned show DOM. Reuse existing browser facilities under
a separate lead release; do not import PHP state into a guest, bypass HTML5
validation or waive prerequisite mutations. Whole affected script remains the
integration obligation: prefer observing this transition during the next
legitimately released whole advisory script, retaining its success if complete
rather than repeating it unchanged. No separate diagnostic campaign or new
capture framework is implied.

### 0200 settled fixes and member-return boundary

Owner0's final63607e844d32160aee5871c7be5548cf5bda75aceb3fe8debc56bac2cd0c3349
proves all five real create401 submissions once, real CSRF/serializer/state,
queued notice and native redirect. It does not prove returned member DOM or
native HTTP status. Auth's complete admin profile fails on the absent child
resource; admin VPS returns fail on absent ip_address. User-core's additional
perex is an error, not a reason to weaken notification matching.

**Independent source package:** in auth.cjs declare only admin consumed
user.totp_device.index and user.webauthn_credential.index, with the two exact
user2 count-only GETs enabled=true/limit0/meta.count=true, null body, admin1
identity, empty typed arrays/count0 and min=max1 each for the single authored
admin profile visit. Preserve auth language/OAuth/borrowed-session contracts.
Complete that profile then ordinary switch/regain/return under the previously
recorded exact warning limits; no generic MFA simulation or new warnings.
In vps-lifecycle.cjs retain the existing finite ip-addresses route and add its
consumed ip_address.index to the frame's user/admin projections. No route or
count widening is needed for those four frames.

In vps-user-core.cjs preserve the authored3402 attach/detach contract. Add only
the returned-info tuples for3401 and3403: ip_address network_interface plus
order=interface/includes=network; adjacent host_ip_address network_interface,
assigned=true, order=interface/includes=ip_address__network. Both return empty
arrays regardless of3402's attachment state. Retain the old3402 predicates,
allocation filters, writes and maxima; do not extend every filter combination
to the other interfaces or leak their sibling's route/host row. The second
tuple follows vps.forms2211–2222 in the same complete returned-info path. Prove
these exact positives/negatives and attachment isolation before complete
create/redirect/info checks for each affected frame. No shared notification
helper edit is included.

**Lead-authorized normal-E_ALL observation:** only the three previously stopped
member create401 returned-info pages, same actual session/product/role, may
retain the newly established missing in_rescue_mode E_WARNING at
ResourceInstance.php101 called by page_adminvps.php1316. Preserve original strict
failures, measure exact count/sites per page and stop on every additional
unapproved warning/error. No metadata promotion, fake field/default, swallowed
exception or session/notification injection; never label this clean/strict or
infer native status. This authorization is for the next allocated owner0 proof
package, not an architect execution or broader policy.

**Narrow alternative for lead disposition:** immediate actual client source
shows that a present wire attribute enters descriptor lookup at101; an absent
attribute goes through Resource.__get/findObject and returns false. The fixture
already authors in_rescue_mode:false although the real member Show excludes it.
Thus this boundary also admits the same explicit role-wire correction used in
accepted0187, rather than a fake value or descriptor promotion. The current
frame's six fields present in admin Show/Index but absent in member Show/Index
are in_rescue_mode, autostart_enable, autostart_priority, map_mode, info and
cpu_limit. A fresh member copy in the frame's existing Show/Index responses can
omit exactly these six while preserving canonical/admin rows, all other values
and predicates; no dynamic metadata filter. Known identity must be validated
before acceptance for these role-selected reads, following existing session
precedence for declared admin1/member2/member3. Lead must choose/release this
source extension; it is not yet a demonstrated complete candidate. Prefer a
strict complete return proof of correct role wire over extending tolerance;
the separately authorized normal observation remains accurately scoped.

### One authoritative metadata dependency, not per-domain preparations

New private projections must use actual current-source descriptors. Owners can
author settled scalar rows/query/body/role-copy changes and run focused existing
controls before generation. They can reuse0054 only where the required action
already exists in its correct role/locale union, with exact inputs and the
candidate delta recorded. Payment presence, DNS ownership, logout, finance
option mapping, CRLF and readonly wire candidates do not inherently need a new
API capture. Auth MFA, VPS index and storage language/update can use that same
union if the owner confirms the required descriptors are present; do not treat
a scenario omission as a missing raw API capability.

The new admin user_top action requires authoritative generated data. Lead may
release **one shared raw authoring capture using the existing prepare_fixtures.rb /
capture_metadata.rb producer** once its API/product/seed/generator/profile/lock
inputs are bound. Raw capture does not load moving scenarios. Projection with
project-metadata.cjs waits for the frozen registry/factory/helper dependency
snapshot and actual auth-source; the shared test is not a projector input.
Retain the ordinary isolated seed, all-plugin roles/locales, dependency/source
provenance and six-role/locale PHP parser controls at their proper stages.
Keep raw and derived directories distinct and immutable; no handcrafted
descriptor, alias, selective merge or substitute API. The actual output establishes
actual action path, namespaces, parameter/output types and serialized request
for owner2's exact finite user_top route and complete admin page proof. If the
raw action is absent, stop that contract for producer/source disposition;
unrelated corrections can continue. Reprojecting the same bound immutable raw
capture with final scenario declarations uses the existing projector; record
the resulting source/action union rather than relabelling old receipts.

Do not run a whole preparation per domain. The common authoring capture is not
claimed as final preparation or browser proof. Once source/quick proof is sealed,
normal hooks/commit/affected review and the single coherent successor full
preparation remain lead-owned; all required full-PHP/locale/Node controls and
input/root/native/private gates remain. Complete every affected action/return
against authoritative descriptors before a whole browser batch. Capture/proof
execution, source/shared-test writer order and any smallest advisory browser
observation require lead allocation; no automatic task or operation follows.

### Bounded0206/0207 continuation: bootstrap and returned-form closure

Owner0 reports the released MFA profile passes10 calls/count1 per child; four
complete strict VPS create/notice/return sequences pass25 calls, one perex and
no rejection. Retain those exact scopes. User-core now passes the released
assigned-address tuple but stops at the immediately following available-address
form. The original new rejection and secondary Response.php79 warning remain
failures, not permission to repair the rejection envelope or hide errors.

**0207 user-core only, sufficient source extension for lead release:**
vps.forms2250–2252 invokes get_free_host_addr_list twice for every returned
interface; functions.lib.php93–126 constructs the exact requests. In the
existing vps-user-core.cjs host-addresses predicate, for3401/3403 accept the
existing assigned tuple OR either of these two additional complete tuples:
GET /v7.0/host_ip_addresses, null body, `_meta[includes]=ip_address`,
host_ip_address[network_interface]=the selected3401/3403,
host_ip_address[version]=4, host_ip_address[assigned]=false,
host_ip_address[limit]=25, and host_ip_address[role]=public_access OR
private_access. Use the actual serialized string values; no order, vps, user,
location or extra key is admitted in these two branches. Both return the
existing typed empty array irrespective of3402's attachment state. Preserve
the3402 predicates/selection/attach cycle, existing route identity/count bounds,
all mutation effects and the already released returned-info predicates.

The form's IPv6 call is conditional on node.location.has_ipv6. The current
frame location does not author that flag, and the unchanged frame host route
admits version4 only; the passing returns do not establish an IPv6 request.
Do not enable IPv6, add version6/no-role acceptance or copy unrelated host
selection combinations. A contradictory bound input is a new explicit question,
not an automatic allowance. Focused controls cover public/private positives for
both interfaces, missing/wrong role/version/include/limit/extra fields and
3402 isolation. Complete the failed user-core401 submit→notice→returned info
including the available-address controls and no Action failed perex. Reuse the
four unchanged successful frame proofs. No descriptor-generation dependency is
introduced by these existing-host-action tuples; shared test edits retain the
lead's exclusive window.

**0207 context-switch observation proposal, lead release required:** the first
real switch_context POST now stops at page_login.php82 because a legitimate
new admin session has no context_switch key. loginUser does not initialize it;
public/index.php127 explicitly handles its absence. The owning guard directly
reads it before the POST/CSRF checks; successful switchUserContext sets it true
before regain. This is a source-proven product warning, not missing fixture
data or permission to seed the session. Preserve the original strict failure.
The smallest observation extension retains only this exact undefined
context_switch E_WARNING at page_login.php82 for the authored first admin→member
switch, alongside only the already accepted login.lib.php244 warning kinds.
Use normal E_ALL, actual form/session/CSRF and ordinary switch/regain redirects;
measure warnings at their exact callsites, retain them in evidence and stop on
any additional unapproved warning/error. Do not edit product, initialize the
missing session key, hide output or call the result clean. Successful switch
must use the existing finite borrowed-session contract, restore admin through
the ordinary regain path and preserve the existing CSRF/zero-effect controls.
This proposal does not itself release execution or a warning-policy change.

**0206 storage bootstrap correction, sufficient for lead release:** the three
Lang.change calls are not the only language-index consumers. Actual loginUser
calls user_language_code; ResourceInstance association/isset behavior reaches
lang_code_by_id/list even with a resolved language. The authored first two tests
log in member2; the third logs in admin1. Declaring a private languages route
removes withSession's default language route, so preserve all three bootstraps
locally. Replace the three-read admin declaration with min=max4 (one admin
bootstrap plus EN/CS/final-EN); add a separate member2-only language read with
min=max2 (the two member bootstraps). Keep the same captured typed EN/CS rows,
exact empty query/null body and explicit Bearer identity. No anonymous/unknown
fallback, shared-session edit or member language.index/update projection is
added: bootstrap uses its existing pre-authenticated-description sequence.
Admin user shows remain3 and ordered numeric preference PUTs remain1/2/1,
min=max1 each, outside storage.mutate.*. Preserve zero storage effects.
Owner3's actual bootstrap measured four accepted calls, not the scratch driver's
expected three; retain that mismatch as a harness error. Focused full-factory
controls must cover both bootstrap roles and later preferences, exact counts,
unknown identities and wrong-body/query negatives, followed by the already
required complete locale/return proof. This source-derived total of six
language reads supersedes the earlier three-read declaration; it is not padding
from an observed failure or a new general cap.

**0208 preparation fact, no execution claim:** owner2 reports940 raw-producer
inputs byte-equal to immutable6h1x7i3q88pk9n0dik49cdxfgrv1x0r9-source and has
sealed an unrun command/receipt. Its source_id identifies that raw input fileset,
not final batch or prepared equality. Exact declared gems/wrappedRuby/application
outputs are absent with derivations retained; lead owns prerequisite restoration
and proposed0057 release. Future .gems/p2-0208-capture/raw role/locale/config
documents/provenance/hash manifest do not yet exist. Treat neither the unrun
command nor its future path as an output handoff. Once real capture exists,
owner2 reports the actual admin UserTop descriptor; absence stops that contract.
No additional source window, capture, Nix or proof action is allocated here.

### Consequential0207 CSRF initialization boundary: sufficient observation brief

Owner0's released available-host correction now passes its focused control and
the complete strict user-core401 create→notice→info return:25 accepted calls,
one perex, no rejection. Together with the four retained unchanged sequences,
all five frame returns pass within their recorded0054-overlay scope. Preserve
those results without replay. Shared-test ownership still requires the actual
direct owner3 handoff and lead's release; this clarification changes no source
or test ownership and adds no descriptor/capture dependency.

The actual auth switch POST, using the retained real session/form, completes
seven accepted calls with no rejection, member2's borrowed session,
context_switch=true and native redirect/exit. Its normal-E_ALL evidence retains
page_login.php82 once and the two established login.lib.php244 warnings; startup
pagination151 remains separately labelled. The following member-home GET stops
after six accepted calls/no rejection at security.lib.php17, undefined
`$_SESSION['csrf_base']`, through XTemplate.logbox496/public index330. Preserve
that new strict stop and every earlier receipt; return and regain are incomplete.

**Immediate source conclusion:** in the bound qi3b product, loginUser53–85
destroys/starts a session and then calls csrf_init(), which creates the random
base and empty token store. switchUserContext194–248 destroys/starts a session
and establishes the borrowed identity without that initializer. Public index
does not supply it before logbox. This is a product session-initialization
omission; no fixture row, descriptor or missing harness form value supplies the
base. csrf_token17 hashes the base, name and microtime, then stores the token;
csrf_check requires the matching session-stored token. The missing intended
random base is established. These facts do not demonstrate a CSRF bypass or
establish adequate token unpredictability. The existing
webui/tests/Regression/CsrfContextSwitchTest.php stubs csrf_token/csrf_check and
switchUserContext, so its request-method/entry-CSRF coverage does not cover this
actual session transition.

**Proposed finite normal-E_ALL observation, execution requires lead release:**
owner0 may complete only this authored member2 home return and the existing
regain-admin→about return using the actual switched session and product. Reuse
the retained real state when faithful; if the interrupted request's persisted
state cannot be reused, identify the necessary affected transition before any
repeat. Do not replay MFA profiles, VPS sequences, locale cycles or unrelated
auth tests. Keep all existing request predicates, identity checks, CSRF logic,
state/count bounds and browser assertions. Add only the exact missing
csrf_base E_WARNING at security.lib.php17 called by logbox496 on this first
member-home return to the separately labelled observation. Require and record
its single occurrence; a different callsite, count, warning or exception stops.
Keep the warning natively emitted and retained. Let the actual csrf_token code
create/store its token; no csrf_init call from the harness, session/default/base
seeding, copied admin token, synthetic token or warning-output suppression.
Later common-token reads use the existing cached token. Do not generalize this
allowance to another token name, page, role or session.

Acceptance for this observation is the complete member returned DOM and queued
switch notice, correct member identity/privilege presentation, actual authored
regain request, borrowed-token revocation and restored original admin session,
then the complete about DOM with admin presentation and no unexpected perex,
request rejection or new warning. regainAdminUser255–276 restores the saved
admin session, including its original initialized CSRF state; no extra
csrf_base warning is authorized there. Record only safe token-state booleans,
identities and counts; retain private session/token/DOM bytes privately. Preserve
the existing invalid-CSRF/zero-mutation obligations within their proven scopes.
This observation can establish finite fixture/action/returned-DOM compatibility
under current normal PHP behavior. It cannot certify correct CSRF initialization,
token security, warning-free auth, native HTTP status or whole-browser success.

**Scope and recovery:** no product correction is released. The conventional
product remedy would initialize the new borrowed session through the existing
csrf_init() contract, with real old/new-token and switch/return/regain regression
coverage; that is a separate explicit product-scope decision. The present
test-fixture package must neither disguise that omission nor import such a
repair through its harness. Lead may release the finite observation or retain
the auth proof as blocked; source/test seal and the five independent VPS passes
need not be held for additional unchanged checks. Original strict failures and
the disclosed product limitation remain in the final evidence either way.
All19 browser scripts and hosted full acceptance remain required at their
ordinary later stage. This design addendum is technically sufficient; architect
performed only immediate source reads and this design edit, with no check,
runtime, source, history or lifecycle action.

### Consequential0207 consumed-notice boundary and minimal repeat

Owner0 has frozen/released source7ccefe96 and diff f73ba6ee, with shared test
9458a55b (147643 bytes, mode0644), preserved ae644135262 prefix and four focused
groups passing. No source/test amendment follows from this observation gap.
The retained strict result shows notification already consumed and persisted
absent, with csrf_base still absent; no observation was launched after that
discovery. Actual functions.lib.php256–267 calls perex and unsets the notice;
public index154 invokes it before the later logbox496/security17 stop. Retrying
that member-home GET cannot recover the first returned notice through normal
product behavior. Preserve the queued-notice POST evidence and failed-return
evidence as separate partial results. A resumed page plus those results does
not satisfy the complete first-return/notice acceptance above.

**Sufficient minimal repeat proposal for lead release:** use ordinary
regain_admin from the retained real borrowed session to restore its original
admin session. Keep this recovery and its actual revoke/redirect effects in
the existing attempt's ledger; do not claim a notice-bearing member return for
that attempt. Then use one newly instantiated, unchanged auth scenario for a
separately named affected observation, preserving the real PHP session restored
by regain. Submit the retained actual switch form with its real CSRF token and
the authored home target, follow the first member-home return, then perform the
ordinary regain→about return. This is one new actual switch and its complete
return/regain sequence. It is necessary because the original first-return
state was consumed by the strict stop. No MFA profile, login, VPS or locale
replay is required by this correction.

The fresh fixture instance is significant: auth.borrowed-session and
auth.borrowed-revoke use the engine's default min=max1. A second switch in the
old ledger would violate the frozen contract. Use the existing isolated
consumer setup, with independently recorded zero-initialized fixture state and
its own real request ledger; never reset/edit old counts, widen bounds, prime
state or combine the two attempts into one passing scenario. Preserve the
original ledger and all strict stops. Check the actual restored session and
retained form/token are still faithful inputs; an unavailable/invalid real
form, session or existing isolation mechanism is a concrete setup gap, not
permission to inject notification, CSRF state, identity or a replacement form.
This proposal adds no shared helper, source window or browser assertion change.

The new observation retains only the already released exact82/244 warnings
and the proposed single security17/logbox496 warning on its first member
return. Every other warning/count/site/error stops. Require the actual new
switch notice in that first complete returned DOM, member identity, one accepted
borrowed-session creation, actual regain revocation, restored admin/about DOM
and no API rejection or unexpected failure perex. Keep initialization/security
and browser limits from the preceding brief. Unexercised whole-script minima
remain unproven; this focused result is not whole-scenario completion.

Lead owns release of this necessary additional transition and its fresh
observation instance. Until then, the auth complete-return proof remains held;
the frozen source/test work and five passing VPS sequences retain their scopes.
This addendum replaces only the earlier assumption that the interrupted
session could still supply its queued notice. No execution or source change
was performed by architect.

**Lead acceptance and remaining0199 dependency:** lead has read/accepted the
consumed-notice proposal and released the exact original-ledger regain followed
by one independent unchanged auth Scenario observation with the genuinely
restored PHP session and retained actual form/token. The preceding pending
release language is historical. No resets, priming, widening, injection or
unrelated replay is allowed. Source/test seal is accepted independently;
original partial receipts and product security/privilege limitations remain.
No additional architect auth work is needed unless a concrete gap returns.

Lead now reports raw capture0059 passed, every child joined with exit0, supplying
actual raw13/auth20 outputs to owner2/0208. This supersedes the earlier unrun
capture status. Its940-input identity remains independent of the final scenario
batch and final preparation. Owner2 owns inspection of the real UserTop
descriptor/consumer and will supply its exact proposal. Networking/shared edits
stay held until the sufficient actual-descriptor contract is recorded and
accepted by lead. All other source packages remain frozen. No fabricated
descriptor/alias, duplicate producer investigation, generation/check/runtime or
source action is authorized by this design status update.

### Settled0208 UserTop contract from actual0059 descriptors

**Sufficient independent source/proof package for lead release, owner2.** Safe
proposal .gems/p2-0208/user-top-proposal.json, SHA
b6bb37ccea61e29f75618d4d5d7a3cf86fc13b09184beea9c76bf8c5352d265d, binds the
verified13 raw/20 auth outputs and joined exit0 capture0059. Raw provenance
source59b3d263/dependency9770c202 and six loaded plugins remain separate from
final scenario/preparation identity. Captured role levels anonymous null/user1/
admin99, seed users admin1/user3 and scenario member2 are distinct concepts;
do not substitute one for another.

Actual admin EN/CS network_interface_accounting.user_top is GET
`/v7.0/network_interface_accountings/user_top`, aliases empty, input object
namespace network_interface_accounting and output object_list namespace
network_interface_accountings. Admin action hashes are8074d641 (EN) and6fe0c4f8
(CS). Member EN/CS omit the action. Its advertisement in the raw anonymous full
description has auth:true and conveys no permission or scenario exposure.
Captured inputs are Integer limit (default25/range0..1000), from_bytes/year/
month; Datetime from/to; Resource environment/location/node. There is no
from_id. Output has precisely Resource user and Integer bytes/bytes_in/
bytes_out/packets/packets_in/packets_out/year/month, without index-row id,
network_interface or vps. Preserve these captured descriptors unchanged.

Owned source is only tests/playwright/webui/lib/mock/scenarios/networking-dns.cjs;
focused controls belong to existing lib/mock-session.test.cjs under lead's
exclusive shared-file window and direct handoff. In the networking branch,
override only adminActions.network_interface_accounting to ['index','user_top'].
Keep shared/member index-only projection and the whole DNS branch unchanged,
including accepted916 ownership correction from f5091a3e. Add one explicit
accounting-user-top route, GET exact path above, min=max1 from the single
authored visit in networking.spec.cjs314. Require the exact owning admin1
Bearer credential before route acceptance, parsed null body and rawBody === ''.
Do not use the permissive common query helper. Require precisely these four
serialized query entries, including their string values:

| Key | Value |
| --- | --- |
| _meta[includes] | user |
| network_interface_accounting[limit] | 25 |
| network_interface_accounting[year] | 2026 |
| network_interface_accounting[month] | 11 |

The explicit response is ordinary ok({network_interface_accountings:[row]})
with empty envelope metadata, using the existing wire convention. The plain
aggregate row contains existing resolved userRows[2], year2026/month11,
bytes3072/in1024/out2048 and packets30/in10/out20. It is synthetic finite test
data, not captured backend output. Do not construct it with an invented row ID,
path identity or descriptor/alias. Preserve every existing accounting.index
route/predicate/body/header/count, other response, route order and state effect;
the new read changes only its own accepted count. No common helper, session,
engine, API/product, generated descriptor or browser-spec edit is needed.

Focused acceptance proves admin projection present and member absent; exact
positive once with typed nine-field row; missing/member/unknown credentials;
wrong data method/path; each missing/wrong/extra query field, including count,
from_id, from_bytes or a filter; nonempty body including serialized JSON null;
and the excess second request. Invalid data requests return599 without accepted
count/state/mutation changes. Exercise guard negatives before exhausting the
route, or on independent fresh instances, so max1 cannot mask a missing guard.
Keep ordinary shared preflight behavior unchanged. Preserve existing index and
DNS controls without unchanged full-Node/locale replay.

Cheapest faithful positive proof is owner2's existing strict complete actual
PHP/HaveAPI/session consumer at the authored ADMIN URL, using the bound0054
product/client and metadata derived from0059 raw through the existing projector.
Immediate page_networking478–596 constructs three filter lists then calls
UserTop with the four entries above; the real emitted request is not yet
observed and must be asserted during this proof. Require complete filter form,
Top users heading, typed table, member login/link,2026/11 and expected traffic
values; real Action-specific ResourceInstanceList and resolved user association
must work without extra user-show or invented index fields. Measure the expected
three filter-list GETs plus one UserTop GET, zero mutations/rejections/consumer
warnings. Retain separately the known startup151 deprecation. Stop on any new
consumer gap; no new warning allowance follows. The old false-Action TypeError
and unknown native HTTP status remain recorded.

Freeze the final registry/factory/projector/helper/auth-source snapshot after
this action declaration, then project the same immutable0059 raw into a distinct
derived directory and run the existing six-role/locale real-PHP parser. Shared
test is not a projector input. Record exact resulting action union and input
identity. No raw capture/DB repeat or per-domain full preparation is needed.
Full preparation, affected whole browser scripts/all19 and hosted full remain
later lead-owned obligations; page proof establishes no real backend permission,
physical effect or whole-browser success. This bounded fixture change has no
database/persisted-product compatibility change; recovery retains the previous
source and immutable raw/derived/failed evidence without mixing receipts.
Auth recovery is independent and does not hold this sufficient UserTop contract.

### Consequential0207 borrowed-token revoke envelope and fresh affected proof

**Response correction sufficient for lead release, owner0.** The authorized
original-ledger regain accepted cluster GET and borrowed-revoke POST (HTTP200,
no rejected request), then the actual HaveAPI decoder stopped at Response.php59
on missing response.token. Receipt614f95d3 preserves this failure, all original
counts and the spent revoke count1. Admin restoration and the independent
notice-bearing observation were not reached; the PHP session remains member2
borrowed context. All processes are joined. Keep that failed attempt immutable.

Actual0054 user.en authentication.token.resources.token.actions.revoke declares
POST /_auth/token/tokens/revoke, object input namespace token/empty parameters,
and object output namespace token/empty parameters. The smallest source change
is only auth.cjs auth.borrowed-revoke response from ok({}) to ok({token:{}}).
Preserve the actual request body {}, existing borrowed-token header, empty
query, method/path, min=max1, order and all state effects. The namespace belongs
in the response; do not change the empty submitted body to {token:{}}. Return
an empty JSON object, without invented token/complete fields, ID, path arguments,
descriptor/action additions or authentication promotion. All other auth and VPS
bytes remain outside this correction. Any targeted amendment to existing
mock-session.test.cjs requires lead's renewed exclusive shared-file window and
direct handoff; previous source/shared seals remain the immutable predecessor.

Immediate coupled decoding has been compared in the bound product/client:
Token.setup constructs the resource from the captured authentication descriptor;
Token.logout invokes revoke. Client.call constructs an object ResourceInstance,
which reads response.token and the existing envelope _meta, with absent
path_params defaulting to[]. Thus ordinary ok({token:{}}) supplies the entire
declared empty-object contract without extra metadata. Successful Client.logout
then changes to NoAuth and clears the description; authenticate('oauth2', saved
admin token) performs ordinary anonymous setup followed by authenticated admin
setup. These existing description responses must remain complete and correctly
bound. regainAdminUser subsequently restores original_admin and redirects.
OAuth2 revoke at the authored final logout uses Request.send directly and does
not use this Action object decoder; no parallel namespace repair is justified.
Response59 and every other malformed-response warning remain strict failures.

**Faithful recovery disposition:** the original revoke has already been accepted
once. Do not retry regain in that ledger, reset it, manufacture restored admin
state, or move the already-revoked transition to fresh counters and call it a
successful recovery. Retain the original attempt as accepted revoke plus failed
decode/no restore. The previous original-ledger-regain continuation is now
unavailable. The smallest complete replacement is one separately named isolated
attempt using the corrected unchanged factory and a new normal PHP/admin login,
then the full actual member2 edit page to obtain its real switch form/token,
one switch POST, first member-home notice/DOM, regain→about and the authored
admin logout. A new session requires a fresh real form; this necessary login/
profile setup supersedes the earlier no-login/no-MFA-replay preference only for
this affected attempt. Do not copy the old hidden CSRF token into a new session,
initialize session keys in the harness, inject a notice or reconstruct the form.
No VPS, locale-cycle or unrelated auth-script replay is required. Leave the old
session evidence intact; this is a fresh proof, not successful restoration of
the failed attempt or authorization for session cleanup.

Before that complete journey, use the existing focused controls and actual
client/captured auth descriptor to prove the corrected empty token object is
decoded through Token/Client.logout without a consumer warning and reaches the
ordinary post-logout provider state. Keep this isolated control's fixture ledger
separate from the complete journey. Guard/header/body/query negatives and excess
second revoke retain599 and unchanged accepted counts/state; no minima reduction.
The full journey must use real serializers/session/CSRF, one borrowed creation
and one revoke in its own unchanged ledger, ordinary anonymous/admin description
loads, the actual switch notice in first returned DOM, member privilege view,
restored admin/about view and normal final logout feedback. Record actual calls
and zero rejections/mutations outside the authored transitions. Full-script
minima beyond this affected test remain unproven.

Keep only the already released exact page82/login244 and single
security17/logbox496 normal-E_ALL observations at their established transitions;
startup151 is separate. Preserve native warning emission, strict failures and
all CSRF initialization/security and privilege limitations. Any other warning,
decoder error or new request boundary stops the proof; do not widen policy.
This source correction uses an already captured0054 action and needs no raw
capture repeat, product/metadata change or general helper. Lead owns source/test
windows and the fresh affected proof release. UserTop and the five strict VPS
passes remain independent. Architect performed only immediate source/descriptor
reads and this design edit; no correction or observation was executed here.

### Final0207 disposition: partial auth PHP proof, whole-browser return acceptance

Owner0 final receipt .gems/p0-0207/revoke-fix/final-receipt.json SHA
18e43b3de3e370515d0de8fb0e231145fe7f56b04393d4e4ec695e012db000d1 retains
the corrected Token/Client.logout control PASS: one accepted revoke with
submitted{}, decoded token{}, NoAuth provider and null description, zero
consumer warnings/rejections. Auth source4cb6ece2 is frozen; sharedce5d04a6
(155691 bytes) preserves the full afac153590-byte predecessor and adds the one
passing regression. All source/check effects are joined and windows released.
The original malformed-response failure remains; no decoding warning is excused.

The separately authorized fresh journey is **partial**: four PHP invocations,
27 accepted calls/no rejections; real login/profile/form/switch and known82/244
warnings are retained. The first member-home render emits the allowed
security17/logbox496 common-token warning and stores that real token, then
strictly stops at security17 through gettext_lang.lib272 for token name language.
csrf_base is still absent. No language token, final returned HTML, regain,
about or final logout is proven. Preserve the earlier strict and partial
receipts, consumed-notice limitation, startup151 disclosure, incomplete privilege
label and missing-random-base security limitation. Do not combine partial
attempts into one successful complete auth journey.

Immediate bound first-return callers explain the whole observed token boundary:

| Actual caller | Token and consequence |
| --- | --- |
| public index330 → XTemplate.logbox496 | First common token reaches missing csrf_base at security17. |
| XTemplate.logbox534, for remembered accounts | Requests common again; the existing cached token is reused. |
| public index359 → Lang.lang_switcher210 → languageSwitchTokenParam272 | Requests language, a separate cache entry; this is the observed second strict stop. Later locale entries would reuse that token only if generation completed. |

csrf_token caches by name and never initializes the missing base. The bound
home page has no form-token request; auth does not project its optional outage/
advisory resources, and sidebar tips return early for context_switch. lang_add
only consumes the supplied token string. The generic form_csrf helper is not an
additional active token-name source on this authored home return. This is a
bounded caller assessment, not an audit or an execution claim about unreachable
pages. The previous single-site observation did not cover this second named
token. Both sites stem from the existing product initialization omission and
support no fixture, response, action or descriptor correction.

**Sufficient stopping disposition:** close this isolated PHP attempt as partial.
No additional pre-browser PHP replay, fresh campaign or warning allowance is
needed solely to observe the already explained language-token generation.
The caller inventory grants no permission to tolerate that second warning,
seed/copy CSRF state, change product code or relax assertions. The passing typed
decoder/regression establishes the released response correction within its scope.
Leave complete notice-bearing first return, member privilege/navigation view,
ordinary regain/restored admin/about and final logout to the already required
whole auth browser script after normal source/history/review/preparation gates.
That script retains its original assertions, real sessions/CSRF, finite routes/
counts and native failure reporting. Later states remain unproven; browser
success must be observed and still would not certify CSRF token security or
warning-free product behavior. A later concrete fixture failure returns to its
owner with retained evidence, without assuming its cause now.

This supersedes the requirement for another isolated complete PHP auth replay
in the preceding brief, following lead's requested partial-proof boundary. It
does not waive whole-browser/all19/hosted-full obligations. Source/test/history
progress, UserTop's separately reported complete strict page/projection proof
and the five strict VPS returns remain independent of product-warning repair.
No further source/test/capture/runtime action is proposed by this disposition.

### Settled0212 existing auth journey: two mandatory profile reads

**Sufficient narrow correction for lead release, owner0.** Owner1's coherent
candidate-v2 binds current45 projector sources, final sharedce5d and actual0208
generated assets; its three Node files run106 tests with105 passing and one
failure. The existing mock-auth.test.cjs journey leaves auth.user-totp-count
and auth.user-webauthn-count at count0 against min=max1, with no rejected
request. Keep the separately retained invalid-assets attempt distinct; it does
not establish this source failure. This gap is missing dispatches in the
aggregate fixture journey, not a missing production/action/descriptor contract.

Only tests/playwright/webui/lib/mock-auth.test.cjs may change. In the existing
test named “auth journey preserves actual rendered forms/JS and finite
session/recovery hand-offs”, use its current call helper to insert exactly two
GETs immediately after the existing user2 VPS-count call and before the
user_sessions POST, TOTP first and WebAuthn second. Actual print_editm reads mail
role recipients at86 and VPS count at139, then calls hasTotpEnabled at288 and
hasWebAuthnEnabled at289 before rendering context_switch_form at384.
functions.lib.php1692–1711 supplies enabled=true, limit=0, meta.count=true;
the actual Client serializes Boolean true as the literal string true.

| GET path | Exact parsed query map |
| --- | --- |
| /v7.0/users/2/totp_devices | totp_device[enabled]=true; totp_device[limit]=0; _meta[count]=true |
| /v7.0/users/2/webauthn_credentials | webauthn_credential[enabled]=true; webauthn_credential[limit]=0; _meta[count]=true |

Both calls pass undefined as the helper body argument, producing empty raw
body and parsed null, plus authorization: 'Bearer fixture-access-1'. Retain the
helper's existing application/json header and ordinary URL/query construction;
no new serializer/helper is needed. The actor is admin1 inspecting member2.
Each call consumes its existing typed empty collection/count0 response exactly
once through Scenario.dispatch. Do not increment counters directly, mutate
state, use member credentials, accept '1' for these Boolean query strings,
submit JSON null/body{}, or add parameters/actions/aliases. Preserve all prior
journey statements and assertions, including final scenario.result().ok and
all generated-source/view freshness controls. Existing min=max1 and the final
aggregate assertion enforce both mandatory calls without a new test suite.

Auth source4cb6ece2 and sharedce5d remain frozen. No route, minimum/maximum,
metadata, fixture state, generated asset, common helper or browser assertion
change is supported. A different failure is a specific gap for lead/design
disposition, not scope to repair adjacent tests. The partial PHP auth evidence,
product CSRF/privilege-warning limits and whole-browser acceptance remain as
recorded above; this dispatch test makes no complete PHP/browser claim.

Owner0 runs the existing focused named journey against the coherent assets,
records actual two route counts1/no rejection and the unchanged assertions,
then supplies exact final test bytes/hash and its source seal. After that seal,
the existing coherent three-Node run must be repeated with that final test and
the bound current sources/shared/generated assets; lead retains its execution
owner and release. Preserve the failed candidate-v2 receipt rather than changing
its inputs in place. Expected result is the same106-test suite passing, with
no unrelated selection or assertion changes. No fullPHP/browser/locale replay,
raw capture, projection or six-role parser rerun is needed for this test-only
change when their actual inputs remain unchanged. No persisted-product or
compatibility behavior changes; recovery retains the previous test and every
failed receipt. Only design.md was edited by architect; no check/source/runtime
or history action was performed.

## Current0216: bounded disposition of0062's nine failed scripts

Prior0199/0212 design is accepted; architect capacity and same-session retained
gpt-6-astra/xhigh/design/workspace_write were freshly verified. Only this
design.md is writable. Existing procedures/privacy boundaries are retained;
the monitor skill was read for evidence/effects semantics, with no monitor or
runtime operation started. Lead owns acceptance, reconciliation, source/shared
windows, history/review, publication and later execution.

The reviewed/published baseline is9eaa09f0df4693372b407f6ba176e10af8aea650,
tree99a6f2c5a642a09c8b730f1c3d692579f49c1609, recorded base9b913695.0214
upstream alignment remains deferred. Accepted0060 supplies106 Node tests and18
strict consumers; accepted TWO0061 packet DWudEEHP remains scoped to its two
scripts/current input. Remaining17 packet suffix8AhHMQc1 binds actual input
09c3507c828309a20b18ed519c54d937cf1c42ccf7aa7ad1bb9d987911f4fd83.

Current0062 has nine actual script failures: admin-cluster, misc-pages,
networking-dns, security-advisories and all five VPS scripts (admin-core,
admin-ops, lifecycle, user-core, user-ops). Eight attempt0 scripts pass: auth,
jumpto, navigation-readonly, storage-backup-export, transactions, userns,
users-admin and users-self-service. The parent fails. All18 atomic records
carry the current input. Preserve these passes within their assertions and
inputs; auth passing does not prove initialized CSRF state or token security.

Keep completion dimensions distinct. Actual local-native SHA18c27ea7 reports
native_complete=false/errors3, preparation binding complete/all equal and
private binding_complete=true/diagnostic_complete=false. Reported command
statuses are original1/runner1/log0/account1, guard/capture/finalizer0/final1;
source tool11058 reports exit1/1230.95s. The monitor escalation's native-complete
claim and stillRunning='none' do not override those receipts. Runtime terminal
INCOMPLETE records the missing terminal utility report. Utility termination
does not independently settle every source/cell/session effect. Owner4/0215 and
lead own the exact accounting and resolution; no diagnostic-completeness,
teardown or terminal-success claim follows here.

| Assigned retained evidence | Owner | Design dependency |
| --- | --- | --- |
| Five VPS failures and exact auth-pass assertion scope | owner0/0217 | Shared failed interface and finite correction, or exact unresolved return/action boundary. |
| Admin-cluster and networking/DNS failures | owner2/0218 | First failed action/source seam, separate networking/DNS begins and exact typed contract where established. |
| Misc-pages and security-advisory failures | owner1/0219 | Actual submit/return/state/DOM distinction; no inference that missing text proves a failed mutation. |
| Native/input/private/command effects and monitoring discrepancy | owner4/0215 | Safe reliable attribution limits and independent effect accounting; private values remain private. |

Architect uses these assigned results and immediate owning source; no duplicate
domain or packet investigation. No correction is inferred from a failed-script
label. Independent settled contracts will identify exact files/owner, request
and response types, identities, state/order/minima/maxima, assertions, current
dependencies and the cheapest faithful affected-interface proof before lead
release. Preserve original failures and distinguish fixture, product, assertion,
environment and diagnostic defects. A missing diagnostic cannot be repaired by
inventing a request or normalizing an unexplained response. No wildcard/default
success, capability promotion, count padding, warning/guard relaxation, product
repair, general helper or fresh whole campaign is authorized. Batch related
supported corrections; reuse unchanged successes only within their proven
scope. Later browser/integration obligations remain explicit and lead-owned.

At this checkpoint the concrete source contracts await0217–0219 findings;
0215 accounting is separately unresolved. No source/check/probe, Git/index/ref/
history/hook, Nix/build, guest/service/session, cleanup or lifecycle action is
permitted by this brief. Necessary safe evidence stays in the already assigned
ignored local packets/concise owner records; no private payloads, query values,
tokens, callback data or fingerprints are copied here.

### Settled0218 admin configuration: two API writes for three form submissions

**Independent sufficient correction for lead release, proposed owner2.** Native
admin-cluster stops at the changed-save notification (spec328), after the
unchanged-value form POST and notification already passed at321–322. The first
changed PUT rejects: same/restored body mismatch and changed order dependency,
all three fixture writes still count0. Source system_config_changes240–241
returns no changes for the identical typed choice; page_cluster101 invokes
update only when changes exist. All successful saves, including unchanged,
queue the existing notification and redirect to action=sysconfig.

Only admin-cluster.cjs's config-save declaration changes: remove the invented
config.save.same API mutation and its prerequisite edge, retain
config.save.changed (value notify) min=max1 with no same prerequisite, then
config.save.restored (value observe) min=max1 after changed. Preserve exact
PUT path, namespace/body types, existing identity/query constraints, response,
mode state, order of other routes and every unrelated bound. Cancel and unchanged
form submissions produce zero config PUTs; reject an initial observe PUT,
out-of-order restore, duplicates, wrong value/body/query/method/path and extra
keys without accepted count/state changes. This removes an unconsumed modeled
mutation; it does not make an actual required mutation optional.

Keep the original browser test's three form POSTs, three notifications, initial
and restored option values, warning_limit invariant, cancellation and locale
assertions. A browser POST is not an API PUT. Existing focused controls in
mock-session.test.cjs may be amended/appended only in a lead-owned exclusive
window. The cheapest faithful check uses actual configuration form/CSRF handling
and owning save/redirect/returned DOM: cancel, unchanged submit, changed submit,
restore. It must observe0/0/1/1 API writes respectively, two ordered accepted PUTs,
all three save notifications and final mode observe, unchanged warning limit,
no rejected request or new consumer warning. Reuse unchanged locale evidence;
do not repeat full locale cycles or whole PHP/browser campaigns for this edit.

Do not extend help-view contexts to sysconfig_save to accommodate this failure.
That footer query follows the current rejected-update catch path; successful
no-op/changed/restored saves redirect before rendering that footer. Preserve
help min/max111 and all existing finite contexts. A deliberately tested error
return would be a separate demonstrated consumer requirement, not a secondary
obligation of fixing this successful-save journey. Native query bytes are not
retained; the public category and source control flow establish this limit.
No product, descriptor, capture or browser-spec change is supported.

### Settled0219 misc VPS reminder: exact empty-query read

**Independent sufficient correction for lead release, proposed owner1.** The
first user reminders/userdata test now passes in0062. The second admin test
stops opening VPS101's reminder at spec229/helper88, before submitting never.
Native shows the sole misc.vps GET-query rejection/count0 and reminder.vps
count0. lifetimes_reminder_form44 calls the actual VPS show with no params;
the client emits an empty query. The same fixture route currently admits only
the console consumer's legacy `_meta[0]=includes,_meta[1]=node__location` tuple.

In misc-pages.cjs change only misc.vps's query predicate to accept exactly {}
OR that unchanged complete two-key console tuple. Preserve VPS101 identity,
GET/null-body semantics, response/role/state and existing counts; do not use a
permissive queryFields branch, allow subsets/extras, change console serialization
or copy a conventional include shape that this consumer does not emit. No raw
native query-byte claim follows. Keep reminder mutation/body/count/state and
all browser assertions untouched.

Focused existing controls cover both positives and wrong/missing/extra query
keys/values, wrong path/method/body, with rejected requests leaving counts and
state unchanged. Retain existing role behavior; add no new role allowance.
The faithful affected proof is full real admin VPS101 reminder GET → actual
CSRF never submit → existing PUT → notification/native redirect → returned
reminder form, then the unchanged console's owning show-read compatibility.
Do not synthesize reminder state/counts or bypass CSRF. Retain the accepted
earlier user reminder/userdata coverage and avoid its unchanged replay. New
warning/request boundaries stop and return to design. Scope is misc-pages.cjs
plus only necessary controls in the exclusively sequenced mock-session.test.cjs;
no product/metadata/preparation or generic helper changes are implied.

### Advisory submission and later VPS actions: current unresolved limits

Owner1 finds advisory still at the node-status form at spec302, with the two
not-affected mutation counts0 and rejected0. A heading/select option or note
input value is not proof of a POST, HTML5 validity, redirect or saved show view.
The prior48-call complete PHP action proof retains its separate scope. No
advisory fixture, note, state, assertion or locator correction is supported
yet. Owner4's existing-artifact availability check is the only retained-evidence
dependency. If that evidence is absent, any later lead-released observation
must be the exact existing submit/validity/invalid-control/POST/outcomeURL/perex/
show boundary within its normal affected browser script; no standalone campaign,
validation bypass or imported PHP state is proposed.

Owner0's early native facts place all five VPS failures after the original
initial-create return: two second custom-data creates reject their body,
user-ops stops at swap, lifecycle at password feedback, admin-ops at migration
options. Their common or distinct causes are not yet settled; no extra perex,
count, field or assertion relaxation follows. Owner0's exact source proposals
and auth-pass assertion scope remain pending. Networking landing's source
envelope/action gaps are with owner2 for the finite complete contract; a native
HTTP response-code error still does not establish500 or its first exception.

These two settled source contracts are independent of those uncertainties and
of owner4's effect-accounting resolution, but execution remains lead-released.
No capture regeneration is indicated for these existing actions. Reuse current
typed descriptors, preserve old receipts and revert only owned candidate changes
if their focused proofs fail. Later whole affected browser scripts remain
integration obligations; successful prior scripts retain only their established
scope. Source/test writer order, shared controls and any preparation/run stay
with lead. No source or check was executed by architect.

### Settled0218 networking campaign landing: actual namespaces and overview

Owner2's final safe diagnosis SHA80e077474b17021628fcc54455a61d9d96b17491dda0d0f3d05dad7efb3968bf
binds current source,0062 input and actual0060 suite/product. Ten earlier
networking/DNS examples pass, including UserTop and DNS. The campaign example
stops on the authored admin cluster landing at spec352 with a native HTTP
response-code failure and rejected0; no HTTP500 or first PHP exception is
established by retained evidence. Two immediate source contradictions are
sufficient for a bounded candidate independent of that unknown status.

**Proposed owner2 source package, lead release required:** in networking-dns.cjs,
wrap the existing13 full_stats values in the actual hash output namespace
cluster, using ok({cluster:{...the identical fields/values...}}). Preserve
cluster-full-stats method/path/query/body/state and min1/max4. Actual0060 admin
descriptor has GET /v7.0/cluster/full_stats, input cluster{} and hash output
cluster; Response59 and offsetGet require that nested object. No invented ID,
path metadata, replacement statistics or decoder fallback is needed.

The next actual call at page_cluster1056/node_overview91 requires
node.overview_list. Add only this action to the networking admin node projection
alongside its unchanged index/show; keep member projection unchanged. The real
action already exists in0060's global admin EN/CS descriptor union from
admin-cluster; no new API capture, alias or fabricated descriptor is required.
It is GET /v7.0/nodes/overview_list, input object namespace node/params{},
output object_list namespace nodes. Add one distinct owning route with query{},
parsed null plus empty raw body, exact admin1 Bearer and min=max1 from the sole
authored cluster visit. These checks occur before acceptance/count increments.
Do not broaden generic read helpers or borrow the index route.

Return nodes containing one resolved row for existing node13 with the source-
consumed overview fields, all checked against the actual action output:
id/domain_name; maintenance_lock plus its reason; last_report; vps_running;
uptime/loadavg5; cpu_iowait/cpu_idle; total_memory/used_memory;
arc_size/arc_hitpercent; version/kernel. Keep id/domain_name tied to the existing
node and use the existing stamp for last_report. Supply explicit typed finite
synthetic values, preserving eight running VPSes from the statistics, a
maintenance enum accepted by the owning icon helper and consistent nonnegative
memory/traffic-independent counters; reason may be an empty string. Integers,
Floats, Strings and Datetime must match the captured output; kernel is the
declared nullable String. Use ordinary resolved-resource metadata, without
spreading unrelated index/show fields or mutating the existing node/topology.
An empty node list would skip the required real renderer and is not acceptable.
Do not add unavailable node actions or promote the member role.

Focused controls prove the nested13-field reply and new overview's exact
admin/empty-query/empty-body/one-call contract, with wrong/absent identity,
method/path/query/body and excess second request rejected without state/count
changes. Exercise negatives before exhaustion/on fresh instances so max1 does
not mask a missing guard. Preserve existing UserTop/DNS/index/campaign controls
and all campaign mutations, role/state/order/minima/maxima/assertions.

Cheapest faithful checks: actual Response decoder distinguishes the old flat
reply from the corrected hash, followed by complete actual admin cluster page
through both domain reads and real table/sidebar, then its actual IP-release
link to the existing empty campaign list. Include ordinary bootstrap/shared
calls in the measured ledger rather than claiming the entire page makes only
two requests. Assert typed statistics, node row/links, real campaign navigation,
empty-list content, no new consumer warning/rejection or mutation. Do not skip
cluster landing by directly opening the campaign URL. Stop at any new unsupported
consumer boundary; later campaign actions were not reached in0062 and are not
certified by this bounded proof. Existing current descriptors suffice for the
candidate; normal final source/projection/preparation binding remains required
later, without a separate raw capture or unchanged locale/wholePHP replay.

Only networking-dns.cjs plus necessary exclusively sequenced
mock-session.test.cjs controls are proposed. This can share owner2's admin-save
package while remaining disjoint from owner1's misc source. No source writer,
check or runtime is released by design. Recovery preserves failed packets and
previous source, reverts only owned candidate changes, and never edits actual
product/metadata to make the fixture pass.

### Exact0062 auth pass and retained diagnostic limits

Owner0's existing source/native comparison establishes auth attempt0 passed;
the suite selects the unfiltered auth.spec.cjs, Chromium configuration has no
grep, and all24 declared tests lack skip/only. The context test408–436 covers
real member-edit/switch-form submission, member Logout value, VPS-nav visible
and cluster-nav absent, regain navigation targeting about, restored admin Logout
value/cluster navigation and logout helper to Log in. It has no explicit switch
notice/perex assertion or about URL/body assertion. Preserve the actual pass
and strict fixture completion without claiming those unasserted details,
warning-free behavior, initialized CSRF state or token security. Earlier partial
PHP proofs and missing-base/incomplete-label disclosures remain; no unchanged
auth replay or new assertion campaign is justified here.

Owner1/owner4's existing availability closure finds no retained host browser
trace, context, screenshot/video or ordinary returned-page pointer. The private
schema excludes actual query/body/headers. Misc and advisory private binding/
diagnostic are individually true, although global0062 diagnostic completeness
is false. Networking is also individually bound/diagnostic true; admin's
redacted/omitted classification stays with owner4. These facts do not recover
native serialized bytes or resolve advisory validity/POST/outcome. Preserve
safe0219 receipt2f3b3d88 and separate actual-client/source inferences from native
attribution. No extraction, recorrelation, browser probe or new artifact
framework is proposed.

### Current0216 disposition update: accepted boundaries and resolved evidence limits

Lead accepted the admin, misc, networking and auth-scope briefs above. Owner2
has0220 for the two owning scenarios and first shared-test window; owner1 has
0221 for misc, with shared succession only after owner2's direct final seal and
joined effects. These are lead releases, not authority supplied by this document.
Owner1 reports the misc source frozen at42406c6e and its exact reminder/console
consumer passing5 PHP invocations/10 accepted calls, one reminder write,
zero rejection/consumer warning; shared succession remains separately pending.

Lead accepted0215 reconciliation14bd9762 and resolved the0062 external-effects
fence at10:48:33UTC under resolutiona35e0062-4c32-44a9-a524-d0260d5708f1.
Source11058 exit1,157 calls/outputs, absence of other cells/children and retained
guest teardown are accounted for. The original runtime INCOMPLETE, native
failures and18m43s late report remain unchanged. Account1 is actual outcomes,
not source/input drift. All17 private bindings are true; only admin diagnostic
is false because its PUT path was privacy-redacted without a recoverable segment.
Other16 diagnostic records are complete within their deliberately limited schema.

Advisory's retained-evidence dependency is resolved as absent: no host trace,
context, screenshot/video or structured validity/POST/outcome record exists.
Actual query/body/headers are not in the retained schema. Nothing remains to
request from owner4 for that cause. The next required run's watcher must parse
each new atomic JSON record, branch on failure before its next wait, and keep
total observation cadence at most15s; filename listing is insufficient. Report
a separate terminal result only after joining effects. No new monitoring
framework or replay follows from this correction.

### Settled0217 VPS text, request and response boundaries

Owner0's safe diagnosis c20b797bce8145eb846117c0ff703b673fa0fc776a7f357b5aa32febe850dcfe
binds23 immediate source/descriptor identities and the current0062 native/input.
All diagnostic effects joined. **These corrections are independently sufficient
for lead allocation to retained owner0**, with migration topology handled below.
Scope is the five owning VPS scenario files and necessary controls in the
lead-sequenced existing mock-session.test.cjs. Do not edit the shared frame,
serializers, production code, generated descriptors or browser assertions for
these three groups. Existing minima/maxima, roles, CSRF/session handling,
mutation ordering/state and warning disclosures remain.

1. In vps-admin-core.cjs and vps-user-core.cjs, change only the two authored
   custom-create402 expected script strings from literal LF line endings to
   exact CRLF. Batch the identical source-supported, still unreached
   user-core reinstall.custom expectation for VPS403. Preserve the literal
   backslash-n inside each printf, all other text, and the final line ending.
   PHP copies POST content and the actual Client Text scalar preserves it;
   normal browser textarea submission supplies CRLF. Native body rejection
   supports this candidate but no retained native bytes prove the newline
   attribution. Do not normalize incoming text, accept either line-ending
   style, or alter saved-data/clean reinstall expectations.
2. In vps-user-ops.cjs, swap's expected vps object contains the existing
   target402 plus hostname:false and resources:false. These are the actual
   member descriptor's omitted-checkbox Boolean defaults from
   client_params_to_api. Use route-local equality predicates for these two
   fields if necessary to require actual JSON false; do not broaden or alter
   the shared fields helper. Preserve exact keys, clone prerequisite, one-call
   bound and node-swap effects. Both this response and admin-ops swap must
   return the captured empty object namespace, ok({vps:{}}), rather than
   ok({}). Empty parameters permit an empty typed object, not an absent
   namespace. The admin response defect is source-proven and unreached in0062.
3. In the lifecycle's local password response and user-ops console.password,
   nest the existing unchanged synthetic password in response.vps. The actual
   passwd output is a hash namespace vps with password String; lifecycle's
   native bold feedback existed but was empty. Preserve request type/simple,
   state/counts, original password assertion, console action-state receipt
   decoration and polling. No credential value is copied into design/evidence.
   Console's identical response defect is source-proven but natively unreached.

The focused existing controls exercise exact named CRLF positives and LF,
mixed/changed text, lost trailing newline or changed literal-backslash negatives;
exact swap false fields and missing/extra/true/wrong-type negatives; actual
typed namespace decoding and unchanged mutation effects. Rejections must leave
counts/state untouched and occur before route exhaustion. Preserve every
unrelated existing assertion; do not create a general protocol test framework.

Before another whole batch, the released owner uses the existing actual packaged
PHP/Client/session harness for each changed complete action and its native
redirect/returned DOM: both custom create402 variants; custom reinstall403;
member and admin swap; lifecycle password feedback. Reach prerequisites through
ordinary calls/forms on an isolated candidate ledger, with no count/state/session
priming or imported runtime state. Reuse unchanged first-create proof, not its
result as a substitute for a later failed action. For console.password, retain
the actual JavaScript response namespace/action-state contract and ordinary
console receipt chain; a PHP-only password decoder cannot prove its browser
callback. Its existing whole user-ops script is the later integration obligation.
Measure requests/mutations, normal feedback and state, zero rejected requests
and no new consumer warnings; stop at any new concrete boundary.

These are finite source-derived candidates, not a native-wire reconstruction or
proof of real VPS effects. Later affected whole browser scripts must still prove
textarea serialization, console behavior and complete serial journeys. Preserve
0060/0061 and the eight0062 passes within their actual scopes, including auth's
security limits. No new raw capture, broad locale/PHP/backend replay or product
warning repair is justified. Recovery retains original failures/receipts and
changes only the owned candidate; acceptance/history/preparation/runtime remain
lead-owned.

### Settled0216 advisory evidence package: one passive submit observation

**Sufficient diagnostic brief for lead allocation; no source correction is
supported and no execution is released here.** Retained evidence is absent,
not pending. The next observation belongs inside the normal whole
security-advisories script, at the existing first not-affected submission in
`edits node statuses and restores publishable defaults` (spec298). Preserve
every preceding serial test, real login/state/CSRF, setNodeStatus calls, ordinary
submitForm click and all following assertions. No isolated grep/retry campaign,
PHP-state import, form bypass, fixture change or alternate success assertion.
Owner1 is the retained technical owner; lead assigns source and run windows.

Scope any instrumentation to security-advisories.spec.cjs around this one
action and its original three immediate returned-content assertions. Reuse
Playwright page request/response events and DOM reads; do not change shared
submitForm, the fixture framework, wrapper, product JavaScript or capture schema.
Before the unchanged click, passively snapshot the owning form's controls:
willValidate, validity.valid/flags, required, disabled and type. Include both
authored node rows and bulk controls so another invalid row is visible. Name
only source-allowlisted controls (the two fixture node IDs and known field/
locale suffixes); count unknown controls without printing their names. No
control value, validationMessage, hidden input, token or text content is emitted.
Compute aggregate validity from those properties. Do not call checkValidity or
reportValidity, which dispatch events; do not modify required/disabled/value,
dispatch change/submit, force the click or call submit/requestSubmit.

Install bounded passive listeners immediately before the action: capture-phase
invalid names/validity flags and a submit-event occurrence boolean, plus the
first-party main-frame navigation POST to the exact authored nodes route/current
advisory. Match identity locally, emit only a match/count boolean and method.
Record actual response status when available, without reading request body,
headers, cookies, response body or redirect headers. Events are observation,
not an extra navigation wait; no additional timeout, sleep or network-idle gate
is introduced. Remove listeners after the original assertion boundary. A small
test-local listener/record is sufficient; no reusable telemetry subsystem.

Current0221 clarification: one fixed-name, test-local page.exposeBinding is a
compatible transport for those two DOM events, because navigation destroys the
old document's record. Install it once before the ordinary click, attach only
the owning form's passive listeners in the current document, and relay only a
submit boolean or an allowlisted control identifier with Boolean validity flags.
Unknown controls use a fixed unknown classification/count, never their raw names.
The Node callback checks the expected page/main frame and an active observation
flag, validates the exact payload shape/allowlist/types, deduplicates controls
and saturates counts at the authored inventory bound. It returns no recorded
data and performs no browser/form action. No general bridge or init script.

The DOM listener must not await delivery, prevent/default-change the event, add
a flush/wait or delay navigation. Handle only its own binding-delivery failure
without an unhandled rejection or raw error output. A delivered submit event is
recorded as observed; missing delivery after navigation remains unavailable,
not evidence that submit never fired. Keep the separately observed actual POST
fact independent. Binding setup failure/collision is likewise an unavailable
diagnostic, not grounds to overwrite a binding or replace the original test.
In finally, disable the Node callback's active flag, remove page listeners and
remove DOM listeners if the old document remains; navigation destroys the old
listeners otherwise. The inert binding ends with the existing test page lifetime.
This adds no page/session cleanup action, observer execution or warning allowance.

In a failure-preserving finally around that unchanged action/assertion block,
read the actual page outcome without a new navigation. Report only same-origin,
allowlisted page/action classification (nodes, show, other), current-advisory-ID
equality and no raw URL or arbitrary query parameters. Include form-still-present,
expected show-heading and expected note-in-show-content booleans, perex count,
and the owning known `Update failed` marker boolean; do not dump text/HTML.
Success here redirects to show without a new success-notification requirement
(page_security_advisory209–229). Note text in an input value or state text in a
select cannot satisfy the show-content fact. Record unavailable fields as such
if navigation/page closure prevents a read; never replace the original failure
with an observation error or swallow the original assertion.

Emit one bounded privacy-safe JSON marker through the existing test stdout/line
reporter, which the ordinary native log already retains. A missing attachment
or untransferred browser trace is not the evidence channel. Bound arrays to the
authored form-control inventory and counts to this one action; no stack, URL,
payload or browser-error string is printed. The implementation owner supplies
the exact allowlist/record shape and a source/syntax/privacy inspection before
lead's normal source/review/preparation gates; no separate browser check just
to validate the observer. The subsequent ordinary whole script supplies both
the original acceptance result and this diagnostic record.

Interpretation remains finite: invalid controls with no POST establish the
browser-validation boundary; an observed POST plus actual nodes/show outcome
separates submission from server return; a caught-error marker identifies that
return without inventing its cause. No POST without invalid-event evidence is
still unresolved. HTTP status is reported only if observed. Preserve prior
48-call PHP success and all native originals. This package resolves missing
evidence at the failed interface and does not hold independent source fixes.

### Settled0216 migration: private target and complete returned-page contract

**Sufficient finite extension for lead allocation to owner0; not yet released
by design.** Owner0 confirms no retained incompatibility with a dedicated target
and no prior allowance for the missing migration POST keys. Keep node2/id23,
location22/environment11, create406, clone, swap and replace unchanged. Changing
that shared destination's environment would also change their create/resource
consumers. Instead, only vps-admin-ops.cjs owns a resolved migration target:
environment21, location24 and node25, copied from the existing typed topology
with fresh IDs/path metadata, labels/domains and consistent embedded references.
Keep its hypervisor, flags and IPv6 behavior equal to the existing target.
No shared vpsFrame change, generic topology helper or new descriptor/action.

Expose its summary as fixtures.cluster.nodes.migration, including locationId24
and environmentId21. In vps-admin-ops.spec.cjs change only this migration test's
target selection to that named fixture and check it differs from the original
environment/location. Keep every preference/required-checkbox/overview/hidden
field/notification/returned-node/stopped assertion and helper unchanged. The
other tests continue to use node2(). This limited spec change selects the
topology that its existing cross-environment assertion actually requires.

All new response/read behavior is private to this scenario:

| Consumer | Exact additional contract |
| --- | --- |
| Migration Select node | On the existing admin node list with exactly node[type]=node, include node25 once with coherent resolved location24/environment21; preserve node13/node23 and adjust total_count. Other list requests/roles and existing route predicates/bounds remain unchanged. |
| Preferences and Overview | New GET /v7.0/nodes/25 with exactly _meta[includes]=location__environment, owning admin identity, null parsed/empty raw body, min=max2; return the resolved node25 with proper root/association path metadata. |
| Migration submit | Existing migrate402 route targets node25, retains every other preference/reason/CSRF-driven action and min=max1. Add exact Boolean false rsync and mounts_to_exports emitted by the actual product (see warning limit below); preserve no extra keys. Return ok({vps:{}}), update only row402's node association/id and stopped state. |
| Returned info: free IPv4 route choices | Two additional exact admin GET /v7.0/ip_addresses tuples: _meta[includes]=user; ip_address[version]=4, [assigned_to_interface]=false, [location]=24, [network_enabled]=true, [limit]=1; [role] is public_access or private_access respectively. Null parsed/empty raw body, unchanged empty ip_addresses output. |
| Returned info: resources | Additional exact admin GET /v7.0/users/2/cluster_resources with cluster_resource[environment]=21 and _meta[includes]=environment,cluster_resource; null parsed/empty raw body. Return the existing typed finite resource limits/usage, with environment21 and distinct local quota-row IDs/path metadata; preserve the real cluster_resource associations. |

These are source-derived serialized strings, not recovered native bytes. The
location24/resource21 reads occur on the first redirected info page and the
existing Node and Status detail reads: each new availability tuple and resource
read has min=max3 for the authored immediate-state fixture. The separate
transactions page does not consume them. Preserve all original guards and
counts, including the node-list bound; do not extend shared queryFields with
new locations/environments. The new returned-info routes are accepted only
after the actual migration mutation; node25's two show reads precede it in the
wizard. All require the owning admin identity and exact finite query keys/values
and body. No speculative location/environment show endpoint,
create-default quota or other topology consumer is added. A new actual consumer
outside this closure returns to design rather than receiving a wildcard route.

The immediate returned page requires this closure: functions46–82 builds
location-scoped public/private IPv4 choices through available_ip_types;
page_adminvps1702–1705 renders user2's environment-scoped resource form.
Host-address lookups remain keyed by existing netif3402; no new host tuple is
needed. Use actual captured output types and real Client parsing. Focused controls
prove typed identity/reference consistency, exact new guards and post-migration
ordering/counts, absence of the target from member responses, unchanged node2
and subsequent operation contracts. The original source-environment target
still lacks the transfer checkbox; the new target offers both required controls.

The complete acceptance path is real create402/session → Select node →
Preferences → Overview with unchanged choices → CSRF-confirmed migrate POST →
normal notification/redirect → complete info → original transaction/Node/Status
reads. Measure one mutation, node25/stopped state and exact new-read counts.
This establishes PHP/wire/UI fixture behavior only, not physical migration/data
preservation. The existing real API/node guarantees remain separately required.

**Known strict-PHP proof limit, assessed together before execution:** source is
byte-equal to the bound product. The initial Select node reads absent GET node
at vps.forms1133. Unchecked maintenance_window, cleanup_data and send_mail have
no hidden defaults (api_param_to_form_pure and XTemplate checkbox renderer);
Overview directly reads them at1307/1349/1394,1310/1352/1421 and1313/1355/1433.
Submit directly reads absent POST rsync/mounts_to_exports at page_adminvps637/638
(correcting the earlier message's639/640 pointer). The actual migrate descriptor
does not declare these two legacy inputs, but Client369/617 preserves extra
params, so normal E_ALL continues with false values. Do not fabricate metadata
or insert hidden fields to avoid these product warnings. These are source-
anticipated sites, not executed warning counts or native exception/status proof.

No new warning allowance is granted. Preserve the first actual strict stop and
report it as partial; do not serially restart fresh logins merely to encounter
each known site. Source/guard/real-decoder proof and warning-free reachable form
scope can precede normal whole-browser acceptance. A full normal-E_ALL PHP
observation would need an explicit lead decision covering only this named
wizard and exact warning sites, measured counts, original strict failure
retention and stop-on-any-additional-warning; it cannot be called strict/clean.
It is not a prerequisite campaign solely for observing warnings. The ordinary
whole admin-ops script, after normal gates, remains the necessary complete
browser proof. Product repair and PHP/security claims stay outside this package.

### Coupled reinstall decoder correction and current release boundary

Reading the actual0060 user/admin reinstall output for the already planned
custom-reinstall proof establishes the same object/vps/empty-parameters contract
as swap/migrate. The captured descriptor is authoritative. Both user-core
reinstall.clean (its real prerequisite) and reinstall.custom currently omit
that namespace; lifecycle's local reinstall has the same source-only defect.
**Include exactly these three response-only corrections in owner0's proposed
extension:** ok({vps:{}}), preserving every existing request/order/state/count,
template transition and assertion. They are coupled decoder obligations, not
new native failures. No general scan or all-action response rewrite is proposed.
Actual Client decoding and the complete released custom-reinstall chain must
consume the corrected responses; later whole lifecycle/user-core coverage
retains the remaining behavior. Lead must explicitly extend the source package.

Lead has already released0222's independent text/swap/password groups and0221's
single passive advisory observation source extension. Shared order remains
0220 owner2 →0221 owner1 →0222 owner0, via direct final seal/joined handoff.
Migration and the newly identified reinstall responses await lead release;
their contracts are now settled. No execution, source writer, warning-policy
change or automatic next task is authorized by architect. Compatibility is
confined to finite test fixtures/spec target selection; no product API/schema,
persisted data, deployment or rollback format changes. Preserve originals and
recover only owned candidate changes under the lead's existing windows.

## Current0223: three new strict PHP boundaries from0222

0216 is accepted/closed; lead released its migration and three reinstall-response
extensions without any new warning allowance. Architect capacity and retained
Astra/xhigh/design/workspace_write were freshly verified for0223. Only this
compact design disposition is writable. No replay, fresh login, check, source,
runtime or lifecycle action is performed or released here. Independent0222
migration/reinstall/typed-decoder/console/shared work continues with owner0.

The three retained result files bind actual0060 suite rybbi, product qi3, PHP
cc1v, input09c3507c and source9eaa09. Their SHA256 values are user-core
0d456766f7f9164611ee40de348dc5d25e4608f89d388545d2d27ce02621eaa8,
user-ops d708db377ce71476ab7901ee296a570254ffa76739da935f732a36ca3b96161e,
and admin-ops984e36beebeefc2a3ec00156f0c475159fd26e8b624091cb601861a9055bb560.
Owner0 confirms normal public/index.php, actual per-scenario metadata, native
CGI session/cookie continuity and controls taken from the rendered forms, without
injected descriptor validators/callbacks/session defaults. The retained form
serializer skips ordinary unchecked checkboxes. No driver defect explains the
three reported stops. Successful admin custom402 (8 PHP/70 calls) and lifecycle
password (9 PHP/93 calls), both complete302/notice/DOM with zero warnings and
rejections, remain valid within their exact scope.

### User custom402 returned info: omitted association descriptors

Create402 and native302 succeeded once. The returned info page accepted13 calls
and rejected none before ResourceInstance27 received false instead of an Action.
This is a finite fixture projection contradiction: user-core's private action
map retains ip_address index/assign/free but omits show. Host list returns an
already resolved ip_address association. ResourceInstance122 still constructs
that association using its captured show Action, and functions120 then reads
its prefix. Resolved data avoids an HTTP fetch; it does not eliminate the
descriptor dependency. The real0060 member descriptor already contains show.

**Sufficient correction for lead release to owner0:** only in
vps-user-core.cjs append ip_address.show to the owning member action map.
Include network.show in that same private member map: the existing resolved IP row
contains its network, and the authored attached-route return calls ip_label /
network role/ip_version through the same ResourceInstance constructor. This coupled
dependency is source-derived, not another observed native failure. The actual
member capture already contains network.show. Preserve existing actions and
role authority; keep the other role maps unchanged when deriving this private
member map. Do not edit the shared frame, generator, descriptor contents,
rows, query/body guards, counts or state. Do not add host_ip_address.show or any
new HTTP show route without an actual consumer. No raw capture is needed.

The cheapest faithful released proof is the actual Client decoding the existing
host-list response through host.ip_address.prefix and the existing IP/network
association through the real captured show descriptions, with no association
HTTP fetch. Existing focused projection controls must demonstrate these two
captured actions, unchanged other-role/scenario projections and no fabricated
metadata. A complete returned page still needs its owning actual consumer;
the normal whole user-core script remains the final action/notice/network-cycle
acceptance. A bounded corrected PHP return, if lead allocates one, must preserve
genuine session/fixture continuity and stop at any new boundary, not import or
prime retained state/counts. The failed return's retained notification is null:
it already consumed the queued notice. Re-rendering that state cannot prove the
first notice-bearing return, and no notification injection/reset is permitted.
Keep segmented evidence labelled partial; no extra fresh-login campaign is a
condition of this source/decoder disposition.

### Member swap form and admin swap submit: product warnings, partial proof

Member swap completed ordinary create/clone/returns, then stopped at
functions764 before the form finished, after3 accepted pre-form calls and no
rejection or swap mutation. vps_swap_form1726 supplies a label-callback map only
for vps, while the actual member descriptor also declares hostname/resources.
api_params_to_form indexes each name without checking whether the map contains
it. The first hostname warning is therefore caused by unchanged product code
with the genuine descriptor; no row/body/driver correction can fix this stop.
The same source also indexes resources. Unchecked hostname/resources are later
read directly in the preview's two comparisons and hidden-control expressions;
these are source-anticipated warning sites, not executed counts or a new
allowance. Preserve ordinary checkbox omission and all original form assertions.

Admin swap's create405/406/returns and preview passed. Final submit stopped at
functions793 via adminvps1100, after3 accepted calls, before its mutation.
client_params_to_api reads validators.include unconditionally for submitted
parameters. Actual admin Boolean descriptors have validators{} and the Resource
vps descriptor has no validators map; these are real capture contents. Thus the
first missing-include warning and the analogous remaining submitted fields
belong to unchanged product code under strict E_ALL. Never synthesize an include
validator, seed a callback, remove an input, alter the descriptor or suppress
warnings to make this fixture proof complete. Member submission would reach
the same validator boundary for its submitted vps parameter after its earlier
form/preview warnings; no serial warning-discovery run is needed.

For both swaps, retain the exact source-supported request/typed-response fixes
already released in0222. Owner0's actual typed Client controls now pass as
separate evidence; that does not convert the incomplete CGI journey into a
complete form/submit/return proof. No further fixture change is supported by
these warnings. Preserve both original strict stops, report complete-action
PHP evidence as partial, and use the existing normal whole user-ops/admin-ops
scripts for remaining browser submission/notice/return acceptance after normal
gates. No new E_ALL allowance, product repair, assertion relaxation or separate
fresh-login warning campaign is required or authorized. These scoped warnings
do not establish the cause or HTTP status of the earlier native browser failures.

0223's only proposed source extension is the two user-core association actions,
with lead release and owner0 execution. All other deliverables remain independent.
Compatibility/recovery are unchanged: finite test projection only, no product
API/persisted schema/permission/deployment change; preserve failed originals and
revert only an owned candidate under the existing source/shared sequence.

## Current0225: current-input browser acceptance in two disjoint batches

0223 is accepted/closed and architect capacity/retained Astra/xhigh/design/
workspace_write is confirmed. Owner1/0224 owns the frozen source, quick checks
and history. This is a sufficient authoring brief for retained owner4, subject
to lead allocation and final0224/canonical identity acceptance. Only design.md
is edited here; no launcher, source, check, build, guest or runtime is changed.

Use the sealed0211 TWO launcher5ac51a31 and remaining17 launchere2d7628d with
their0210 canonical contract1492b2d5 as predecessors. Author two immutable local
derivatives, not a configurable batch framework. First execute the nine corrected
or unresolved scripts; only after lead accepts that complete batch may the ten
others execute. Existing0060/0061/0062 passes retain their original scope, but
cannot supply results for this new final input. No shortened script, retry,
cross-input result import, assertion removal or synthetic combined parent.

### Exact coverage and selector boundary

Every name below denotes the complete `webui#<name>` native script. These fixed
sets are disjoint and their union is exactly the current nineteen mock IDs in
tests/ci-inventory.json and tests/suite/webui-mock.nix:

| Batch | Exact script names |
| --- | --- |
| AFFECTED9 | admin-cluster, misc-pages, networking-dns, security-advisories, vps-admin-core, vps-admin-ops, vps-lifecycle, vps-user-core, vps-user-ops |
| REMAINING10 | auth, jumpto, navigation-readonly, storage-backup-export, transactions, userns, users-admin, users-self-service, support-pages, incident-escalation |

The exact native filters are:

```text
tag=ci-case-webui..admin-cluster || tag=ci-case-webui..misc-pages || tag=ci-case-webui..networking-dns || tag=ci-case-webui..security-advisories || tag=ci-case-webui..vps-admin-core || tag=ci-case-webui..vps-admin-ops || tag=ci-case-webui..vps-lifecycle || tag=ci-case-webui..vps-user-core || tag=ci-case-webui..vps-user-ops

tag=ci-case-webui..auth || tag=ci-case-webui..jumpto || tag=ci-case-webui..navigation-readonly || tag=ci-case-webui..storage-backup-export || tag=ci-case-webui..transactions || tag=ci-case-webui..userns || tag=ci-case-webui..users-admin || tag=ci-case-webui..users-self-service || tag=ci-case-webui..support-pages || tag=ci-case-webui..incident-escalation
```

Feed the existing source selector the corresponding existing spec paths under
tests/playwright/webui/specs/: each name maps to `<name>.spec.cjs` except
networking-dns, which maps to both networking.spec.cjs and dns.spec.cjs.
Require exact equality between fixed expected IDs, current declared mock
inventory subset, selector required_ids and ordinary native listing. Also check
both sets' uniqueness, empty intersection and exact union with all current mock
IDs. Neither counts alone nor a broad webui tag proves selection. AFFECTED9
records exactly REMAINING10 as pending_browser_ids; REMAINING10 derives the
complement of the accepted nine and checks it against its fixed ten. Preserve
jobs1/testScriptJobs1, attempts1/attempt0, ordinary fresh-state/timeout behavior
and unchanged whole-script wrappers. Each batch produces its own one webui
parent and exactly9 or10 script records (10 or11 total atomic outcomes).

There is no source-established prerequisite requiring support-pages or incident-
escalation first. Each wrapper starts/checks the fixture service; each whole-file
mockJourney begins its own factory, verifies and resets it. Networking's two
specs retain their normal ordering/prerequisites inside one script. The canonical
preparation evaluates the full nineteen-script config independently of runtime
selection, so both batches can bind the same actual config/input. If actual
captured bytes differ, preserve them and fail reuse rather than asserting this
design proved future equality. Prior TWO→17 order was a verification priority,
not data preparation for other scripts.

### Minimal immutable launcher adaptation

Proposed derivative names are .gems/p5-affected-runtime-9-0225.sh and
.gems/p5-remaining-runtime-10-0225.sh. Their exclusive evidence templates are
.gems/p5-local-affected-9-0225-<final-head12>.XXXXXXXX and
.gems/p5-local-remaining-10-0225-<final-head12>.XXXXXXXX, with the exact accepted
head prefix baked into each seal. Lead/owner4 record actual absolute paths and
hashes; no future identity is guessed. Keep original0210/0211 bytes intact.

Use TWO's first-batch/no-predecessor interface for AFFECTED9: one argument
FINAL_REVIEWED_HEAD. It must use the existing remaining17 private-pair adapter,
not TWO's scenario==script restriction: networking-dns has two named journeys.
Use the remaining17 predecessor interface for REMAINING10, changing its second
required argument to ACCEPTED_AFFECTED9_PACKET_DIR. Storage's different scenario
name also requires the same adapter. Retain the existing source-bound producer
membership guarantee, one-or-more sequential (scenario,begin_id) pairs, globally
unique begin IDs per batch and exact native-script/log-interval/wrapper/file
binding. Do not invent a scenario catalog, fixed pair total or scenario order.

Change only selectors/spec inputs, fixed expected/pending/predecessor sets,
9/10 cardinalities, private script counts, unambiguous scope/prefix labels and
accepted predecessor references, plus the normal final source/canonical path/
hash rebinding. Rename private `prior_two`/`accepted_two` reference fields and
binding labels coherently to `prior_affected9`/`accepted_affected9`; their storage,
privacy exclusion and validation semantics do not change. No new public schema.

The second gate accepts only the lead-supplied completed AFFECTED9 packet: exact
nine attempt0 PASS results/current input, one passing parent agreeing with them,
native_complete true/errors empty, successful runner, complete current
preparation/reuse binding and complete private binding. Preserve diagnostic
completeness as a separate actual flag. Compare source/policy, all canonical
receipt hashes, suite/fixture/product/PHP/locale/dependency/output-manifest and
input identities exactly. Freeze both predecessor manifest hashes at preflight,
recheck them at final accounting and retain references only in the existing
owner-only private manifest. No discovery, alternate packet, old0061 acceptance
or copied predecessor script result is allowed. Lead acceptance, effect joins
and separate execution release remain prerequisites beyond a packet's claims.

Preserve all existing guard semantics: final reviewed clean source/tree/base,
actual final0224 guarded/prepared/repository-only inventories and current locks;
canonical helper/semantic receipts and generated inventories; current output
and actual evaluated config; retained suite/kernel/fixture/runner roots;
0700/0600 ownership, NOFOLLOW/same-file/size checks; native tee pipeline; separate
runner/log/account statuses; exclusive outer FD operation capture and original
exit/final guard/capture/finalizer status. No root release/cleanup follows.
Rebind counts/maps only from accepted final receipts, not historical32/29 path
counts or106 Node results. The actual advisory and migration spec paths belong
to that final inventory. No regeneration, helper change, separate preparation
campaign or unchanged PHP/locale replay is introduced by this sequence.

Missing/failed/mismatched predecessor or final identity refuses REMAINING10.
If AFFECTED9 fails or has incomplete binding/effects, finish/account that original
batch and hold the ten for lead disposition. Changing source between batches
invalidates the claim of nineteen once at one input; preserve both packets and
return the scope decision. Two local accepted packets can document disjoint
coverage, but neither a stitched parent nor hosted qualification: qualified:false
remains, and the separately required hosted full obligation is unchanged.

### Owner4 authoring evidence and exact monitoring handoff

After allocation, use existing cached syntax/pure launcher controls only for the
changed selection/cardinality/predecessor seams. Supply minimal diff and exact
derivative hashes; demonstrate nine/ten disjoint cover, correct pending IDs,
networking sequential pairs/storage alias, missing/extra/duplicate/attempt1
refusal, failed/wrong-input/wrong-ID predecessor refusal and predecessor-hash
change at finalization. Preserve existing source/root/private/public-output/
status controls by byte comparison or their existing bounded checks. No full
control campaign, Nix evaluation, guest or monitor-validation campaign. Final
source/canonical identity handoff is an explicit dependency; this brief neither
launches preparation nor waives ordinary review/acceptance gates.

At actual lead-released execution, resolve installed watcher policy freshly;
retain saved team settings. Observe only that original launched operation and
its announced current packet. Immediately enumerate and **parse every NEW atomic
completed event JSON**, including files ending .tmp.json after the producer's
rename. For script records validate kind=script, exact selected ID, uniqueness,
attempt0, input.attempt0/current input SHA and Boolean result.success; do not
infer success from presence/filename. The known parent record is separately
validated as kind=parent/id=webui/input.attempt=final and is not a script result.
Malformed, duplicate or wrong-input records are incomplete evidence, never
silently skipped. Retain the ordinary native input/accounting checks as authority.

On the FIRST valid script result.success=false, send the bounded failure
escalation **before the next source wait**. Keep the entire interval between
event reads at most15seconds including tool/parse/report overhead; shorten waits
to leave that budget, rather than waiting15seconds plus overhead. Continue
observing the same original batch after escalation; do not kill, retry, reset
or start the ten. No new monitor helper/schema/framework is needed: the existing
atomic event source already provides the necessary fields. Preserve0215's
18m43s late-report evidence and its filename-listing diagnosis.

After original source, all cells/tool sessions/children and other operation
effects are joined, report a distinct terminal result with actual runner/log/
account/finalizer exits and native_complete/preparation/private binding and
diagnostic flags. Never promote flags from process exit alone. Omit stillRunning
or use the empty string for joined terminal passed/failed; any remaining unknown
effect requires incomplete with exact known identities, not literal 'none'.
Await terminal-report delivery and finish its reporting cell. Source completion
does not replace this terminal obligation or authorize cleanup/lifecycle actions.

The first batch preserves advisory as diagnostic-only observation alongside
unchanged assertions and the recorded strict PHP partials. The ten include the
original24-test auth script, without extra notice/about-content or CSRF/security
claims. Owner4 delivers immutable minimal derivatives for lead acceptance; lead
separately releases AFFECTED9 and, only after accepting it, REMAINING10. There is
no automatic next task or execution.

## Current0231 — admin-ops language persistence and original failure

**Sufficient finite candidate; lead release required.** Architect0 retains
Astra/xhigh/design/workspace_write; current session and roster were confirmed.
Owner0 remains implementation/proof owner. This disposition changes only this
design record. Lead reports0064 source76933 terminal1/all effects joined, all
nine scripts failed, preparation/private binding and diagnostic complete, native
complete=false/errors3. No batch poll or runtime action was performed here.
Source is quiescent but remains unreleased; owner4/0232 owns the independent
completed-failure matrix. Its unrelated findings do not alter this contract.

Evidence is owner0's immutable .gems/p0-0230/diagnosis.json,
SHA2560538347e16a18cc4463974f9592915d5f196ad8bc386fa9a6a5509b3ce4c117f,
and immediate actual0063 suite/product sources. Use the lead-accepted d877d4de/
a05 source, suite8hw616bwqixnj3vscrlspjxhc9znw0di, productqi3 and evaluated input
071c9fc865b60cfb6239ce543dad282db140e5fc50917a123726bc7d30302495 bindings;
this is not a new preparation or whole-source equality claim. The actual
admin-ops event92fd094f is attempt0/false. Native interval1806–2182 establishes
three passed tests (change owner, migration, clone), failed swap test, and two
unrun tests (replace, delete). Migration's whole-browser pass retains that scope;
the older isolated PHP warning remains historical, not this native cause.

The surfaced timeout is spec239's finally English restoration, after the try
begins with the Czech switch at221 and assertions at223. Swap count is0 and
rejected requests0. First Czech exception, HTTP status and returned DOM remain
unavailable; no trace/context/screenshot was recovered. Do not attribute this
failure to a known strict PHP warning or claim a native500. Missing later minima
are consequences of the stopped script, not new optional routes.

### Source contradiction and exact correction boundary

Actual product Lang.change216 checks the real language CSRF token, changes the
locale/cookie, then storeSessionLanguage270 reloads the new-language authenticated
description before persistUserLanguage290. functions1453 resolves language.index
(captured alias list), then user.show(1).update persists its numeric language ID.
Resource.__call140 throws before transport if index is absent. Admin-ops inherits
language.show only and user.show/current/touch/available_ips without update; its
frame self routes cover users2/3 only. Actual captured admin EN and CS both have
language.index and user.show/update. These are source-proven omissions, compatible
with the native facts but not a recovered first native exception.

After lead release, the implementation boundary is
tests/playwright/webui/lib/mock/scenarios/vps-admin-ops.cjs, the owning
specs/vps-admin-ops.spec.cjs, and one necessary appended group in the existing
lib/mock-api.test.cjs under an explicitly assigned shared-file window. All paths
are under tests/playwright/webui. No shared frame/session/helper/generator/product
or raw descriptor change is needed. Add index to this definition's ADMIN language
actions and update to its ADMIN user actions, retaining all existing actions.
Copy the owning admin arrays before extending them: do not mutate f.actions or
the member map. Select the actual captured declarations in both locales; preserve
language.show for resolved associations and user.show for instance path arguments.

Add four explicit routes, each min=max1, with no generic user dispatcher:

| Order | Exact request | Prerequisite | Response/state |
| --- | --- | --- | --- |
| CS self-read | GET /v7.0/users/1; Accept-Language cs | Existing create-405 and create-406 | Existing admin row with English language |
| CS persistence | PUT /v7.0/users/1; Accept-Language cs; JSON {"user":{"language":2}} | CS self-read | Set only admin language to resolved Czech row |
| EN self-read | GET /v7.0/users/1; Accept-Language en | CS persistence | Same admin row with Czech language |
| EN persistence | PUT /v7.0/users/1; Accept-Language en; JSON {"user":{"language":1}} | EN self-read | Restore only admin language to resolved English row |

Every route requires the existing PHP admin1 Bearer identity and exact empty
query. GET requires parsed body=null and raw body empty, rejecting JSON null too.
PUT accepts exactly the namespaced numeric JSON body, application/json media
type, no extra field or form/string-ID alternative. Client367–409/499–530 and
Resource coercion927 establish these serializers; I18n.requestHeaders establishes
the new cs/en header before persistence. These are source-derived contracts,
not observed native payloads or counts. Use existing after prerequisites and
finite counters; failed guards must not change accepted counts or user/VPS state.

Both show and update return the normal ok envelope with response.user containing
the existing resolved f.userRows[1] and root response._meta.path_params=[1].
Its language is a resolved Resource row with id/code/label and its own path
arguments:1/en/English or2/cs/Česky. Preserve all other user fields and ordinary
wire handling. Update output is object namespace user, not an empty or flat
reply. Mutate the same private user row already supplied to session current/touch
so subsequent real requests and later logins see the restored preference. No
manual PHP session, cookie, CSRF, metadata, notification or counter injection.

Keep session.languages and session.description definitions and bounds unchanged.
The whole script contains six ordinary admin logins and exactly two language
changes; bootstrap may resolve language through the existing anonymous index
before authenticated reload. It calls current/touch, not user.show(1). Do not
replace the shared language fallback with a two-read private route or infer that
only two list requests occur. Within the affected transition, observe one list
and one authenticated metadata reload per change; actual whole-script totals
remain measured evidence. There is no new language.show HTTP route: embedded
language rows are resolved. Leave all original VPS routes, mutation order,
minima/maxima, fixtures and member projections unchanged.

### Preserve both failures and prove the affected interface

Use the existing storage-backup-export.spec.cjs454–466 convention locally around
the swap test's existing try/finally. Capture/rethrow the body error; still attempt
the same English restoration once. If restoration also fails, throw AggregateError
with [bodyError, restoreError] and cause=bodyError. A restoration-only error remains
the original error, and a body-only error remains the original body error. Leave
the Czech action/assertions, restoration action, subsequent swap submit and logout
in their current order. No catch-and-pass, fallback navigation, retry, extra wait,
shared helper or additional product assertion is justified. The source establishes
the masking risk; it does not establish that the original try actually threw.

Cheapest checks after release are the existing focused fixture group and one
affected actual-client/CGI continuation, using the accepted0063 product/client
and existing generated EN/CS captures with only the owning scenario projection:

- Fresh-instance controls cover the four exact requests/order and final restored
  admin row, wrong/missing/member identity, wrong method/path/locale, extra query,
  GET body including JSON null, malformed/missing/extra/string language input,
  reversed order and a second identical request. Exercise prerequisites through
  ordinary modeled dispatch, not fake counts. Verify rejected calls preserve
  state/counts and member metadata remains unchanged. The actual Client must
  decode both user replies and their language associations in both locales.
- Preserve the original body/restore failures. Inspect the local adaptation
  against the existing convention; any small local control checks its four
  success/body-only/restore-only/both outcomes without a browser campaign or
  new framework. Run scoped syntax/whitespace and the owning focused group;
  coherent aggregate quick checks remain with the ordinary final-source owner.
- Through the existing CGI driver, use normal login/session/cookie continuity,
  real creates405/406 and the genuine English swap form/preview prerequisites.
  Follow its actual CS link/token/prev_url, new CS description, list, self-read
  and PUT; follow the native redirect back to the same swap preview/options.
  Check Czech preview content and the actual EN link, then the same EN path back
  to the English preview with unchanged hidden options and restored preference.
  Measure four new calls (one each), two persistence writes, actual redirect/
  returned DOM, zero rejections and consumer warnings; assert no swap mutation
  during this language proof. Existing counts cover both returned previews:
  page_adminvps1066 reads405 once plus405/406 with node includes, and the same
  resolved topology/address/sidebar consumers already used by the English page.

One released bounded continuation is sufficient; do not replay change-owner,
migration, clone or other scripts for this diagnosis. Stop at the first new strict
boundary and report partial evidence; no warning allowance, repeated fresh-login
site discovery, metadata fabrication or product repair. Existing admin swap
submit/include and other historical strict PHP limits stay separate. If the
normal prerequisites cannot reach the language boundary strictly, do not bypass
them: retain the decoder/guard evidence and name the blocked complete-page proof.
The unchanged whole admin-ops browser script after normal gates remains necessary
for the Czech assertions, restoration, actual swap submission and later two tests;
this scoped proof does not claim whole-script/native acceptance or security.

Compatibility is confined to this synthetic admin-ops contract and test failure
reporting; no API/backend schema, persisted production data, deployment or rolling
upgrade changes. Recovery preserves original0064/0230 and all partial receipts;
no retries/reset/import into them. Owner0 supplies the final source/quick/consumer
receipt and exact limits, lead accepts/releases subsequent execution, and the
normal history/review/preparation owners rebind any future input. No current
output edits, source/check/probe/runtime action or automatic next package follows.

## Current0236 — remaining0064 bounded correction dispositions

Architect0 retained identity/capacity/Astra/xhigh/design/workspace_write confirmed;
0231 is accepted/closed. Design only, in this file. Lead retains implementation,
shared-file windows, checks and runtime release. Reviewed d877/treea05, actual0063
suite8hw616/productqi3 and input071c9fc8 remain the source association supplied by
the owners. Accepted0232 aggregate9f870b7c records28 passed tests,9 failed,25 unrun;
all nine whole scripts and parent failed. Original0064 is terminal/alljoined.
Keep its original outcomes, strict PHP partials and security limits. A source
contradiction below is not a recovered native exception/status/DOM. Only the
advisory's existing passive marker establishes its native validation boundary.
No new source, Git, check, probe, warning campaign, runtime or preparation action
is authorized by this design. Owners0233/0234/0235 retain their domain evidence;
there is no duplicate inventory or general action audit.

### A — owner2: created location identity and campaign paginator

**Sufficient independent fixture package for lead release.** Owner0233 receipt
.gems/p2-0233/diagnosis.json SHA650d80c88a71527ea794dab9b42dbaffdd1d8eab273175eb98bd8086a26e0f6d
and source-authored tuple artifact f4b3bad03c820a2952f7c45c8326b0c7907d2cdf8211f503a86acdacbf748f22
bind the current owning source. Implementer2 owns only
tests/playwright/webui/lib/mock/scenarios/{admin-cluster,networking-dns}.cjs
and the necessary existing focused-test append under a lead-assigned shared
window. No shared resourceRow/query helper, metadata, spec or product edit.

Admin-cluster's location.create constructs resourceRow(33, {...location,
...fields, environment}); inherited location.id12 overwrites the constructor's
id33 while row/envelope path metadata remains33. The actual edit-link/form source
uses row.id, explaining the retained rejected old-path PUT. Correct this one
constructor's identity precedence, e.g. explicit id33 after all spreads. Require
created row, list/show result, private state, row path and envelope path all33;
seed locations12/22 and their attributes remain unchanged. Preserve exact create
body, PUT /v7.0/locations/33 body/order/min=max1 and its create prerequisite.
Never add an old-seed PUT alias. Successful update queues the normal notice and
redirects before the footer; the secondary help-query rejection follows the
failed-update catch. No location_edit_save help allowance is supported.

Networking's first rejected filter read is native evidence; location filter and
first candidate preview are immediate source-derived closure in the same form.
At only the existing networks, locations and candidates routes admit these
complete ADMIN-only alternatives, in addition to their unchanged legacy shapes:

| GET path | Complete source-authored query |
| --- | --- |
| /v7.0/networks | network[limit]=500; network[from_id]=0 |
| /v7.0/locations | location[limit]=500; location[from_id]=0 |
| /v7.0/ip_release_campaigns/candidates | ip_release_campaign[access]=public_access; [versions]=4; [networks]=empty; [locations]=empty; [limit]=500; [from_id]=0 (all six keys in that namespace) |

All values are query strings, not arrays/numbers. New alternatives require the
owning admin Bearer, parsed null/raw-empty body and no extra keys, metadata or
user filter. Their exact spelling is sealed in the tuple artifact, derived from
ip_release_new302/313/329, all_rows229–242 and the real Client serializer; raw
native query bytes were not captured. Do not add500 to generic allowed-value
arrays or create cross-products/subset allowances. Preserve all old accepted
shapes, identity behavior, route minima/maxima/order, original typed namespaces,
three existing network rows, one location and five candidates, and all state/
mutation/action/role contracts. The new alternatives themselves admit no member
identity. Each rowset is smaller than source PAGE_SIZE500, so no additional
cursor/request simulator, row/default or count change is indicated.

After release, focused fresh-instance controls prove created identity consistency,
seed immutability and rejection of old-ID writes; validate the three new complete
query shapes, unchanged legacy positives and wrong role/key/namespace/cursor/body
or unsupported mixed/partial shapes before exhaustion. A subset already accepted
by a legacy predicate stays accepted; do not silently tighten unrelated behavior.
Rejected requests preserve accepted counters/state. Then use existing actual
PHP/session drivers for (a) ordinary create form/CSRF -> native redirect/notice ->
actual new-row edit link/form -> exact update -> returned readback, and (b) normal
cluster/campaign navigation -> full filter selects -> original default preview ->
candidate form, with no campaign mutation. Measure real requests and typed DOM,
zero new warnings/rejections, and stop at a new unsupported boundary. These two
affected consumers resolve the fixture risk; no full unchanged configuration,
DNS/UserTop/campaign-action or PHP/locale campaign is justified. Later whole
admin-cluster and networking-dns scripts retain their normal acceptance duties.

### B — owner0: state log, resolver state, member locale and console assertion

**Sufficient finite groups for lead disposition; independent of advisory.**
Lead has accepted this section, including the terminal-success console contract;
execution allocation follows owner0's current0237 proof/effect joins.
Owner0235 receipt .gems/p0-0235/diagnosis.json
SHAbeb305cf4b98548012efb2b274fab680d2094041a62bc83883647b6841234add
and direct retained-fact clarification support the following. Implementer0 owns
the three scenario files vps-admin-core.cjs, vps-lifecycle.cjs and
vps-user-core.cjs under tests/playwright/webui/lib/mock/scenarios, the owning
vps-user-core.spec.cjs, and the single function generateConsoleRootPassword in
lib/pages/console.cjs. Necessary finite regressions append to the existing shared
test only in the lead-assigned window, after current0237 joins/releases its scope.
No vpsFrame/queryFields/session helper change; the lifecycle edit is only inside
vpsLifecycle. These groups can be batched with accepted0231 under owner0 without
repeating0231's settled investigation or unchanged successful proof.

**State log:** only the existing vps.logs-402 route in vps-admin-core adds the
exact GET /v7.0/vpses/402/state_logs query {'_meta[includes]':'user'}, with owning
admin identity and null/raw-empty body for that alternative. Preserve original
accepted query shapes, min0/max300, empty state_logs/total_count0 response and all
other frame log routes. page_lifetimes42–44 and actual Client serialization emit
no limit/default for this call. The native GET/query rejection names this route;
its bytes/status/exception were not retained. Existing captured admin
vps.state_log.index and response namespace already suffice; no rows/action or
shared-query widening. Focused exact alternative/legacy positives and unsupported
key/id/body/role negatives precede one complete ordinary lifetimes page on actual
created402/session, with its original title assertion and zero mutations. Do not
rerun the entire successful admin form sequence just to obtain this page.

**Resolver:** lifecycle's resolver-manual clears both canonical dns_resolver and
its private dns_resolver_id on401. User-core's paired resolver.manual/managed
does the same on402, then restores the original resolved resolver33 association
and matching private ID. Reuse the resolver already returned by the owning frame
row factory; no generic factory extension or invented resource/descriptor. The
wire helper intentionally removes shadow IDs and PHP derives the ID from the
association. Leaving resolver33 attached while setting only its ID null explains
the native managed-radio result. User-core's same contradiction is immediate
source-only closure, not a second observed failure. Preserve exact request bodies,
roles, route order/counts, response envelopes and every other VPS field. Actual
show declares nullable Resource dns_resolver and update accepts that input;
do not invent an update output parameter. Prove ordinary dispatch, wire/show
decoding of null and restored33, then the actual manual notice/redirect/returned
radio; the member continuation also proves the existing managed restoration.
No assertion change, metadata alteration or product warning allowance.

**Member locale:** add actual captured language.index and user.update only to
user-core's MEMBER projection, retaining its existing show/association actions
and leaving ADMIN/shared/frame maps unchanged. Four ordinary user logins and two
language changes are authored. Preserve session.languages/description and the
existing member-2 GET /v7.0/users/2 read/cardinality; unlike0231, no new self-read
route is needed. Add exactly two min=max1 PUT /v7.0/users/2 routes: empty query,
existing member2 Bearer, application/json, exact numeric JSON user.language2
under Accept-Language cs, then user.language1 under en. First follows create-402;
second follows the CS write. Initial/current language state must match EN then
CS, and final state returns EN. Do not use after(member-2) with its min0 as a fake
read prerequisite, add a shadow GET or invent a read-counter framework. The real
Client/consumer measures the actual self-read before each update.

Return object namespace user, existing resolved userRows[2], root path_params[2]
and the correct resolved language Resource with its own path arguments; mutate
only that private user's preference. The instance update uses the genuine
self-read's path. Preserve normal metadata reload/session/cookie/CSRF/link and
prev_url redirect to detail402. Apply0231's local bodyError/restoreError pattern
to the existing Czech try/finally, preserving all original assertions/actions.
Native finally149 can mask the first Czech error; it does not prove which error
occurred. Focused guards cover numeric body/identity/locale/query/order/exhaustion,
unchanged state on rejection, projection isolation and real EN/CS decoding. One
released normal member continuation from authentic creation/detail prerequisites
through CS link/persistence/returned Czech detail and EN restoration suffices;
it may continue directly through the paired resolver actions without re-login.
Preserve any first strict stop and name the partial result. Do not import/reset
old session/notice/counters or launch a separate locale campaign.

**Console assertion choice for lead acceptance:** remove only the assertion that
must catch 'configuring password...' after clicking Generate password. Keep the
initial 'will be generated' assertion, ordinary click, original anchored terminal
eight-character pattern and timeout, password extraction without logging it,
transaction completion, actual console root-login and later operation assertions.
The source onReply/onDone pair and immediate completed receipt allow the final
value before the browser assertion samples the DOM; native already received that
terminal shape with no rejected request. The supported acceptance is completed
password generation and use, not a minimum visible dwell time. This is an explicit
test-contract correction, not proof that the old native root-login/later commands
ran. Do not add MutationObserver/bindings, artificial delays, extra polls/receipts,
fixture latency/count changes or product callbacks. Only user-ops calls this
function in the current suite. Retain the prior actual SDK callback/show/poll
proof within its separate scope; no new PHP/SDK campaign is needed. Scoped syntax,
diff/consumer inspection and the later unchanged whole user-ops flow validate the
small helper edit; password values stay private.

All groups preserve original failures and passing scopes. Existing focused
controls plus the bounded affected actual consumers above are the quick package;
coherent aggregate checks and later whole admin-core/lifecycle/user-core/user-ops
scripts remain under ordinary final-source/review/preparation gates. A new strict
stop is partial evidence, not a warning-policy or product-repair release.

### C — owner1: complete misc detail-to-console fixture closure

**Sufficient fixture package for lead release, independent of product group D.**
Owner0234 receipt .gems/p1-0234/diagnosis.json
SHAd23c2c11cfbc474d54e4efaa57b17c6f00090debc0a455ac7d6c10f624cdf554
and retained clarifications bind this scope. Edit only owning misc-pages.cjs and
the necessary existing focused tests in the assigned shared window. Preserve the
original spec/helper path: expectConsoleIframe first calls gotoVpsDetail101,
then follows the rendered Remote console link with real CSRF. Skipping that
detail page would change the authored consumer.

misc.vps gains exactly a third query shape:
{'_meta[includes]':'node__location__environment,user,os_template,user_namespace_map'}.
Keep its empty and legacy two-index console shapes, row, identity behavior,
min/max and body/path constraints. There is no incident_policy key on this
authored URL. The native rejection establishes this first boundary; all further
reads below are source-derived immediate closure, not separately observed native
failures. Do not release a query-only fix that would stop at the next missing
action on the same page.

Add these ten explicit admin1 GET reads, each min=max1, exact query, existing
Bearer and parsed-null/raw-empty body. They belong to the single authored detail
visit; preserve all existing routes/bounds rather than copying supportVpsReads'
optional/max100 allowance. Namespaces shown are actual response object lists:

| Path | Complete query | Namespace/rows |
| --- | --- | --- |
| /v7.0/host_ip_addresses | host_ip_address[vps]=101; [assigned]=true; _meta[includes]=ip_address__network | host_ip_addresses: existing53, typed as below |
| /v7.0/vpses/101/ssh_host_keys | empty | ssh_host_keys: empty |
| /v7.0/users/2/public_keys | empty | public_keys: empty |
| /v7.0/network_interfaces | network_interface[vps]=101 | network_interfaces: empty |
| /v7.0/network_interface_accountings | network_interface_accounting[vps]=101; [year]=current PHP year; [month]=current unpadded month | network_interface_accountings: empty |
| /v7.0/dns_resolvers | dns_resolver[vps]=101 | dns_resolvers: empty |
| /v7.0/datasets | dataset[role]=hypervisor; dataset[dataset]=41 | datasets: empty child list |
| /v7.0/vpses/101/mounts | empty | mounts: empty |
| /v7.0/users/2/cluster_resources | cluster_resource[environment]=11; _meta[includes]=environment,cluster_resource | cluster_resources: four resolved resource rows |
| /v7.0/vpses/101/features | empty | features: empty |

All query values are strings and each abbreviated bracket key retains its row's
namespace. Accounting uses the run's source-compatible current calendar tuple,
date('Y')/date('n'), not the old fixture stamp or a broad range; bind and measure
that value with the actual PHP consumer. No unrelated cursor/include/limit keys.
Keep the existing PTR host query separate, and keep the existing NAS primary
dataset route. Existing templates{} is read once by detail and once by console;
its current bounds remain. Existing userdata.list already accepts owner2-only
and must retain its authored mutations/order. No extra maintenance, namespace,
allocator, console command or new mutation route is justified.

Current0241 below supersedes this maintenance/namespace exclusion after the
first complete renderer attempt exposed the omitted unconditional tail. The
original C scope and stopped proof remain historical evidence.

The host response returns existing host53/IP52/network51/VPS101 consistently;
owner1 established no unassigned reason to omit it. Add host.addr from the same
existing ip.addr used by host.ip_addr. Complete the existing network51's typed
render role as public_access, preserving its existing IPv4/address/prefix and
all IDs/associations. This one explicit synthetic role is needed by
findBestPublicHostAddress1740, which reads ip_version and role; actual captured
network.show declares Integer/String with public_access/private_access values.
It is a finite authored public-network fixture choice, not a recovered backend
assignment or native payload. Keep resolved ip_address/network path metadata and
their already-projected show actions; never fetch new IDs, fabricate a descriptor
or import supportVpsReads' empty-host claim. Preserve original PTR fields/values.

Use the four established typed resource rows31–34 (cpu,memory,swap,diskspace),
existing environment11, nested resolved cluster_resource with name/label/min0/
max8192/stepsize1, and value8192/used0/free8192, with nested owner2 path arguments.
This is the actual support rendering shape, not a flat map. Add only ADMIN
captured declarations consumed above: vps.ssh_host_key.index, vps.mount.index,
vps.feature.index, user.public_key.index, user.cluster_resource.index,
cluster_resource.show, network_interface.index, network_interface_accounting.index,
dns_resolver.index, and vps.reinstall for form-parameter rendering only. Preserve
existing admin host/dataset/template/userdata actions and all member actions.
No reinstall mutation is permitted. Empty collections retain correct list
namespaces/total counts; resource association types must decode in the real Client.

After release, finite tests cover all three VPS-show shapes, each exact new tuple,
typed host/resource paths, wrong ID/role/query/body/second-call rejection, and
unchanged old PTR/NAS/template/userdata behavior. Rejections preserve state and
accepted counts. One complete actual0063-bound normal admin CGI session renders
VPS101 detail, follows its genuine console link/token and renders the whole
console iframe/sidebar controls. The original console zero-input API create
serializes JSON{} and its existing response namespace is correct. Do not replace
the link, seed CSRF/session or submit extra operations. Stop at a new strict gap;
later whole misc-pages remains browser acceptance. Previously passing reminder/
userdata evidence remains scoped, with no separate replay campaign.

### D — owner1: advisory active-row hover class (product scope decision)

**Concrete minimal product candidate; explicit lead allocation required.**
The retained passive marker proves enabled required empty since/until controls
blocked the original submission: two invalid events, no observed POST and no
returned show/notice. The source establishes that refresh1056 selects only
tr.security-advisory-node-row, active row1379 uses table_tr without a hover
override, and XTemplate693/template193 replace className with bg on hover. A
normal hovered-row state change can therefore leave stale requirements; a submit
listener runs too late for HTML5 validation. Exact native hover/class/selection
chronology remains unknown. This is a product interaction defect, not permission
to relax fixture dates, counts, notes, API validation or product warnings.

Choose the existing form convention, changing only active row1379 in
webui/forms/security_advisory.forms.php to pass the third table_tr argument
'security-advisory-node-row bg', while its ordinary class remains
'security-advisory-node-row'. Thus the marker survives hover and mouseout and
the existing table-style01 tr.bg highlight still applies. Do not change global
XTemplate/template/CSS or rewrite the JS selector. The static historical row1338
has no editable state/date controls and needs no change; embedded advisory HTML
rows have no replacing hover handlers. Bulk controls and all backend/state/
revision/CSRF behavior remain unchanged. No translation, label, route, layout or
semantic documentation ID changes are proposed.

In the existing owning advisory browser test, use normal hover on the actual
node13 editable row before its existing not_affected selection and empty-date
fills. Assert the structural marker survives hover, existing mitigated dates are
required before transition, and both required flags clear after that original
state change; mouseout retains the marker. Continue the same normal submit,
passive observer and three original returned-content assertions, then the existing
bulk restoration/later tests. Assert restored mitigated requirements in the
existing restoration step, without extra writes or a new test campaign. No
forced click, JS refresh/event dispatch, checkValidity/reportValidity, validation
bypass, timeout increase or extra observer mechanism. The passive marker stays
diagnostic-only, and its original failure receipt stays immutable.

Quick work after allocation is scoped PHP/JS syntax and actual rendered row
inspection within the existing affected consumer; do not add a source-string
test that merely mirrors the changed call. Full normal advisory browser execution
after review/preparation is necessary for hover/change/HTML5 validation and the
original successful submission chain. The old48-call PHP success cannot prove
those browser events. Preserve the whole script and stop/report new boundaries
without an isolated observer-validation or warning-discovery campaign.

Localization/KB routing was read for this product decision: repository
docs/agent-instructions/localization.md and workspace
docs/agent-instructions/knowledge-base.md. The workspace names
vpsfree-kb-contracts as canonical (the repository procedure retains its older
vpsadmin-kb-captures name). Apply that canonical WebUI-change workflow to the
eventual exact committed product revision: pin it, run the documentation contract
and review every reported Czech/English page and screenshot concept; do not infer
external no-impact from a green vpsAdmin test. Expected effect is conditional
validation only on an admin form with unchanged copy/highlight, so there is no
supported translation edit or blanket screenshot campaign now. Record the actual
impact result; regenerate/review only required affected captures. Lead must assign
any canonical-repository work separately within its ordinary file/resource gates.
No external edits, preparation, capture, deployment or KB writes occur in0236;
production publication retains exact staged-change approval requirements.

The product change has no API/schema/data migration or mixed-version protocol
dependency. Old/new pages submit the same fields; rollback restores the old hover
defect without altering saved records. This local fix changes no authorization,
CSRF or server validation guarantee. Fixture groups A–C remain independently
sufficient if lead defers D. Owners supply exact changes/quick/consumer receipts;
lead owns history/review/final preparation and whole-browser allocation. No new
framework, execution permission or automatic next package follows this record.

## Current0241 — misc detail tail: three finite reads

**Sufficient design extension for lead allocation to owner1/current0240.**
Architect0 edits only this design. Implementation remains with implementer1:
`tests/playwright/webui/lib/mock/scenarios/misc-pages.cjs` and the necessary
append in existing `tests/playwright/webui/lib/mock-session.test.cjs`, within
owner1's retained source/shared window. No shared helper, other scenario,
product, browser spec, captured metadata or projection mechanism changes.
Lead owns source/proof release; this record grants none.

The original0240 attempt used actual0063 suite
`/nix/store/8hw616bwqixnj3vscrlspjxhc9znw0di-webui-prepared-suite`, product
`/nix/store/qi3bzgr2m34q3kya7mcq5mdal4h06i3l-vpsadmin-webui`, and input
`071c9fc865b60cfb6239ce543dad282db140e5fc50917a123726bc7d30302495`
with its owned overlay. Retained `.gems/p1-0240/consumer-input-binding.json`
and `consumer-misc-results.json` bind that source and partial result. Two PHP
invocations accepted 19 calls (17 GET, two OPTIONS), with zero API rejections
and warnings. Login completed; detail accepted all ten C reads once and then
raised `Error: list() on false` at `page_adminvps.php:1905`, before transport.
The missing projected resource/action is a fixture contradiction, not a product
warning. Console was never reached and token count is zero. The wrapper's exit0
for a caught exception is not page success. Preserve that attempt and its exited
ledger unchanged. Native0064 exact query/status/first-exception limits remain;
this CGI observation does not recover them.

Earlier C accepted an inventory ending at features1759 and explicitly excluded
maintenance and namespace reads without checking the remaining unconditional
renderer. That was an incomplete design, not an implementation deviation or new
product behavior. This extension corrects that exclusion together: maintenance
at1905, owner-filtered maps at1967–1973, and selected-map entries at1987.

### Exact owning contracts and data

Append these three rows to C's existing ordered `infoReads`. All are GET,
admin1's existing exact synthetic Bearer, parsed-null **and raw-empty** body,
min=max1. Queries below are complete string-key/string-value maps; `{}` means
no query. No includes, count, limit, cursor, alternate role/ID or body variant
is admitted. Wrong requests must leave accepted counts and scenario state
unchanged. Preserve the existing ten rows, their order, bounds, guards and
typed values, plus every old reminder/userdata/PTR/NAS/template/console route.

| Route ID / predecessor | Exact path | Complete query | Response list namespace / count |
| --- | --- | --- | --- |
| info.maintenance / info.features | /v7.0/vpses/101/maintenance_windows | {} | maintenance_windows / 7 |
| info.namespace / info.maintenance | /v7.0/user_namespace_maps | {'user_namespace_map[user]':'2'} | user_namespace_maps / 1 |
| info.namespace-entries / info.namespace | /v7.0/user_namespace_maps/43/entries | {} | entries / 0 |

Use the ordinary `ok` envelope with exact `total_count` values. Maintenance
returns seven rows in weekday order0–6, each with Integer weekday/opens_at/
closes_at and Boolean is_open: `is_open:true, opens_at:0, closes_at:1440`.
Retain the existing support-row convention: each `_meta.resolved:true`, row
path arguments `[101,1011+weekday]`, collection path arguments `[101]`.
The captured output has no `id` field; do not invent one. These are explicit
finite synthetic windows, not observed backend availability. An empty list
cannot satisfy the consumer, which dereferences its first row and renders all
seven weekday controls. Reuse this row shape only, not supportVpsReads' optional
or max100 routes/action inventory.

The maps response contains the existing resolved
`vps.user_namespace_map` row43, with its existing String label and resolved
`user_namespace`44 association, String name and paths `[43]`/`[44]`.
This keeps selected43 and its namespace link coherent; do not replace the list
with an empty select, add a user field absent from the output, or invent mapping
identities. The user2 query supplies the ownership filter. Map43 entries are
explicitly `[]`, count0, with parent path arguments `[43]`. Existing support
has that same finite empty-entry contract and misc authors no entry rows;
owner1's retained clarification confirms no contrary evidence. This is a
synthetic fixture choice, not a native/backend mapping observation or allocator
guarantee. No UID/GID ranges or extra entry IDs are introduced.

Add only captured ADMIN `index` actions for `vps.maintenance_window`,
`user_namespace_map`, and `user_namespace_map.entry`. Copy the existing
admin map array when extending it; retain `user_namespace_map.show` and
`user_namespace.show`, and do not modify member/base/shared action maps.
Both actual0063 admin EN/CS captures already contain these declarations:
input object namespaces maintenance_window/user_namespace_map/entry, the
exact paths above, `list` aliases, and output object_list namespaces shown.
Absent/null optional pagination defaults emit no query; the map's Resource
user input emits the one owner key. No new capture, fabricated descriptor,
maintenance update/update_all action, namespace mutation or HTTP show route
is required. Preserve resolved associations so decoding does not create an
extra lazy fetch. Existing metadata supplies form-only vps.update fields
map_mode, object_state, expiration_date and change_reason.

### Immediate tail closure and faithful acceptance

The remainder of this same frozen detail renderer is bounded: map-mode form
uses existing vps.update parameters; the state form receives the current VPS
and reads update parameters without fetching it again. Its end and the console
footer call existing transaction_chain.index with exactly limit10, already
served by session.sidebar. Help and tip settings return without HTTP when
their resource is absent from this owning projection; retain that behavior
instead of adding footer allowances. The language switcher renders its loaded
language list. No additional domain read follows these three in the inspected
server path.

The normal console entry retains csrf_check and uses the existing legacy VPS101
show, zero-parameter console-token create (JSON `{}`), resolved node/location,
and empty-query templates list. The console renders its iframe, sidebar,
controls and callbacks; this proof submits no console command. Existing
templates is consumed once on detail and once on console; its bounds stay
unchanged. This establishes source-level immediate-page closure, not advance
proof of browser callbacks, backend security or later misc test steps.

After lead release, the cheapest checks are the existing focused fixture group
extended for these three ordered tuples and actual0063 Client decoding, then
one complete ordinary affected CGI journey. Exercise wrong role/path/query,
nonempty or JSON-null GET body, wrong order and second-call rejection with
fresh unexhausted negative controls; retain state/count assertions. Real Client
decoding must expose seven typed weekdays, existing selected map43/namespace44
and the empty entry list using the captured namespaces/associations. Preserve
existing focused assertions and unrelated passing evidence; no new suite or
catalog/metadata framework.

Use **one fresh independent ordinary admin login → complete VPS101 detail →
genuine rendered CSRF Remote console link → token{} → complete console** after
the source seal. Fresh login is the bounded setup choice because the original
driver and ledger exited with the ten single-use reads consumed; it is not a
claim that product behavior intrinsically requires a new login. Keep normal
CGI/session/cookie rotation, source-compatible current calendar query and real
CSRF. Do not reconstruct/import/reset the old ledger, seed notices/session/
counters, resume old state against a fresh fixture, or perform sequential
per-read trials. One continuous new journey naturally reconsumes the earlier
ten reads; their original passing evidence remains scoped and immutable.
Measure actual calls, order and outputs rather than guessing a new aggregate
total. Require complete detail controls (seven days, selected43, empty mapping
table and state form), the genuine console link, and full console DOM with
normal footer, zero warnings/rejections and only the existing token mutation.
Count normal OPTIONS separately from mutations. Stop and report the first
strict new gap without warning allowance or another fresh-login discovery loop.
Later complete normal whole misc-pages remains browser acceptance.

D is independent: retain its rendered row/form/CSRF proof, two PHP invocations,
11 accepted calls including two normal OPTIONS, and its offline-only method
assertion correction. No D rerun, product scope expansion or external KB action.
All original0064 outcomes, strict partials and auth/security limits persist.
This fixture-only extension changes no product API/schema/persisted state or
deployment ordering. Recovery is an owning-source revert with original failed
and new proof evidence kept distinct. No implementation/check/runtime action
was performed by0241; lead accepts and allocates the sufficient extension.

## Current0246 — bind the one changed product file in canonical acceptance

**Sufficient design for lead release to owner2/current0243 and
owner4/current0244.** Only this design is edited by architect0. Owner2 owns the
minimal immutable successor to `.gems/p2-0228/acceptance.sh`
(SHA078885976fac70881545951965265c14d4dc5929a56870119f4335ffe49d82e9)
and its existing authoring evidence; owner4 owns the two stopped browser
successors of0227. Their final seals still require DIRECT accepted0242 source
authority, and owner4 also requires DIRECT accepted0243. No runnable release,
source guard, preparation or runtime is authorized by this design.0242/0245's
expected-map correction, coherent checks and history remain independent.

The only new product path is `webui/forms/security_advisory.forms.php`, accepted
SHA392360b6a7f2270826d1d5edd7fa52321ba6fd3f7e8c3339bc58e445b509fe77.
Owner1's frozen0242 snapshot1b1a57f4 records that input separately from the raw
API capture; a final0242 source contract is not yet sealed. The reported guard
inventory is37 (33 prepared, four outer), preserving all old34 meanings. The
other new members, console.cjs and vps-user-core.spec.cjs, already fit the
existing prepared prefix. No count or result from the partial0242 Node run is
future acceptance evidence: retain actual three-suite Node measurement.

### Authority and exact canonical changes

Keep the canonical top-level schema and all complete literal dictionaries and
aliases unchanged. Preserve all1504 inherited protected entries and138 known
named refs, with any authoritative additions retained literally rather than
filtered, normalized or deduplicated. Do not invent a product-class field.
Final0242 supplies this ordinary record in `source_paths` and the existing
`outer_wrapper_sources` list:

```text
webui/forms/security_advisory.forms.php:
  sha256: 392360b6a7f2270826d1d5edd7fa52321ba6fd3f7e8c3339bc58e445b509fe77
  mode: 100644
  prepared_subtree: false
```

Use the accepted final contract hash and identities when available; the frozen
snapshot or an inferred future contract cannot substitute. Existing canonical
guard28–101 already checks every source against working bytes, index/tree,
mode/executable and its exact prepared-prefix classification, before work and
again through the EXIT finalizer. Retain those checks and complete protected
input/reference guards. `source_paths`, not a new source_sha256 field, is the
authority for this file.

In canonical prepared-output loop153–167, add exactly this literal to the
existing three-path repository-only set. Keep the tests/playwright/webui prefix
branch and its suite-relative byte equality unchanged. This product file stays
nonprepared; do not map it into suite/product-source, a test-only source copy,
an overlay, or a generic webui-prefix mapper. Any other outer path still fails
the existing unexpected-path assertion.

The actual-product block190–233 already verifies the fixture build output,
reads its requisites, requires exactly one packaged `-vpsadmin-webui` with
vendor/autoload.php and sets `cached=products[0]`. This is the actual selected
product, not the historical package named by prior proofs. Add the existing
`$receipt` as one argument to this same embedded Python block and read its
ordinary source contract there. Reuse its literal form record; require the
expected nonprepared classification/mode. No second product selector, environment
override, fallback path, helper, receipt family or schema is needed.

There is a concrete conflict in the existing historical full-info equality
loop228–231. Its immutable `.gems/p4-0108-phun6htx/equality.json` has42 declared
product_files (despite the old script comment saying38), including
`forms/security_advisory.forms.php` at historical
SHA8bbad4af2daf5c075faa9be11b7da46c62bab28437c7d7b5dc3aa80952b6fa8e.
An extra new-hash comparison alone would leave the old comparison failing.
The two earlier product-equality receipts and helper-equality receipt do not
contain this form; their loops remain unchanged.

Resolve this in the existing full-info loop, not by skipping the file:

- Preserve the historical receipt bytes and pinned integrity hash. Require its
  exact form entry to remain present with the historical8bbad4af hash.
- For exactly `forms/security_advisory.forms.php`, select the expected hash
  from final0242 `source_paths['webui/forms/security_advisory.forms.php']`.
  Require both `root/'webui'/name` and **that same actual `cached` product**
  `cached/name` to hash to it. Missing source or packaged file fails closed.
- For every other declared entry, retain the original String/type check and
  exact current-source == selected-product == historical-row hash assertion.
  No exclusion list, wildcard, generalized override map or silent missing-entry
  handling. The existing loop performs the new equality once; no duplicate
  checker is necessary.

This changes one live expected value while preserving evidence of why the old
one applied. It does not redefine the old receipt or claim it certified new
bytes. Prior0240 proved old productqi3 plus a local form overlay; raw-generation
equality and authoring projection/parser did not build the changed product.
They cannot discharge this future actual-package comparison.

Keep `product-path`, `runtime-inputs.json` and `current-output.json` unchanged
in shape and meaning. They already record this selected product, fixture,
suite/PHP/locale identities and the canonical source-contract hash. The existing
host_source_hashes comprehension includes every nonprepared source, so it
naturally records this fourth path; prepared_source_hashes stays prefix-based.
Reuse these bindings and the three roots/current-validity checks. Preserve all
13 helper bytes,18 strict consumers/16+2 receipts, generated payload guards,
locale behavior, FD capture and original/guard/finalizer status handling. No
postguard or root-retention redesign is justified.

### Browser impact and bounded authoring checks

Owner4's retained0227 clauses establish that **both** browser launchers contain
the exact-three preflight assertion
`host_sources.keys.sort == %w[tests/suite/webui-mock.nix tools/ci_inventory.rb tests/ci-selection-test.rb].sort`.
Their prepared/host SHA partition and history key comparisons otherwise consume
the full dictionaries dynamically. The fourth source would therefore be refused
even with a valid canonical result. Per lead's0246 disposition, add only
`webui/forms/security_advisory.forms.php` to each existing literal list. Preserve
exact-key equality and unknown-path rejection, all actual source hashes,
prepared subset comparisons, current-output/history/accepted-predecessor
bindings, and all9→10 selection/accounting/monitoring semantics. Rebind ordinary
canonical/source identities from accepted seals; do not add a second product
mapper or form-hash loop in the browser scripts. Canonical's selected-product
proof is inherited through their existing current canonical/output/fixture
identity checks.0244 remains stopped until lead releases this complete brief.

Normalized-body evidence must disclose semantic changes: canonical's exact
fourth-outer literal plus receipt argument/load and one-form historical equality
substitution; each browser script's exact fourth-outer literal. Do not call these
pure identity substitutions or unchanged bodies. In the existing authoring
diff/receipt, identify the exact unique old/new chunks. An inverse comparison
may reverse only those approved chunks and the already established literal
identity/path substitutions; the entire remaining body and helper bytes must
then equal the immutable predecessor. Do not mask an entire guard, strip arbitrary
assertions or normalize all hashes/paths. Keep the original artifacts unchanged.
Lead requires the exact sealed diffs for affected final review.

After release, extend only existing cached syntax/embedded-Python and
supplied-metadata controls for these seams; no actual source guard, helper,
Nix, preparation, Node/parser/projector, guest or browser execution belongs to
this authoring check. The finite controls needed are:

- Positive: complete authoritative dictionaries classify the form as the fourth
  outer path; both current source and the selected product have the accepted
  bytes; every unchanged historical equality still holds. Both browser lists
  accept exactly the four declared outer keys and retain the dynamic hashes.
- Missing/extra/path: omit the form source record, its source/product file or
  historical entry; substitute a different product-relative path; or add any
  fifth/unknown outer path. Each must fail. No broad webui-prefix admission.
- Hash: current source changed, selected product still carrying old8bbad4af,
  selected product otherwise different, or current contract digest inconsistent
  with supplied bytes must fail. Altering the old form entry or an unrelated
  historical equality also fails. Browser supplied current-output/source hash
  mismatch for this fourth key still fails through its existing comparisons.
- Classification: marking the product record prepared, moving it to the
  prepared list, or removing it from the exact outer key set fails. Keep existing
  mode/source-contract integrity controls; do not broaden them into a new schema
  validation project.

Use supplied fake bytes/metadata with the existing isolated controls, not
future output directories or real protected source/index. Existing complete
dictionary/alias preservation and original-status/finalizer controls retain
their evidence; repeat only controls affected by these exact edits. No new
monitor, watcher, runtime/provenance framework or validation campaign.

The next dependency is accepted final0242 authority, then lead-released0243/0244
authoring and exact seals/review; actual preparation/browser execution remains
separately allocated. Source/history need not wait on these immutable recipe
edits. This package changes no product semantics, API/schema/persisted data,
deployment or KB scope. Recovery retains original0228/0227 scripts and all
failed/partial receipts; new seals never retarget old evidence. Only design
reads and peer clarification occurred here; no guard/check/source/runtime or
future-output access was performed by0246.

## Current0249 — two owning list contracts and package-delete decoding

**Sufficient finite correction brief for lead allocation; no source release.**
Architect0's independent scope is the actual common PHP serialization rule and
this design. Owner2/current0248 owns both completed-script diagnoses and the
immediate domain continuation facts. The proposed implementation stays with
owner2 in `tests/playwright/webui/lib/mock/scenarios/admin-cluster.cjs`,
`tests/playwright/webui/lib/mock/scenarios/networking-dns.cjs` and the necessary
append in existing `tests/playwright/webui/lib/mock-session.test.cjs` under a
lead-assigned shared window. No product, shared query helper, spec, captured
metadata, action catalog, count or warning-policy change. Original0066 remains
under its existing watcher; frozen source/history and the lead's effects fence
remain prerequisites to any implementation or new check.

Current authority is HEADbe2d11b0/tree0cc94e46/base9b91, input
2333f531eaf7596b2e3ccd527f7b466ab64d0e35fbde66709d8adc7059addbf9.
Existing0065 `.gems/p2-0243-acceptance/runtime-inputs.json` binds suite
`/nix/store/bbh8d9lzjcxndjbhcvq8dlvqsm3hl6hb-webui-prepared-suite`, product
`/nix/store/lv96w0891kc25lgrjwdwfgjswfk2iy44-vpsadmin-webui`, and actual PHPcc1v.
All source references below are those immutable outputs, not moving worktree
files.125 Node passes and18 strict consumers retain their actual scope.
Owner0248 sealed its domain diagnosis at `.gems/p2-0248/diagnosis.json`,
SHA645fcf2deb02e9bac139a5ab9631fc404c299ff3e6289dd21a64cfebc124274c,
with bound source association and private authored tuples; its own reads joined.

### Observed boundary and common source rule

Owner2 verified the two completed native intervals only, without observing the
other active results. Networking event7a87fb8c/305bytes/attempt0/false is current
input; its first failure is spec413, exemption form expected1/received0 after
campaign creation/list/detail. Two campaign-addresses GET query rejections
leave that route count0. Admin's verified event
f1ff3044bc496c14483c128871524fa0fbccd0cb43df6bb5053367c147cf722f
(result-20261201-3573148-oubp0.tmp.json,302bytes/attempt0/false) first fails
spec516's notification after package creation, before item creation; one
package.items GET query rejection leaves count0. The17/48 unvisited minima are
downstream omissions, not independent diagnoses. Retain the original events,
private diagnostics and native failures unchanged. Private records omit raw
query/body/headers and returned DOM; no first HTTP status or PHP exception is
recovered. Exact tuples below are source-derived candidates, not captured
native query bytes.

The actual shared rule explains why the fixes must remain local:

- `Action::prepareCall` separates parent URL arguments from the supplied
  parameter array. Client::directCall369–400 extracts `meta` into the actual
  `_meta` namespace, coerces only supplied input parameters and places them
  under the captured action input namespace. It does not insert absent defaults.
- Client::sendRequest496–539 serializes those keys for GET without a body;
  Boolean values become true/false strings and explicit null becomes empty.
  `api_get_uint`1081 supplies only the default chosen by its caller. Missing,
  empty, zero and namespaced keys are not interchangeable fixture allowances.
- `Pagination\System` renders navigation and determines next-page eligibility
  from row count/limit; it does not fetch rows or add fields to the API call.
  `ip_release_all_rows`229–242 is different: it explicitly requests from_id0
  and limit500 unless its caller supplies another limit, advancing only after
  a full page. Its existing attempts caller's explicit100 remains unchanged.

Thus the common gap is incomplete fixture modeling of explicit list arguments,
not evidence of a shared paginator/client defect. No generic larger-limit
matcher or cross-product of optional fields is justified. The accepted0238
proof covered location create/edit and campaign filters/default preview through
the candidate form only (15 PHP/78 accepted calls combined). It did not cover
package CRUD or created-campaign detail/exemption returns; retain that success
without extending its claim or replaying it separately.

### Exact finite source correction

At only these existing GET routes, admit the complete new query **in addition
to the unchanged legacy predicate**. New alternatives require exactly the
existing admin1 Bearer, parsed-null and raw-empty body, exact existing path,
and no extra query key. Reuse the local exact-alternative pattern introduced
by0238; do not change a shared query function or newly constrain old shapes.

| Existing route | Path | Complete additional query | Existing response |
| --- | --- | --- | --- |
| package.items | /v7.0/cluster_resource_packages/72/items | {'_meta[includes]':'cluster_resource'} | items: current state.items |
| campaign-addresses | /v7.0/ip_release_campaigns/1501/addresses | {'address[limit]':'500','address[from_id]':'0'} | addresses: existing four rows |

Keep both routes' min1/max100 and all current ordering/state/identity behavior.
The new alternatives admit no member identity or JSON-null/nonempty GET body.
Preserve package.items' old empty query and campaign-addresses' existing
25/100/first-cursor legacy shapes, including subsets already admitted by the
old predicate. A negative test must not relabel an old accepted subset invalid.
Do not add500 to the generic page allowed-values list or change sibling routes.

For packages, actual `cluster.forms.php:939` calls
`$pkg->item->list(['meta'=>['includes'=>'cluster_resource']])` before rendering
the add-item form. It passes no item limit/cursor; therefore no item namespace
query key is emitted. This same caller renders the returns after package edit
and item create/edit/delete. Preserve package72, item73 and its resolved
cluster_resource71 association/label, Integer value and row path `[72,73]`.
Keep empty → item(value2) → item(value3) → empty state, list total_count, package
label/readbacks, existing item-show and package-list user-empty query. No new
typed field, fetch or projected action is needed.

For networking, `ip_release_show`634–643 explicitly asks the address list for
the default500/from_id0 before the exemption-table renderer487–558. The same
tuple covers the post-create/detail view and immediate blank-reason error and
first successful exemption returns. Keep all four existing address rows, their
types/parent path metadata, ownership/selection/protection/count state and
existing API failure/success responses. Four rows do not require a second
cursor page. No absent optional-row field correction is established: the real
ResourceInstance/Resource fallback returns false for those accesses; a missing
form after a rejected list does not prove a closed-campaign permission defect.
Attempts and all other pre-existing detail reads stay as authored.

The same package CRUD continuation has two **unreached source-only decoder
gaps** that should be corrected in this batch. Both actual0065 admin EN/CS
descriptors declare output object with zero output parameters, but still require
their namespace. Client350–358/ResourceInstance40/Response59 decodes even an
unused delete result. Change only successful response bodies:

| Existing mutation | Preserve exact request and prerequisite | Correct response payload inside ok |
| --- | --- | --- |
| package.item.delete | DELETE /v7.0/cluster_resource_packages/72/items/73; JSON{}; after package.item.edit | {item:{}} |
| package.delete | DELETE /v7.0/cluster_resource_packages/72; JSON{}; after package.item.delete | {cluster_resource_package:{}} |

The callbacks still clear the same state exactly once; their headers, min=max1,
request body, paths and order are unchanged. Retain normal envelope metadata;
do not fabricate deleted IDs/rows, return arrays, skip decoding or modify the
captured descriptors. All required list/delete actions are already projected.
These are not additional native failures and do not justify auditing unrelated
deletes or unvisited campaign/member/notices/release journeys.

### Cheapest faithful verification and stopping boundary

After lead releases the frozen-source/effects fence, owner2 first extends only
the existing focused groups with complete new tuples, legacy positives and
fresh unexhausted negative controls: wrong role/path/namespace/key/value,
unsupported cursor/limit, extra or mixed query, JSON-null/nonempty GET body.
Rejected requests preserve state and accepted counts. Keep old cardinalities;
do not test repeated lists as if max1 or replay100 calls to retest an unchanged
bound. Preserve all original assertions and shared prefix.

Use the actual0065 Client/Action/Response with the captured descriptors to
exercise serialization of these two exact authored calls and decoding of the
two delete results. Establish the missing-namespace rejection versus the typed
empty-object success without a warning allowance. This cheap existing-interface
check must precede the complete affected CGI proof; handwritten URL dispatch
alone does not demonstrate actual PHP serialization. No new general test suite,
query converter or helper framework.

Then perform **one fresh ordinary continuous session per affected journey**:

1. Admin package UI → real create form/CSRF → normal notice/redirect/edit view →
   package edit → item create(value2), edit(value3), delete → package delete →
   ordinary returns showing the expected rows and final absence. Use the genuine
   links/forms/confirmations and keep all existing package/item mutation guards.
2. Normal campaign navigation/form/default preview and authored selection → real
   create/CSRF → ordinary notice/list/details and four-row bulk form → original
   blank-reason submission/normal error → first valid exemption and returned
   table/counts. Preserve the expected API validation failure as such; require
   zero unexpected fixture rejections and warnings. Stop before later removal,
   notification, release or member flows.

These start from normal independent setup with native cookie/CSRF/redirect
continuity. Do not recover the active browser ledger, import old state, seed
sessions/counters/notices or run one fresh login per discovered read. Existing
scoped drivers may retain explicitly unvisited unrelated whole-scenario minima;
do not lower them or claim whole-scenario verification success. Measure actual
requests, typed DOM, status/Location, time and original process status. Stop at
the first new strict gap and return the precise boundary rather than repeat a
trial-and-error campaign. No product warning repair is authorized.

Expected cost is a subsecond-to-few-second existing focused batch and two
seconds-to-tens-of-seconds cached CGI chains, an estimate rather than measured
evidence.0238's focused groups took457ms and its two complete scoped chains used
15 PHP invocations; new call totals must be measured, not copied. There is no
Nix/build/guest or unchanged full PHP/locale campaign in this correction proof.
Later complete normal admin-cluster and networking-dns scripts retain browser
acceptance; current0065/0238 passes and original0066 outcomes retain only their
proven scopes. No OAuth/backend/security claim follows from the CGI bootstrap.

Compatibility is fixture-local: unchanged product/API/schema/persistent data,
no deployment or KB effect. Recovery keeps original failures/partial proofs and
new receipts separate and reverts only owned fixture/test edits if needed.
Owner2 supplies exact source/check receipts; lead owns acceptance, allocation,
history/review and any fresh-browser release after the original batch effects
join. No execution, source edit, active-result polling or automatic successor
was performed by0249.

## Current0254 — remaining five boundaries and scoped proof dispositions

**Sufficient independent briefs and one explicit unresolved budget.**
Architect0 retained identity/Astra/xhigh/design/workspace_write is confirmed.
Only this design changes. Domain extraction stays with the closed0252/0253
owners; their sealed diagnoses are `.gems/p0-0252/diagnosis.json`
SHAbf3ed5ef30b533786ed97609d64d709aeeb7710d9009c4ba8018a103e2611fd7
and `.gems/p1-0253/diagnosis.json`
SHA67aa42312380de9817c2f9b583464ffb4a413d3e15055687843b7d2eb963aac3.
Immediate source inspection uses actual0065 suitebbh8d9lz/productlv96w089/PHPcc1
and its bound console assets, on the same HEADbe2d11b0/tree0cc94e46/input2333f531
recorded in0249. No moving source/index/shared/union or new native extraction.
0066 is terminal failed and its effects joined per accepted0251; no new
monitoring work follows. Its22.787689812s escalation still exceeded15s.

Lead allocates each source/proof package only after owner capacity and this
sufficient boundary are accepted. Owner0's possible files are
`tests/playwright/webui/lib/mock/scenarios/vps-admin-ops.cjs`,
`tests/playwright/webui/lib/mock/scenarios/vps-user-core.cjs`,
`tests/playwright/webui/lib/pages/console.cjs`, and necessary existing focused
checks under the assigned mock-api.test.cjs window. Owner1's possible files are
`tests/playwright/webui/lib/mock/scenarios/misc-pages.cjs`,
`tests/playwright/webui/specs/security-advisories.spec.cjs` and necessary existing
mock-session.test.cjs checks after the lead assigns that shared window. No peer
release or automatic next package is implied. Unrelated uncertainty in usercore
does not invalidate the other four finite corrections.

### A — admin-ops: remove one unsupported required-read obligation

Native0252 reports five passed tests, including the full locale/swap and replace
flows. The last delete test has no reported body assertion or request failure;
verification fails only because vps.list is min1/max300/count0, with rejected0
and every other minimum satisfied. Its required minimum comes from shared
vpsFrame, not an authored collection-navigation/assertion requirement. Do not
invent a list request or expand test coverage to satisfy that default.

**Sufficient for explicit lead release:** only inside `vpsAdminOps`, override
that factory's single vps.list route minimum to0. Keep max300, method/path,
query/identity/body behavior, response/state/role exclusions and all other
properties unchanged. Keep shared vpsFrame and every other scenario's minimum
unchanged. Every create/migrate/clone/swap/replace/delete and actually consumed
read remains required under its original bounds/order. This is a reasoned
cardinality-contract correction, not a blanket missing-call waiver; adminops
still has not passed complete native verification.

Cheapest checks after release: existing focused factory/bound isolation checks
show exactly that one property changed, other factories retain min1, legacy
list access and identity/query negatives still work, and all mutation bounds
remain exact. Do not reconstruct a completed ledger or add phantom calls.
The next required whole normal admin-ops script must finish original bodies
and verification; no repeat unchanged migration/locale/clone CGI campaign.
Focused checks should cost seconds, not a new integration run.

### B — console observer: xterm soft wraps are not logical newlines

Actual generated-password success advanced into real root login. Native0252
records username input0 accepted once, password/command inputs1/2 absent, and
the known Password prompt split after character6 across visual rows. The helper
`consoleText` unconditionally joins every buffer row with newline, so its
unchanged contiguous password regex cannot match. Later feed1200 exhaustion and
communication error follow that wait; they do not justify a larger budget.
Raw terminal/passwords and first HTTP status/body are not retained.

The exact bound assets at
`/nix/store/dmjm0bi7q4y0sgkj9cdgc6l0l7791ya2-webui-mock-console-assets`
expose public `BufferLineApiView.isWrapped` and `translateToString` in the shipped
xterm source map. The flag means this row continues the preceding visual row.
**Sufficient local helper correction:** reconstruct logical text in consoleText
using that flag. Insert a newline before an existing row only when it is not a
wrapped continuation and a previous row exists; append wrapped segments without
a separator. Preserve internal spaces across continuation boundaries by using
untrimmed translation for a row followed by an isWrapped row, and retain right
trimming at the logical line's end. Keep blank hard lines, first-row behavior
and the existing treatment of missing buffer rows. No global whitespace removal
or joining hard line breaks to manufacture a prompt.

All callers use the same reconstructed string; `from` stays an ordinary string
offset captured from that representation and sliced in consoleTextMatches.
Do not reset it to zero, reinterpret it as a row number or search old text.
Preserve password/shell/42 regexes, generated-password initial/terminal checks,
credential/input order, callback/receipt5001 checks, console page/reset behavior,
all current feed/input/page bounds, waits/timeouts and later sidebar actions.
The repeated initial greeting is a known contributor but is outside this fix;
do not change it, add padding/delays or increase polling allowance.

After release, one bounded deterministic control using the **actual shipped
xterm and actual helper observation** must exercise a prompt wrapping after
character6, a genuine hard break at the same place that must not match, wrapped
spaces, blank hard lines, and a from-offset excluding an older prompt. Retain
standalone hard-line42 and shell matching. Use the existing focused/private
test mechanism with a small synthetic terminal; no server/guest/transcript
framework or copied replacement xterm. If the current focused environment
cannot load the real API, report that exact limit rather than claim a fake-row
unit proves terminal integration. Expected observation-control cost is seconds;
it must precede the ordinary root-login continuation in the next released
whole user-ops script. That script still must generate a password, submit root,
submit the generated password, execute the original arithmetic command and
complete later actions. No callback/PHP generation replay supplies that proof.

### C — misc: one missing admin environment list; native cause remains unknown

The first three misc tests passed, including detail/console. The fourth fails
at spec296 page.goto on the host-to-IP redirect, with two GET/route/no-candidate
rejections and only misc.hosts missing. The private pathnames, actual HTTP
status, returned DOM and first PHP exception are unavailable. Do not attribute
either redacted GET to the source candidate or claim complete native causality.

`page_redirect.php:19–23` resolves host53 to IP52 and redirects to route_edit.
`route_edit_form` first calls existing misc.ip, then its admin ownership selector
at503 requires environment.list before existing misc.hosts. The owning misc
projection has only environment.show. **Sufficient fixture extension:** add
only ADMIN environment.index alongside show, copying the admin array so member,
base and shared declarations stay unchanged. Add one exact GET
`/v7.0/environments`, query{}, parsed-null/raw-empty body, exact existing admin1
Bearer, min=max1, after misc.ip. Return ordinary `ok({environments:[base.environment]})`
with total_count1: existing resolved environment11, its Integer id, String
label/domain/description and existing path `[11]`; no new rows/values or lazy
fetch. Actual captured ADMIN output is object_list/environments and input is
environment. Preserve the existing misc.hosts tuple `host_ip_address[ip_address]=52`,
its broader legacy allowed shapes/bounds and typed host53/IP52/network51/VPS101
associations. Measure the sequence misc.ip→new environments→misc.hosts; do not
change the old route's global ordering or other scenarios.

A strict CGI limitation is already source-visible, so do not rediscover it by
repeated execution: the genuine redirect contains no `return`, while this same
route_edit_form directly reads `$_GET['return']` at439 and491, before the new
read. Under the preserved E_ALL-to-exception driver this can stop before the
selector. This is a source-predicted verification limit, not a recovered0066
exception or permission to seed return/query/session fields or repair product.

Cheapest proof after release is focused exact positive/role/query/body/order/
exhaustion/state controls and actual Client decoding plus the owning selector
conversion for existing11. These cost seconds and do not claim a full page.
Keep the complete ordinary fourth-test anonymous denial→admin payment redirect→
host redirect/full route-edit ownership form, host table/footer→unsupported
target denial/logout as the required normal-browser continuation, through the
original whole misc script. No shortcut route URL or replay of the three passing
reminder/userdata/detail/console tests as a separate campaign. Unknown redacted
requests remain an explicit residual until that actual continuation succeeds.

### D — advisory: exact seconds in four existing value comparisons

Native0253 establishes10 tests passed, including the actual hover/required-flag
regression, original not-affected assertions and mitigated restoration. The safe
marker records19 valid controls, submit observed, one POST/302 and show+note.
Later spec645 fails because the field contains precisely the authored minute
expectation plus ':00'; seven later tests remain unrun. Preserve the distinction
from0064's unknown hover chronology and from unobserved later submissions.

`security_advisory_datetime_form_value`248–251 selects `Y-m-d H:i:s` when seconds
is true; active node controls1341–1345 explicitly request it. Fixture minute
inputs are converted to ISO with zero seconds, with unchanged date/timezone
meaning. **Sufficient spec-only correction:** at645/646/651/652 compare the
entire control value to the corresponding existing `s.uiCreate` minute value
plus literal `:00`. Keep strict toHaveValue equality; no prefix match, truncation,
optional seconds, tolerance or changed fixture timestamps. Keep original input
fill, normal notes save/return, both before/after date comparisons, notes,
not-affected/mitigated/affected-VPS assertions, CSRF, timeout, observer and every
other statement. No product, translation, hover or fixture change.

The cheapest check is the actual packaged formatter on these two known typed
dates under the current locale/timezone contract, confirming both exact values
and unchanged date semantics; ordinary source/syntax inspection bounds the four
assertion edits. This is a seconds-scale focused check, not a new date suite or
browser observer campaign. The later normal whole advisory script with serial
prerequisites must execute the published-node note correction/return and remaining
state/display/teardown assertions. Do not manufacture published state for an
isolated replay or rerun the accepted hover proof separately. No fresh browser,
backend/security or KB completion is claimed by this test-only correction.

### E — user-core: precise count blocker; independent boot response correction

First three native tests passed, including the original member locale/resolver
flows. Fourth spec219/helpervps909 times out selecting distribution after detail403
navigation. Host-addresses accepted300/max300 and then rejected two GETs;
distribution, auto-update true/false and rescue.boot remain missing downstream.
This establishes exhaustion, not a query mismatch or justified successor limit.
The shared owning route serves assigned SSH hosts, assigned interface hosts,
and available public/private hosts across serial detail returns and explicit
goto/wait/poll visits. No accepted per-tuple/page ledger, rejected query, returned
DOM/status or first PHP exception is retained.

**Unresolved blocker:** no source-supported numerical maximum or required-call
budget has been established. Keep300 and all predicates/minima/state unchanged;
do not split/raise budgets, suppress rejection, extend timeouts or skip assertions
on this evidence. Before another costly user-core browser, owner0 needs a bounded
derivation of each finite owning page's host-read multiplicity and the authored
visit/poll bound, or separately lead-released minimal classified accepted-count
evidence sufficient to distinguish required reads from repeated visits. No new
telemetry schema/helper or whole-domain audit is authorized here. Return that
specific numeric/causal contract for design acceptance; unrelated A–D may proceed.

Current0259 below resolves this numeric design blocker from the accepted0257
static page/poll contract. The original300 exhaustion and native evidence limits
remain unchanged; the new bound still requires lead source/check release.

One independent source-only continuation gap is sufficient now:
`vps-user-core.cjs` rescue.boot POST `/v7.0/vpses/403/boot` with unchanged
`vps:{os_template:31}` currently returns flat ok{}. Actual user boot output is
object/vps with zero fields, so change only its successful payload to
`ok({vps:{}})`. Preserve headers, method/path/body/order/min/max/state and all
other callbacks; no new action or mode. Existing distribution/auto-update already
return typed vps. Use actual captured Client/Response old-flat failure versus
empty-vps success and existing request/state guards as the cheap check. It was
not reached natively and does not resolve or justify a max300 change. Full fourth
chain distribution→auto-update on/off→rescue and original returns/logout remains
blocked behind the count disposition and eventual normal whole user-core check.

### Existing0250/0255 proof limits and common release conditions

0250's accepted four fixture corrections and focused/EN-CS Client/decoder proof
remain separate from continuous admin proof. Its genuine New-package GET stops
at page_cluster403 absent POST label under strict CGI (3PHP/12accepted/0reject/
0mutations, driver1). No fixture correction, warning allowance, POST seeding,
product repair or repeated admin discovery run follows. Minimum remaining admin
proof is whole normal admin-cluster at corrected inputs through package/item
CRUD/returns and teardown.

The separately released0255 networking chain reached normal blank-reason error
and the returned four-row checked bulk form (11PHP/52accepted/0warnings/0fixture
rejections,4.668s), then its private driver wrongly looked for the error in
result.content. The ordinary perex contains Action failed/Enter a reason/required
and error_render is correctly true. This is a concrete private verification
defect, distinct from0250's strict warning. **Sufficient private-only correction
for lead release:** assert that exact normal perex error plus error_render and
the unchanged four rows/selection/state, keeping every other assertion. No
product/fixture change. With the original driver/ledger exited and no saved
state to resume, one fresh corrected complete0249 networking chain is justified
to reach the first valid exemption and return. Preserve the failed proof; no
per-read retries, reconstruction/import/priming or broader campaign. Owner2's
final seal and lead release remain prerequisites; architect allocates no work.

All source changes above are test/fixture-only and preserve product/API/schema,
persisted data, normal CSRF, strict warning policy and security limits. Existing
source passes remain scoped; corrected sources require their ordinary coherent
history/review/preparation and whole-browser gates, not imported prior results.
No deployment/recovery state or external KB scope changes; keep original events,
failed driver receipts and new evidence distinct, and revert only owning changes
if necessary. Lead owns all shared windows, acceptance, effect fences and next
execution.0254 performed only existing-source/diagnosis reads, coordination and
this design; no checks, probes, source edits, browser/runtime or automatic successor.

## Current0259 — finite user-core host-read allowance

**Sufficient for lead allocation: max7601 on the one owning route.**
Architect0's current session and retained Astra/xhigh/design/workspace_write are
confirmed. Only this design changes. Owner0 remains implementation owner after
lead allocates a source/shared window: `tests/playwright/webui/lib/mock/scenarios/vps-user-core.cjs`
and the necessary focused append in existing
`tests/playwright/webui/lib/mock-api.test.cjs`. Use accepted0257 final predecessor
receipt a341dda08e15520e6f0971866b8d05fba6e39c7a24b240555e4d782d77533eca,
including its already-corrected boot response and independent A/B changes;
do not reconstruct from the older0065 source or read a moving union.

The accepted static authority is owner0's immutable
`.gems/p0-0257/host-read-derivation.json`,
SHA14fec55caf1f87d67bf3cf0285b6fb581647b1ffd1cb536b32760a0366b6d59a.
It binds actual0065 suitebbh8d9lz/productlv96w089 and pinned Playwright1.59.1.
Architect uses that supplied table/timing contract without repeating its source
count derivation or extracting a native request ledger.

### Bound and purpose

| Existing serial test | Fixed info visits | Detail/status polls | First-success info visits |
| --- | --- | --- | --- |
| 1 | 2 | 2 | 4 |
| 2 | 0 | 3 | 3 |
| 3 | 51 | 3 | 54 |
| 4 | 17 | 7 | 24 |

Each complete one-netif, IPv4-only info page emits four host reads: SSH,
assigned-interface, free-public and free-private. The authored route form adds
one. The supplied full-path formula is `4 * (70 + sum(p_i, i=1..15)) + 1`.
Every poll's first callback is immediate; retries wait1000,2000, then5000ms
repeatedly within an explicit600000ms deadline. Earliest callback starts are
0,1000,3000,8000,…598000ms: at most122 per poll; the next603000ms is outside.
The deadline race can leave the last callback in flight, but that invocation is
already included and does not schedule another. Callback duration, successful
matching, generator failure and the900000ms test deadline minus250ms only
reduce this envelope. Transaction polls navigate other pages and add no host
reads. Whole-file retries are zero; no host-list pagination adds requests.

Choose **7601 = 4 * (70 + 15 * 122) + 1** as the explicit finite allowance.
This preserves each existing poll's permitted retry behavior without an arbitrary
margin or a new polling policy. It is conservative: the shared900s test deadline
prevents all15 polls from simultaneously reaching their independent maxima.
It is not a jointly tight maximum, expected execution volume, target duration
or evidence that7601 requests occurred. Modeling a tighter shared-deadline
allocation is unnecessary for this one-property correction and would couple
the fixture to more scheduling detail without improving the owning assertion.

341 is only the first-success floor and cannot accommodate legitimate retries.
The old300 is below that floor. Source-derived245 through test3,301 through
custom reinstall and305 at initial distribution detail are not reconstructed
0066 chronology or attribution of either rejected GET. Native per-tuple counts,
rejected query/status/DOM/first PHP exception remain unavailable. This source
contract is sufficient to choose the finite bound; no new native observation
is needed merely to select it.

### Smallest implementation and preservation contract

After constructing `vpsUserCore`'s own frame, set only its existing
`host-addresses` route max to7601. Use a literal local override with a short
comment citing the formula; no runtime budget computation, shared constant,
generic mapper, per-tuple route split or new catalog. Keep the route minimum,
all current exact accepted query alternatives and legacy behavior, path/method,
roles/Bearer/body handling, order, state and response unchanged. Keep every other
vpsFrame consumer's host maximum300 and the shared frame itself unchanged.
All original browser assertions, helper calls, polling intervals/timeouts and
test retries remain unchanged. No ledger/counter/session priming or count-based
success substitute.

Removing just the local max override/comment must recover the accepted0257
owning source exactly, including its typed rescue.boot response. The existing
shared-test predecessor is preserved completely; only the assigned focused
append may differ. Reject an unexpected source/input/ownership change rather
than silently extending this brief. This changes neither product behavior nor
API/schema/data, deployment/recovery state, security guarantees or KB scope.

### Focused checks and remaining acceptance

After lead release, the cheapest relevant checks use existing in-memory Scenario
dispatch and the exact normal request helper, without real HTTP/PHP/browser:

- Assert the owning route is max7601 and all other route properties/minima and
  other scenarios' max300 remain unchanged. Preserve existing request/state and
  response assertions; no new permission or query normalization is introduced.
- On one fresh owning instance, dispatch7601 ordinary accepted host reads using
  an existing valid authored tuple/identity, then require request7602 to fail
  for maximum exhaustion. Accepted count stays7601, rejection is explicit,
  and response/scenario state is otherwise unchanged. The loop exercises the
  real dispatcher; do not assign counters directly or import an old ledger.
  This also proves the minimum successful-path volume341 fits the cap, without
  pretending the repeated unit tuple is a full page/browser journey.
- Retain existing fresh negative tuple/identity/body controls and the old300
  bound in other scenarios. Do not replay all existing checks solely to recount
  them; one bounded focused group and ordinary changed-file checks suffice for
  this correction before the later coherent suite gate.

Expected cost is seconds for cached in-memory controls, an estimate to report
with the actual measured result; there are no600s waits or actual7601-page
renderings. No new actual-consumer run is necessary for this max-only change:
the actual Client/query/response interface is unchanged and the accepted static
page/poll model supplies the missing count contract. Reuse accepted0257 xterm
and Client/boot proof,0256 networking proof and other passing evidence only
within their established scopes. Do not repeat CGI, raw generation, parser,
preparation or browser merely to validate the arithmetic.

This resolves0254E's numeric design blocker. After all independently pending
proof seals are accepted, ordinary source/history/review/coherent preparation
gates and the next required **whole normal user-core script** must still pass
all four serial tests, original distribution/auto-update/rescue/return/logout
assertions and fixture verification on corrected current inputs. A unit
exhaustion check does not supply that native result or turn0066 into a pass.
Preserve all original failures and exact new evidence separately. Lead owns
acceptance and source/check/runtime allocation;0259 performed only retained
receipt/design reads and communication plus this design edit, with no automatic
successor or execution authority.

## Current0267 — advisory update association and delete response

**Sufficient single package for lead allocation to owner1 after the original
0068 runtime/effects fence is released.** Only this design changes now. Owning
implementation files are `tests/playwright/webui/lib/mock/scenarios/security-advisories.cjs`
and the necessary focused append in existing
`tests/playwright/webui/lib/mock-session.test.cjs`, with lead-owned predecessor
and exclusive shared window. No product/spec/helper/metadata/recipe/history or
runtime change is part of this design. Retained architect0 identity and
Astra/xhigh/design/workspace_write were confirmed; applicable unchanged full
procedures are reused.

Owner0266 sealed `.gems/p1-0266/diagnosis.json`,
SHAeb5405cafe22d4238643d946d0c1ac4aa48f182b8401e1b478cc4c4b83465d1e,
16012bytes/0400, with all own diagnosis effects joined. The exact diagnostic
basis is reviewed HEAD11f983f5/tree9f9cb15e, actual0067 input
4e147ba9d1b9d1b09a4db5965086b3b5450d84b34faef20ec45303a15b32f7f0,
suite `/nix/store/0xiywfvhwr0ghdqdj3dwpzqh2igpmxg4-webui-prepared-suite`
and productlv96w089/PHPcc1. No other active result or native interval was read
by architect0. The completed advisory event
aaa55c8070745577677ad756aa3e89b47401fe0b6efe81149ac460daf98e702c
is315bytes/currentinput/attempt0/false. Owner reports14PASS, first failure in
update CRUD after submit771 and heading773: summary assertion774 times out20s,
with No updates posted and summary/message absent; rejected0/missing17 and
three later tests not run. The update POST/status/raw body and first PHP
exception remain unknown. Earlier node-status POST302 proves only that earlier
action. Preserve original failures, unknowns and successful scopes unchanged.

### Two local corrections, unchanged request contracts

1. In `advisory.update.create` at139, retain every submitted field and the exact
   scalar request guard `security_advisory:205`. After `...fields`, override only
   the stored/returned `security_advisory` property with the already-resolved
   `rows[205]`. Keep update ID1001/path metadata, reporter/reporting association,
   timestamps, bilingual summary/message, mail Boolean, date semantics and state
   assignment unchanged. The local list at65 filters
   `row.security_advisory.id`; storing scalar205 makes this predicate false.
   Actual captured create/index/show/update outputs declare that association as
   Resource/security_advisory/value_id id. Preserve parent205's resolved metadata
   and path `[205]`; do not add a shadow ID, fetch, converter or fabricated row.
   Existing edit141 already updates only text fields and retains the association.
2. In `advisory.update.delete` at142, keep the same state clear and return
   `ok({security_advisory_update:{}})` instead of flat `ok({})`. Actual admin EN/CS
   delete output is object/security_advisory_update with zero parameters;
   Client350/Response59 still dereferences its namespace before the product's
   normal notice/redirect. This is an unreached source-only continuation gap,
   not an observed second native failure. Do not invent deleted-row fields.

Both belong to the same original create/list/show/edit/delete test and can be
one package. Retain all methods/paths, admin mutation Bearer, submitted-body
predicates, query alternatives, role projections, response envelopes, min/max,
after ordering and other scenario state. In particular mutations remain once,
edit follows create, delete follows edit, DELETE request remains JSON{}, and
list uses exactly its existing parent filter plus `_meta[includes]=reported_by`.
No list fallback, broader parent filter, counter change, warning allowance or
assertion/locator/observer repair. Inverse only these two response-construction
changes must recover the owning predecessor; preserve the complete shared-test
prefix and all original tests.

### Focused acceptance and remaining browser duty

After lead release, add one finite normal-dispatch continuation on a fresh
owning Scenario. Establish parent205 through its existing normal create request,
not state/ledger injection. Then dispatch update create, filtered list, show,
edit, list/show, delete and final list using existing exact authored fields.
Assert update1001 and resolved parent205 agree across stored state and all
responses; the proper list contains the original then edited summary/message,
another parent does not acquire it, and deletion removes it. Check path metadata,
original edit/delete prerequisites and once-only mutations. Retain fresh
wrong-role/parent/body/order negatives with unchanged accepted counts/state;
do not lower unrelated whole-script minima to claim a complete Scenario run.
The normal prerequisite is fixture-level setup, not proof of the published
browser state or real API authorization.

Use the cheapest existing actual0067 captured Client/descriptor proof for both
EN/CS profiles: decode the create/list/show/edit resolved parent as205 with no
extra lazy fetch, then decode DELETE's typed empty object. Include the old flat
delete response as a failing namespace control under the unchanged strict
handler. Preserve exact request serialization; no rawgen, projector, parser,
new preparation or broad PHP/locale consumer campaign. Expected cached focused
dispatch/Client cost is seconds, to be measured, with zero unexpected fixture
rejections/warnings. Do not reconstruct the old browser ledger or import its
state. Any new unsupported boundary returns to lead before expansion.

Later complete normal security-advisories browser execution at corrected current
inputs remains required: all serial prerequisites, original submit and heading,
summary/message visibility, edit/notice/readback, confirmed delete/notice/absence,
later tests and teardown. No extra isolated browser or unchanged earlier
node-status/hover replay is justified by this fixture correction. Product/API/
schema/persisted-data/security and existing KB obligations do not change.
Retain original0068 evidence; recovery is an owning fixture/test revert with
new proof kept distinct. Lead owns acceptance, source/shared allocation,
history/review and any future runtime release. All0267 reads/design and peer
clarification are joined; no source/check/runtime action or automatic successor.

## Current0270 — admin/network correction and separate misc diagnosis

**A is sufficient for independent lead allocation; B is a diagnostic brief only.**
Architect0 confirmed capacity after closed0267, bound session and unchanged
Astra/xhigh/design/workspace_write. Only this entry changes now. Lead owns source,
shared-test, history/review and execution windows. Reuse accepted0268 advisory
correction63614db0; do not reopen it or the five passing0068 scripts. The failed
batch does not qualify the remaining10. Owner0269's accepted safe receipt is
`.gems/p5-0269/triage.json`,
SHAbe0b8b74a6b6a8479cde557afea2e749f44cc805530df4173a711ac3fa286fca.
Diagnostic source is0067 suite
`/nix/store/0xiywfvhwr0ghdqdj3dwpzqh2igpmxg4-webui-prepared-suite`,
productlv96w089/PHPcc1, reviewed HEAD11f983f5/tree9f9cb15e/input4e147ba9.
No native logs, moving source/shared/index or other outcomes were re-extracted.

### A — one bounded source/check package

Lead selects one available implementer for
`tests/playwright/webui/lib/mock/scenarios/admin-cluster.cjs`,
`tests/playwright/webui/lib/mock/scenarios/networking-dns.cjs` and necessary
focused appends to existing `tests/playwright/webui/lib/mock-session.test.cjs`.
The shared predecessor supplied by lead is43ef8e687b7b32b7844c41dec3ef1d93216da95504bf1faea0fc9809c5f08091
(222105bytes); implementation must retain its complete prefix and accepted
advisory append, with an exclusive shared window. Misc is not a dependency.

1. **Both location-network creates:** change only expected `priority:1` to41
   for `.82.create` and `.83.create` at admin-cluster90. Preserve POST
   `/v7.0/location_networks`, `location_network` body namespace, network51/52,
   location22, primaryfalse/autopicktrue/userpicktrue and the existing submitted
   predicate's exact keys and numeric/Boolean coercion rules. Preserve typed
   response/state rows82/83, resolved network/location, min1/max1 and existing
   ordering. Existing edit priorities42/43 and base row81 priority1 stay intact.
   Spec helper178–186 fills41; both ordinary product create branches forward
   that field after normal CSRF. Native0068 observed one POST BODY rejection,
   notification failure583 and39missing after6PASS; actual body/status remain
   unknown. This is a source-consistent correction, not recovered native bytes.
2. **Coupled immediate edit reads82/83:** preserve the existing empty and
   `_meta[includes]=network,location` query behavior; add only complete singleton
   `{_meta[includes]:'location,network'}` to each owning GET
   `/v7.0/location_networks/{82|83}`. Bind the new alternative to admin Bearer1,
   parsed body null and raw-empty GET body; retain all legacy semantics and
   min1/max100/state/response. Actual form463 sends this literal on the edit
   link and the successful edit return; immutable queryFields compares literals,
   and Client directCall/sendRequest preserves their order. This is an immediate
   source-only continuation gap, not another native failure. Do not sort includes,
   widen the shared query helper, or change the form/spec.
3. **Both request-address lists:** after the actual-consumer check below confirms
   serialization, add only the complete string tuple
   `{'address[limit]':'500','address[from_id]':'0'}` to owning
   `request-addresses-1503` and `request-addresses-1502`, GET
   `/v7.0/ip_release_requests/{1503|1502}/addresses`. The new tuple requires
   respectively existing user3 Bearer3 or user2 Bearer2, parsed body null and
   raw-empty body, with no metadata or extra query keys. Use existing literal
   fixture Bearer values, not a new identity scheme. Preserve each legacy
   predicate, including its already-admitted partial/empty25/100 shapes, all
   min1/max100/ordering, `addresses` output, total_count and existing owner-filtered
   rows/path metadata `[requestId,addressId]` (one owner3 row, three owner2 rows).
   Keep shared `page`, campaigns/notices/candidates, DNS and every other route
   unchanged. Both requests are consecutive parts of the original same test;
   default500 follows forms/ip_release665, api_get_uint and PAGE_SIZE500. Native
   observed only request1503 GET QUERY rejection at464 after10PASS,10missing;
   actual tuple/status remain unknown. No500 subset, second cursor or generic
   pagination expansion is supported.

Preserve all original role projections, headers, body guards, methods/paths,
queries, state transitions, counts, errors and assertions except these explicit
owning alternatives/priority values. New guards must not change legacy acceptance.
No product/helper/spec/metadata/permission/warning/timeout repair, generic mapper
or count relaxation. Inverse these local edits must recover the owning predecessor;
no schema, API, persisted state, deployment or external KB change is involved.

**Cheapest checks, one related batch.** Before fixing the network tuple, use the
existing actual packaged PHP/Client control with captured0067 role metadata:
evaluate actual api_get_uint with absent limit/from_id and actual product constant,
then invoke the real request-address index for owner3/1503 and owner2/1502.
Capture only the finite expected request contract and typed response in the
private check. Require exactly the complete500/0 tuple, appropriate Bearer,
null/raw-empty body and no extra fetch; use both EN/CS captured profiles. In the
same short interface batch, pass the actual forms' numeric-string41/create flags
to location_network.create for both directions and the actual edit includes to
show82/83; require the declared request and typed resolved result. This checks
the serializer/descriptor boundary, not a rendered form or original native body.
Any contrary result returns to lead; do not widen predicates to fit it.

Add two focused normal-Scenario-dispatch groups in the existing shared test:
admin create/list/show/edit/readback for82 then83 with41→42/43 and preserved row81;
network read1503/1502 using normal campaign/create/exemption/notify prerequisites
for request state, with their disjoint rows and parent paths. No direct state or
ledger injection, callbacks invoked outside dispatch, lowered unrelated minima
or claimed whole-script pass. Use fresh negative cases for old createpriority1,
wrong keys/flags/network/location, edit-before-create/repeated mutations, wrong
new-shape role/Bearer/body/raw body, missing/extra query fields, wrong namespace,
limit501 and nonzero cursor. Retain legacy positives and unchanged-route rejection
of newly widened shapes; preserve counters/state on rejected requests. Check
relevant finite maxima, not a new budget. These cached focused/interface checks
should take seconds, not a guest campaign; measure actual time and stop at the
first unsupported boundary. Reuse unrelated passing evidence within its scope.

After coherent source/preparation/review, complete the ordinary whole admin-cluster
and networking-dns scripts at corrected current inputs, retaining serial setup,
normal sessions/CSRF, notices, both admin create/edit returns, secondary privacy,
email/login return, keep/assign/release continuation and strict teardown. These
remain required browser coverage; focused controls do not establish rendered UI,
backend authorization or real IP effects. Do not repeat the prior strict admin
CGI warning-discovery chain or substitute another partial CGI pass for that duty.
Recovery is an owning fixture/test revert; retain original0068 failures separately.

### B — misc request-identity diagnostic boundary

The remaining uncertainty is the identity of the two unmatched GETs.
Native3PASS/1FAIL has only teardown AggregateError, no browser
assertion failure and missing0. First verify reports2 ROUTE rejections/no candidates;
the second Error's missing/rejected/details fields are absent. Existing private
capture has2redacted pathnames,0omissions and completefalse. No endpoint/query/status/
DOM/exception can be inferred, including favicon or the older absent-return CGI
stop. Preserve that original failure; no misc source correction is sufficient yet.

**Sufficient next diagnostic for lead allocation, preferably to retained owner4.**
Bounded immutable inspection establishes the existing interface:
`lib/mock-api.cjs` result/state retains parsed pathnames in rejectionDetails;
authenticated GET `/__fixture/state` is read-only and `MockController.state()`
returns it. `mock-controller.cjs` captureVerification formats those same records
against captured descriptor paths, records a per-begin pathname fingerprint,
and marks redaction incomplete. `verify()` preserves failed verification before
reset; `mock-journey.cjs` owns one Scenario across the complete file. Thus final
teardown attribution does not locate the GETs in the final test. No particular
redaction rule, sensitive segment or endpoint is established for either request.

After explicit lead release, run **one ordinary whole misc-pages file only** on
the bound immutable suite/product/fixture. Use a disposable private entrypoint
which imports the original spec unchanged and registers one read-only afterAll
hook before the original journey's verify/reset hook, through the existing
MockController.state interface. Bind hook ordering before launch; own/dispose
the control request context normally without changing the original context. Keep the
original four test bodies, hooks, fresh browser contexts, login/logout, CSRF,
all assertions, timeouts and normal verify/reset. No source/fixture/launcher
body change, filtered final-test run, changed minima or preceding ledger import.
The private entrypoint is diagnostic, not replacement qualification. Owner must
bind the original spec and installed Playwright to the same actual suite and
retain the original fixture failures/status; an auxiliary read failure must be
reported separately without swallowing the browser or teardown error.

One state read before normal verification/reset supplies the two rejection
identities; their individual originating test/step remains unproven. Consume it only in memory;
never dump state, failures strings, raw URLs, query/body/headers or cookies. For
the two unmatched GETs, compare the parsed pathname in memory against the finite
source/descriptor templates and per-template synthetic ID bindings specified by
Current0273 below. Report an unambiguous matched template/ID as an observed call;
its originating caller and cause need not already be proved. Do not recover old
guest data, invert old fingerprints, guess an endpoint from redaction or widen the
canonical diagnostic allowlist. Retain only the whole-file binding, rejection ordinal,
method/stage/category, safely classified identity and existing-style per-begin
fingerprint in ignored/untracked0700/0600 private evidence. Static descriptor
resource names are not secret values, including auth/credential/password words.
Opaque dynamic components, credential values and unmatched paths remain
undisclosed; report identity unresolved instead of adding a generic mapper.

Stop after this one file with both identities safely classified, or a precise
unresolved observation limit. Source causality remains a separate diagnosis. Extra or
missing rejections are a changed outcome, not grounds for another automatic run.
Preserve completefalse/redactedPathnames and the original strict failure when
applicable; supplemental classification does not retroactively complete0068 or
make an unexpected request acceptable. Return any proposed route correction to
lead with exact consumer/role/query/body/state/count evidence before source work.

This is the smallest faithful new observation: all four tests share the ledger,
and browser/PHP/background traffic cannot be localized from the transferred
receipt. A final-test-only or strict CGI replay would lose that scope and may stop
at the already-known unrelated absent-return warning. Expected cost is one cached
fixture/guest startup plus one four-test misc script (minutes, to be measured),
one bounded read and no nine-script campaign, new preparation, monitoring
framework or per-read retry loop. Existing runtime ownership/cleanup and visible
failure contracts remain lead-owned. No further source auditing is justified
before these identities are known.

All0270 work is design/read/clarification only. This entry supplies independent
A release and B's bounded diagnostic; it authorizes neither implementation nor
runtime. Original0068 advisory17/admin39/network10 missing obligations remain
separate; misc missing0 is unchanged. No application/shared edits, check, probe,
Git/Nix/history/preparation or lifecycle action was performed. All own reads,
design edits and routine clarification effects are joined; architect0 releases
this design window with the final technical report. Lead retains allocation and
acceptance; no automatic successor is requested.

### Current0273 — finite disclosure rule for B

**Sufficient amendment for lead allocation to owner4; no execution grant.**
Architect0 confirmed capacity, bound session and unchanged Astra/xhigh/design/
workspace_write; applicable guidance is reused. Owner0272 limit
00b0703731dc279f54a99b0938c15927332a83542faed7137dcbcf5bf7c339a6 and sealed
v1 run247b6867/inputbd78c5eb/receipt6b3db8b1 remain WITHHELD/UNRUN. No0069
runtime exists. This corrects the circular disclosure condition in B: a permitted
observed pathname proves that call was observed, without requiring its missing
caller or cause to have been proved first. Prebinding a template proves no call.

Owner4's retained immediate user-edit inspection establishes these exact captured
user/admin GET-index templates and **per-template** bindings:

| Static descriptor template | Permitted dynamic `user_id` |
| --- | --- |
| `/v7.0/users/{user_id}/mail_role_recipients` | exactly2 or3 |
| `/v7.0/users/{user_id}/totp_devices` | exactly2 or3 |
| `/v7.0/users/{user_id}/webauthn_credentials` | exactly2 or3 |

These are six explicit path identities from the existing user2/managed-user3
fixture and immediate helpers. Mail/TOTP2/3 are already bound in v1; add only
WebAuthn2/3 and preserve other already-bound safe relevant identities. No global
descriptor/ID cross-product, new IDs, show-item paths or credential/device values.
Require exact whole parsed-path equality to the finite identities; do not decode
opaque components or generalize matching. Static schema words such as
`webauthn_credentials` are public resource names, not credential values. Replace
the private classifier's blanket word ban with this exact-table eligibility;
arbitrary auth/credential/password-named paths remain ineligible unless explicitly
bound. Unknown IDs, added segments and opaque values stay undisclosed/unresolved.
Disclose only the matching safe template/known ID and existing fingerprint fields;
never state/URL/query/body/header/cookie contents. Do not invert old fingerprints.

Eligibility must not consult fixture route registration or require native caller
attribution. It therefore covers the missing-route class when an observed GET
matches one of these descriptors even though dispatch found no candidate. Before
any later run, amend only the relevant pure controls: all six explicit positives,
including WebAuthn2/3 with synthetic `route`/no-candidate evidence and no caller
proof; negatives for an unknown/opaque user ID, an extra device/credential-item
segment, and an unbound static resource name. Require no disclosure of the rejected
value. These are synthetic classifier controls, not evidence that any0068 call
used these paths or that fixture/backend authorization accepts them. Preserve
existing failure, body/secret-redaction and finite-output controls without a new
test framework or unrelated replay.

Owner4 updates successors of the existing private `identity.cjs` and relevant
`controls.cjs`, with only necessary synchronization in `diagnostic.json`'s exact
Ruby allowed_identities table/derived SHA and `run.sh` fixed bindings; refresh
existing `authoring.json`, `checks.json` and `misc-wrapper.diff` evidence. Keep
sealed `.gems/p5-0272` v1 artifacts immutable; no new manifest/schema or extra
package family. `misc-observer.spec.cjs` and `playwright.config.cjs` need no semantic
change, only successor path rebinding if needed. Preserve original19-key JSON,
original-misc.rb, real hook ordering, one whole immutable misc file, ONE pre-verify
read, four original tests, normal teardown and strict failure. The derived input
remains diagnostic-only; canonical redactor/fixture/product/source are unchanged.

Actual unmatched identities and originating steps remain unknown until observation;
an unmatched opaque path returns the existing precise limit. No repeated source
search, native extraction, check/Node/PHP/Git/Nix/runtime action was performed by
architect0. Only this B amendment changes; A0271 stays accepted. All own reads,
design and direct clarification effects are joined; design window released with
the final report. Lead accepts authoring scope and separately releases runtime.

## Current0278 — observe three exact public paths outside the v4 grammar

**Sufficient narrow private correction for lead allocation to owner4.** Capacity,
bound session and retained gpt-6-astra/xhigh/design/workspace_write were confirmed;
unchanged applicable guidance is reused. Only this design changes now. Original
v4 seals and completed0071 remain immutable. Its safe observationb4d77f24, read
at `.gems/p5-0272/v4/run.VpKGDPS5/observation.json`, contains two GET/dispatch/route
rows with identical per-begin fingerprint and `outside-source-literal-shape`.
Status87797c57 remains original1/aux0/unresolved/final1/diagnostic-only/qualifiedfalse;
normal capture is false and all known0071 effects are joined. No pathname, caller,
origin, step or cause was recovered or inferred. Native batch158.4s is the useful
cost reference; watcher148000 is summed waits, not elapsed-wall evidence.

The v4 classifier973ac8e6 tests string/512-byte/versioned-lowercase-path shape
before exact equality. All33 existing literals pass that grammar, so reversing
those two operations alone cannot identify either current row. Do not repeat a
33-caller audit or run a structural-only observer. The bounded immediate source
inspection establishes three additional safe, exact diagnostic identities:

| Literal matched without normalization | Disclosed identity | Definition evidence, not caller attribution |
| --- | --- | --- |
| `/` | template `/`, no IDs | Immutable misc spec277/287/296/306 uses root WebUI navigations; fixture dispatch records URL.pathname and excludes query. |
| `/v7.0/` | template `/v7.0/`, no IDs | Immutable `lib/mock/session.cjs` session.description declares this literal for OPTIONS. A GET is not thereby declared. |
| `/console/101` | template `/console/{synthetic_id}`, IDs `[101]` | Original misc console step uses support VPS101; `lib/pages/console.cjs` expectConsoleIframe asserts `/console/${vpsId}`. |

Lead accepted this exact set in current0278 clarification. These public literals
cover actual shapes rejected by v4: root, trailing separator and unversioned
console path. Matching establishes only an observed parsed pathname on this
fixture; it does not identify an originating host/caller or establish acceptable
traffic. The unsupported UI redirect uses root plus query and its direct product
branch renders the invalid-redirect perex without a target API call; anonymous
payset also avoids the target show. Neither negative assertion explains or
authorizes the two rejected GETs. Valid redirect branches use declared payment701
and host53 reads. Favicon/logo already have GET routes; do not add them, normalize
paths, enumerate more candidates or treat a guessed path as the cause.

**Private implementation boundary.** Preserve all33 prior literal identities and
add exactly these three to a successor of existing `identity.cjs`. Retain the
string/512-byte safety bounds; compare exact whole parsed-path equality before
any version/punctuation grammar. A safe table match must survive regardless of
that grammar. No decoding, trimming, slash folding, prefix matching, descriptor-ID
cross-product or generic mapper. Unmatched values remain undisclosed. Use one
fixed unresolved enum `identity-outside-declared-safe-observation` for
the residual limit; it means identity unavailable within this finite contract,
not that the value is intrinsically secret or that a route should be accepted.
Existing top-level unresolved/finite-source-boundary and changed-count semantics
stay intact; preserve cap2, expected2, row ordinals and per-begin fingerprints.

Synchronize only `diagnostic.json`'s embedded Ruby allowed_identities and fixed
unresolved enum, relevant `controls.cjs`, `run.sh` source/input hash bindings and
existing authoring/checks/diff receipts. No new schema, manifest or framework.
The six row keys and normal count/detail/fingerprint join remain exact. Preserve
0277's actual-count1 rows and changed-outcome status through the complete join.
Observer hook/config need no semantic change; successor path binding may change.
Keep the short runtime state path, conventional executor cleanup, original four
tests/prerequisites, ONE pre-verify read, normal verify/reset and original failure
propagation. Canonical redaction, source/shared/product/fixture and0271 output
are untouched; diagnostic-only qualification remains false even if identities
become available. Opaque values, raw state/URLs/query/body/header/cookies and old
fingerprint inversion remain outside disclosure authority.

**Only necessary controls.** Through the actual derived Ruby join, require each
of the three exact new identities to survive a synthetic two-row GET/dispatch/
route/no-candidate report with matching normal verification fingerprints; these
fixtures must exercise the formerly rejected shapes. Require an actual-count1
new identity to survive with expected2/changed-outcome unchanged. Near misses
(`//`, `/v7.0`, `/console/101/`), unknown/opaque console IDs and an added segment
must remain undisclosed/unresolved, without retaining the negative input value.
Retain the existing count/fingerprint mismatch and over-cap refusal behavior;
no unrelated replay. Pure changed controls should cost seconds. These synthetic
results prove the observer and join can retain the changed identities, not any
0071 occurrence or fixture/backend acceptance.

After authoring acceptance, lead may release ONE fresh ordinary whole misc file
with this diagnostic successor, expected about three minutes from0071's158.4s
batch. The output is either safely identified exact paths or the terminal precise
limit: identity unavailable outside the declared safe observation. Keep observed
count changes explicit and preserve original/auxiliary/final statuses, strict
fixture rejection and normal-capture result separately. No automatic retry,
structural follow-up, whitelist expansion or source repair follows an unresolved
result. Any later owning correction requires actual consumer/request evidence
and a separate lead disposition. This bounded run has new identifying capability;
another unchanged v4 run does not. No runtime is granted by this brief.

All own0278 immutable reads, safe-observation inspection, direct clarification and
design effects are joined; design window/capacity released with the final report.
No source/shared edit, check, Node/PHP/CGI/Git/Nix/browser/guest/runtime/old-state
access or lifecycle action was performed. Lead retains acceptance and allocation.

## Current0280 — close the misc console HTTP document contract

**Sufficient single source/check package for lead allocation.** Architect0 has
capacity after closed0278; bound session and retained Astra/xhigh/design/
workspace_write were confirmed. Only this design changes now. Accepted0072
observationaf991fa0 establishes two GET/dispatch/route pathnames exactly
`/console/101`, with matching count/detail/fingerprint join. Original1/aux0/
complete/final1 and qualifiedfalse remain; normal capture is false. It establishes
neither query/body/header/origin/caller nor historical0068/0070/0071 identities.
All known0072 effects are joined. No cleaned native path or old state was sought.

### Owner, files and direct interface

Lead assigns one implementer an exclusive shared window for:

- `tests/playwright/webui/lib/mock/scenarios/misc-pages.cjs`;
- necessary focused append to `tests/playwright/webui/lib/mock-session.test.cjs`,
  preserving the complete accepted8a27df34/230897-byte predecessor;
- the `mock-console-render` case list in `tests/ci-selection.yml` and its existing
  rendered-consumer expectations in `tests/ci-selection-test.rb`.

No shared console-helper implementation change is needed. Its actual direct
consumers are vps-user-core402 and vps-user-ops405; misc101 becomes the third.
Add only `webui#misc-pages` to that existing CI mapping/expectation, retaining
both old mock consumers and real console-router backend selection. No inventory,
policy-version, protocol or product change; ordinary policy digest changes follow
the existing coherent-source workflow. Accepted0268/0271 changes stay untouched.

Actual productlv96 `pages/page_console.php` obtains an admin-owned token, builds
`remote_console_server + '/console/' + id + '?session=...'` with RFC3986 query
encoding, renders the iframe and assigns its contentWindow to the same URL.
Misc supplies VPS101 and `http://console.vpsadmin.test`, but currently only the
API token route. The existing mock `consoleRoutes` serves the actual router ERB
document, nine actual assets and finite form-encoded polling responses. Reuse
that interface, rather than a successful placeholder document. Its renderer
`render_console.rb` substitutes VPS/session handoff markers and deterministically
sets cache-busters to0; no console product configuration seam is necessary.

### Exact local correction and immediate continuation

Use `consoleRoutes({vpsId:101})` locally. Change only misc's synthetic token value
from `fixture-console-token` to the helper's existing convention
`fixture-console-101`; keep the token response envelope, captured metadata,
POST `/v7.0/vpses/101/console_token`, JSON{}, admin Bearer1, min1/max1 and all
other API guards unchanged. This authored synthetic-value alignment avoids a new
helper parameter or changes to its existing consumers; it is not recovered0072
query data. Append the public console routes **after** misc's API non-GET Bearer
assignment, so the browser feed does not inherit API Authorization requirements.

Locally retain only the returned page, nine asset routes and passive feed; omit
the three unused transcript-input routes. Keep helper response functions and
real rendered bytes. Apply these finite owning guards without editing the helper:

| Route | Request contract | Order/count and response |
| --- | --- | --- |
| GET `/console/101` | exactly `session=fixture-console-101`, parsed null/raw-empty body; Host `console.vpsadmin.test` | after `console.token`; min1/max2; actual rendered HTML, HTTP200/text-html |
| Nine exact asset GETs | Host as above, parsed null/raw-empty body; exact query below | after `console.101.page`; min0/max2 each; actual asset bytes and existing CSS/JavaScript content types |
| POST `/console/feed/101` | empty query; Host as above; form Content-Type `application/x-www-form-urlencoded; charset=utf-8` and Cache-Control `no-cache`; exactly width,height,keys,session, with existing digit-string dimensions, empty keys and exact console session | after page; min0/max1200; existing JSON sessiontrue/base64 authored login greeting |

Assets are exactly xterm.css, simple-keyboard.css, keyboard.css, xterm.js,
addon-fit.js, console.js, simple-keyboard.js, keyboard.js and haveapi-client.js.
The two simple-keyboard files use empty query; the other seven use exactly
`{'0':''}` from the existing deterministic renderer. No other asset, query key,
duplicate session, route suffix, VPS or console input is admitted. Require no
API Authorization or HaveAPI token header on these public browser requests;
do not bind unstable browser headers or cookies. Their synthetic session and
ordering connect them to the normal admin token issuance; this is fixture scope,
not real console authorization. The current nginx proxy preserves the console
Host, a source-derived guard to verify in the cheap HTTP check and final browser.

One document is required by the existing iframe journey. At most two are allowed
by its source-defined src/navigation pair; browser coalescing can yield one, so
observed0072 count2 is not a required constant. Assets are optional asynchronous
loads, at most once per document navigation; the test does not await terminal
output. Passive feed therefore has no new required minimum. Its finite1200 cap
reuses the established helper allowance (50ms polling, roughly60s at that rate),
not a claim of observed feed chronology or a change to any existing budget.
No original minimum is lowered. A new cap failure returns to lead, not an
automatic allowance increase. Keep the existing greeting and all original
console/CSRF/sidebar assertions; do not generate passwords, log into a shell,
exercise mutations or claim real websocket/node behavior in this misc package.

### Cheapest meaningful acceptance

Append one focused normal-dispatch group on fresh owning Scenarios: obtain the
existing token normally, require its exact session in the document request,
accept either one or two document loads, serve each declared asset, then accept
the empty-key form feed. Assert body/content-type/path/order/count and that no API
Bearer is needed for document/assets/feed. Preserve negative checks for missing/
wrong/duplicate/extra session, wrong Host/method/VPS, body on GET, page before
token, asset/feed before page, extra asset query, nonempty input/wrong session/
extra feed field and finite exhaustion. Rejected calls must preserve accepted
counts/state. Check unchanged402/405 contracts without replaying their browser
journeys. Keep unrelated Scenario minima intact and do not claim a whole-script
pass from this group. Unit transport controls may use isolated sentinel asset
bytes; those are not product rendering evidence.

For actual content, run the **existing** `render_console.rb` on the bound real
console_router source into one private disposable asset directory (or use its
already-bound realized output). With the existing fixture HTTP server and a fresh
misc Scenario, issue the normal token request, fetch the exact document URL and
follow its nine literal asset references; submit one real form-encoded idle feed.
Require HTTP200, actual document/asset bytes and MIME types, injected VPS101/
returned session, no unresolved substitution markers, correct decoded feed and
zero unexpected rejections. Exercise the exact Host and form headers over HTTP.
Use the existing normal begin/verify/reset and owned-server cleanup; untouched
whole-script minima remain explicit, with no ledger import or counter priming.
This verifies the actual renderer/HTTP seam changed here; it does not rerender
PHP setup_console, run browser JavaScript, or establish real API/backend security.
No CGI campaign, old xterm/boot proof recovery, parser/metadata regeneration or
new harness. Expected focused/render/HTTP and selector checks are seconds, to
be measured. Run the existing required selector/inventory checks for the new
consumer mapping; do not replay unrelated unchanged interface proofs.

After coherent source checks/history/review/preparation, the normal complete
misc-pages browser script must pass all four tests, original iframe/sidebar and
negative assertions, normal sessions/CSRF and strict fixture teardown with no
rejections/missing calls. Use the existing whole-browser acceptance plan, not
another diagnostic run; all other final required whole scripts remain required.
0072's159s observation/151.24s runner is a cost reference, not a time gate or a
passing qualification result. Preserve earlier evidence only within its actual
unchanged scope. Recovery is an owning fixture/test/mapping revert; no persisted
state, migration, production deployment or external KB behavior changes.

All own bounded reads, peer clarification and design effects are joined; design
window/capacity released with the final report. No source/shared/product/spec/
helper/redactor edit, check, runtime or lifecycle action was performed. Lead owns
implementation, shared-file sequencing and subsequent execution acceptance.

## Current0289 — retain the captured attempt-show descriptor for networking

**Sufficient finite package; source execution waits for lead release after0074
joins.** Architect0 confirmed capacity after closed0280, bound session and
unchanged Astra/xhigh/design/workspace_write. Owner0288's corrected final receipt
is `.gems/p0-0288/final-receipt.json`,
SHA451ab2d5ab3c2cb0a4ebb8a4678fb57a8a0d7dc2f05b6e7163e8f167e4d3fdf2.
It supersedes the earlier conflation of projected metadata absence with raw API
absence. Basis: HEAD53f266d7/treec9c6703b/inputde77aa43, actual0073 suite
`/nix/store/3hbi6jbz14s1pvp3pvqxavxxgj9bvclb-webui-prepared-suite`, productlv96/PHPcc1.

Native networking remains10PASS/1FAIL: Page.reload reported “Not attached to an
active page” at spec525 inside the original120s release poll, before the row-text
assertion. There is no recovered PHP exception, HTTP status, returned DOM or
accepted-release chronology. One transaction_chains GET was rejected by the
session.sidebar query predicate (count84/max400); its query remains unknown.
Attempts/notices minima were unvisited. These observations neither prove the PHP
failure below as the native cause nor support sidebar/query/count relaxation.
Normal product sidebar limit10 already matches the declared predicate. Preserve
the complete private-capture result and all earlier failed/browser evidence.

### One owning change, two files

Lead assigns one implementer
`tests/playwright/webui/lib/mock/scenarios/networking-dns.cjs` and one necessary
focused append in existing `tests/playwright/webui/lib/mock-session.test.cjs`,
with exact frozen predecessors and an exclusive shared window supplied at
allocation. Change only networking's admin action selection from
`'ip_release_campaign.attempt': ['index']` to `['index', 'show']`.
Preserve the complete shared-test prefix and all accepted0268/0271/0280 work.

This is a demonstrated projection omission. Actual owning API
`api/lib/vpsadmin/api/resources/ip_release_campaign.rb` defines admin-only
Attempt::Show at289, resolves `[campaign_id, attempt_id]`, and uses the same
release_attempt output fields as Index. The existing metadata projector copies
explicitly selected actual captured actions and refuses unavailable ones. Both
current projected admin EN/CS descriptions contain only index/list. Actual Client
ResourceInstance->__get constructs even a resolved Resource association using
its target show action; false cannot supply getResource to that constructor.
The returned product page accesses latest_release_attempt before attempts/list
and address rendering. No product, Client, API or projector/parser source change,
manual generated-profile edit, resource converter or generic association expansion
is needed or authorized.

Retain the actual captured show descriptor, aliases, path, input/output namespaces
and parameters unchanged. Add no HTTP show route: the existing resolved attempt1801
with path `[1501,1801]` must construct locally without a fetch. No user/anonymous
projection widening or new mutation authority. Preserve the release POST's exact
request/response, authentication, once-only ordering/state transition, campaign
closure/counts, resolved chain1901 and all existing rows/fields. `state`, ip_count1,
created_at, created_by_id/login, errornull and the chain-ID accessor are already
sufficient for this authored released state. Do not invent blocked/error fields;
those branches are not entered. The chain-ID accessor reads the embedded ID and
does not require another action or HTTP request.

The immediate list contracts already match product source: attempts GET
`/v7.0/ip_release_campaigns/1501/attempts` uses
`attempt[limit]=100&attempt[from_id]=0`, output `attempts`, row path `[1501,1801]`;
the existing campaign addresses complete500/0 tuple follows. Later notices uses
its existing notice25/from_id0 tuple and output `notices`. Keep their legacy
alternatives, role/body/header behavior, min1/max100 and order/state unchanged.
No additional continuation correction is established by0288. Missing minima do
not authorize a new endpoint, optionalization, fake list or speculative allowance.

### Focused proof and producer dependency

Use the existing normal-dispatch prerequisite sequence through campaign creation,
exemptions/notifications/member actions/reminder/release on a fresh networking
Scenario, then campaign show, attempts and addresses (and the existing notices
read). Assert unchanged closure, released/retained address states, attempt1801
and path, chain1901, counts and once-only release. No callback invocation outside
dispatch, state injection, lowered unrelated minima or historical ledger import.
The focused group must also establish that the action-map delta is exactly the
single admin show addition, with member/anonymous and DNS contracts unchanged.

The authoritative descriptor is a producer dependency, not a handwritten fixture.
Old projected0073 cannot supply its omitted show. If an already-retained full
EN/CS capture has valid existing provenance for the relevant API/dependencies,
use it with the **existing real projector** and corrected owning selection.
No such full-capture pointer is supplied in this brief; do not assume validity
from an old path or source similarity. Otherwise ordinary corrected preparation
is the required producer, and the actual-Client check follows that preparation
before the browser. Do not invent/copy Index as Show, edit generated profiles,
start a separate capture audit or add another proof family. Missing actual show
in that producer is a hard stop returned to lead.

Using its real captured admin EN/CS descriptor and actual product Client, decode
the normally produced campaign show and read latest_release_attempt.state,
ip_count, transaction_chain_id and error; require released/1/1901/null with no
extra show fetch. Continue through the existing attempt100/0 and address500/0
reads and assert the fields actually consumed by the returned page; verify the
existing notices25/0 response separately in the same finite sequence. Require
zero unexpected requests/warnings. As a focused negative, remove only attempt
show from a private copy of that actual description: the same association must
fail, without converting the original failure into a pass or synthesizing a
descriptor. Compare show contents to the captured source unchanged. These controls
test the real decoder and returned-page data boundary, not a full rendered PHP
page, browser navigation or backend release/security behavior.

Expected cached focused/projector/Client cost is seconds, to be measured; ordinary
preparation cost stays separate. Stop at absent authoritative capture or the
first new strict boundary, with no CGI trial chain or repeated unchanged checks.
After normal coherent history/review/preparation, the complete ordinary networking
script remains required: all serial prerequisites, release POST/return, original
reload/poll/Released assertions, latest attempt/table/address state, notice history,
logout and strict teardown. Keep the120s timeout and every original assertion.
All final whole-browser qualification obligations remain; source-only resolution
does not prove the native detachment or unknown sidebar request is repaired.

Compatibility is unchanged outside the finite admin fixture projection: no API
schema/migration, persisted state, deployment or external KB behavior changes.
Recovery is an owning source/test revert while retaining original failures.
All own bounded declaration/Client/product reads, peer clarification and design
effects are joined; design window/capacity released with the final report. No
source/shared edit, check/CGI/Node/PHP/Git/Nix/browser/runtime or lifecycle action
was performed. Original0074 stays watcher-owned; lead controls source release.

## Current0292 — batch the remaining0074 contracts before qualification

Architect0 has capacity after accepted0289; current session and live retained
gpt-6-astra/xhigh/design/workspace_write are verified. Only this design is owned.
Basis is reviewed53f266d7/treec9c6703b, prepared0073
`/nix/store/3hbi6jbz14s1pvp3pvqxavxxgj9bvclb-webui-prepared-suite`, productlv96/PHPcc1,
and owner0291's bounded four-failure interface, sealed in
`.gems/p5-0291/diagnosis.json`, SHA
`6f3e632504588e52f57411d0e553e8a094d87bc173faba87e51f378f80661b05`
(31013bytes/0600). Do not
repeat native extraction. Original0074 is terminal/all effects joined:4 whole
passes/5 failures, incomplete/unqualified. Networking0289/0290 is independent;
its actual-Client proof awaits ordinary corrected preparation, without a new
capture audit. No source/check/runtime authority follows from this brief.

### A — sufficient independent admin/advisory fixture package

Lead may allocate one implementer these two owning factories under
`tests/playwright/webui/lib/mock/scenarios/`: `admin-cluster.cjs` and
`security-advisories.cjs`, plus the necessary existing
`tests/playwright/webui/lib/mock-session.test.cjs` adjustments/appends, **after
owner0290 releases the shared-test window**. Supply the actual successor prefix
at allocation; do not overwrite0290 or other accepted work. No spec/product,
metadata, shared matcher, parser, selection or scenario-framework changes.

Admin's native6PASS/1FAIL/4notrun stops on the notification after edit82, with
one PUT BODY rejection and37 missing calls. Its actual body/status remain
unknown. Independently, spec helper190–201 submits unchecked userpick for both
edit82/priority42 and edit83/priority43; product page_cluster611–620 sends
`isset($_POST['userpick'])`, hence false. Both current projected and original
captured update descriptors use Boolean, with no omission established. Change
only the shared owning edit declaration's `userpick: true` to `false` for those
two routes. Keep create userpicktrue/priority41, edit primaryfalse/autopicktrue,
priorities42/43, exact namespace/keys/types, paths, existing header behavior, query, after
create, min1/max1, state assignment and resolved network/location identities.
Existing0271 focused test's `edited` body at3242 necessarily changes to false;
all its other assertions and all unrelated shared bytes remain. Add readback
userpickfalse and reject obsolete true, missing/extra/wrong fields, before-create
and duplicate edit with unchanged state/accepted counts. Preserve wrong-role
negatives on the already-Bearer1-guarded complete edit/readback GET includes
tuple. The existing PUT has no role/header guard; do not add one or claim a PUT
authorization proof (owner0293's exact-interface clarification). Exercise
both directions through normal create/list/show/edit/show dispatch; keep seeded81
unchanged. This completes the already-authored same-flow pair, not unseen admin
CRUD or a claim that the native rejected value has been recovered.

Advisory's17PASS/1FAIL is final teardown only: all18 tests execute, zero rejected
requests, and only statuses203/204 have min1/count0. The earlier safe submit
marker is not a skip: POST302 and heading/note succeeded in its scope. The spec
visits these private seeded IDs as member denial cases; the admin lists them
without detail visits. Product security_advisory_details performs show before
the node-status table; the fixture's403 prevents that latter read. Set **only**
`advisory.203.statuses` and `.204.statuses` to min0, retaining max180, exact
method/path/query/response, all rows/state, and every other minimum (including
show, CVEs, statuses201/202/205, updates and links). This reconciles obligations
to the existing authored coverage; it adds no success calls or admin coverage.
No meaningful product assertion is removed or added merely to satisfy counts.

Quick controls use the existing normal Scenario dispatcher, expected5–15s total
cached: the admin pair above, plus member show203/204 returning403 with status
counts0 and no missing obligations for those two IDs; assert all other original
minima still present and unchanged. Separate fresh admin status reads retain
the real seeded rows504/505, parent identity and query guard. Bad query/path
still rejects without changing counts/state. Never prime counters, invoke
callbacks directly or lower unrelated minima to obtain a whole-scenario pass.
Use the existing actual PHP Client with current captured admin EN/CS update
descriptors for the finite create/edit/readback pair and exact false Boolean
serialization (seconds, target10–20s); no CGI journey or hand-built descriptor.
The advisory minimum change needs no new renderer campaign: source reachability
plus dispatcher/isolation controls is its faithful cheap boundary. Stop each
group at its first new strict discrepancy and return it, rather than widening.

Whole normal admin-cluster and advisory scripts remain required after the
coherent correction batch and ordinary history/review/preparation. Admin must
complete both edits/returns and the remaining authored CRUD; advisory must pass
all18 and strict teardown. Keep originals and native uncertainty distinct from
these focused proofs. A is independent of the console decisions below and can
be released without waiting for them.

### B — sufficient local console-feedback observation correction

Lead assigns only `tests/playwright/webui/lib/pages/console.cjs`, specifically
`bootConsoleRescue`, to one implementer. No product, spec, console fixture,
receipt, metadata or transport edits. Its only boot caller is the existing
user-ops spec98; the helper's existing CI mapping already includes user-ops and
misc, and remains unchanged. This source window is disjoint from0293's A.

Current user-ops is1PASS/1FAIL with no rejections and15 downstream missing calls.
The20s assertion at console191 expected `Booting...` and received `Boot`.
Product page_console133–154 writes the first label in successful onReply and
the second in successful onDone. The shipped HaveAPI client calls onReply,
then resolves its actual action-state show/poll, then calls onDone; current
receipt5002 finishes on its single poll. A late locator sample can therefore
miss the intermediate label. This establishes a test observation race, not a
current API/metadata rejection, backend success proof or inherited earlier pass.

Keep the requirement that this click produces **both actual label transitions
in order**. Arm a local read-only DOM MutationObserver on the existing boot
button before clicking, retain at most the two expected source-defined labels,
and observe the added text from mutation records rather than resampling only
the final text. The initial `Boot` is not a completion event. Require the
post-click `Booting...` mutation followed by `Boot`, including when both occur
between Playwright locator samples, then require live exact `Boot` (not a
substring matching `Booting...`). Preserve the original20s first-feedback bound,
10-minute completion bound, one click, original form values, transaction wait,
running-state check and all later sidebar/root-login/42 assertions. Remove the
observer, any local handles and waiting timers on success or failure. This is
one local observation inside the owning helper, not a generic event recorder,
callback replacement, DOM rewrite, new polling contract or test-only product
configuration. Do not delay receipts, add calls, change polling/timeouts or
relax the required transient into optional feedback.

The cheapest meaningful control exercises this actual changed observation code
in the existing pinned Chromium/Playwright environment on an isolated button:
actual DOM text replacements to Booting... then Boot in one task must be seen
in order; the ordinary separated replacements also pass. Initial Boot alone,
missing first transition, missing final transition and reversed order must not
satisfy completion; verify observer/timer release. These are bounded DOM controls,
not fake product pages or claims of boot success. Use a short control-only
deadline for negative controls without changing the helper's production test
timeouts. No new permanent harness/test framework or export is justified;
retain one compact private check with actual helper-code binding. Expected
cached cost5–15s; stop at the first discrepancy or inability to exercise the
actual code, return that limit rather than testing a handwritten duplicate.
The real product/HaveAPI integration remains the complete ordinary user-ops
script and strict receipt5002 show/poll minima. No previous pass substitutes for
the current failure. Shared-test work is unnecessary for this DOM-only change.

### C — sufficient bounded misc XHR check-first boundary

No misc matcher correction is yet established. Native misc3PASS/1FAIL fails only
at teardown with one console.101.feed POST HEADERS rejection and missing0;
its offending key/value remains unavailable and private capture incomplete.
The current candidate compares exactly Host `console.vpsadmin.test`, Content-Type
`application/x-www-form-urlencoded; charset=utf-8`, and Cache-Control `no-cache`.
Public API-auth absence is checked later at the state predicate, so it cannot
explain this header-stage failure. The exact shipped asset closure
`/nix/store/dmjm0bi7q4y0sgkj9cdgc6l0l7791ya2-webui-mock-console-assets`
contains console.js96–129, which sets the two header literals and sends a string
body through native XMLHttpRequest. The old0281 Node HTTP control supplied
headers manually; it did not cover browser serialization. Case/charset
normalization is a focused check question, not a recovered0074 value.

Lead may allocate one existing implementer a finite actual-browser consumer
check using the current pinned Chromium, these real rendered console assets,
and the existing createFixtureServer/Scenario HTTP interface. No new misc
diagnostic, capture schema, source inventory, asset rebuild or CGI campaign.
Use a fresh normal misc Scenario; obtain the token through its normal API
dispatch, then load the real console document and assets on the exact public
origin. Preserve the actual Host without adding a test port to it or rewriting
request headers. Let the shipped JavaScript emit its first idle POST naturally;
inspect only its three relevant public header values and assertion results for
the existing exact body/query/auth/order contract. Do not print raw headers,
URL/session/body or controller tokens. Stop and close the focused browser after
that result; this is not a repeated full misc workflow or state/ledger priming.
The old strict candidate must remain failed if the browser disagrees. Expected
cached cost10–30s and a60s ceiling before returning a concrete setup/interface
limit; no new preparation, guest or unbounded retry to make this control run.

The only predeclared conditional source delta is local to
`tests/playwright/webui/lib/mock/scenarios/misc-pages.cjs`: **if and only if**
that faithful check proves all existing fields match except browser UTF-8 charset
capitalization, admit exactly the existing lowercase literal and its observed
uppercase `charset=UTF-8` equivalent through the already-supported local header
predicate. No lowercasing/trimming of arbitrary values, regex wildcard, optional
charset, new media type, extra parameter, duplicated value or shared header
matcher change. If a different field differs, or the unchanged candidate passes,
return the exact safe finding to lead; no guessed correction or new diagnostic
is authorized. This condition permits one complete check-and-correction package
after lead allocation without a per-command approval chain.

For that supported outcome only, extend the existing0281 group in
`tests/playwright/webui/lib/mock-session.test.cjs` after0293 releases its shared
window. Preserve lowercase acceptance; require observed uppercase acceptance
and normal idle response after token/document dispatch. Reject missing charset,
wrong charset/media type, duplicate/extra parameter, wrong Host/cache policy,
unexpected auth, query/body/session/keys and pre-document calls without changed
state/counts. Retain all current assertions/minima/maxima and user-core/user-ops
console helper bytes. The exact same captured synthetic request must then pass
normal dispatch with only that field contract corrected; one brief actual-XHR
confirmation on the candidate may complete this finite control. No poll-budget
exhaustion in a real browser; existing in-memory bounds suffice. Whole-misc
qualification is still outstanding, and this result cannot recover the native
header or prove all native failures have the same cause.

### Combined acceptance, limits and release

Progress response browser-contract-closure: finish the supported admin pair,
remove two demonstrably unauthored advisory obligations, observe console feedback
at the actual DOM transition, and test actual XHR serialization instead of another
manually constructed request. These are distinct contracts. A is already released
as0293; B is sufficient independently; C has exactly one bounded missing consumer
observation with a finite conditional correction and explicit stop. No five-case
common cause, new endpoint, broader permission or extra evidence system follows.

All changes are test-contract-only, with no persisted state/schema/migration,
production behavior, deployment ordering or new KB surface. Recovery is an owning
source/test revert, preserving every original failed strict/browser result and
all unchanged passing evidence within scope. After the finite batch, ordinary
coherent history, quick checks, independent review and corrected preparation
precede normal whole-script qualification. Networking's authoritative projected
Show/actual-Client proof remains that preparation's dependency. The four scripts
here must complete original prerequisites, every assertion/return and strict
teardown; admin's remaining4 and user-ops' downstream15 obligations are still
unproved. Original0074 stays4P/5F, unqualified and cannot unlock remaining10;
all19, hosted and KB obligations remain with lead's existing delivery plan.

Only bounded immutable/source-interface reads and design authoring were performed
by architect0; no checks, source/shared edits, runtime or lifecycle actions.
All own reads/design and peer/report effects will be joined before final handoff;
that report releases this design window/capacity. Lead owns all source allocation,
shared-file sequencing, execution and acceptance; no automatic successor.

## Current0296 — isolate the actual idle-XHR contract without hiding strict failures

**Sufficient narrow checker amendment; current evidence does not release a misc
source correction.** Capacity after0292, bound current session and live retained
Astra/xhigh/design/workspace_write are confirmed; unchanged guidance reused.
Only this design is edited.0293 is accepted and0294 proceeds independently.
Owner0295's final receipt is `.gems/p5-0295/receipt.json`, SHA
`b487fdc74829c80f7986352bab6da378d0c6e237106b9d51810fe4b93d8a48ea`.
Its checker is `xhr-check.cjs` SHA8f46b2c1bd7b7515f7ea78a7d1b8fe60f30ac4d6c5c00dbddeed29b21e27aa1f;
safe result `xhr-result.json` SHAfb5311689381dac536821acf322d6ad15c6ed5c60879006297019add121aa996.
Original checker/results, initial pre-XHR setup failure and stopped run are
immutable. Actual run1.2309s/browser+server joined; owner's service retirement
is reported complete. No session lifecycle action is implied or performed here.

### Established boundary and missing evidence

Pinned Chromium147.0.7727.15, actual shipped console assets and nativeXHR through
the supported proxy produced the exact targeted POST `/console/feed/101` on the
public origin. The listener itself establishes method/path. Its three permitted
public values are Host `console.vpsadmin.test`, Content-Type
`application/x-www-form-urlencoded; charset=UTF-8`, Cache-Control `no-cache`;
the first targeted response is599. The complete strict Scenario retained two
rejections, wholefalse and41 missing obligations. Its FIRST rejection is
dispatch/route/no-candidate, with no established identity or originating caller.
No static checker/source evidence identifies that request as a necessary setup
prerequisite, browser noise or a missing product consumer. All remain unknown;
do not guess a favicon/root/external endpoint or accept that request.

The checker selects `result.rejectionDetails[0]` and requires total rejected1
before calling its existing `proveSameRequest`. Thus neither unchanged nor
candidate dispatch of the actual in-memory idle request ran. Query/body,
public-auth absence, order and count acceptance were not retained independently;
token issuance/navigation source order cannot substitute for those results.
Nor can this uncorrelated first-rejection row establish the idle request's
candidate category. Header rejection would short-circuit before state/max/order
in the existing dispatcher anyway. The uppercase charset is a new focused-check
fact, not recovered0074 evidence or a demonstrated sole contract mismatch.
The old full request existed only in memory and must not be recovered.

### Smallest legitimate existing-check adjustment

Lead may allocate one implementer a successor of the **existing private**
`xhr-check.cjs` and compact result/receipt, without changing its observation
schema, public disclosure, transport or fixtures. Move the existing isolated
same-request comparisons ahead of the unrelated whole-stream rejected1/first-row
gate; do not make that gate silently pass or discard its result. On one newly
authorized first-idle observation, retain the actual tuple only in memory,
close the browser, and use that identical tuple in fresh normal Scenario
instances with normally dispatched token/document prerequisites:

- Unchanged factory: require599, exactly the isolated feed candidate's header
  mismatch, and no accepted-count/state change. This correlation comes from the
  single request in the isolated dispatcher, not a fingerprint or raw log search.
- Private candidate: change only the feed Content-Type predicate to the two
  already-declared lowercase/uppercase UTF-8 literals. Require200 and normal idle
  response, exactly one accepted feed, unchanged application state, no rejection,
  and normal prerequisite/order/max enforcement. All other fields must pass the
  real dispatcher; do not invoke predicates/callbacks separately, rewrite the
  captured tuple, inject state/counters, or substitute source-predicted values.

Use the existing same_request_old/conditional_feasibility result slots and
internal assertions; no raw request fields or additional diagnostic schema.
Keep full-stream first rejection/count/missing/wholefalse and original599 visible,
separate from any isolated component pass. An isolated pass proves only that the
single emitted request satisfies the existing contract after the one exact
charset change. It neither excuses nor identifies the other request. If that
strict failure persists, the overall focused stream stays failed/unqualified;
do not call it a clean browser run. No global rejected-count relaxation, allowed
noise list, new route or presumed setup exception is authorized.

This is the minimum new observation because the stopped run retained no tuple
or downstream field verdicts and its existing checker never executed the needed
comparison. Retain the same explicit immutable Playwright launch options,
real assets/nativeXHR/exact Host and existing fixture/proxy, first idle only,
10–30s expected/60s ceiling. No new VM, CGI, Nix/preparation, asset build, setup
inventory or second browser campaign. Stop at a target assertion failure or
setup limit and return it without retry. One new browser observation plus the
existing in-memory comparisons suffices; a second browser launch is unnecessary
for this decision. Original0295 is not replayed or relabelled.

If the isolated old/new pair proves the sole charset difference, lead may release
the existing0292C local misc predicate and focused shared-test boundary on exact
frozen predecessors; actual candidate-source dispatch of the same in-memory
tuple can confirm the implementation within that authorized package. Its existing
finite negative controls and all other guards/counts remain. If the pair does not
prove it, retain STOP with the precise failed field/stage, no guessed repair.
Neither implementation nor this new execution is granted by0296.

The native0074 header/cause and the additional focused request remain unknown;
the unrelated observer proof0294 and accepted repairs stay independent. Keep
misc8a2d2d0e/shared8435e5c2 unchanged until lead releases a proven correction.
Whole-script/all19/hosted/KB acceptance and original0074 unqualified4P/5F remain
unchanged. No production, compatibility, persisted-state or recovery contract
changes; recovery is retention of immutable failed outputs and withdrawal of the
private successor, not a fixture waiver or session cleanup. All own bounded
reads/design/peer communications are joined before final reporting; that report
releases design capacity. No checks/source/runtime or automatic successor.

## Current0305 — close the two remaining0076 interfaces as a bounded batch

Capacity after0296 and current/live architect0 Astra/xhigh/design/workspace_write
are confirmed; unchanged applicable guidance reused. Only this design is owned.
Basis: reviewedec6cd6a42e83879dc70405a98bbb12be8ab4d565/tree7b139675,
fresh0075 input72fed44d93470f9fc586ec32b3fc6c1dcdb2fbd1b72b9d34fbea939362fcc090,
suite `/nix/store/axkb8nkc2569ac3mkql49wvc688z9kw7-webui-prepared-suite`,
actual productlv96/PHPcc1.0076 is terminal/all effects joined:7 whole passes,
networking/admin-cluster fail, parentfalse/native incomplete/qualifiedfalse;
final private binding/diagnostic are true.1479s command and1222.939s parent
durations cover different scopes. This does not unlock remaining10. Preserve
the seven successful scopes without automatic reuse across changed inputs.

### A — sufficient independent owning networking transaction-page read

Owner0304's accepted final is `.gems/p0-0304/final-receipt.json`, SHA
`1a5519b0282da585da5b42557f791fd1bb86d30373126302cda7b0f7d6619a0d`;
native snapshot a550ae23842e1dcd75231872511f0b55c1bdc24cc0989eb04e0d942bea326e88.
Networking is10PASS/1FAIL, no notrun, one teardown rejection and missing0.
Only session.sidebar rejected at QUERY, count82/max400. Its actual query,
identity/origin/status/DOM and selected helper branch remain unknown. No current
Page.reload/body failure is in that stanza; do not inherit0074's diagnosis.
0303's actual EN/CS Show decoder proof30c14362 closes its own boundary and is
reused without rerun; it does not cover this page read.

The immutable spec497–498 waits for VPS608 transactions after member2 assigns
the release address. The page branch in webui.cjs129–179 navigates normally to
transactions with class_nameVps/row_id608. Actual page_transactions75–115 builds
limit25/includesuser/class_nameVps/row_id608 and omits absent from_id. Current
captured EN/CS member index/list supports this exact shape and typed
transaction_chains output; shared session projection already includes index.
Networking has no owning match, while shared sidebar intentionally accepts only
limit10. This proves an owning page-branch omission, consistent with the rejected
query category but not native tuple/branch attribution. Owner0304 retains no
launcher declaration proving page mode or absent client config; do not invent it.

Lead may allocate one implementer exactly
`tests/playwright/webui/lib/mock/scenarios/networking-dns.cjs` and one focused
append in `tests/playwright/webui/lib/mock-session.test.cjs`, with the actual
frozen predecessors/exclusive shared window supplied at allocation. Put one
route in networking's addCampaign scope after assign-release-ip; DNS must not
receive it. No session.cjs, product/helper/spec, metadata/projector, CI mapping
or framework change. Preserve0303/0290 and every existing route and assertion.

Contract: GET `/v7.0/transaction_chains`; query has **exactly**
`transaction_chain[limit]=25`, `_meta[includes]=user`,
`transaction_chain[class_name]=Vps`, `transaction_chain[row_id]=608`, all decoded
strings. No from_id0 or other optional alternative. Body null/raw-empty; exact
Authorization `Bearer fixture-access-2`; no alternative admin/member3/anonymous
identity. After the normally dispatched assign-release-ip, require existing
campaign state and release-assigned address protection `assigned`. Return the
normal typed envelope `transaction_chains: []`, `_meta.total_count: 0`, through
the existing wire/read convention. This models no pending chains for the
already-synchronous authored assignment, consistent with the existing VPS
lifecycle fixture convention; it is not backend assignment/completion evidence
or a fabricated successful HTML page. No state mutation or synthetic chain.

Use min0/max122. The new minimum is zero because the unchanged helper explicitly
supports the alternative vpsadminctl branch and current branch selection is
unproved; no existing minimum is lowered. The focused page-branch check must
actually consume it. One authored helper invocation has600s/[1,2,5]s repeated5s
polling; its already-settled pinned scheduler permits at most122 callback starts
(0,1,3,8,...598s), one page-list call each. Page/test cost can shorten this
conservative bound; it cannot justify a shared400 expansion. The empty typed
list normally settles the first successful callback; max122 preserves the
existing bounded retries without changing timing or branch choice. Do not bind
min/max to native82 or require an unproved native call. The added complete tuple
must be disjoint from shared exactlimit10, whose response/min0/max400 remain.

Cheapest faithful actual-consumer check, cached target5–15s: use the actual
product api_get/api_get_uint and page's existing parameter-construction block
with the authored GET inputs, through the actual PHP Client and current captured
member EN/CS descriptor. Bind that block to exact immutable source, not a
handwritten reconstruction of the expected tuple. Dispatch normal Scenario
campaign/candidate/exemption/notification/keep/assign prerequisites using the
existing focused sequence, then transport the real Client list request through
the candidate dispatcher. Assert the exact four-key serialized query, absent
from_id, Bearer2/null/raw-empty, decoded empty ResourceInstanceList and zero
unexpected calls/warnings. Existing private IPC/Client seam suffices; no CGI
journey, page-render campaign, fake descriptor or new generic source extractor.
Stop at the first discrepancy/extra request or inability to bind the actual
filter block; return that exact limit before widening anything.

The focused shared append should exercise normal prerequisites and this read,
check no state/mutation changes, and reject early reads; wrong/missing/duplicate
or extra query keys, wrong class/VPS/limit/includes, from_id0, nonempty body,
wrong/missing Bearer and extra route shape. Use fresh independent negatives and
retain counts/state on rejection. Exercise122 accepted reads and123rd rejection
in memory only, and retain every unrelated missing obligation. Confirm original
sidebarlimit10 still works and does not count as this route, DNS lacks the route,
and the complete tuple rejects for other roles. Expected focused cost1–5s;
source inverse is exactly this one declaration plus its focused append. No
polling/timeout changes, ledger priming or assertions skipped to make it pass.

A was accepted and released as0307 with sole networking/shared ownership on
factorye00c9ddd/sharedf3b0eb4e; do not read or overwrite its moving output.
Later whole networking
qualification still must pass all11 tests, both files, original page/ctl branch,
assignment/return/release/notices assertions and strict teardown. Actual branch
and native cause remain unknown until normal evidence establishes them. No
runtime or source execution is granted by this design; lead owns allocation.

### B — sufficient owning admin free-host association/row correction

Owner0306's settled current interface is6PASS/1FAIL/4notrun: page.goto raises
net::ERR_HTTP_RESPONSE_CODE_FAILURE at cluster.cjs36/spec622, before the host-IP
assertion629. Both location-network directions and routable-IP assertions619–620
completed. Current manifest-bound admin capture05e6dd2c is complete/bindingtrue,
with zero rejected requests and30 missing obligations. Actual response status,
DOM, PHP exception and API query/body remain unknown. No native cause is inferred
from the source contradiction below. Owner0306's final
`.gems/p5-0306/diagnosis.json` binds this interface, SHA
`4900de7dba54710efb214a73333e32c3606a98231f292b3ff09f88fbab58d2f7`
(12999bytes/0400), current event563c9363 and interval819a7027; its own effects
are joined/read window released. The95.497904203s duration is this admin result,
not total batch elapsed time.

Immutable admin factory's `ip_address: ['index','create']` omits show. The host
list embeds resolved IP91; actual host_ip_address_list at networking.forms362
accesses it, and ResourceInstance121–125 constructs even a resolved association
using target.show. The absence therefore prevents the normal decoder contract.
Current authoritative0075 admin EN/CS metadata **already contains** the real
ip_address.show action: no raw-capture search or deferred producer is needed.
The existing runtime metadata selector can retain it unchanged. No API/product/
Client/parser fix, fabricated descriptor or new HTTP show route is justified.

Lead may allocate one implementer
`tests/playwright/webui/lib/mock/scenarios/admin-cluster.cjs` and one focused
append in `tests/playwright/webui/lib/mock-session.test.cjs`. The factory is
disjoint from0307 A; shared edits **wait for0307's explicit release and its
successor prefix**. Preserve all prior source/test bytes except the following
local response/projection delta:

- Add only `show` to the owning admin ip_address action selection, retaining
  index/create and current captured descriptor contents/aliases exactly.
  Member/anonymous and other scenarios' projections remain unchanged.
- In existing ip.create response construction, explicitly set IP91's
  network_interface to null. Retain its address/prefix/network53/usernull/state
  and resolved metadata; the normal network_interface_id accessor then yields
  null without a fetch. No network_interface show/action or invented interface.
- Populate the corresponding host92 with `addr` equal to the existing authored
  hostAddress, `reverse_record_value: ''` and `assigned: false`. These are the
  current captured String/String/Boolean output fields for this free host.
  Preserve legacy ip_addr, IP91 association and resolved identity, user/vpsnull
  and all other original fields. The actual row consumer reads addr and reverse
  record, and conditionally assigned; no PTR/interface/owner is invented.

Those row corrections complete the immediately consumed free-host representation;
they are not all independently established native failure causes. In particular,
unassigned network_interface/user do not require deeper association fetching.
Network53's existing show metadata and resolved address/prefix suffice. Do not
expand to unrelated missing fields or later admin forms from the30 missing calls.
Preserve ip.create's exact address/network input, method/path/query/Bearer1,
min1/max1, existing order/state behavior and both lists' existing query
alternatives/min1/max100. Add no new headers/roles/order to existing reads.
Do not waive minima or change the original navigation/visible-host assertions.

Quick focused dispatch, target1–5s: fresh admin Scenario, normal ip.create,
existing routable list then host list, asserting one IP91/host92 with matching
resolved parent/network paths, null user/interface, exact address/prefix,
String empty reverse value and Booleanfalse assignment. Counts/state must
reflect only original creation; reads do not mutate them. Retain create wrong
body/network/role and repeat-write rejection controls plus invalid list query
controls, with unchanged accepted counts/state on rejection. No callback/state
injection or unrelated-minimum edits. Check the metadata-selection delta is
exactly admin ip_address.show and there is no /ip_addresses/91 HTTP show route.

Cheapest faithful actual-consumer control, cached target5–15s: reuse the existing
0293 stdio Scenario/PHP Client seam, **with current authoritative0075 captured
EN/CS admin input and corrected owning selection**, and a fresh normally
dispatched create/list/list sequence. The old0293 16calls prove no host behavior;
do not rerun its unchanged location-network proof. Run actual E_ALL Client field
accesses used by this host row: host.ip_address, ip.network_interface_id, resolved
ip.network.address/prefix, ip.addr/prefix/user_id, host.addr/reverse_record_value/
assigned/id. Require the exact authored free-row values, null accessor semantics,
no warning/exception and no association HTTP fetch. Assert real typed list and
resolved91/network53; exercise the routable-list decoder before host decoding.
The current actual metadata selector must copy Show unchanged from0075; a private
negative removing only that Show must fail at the association boundary, without
synthesizing another descriptor. This tests actual decoder/consumer data, not
rendered HTTP status or browser navigation. No CGI/rendering campaign or new
harness. Stop at first new mismatch/extra fetch/warning and return it, rather
than adding another field/action by speculation.

All11 original admin tests, including the host-IP navigation/row, remaining four
forms and normal logout/strict teardown, remain required after the coherent
batch. B can be source-allocated independently with explicit shared sequencing;
neither this brief nor its prospective fast checks grant execution or establish
normal whole-browser success.

### Batch acceptance and release

Progress response browser-contract-closure:0076 narrowed the batch from five
failures to two, with actual misc/user-ops/advisory success now scoped to0076.
A adds the missing branch-specific page tuple with a real PHP serialization
check; B retains an already-captured association descriptor and completes its
immediate free-host row with an actual decoder field walk. Neither widens a
shared matcher or guesses a native request.0303's prior actual Show check is
reused only for the unchanged release-attempt seam. The two current native
causes/branch/status unknowns stay explicit; no confidence replay or new evidence
framework precedes these focused corrections.

No persisted data/schema/migration, production/Client API behavior, deployment
ordering or KB-visible behavior changes. Recovery is an owning source/test
revert retaining all original failures and successful evidence. Ordinary coherent
history/quick checks/review/corrected preparation precede lead-owned whole-script
qualification; seven successful scopes are not automatic changed-input passes.
All19/hosted/KB obligations and remaining10 eligibility remain with the existing
delivery plan. All architect reads/design/peer communications must join before
the final technical report releases this design window/capacity. No source,
shared, Git, checks or runtime were performed; no automatic successor.

## Current0314 — current0078 repairs and missed first-failure observation

Architect0 confirmed joined prior effects/capacity, current bound session and
live retained Astra/xhigh/design/workspace_write before work. Unchanged full
workspace/repository guidance is reused; monitor skill read in full for C.
Only this design is writable. Basis is reviewedca8288e7/tree9c721104,
fresh0077 input66214c8152f9d53654a92097e336121571a0e975f737cbf086e75d499cb1f080,
suite `/nix/store/inph3jlva2g5mn3nn071a7s4q5i51kks-webui-prepared-suite`,
accepted productlv96/PHPcc1 binding.0078 is terminal/all known effects joined,
whole7PASS/2FAIL (admin/user-core), parentfalse/native incomplete/unqualified;
private binding/diagnostic complete.1340s command and1133.7268s parent cover
different scopes. All older results remain; remaining10 is held.

### A — sufficient independent admin templates-page fixture package

Owner0315 final `.gems/p5-0315/diagnosis.json`, SHA
`37799c2d1a06e14067a73c4be350ada8633c74ab9397bf3a86b40764fd19c098`
(14543bytes/0400), establishes7PASS/1FAIL/3notrun. Full host-IP flow passes;
page.goto at spec641/cluster36 fails before Templates list assertions642–643.
Native HTTP status/PHP exception/request/DOM remain unknown. Strict teardown
has0rejections/29missing, complete bound capture75fca7a3; no reconstruction of
the19 omitted missing rows. This is a new immediate page boundary, not the old
host decoder or location-network request failure.

Actual unmodified page_cluster.php734–736/1059–1098 calls os_template.list,
then vps.list for each template with os_template ID, limit0 and meta counttrue,
then reads template.name. Owning admin/base omit vps.index and its usage-count
route; template31 lacks name. Current0077 captured admin EN/CS already contains
the actual vps.index/list descriptor and String template.name. These are source
contradictions independently of the unknown native cause; no API/Client/product,
raw-capture, producer, parser or generic association change is warranted.

Lead may allocate one implementer
`tests/playwright/webui/lib/mock/scenarios/admin-cluster.cjs` and one focused
append in `tests/playwright/webui/lib/mock-session.test.cjs`, on exact frozen
predecessors and an exclusive shared window. Other owners may edit disjoint
factories, but all shared appends must be sequenced explicitly. Exact delta:

- Retain only actual `vps: ['index']` in the owning admin action map, preserving
  other roles/scenarios and all original actions/descriptors unchanged.
- Give existing template31 `name: 'fixture-cluster-debian-13-x86_64'`, a declared
  synthetic String for this row, not a recovered value or API naming algorithm.
  Preserve label, family32, version/options/identity and all existing edit input.
- Add one exact GET `/v7.0/vpses` usage-count route for template31: three query
  keys `vps[os_template]='31'`, `vps[limit]='0'`, `_meta[count]='true'`; body null
  and raw-empty, exact Bearer fixture-access-1, after existing cluster.templates.
  Return normal typed `vpses: []` with `_meta.total_count: 1`. This deliberately
  authored synthetic in-use count is consistent with the overview's one VPS;
  it does not invent a VPS row or assert a native observed count. Product uses
  getTotalCount, not list length. State is unchanged; no generic VPS list route.

Use min2/max2: the unchanged authored test visits templates once, then its normal
template-edit POST redirects back to templates (page_cluster766), producing the
second count read for the same single row. No template registration submit,
delete, reload loop or third list visit is authored. Preserve all original
minima/maxima and route/query/body/role/order contracts; this finite new read is
not a blanket list/count allowance. A third count fails. No spec/locator,
product, selection or shared session changes.

Quick existing-Scenario controls, expected1–5s: templates list then exact count,
normal existing template update then templates list/count again; verify stable
template identity/name and typed empty-list/total_count1, unchanged state except
the original permitted update behavior, two accepted count calls and third
rejection. Fresh negatives cover missing/extra/duplicate query keys, wrong
template/limit/count flag, wrong/absent Bearer, nonempty body and early count;
rejections preserve counts/state. Check only admin vps.index was added, actual
descriptor copy equality for EN/CS, member/anonymous unchanged, and no new
general list/show/mutation route. Keep all unrelated minima visible; no priming.

Faithful actual-consumer check, cached estimate5–15s: extend ONE private case of
the existing0311 page-check actual product/session/HaveAPI/XTemplate setup to
include **unmodified** page_cluster.php with GET action templates as admin.
Use the existing0309 Request.send transport boundary to preserve real Client
serialization, not0311's handwritten query assembly. Supply current actual
captured EN/CS metadata through the normal selector and fresh normal Scenario
dispatch. Render the actual top-level branch, assert list→exact count order,
typed total1, real row label/name/order and enabled/supported indicators, edit31
link and disabled in-use delete indicator (no delete link), and no warnings,
unexpected requests or extra association fetch. Repeat the page after the
normal existing update dispatch to cover its authored return and min2; no need
to execute a CGI POST journey. Retain safe assertions/metadata only. This is
one bounded addition to an existing private consumer, not a new renderer/harness,
fake page or handwritten field walk. Stop at first new descriptor/request/count/
warning/HTML discrepancy; no unrelated later forms audit or automatic retry.

Normal whole admin-cluster still must complete all11 tests, template edit/return,
later forms and strict teardown. Cheap page proof does not establish native
HTTP success/cause. A is sufficient independently of B/C and can release now.

### B — sufficient owning user-core passive-feed obligation correction

Owner0316 final `.gems/p0-0316/diagnosis.json`, SHA
`66f82c2e280d207e6db720c36272b8786910339f29f4d63041ec08a787e6dd60`
(16661bytes/0400), binds4executed/3PASS1FAIL/0notrun, sole teardown AggregateError,
zero rejected requests and only console.402.feed min1/max1200/count0 missing.
There is no browser-body assertion error in the assigned stanza. Last-test
failure attachment is not originating-step evidence. Native scheduling, JS
load/first-poll timing, query/status/DOM and exact accepted page/token counts are
unknown; no race/flakiness or service-cause claim follows from a prior pass.

The intended existing user-core guarantee is navigation to the remote-console
page: spec167 calls openRemoteConsole, whose explicit URL/perex assertions prove
that UI transition; spec169–170 immediately continues resolver configuration.
The fixture's required token and console document strengthen that page contract.
The separate user-ops journey explicitly owns generated password, terminal login,
shell/42 and sidebar interactions. Requiring an unasserted passive background
poll in this navigation-only visit adds neither terminal-output nor backend proof.
Adding a terminal/feed wait here would expand this authored coverage and duplicate
that separate journey; it is not required to preserve its actual assertion intent.
Thus retain page/token obligations and make only this passive feed optional.

Lead may allocate one implementer
`tests/playwright/webui/lib/mock/scenarios/vps-user-core.cjs` plus one focused
append in the existing shared test after A's window (or an explicitly reversed
order). Localize the delta after consoleRoutes({vpsId:402,required:true}) to
**only console.402.feed min1→0**. Keep required:true/page min1/max40, token1/1,
feed max1200/full strict body/query/method/path/session/response, no-password
inputs0/0, assets0/80, all ordering/state and every other scenario unchanged.
No shared consoleRoutes option/implementation, product/helper/spec/polling
change or minimum waiver elsewhere. All current7601 host-budget/typed boot and
other accepted corrections remain intact.

Existing normal Scenario controls, expected1–5s: compare the full owning route
contract so the inverse changes only that minimum; verify zero-feed does not
leave this ID missing, while undispatched page/token remain missing. Dispatch
the normal token/document and verify their counts/obligations, then zero feed
requires no fabricated call. Retain all other missing obligations rather than
forcing a whole-scenario pass. A valid passive feed remains accepted with its
original response; wrong session/keys/fields and exhausted bound still reject
without state/accepted-count changes. Assert user-ops required feed/input minima
remain mandatory and the shared helper is byte-unchanged. Use the existing
fixture asset interface for document delivery, no asset rebuild/browser/XHR probe.
Stop at first new strict discrepancy. No new actual-consumer replay is needed
for a route-cardinality-only correction; whole normal user-core with all four
tests/prerequisites and strict teardown remains required.

### C — established watcher scan-path defect; separate timing limitation

Read-only reconciliation used exactly operation
`a35e0078-4db8-46c1-8a4c-a89067410078`, lead-supplied retained brief/status and
native thread01a23468-433e-7473-9849-6a6b0e2b6375 transcript:
`/home/aither/.local/state/dev-workspaces/codex-homes/vpsfree-cz/sessions/2026/12/02/rollout-2026-12-02T02-39-38-01a23468-433e-7473-9849-6a6b0e2b6375.jsonl`.
Only observation calls/results/chronology were selected, not test-log contents.
Exact atomic metadata came from the supplied packet
`.gems/p5-local-affected-9-0312-ca8288e7a4ad.kvCgIcP1/results/events`.
An architect status-tool read was refused by the ownership guard; lead's retained
status supplies termination02:08:50.206837430Z/completed, not new control authority.

The recipe binds CI_CAPTURE_RESULTS_DIR to packet/results; the existing writer
creates complete records then renames result-*.tmp to result-*.tmp.json **under
results/events**. All112 active watcher scans instead used
`p=Path(packet); p.glob('*event*')`, a nonrecursive packet-root search. All112
scan results exited0 with empty output. None traversed results/events;58 such
scans occurred after the first false event. Their script/id/attempt/input and
Boolean-false predicates were present, but were never applied to these atomic
files. This is a demonstrated observation-path defect, not JSON shape/Boolean
parsing failure, missing producer output or test silence. The swallowed parse
exceptions did not explain these empty wrong-directory enumerations.

Exact retained chronology (UTC):

- `result-20261202-111802-rqkobg.tmp.json`, user-core attempt0/input66214c81/
  Booleanfalse, mtime01:52:45.438954; admin getpv7 false at01:54:18.564407.
- First post-false observation call begins01:52:49.334 and returns01:52:54.616
  (transcript323/326), still using the wrong root; next begins01:53:03.276.
  Its requested1000ms source wait actually reports5.000403898s. The preceding
  and subsequent calls show the same roughly5s floor and intervening model/tool
  overhead. The source remains session10359 throughout.
- Parent false event mtime02:06:24.518216; final empty root scan returns
  02:06:30.020 with source exit1. No escalation call was made. Terminal report
  invocation02:08:36.643, report-tool result02:08:42.692 (transcript710/713),
  lead-supplied terminal delivery approximately02:08:53.

First-false mtime to terminal invocation is951.204046s, to tool result957.253046s,
and to the supplied second-resolution delivery approximately967.56s. These are
distinct observation/report/delivery scopes, not command or parent duration.
The15s first-false requirement was missed entirely; a later terminal report is
not an escalation. Five-second waits alone cannot explain ignoring a completed
event through58 further scans. The terminal attribution to tool waits is therefore
incomplete; preserve both the path defect and actual wait limitation without
relabelling0078 or earlier misses.

Smallest next-watcher arrangement, **for a later lead-authorized operation only**:
keep its ordinary exact-once source session and existing ephemeral observation
tool code. Discover the printed packet once; enumerate only
`(packet/'results'/'events').glob('*.json')`, then read/validate those exact regular
atomic filenames against the assigned script set, attempt0, exact input and
Booleanfalse in the same observation call. Missing directory before producer
startup is pending; a discovered malformed/unreadable file is an observation
limit, not proof of no failure. Do not scan old packets, recurse globally, guess
a filename or add capture/parser/schema instrumentation.

Use one awaited orchestration cell to keep bounded scans recurring without a
model round trip for every empty scan and to call/await the registered escalation
tool immediately on the first validated false. Do not serialize scans behind
the source-output read: at most one source read may be pending independently;
its roughly5s tool floor must not block the scan/report path. Keep the event-scan
active-wait target<=1s, small bounded output and no unrelated read before report.
After escalation continue the same source; at terminal join the pending read,
scan cell and reporting call along with all operation effects. This reuses the
current tools/ephemeral loop, with no helper file/service, framework, runner or
package change, second watcher, rehearsal or new operation under0314.

The existing write_stdin implementation did not honor the requested1s wait;
the next watcher cannot honestly claim that individual source-tool wait target
is met merely by passing1000 again. Decoupling observation removes that wait
from failure-detection latency; it does not change or certify the tool's floor.
Likewise the corrected path alone does not guarantee<=15s: model/tool/report
overhead belongs in that total. The next necessary operation must report measured
event-mtime/discovery/report acceptance/delivery scopes separately and disclose
any miss. If the assigned tool interface cannot sustain independent bounded
scans and immediate same-cell report, return that precise limitation to lead
before launch rather than asserting compliance or starting a monitoring project.

### Batch acceptance, recovery and release

A/B are independent source boundaries; lead assigns owners/predecessors and
sequences the sole shared-test window. C changes only a future watcher brief/
tool arrangement after lead acceptance. No current source/shared/runtime/control
action follows. Progress response browser-contract-closure: user-core's remaining
failure is an unsupported passive obligation relative to its page-navigation
guarantee; admin now reaches the next real top-level renderer, so its cheap check
executes that actual branch instead of a handwritten response subset. Progress
response completed-failure-escalation remains open with a demonstrated wrong-path
cause and explicit timing limitation; no confidence replay is proposed.

No persisted data/schema/migration, production behavior, rollout/compatibility or
KB-visible change. Recovery is an owning fixture/test revert and preserved
failed evidence; it does not authorize session/utility cleanup. Ordinary coherent
history, quick checks, independent review and preparation precede lead-owned
whole-script qualification. Current networking pass and six other successful
scripts retain0078 scope only, with no automatic cross-input reuse. All19,
hosted/KB and remaining10 obligations remain unchanged. Only bounded reads,
peer clarification and this design edit were performed. Final reporting joins
all own effects and releases design capacity; no automatic successor.

## Current0319 — sufficient private page-check warning disposition

Architect0 reconfirmed current session, absent identity environment pair and
fresh roster revision42: retained gpt-6-astra/xhigh/design/workspace_write.
Prior0314 effects were closed; applicable workspace/repository procedures and
documentation/handoff skills apply. Only this existing design is writable.
This amendment leaves every0314 A/B source contract and assertion unchanged.
Lead independently replaced0318's success-only shared gate with the frozen0317
shared prefix for0320; that scheduling decision does not pass0317. No source,
shared, Git, preparation or execution authority follows from this brief.

### Established warning boundary

Read and hash-checked only0317 final receipt23b58a08/13931/0400, its exact sealed
private checker/inputs/command and bounded warning, plus immediate pagination/
bootstrap policy and the existing0311 setup.0317 is still Node1/PHP0, overall
INCOMPLETE: first EN render produced two actual serialized GET200 responses and
passed typed/1473-byte DOM assertions; stderr then failed. Normal update, second
EN render and both CS renders were not run. Empty runtime warnings[] did not
cover the earlier bootstrap diagnostic. No native0078 cause inference follows.

The immutable product's `lib/pagination.lib.php:151` declares
`System::__construct(mixed $resourceList, \HaveAPI\Client\Action $action = null,
array $options = [])`. PHP8.4.28 emits the retained implicit-nullability
E_DEPRECATED while compiling this included library. The checker loads it before
its custom handler; the product's actual `public/index.php:42` also includes the
library during ordinary bootstrap, before page dispatch. This is a pre-existing
product compatibility diagnostic, not evidence that the new template row/count
contract failed. Its removal is not necessary to check that contract; this
package neither repairs nor declares the product diagnostic resolved.

Policy evidence distinguishes the module default from this mock application:
`nixos/modules/vpsadmin/webui.nix:90` defaults to
`E_ALL & ~E_NOTICE & ~E_STRICT & ~E_DEPRECATED`, and line241 supplies the selected
value to PHP-FPM; lines226–228 enable logging/capture. However the actual owning
`tests/configs/nixos/webui-mock.nix:52` explicitly selects **E_ALL**. The inspected
product entrypoint contains no custom warning-to-exception handler.0317's CLI
also selects E_ALL but adds display_errors=stderr and demands empty stderr.
Do not copy the quieter module default, infer runtime FPM log contents, disable
display/logging, or change the mock/application policy to make this check pass.

Read identities: product pagination SHA
`7f96a23eab87f0906699a4484d6067a456da77290749c7c72b2b614de10987ff`,
entrypoint `319ea199749164e2b7f2dc61cd5807d7e47a9d5f3171fa4823fce0d47e37f7ef`,
owning module `4ba73a290b6b2f5a723ec3f02f55c71fcc2e3f3d979d70a960da9b382a7e340b`,
mock configuration `d3752b47dc51f01a14d0cd69b9a023814bc1d0f3b28895e3610f566827f20a6c`.
These are source-policy reads, not a fresh Nix evaluation or guest audit.

### Minimal successor private-check package, pending lead allocation

Owner4 may receive a new private sibling of0317's existing checker, frozen
overlay and inputs; keep all original0317 files/results immutable. No live
source/shared file ownership is needed. Retain the exact0077 suite/product/PHP,
0317 admin candidate2ccd6682 and frozen shared11cafa97 overlay, regardless of
0320's separate live shared append. Preserve the existing Request.send transport,
PHP setup/load order/strict handler, E_ALL and display_errors=stderr unchanged.

Change only the private CJS empty-stderr expectation to exact equality with
**one** complete known diagnostic line per PHP process, including its final
newline, exact class/method/parameter/message, immutable product path and151:

```text
Deprecated: Pagination\System::__construct(): Implicitly marking parameter $action as nullable is deprecated, the explicit nullable type must be used instead in /nix/store/lv96w0891kc25lgrjwdwfgjswfk2iy44-vpsadmin-webui/lib/pagination.lib.php on line 151
```

The expected literal comes from the sealed0317 observation and verified source;
never derive it from a new child's actual stderr. No regex, substring removal,
trimming, category-wide exemption or general allowlist. Zero, two, changed or
additional stderr lines all fail. Keep the existing child stderr in the receipt;
add a small explicit known-bootstrap-deprecation count (one per completed child,
four only if all four renders complete). Report zero **unexpected** diagnostics
and zero runtime warnings, never zero total warnings. This is an explicit,
single pre-existing compile-diagnostic exception requiring lead disposition,
not an assertion that the original empty-stderr check passed.

All E_ALL categories remain enabled during bootstrap. Every other bootstrap
notice/warning/deprecation/error fails exact stderr equality or process/result
checks. Once the existing handler is installed, every handled severity still
records and throws, including this E_DEPRECATED if encountered during the page;
runtime warnings[] must remain empty. Fatal/parse/process errors retain their
nonzero/result checks. No product/helper/handler reordering, omitted dependency,
suppression or source compatibility fix is part of this package.

Execute only after lead allocation: inspect the minimal private delta and syntax,
then ONE existing actual page batch, cached estimate5–15s. Preserve four real
renders (initial and normal-update return for EN/CS), eight actual Client GETs,
two existing update dispatches, all ten accepted dispatches, exact query/body/
role/language/order, typed lists/count1, DOM rows/indicators/links, unchanged state,
zero extra fetch/rejection and original finite counts. Do not replay the already
passing focused Scenario group. First unexpected diagnostic or any descriptor,
request, type, state, count or DOM discrepancy stops the batch with its original
exit and joined children; no exception expansion, repair/retry or later-branch
audit. If it exceeds the estimate, report the actual duration;60s is the bounded
planning ceiling, not authority to terminate a child or manufacture failure.

Preserve safe private evidence (0700 parent/0400 final receipt) and original
0317 failure. This completes only the planned local renderer/Client contract if
it passes; PHP-FPM/HTTP/browser behavior and whole admin-cluster qualification
remain required through ordinary review/preparation and later lead allocation.
There is no production, persisted-state, API, migration, deployment or recovery
change. Recovery is retaining the failed successor and original candidate,
without automatic retry or cleanup. All0078/0317/0318 failures remain unchanged.
Only bounded reads, one routine peer clarification and design authoring occurred;
final report joins own effects and releases design/read capacity.

## Current0330 — current0080 observation and terminal-transition disposition

Architect0 confirmed closed0319 effects/capacity, current bound session and
fresh roster42 with retained gpt-6-astra/xhigh/design/workspace_write; both
identity environment variables were absent. Unchanged full guidance, including
the monitor/documentation/handoff skills, is reused. Only this design is writable.
Owner0329's admin diagnosis is independent and was not reread or duplicated.
0080 remains FAILED8wholePASS/1FAIL, parentfalse/native incomplete/unqualified,
head2b8c7f213ad04f67221433dc5e4b64b43a26eaec/input35498cfb58661aaa78dadbd3e6a51afefc79c7043eab5a41bdb4b2a34863facc.
No retry, remaining10, new operation or runtime authority follows.

Evidence is the exact0080 operation a35e0080-4db8-46c1-8a4c-a89067410080,
lead-supplied registered brief/status, bounded safe atomic metadata under
`.gems/p5-local-affected-9-0327-2b8c7f213ad0.KEyojAkV/results/events`, and only
observation tool interfaces/calls/results/chronology in the utility transcript
`/home/aither/.local/state/dev-workspaces/codex-homes/vpsfree-cz/sessions/2026/12/02/rollout-2026-12-02T04-54-52-01a234e4-12c7-75f3-868a-584ced08e5d6.jsonl`.
No native product log/capture, raw request, source/shared file, old0078 transcript
or whole transcript copy/hash was used. Source42395's output was projected only
for session/exit/wait metadata; its test-log contents were not diagnosed.

### Established omissions, distinct from tool timing

All118 event scans used the corrected results/events directory. They checked
regular/nonsymlink entries and parsed JSON, but used iterdir rather than the
declared atomic *.json selection. They printed kind/id/attempt/input/success;
none enforced the required identity/current-input/attempt/Boolean-false predicate
or called escalation in that observation cell. There was no demonstrated JSON
parse/path failure hiding the last false. The final scan explicitly returned it.

The118 scans alternated with118 source reads in separate completed exec cells.
No awaited repeating/concurrent orchestration cell or prelaunch capability
refusal was recorded. Scan-start intervals were13.125–16.220s, median13.951s,
not the<=1s target. The last pre-failure source wait requested1000ms and took
5.000781557s; model/tool gaps also separated scans. The available exec declaration
supports async nested calls, retained promises, awaited timers and yielding;
write_stdin and monitor report were callable. Concurrency was not attempted,
so this evidence establishes omitted required control flow, not an unsupported
concurrency capability or proof that a corrected arrangement meets its budget.

The final scan returned the valid false while source completion was not yet
joined. The watcher then read source output and aggregate receipts and submitted
only a terminal report. Its statement that no escalation was required because
this was the last failure followed by batch events is invalid. Parent proximity
and later source completion do not cancel the first-false reporting obligation.

### Exact retained chronology and measurement limits

Admin `result-20261202-925323-w3ugoj.tmp.json` was independently validated as
script/webui#admin-cluster/attempt0/current input/input.attempt0/Booleanfalse,
mtime_ns1796185354493914712. Parent `result-20261202-925323-z8bjwi.tmp.json`
is parent/webui/current input/Booleanfalse, mtime_ns1796185358990940541.

| Scope | UTC, 2026-12-02 | Seconds after admin event |
| --- | --- | ---: |
| Admin event mtime | 04:22:34.493914712 | 0 |
| Parent event mtime | 04:22:38.990940541 | 4.497 |
| First false scan call, transcript1094 | 04:22:39.176 | 4.682 |
| Scan result exposing both false records,1097 | 04:22:39.447 | 4.953 |
| Next source read,1099 | 04:22:41.966 | 7.472 |
| Source42395 exit1 result,1102 | 04:22:45.290 | 10.796 |
| Aggregate read call,1106 | 04:22:53.636 | 19.142 |
| Terminal report submission,1111 | 04:23:01.961 | 27.467 |
| Runtime terminal event creation | 04:23:07.775819001 | 33.282 |
| Report-tool result,1114 | 04:23:07.886 | 33.392 |

Exact parse/discovery instant was not separately measured: the false became
visible in the scan call/result interval, not at an invented earlier timestamp.
Runtime event79ec0246ccf2bfce59567ee97c97a7d8 was terminal only. Its report reply
still showed delivery pending; later lead status proves accepted delivery to
turn01a234fe-1c52-7f53-9201-19d447a9e259 but exposes no delivery timestamp.
The observer's approximately44.1s is not independently exact here. Report
submission, durable event creation, tool return and lead delivery are different
scopes. The<=15s obligation was already missed before terminal submission;
there was no escalation sample or retrospective compliance. All241 tool calls
have completed outputs, no yielded live cell is retained, source exit1 was
joined, the report was awaited and task completion followed at04:23:11.817.
Lead independently confirms utility termination; no contrary surviving effect
appears in this bounded record.

### Minimal concrete future handoff, no execution under0330

Keep accepted0314C and use one awaited functions.exec cell for the next necessary
lead-authorized exact-once operation. The following is an inline control-flow
outline, not an executable helper or additional verification task. Named scan/
validation steps remain inline code using the existing nested exec_command:

```text
source = await tools.exec_command(exact authorized argv/cwd, bounded yield)
packet = that invocation's printed absolute packet; retain source session
retain at most one tools.write_stdin(source session) promise independently
while true:
    completedBeforeScan = authoritative source-exit state already recorded
    scan = await tools.exec_command(inline bounded read of packet/results/events/*.json)
    parse safe scan result; enforce regular/nonsymlink and exact event predicates
    if first validated script false and escalation not acknowledged:
        await tools.mcp__team_reporting__monitor_operation(
            action=report, slot=escalation, outcome=incomplete,
            exact file/mtime/discovery/submission/status and actual source/work identity)
        retain acknowledgement before any next wait, read or terminal work
    if completedBeforeScan: break
    consume/join any settled source-read promise; retain its exit/output status
    start a new source read only if none is pending and source has not exited
    if source has exited: continue immediately for one final post-exit scan
    await only the remaining <=1s scan interval; never await the source to scan
await every pending source/scan/report effect
read bounded authoritative aggregates; await ordinary terminal report
finish this same cell (use functions.wait only if it actually yielded)
```

The independent read's completion handler only retains status; it must not
start another read or reporting/aggregate work ahead of a detected false.
Do not let the outer cell finish with unawaited promises. A scan begun after
known source completion is mandatory before terminal aggregation, preventing
a final-event race. Last-script false has exactly the same escalation priority;
if source exit is already known, report that accurately and identify remaining
observer work instead of claiming the command is still running. Continue the
same batch after escalation and preserve its original exit.

Validation uses the exact assigned script set, kind=script, numeric attempt0,
current input SHA/input.attempt0 and Boolean result.success===false. Parent
records do not replace script validation. Enumerate only discovered *.json
(including *.tmp.json), never guessed filenames or previous packets. Absent
directory before startup is pending; malformed/unreadable data is an observation
limitation, not a clean scan. Read/validate/report ordering belongs inside the
cell; printing values for a later model decision is insufficient.

The tool's roughly5s empty source-read floor remains explicit and independent
of the<=1s event-scan target. Record eventmtime, scan interval, report submission,
durable acceptance and available delivery evidence separately. Async execution
removes avoidable serialization; it cannot guarantee tool/runtime delivery in
15s. No unsupported capability was demonstrated here, so no new workaround is
justified. If a future declared interface cannot retain concurrent awaited work
and call the report directly, disclose that precise limit before source launch;
the monitor skill's existing lead-owned active-parent fallback is the ordinary
alternative where its tools support the contract, with no second launch/owner
and no concealed relaxation of timing requirements.

This changes only the future watcher handoff/control ordering: no stored helper,
service, framework, runner/schema/parser change, rehearsal or new check. The next
observable milestone is a correctly ordered report on a necessary authorized
run, with honest measurements, not a confidence replay.0330 does not hold0329's
independent admin result. Eight0080 successful scopes retain their actual-input
limits; failed0080/0078 outcomes and all qualification obligations remain.
All bounded reads/design/communications are joined at final handoff; design/read
capacity releases then. No automatic successor, cleanup or lifecycle action.

## Current0331 — sufficient owning node-history fixture correction

Closed0330 effects/capacity, current session and fresh roster42 were verified;
architect0 retains gpt-6-astra/xhigh/design/workspace_write. Unchanged full
workspace/repository guidance and documentation/handoff skills are reused.
Only this design is writable.0330 observation disposition stays closed and
independent. No source/check/runtime authority is supplied by this brief.

Basis: accepted0329 diagnosis
`.gems/p5-0329/diagnosis.json`, SHA
`b938bc85748ba3aaf447501a44ff24f8e96675672edddaa232179881df635a6d`
(15364bytes/0400), verified before reading.0080 admin executed10 tests:
9PASS/1FAIL/1notrun, first failure spec751 expecting displayed node origin,
before the remaining interval/detail assertions in test736. Templates635 and
evidence-layout676 passed. Teardown0reject/17missing is separate. Native DOM,
HTTP/request/PHP and backend/scheduling causes remain unknown; no native log or
capture was reread. Whole0080 remains8PASS/1FAIL/native incomplete/unqualified.

Current head2b8c7f213ad04f67221433dc5e4b64b43a26eaec/tree1f252e00,
0079 input35498cfb58661aaa78dadbd3e6a51afefc79c7043eab5a41bdb4b2a34863facc,
suite `/nix/store/bzji5gmkz6lb4hr1nmm2rkanpwmvyy7p-webui-prepared-suite`,
product `/nix/store/lv96w0891kc25lgrjwdwfgjswfk2iy44-vpsadmin-webui`,
PHP `/nix/store/cc1v0h3rik5qjx5nbjkkqrjxyzd3qznn-php-with-extensions-8.4.28`
are the fixed dependency boundary. Old0322 checks supply an existing seam, not
node-history proof or permission to use their old0077 metadata/input.

### One implementer4 source/private package, pending lead allocation

Only tracked edit:
`tests/playwright/webui/lib/mock/scenarios/admin-cluster.cjs`, predecessor SHA
`2ccd6682459db4e82eb7e6d596c8817662596b1a748601f2603922a5f649fb2b`
(27884bytes/0644). Change exactly these values in the existing declarations173–174:

- reported601.source: `node` to `node_report`;
- reconstructed602.source: `reconstructed` to `reconstructed_node_status`;
- reconstructed602: explicitly override inherited `effective_at` with `null`,
  alongside its existing null booted_at and nonnull observation bounds.

Scope the inverse to these declarations; it must recover the full exact
predecessor bytes, not perform a global string replacement. Preserve IDs,
resourceRow metadata, source row order, boot ID/releases, confidence exact/inferred,
current flags, evidence603 association versus null, parameter rows, timestamps
and every other field. In particular retain observed_after2026-10-01T11:00:00Z,
observed_before/stamp2026-11-01T12:00:00Z and reported effective_at=stamp.
No route/action/schema/descriptor/Client/product/helper/spec/timeout/minimum
change. Existing read route method/query/order/header behavior and min1/max100
remain; the private check must not imply that these GET routes acquired new
authorization guards. No shared-test group is needed: the unchanged authored
test736 and actual consumer assertions are the regression. Shared predecessor
`55923ad043de422519f785a4c0df5955d126ea3e0dcc733249523ab02e50e212`
(279293bytes) remains unedited/unimported from a moving registry.

Actual current captured admin EN/CS descriptors already declare history index
(alias list, object_list/kernel_histories) and event show (alias find,
object/node_kernel_event). Both source fields permit only node_report and
reconstructed_node_status; confidence permits exact/inferred/incomplete.
effective_at and observed_after are nullable Datetime, observed_before is
nonnull Datetime; event.node is Resource(node), and event.node_kernel_evidence
is nullable Resource(node_kernel_evidence). Existing owning action selection
retains their real Show/List descriptors. No capture/preparation/metadata fix
is required.0329 binds the captures; immediate scoped reads confirmed the same
EN/CS fields and related node/evidence/parameter/error actions.

Product functions.lib.php1316 maps protocol source values to visible node and
reconstructed. forms/node.forms.php612 chooses nonnull effective_at before the
observed interval; nulling it only on reconstructed602 reaches the existing
inferred interval. These are source contradictions, not recovered native data.
The synthetic timestamps/provenance satisfy the existing test's intent without
changing displayed expectations or establishing real backend evidence.

### ONE existing actual page-consumer batch

Use a private successor of0322's actual-product/session/HaveAPI/XTemplate and
Request.send IPC seam, with a frozen candidate factory overlay and immutable0079
other suite dependencies. Preserve old0322 artifacts. Select descriptions through
the existing metadata selector with the owning role actions and actual0079
captures; no handcrafted descriptor or moving source registry. Add only the
necessary actual `forms/node.forms.php` dependency to that setup and execute
unmodified `pages/page_node.php` for the finite cases below. Capture actual
XTemplate title/table/**main.perex** blocks so error branches are asserted too;
do not replace renderer functions with a copied field walk or fake HTML.

Each locale gets a fresh normal Scenario. Use its synthetic admin session and
Bearer fixture-access-1, UTC, and actual Accept-Language for that profile. All
calls below are GET, raw-empty body, exact existing path/query and normal200
responses through Scenario; any extra request fails. Query strings are actual
Client serialization, not checker-generated substitutes. The member control
uses the normal owning user profile/session (is_admin=false), with zero calls.

| Actual page case, in authored order | Expected normal dispatch sequence |
| --- | --- |
| admin node13/kernel_history | node.13, node.kernel-history |
| admin node13/kernel_boot_evidence/event601 | node.13, kernel.event.601, kernel.evidence, kernel.parameters, kernel.errors |
| admin node13/kernel_boot_evidence/event602 | node.13, kernel.event.602 |
| admin node23/kernel_boot_evidence/event601 | node.23, kernel.event.601; then local scope denial |
| member node13/kernel_boot_evidence/event601 | no API request; local admin-page denial |

Run all five EN cases (11GETs), then only the three positive CS cases (9GETs).
Both captured locales exercise history/event/evidence decoding; the node/role
guard controls are locale-independent and need no extra cross-product. Thus
ONE planned batch is eight renders/20actualGETs, not an observed0329 count or
a new source cardinality requirement. Within EN expect node.13=3, node.23=1,
history=1, event601=2, event602=1, evidence/parameters/errors each1; CS is the
same positive subset with no node23 and event601=1. Preserve all unrelated
missing obligations; do not prime the full scenario to pass.

Exact paths are existing /v7.0/nodes/13 (or23), /v7.0/nodes/13/kernel_history,
/v7.0/node_kernel_events/601 (or602), /v7.0/node_kernel_evidences/603,
/v7.0/node_kernel_parameters and /v7.0/node_kernel_evidence_errors. Node/event/
evidence shows have empty queries. History has only kernel_history[limit]=500.
Parameter/error lists have their respective namespace's node=13,
node_kernel_evidence=603, source=event, limit=1000; no from_id/includes/count
or other query. Three parameter rows and zero errors end the actual existing
node_evidence_component_rows paginator after one request each. Assert normal
response namespaces/layouts, numeric IDs/counts/positions, Boolean current,
nullable typed dates/values and actual Resource associations, then let the real
Client/render path consume them. No extra scalar *_id field, association fetch,
new route or metadata workaround: reported601's real evidence-ID accessor is
an explicit first-gap proof obligation, not established by its handwritten row.

Required meaningful rendered assertions, limited to this same test:

- History: two real rows601/602 in fixture order; the six authored headings;
  node/exact and reconstructed/inferred origins/precision, real kernel cells,
  and boot-evidence links with node13/event IDs and existing documentation ID.
  Reported row renders its effective time; reconstructed visible label starts
  with after and lacks before. Its tabindex0/aria-describedby identifies the
  actual nested tooltip with role=tooltip and node-time-detail numeric ID;
  tooltip contains the real open-left/closed-right interval sentence. Test the
  visible span text excluding the nested tooltip, not a copied date renderer.
- Reported detail: Boot evidence title/table, node/exact, existing boot and
  evidence timestamps/revisions; real command-line code and parameter table.
  Derive expected ordered parameter names from that rendered synthetic command
  line as the browser does, checking root/quiet/console, nullable quiet value
  rendered as '-', and no collection-error table for the empty error list.
- Reconstructed detail: reconstructed/inferred summary and the existing
  Detailed evidence unavailable/perex explanation; no parameter/evidence fetch
  or command-line table. Wrong-node detail: Access forbidden/does not belong to
  this Node and no evidence/parameter fetch. Member: Access forbidden/available
  only to administrators with zero API calls. These prove local UI decisions,
  not API authorization or tenant isolation.

Check state unchanged, exact ordered route counts, zero rejects/extra fetches,
and strict typed/serialization/render success. Retain the exact0319/0322 E_ALL,
display_errors=stderr and runtime throwing-handler policy. Each completed PHP
child must have exactly the one sealed pagination bootstrap diagnostic literal,
unchanged path/line/newline; account eight known deprecations only if eight
children complete, zero unexpected diagnostics/runtime warnings, never zero
total warnings. No exception expansion or warning suppression for node forms.
CS here covers captured metadata decoding; the unchanged0322 gettext setup is
not new Czech translation coverage. Hover/focus visibility, overflow/intersection
geometry, navigation/HTTP/PHP-FPM and login/logout remain browser obligations.

### Checks, stopping condition and release

One complete owner4 allocation covers scoped three-field source edit, exact
inverse/mode/whitespace and necessary source/private-check syntax, followed by
the ONE batch above, cached estimate5–15s. No unchanged143Node/18consumer/parser,
template check or new shared unit group replay. First new diagnostic, descriptor,
request, association, type, count, state or render gap stops with original exit
and joined children; preserve the candidate/evidence and return the gap without
repair, retry or expansion. Time estimate is not termination authority.

Record exact candidate/private checker/input identities, command/exit/duration,
safe per-case counts/assertions, known versus unexpected diagnostics and joined
effects in the owner's existing private evidence (0700 parent/0400 final receipt).
No raw native requests/tokens/DOM retention or native-cause claim. Frozen overlays
make this independent of unrelated work; lead allocates the sole factory window,
with no shared-source window. Releasing this sufficient design is not execution
approval. Whole admin-cluster test736 including browser interaction, remaining
test848 and strict teardown still require ordinary current review/preparation
and later whole-script qualification; eight prior passes do not automatically
qualify changed inputs. All19/hosted/KB obligations remain unchanged.

Compatibility is fixture-only: no product/API/persisted schema, migration or
deployment change. Recovery is an exact owning factory revert with failed
receipts retained, not automatic rollback/retry/cleanup. All earlier failures
remain recorded. Only bounded source/metadata/seam reads, routine peer messages
and this design edit occurred; final reporting joins own effects and releases
design/read capacity. No automatic successor or lifecycle action.

## Current0338 — retained0082 scan-command failure and effects disposition

Closed0331/0330 effects and capacity, current session and fresh roster42 were
verified; architect0 retains gpt-6-astra/xhigh/design/workspace_write. Unchanged
full guidance applies. Only this design is writable;0337 admin diagnosis is
independent and was received without duplicate investigation. No runtime,
monitor/control, source/shared or cleanup authority is supplied here.

Evidence is restricted to operation a35e0082-4db8-46c1-8a4c-a89067410082,
its supplied brief/status, safe admin atomic metadata in packet
`.gems/p5-local-affected-9-0335-aec1734b7f51.zIOD1JKc`, and observation tool
calls/results/chronology in the exact transcript
`/home/aither/.local/state/dev-workspaces/codex-homes/vpsfree-cz/sessions/2026/12/02/rollout-2026-12-02T06-32-10-01a2353d-27ca-7f32-a2d3-64caeb5481f1.jsonl`.
No native product log/requests/DOM, other transcript, whole transcript copy/hash
or source diagnosis was used.0082 remains8wholePASS/1adminFAIL, parentfalse,
native incomplete, and immutable monitor outcome INCOMPLETE. Reported command
approximately1650s is not a speedup or first-failure latency measurement.

### First sufficient failure and control consequences

Transcript29/call_d4b897e4ea5b4019907be808f1707628 starts the single awaited
orchestration, yielding g365:3 at31. Its JS source line15 constructs
`cmd: "python3 -c " + JSON.stringify(py)`. The multiline Python string contains
newlines, but JSON serialization encodes them as backslash+n inside double
quotes. Bash does not decode those sequences to line feeds. The first actual
CommandExecution at33,05:32:56.137UTC, process_id84953, retains the complete
emitted shell argv. Its decisive prefix is literally:

```text
python3 -c "import os,json,glob,stat,time\np=\"/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-ci-test-performance/vpsadmin/.gems/p5-local-affected-9-0335-aec1734b7f51.zIOD1JKc/operation.log\"\nbase=os.path.dirname(p) if p else None\n
```

Python receives a backslash outside a string on its first source line and exits1:
`SyntaxError: unexpected character after line continuation character`. This is
an exact quoting/serialization defect, not unsupported async tooling. The
aggregate command at1462 repeats the same JSON-as-shell-quoting error.

The loop's JS line19 ignores scanResult.exit_code, tries JSON.parse on error
output, appends "invalid scan output", leaves records=[] and continues.
Tool exceptions and scanner errors likewise only accumulate limitations; they
do not enter the escalation branch. All1350 scanner CommandExecution records
are failed/exit1, first33 through last1461. Thus no valid false ever reaches
the same-cell predicate/report. Recording limitations is not fail-fast error
reporting. The terminal expression also incorrectly chooses failed whenever
exit is known, despite broken observation; the later durable INCOMPLETE outcome
correctly retains that evidence limit. No old failure is relabelled.

The original cell did use an independent source-read promise and timer loop,
unlike0080. At most one read is retained; .then only returns its result, and
both completion polls/final join consume it. However session is overwritten
with each read's session_id, including the terminal result where that field is
absent. The stable original source handle is consequently lost from displayed
completion. Python code is also constructed once from the first packet value;
future code must wait for the real printed path before constructing the scan,
never freeze an unavailable value or guess a packet. In this0082 invocation the
first emitted scan already contains the correct printed packet.

Final failed scan1461 follows source completion1460, so a post-exit scan was
attempted but did not validate anything. maxInterval1365 measured scan
completion-to-completion and delayed one second after completion, not the
required scan-start metric. Source wait flooring is not the demonstrated cause
of these invalid scans. The long gap before retrieval of the ended cell does
not stop its awaited loop; no unproved provider/tool explanation is assigned.

### Safe original/continued effects inventory

| Work | Retained completion evidence |
| --- | --- |
| Source, launched once inside g365:3 | CommandExecution1460, id exec-e10b8458-f44d-4b4b-84bd-63053a0a263a, process_id86076, failed/exit1 at05:59:28.609; duration1593.626311695s |
| Original source-read promises | Only inside29, at most one retained; settled results consumed and final pending reference awaited before aggregate/report. Individual callback count and original returned session_id are not separately recorded |
|1350 scans | Every native CommandExecution is failed/exit1; first33/process84953, last1461/process55407 at05:59:29.006; no retained active scan session |
| Original aggregate read |1462/process14484, failed/exit1 at05:59:29.200, awaited |
| Original terminal report |1463/exec-bdb8ecf7-dc29-4ac7-a030-349e8eb22459, returned isError/unconfirmed05:59:33.500; awaited, not a durable outcome |
| Original orchestration cell | g365:3 has20 exact functions.wait calls; last1465/result1467 reports Script completed at06:17:56.951; no second yielded cell |
| Continued status/report attempts | status1473 completed; terminal1478 returned unconfirmed; wrong tool namespace1481/result1483 throws TypeError before an MCP call; status1487 completed with no events |
| Later bounded packet reads | aggregate1494/process42172 exit0; event1499/process66564 exit0; both completed/awaited |
| Accepted escalation |1502 call/1504 nested result/1505 outer result; event34b624a143fb9d2cb00056ad910ee2b0, awaited |
| Accepted terminal |1507 call/1509 nested result/1510 outer result; eventc2f2732eb1ef2c8f6e1bd3c4bb9cefaa, awaited |

All11 outer exec and20 wait calls have completed outputs. All1355 native command
records account for guide read, source,1350 scans, failed aggregate and two later
reads. All six MCP calls returned (two statuses, two unconfirmed terminals,
accepted escalation and terminal); the wrong-name TypeError created no MCP
operation. Task completion is06:20:05.239; lead status independently proves
utility termination06:20:09.561297706 and both deliveries accepted. The initial
guide command is22/process10736/exit0; tool discovery25 completed without a
child. Source output was projected only for identity/exit metadata.

Native metadata safely identifies **process_id86076**; this is not a claim that
the unprinted initial exec return's session_id was independently recovered.
The ended cell's output lacks that field after the overwrite. There is no
evidence of an active original/continued promise, command or report; joining is
supported by code ordering, command completions and completed cells, not by idle
status alone. Per-poll identifiers/count and the precise isolate-finish instant
before its completion retrieval are unavailable. This inventory supports the
lead's external-effects disposition; it neither invokes resolve nor repairs
the immutable observation failure. The first two report failures expose no
definitive rejection cause; do not infer one from payload size or timing.

### Timing scopes, all UTC on2026-12-02

Exact admin event `result-20261202-1529676-sxl6y8.tmp.json` was independently
validated as script/webui#admin-cluster/attempt0/input.attempt0/current
SHA57d417fc96b95a57057b8743bae0e4ade491acf437348896ac6f6be45643273a/
Booleanfalse, mtime_ns1796190643639438208 =05:50:43.639438208.

| Scope | Time | Seconds after event |
| --- | --- | ---: |
| Source exit metadata |05:59:28.609|524.970|
| First successful later event-scan call/result |06:19:26.699–26.962|1723.060–1723.323|
| Escalation submission |06:19:35.253|1731.614|
| Durable escalation creation |06:19:41.196108543|1737.556670335|
| Escalation outer tool return |06:19:41.291|1737.652|
| Terminal submission |06:19:52.742|1749.103|
| Durable terminal creation |06:19:58.970810508|1755.331372300|
| Terminal outer tool return |06:19:59.066|1755.427|

Actual discovery is bounded by the later scan call/result, not separately
timestamped. Original-cell falseReported=false confirms no earlier successful
same-cell validation. Escalation reply showed delivery pending; terminal reply
showed escalation accepted and terminal pending. Supplied later status shows
both accepted into leadturn01a23568-ce85-7c63-80c3-70e38e8f46a5, without exact
delivery timestamps. Observer06:19:51 stays reported rather than exact evidence.
Any elapsedMillis0 is not latency evidence. All0082/0080/0078 misses remain.

### Smallest corrected command and fail-fast disposition

Retain0330's one-cell/source-continuation ordering. Build Python with actual LF
characters, pass the exact discovered packet as argv, and POSIX-quote the whole
Python program as one shell argument; JSON.stringify is not shell escaping:

```js
const shellQuote = s => "'" + s.replaceAll("'", "'\"'\"'") + "'";
// scanPython contains actual newlines and reads packetDir from sys.argv[1].
const scanCmd = "python3 -c " + shellQuote(scanPython) + " " + shellQuote(packetDir);
```

Keep this short construction inline in the authorized observation cell. No
stored scanner/helper/service or alternative runner. Parse the real printed
operation.log first, derive its parent packet once, and check the exact supplied
prefix/boundary; then build the scanner. Preserve sourceSession from the launch
as a stable identity; a terminal read without session_id must not erase it.
Emit a compact safe launch identity before yielding so later inventory need
not reconstruct it from output tails. Do not copy native source-output tails
into reporting evidence.

After awaiting each scan, inspect authoritative tool completion/exit before JSON.
Nonzero exit, unexpected running scan handle, truncated/malformed output,
invalid result shape, nonempty scanner errors, duplicate/wrong-input/extra event
or failed type predicate is an observation failure. Immediately await the one
registered escalation in the SAME cell before any new wait/source read/aggregate
work. Retain the first bounded safe error and a count, not an unbounded repeated
error array. A valid scriptfalse uses this same priority path. Validate complete
script/parent identities and types before adding to the seen map; printing or
silently skipping invalid records is insufficient. Mark a report acknowledged
only after checking its actual receipt, not merely after awaiting an isError
result. Uncertain submission uses existing status/exact unchanged retry rules.

After the first scanner failure, disable further identical broken scans; do
not spend the batch repeating a known invalid command or repair it in flight.
Continue and join the same original full source, preserving exit and ordinary
cleanup; no failure/elapsed-time kill or relaunch. Observation remains incomplete,
including an unavailable valid post-exit scan. After source effects join, retain
bounded authoritative aggregate evidence if readable and report terminal
INCOMPLETE, not failed/passed selected solely by source exit. Since the operation
has one escalation slot, later information belongs in terminal accounting;
do not invent a second escalation or overwrite an acknowledged report.

Record scan-start time before the tool call and wait only the remaining active
one-second interval after it completes. Tool/report overhead remains measured,
not guaranteed; one-second scan target and15s total event-to-report/delivery
requirement are separate. No new capability gap or policy reconfiguration is
justified by this evidence.

### ONE proposed UNRUN scan-only boundary check

Lead may allocate one implementer a bounded exact-command check before a future
necessary batch. Execute the corrected **same** shell command construction once
against only the retained0082 packet/results/events safe metadata, with its exact
input/required IDs. No source launch, browser/VM, monitor call, modified event,
native log/private capture, loop or timing rehearsal. Require scanexit0, complete
parseable safe projection, all nine unique script identities plus parent, strict
Booleanfalse recognition of the exact admin file/mtime and no observations from
other packets. This resolves the demonstrated JS→shell→Python newline boundary;
Python compilation alone would not test that boundary.

In that one bounded check, use a local in-memory report recorder around the same
result-handling branch: the real successful false result selects report first;
one synthetic nonzero result and one malformed-JSON result each select exactly
one observation-error report before a recorded next-wait/read marker, latch
observation failure and prevent another scan. This creates no live monitor event
and proves no delivery timing. Keep controls inline, no general mock framework
or permanent shared test. Expected cached1–5s, stop on first command/control
discrepancy and report it without repair/retry. Syntax/receipt can be inspected
within that allocation;0338 itself executes none of these checks.

Use the unchanged successful exact command in the later lead-owned handoff,
parameterizing only its printed current packet/input rather than reauthoring
quoting. Preserve exact check/command/result identity in existing safe evidence.
This is the narrow prerequisite supported by an observed failure, not another
monitoring campaign.0337 may proceed independently. No production/source,
persisted schema, migration or deployment changes; recovery retains failed
receipts and joins effects without automatic cleanup. All own bounded reads,
design and messages join at final handoff; design/read capacity releases then.

## Current0339 — maintenance readback and actual logbox transition

Sufficient design for one implementer4 package, subject to lead allocation;
all checks below are **UNRUN**. Prior0338 reporting cell completed and the lead
accepted/closed its effects; its external-effects resolution does not change
0082's INCOMPLETE observation or failed native outcome. Current session and
fresh roster42 confirm retained architect0/thread01a228c9-d801-7d83-9a1e-d8d280ae0ed4,
gpt-6-astra/xhigh/design/workspace_write; both identity environment variables
are absent. Full applicable guidance was refreshed, without reconfiguration.
Only this design document is writable under0339. Owner0's0340 scanner proof
is independent and supplies no source/runtime authority here.

### Evidence, boundary and necessary shared interface

Verified the exact accepted0337 safe diagnosis at
`R/.gems/p5-0337/diagnosis.json`: SHA256
`acdb2f82ca46b0b21f1778965de18dd1b78a595453a370197ab3882f6201fef7`,
17403 bytes, regular nonsymlink0400 in0700 parent. No native log or capture
was reopened. At0082/input57d417fc, admin has10PASS/1FAIL; former node-history
test736 passes. Last test848 reaches ON feedback865, then OFF actionLink869
times out. Actual DOM, status, requests and cause remain unknown; independent
strict teardown is0reject/11missing, one omitted identity unknown. Whole0082
remains8PASS/1FAIL/nativeincomplete, with no import into remaining10.

The immediate source contradiction is sufficient: owning admin factory40/160–161
stores and toggles `state.maintenance`, but `withSession`102 returns constant
false. Product public/index.php125 rereads cluster.show and330–335 passes its
Boolean to XTemplate.logbox493–542. Real template102–106 exposes the OFF action
only when true. The normal mutation at page_cluster.php905–930 can issue ON
feedback while the following header still receives false. This establishes a
fixture readback defect, not the native timeout's recovered cause.

The present composition cannot preserve the contract with an owning shadow
route. withSession178 appends its unconditional session.cluster after owning
routes, with no cluster-response option. Scenario94–95 forbids duplicate IDs;
dispatch120–150 tries the next candidate after any match/maximum failure.
A differently named shadow can therefore fall through to the static route and
double the400-read allowance. Do not duplicate the route, wrap the factory
twice, change the registry or infer behavior from a generic state field.

Minimal compatible extension: an optional `session.maintenanceLock` **function
returning a Boolean**, supplied only by admin-cluster as
`() => state.maintenance`. withSession validates that a supplied value is a
function. For that opt-in only, the existing session.cluster response invokes
it at request time, requires an actual Boolean (no coercion), and substitutes
only `cluster.maintenance_lock`. Keep the old static response object for absent
configuration. Retain `maintenance_lock_reason: null` and the complete existing
ok envelope. No general cluster-response hook or callback request/policy access.
The callback must remain a pure read of the owning per-instance state.

Retain the single session.cluster ID, GET path, exact empty query/null-body
matching, identityFor matcher including existing token forms, route position,
min0/max400 and accounting. Identity/query/body/count validation precedes the
callback through unchanged Scenario dispatch. Preserve all mutation declarations:
ON/OFF each1..1, admin header, strict submitted body, OFF after maintenance.on,
their existing state assignments and `{cluster:{}}` responses. No reason-state
field, token policy, metadata, spec, product, Client, timeout or minimum change.
Other scenarios opt out and retain their prior static response. Member reads
inside admin-cluster retain the shared authenticated-read contract; the actual
logbox still controls admin-link visibility through isAdmin.

### One implementation package and immutable dependencies

Lead allocates implementer4 the three named source paths together, including
the necessary shared session/test window;0339 grants no edits or execution.
Paths below are relative to R; all current predecessors are0644:

| File | Exact predecessor SHA256 / bytes | Permitted change |
| --- | --- | --- |
| tests/playwright/webui/lib/mock/scenarios/admin-cluster.cjs | 66dbcce4cba3ade527aaa6a9297f10ebfcc2488c0045148d25e280fa212e5194 /27923 | Add only the owning session.maintenanceLock callback. |
| tests/playwright/webui/lib/mock/session.cjs | be0a0d5d3ab572ad240803ead2c42e2378248ff72d3d547c924bbfebff98a05b /11437 | Validate the optional function and project its Boolean through the existing single response. |
| tests/playwright/webui/lib/mock-session.test.cjs | 55923ad043de422519f785a4c0df5955d126ea3e0dcc733249523ab02e50e212 /279293 | Extend only the existing shared-PHP-session regression described below; preserve every other test. |

Use reviewed HEADaec1734b7f51deccc2266bc45d516db005ef07c8/tree9ce7616eee4957207d539603153b50c3a3c62da5
as supplied provenance. Freeze candidate factory/session/test bytes in the
owner's private overlay; all other dependencies come from current0081
`/nix/store/6i2fpqz14rhxfllpa9q4scr29plqr1b2-webui-prepared-suite`, including
Scenario, metadata projector/captures, accounts, HTTP envelopes, auth views and
factory dependencies. No moving registry/import or old0079 input reuse.
Current input is57d417fc96b95a57057b8743bae0e4ade491acf437348896ac6f6be45643273a;
current-output d2cd67b1f8ea3edcb3e8dc8e30e12900571cea05c4f8e1949c57f6c42a937751
and runtime-inputs994454f58597e9e62ef58e6c1306d7cc8a993d98365382070fd9d2b8e4882439
describe the predecessor, not a newly qualified candidate.

Private seam origin is sealed0332 page-check.php
`b5417d034c4b16cfbf04cb52e3ec45515543bf62b180049ab7917bee6f18fdad` and page-check.cjs
`6f96deaf6dcf3f68507370207aa9b02778844f6e35644d0ca82498bfd5f1c8a6`.
Adapt copies only. Keep product
`/nix/store/lv96w0891kc25lgrjwdwfgjswfk2iy44-vpsadmin-webui`, PHP
`/nix/store/cc1v0h3rik5qjx5nbjkkqrjxyzd3qznn-php-with-extensions-8.4.28`,
Nodegrckd44hm0r9lyyjwhw44nydki0k88sw, TZ=UTC and both existing p0dm locale
archives. Current suite/product-source resolves to existing x89bjj5v4j4pxjab41d0x9lg9i5sshbm
auth source. Keep originals and failed receipts immutable.

Actual EN/CS descriptions already declare authenticated cluster.show as
GET/v7.0/cluster, object output namespacecluster, nonnullable Boolean
maintenance_lock; set_maintenance is POST/v7.0/cluster/set_maintenance, hash
input namespacecluster, required Boolean lock, optional String reason, empty
object output namespacecluster. SharedActions supplies show; owning admin
supplies set_maintenance. Assert projected descriptors equal current captures.
The existing reason response remains null although its descriptor says String;
do not invent a new typed-reason guarantee or change it in this Boolean fix.
Any actual decoder failure is a first gap, not permission for a workaround.

### Necessary focused regression and ONE actual-consumer batch

Extend the existing test named `shared PHP session reads authored row references
and emits valid transport envelopes` (currently93–115), rather than append a
parallel maintenance framework/group. Preserve its default session success.
Add only shared-extension obligations: a callback is evaluated on each accepted
read after definition construction, returns the changed Boolean, and leaves a
separate default instance false; one session.cluster retains min0/max400 and no
duplicate route. Missing/undeclared identity, extra query or nonnull body must
reject before invoking it, with unchanged accepted counts/state. Reject a
nonfunction option at construction and a non-Boolean callback result at response,
preserving normal Scenario response-failure accounting (selection increments
its count before response validation). Do not coerce a truthy string or invent
zero-count semantics for a response failure. These cover the new shared seam;
the actual transition batch supplies owning-mutation/render proof. No replay of
the unchanged complete143Node suite or unrelated strict-control matrices.

Run only that selected existing group through its frozen overlay after necessary
syntax checks. Then ONE adapted0332 IPC batch uses real unmodified HaveAPI
Client/Request.send serialization and XTemplate.logbox/template, with candidate
`withSession(adminCluster())`, not the old raw-factory-only Scenario. The explicit
batch consists of one PHP child per locale (EN thenCS), each with three fresh
XTemplate instances and the following sequence; these are planned counts:

| Step | Real Client action / required route | State and actual logbox assertion |
| --- | --- | --- |
| Initial | cluster.show / session.cluster | Boolean false; exactly the maintenance_lock/typecluster/lock1 navigation link, no OFF-action link. |
| ON | cluster.set_maintenance with lock=true and existing exact reason / maintenance.on | Only maintenance becomes true; no render until the next real show. |
| Readback | cluster.show / session.cluster | Boolean true; exactly set_maintenance_lock/typecluster/lock0 with real common-CSRF t; no ON-navigation link. |
| OFF | cluster.set_maintenance with lock=false, reason absent / maintenance.off | Only maintenance returns false; original after/on guard remains. |
| Readback | cluster.show / session.cluster | Boolean false; initial ON-navigation link restored and OFF-action link absent. |

Thus each locale expects3GET+2POST, session.cluster=3/maintenance.on=1/off=1;
the whole single batch expects two joined children, six real header renders and
ten serialized requests. Keep locale scenarios separate. Every actual request
has the expected API origin, declared admin authorization, language, method/path,
empty query, exact JSON body or empty GET body, ordered route selection and200
successful envelope. No handwritten transport payload substitutes for Client
serialization. Preserve strict body matching if the actual Client emits an
unexpected default reason; stop instead of broadening the route.

Use the existing synthetic PHP session setup, with real admin id/login,
logged_in/is_admin, time_zone, csrf_base/tokens and `user_accounts: []` for this
no-account-switch visit. The actual logbox calls getPastUserAccounts(), which
returns that session array (login.lib.php409); append the unmodified product
lib/login.lib.php to the existing setup dependencies. Do not stub that function
or CSRF helpers. Existing E_ALL/include order/throwing handler remains; no
whole public bootstrap or copied header renderer. Pass the decoded show Boolean
to the real logbox exactly as public index330 does, asserting PHP is_bool and
the exact expected value before rendering. Parse main.loggedbox with
the existing in-memory DOM approach, resetting XTemplate per render to prevent
accumulated old blocks. Check actual icon/status branch and exclusive href query
fields. OFF href t must equal the common
token generated by actual csrf_token; keep its value private. The ON navigation
href intentionally has no token because it opens the form. Do not add one.

This seam calls the actual Client set_maintenance with the same parameters as
page_cluster.php; it does not execute that page's notification/redirect action.
No copied action handler, mocked redirect, CGI/server or live HTTP. Both locales
exercise captured protocol/Boolean decoding; retained gettext setup alone does
not establish Czech translation coverage. Check state after every dispatch,
unchanged nonmaintenance fields, final complete state restoration, exact route
counts/order and zero unexpected requests/rejections. All unrelated routes
remain count0 with original missing minima; whole Scenario remains false.
Do not prime it or claim complete admin acceptance from this finite batch.

Keep the exact0319/0322 bootstrap diagnostic literal and final newline, sealed
SHA2567267db7c7b5f934618394fe0f5b4e6d6dc3b30d904b336d7b8be94ec528655e8,
with E_ALL/display_errors=stderr and unchanged runtime handler. With the same
setup, each completed child must emit exactly that one pagination151 diagnostic;
count two known only if both complete, zero unexpected and zero runtime warnings,
never zero total. No regex/filter/trim/new allowance; a new login dependency
diagnostic or other setup gap stops. Do not learn expected stderr from the run.

### Acceptance, cost, recovery and release

One allocation covers exact source predecessors, the narrow edit and complete
inverse restoring each entire predecessor, unchanged0644 modes and scoped
whitespace, necessary three source/changed-private JS syntax and PHP lint,
one selected existing regression (cached estimate1–5s), then the ONE actual
transition batch (cached estimate5–15s;0332 eight children took1.67s but this is
not a duration promise or kill authority). No unchanged18consumer/parser,
template/history, Nix/preparation, browser/guest, monitor or further check run.
First genuine setup/diagnostic/descriptor/request/type/order/count/state/render
gap stops with original exits and all children joined. Preserve the candidate
and exact failure; no repair/retry/minimum relaxation or scope expansion.

Record exact source/private-input hashes and diff/inverses, command/exit/duration,
safe transition/count/type/render assertions, known-versus-unexpected diagnostics
and joined effects in the owner's existing private evidence:0700 directory,
0400 final receipt. Keep tokens, native content and rendered DOM out of public
records. A failed check is incomplete proof, never a corrected native cause.
Source/shared/private windows release explicitly before concise final prose;
lead owns acceptance and any next allocation. No per-command gates are needed.

Fixture-only compatibility: no product, persisted data/schema/migration, API
contract/generated client, deployment or rollback-format change. Exact scoped
revert is recovery if later authorized; no automatic rollback/cleanup. Generic
session behavior and every old failure receipt remain intact. The necessary
shared edit still has its ordinary later consumer/review/preparation obligations;
this bounded check cannot waive them. Full public bootstrap/redirect/CSRF action,
browser OFF-link presence/actionability, wholeadmin/test848 remainder and strict
teardown, all19/remaining10/hosted/KB/backend guarantees remain outstanding at
their proper inputs. No old0082 pass import or native geometry/timing claim.
All own0339 read/design/communication effects join before final report/capacity
release; this brief creates no implementation/runtime successor authority.

## Current0345 — retained console artifacts versus historical HTTP proof

Sufficient disposition for lead-owned explicit0342 resumption; no new renderer,
HTTP or browser check is needed merely to admit the unchanged generated assets.
That decision does **not** make0281's complete HTTP proof current. Only this
design document changes under0345. Prior0339 effects/reporting are closed;
current session, absent identity environment pair and fresh roster42 confirm
retained architect0/thread01a228c9-d801-7d83-9a1e-d8d280ae0ed4,
gpt-6-astra/xhigh/design/workspace_write/full_access. Unchanged full applicable
guidance is reused. No source/private/Git/check/runtime mutation is authorized.

### Preserved failure and authenticated evidence

Verified0342 blocked-receipt.json SHA256
`0048f09af62cff930683c946ed172eccdbe826fc330b4579b132d52d7d2f7e0a`,
7230bytes/0400, and snapshot.py
`e690a51f75c67b3ec65b5560545b6e30716eea3c61a50aca548aa8e367a40e50`
in `R/.gems/coherent-history-0342`. Its line51 compares every0281
actual_input_bindings entry to current R. Historical session.cjs
be0a0d5d3ab572ad240803ead2c42e2378248ff72d3d547c924bbfebff98a05b/11437
differs from accepted0341
f9529eed4a67abd91008f5ec69064dc81c06154a4f1b212e38e7bdc92015b74d/11950.
The assertion correctly rejects the advertised full unchanged-input claim.
Do not catch/ignore it, edit its historical inputs or describe it as a pass.

Raw/auth producer/profile comparisons had already passed. The3330-file source
copy, auth views and ordinary parser mapping exist read-only; snapshot-inputs
manifest and generated projection do not. Preflight27737 exited1. The subsequent
freshness/quick launcher also exited1 on the missing manifest before Node;
that avoidable success-dependency error remains recorded. The accepted STOP
records joined effects and released windows, not a complete coherent candidate.
No raw inventory, native/capture investigation or earlier check was repeated.

Retained0281 receipt is `.gems/p5-0281/receipt.json`, SHA256
`e031146cae3f3fa910301dfb8060332f175a369d16de0670b459a14283593183`/19024.
Its actual renderer PASS and HTTP result
`90f1a8a76039d29b1a413edd34cddff3e0649052007db8e7752c9d3e45902b38`
remain historical, with original commands, bindings,41 missing obligations and
whole-misc false intact. Existing0333 source-input-contract-v2.json
`a837a0789d2268ca7fc4579bf34978637d9d891eb346ef9f73fd86c37a94e197`
protects its snapshot-inputs.json
`dc06b6a9d0351deaf8bc5f2df2106817b58685654ec24fb8322853e820a12e72`/21372.
That exact prior snapshot's renderer_reuse.output_bindings supplies the complete
copied asset set, including files beyond the nine served by the console helper.
These are existing authenticated records, not a newly invented asset inventory.

### Actual producer and consumer boundaries

`tests/playwright/webui/render_console.rb` is the complete736-byte renderer
(23d8940b). It loads Ruby ERB/FileUtils, renders console_router/views/console.erb
(bbfa9df8) with literal VPS/session placeholders, normalizes numeric JS/CSS
cache-busters to0, writes console.html and copies console_router/public verbatim.
The template's only ERB expressions are Time.now.to_i and those two variables;
there is no session/scenario/metadata import. Original execution used the recorded
Ruby3.4.12 store command. Reusing its existing output is not a fresh render under
a newly resolved Ruby environment.

The independent packaging expression at tests/configs/nixos/webui-mock.nix11–13
runs that renderer over console_router. It later supplies the result as
VPSADMIN_CONSOLE_FIXTURE_DIR to the fixture service; it does not make session.cjs
a renderer input. console.cjs reads console.html only when serving a document,
substitutes the two finite placeholders, and reads its nine named JS/CSS assets
on their routes. Its feed is a separate finite response. No renderer/artifact
bytes come from withSession, and no new capture or producer output is required
because the optional maintenance projection changed.

In contrast,0281 console-http.cjs explicitly imports createFixtureServer,
withSession and miscPages, then constructs withSession(miscPages()). Its normal
begin/token/document/nine-assets/idle-feed/verify/reset sequence proved those
actual HTTP responses at its original inputs. The full actual_input_bindings
map therefore intentionally includes session.cjs, mock-api.cjs, console.cjs and
webui-mock.nix as well as renderer/template/assets. Preserve that entire map,
the separately recorded final misc factory/source files and original command;
do not reinterpret the map as a complete transitive execution closure or trim
it to pretend the old full HTTP run had fewer dependencies.

Accepted0341 receipt ddc87fd8/26073/0400 and complete source.diff
d9b7a216/7453 were inspected at this boundary. Only an own maintenanceLock
property opts into the new Boolean callback; absent configuration retains the
exact static response and route ordering. Frozen0342 misc-pages.cjs does not
declare that property. Its strict console routes remain owning routes before
the shared session routes, and the historical HTTP sequence never invokes
session.cluster. Thus no console-serving behavior change is indicated by this
specific patch.0341's selected regression independently proves default isolation
and the new shared callback contract; its real EN/CS batch proves admin logbox
transitions. Neither is a fresh misc HTTP transport or console renderer proof.

Immediate0342 consumption confirms the required claim is narrower: quick.py
sets VPSADMIN_CONSOLE_FIXTURE_DIR to its copied console-assets while running the
existing candidate checks; it does not execute0281 console-http.cjs or consume
renderer_reuse as an HTTP-pass gate. Its existing0281 and0318 console regressions
temporarily replace that environment directory with small sentinel fixtures and
restore it. A later coherent Node PASS therefore cannot be described as having
served the retained real assets over HTTP. Preserve that distinction explicitly.

### Exact resumption contract, without a guard bypass

Lead must explicitly allocate owner1 a successor private-authoring/check window;
all current final authority slots remain unbound until their real results exist.
Preserve sealed0342 snapshot.py/quick.py/STOP, the partial candidate,0281 receipt,
HTTP result and prior0333 contract byte-for-byte. Use a lead-named successor
private destination rather than overwrite/reuse the partially populated tree
or delete it. No application source edit follows from0345; retain accepted0341
admin76b8c0e6/sessionf9529eed/test0dd47c5d and all original source/mode guards.

The revised snapshot authoring must make these finite claims explicit in its
existing reuse record and successor source/private authority contract:

| Claim | Required evidence and disposition |
| --- | --- |
| Unchanged generated console artifacts may be copied | Require exact current candidate renderer/template identities from0281 and unchanged copied public bytes; compare retained console.html and served assets to0281 rendered_output_bindings and the complete copy to the protected0333 output_bindings. Copy only after those checks and verify destination equality. |
|0281 full HTTP execution | Retain complete original actual_input_bindings, source/result references and hashes as historical. Record session old→current hash/bytes and0341 receipt/diff; full current-input equality is false and no current HTTP execution is claimed. |
|Current shared compatibility | Cite accepted0341 default/callback proof and exact opt-out misc construction, with current session hash bound to the frozen candidate. Later ordinary current coherent/shared checks remain required and unrun here. |
|Current parser/preparation/native qualification | Remain pending under their separate authority. Old0081/input57d417fc and failed0082 establish no new candidate qualification. |

Do not recompute the source asset directory's hashes and accept source/destination
equality alone: that would copy altered output without checking its established
identity. The original0281 receipt binds console.html
953531206c7b38703e6ca8337fbcade0f5d90e4527b7abbcc859fd5da143cb22 and the nine
served assets. The protected0333 manifest additionally binds copied
addon-fit.js.map, xterm.js.map and vzconsole.js. Preserve the exact manifest
membership; no fixed-count acceptance rule or new asset classifier. For copied
public files, compare their existing output hashes to the corresponding frozen
candidate console_router/public files as well. A missing, extra or changed
producer/output file stops resumption; it does not authorize rerendering.

Account for every original0281 binding. The renderer/template/assets and other
unchanged entries retain their equality checks; the named changed session entry
has an explicit historical/current disposition tied to0341, never a generic
ignore/exception list. Its old equality predicate remains preserved in the
failed script. The successor checks the current session against the accepted
new hash and ceases to assert the old complete HTTP input equality. Rename or
qualify unchanged_actual_input_bindings accordingly; retain no_rerun only with
an explicit renderer-artifact/historical-HTTP scope. Do not leave a blanket
unchanged/no-rerun success label or substitute0341 for the old HTTP receipt.

Bind the exact revised private launcher, frozen source snapshot, copied-output
manifest and scoped disposition in the successor existing authority contract.
Keep its complete historical literal/ref/root obligations and previous hashes;
append actual new provenance without changing original records, policy/schema,
scope classification or fixed guard counts to make acceptance pass. Raw/auth
reuse remains at its already established boundary; no raw recapture/inventory
audit is introduced. Preserve the ordinary parser mapping and its pending state.

Success-chain the resumed preflight: inspect its exit and complete manifest
before freshness/projection/quick work. A failure ends that command sequence;
never run a dependent launcher just because the shell continued. Any previously
assigned ordinary checks may proceed only under lead's explicit resumption,
with first-new-gap STOP and original exits.0345 adds no check campaign, renderer
or HTTP rerun, confidence replay, service, browser or monitoring operation.

### Acceptance, compatibility and release

Acceptance is a truthful artifact reuse record with pinned inputs/outputs,
complete preserved historical HTTP bindings, the exact changed-helper disposition,
current0341 references and pending qualification claims. The snapshot failure
and unnecessary dependent launch remain failures. No new runtime measurement,
speedup or latency claim is made. The additional disposition is static metadata
work within existing snapshot preparation, not a new verification framework.

No application/API/persisted schema, migration, deployment or recovery format
changes. Recovery preserves the stopped candidate and receipts and returns a
specific discrepancy to lead; no automatic deletion/rollback/retry.0082 remains
INCOMPLETE/failed,0337 native cause unknown, and all old failures/remaining10
hold/full-admin/all19/hosted/KB obligations remain. All own bounded reads,
design and message effects join at final report, then design/read capacity
releases. Lead owns acceptance, private authority and explicit0342 resumption;
there is no automatic successor.

## Current0347 — startup readiness before the unchanged0340 scanner

Sufficient startup-only amendment; no scanner/handler/recipe change or new
proof is required. Prior0345/reporting effects are closed. Current session and
fresh roster42 confirm retained architect0/Astra xhigh/design/workspace_write,
thread01a228c9-d801-7d83-9a1e-d8d280ae0ed4; identity environment pair absent.
Unchanged full guidance is retained. Browser execution remains lead-owned and
has not been registered/launched under this package.

Source support: `.gems/p5-0344/affected-runtime-9.sh:56` prints the exact packet's
operation.log,390 creates only results, and557 supplies that results path to the
native producer. `tools/ci_capture_results.rb:14–16` creates results/events only
inside write(record), before atomically renaming its first result. Sealed0340
scan-python.txt correctly treats any directory lstat/open error as event-directory;
its handler correctly latches that error. Initial absence must therefore be
handled **before invoking** the scanner, not reinterpreted from its failed result.

In the existing single awaited orchestration cell, bind the printed packet once
and retain the original sourceSession. Until readiness, perform bounded metadata
reads only of that packet, results and results/events. The packet must already
be the bound real nonsymlink directory. Initial ENOENT for results or events is
pending while the source is active; it proves no outcome or scanner failure.
Check present components as nonsymlink directories with safe no-follow directory
open/fstat/close, without enumerating other paths. Permission/unreadable errors,
wrong type, symlink, malformed/tool failure or loss of the bound packet are
observation errors, not pending. A component already observed present must not
silently disappear back into initial absence.

As soon as all three directories pass, latch readiness and immediately invoke
the exact sealed0340 scanner construction and result handler, with the current
packet/input5f11b16885b935468a2f789b35f84c8e7ebf8c9c0d7d99a534e6c507c1c642f2
and exact required IDs. Do not wait for an event filename: directory creation
can precede atomic rename, and a valid empty scan is still pending. Never return
to the startup gate after readiness. Disappearance between the gate and scan,
or on any later scan, remains a strict scanner error; do not retry/soften it.

Readiness polling uses the same measured <=1s active start target independently
of at most one pending original source-output read. Its callback only retains
output/status; source-read wait floors must not serialize the gate. If source
exit becomes known before readiness, immediately perform a readiness read begun
after that knowledge. If ready, run the unchanged scanner immediately and apply
the existing valid post-exit scan requirement. If still absent, report observation
incomplete (no valid final scan), never no-failure or a clean empty result, and
stop polling. Source completion does not exempt first-false escalation.

Any readiness error follows the existing broken-observation latch and one-slot
awaited reportOnce/real-acknowledgement priority before another wait/read/aggregate;
do not fabricate a scanner result or modify its handler. Continue/join the same
full source and all pending effects without kill/relaunch or directory creation.
After readiness, retain the established rule: an exit learned during a scan
requires another scan begun after known exit before terminal/aggregate work.
One-second readiness/scan targets and15s event-to-report/delivery remain distinct
measured obligations including readiness/tool/report overhead.0340 did not prove
this live arrangement, real acknowledgements or timing; this amendment claims
none. All historical misses and0082 INCOMPLETE/failed remain unchanged. Only
design.md changed; reads/messages join before design/read capacity release.

## Current0349 —0084 omitted orchestration and retained effects

Sufficient retained-call diagnosis; only design.md changes. Prior0347/reporting
effects are closed, capacity confirmed, current session/env pair absent and
fresh roster42 retain architect0/thread01a228c9-d801-7d83-9a1e-d8d280ae0ed4,
Astra/xhigh/design/workspace_write/full_access. Full unchanged guidance retained.
Read only the exact utility transcript
`/home/aither/.local/state/dev-workspaces/codex-homes/vpsfree-cz/sessions/2026/12/02/rollout-2026-12-02T09-29-23-01a235df-67aa-70e1-aa3e-adc4f9123d84.jsonl`
for operation a35e0084-4db8-46c1-8a4c-a89067410084. Source output was projected
only for session/exit/printed-packet identity, not native diagnosis. Owner4/0348
supplied the atomic event evidence; no packet/native/capture reread here.

### First demonstrated omission

Transcript16's retained assignment explicitly requires unchanged0340 snippets,
0347 startup readiness and one awaited independent source-read/scan/report loop.
Call38 reads/hashes the four snippets; it only prints their text. Call47,
`call_a17ed6d72bf34f93a1a1bb2e3bc469b5` at08:29:48.621UTC, instead contains
only `await tools.exec_command(exactSource)` followed by `text(JSON.stringify(r))`.
It ends at49/08:29:49.866 with source session15994 and the printed packet
`R/.gems/p5-local-affected-9-0344-fa42ce022cfd.T171Vtxv`. No scanner declarations,
readiness state, independent loop or report adapter are installed in that cell.

Call53, `call_f163e39008134324b4d5d2fb95ced0a0` at08:29:59.353, starts the
repeated alternative: a separate exec awaits write_stdin15994 with **requested
30000ms**, then prints its result and ends. All47 source polls use exactly that
program. The snippets never reach invocation, not merely a failed predicate.
There is no attempted readiness/scanner command or tool refusal to explain their
absence, no source read/scan concurrency, and no evidence of an async capability
gap. The earlier approximately5s read floor is irrelevant to these deliberately
requested30s waits. Hash verification establishes retained bytes, not execution.
No inference about model motives is needed. After terminal source return, the
next tool is terminal reporting; final scan/aggregate accounting are also omitted.

### Complete transcript-visible effects

Every one of53 outer calls is functions.exec with a matching `Script completed`
result; zero functions.wait calls or yielded cell IDs. The full call ordering
contains4 exec_command invocations,1 tool-discovery call,47 source polls and1 MCP
report, with no unmatched call or unawaited nested promise in their submitted code.

| Work | Exact completion evidence |
| --- | --- |
| Initial pwd | call20/result23; CommandExecution22 exec-14bb3a1e-c695-4522-9722-4478c879f95b, process33374, exit0. |
| Skill/design read | call25/result28; item27 exec-dca6da59-764b-4526-9a69-54fd0eb8f811, process17874, exit0. |
| Tool discovery | call32/result34 completed; no child or report launched. |
| Four snippet hash/read | call38/result41; item40 exec-332b813a-6c41-496a-9d2d-8bc0d87cbab4, process83375, exit0. |
| Original source | call47/result49 returned session15994; native item335 exec-91e5385d-dfb3-4656-aef7-608753ce4aaa/process15994, exit1 at08:56:03.067. Native command duration1574.204376921s is its recorded scope, not elapsedMillis0 or speedup. |
| Same-source reads |47 distinct awaited calls53–333, no overlap;46 active results retain15994, final result336/chunkb3c33b at08:56:03.087 has exit1. All47 output bodies empty. First call53 and lastcall333 bracket the exact poll set; no other session, scan process or pending read remains. |
| Only report | call342 call_f43b55c54d104945912bc4771b584845; item344 exec-c8b82c4e-b86b-4093-b55f-d37f1c5bd13c completed; result345 at08:56:20.397, isError=false, durable terminalINCOMPLETE/exit1. No escalation/status/retry call. |
| Utility turn | task_complete353 at08:56:24.830; lead separately verifies launchterminated and accepted delivery into turn01a235f8-3bc9-7621-bc67-86776c417fa7. |

No surviving transcript-visible tool/cell/source-read/report effect is established.
This conclusion follows explicit awaited call completions, not source exit or idle
alone. Recipe-internal runner/guest/tee/finalizer children have no separate tool
handles here; no independent process inventory was performed. Lead's safe packet
status supplies runner1/log0/account1/original1 and guard0/capture0/finalizer0/final1;
the watcher itself never read them. Retain that provenance distinction. Lead alone
owns any external-effects resolution; architect takes no control/resolve action.

### Failure and reporting clocks

Owner4/0348 verified regular0600/nlink1/NOFOLLOW/stable-read event
`results/events/result-20261202-2585772-p8r4dn.tmp.json`,301bytes,
SHA25673d6c07755b7094369a07ce15bb9fcd971f6a621b7490e8ada55b3ccd3ccf589,
mtime_ns1796201274256835745 =08:47:54.256835745UTC. Its current input is
5f11b16885b935468a2f789b35f84c8e7ebf8c9c0d7d99a534e6c507c1c642f2,
kindscript/idwebui#admin-cluster/attempt0/Booleanfalse; owner binds all nine
script inputs and reports8PASS/1FAIL/nativeincomplete. Parent a8w80f has kindparent,
idwebui/input.attempt final, top-level attempt absent (the unchanged Python
scanner's get yields None). This does not justify loosening script predicates.

| Clock scope | UTC | Seconds after atomic event mtime |
| --- | --- | ---: |
| Source completion item335 |08:56:03.067 |488.810164255 |
| Source poll return336 |08:56:03.087 |488.830164255 |
| Terminal report submission342 |08:56:14.367 |500.110164255 |
| Durable terminal event998a1d5511f6e9e57264a79c7f6253e2 |08:56:20.27653909 |506.019703345 |
| Outer report return345 |08:56:20.397 |506.140164255 |

The false event occurs during poll243;15 later source polls start after its mtime.
Discovery/first-false submission/escalation timestamps do not exist because none
occurred. Above is **terminal** latency, not an escalation measurement. The reply
reports delivery pending; lead later confirms accepted. Exact delivery timestamp
is unavailable in this transcript/status evidence. Observer's08:56:30 remains a
reported approximate delivery time. elapsedMillis0 supplies no timing evidence.
The15s first-false obligation was missed; original0084INCOMPLETE/sourceexit1 and
all0082/0080/0078 misses remain unchanged. Source/admin cause belongs to0348.

### Smallest necessary handoff correction

No new scanner, policy, helper service, framework or rehearsal is indicated.
The missing finite deliverable is the **complete literal single functions.exec
invocation**, ready for the watcher to submit, combining unchanged0340 declarations
and command construction,0347 readiness, original source launch, independent loop
and real report callback. More prose telling the watcher to assemble it would
repeat this failure boundary. Lead may allocate preparation to retained
implementer0 (owner of0340), with existing exact snippet/receipt inputs and an
ordinary inline handoff as its only deliverable; this design allocates no peer
work, executable file, source run or new check.

Before a future necessary launch, lead must have that finite invocation available
and inspect its actual dispatch boundary: the very first source exec_command is
inside the awaited owner cell that also initializes the scanner/handler/readiness,
retains stable sourceSession and at most one independently pending read, invokes
the unchanged handler immediately after each scan, and awaits real durable-report
validation before further work. A standalone launch-and-return cell followed by
model-driven polls does not meet it. The actual launch tool payload, not a prose
claim or sealed-text hash, is the observable implementation boundary.

Keep the real callback's existing status/exact-retry treatment of unconfirmed
reports and one escalation slot; do not return synthetic acknowledged:true.
Keep broken readiness/scan latching, same full-source continuation, valid scan
begun after known exit before aggregate/terminal, safe authoritative accounting,
all-effect joins and functions.wait only for the actual yielded owner cell. No
launch if the complete invocation cannot be constructed; disclose the specific
assembly/dispatch gap before creating source effects. This is completion of the
accepted one-cell arrangement, not a new adapter system or live-timing proof.
Any preparation/result acceptance and eventual runtime grant remain lead-owned;
no0084 retry or automatic successor follows from this diagnosis. No compatibility,
persisted schema, deployment or lifecycle change; preserve original receipts and
recover through explicit lead allocation. Own read/design/message effects join
and design/read capacity releases before the final awaited technical report.

## Current0351 — finite admin footer ledger and remaining final-test contracts

Sufficient design for lead allocation; all proposed checks below are **UNRUN**.
Prior0349 is accepted/closed (`a35e0349-acce-46c1-8a4c-a89067410349`), with
its effects joined and capacity released. Current session and fresh roster42
confirm architect0/thread01a228c9-d801-7d83-9a1e-d8d280ae0ed4, retained
gpt-6-astra/xhigh/design/workspace_write/full_access; both identity environment
variables are absent. Applicable unchanged guidance is retained. Only this
existing design document is writable under0351; this brief grants no source,
private-artifact, check, preparation, browser, monitor or Git execution.

The accepted0348 safe diagnosis is `.gems/p5-0348/diagnosis.json`, SHA256
`77dad05068f703c879e03addc154fef4004cfe44a58a3fb6c6da7730838bc754`,
19844 bytes/0400, parent0700. Its binding is HEAD
`fa42ce022cfd87d04ce671f3e078005c70de4b53`, tree
`271e6b9f3d42a7d38610a2f3ce0cfa058667d0f6`, input
`5f11b16885b935468a2f789b35f84c8e7ebf8c9c0d7d99a534e6c507c1c642f2`.
Use S=`/nix/store/hiz7gq15x3nb3105vhfrf4yhfw0mkx5i-webui-prepared-suite`
and P=`/nix/store/lv96w0891kc25lgrjwdwfgjswfk2iy44-vpsadmin-webui`
for the frozen source references below.0083's fixture is
`/nix/store/52qdr046x64f8v1xyhwxv503p0mh9xd0-nixos-system-nixos-26.05pre-git`.
No native log or private capture was reread.

0084 remains eight whole scripts passed/one admin failed, parentfalse,
native_complete=false/qualified=false, with preparation/private/diagnostic
bindings complete. All eleven admin tests executed: ten passed, final848 failed
at872 while navigating to eventlog, after both maintenance notifications passed.
The separate teardown records one rejected GET: management `cluster.help` query
mismatch and `cluster.help-view` maximum111/count111, plus nine missing news/help
obligations. This is not an observed HTTP status, DOM or backend cause. The
failed prefix120.7898684s is neither a success duration nor a time limit.

### Footer count from the complete authored flow

S/specs/admin-cluster.spec.cjs SHA256
`6488fb49a24c0a9ee9e566f45e9a4dc84a3366486250b143b09bcb3db95fa6e1`
and its actual auth/cluster/webui helpers define the following successful-path
ledger. Count a completed authenticated admin page reaching
P/public/index.php344 and P/lib/helpbox.lib.php45, once. `redirect()` at
P/lib/functions.lib.php296 exits: the redirecting mutation/language request
does not reach that footer; its destination does. Cancel, reload and language
return navigations are real renders. Assertions, hovering, screenshots, form
fills and scrolling add no page requests.

Each of eleven admin logins adds one authenticated about-page render after
OAuth; each admin logout adds one login/logout footer. The pre-login about
page and both member-only segments add zero to this route: the anonymous and
member action projections have no help_box. Login/callback requests exit before
the footer. P/lib/login.lib.php132–154 destroys the PHP session, but revocation
does not remove the current Client's token or description (OAuth2.php142–164),
so the logout response still uses the admin footer route. No new auth assumption
or anonymous/member allowance is needed.

| Authored test start | Domain renders between admin login and logout | Domain count | With about + logout |
| --- | --- | ---: | ---: |
|226 overview/lists | cluster, VPS, environments, locations, networks, routable IP, host IP |7|9|
|273 sysconfig | list; warning edit/cancel; mode edit/cancel; mode edit/unchanged save; mode edit/changed save; mode edit/restored save; warning edit/cancel; CS return/edit/cancel; EN return |17|19|
|357 network availability | confirmation/reload/disable destination; EN/CS/EN returns; confirmation/enable destination |8|10|
|419 DNS | list/new/create destination/edit/update destination/delete confirmation/delete destination |7|9|
|459 environment/location | environment edit/save destination; location new/create destination/edit/save destination |6|8|
|502 packages/items | list/new/create destination/update destination/item-add destination/item edit/save destination/item-delete confirmation/destination/package-delete confirmation/destination |11|13|
|563 location networks/IP | network-location list/add/save/edit/save/list; location-network list/add/save/edit/save/list; IP add/save/routable list/host list |16|18|
|635 template/node forms | templates/edit/save destination/register/newnode/node edit |6|8|
|676 evidence layout | parameters/sysctls/sysctl history/kernel history/software versions |5|7|
|736 boot evidence | history/reported detail/reconstructed detail/wrong-node denial |4|6|
|848 maintenance/news/help | maintenance form/ON destination/OFF destination; eventlog/create destination/edit/update destination/delete destination; help list/create destination/edit/update destination/delete destination |13|15|

Thus `9+19+10+9+8+13+18+8+7+6+15 = 122` admin footer calls. The first ten
journeys total107. Final848's about + maintenance form + ON destination + OFF
destination add4, reaching111 **before** its eventlog navigation. Eventlog's
five renders, help's five, and final logout require eleven more. This source
construction independently agrees with the failed-prefix count;122 is a
predicted successful-path total, not a measured native success. Owner4 retains
no provenance for the original111 calculation beyond its comment. Do not invent
which old counting step produced that number.

Replace only that route's maximum with122 and replace the false111-render
comment with this per-journey sum and login/logout rule. Keep min1: complete
journey coverage belongs to the existing authored browser assertions and strict
teardown, not a new minimum or request-budget mechanism. Keep the existing
single route, exact context whitelist, method/path/body:null/admin identity,
empty typed response and all state/order predicates. No extra slack or123rd
request is authorized. A different observed total is a new gap to report.

### Remaining848 contracts and two additional owning fixture corrections

P/pages/page_cluster.php937–1047 and forms/cluster.forms.php744–865 are the
remaining news/help consumers. All six successful mutations use ordinary CSRF
checks, notifications and redirect-and-exit. Delete links carry the ordinary
token. Existing spec872–920 and its forms, defaults, assertions and timeouts
stay byte-identical. News list/create/edit/delete yields five footer renders;
help list/create/edit/delete yields five; final logout is the existing normal
path already covered above.

News list uses an empty API query; `queryFields` permits omitted optional fields,
so the existing cluster.news route already accepts it as well as the earlier
limit5 use. Actual language rows supply en/cs message fields; actual payload
construction sends those strings and published_at, matching existing typed
Datetime/Text inputs and row94. Show/update paths and create-before-edit-before-
delete guards match. However, captured admin.en/cs news_log#delete declares
output layout object/namespace news_log, while the owning callback returns{}.
P/vendor/haveapi/client/src/Client.php338–355 constructs ResourceInstance and
Client/Response.php50–59 dereferences that namespace. Change only news.delete's
successful response payload to `{ news_log: {} }`, as help.delete already does.
Keep its DELETE request `{}`, ID94, after guard, count1 and state.news=[] effect.
This corrects a source-supported response mismatch, not a native cause claim.

Help management list calls only `meta.includes=language`; the existing
cluster.help predicate accepts this exact query without page/action filters.
Its management list remains distinct from strict view=true/limit1000 footer
queries. Do not alter either query predicate. The created help box's action is
webui_cluster_admin, so it remains outside every authored footer context.

The browser never selects a help language at899–902 or907–911.
`resource_list_to_options` (functions.lib.php592–610) prepends0/'---'; actual
XTemplate::form_select_html987–1000 leaves that as the default. On submission,
client_params_to_api782–831 skips the false Resource value '0'. Captured
help_box create/update language is optional Resource, not a required field;
actual Client coercion617–668 validates supplied fields without adding absent
ones. The exact wire input therefore omits language, rather than sending1,
0 or null. Existing `submitted` enforces exact keys, so current language1 is
another concrete fixture mismatch in this same unrun remainder.

Remove language1 from **both** help.create/edit expected input objects. Store
and return `language: null` in row95 on create and edit instead of fabricating
languageRows[0]. Retain page/action/content, ID/path metadata and all other
fields/guards/counts. ResourceInstance::__get88–110 returns a null language_id
without an association fetch; the actual list displays All, and edit retains
the default option. Keep `order` absent as the unchanged form does. Do not
select English in the spec, make language optional in the predicate, accept
multiple input shapes, alter the descriptor, or add a scalar accessor workaround.
No news/help product behavior, Client code, metadata or generic helper changes.

### One implementation package, dependencies and recovery

Lead may allocate implementer4 these two source files together, including the
exclusive shared-test window;0351 itself allocates nothing. Paths relative to R:

| File | Exact current SHA256 / bytes / mode | Bounded change |
| --- | --- | --- |
|tests/playwright/webui/lib/mock/scenarios/admin-cluster.cjs|76b8c0e6518a915ed6c600f40e3ecbb58a3cb5b8bc42e20c8b35c458450986c9 /27965 /0644|Footer122/comment; news delete output namespace; help default-language input/state/output only.|
|tests/playwright/webui/lib/mock-session.test.cjs|0dd47c5dbc11b6b01a99d345716515a7e82176ab5c4f5433df04cc0677133e57 /282670 /0644|Necessary changes to existing tests described below; no new test group.|

In the existing footer exhaustion test1397, update its title and exact bound
expectations to122, admit122 calls and reject123 while retaining min1, count and
state invariance. Update only the three other stale route.max assertions at
1953 (0205 logout),2455 (0220 config),2773 (0238 location). Do not globally replace
111: unrelated IDs and wrong-limit negative controls are intentional.
In existing management-help CRUD test1420, use the actual includes-only list
query, omit input language, assert null association through create/edit/readback,
and preserve empty-view isolation, state transitions and mutation counts.
Add within that same regression a bounded explicit-language rejection proving
the new exact absent-field contract, with unchanged counts/state; do not broaden
the accepted body. Existing context/identity/query negatives remain intact.

Freeze those two candidates privately only after lead grants that window. Other
imports, Scenario, envelopes, session, metadata projector/captures, accounts and
auth assets come from immutable S, with actual product P and the retained PHP
runtime. No moving registry/import, replacement metadata, old-input pass import
or new capture. Bind every quick receipt to candidate hashes and these frozen
dependencies, not to an unchanged claim for5f11b168. Preserve0341 maintenance,
0332 history and all template contracts byte-for-byte outside the named edits.
Prove both exact predecessor inverses and0644 modes, including the shared-test
edits; report unexpected drift before editing. Recovery is only the exact owned
patch inverse under lead authority, never a global replacement/reset. No
deployment, schema, persistence, lifecycle or compatibility migration occurs.

### Smallest checks and later qualification

After allocation: syntax-check the two changed JS files and run only the five
changed existing regressions (footer exhaustion, management-help CRUD,0205
logout,0220 config,0238 location). This validates the bound and existing strict
fixture contracts; it does not prove122 real browser renders. No new group that
merely copies the implementation and no replay of unrelated template/history
or maintenance proofs.

For the newly exposed protocol mismatches, use **one** adapted existing0341
Client/Request.send IPC batch, one EN PHP child, current frozen dependencies.
Its finite scope is the actual default selector plus actual Client serialization
and resource decoding, not a replacement page renderer. Use the actual language
list/options and XTemplate select helpers to establish default0; the omission
through client_params_to_api above is source evidence. Pass the derived exact
absent-language parameters to the real Client, without a handwritten parameter
converter or a claim that the full PHP form/redirect path was executed.

The bounded domain sequence is news create/update/delete with the ordinary
news_log_message_payload language reads, then language-list/default selector,
help create/management list with includes-only query/show/edit/delete. That is
five domain GETs (three language reads, help list, help show) and six mutations;
account ordinary metadata/session setup separately from that domain ledger.
Assert actual decoded news delete empty object, exact request bodies/identity/
query/order/counts, helper-selected default0, null help language_id on returned
and shown resources without an extra language fetch, edited content, and final
empty news/help state. Preserve unrelated state/minima and report them missing;
this intentionally incomplete scenario is not whole-admin success. No full
news/help rendering, public bootstrap, redirect, CSRF browser actionability or
footer accumulation claim comes from this seam. Required authored EN/CS behavior
elsewhere remains unchanged; final848 itself is the EN path.

Reuse the exact0319/0322 bootstrap diagnostic literal policy only if the same
setup emits it; count known diagnostics per completed child and require zero
unexpected diagnostics/runtime warnings, never zero total. No new warning
allowance or product diagnostic fix. Expected cached cost is seconds (5–15s is
a planning estimate); first genuine descriptor/request/type/count/state/render/
diagnostic gap stops without repair/retry or fallback. Join every child/tool and
retain only safe counts/booleans/bindings, no raw token/request/body/DOM. This
batch is preparation evidence for the changed interfaces, not native evidence.

After ordinary committed-change review and fresh canonical preparation, the
smallest native accumulated-cardinality proof is the **existing whole
admin-cluster script**, all eleven authored tests in one ordinary scenario.
An isolated848 run cannot prove the preceding107 calls. Require all eleven
passes, strict teardown zero rejects/zero missing, actual footer count122,
original runner/account/finalizer status and complete current-input bindings.
No timeout relaxation, minimum suppression, added reload or clock-based result.
The later runtime owner uses the normal observation/full-batch continuation and
all-effects join contract; an assigned full batch is not killed on first failure.
First failure stops correction/retry decisions and returns retained evidence.
No native recipe is authored or launched by this design.

Lead chooses the necessary run's placement; if the next required affected-nine
already includes this whole script, do not add a duplicate standalone run solely
for this brief. Whole-admin success alone does not qualify whole9, unlock10 or
replace all19/hosted/KB obligations.0084's eight passes remain valid only for
5f11b168; remaining10 stays held pending its explicit current predecessor.
Current HTTP/parser/preparation/review and browser claims require their normal
fresh evidence. All0084/0082/0080/0078/0317 failures and watcher misses remain.
Independent0350 is not a source-design dependency. Lead owns acceptance, source/
private/check allocation and later runtime. Own read/design/message effects join
and design/read capacity freezes/releases before the final awaited report; no
automatic successor or session lifecycle action.

## Current0371 — dataset expansion enforcement decision diagnostic

Sufficient **diagnostic-only** brief for lead allocation; no correction or test
execution is authorized by this design. Prior0351 and0349 are accepted/closed,
all own prior effects joined and capacity released. `dev-session current` and
fresh roster42 confirm the bound session and architect0/thread
01a228c9-d801-7d83-9a1e-d8d280ae0ed4, retained Astra/xhigh/design/
workspace_write/full_access; both identity environment variables are absent.
Only this existing design document changes. Relevant guidance is retained or
reread, including backend test-layer and verification requirements.

### Evidence and settled source contract

Complete0370 diagnosis verified/read at R/.gems/p1-0370/diagnosis.json:
SHA256 `bf9e30a0c795b54fa310017817d5ac56ddccda94ea990dcd328ad6bc44a839f5`,
11648 bytes/0400, parent0700. Hosted46893630151 attempt1 evaluated published
`b0f677f4e858bd26d80522b1ec9c23956b2b53f8`, tree
`7f5dc6b67331139d50cffc7cbc81deb25245c82b`, with the failing case input
`bdef7b759f4a1855f9749c9814b91be4052e9f07b64c0d7a57c4eafac8991ba3`.
The accepted142-script reconciliation is not repeated:141 passed, only
tasks/dataset-expansion-enforce-and-resolve failed. Native/final qualification
failures are correct consequences. No artifact download, runtime/log read or
passing-scope recheck was performed for0371.

The existing enforce command returned0 during16:41:39–45, with its normal banner
but no stopped/resource-locked message. No StopOverQuota chain after4 appeared
before16:56:46 timeout. Stop confirmation, resolve, ShrinkDataset, original
refquota and resolved-state assertions were unreached. Those guarantees remain
required.0370 establishes no owning test/helper/task diff from fixed9b91..b0f;
this neither attributes nor excuses the failure.

Immediate source references relative to R:

| Source | Relevant contract |
| --- | --- |
|tests/suite/tasks/dataset-expansion-enforce-and-resolve.nix39–140|Real VPS start/expansion, synthetic property/status writes, enforce, chain and node-stop assertions, then resolve/shrink/refquota/state assertions.|
|tests/suite/tasks/common.nix23–34,68–94,234–255|Rake runs in a separate process; two setters use separate api_ruby_json processes. Chain polling cannot identify a skipped eligibility guard.|
|tests/runner/extensions/vpsadmin_services.rb302–327|api_ruby_json starts packaged Ruby, loads vpsadmin, executes supplied code and parses its last output line; it is not the later Rake process.|
|tests/suite/storage/remote-common.nix591–640,1734–1779|Quota from actual primary DatasetInPool; expansion chain and resource-unlock waits.|
|api/lib/vpsadmin/api/tasks/vpsadmin.rake183–185 and tasks.rb18–24|Enforce calls Tasks.run(:dataset_expansion,:stop_vps), which instantiates and calls the real task.|
|api/lib/vpsadmin/api/tasks/dataset_expansion.rb55–111|Actual selection, time accounting, strict suspension guard, ordinary stop guard and chain creation.|
|api/models/dataset_expansion.rb31–32; transaction_chains/vps/expand_dataset.rb17–49|Count is positive added-space history; expansion records actual original quota and history.|
|api/lib/vpsadmin/api/dataset_properties.rb78–87; api/models/vps.rb176–185|Referenced comes from the model's dataset_properties association; running/uptime delegate to vps_current_status.|
|api/lib/vpsadmin/supervisor/node/storage_status.rb36–69,109–115; node/vps_status.rb23–54,65–73,132–136|Real telemetry updates those property/status rows; byte storage values become rounded MiB, and invalid/stopped status can clear uptime.|

Selection requires an active expansion with stop_vps=true joined to an active
VPS. The task captures one `now` and expansion_count. It accounts elapsed
over-quota time, then checks strict suspension first. The ordinary stop requires
`referenced - OVERQUOTA_MB > original_refquota`, elapsed last-stop cooldown,
active/running VPS, nonnil uptime at least COOLDOWN, and either expansion count
over MAX_EXPANSIONS or accumulated over-quota time over the configured maximum.
Resolve separately reads primary DatasetInPool.referenced and its own cooldown,
absolute-free and percentage-free predicates. StopOverQuota.fire constructs the
real Stop chain; it must not be mocked to satisfy this integration case.

The intended test values are internally consistent: original_refquota+10 MiB
with OVERQUOTA_MB=1 clears the strict greater-than usage test; MAX_EXPANSIONS=-1
makes even a zero nonnegative history count sufficient; COOLDOWN=0 admits the
seeded running/uptime7200 and a nil last stop. No deterministic unit conversion,
threshold, fixture identity or product defect was established. The setters do
not freeze values until consumption: live telemetry can replace them between
processes. This proves an observation gap, **not** that an overwrite occurred
in46893630151, nor regression/pre-existing/race attribution.

Another api_ruby_json snapshot immediately before enforce cannot close that
gap. Even putting that snapshot in the same process would not prove the values
used by later independent model reads. Do not repair by repeated setter/task
calls, pausing telemetry, database locks, altered thresholds, shortened waits or
forcing a stop. A native green rerun alone would not explain the old failure.

### Minimum implementation boundary: one-case, temporary diagnostic input

Lead may allocate implementer1 **only**
`tests/suite/tasks/dataset-expansion-enforce-and-resolve.nix`, current SHA256
`851686dffe48e18dc83a3452a8b916d47f658b78b3c7779ca4a446913b700d88`,
4368 bytes/0644, plus its explicitly assigned private quick-check evidence.
Do not edit shared helpers, application task/models, telemetry, pins, workflows,
inventory or other cases. Preserve the exact owned predecessor inverse/mode.
Normal task source remains SHA256
`c1320a6acd2485cae97cccd780a03d969ee9e89589e0f0c39c46b1e03d767702`
/5406 bytes; the Rake declaration remains
`5f18c1630f57f327fac3ce32e46c890c1418845bc4a6612bc77b6742aad78d1b`
/6940 bytes. Bind source anchors against these bytes; drift is a stop, not an
automatic adapter or source update.

Within this test only, stage one temporary Ruby preload in the already-owned
services guest and add its `-r` through the existing run_api_rake_task `env`
argument for the **single existing enforce invocation**. Keep the existing
bundler/Rake command, WorkingDirectory, production environment, three threshold
exports and timeout600. Do not replace it with a direct task call, duplicate
enforcement, new launcher, service, generic recorder or tracked helper file.
The test owns the temporary file through an ensure lifetime; no session cleanup
or lifecycle action is implied. Preserve any pre-existing Ruby startup options
or fail explicitly on an incompatible binding, rather than silently discarding
them. The hook must not pre-load vpsadmin/tasks before ordinary Rake loads them:
task registration depends on the Rake namespace being present.

Use one invocation-scoped standard Ruby TracePoint observer, with recording
strictly restricted to the exact packaged task file, stop_vps method and expected
expansion ID. No trace-wide recording. It observes the existing method and its
outer each block; it does not wrap/replace getters, inject a branch, or execute
SQL. Concrete statement anchors are the guard at95, normal chain call104 and
strict suspension call83, plus the outer each-block completion and method return.
Bind to the actual executable statements, not to the non-executable `begin`
line103. The original task continues to decide and perform its normal action.

Record one safe disposition for the expected expansion: normal stop call reached,
normal guard skipped, strict branch reached, or no target observed. At normal
call104 or strict call83, capture before the action can modify/reload anything;
on skip, capture at the outer block's return. Deduplicate that same iteration when its
block subsequently returns. Missing anchors, multiple target iterations or
multiple task invocations invalidate observation; they are not clean skips.

Read only task locals (`exp`, `exp_cnt`, `now`) and already-loaded ActiveRecord
association targets/attributes. Do not call exp.dataset, exp.vps, referenced,
is_running?, uptime, reload or query methods from the observer. Association
loaded? and target permit recording without filling an unobserved cache. The
dataset accessor already iterates and caches its property collection; select
the same first referenced property from that loaded ordered target. The VPS
status accessor caches the status object if the short-circuit conjunction reaches
it. Separate loaded-but-absent status from an unloaded association.

Limit the record to synthetic expansion/VPS/dataset/property IDs; expansion
state/stop flag, original_refquota, exp_cnt, over_refquota_seconds and maximum;
actual task now/last_vps_stop and loaded threshold constants; cached referenced
value and property update time; cached VPS active-state value and status
running/uptime/update time where loaded. Record loaded/unobserved flags and the
actual branch disposition. Fields available in a cached object do not prove
every corresponding predicate was evaluated. An unloaded short-circuited field
stays unobserved, never zero/false/default. Do not run a second eligibility
calculation as the authority for accepted/skipped, and do not claim a complete
decision tuple where the original guard did not consume one.

Emit a single bounded, recognizably prefixed JSON record through the normal
command output, with method entry/return and target-record completeness. Keep
all names, credentials, SQL, arbitrary attributes, exception messages and raw
logs out. Observer errors retain only a safe error class/invalid-observation
flag; they must not replace a genuine task exception or its nonzero exit.
Do not rescue/suppress original exceptions or emit a success sentinel from an
ensure/at_exit path. A TracePoint return event can accompany exception unwinding;
it is an observed event, not proof of normal completion. The original command
exit remains authoritative. A callback failure must be visible even when the
real task returns0.

After the ordinary enforce command returns, the existing test checks exactly
one complete observation for its target and the normal-stop disposition **before
entering wait_for_chain_after**. Missing/invalid hook, zero/multiple records,
skip or unexpected strict branch fails immediately with the safe record. A
successful shell exit alone is insufficient. Genuine task failure retains its
ordinary services.succeeds failure. Accepted guard execution then follows all
existing chain-done, real stopped-state, resolve, ShrinkDataset, restored quota
and resolved-state assertions unchanged. A failure at any of those boundaries
remains a genuine failed case; this package does not instrument additional phases.

This is a diagnostic input, not intended permanent test behavior or a product
observability feature. Tracing can perturb timing; its result describes this
invocation only. Preserve the original failure and source identities. After the
first result, retain the compact safe finding in existing evidence/design and
remove the hook/preload/parsing assertions in the smallest owning follow-up,
consolidating with an evidence-backed correction if one is justified. Do not
leave a second test mode or general observer behind. If the run succeeds but
does not identify the old cause, report that limit; no automatic removal-and-
rerun campaign or guessed permanent correction is authorized.

### Checks, first result and release criteria

All checks here are **PROPOSED UNRUN**. Minimum quick work after allocation:
`nix-instantiate --parse tests/suite/tasks/dataset-expansion-enforce-and-resolve.nix`
for the changed Nix syntax, and the declared Ruby's `ruby -c` on the exact emitted
preload bytes and interpolated added test Ruby. Inspect the literal command/env
construction and exact task statement anchors against the bound source; do not
execute a synthetic observer rehearsal or unchanged API/browser suite. Syntax
and static anchors do not prove Ruby trace-event delivery: absent/invalid live
observation is deliberately fail-closed in the targeted case.

The diagnostic test source is a substantive deliverable. Commit its intended
changes, pass quick checks and obtain focused independent review before the
long case. Review must cover source binding, cached-only observation, short-
circuit unknowns, no task-exception masking, hook lifetime and no early success.
No review replay of unchanged141 results. There is no API declaration/schema,
client-generation, persisted-format or deployment change; rollback is the exact
test diagnostic inverse, preserving evidence and all original assertions.

After lead accepts that preparation and explicitly releases runtime, propose
**one** ordinary `./test-runner.sh test tasks/dataset-expansion-enforce-and-resolve`
at its fresh committed/evaluated input, normal runner/capture and observation
ownership, attempts1. No full142/native or19-browser replay as diagnosis. The
old parent1274.992139012s (~21m15s), script1211.374769969s and whole-native21448.12s
are distinct planning references, not promises or elapsed-time kill authority.
The hook adds only bounded scalar observation; actual setup/success cost is
unknown. Preserve ordinary no-local-kernel-build constraints and all node effects.

First result disposition:

- Hook/identity/source/parse failure: stop before long chain polling; repair only
  through a new lead allocation. Missing observation is not a product finding.
- Target absent or actual guard skipped: retain exactly what was selected/read,
  and which operands remain unobserved; return the first concrete false boundary
  to lead. A value different from the setter proves that value was not consumed,
  but not which writer replaced it or the cause of the historical failure.
- Normal stop call reached but task/chain/node state fails: preserve the genuine
  failure; eligibility is now separated from downstream effects. No automatic
  second diagnostic, correction, resolve bypass or retry.
- Entire case passes: require the actual StopOverQuota done/stopped VPS and
  ShrinkDataset done/original refquota/resolved expansion, normal parent/script
  exits and current input binding. It validates this diagnostic revision only;
  the old silent skip remains unexplained unless this run supplies causal evidence.

Prior same-head component/141-case passes, reviews, all19 and KB653edcb6/
0090/0091/0093 retain their accepted scopes. Neither a changed-head native case
nor an old successful component implies aggregate qualification at the new head;
ordinary source/input selection and hosted qualification remain separate. No
workflow guard weakening, result import, upstream alignment or CI retry follows
from this brief. Implementer1 is the proposed next owner after lead acceptance
and allocation. All own read/message/prose/tool effects join; design/read
capacity freezes/releases before final awaited report. No automatic successor.

## Current0381 — current-master alignment and integration-only scope (2026-12-03)

Status: sufficient bounded implementation/review brief for lead acceptance and
allocation to retained implementer1. This supersedes any0381 suggestion to keep
component orchestration or leave the browser at2CPUs. User requires at least4CPUs
and has rejected changing independent spec/RuboCop/component workflow behavior.
Lead accepts one later existing full integration bootstrap for the combined
changed inputs/new policy, after quick checks and independent review. This brief
does not grant implementation, runtime, push, integration or deployment.

Prior0371 and its effects are accepted/closed. `dev-session current` confirmed
`2026-11-29-ci-test-performance`; both identity environment variables are absent.
Fresh same-session roster42 confirms architect0/thread
`01a228c9-d801-7d83-9a1e-d8d280ae0ed4`, Astra/xhigh/design/workspace_write,
full_access, and implementer1/Sol/xhigh/implementation/workspace_write. Settings
remain unchanged. Applicable retained full workspace projects/Git/verification/
documentation/KB/session/team guidance and documentation/handoff skills apply.
Current and incoming repository guidance was read, including incoming testing,
localization and KB workflow. Only this existing design document is writable now.

### Evidence, first merge gap and exact alignment boundary

R is `worktrees/2026-11-29-ci-test-performance/vpsadmin`; W is this session's
tracking directory. Accepted clean R head is
`b0f677f4e858bd26d80522b1ec9c23956b2b53f8`, seven reviewed commits over
`9b913695f58789a5d6cf1e10f2b587e101e696fc`. Fetched current target is
`26f577873875f5c402d0b665467b5c3f81421fa5`, which is not its ancestor. K is
`worktrees/2026-11-29-ci-test-performance/vpsfree-kb-contracts`, with accepted
clean head `653edcb62ad44afa664e7cade1ae3f4545748515`, one mechanical five-file
pin over `cd939375d64870264f2a934125001326699771e7`; its nonancestor target is
`80dcb9796fe94d11136646cc951420aba860178b`. Lead already fetched/verified SSH.

First concrete remaining merge gap is current-target compatibility plus the
user-requested scope rollback, not a missing rerun of unchanged b0f evidence.
Retained0214/0365 drift findings remain accurate at their named ranges. Exact
incoming patches establish these intersections; no rebase was attempted here,
so these are semantic/edit intersections, not claimed observed conflict output:

- `2e7ff7b1f`/`d196778ab`: remove the singleton
  `vps/deploy-public-key-and-user-data`; add `vps/public-key` and
  `vps/user-data#script`, `#cloudinit-config`, `#cloudinit-script`. Upstream
  `tests/suite/vps/user-data.nix` ends with literal
  `pkgs.lib.genAttrs [ "script" "cloudinit-config" "cloudinit-script" ] formatScript`.
  Current `tools/ci_inventory.rb:discover_source` accepts only literal attrsets
  or its existing mapAttrs form, so merely rebasing would reject this source.
  `tests/ci-inventory.json` and the storage-helper list in `ci-selection.yml`
  still name the removed singleton. `ci-tags.nix` and `tests/README.md` have
  incoming edits alongside feature additions.
- `1a7682247` updates packaged API/console-router Puma8.1.3→8.1.4 and
  Tilt2.9.0→2.10.0, plus API WebAuthn3.5.1→3.5.2, with their gemsets.
  `0d235bb25` updates Guzzle7.17.0→7.17.2 in Composer lock/PHP packages.
  `tests/webui-prepared-suite.nix` directly consumes API lock/gemset, Composer
  lock and the actual PHP application. Existing preparation/renderer/Client
  evidence at old dependencies cannot prove the new packaged inputs.
- `ddfc1510b` isolates complete node gem subtrees, declared shared/extra files
  and owning package directories, adds scoped exportfs and nodectld YAML restart
  triggers, and registers its existing isolation check. Feature `flake.nix`
  adds the prepared-suite output at a different location. Preserve both. The
  feature has no changes to the node overlay/filter/service implementation;
  do not replace the inherited filters with whole-repository sources or add
  revision/hash salt. Preserve complete gem content, native dependencies,
  provider wrapper and real configuration restart effects.
- `26f577873` changes KB-impact guidance. Preserve it together with feature
  test-authoring guidance; retain incoming source-isolation testing instructions
  and public-key/user-data documentation. No incoming commit changes any of the
  eight component workflow files below (`9b913695..26f577873` diff is empty).

### Remove the unnecessary component-workflow coupling

Restore these eight files to current-target behavior:
`.github/workflows/{api-specs,api-migration-specs,webui-phpunit,client-specs,
console-router-specs,download-mounter-specs,libnodectld-specs,rubocop}.yml`.
This restores their original path-filtered push, PR and manual entrypoints;
migration also retains its schedule. Restore original execution/concurrency:
seven workflows regain `cancel-in-progress: true`; RuboCop retains its original
absence of a concurrency stanza. Migration uses its original
event-specific base/selection and zero-selected-spec handling. Remove feature
workflow_call inputs, cumulative migration plumbing, API attempt-artifact
rewriting and other feature-only behavioral workflow changes. The two existing
comment-only SC2016 annotations in migration/libnodectld may remain for normal
workflow lint; they change no command or trigger. Otherwise target bytes are the
restoration reference. This is a rollback to the
actual owning upstream implementation, not a redesigned scheduler. Preserve
the original13full+13core API topics, actual internal topic-coverage aggregate,
RSpec commands, ordinary RuboCop and check names.

Do not revert the feature's seven added/extended API resource/plugin spec files
or native/backend assertions: their browser-to-mock coverage purpose is separate
from orchestration. In particular retain cluster, dataset snapshot/write,
export, payment/account and request-change assertions and their genuine outcomes.

In `ci.yml`, remove the eight reusable callers and duplicate outward
`api-topic-coverage` alias. Final qualification needs only `select, integration`.
Keep cumulative integration selection, exact native script/parent/input capture,
same-run successful producer/artifact validation, failure-preserving exits,
weekly/manual coverage and existing integration concurrency. Standalone
component failures remain separately visible and required wherever repository
branch policy already requires them. No branch protection edit or cross-workflow
result import/polling/collector is part of this package.

`ci_qualification.rb:289–308`, `select_ci_tests.rb` and `ci-selection.yml` currently
couple component outcomes to `qualified`; remove that coupling coherently:

- Remove remote component IDs from every rule/check_paths entry and delete the
  remote job constant/result-accounting path. Retain the existing local checks
  `selector`, `inventory`, `workflow`, `mock-component`: the latter is the real
  prepared-suite Node prerequisite, not a standalone workflow. Local checks run
  in select; its actual success remains required for final qualification.
- Use `local_checks` for the selection/receipt list in place of
  `component_checks`, retaining the existing checks output only as this local
  list. Remove `component_results`; retain `local_checks_result`. Validate the
  finite allowed local IDs and exact selector-output/artifact agreement. Adapt
  current tests/CLI callers; no parallel legacy adapter or new receipt service.
  Native accounting remains `native_complete` with `qualified:false` until final
  producer/local-check validation; rename the internal deferred flag to reflect
  final qualification rather than unfinished component jobs.
- Final receipt means integration qualification only. Preserve clean head/tree/
  lock identity, complete exact selected/weekly sets, Boolean expected outcomes,
  all attempts/parents, runner/capture failures, producer origins and retry
  context binding. Failed/missing/cancelled selection or native evidence cannot
  qualify; zero required IDs is valid only for the existing legitimate skip mode.
  Do not synthesize independent component success in a skip or full receipt.
- Bump semantic `policy_version: 1→2` and document the narrower guarantee.
  Existing schema/receipt machinery suffices with the explicit epoch and local
  fields; reject epoch1 as a new baseline, leaving its complete evidence intact.
  Do not convert an old mixed-scope receipt or treat an unrun component as passed.

Delete component-only selection obligations rather than keeping empty rules or
misusing `retired:true`. Use the existing skip/skip_except mechanism for paths
owned solely by restored workflows (ordinary component specs, PHPUnit config,
component workflow files and hook/lint tooling). Preserve the real exceptions
`api/spec/spec_helper.rb` and `api/spec/support/**/*.rb`: current preparation uses
them, so they still select mocks plus mock-component. Mixed changes retain all
integration obligations. AGENTS/docs can use the existing documentation skip.
`.ruby-version` is an actual shared runtime/package input, not a spec-only skip:
map it through the existing shared-input core/mock/wire boundary. Remove the
standalone component-workflows local rule; integration workflow changes still
receive existing workflow lint. Unknown runtime/test paths must still fail with
an actionable mapping error; never use a generic ignored runtime prefix.

### Reconcile native discovery and requested browser resources

Update only the existing inventory/discovery/selection interfaces for the actual
incoming shape. Add literal `pkgs.lib.genAttrs [ quoted IDs ] identifier;`
discovery in `CiInventory#discover_source`, consuming the entire literal list,
rejecting empty/duplicate/dynamic/unparsed forms. Do not execute Nix inside Ruby,
hard-code this parent's IDs outside its source, or build a general Nix parser.
Extend the existing source-fixture regression with this declaration and refusals.

Replace the old inventory member with the four exact IDs above, backend layer,
core:false and correct names (`vps-public-key`, `vps-user-data`). Retain
`vps-credentials` coverage; the three user-data cases also exercise normal create
and reinstall and belong to existing `vps-create`/`vps-reinstall` consumer unions.
Replace the explicit remote-common helper member with all four successors.
Preserve both upstream domain tags (`vps-basic`, `vps-user-data`) and feature
namespaced case/layer tags. Map the deleted old source path to its successors
for cumulative deletion selection, not to an executable stale ID. Preserve the
separate reinstall-with-user-data-and-keys case. Predicted inventory change is
142→145 scripts and124→125 parents; actual source/runner equality, not these
numbers alone, is acceptance. Add bounded selection for the inherited
`tests/ruby-source-gem-isolation-check.nix`/`tests/ruby-source-gem-isolation/**`
to their existing `admin/nodectld-minimal-watchdog` integration consumer; retain
the upstream package check as its own documented check, without a new CI caller.

In `tests/configs/nixos/webui-mock.nix:35`, change only
`virtualisation.cores = 2` to `4`. Keep memorySize2048, one browser VM, one
Playwright worker, scriptJobs1, shared fixture lifetime, strict teardown,
assertions and timeouts. User allowed8 if useful; no measured CPU/RAM saturation
supports8 or a benchmark prerequisite. Observed old19-parent28.25min versus
160.54min is scoped historical evidence, not a prediction for the new inputs.
The already-needed integrated verification will cover the evaluated4CPU VM.

### One implementation window, history and recovery

Lead may allocate owner1 one coherent R alignment/rollback/4CPU package: exclusive
feature worktree/index/rebase/commit window, no target branch or integration claim.
Preserve recoverable old b0f head/range and original receipts before rebasing the
seven feature commits onto exact26f577873; recheck target freshness under normal
Git procedure at execution. Do not rewrite incoming commits or another checkout.
Resolve the semantic intersections above and keep the final history free of the
rejected component orchestration: consolidate the correction into the owning CI
feature commits rather than leaving an introduce-then-revert subsystem. Preserve
the seven feature purposes and the intended one-line hover fix. A changed commit
count is permissible only with an explained old→new range-diff mapping; no new
coverage removal or unrelated history cleanup.

Owned edits beyond mechanical rebase are the eight restored workflows, ci.yml,
tools/{ci_inventory,select_ci_tests,ci_qualification}.rb, tests/{ci-inventory.json,
ci-selection.yml,ci-selection-test.rb,ci-qualification-test.rb,ci-tags.nix,
README.md}, the single webui-mock CPU setting and necessary existing guidance
conflict resolution. Keep incoming all-tests/user-data/native source, lockfiles,
gemsets, package isolation and restart wiring intact. flake.nix must retain both
outputs/check registrations. `ci_capture_results.rb`, application/backend/spec
behavior, Playwright assertions and fixture protocols have no new edit need.
An unforeseen conflict requiring their semantic change returns to lead.

Record exact old/new bases/heads, final target-to-feature diff, range-diff and
which patches are equivalent versus substantive rollback/alignment changes.
There are no new schema/data migrations; independently confirm no transitional
migration/history remains. Use normal hooks and scoped commits, no bypass,
reset/clean/stash or deletion of recovery refs. On conflict/new check failure,
retain evidence and stop at that boundary; normal owned rebase abort/recovery
restores the original feature state, not target history. Publication of rewritten
feature history follows explicit owned lease/freshness rules under later lead
allocation. No integration approval exists; later merge requires separate named
repository/target approval and then the short claim/fresh-target/ff-only protocol.

### Quick checks, review and one later native qualification

All checks here are PROPOSED UNRUN. After source preparation, run ordinary changed
Ruby/Nix/YAML syntax/format/hooks, existing `ruby tests/ci-selection-test.rb`,
`ruby tests/ci-qualification-test.rb`, `ruby tools/select_ci_tests.rb
--check-inventory`, and actionlint in the repository-declared environment. Adapt
the existing test groups, not a new harness. Required meaningful controls:

- Restored eight standalone event/path/concurrency/job contracts match target;
  CI has no reusable component calls/duplicate topic aggregate. No API topic or
  example removal. Pure spec changes skip native integration, actual preparation
  support changes still select mocks/local check, and mixed changes preserve unions.
- Source discovery accepts exactly the four successor IDs, rejects stale/unknown/
  duplicate/nonliteral declarations and tag collisions, and selects successor
  cases for both sides of the rename. Full mode returns the entire new inventory;
  no old142 constant, missing isolation-test path or emptied rule can hide a case.
- Final integration qualification accepts genuine successful local/native
  producers, refuses missing/failing local checks or native results, invalid input,
  count/parent mismatches and wrong producer context, and rejects epoch1 baselines.
  Preserve same-run aggregate-only retry proof with original artifact identities;
  delete component retry requirements. Independent outcomes are neither required
  inside this receipt nor fabricated in it. Skip cannot mask cumulative obligations.

Use the existing normal runner listing/evaluation to compare exact current
backend/mock/wire inventory and filters for `vps/public-key`, `vps/user-data#*`,
the full webui mock set and affected shared inputs. Evaluate the VM config to
confirm4CPUs/2048MiB with unchanged workers/scripts. This is metadata acceptance,
not execution proof. Preserve inherited node isolation code; if rebase resolution
actually changes its source/package/service boundary, its full prescribed bounded
evaluation/dry graph/prepared isolation check becomes necessary before native
verification. Do not replay that package campaign merely for inherited byte-equal
code. Stop any unexpected local kernel build under normal verification policy.

Fresh prepared-suite production is required for the changed API/PHP dependencies.
Use the existing prepared-suite/parser/bootstrap and real mock-component commands
from current CI with their actual produced source; retain dependency/source IDs
and required diagnostics. Do not relabel old captures or hand-render replacements.
Reuse one prepared output across required checks/native execution. Quick tests
are normally seconds/minutes cached; fresh dependencies/preparation have no proven
duration here. The first genuine parse/dependency/selection/preparation failure
stops for bounded diagnosis, not automatic repair/retry or a new fixture campaign.

Commit all intended changes and pass quick checks before focused independent
review, then any long verification. Review covers rollback/receipt semantics,
new discovery/selection, rebase resolutions, inherited input preservation,4CPU,
full-history/migration conclusion and KB disposition. Prior reviews and passing
unchanged assertions remain evidence in their exact scope, not approval of these
new source/input contracts. Review need not replay unchanged component internals.

Lead accepts the existing bootstrap consequence: epoch2 has no compatible
ancestor; rebasing also prevents b0f from serving as an ancestor. Ordinary auto
selection must report this honestly. After review and explicit runtime release,
one existing manual `ci.yml` mode=full bootstrap at the exact published new head
can cover the complete new native inventory, all19 browsers at4CPU, new user-data
cases, wire/API/package consumers and new receipt path together. Do not precede it
with a duplicate standalone browser/full campaign. No old-pass import, receipt
conversion, guessed base or cross-run merge. The old whole-native21448.12s and
browser28.25min are cost references, not promises, kill times or speed gates.
Preserve normal runner full-batch failure policy and bounded failure reporting.
One genuine failed result ends qualification and returns its evidence for lead
triage; it does not authorize rerun, weakening or a hidden correction campaign.

Independent restored workflows run through their original triggers. Lead checks
applicable exact-new-head outcomes separately before readiness; a green integration
receipt is not all-CI success. No manual replay of all component jobs solely due
to the rollback. Failures stay visible and scoped; upstream/feature attribution
requires evidence. Neither package preparation nor this design grants CI dispatch.

### KB alignment and final readiness limits

Incoming K80dcb9796 changes only AGENTS/workflow guidance. Retained0366/0367 found
no advisory binding among45controls/60concepts and no affected managed page/capture
for the hover fix; its four managed page pairs are elsewhere. The new CI policy,
discovery and4CPU fixture changes add no product label/route/page claim. Incoming
API/PHP/node dependencies change real runtime inputs, but they are inherited from
current product master and are not newly pinned into K by this package. This is
not a claim that arbitrary dependency changes cannot affect captures.

No new K pin/content/media work is required just because R's SHA changes. Existing
K653edcb6's five-file pin intentionally qualifies immutable b0f, supported by
0090/0091/0093; keep that exact provenance and original0092 failure. If lead still
delivers that already accepted companion commit, owner1 may receive a separate,
sequential K alignment window: rebase it onto80dcb9796, preserve newest guidance,
and leave all five pins at b0f. Compare its final content to the old pin-only
change, run normal relevant quick contract/hooks (`nix develop -c bin/check`),
and record mechanical history equivalence. No hosted/runtime/media replay is
required solely for docs-only ancestry with unchanged effective consumer inputs;
old check identities remain old. K does not attest the aligned R successor.

A future deliberate pin to the new product head would require a named affected
consumer/qualification purpose, immutable published R revision, five synchronized
metadata/lock values, unchanged-other-input provenance and relevant current
contract/runtime qualification. That is not automatic alignment work. No page,
screenshot, production write or new external KB campaign is justified here.
K branch readiness, if delivered, is independent of R integration approval.

Acceptance for this preparation is an aligned, clean, committed, narrowly
reviewed feature with coherent integration-only policy, preserved coverage,
requested4CPU setting, exact history/input evidence and explicit outstanding
native/independent-component results. Final merge readiness additionally needs
the applicable current-head outcomes and a fresh target comparison. Targets
advancing again require bounded renewed alignment, not an assertion that today’s
nonancestor heads are merge-ready. All original failures and old fixed-head/KB
passes retain their original scope; no retrospective qualification or speedup.

No source/check/runtime actions occurred in0381. All own reads, prose and message
effects join; design/read capacity freezes/releases before the final awaited
report. Next dependency is lead acceptance/allocation to implementer1, not an
automatic successor or integration grant. Session remains open.
