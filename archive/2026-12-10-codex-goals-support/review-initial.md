# Initial independent final review — G3 / W3 / CW162

Initial final review completed on 2026-12-10. This lead-saved record preserves
reviewer0's report and decisions; the complete original report is in the lead
conversation. Remediation is required before native/package integration tests.

Reviewer: retained independent `reviewer0`, native thread
`01a25f26-7d85-72f2-a335-9b760f0991fc`; saved and actual `gpt-6.1-sol` / `xhigh`
/ read-only. Native review turn `01a2603d-99b7-7dc0-bd89-85a73f322fd9`.
No authorship or nested agents. Risk High; general, architecture/repetition,
scope/proportionality and risk/compatibility lanes all completed.

## Findings and lead disposition

### B1 — Blocking: Pi fork submits an unsupported automatic-goals field

General and risk/compatibility lanes; P3 commit
`3427c8090a491e05fb1cd2e66508719f34f2f905`.

DW `portal/internal/web/server.go:1594` projects package-wide
CodexAutomaticGoalsSupported onto Pi pages. `configurePiSessionPage` does not
clear it. `templates/session.html:315` renders a checked automaticGoals control;
`static/app.js:2966` treats the fork form without a backend select as supported,
and `static/app.js:8527` serializes the bool. `pi_fork.go:93` strictly rejects
unknown fields, so ordinary Pi forks fail HTTP400. Existing hydrated fixtures
used hand-built pageData with a zero capability flag and missed the real render.

Smallest requested correction: follow actual destination capability. An
inheriting Pi fork must omit the control/field, while Codex destination new/plan
forms retain their capability. Keep strict Pi API and prove actual
capability-present page rendering plus shared serialization.

Lead accepts B1. Owner4's bounded adapter projection and existing actual-route
hydration→strict endpoint regression are released with the unrelated known Node
extraction correction in a four-file source-only window. No Pi goals or new
shared backend-name branch is authorized.

### I1 — Important: positively disabled native goals block fresh off creation

Risk/compatibility and general lanes; P2 commit
`f24a9200516d280cadbd4842aae1082882ba8d74`.

DW `portal/internal/workspacecodex/goal_policy_activation.go:159` (also38/62/172)
returns native GetGoal ErrGoalsDisabled. `libexec/dev-session:1432` calls
preparation for every new creating session, and6565 maps absent choice to false.
An explicit operator features.goals=false therefore leaves pending state and
blocks genuinely new CLI/portal sessions even with automatic goals off/omitted.
Native default-enabled source proof does not exclude this supported override.

Smallest requested correction: permit proven fresh off/omitted creation with
positively disabled native goals, preserving accepted ID, original owner,
settings/receipt proofs and no automatic grant. Enabled mode still refuses.
Do not treat disabled as absent for forks or existing state: the unavailable API
cannot prove that a copied/stored active goal was paused before later re-enable.
No generalized fallback or forced feature enablement is requested.

Lead accepts I1. Architect0 owns the sufficient fresh-only proof/check brief;
owner0 owns correction in goal_creation.go/test and goal_policy_activation.go/test
after explicit release. Shared Append, provider handoff and ready setting
semantics stay strict. Enabled schema1 tagged native fixture remains unchanged.

### I2 — Important: provider replacement permanently invalidates the open goal UI

General, architecture/repetition and risk/compatibility lanes; P3 commit above.

DW `static/app.js:1838`,2023,6475 and `static/goal-ui.js:139`: normal authenticated
provider handoff changes currentThreadId and transcript ownership, but goals call
invalidateGoalPage, permanently set goalPageInvalid, retire/clear the goal view
and suspend policy UI. initialGoalBinding never resets. Later goal reads are
ignored. A copied paused goal becomes invisible, a new automatic goal is not
shown, and idle active-goal Stop eligibility cannot be obtained. Existing
provider completion refreshes transcript without reloading the page.

Smallest requested correction: preserve stale-generation rejection and either
rebind via the existing authenticated route/refresh owner or expose clear
reload-required feedback/action. No new polling or rebind framework. Cover an
actual thread replacement followed by new-thread goal observation.

Lead accepts I2. Owner4 has bounded diagnosis/approach and additional-path
proposal, separate from its released B1/Node files. Existing feedback/UI
conventions govern. No broader provider mechanism is authorized.

No further Blocking, Important or Advisory findings were reported. These were
source-traced scenarios, not runtime reproductions. B1 must be fixed; I1/I2 need
fixes or explicit decisions before longer integration checks. Lead chose fixes.

## Reviewed exact ranges

| Repository | Base → head | Reviewed head tree |
| --- | --- | --- |
| CW | d69f424f00757c503f34ec54aab0aa118ec137e4 →162f2ace125c5324cc30f70f18971b0415651cd0 | ff4dc9e23ecbbb1edbfb7017866443615a27708f |
| DW | installed/current-default57aebea9033e3dd683e9563e57801ff4593c814a →f991bc29705201792b7f6c79cf2844b5de26ec38 | 08a8dbc8c3945aac23c6f605f8714a590f1f1db6 |
| Workspace | current-default2dddf8739b043d944dd139b90d60b33cf68d02bd →98e1fc0aa6fa02617dedd2c5e186f37b37804150 | a9e4ffaa45832614c19db5aff9e66a66ce1ab366 |

Reviewer also inspected cumulative DW c014e003e6b0d91dd812ea8b65bfc9dee91d7205..G3,
original Ffd48d430cd817ff5006dc7634a1219519fd0c9c4 series/range-diff/composition,
and workspace registered-original978b70d691021325e43883ac9415fe489bb93bf0 ancestry.
Exact heads and three clean worktrees were reconfirmed during review.

## Independent conclusions

- Scope/proportionality: mechanisms implement requested native goals, automatic
  choice, compact UI, safe Stop, creation/fork/provider recovery and future
  defaults. Native owns state/accounting/continuation; preference holds only
  consent/pending; existing sync owns reads. No speculative subsystem to delete
  was found. Do not expand remediation into a framework or broad native matrix.
- Whole history: coherent CW1, DW pin/P2/P3/P5/separate D, workspace defaults plus
  one pin. Five installed ancestors are unchanged. Fixture F is absorbed into
  P2; G2→G3 contains only three accepted test fixes. P2/P3/P5 composition is
  substantive, not blanket equivalence. No obsolete Incarnation iterations or
  abandoned readers remain. Backup refs preserve provenance without redundant
  final commits. D remains an independently reviewable baseline-test fix.
- Repeated streams: one final CW selection with aligned Go/Nix/vendor inputs;
  one final nested workspace runtime pin. Superseded provisional pins are
  consolidated. Extension/sibling/follows topology is preserved. No redundant
  stream remains. Later fixes should fold into owning commits and single pin.
- Migrations: **no database or native-goal migrations**. Policy1/browser6 are
  first-unreleased final formats. Genuine request/draft2/3 and Pi4/5 predecessors
  remain supported; strict journals persist. Marker1 is capability, not consent;
  absent marker preserves predecessor argv and unknown versions refuse. No
  abandoned transitional reader/migration. Live authority proofs remain separate
  from preference. Effective revocation/nonactive-goal rollback constraints stay.
- Consumers: CW optional goal/Stop APIs preserve required conversation.Client.
  Reviewer inspected optional adapter/standalone raw client and actual DW pin.
  Workspace→extension39470→DW→CW direction remains; no native upgrade/top-level
  override. Idle cutover still owns registration replacement. Reads stay passive;
  partial writes/Stop are not replayed; accounting/budget remain native. B1/I1/I2
  are the identified consumer gaps.
- Documentation: appropriate reachable project-owned homes through CW README→
  reference, DW README→session/portal/provider→automatic-goals, and workspace
  catalog instructions. Individual checks/heads/rollouts stay in session records.
  No lost safety/recovery/upgrade path, prerequisite or old anchor; one linked
  authoritative policy contract. Factual exceptions correspond to B1/I1/I2;
  no documentation restructure requested.

## Evidence and limits

Reviewer read mandatory skill/all four references, repository AGENTS, applicable
routes, documentation/performance guidance, packet/P4 final closure, source and
neighbors. Only read-only dev-session identity/roster, Git metadata/diff/range-diff,
text and own native JSON projections ran. A mistargeted diff failed and was
corrected; overbroad read-only store-file search was interrupted (exit130).
All reviewer sessions/cells are terminal, with no background/service effects.
No source/index/edit/test/build/eval/native fixture/service/CI/fetch/push/claim/
deploy/merge/lifecycle mutation or nested agent occurred.

CW CI success is supplied evidence. G3 exact CI FAILURE was acknowledged from
state, not queried by reviewer. Old G/G2 failures remain failures. Native product
fixture f579… remains compile-only; native-default fidelity is source evidence.
Rich package evaluation still needs declared patched Pi SDK source. Product
continuation/Stop/budget and package acceptance remain unexecuted after findings.

After this review, owner0's actual G3 CI logs established six stale browser
extraction failures, while all25Go packages, Ruby403/6606 and SessionSmoke passed.
That separate fixture correction is owner4's; it is not an invented root cause
for the review findings. See state/P2/P3 evidence for current disposition.

Session remains active; no merge/deployment approval or final readiness claim.
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-10-codex-goals-support/

## Remediation release checkpoint

- B1 and known G3 Node helper failures: owner4 has four source-only paths
  pi_workflows.go, pi_fork_test.go, pi_fork_hydrated_test.cjs and
  codex_providers_browser_test.cjs. Existing declared Node group and real-route
  Pi hydration→strict endpoint checks required; no API weakening.
- I1: lead read architect's final design1136+ in full and released four
  creation/activation source/test paths to0, message8994bb05-74eb-48cf-8ef5-6d94d3b31e4d.
  Only proof of original unstarted root permits desired-off exact disabled
  response locally. Shared exported Append/P5/ready/copy remain strict.
- I2: lead selected the review-requested visible reload option. Owner4's three
  additional paths app.js/goal-ui.js/goal_browser_test.cjs released via
  6e85dc69-98ce-4a87-b37e-6cb36d3a6e93. Original route/epoch retirement stays;
  fresh page binding recovers the new lead. Main directly applied required
  writing and supplied final literals: "Conversation changed. Reload this page."
  and "Reload this page to view automatic goal settings."

All source changes are still pending checked owner handoffs. P4 keeps index/
history/publication held until both complete deliveries are accepted. Direct
focused inspection/checks apply to requested narrow fixes under review step9;
affected-lane review is needed only for a newly unassessed design or boundary.
No actual native/package run or final readiness claim follows from release.

I1 direct verification: lead inspected both production diffs, the original
current-manifest/socket validation and exact owner commands/results. Accepted
271+/26- four-file packet on G3 (p2-review-i1-blobs.json): activation.158s, actual
owner20cases.645s and compile-only.066s. Initial changed-ID negative assertion
setup failure remains in evidence, corrected without further production change.
Private fresh desired-off tolerance and exported strict wrapper match I1's
requested narrow correction; no unassessed boundary or affected-lane rerun is
needed for I1 under step9. Commit/tree binding and other findings remain pending.

B1/I2 direct verification complete: lead inspected Pi adapter projection, app
replacement invalidation, goal/policy retirement/reload handling, final copy,
existing template semantics and focused test receipts. B1 actual route→strict
Pi Chromium/Firefox and positive Codex/strict API tests passed. I2 one-shot
reload with late-response rejection and fresh active-goal/idle Stop observation
passed. An inherited dialog ARIA mismatch was returned and corrected only in
goal-ui/test; final direct sample verifies ordinary/dialog vs reload metadata
and unchanged final copy. Final affected12/0/3 explicit skips.451s is separately
attributed from earlier14/0/1 with shipped client fixture; unchanged235Node/
realPi coverage retained. These implement review-requested narrow solutions
without new rebind/polling/framework or unassessed boundary; step9 suffices, no
affected-lane rerun. All three findings are locally addressed/accepted.

P4 exclusive complete11path fold/publication and ONE pin update released via
39287d63-ee11-4cf3-9c58-b24225257bad. Commit/tree/remote binding is pending;
no native/package or new CI success is inferred from local correction acceptance.
