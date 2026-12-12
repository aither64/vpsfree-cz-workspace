---
lifecycle: archived
---

# Workspace resource monitoring

## Current status

Phase: upstream fix investigation following the reproduced cold-resume failure.
Product implementation remains authorized by the user's “okay, proceed”, but
production container adoption is blocked. The earlier routing demonstration and
CI passed; the actual cold-resume gate failed on stock Codex 0.165.0. Full
runtime/collector/UI/cleanup packages remain held at that prerequisite.

The user requested checking upstream issues, PRs and unreleased commits before
choosing a production path. Architect0 inspected pinned current main
`4b4a5cf25aa5b064c866218b405c848745fd280f`; implementer1 inspected open/closed
issues and PRs. Neither found an available fix for the required root-thread
cold-resume binding. Exact historical proposal #20520 was closed unmerged;
the closest open draft and merged adjacent changes concern child reload or
startup retries. No native patch, build, upgrade, reduced product scope,
default-branch integration, deployment or session lifecycle action was authorized
by this investigation.

- [Demonstration walkthrough and diagram](demonstration.md)
- [Completed architecture and implementation design](design.md)
- [Technical results](verification/container-executor-results.md)
- [Upstream issues and PR findings](verification/upstream-environment-issues-prs.md)
- [Unreleased main source and restoration ordering](verification/upstream-main-environments.md)
- [Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-29-workspace-resource-monitoring/)

## Phase checklist

- [x] Verify same-session identity, scope and retained team settings.
- [x] Design brief and independent host prerequisites.
- [x] Implement and commit opt-in demonstration with reusable documentation.
- [x] Quick checks and independent final review; findings reconciled.
- [x] Actual native/container integration passed; exact fixture cleanup verified.
- [x] Reconcile product design and prepare user walkthrough.
- [x] Publish feature branch and capture final comparison.
- [x] Final user walkthrough/design handoff prepared.
- [x] Published-head CI: success on exact tested head.
- [x] Revise plan/design for accepted local-container, lifecycle and UI scope.
- [x] Inspect lifecycle matrix, UI/collector contracts, links and preserved evidence.
- [x] Confirm cold-resume binding blocker in reviewed bounded native regression.
- [x] Check latest stable, upstream issues/PRs and unreleased main for a fix.
- [ ] Decide supported production path if stock-native gate fails.
- [ ] Implement runtime/lifecycle and shared resource collector.
- [ ] Implement compact resource UI and visibility-aware fan-out.
- [ ] Implement pressure coordination/admission; complete final checks/review/CI.
- Default-branch integration and deployment require separate approval.

## Scope and decisions

The user authorized: “okay, try to implement the demonstration and complete the
design”. The current architecture retains ONE host App Server/login and uses
stock container exec-servers. Shared bare Git stores and the host Nix store AND
daemon are requirements; worktrees and ordinary writable container storage are
private. No native Codex patch/rebuild or credential copying was needed.

Accepted product scope is now local container executors only, full lifecycle
integration and compact always-visible host/session counters. A new Resources
page at /resources lists sessions with sortable CPU/memory/disk columns. A single
portal collector serves cached latest snapshots to visible tabs; hidden tabs
close their resource streams while server monitoring remains active. Details
are in the accepted plan/design; application implementation is now authorized.

Future pressure policy includes all runnable sessions, with measured >=5 GiB
used for priority rather than eligibility (user confirmed). Minimum cooldown is
hourly; no-reclaim backoff is 6 h then 24 h. Busy sessions resume their task; safe
idle sessions return idle. Unsafe held/queued/goal states defer visibly.

Production boundaries remain explicit gates: cold environment restoration BEFORE
automatic queued/goal work; complete team/utility/native-child/terminal coverage;
legacy compatibility; native maintenance admission; production cgroups and
scanner overhead. Host OAuth stays unchanged, so credential-sharing is no longer
a prerequisite. No production adoption is claimed by the passing fixture.

## Repository and publication

- Repository: `dev-workspace`, SSH remote `git@github.com:aither64/dev-workspace.git`.
- Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-29-workspace-resource-monitoring/dev-workspace`.
- Branch: `2026-10-29-workspace-resource-monitoring`.
- Base and freshly fetched remote master: `c2182254d29c4175c3e9fe4267e5a92dd1da6b79`.
- Final tested/published head: `6c3ec46456f2349ad4e6c37d12b676d1a8f42d67`.
- One logical commit: `test: demonstrate stock container executor tool routing`;
  3 files +732 (README, reusable demo guide, opt-in Go native test).
- Remote feature head verified with `git ls-remote`; comparison captured via
  `dev-session worktree capture-comparison`. No default-branch integration.
- No migrations, schema/production changes, dependencies/pins/generated streams,
  obsolete unmerged history, release or deployment.
- [CI run 41247930258](https://github.com/aither64/dev-workspace/actions/runs/41247930258)
  succeeded on the final head. Archive, creation and fast jobs passed; host
  job skipped by workflow policy. Prescribed utility `ci_run_1` recorded the
  terminal result in verification/ci-run-41247930258-result.json.

## Owners and evidence

- `architect0`, retained Astra/xhigh/workspace-write: demo brief and final
  design, reconciled actual results and remaining gates. Complete.
- `implementer1`, retained Sol/xhigh/workspace-write: bounded prerequisite
  investigation. Real rootless container used shared fixture Git/store/daemon;
  all smoke resources removed. Complete, no source changes.
- `implementer0`, retained Sol/xhigh/workspace-write: all project source/docs,
  quick checks/commits, failure diagnosis/fixes and cleanup acceptance. Complete;
  source frozen for publication.
- `reviewer0`, retained Sol/xhigh/read-only, thread
  `01a189bb-02cd-7252-97af-79088cdb5faf`: independent final review and affected
  follow-up. Complete. Parent owns records and user-facing writing.
- Current execution: architect0 assigned implementation contracts under
  f0aaac2b-dbe2-469b-a436-29690127f4b9; implementer0 owns next proof under
  dd783d3d-702f-4545-a6c0-8036355ceb13. Saved model/effort/access verified.
  Other implementation owners will be assigned only after independent boundaries
  and required interfaces are settled. Parent retains tracking/acceptance and
  user-facing writing. Final reviewer and fresh watchers are assigned explicitly.

Identity was verified repeatedly from exact tracking cwd with `dev-session
current` matching this slug and trusted workspace binding. Both environment
markers were absent in later shells; none conflicted. Roster checked before
assignments; saved settings/access retained. Initial substantive tracking commit
is `073b065d4`. Subsequent records follow normal working-tree checkpoint cadence.

Verification utilities use matching retained/installed catalog digest
`495ef6620926420612ee4988e69d03a4e975e41734a1a5e3208db65fcd731db7`, utility
`dw_af6ea530112c2a5e816254d08d217be90f4f5c713a51db96`, fresh GPT-6 Luna/low
with installed full-access execution policy. Utilities were not added to roster.

## Independent review and correction lineage

High risk classification for a disposable native/container fixture touching
shared-service boundaries; scope is demonstration only. Reviewer0 read general,
architecture/repetition, scope/proportionality and risk/compatibility lanes.

1. Full base-to-head review at `dfb76aff35b2a1a33fa610afeb08619920151403`:
   no Blocking/Important findings. Advisory: ignored root-removal error and
   missing acquired ownership diagnostics. Implementer fixed it at `0feb8a90`;
   parent directly inspected narrow diff and quick checks passed.
2. Run 1 exposed harness failures. Focused general+risk review at
   `57b4cd0d65c09f3335846c42324781a800103b91` accepted isolation/cleanup fixes
   but found Blocking unsupported ephemeral includeTurns polling BEFORE a retry.
3. The final `6c3ec464` removes rejected ephemeral behavior, uses ordinary
   private persisted threads and the existing supported completion helper.
   Reviewer explicitly allowed direct focused inspection/quick checks under the
   narrow-fix rule. Parent verified reduction (+10/-37) and passing checks.
   No additional review rerun or untested expanded contract was substituted.

Whole-series conclusions: one coherent owning test/docs commit, no obsolete
approaches or repeated dependency/pin streams; NO MIGRATIONS. Reviewed history
and exact old/new heads remain here and in run receipts. Architecture/scope
review stayed applicable across narrow corrections.

## Verification results

Quick checks: repository `nix develop` Go compile/skip tagged
`TestContainerExecutorDemo` without opt-in (explicit SKIP, no native dispatch),
gofmt and diff/cached whitespace checks. Final compile/skip passed in 0.046 s
against final source. Hook declarations/core.hooksPath absent; normal commit -F
under Nix used, no bypass. Actual installed native `exec-server --help` and
experimental schema generation verified environment selection fields.

**Run 2 passed:** head `6c3ec464`, exit 0, 25.818 s including launcher / 17.92 s
native test. Actual exec/stdin/patch/image dispatch in both rootless containers;
host/sibling sentinels intact; shared fixture Git/private worktrees; read-only
store write denial and host Nix daemon 2.34.9 read; unknown/disconnected executor
errors without host fallback. No real credentials or external model inference.

- [Run 2 log](verification/demo-run-2.log)
- [Run 2 receipt](verification/demo-run-2-result.json)
- [Exact cleanup acceptance](verification/container-executor-496923579/acceptance-cleanup.json)

**Run 1 failed:** head `0feb8a90`, exit 1, 26.657 s. Actual alpha exec completed
251 ms, but the fixture polled persisted history on an ephemeral thread. It also
misread Podman warning stderr as container names and enabled optional plugin
marketplace/unauthenticated featured-plugin discovery. Run 1 was not local-only;
it used no real credentials/external inference. Failures were diagnosed before
retry. Final fixture disables plugins/apps/remote-plugin discovery and uses
private ordinary persisted threads. No Codex rebuild or engine change occurred.

- [Run 1 log](verification/demo-run-1.log)
- [Diagnosis](verification/container-executor-1313645491/diagnosis.json)
- [Reconciled cleanup](verification/container-executor-1313645491/cleanup-reconciliation.json)

## Cleanup and next action

Both earlier demo runs' exact fixture resources are reconciled and removed;
raw evidence remains linked above. No live service, shared pause process, other
session, machine claim or lifecycle state was changed. Current project source
begins clean at published/tested 6c3ec464; fresh origin/master remains c2182254
and codex-web d3a29bee at the implementation-start checkpoint.

Complete the proof package, commit intended code and pass quick checks before
independent final review. Run uncertain native/container checks only afterward
with a fresh prescribed Luna/low utility. Report any stock-native capability
failure promptly; do not weaken a gate or silently add a Codex rebuild. Publish
feature branches after checks; retain this open session and all feature refs.
No archive/delete/stop/cleanup of the development session is scheduled.

## Source checkpoint before the cold regression

Implementer0 recovered official rust-v0.165.0 source to an owned temporary
inspection directory after the old store source was collected; no native build
or upgrade occurred. Generated schema from the installed binary confirms resume
has no environment selector. Source tracing reports cold resume initializes
environment selection from the server default, and native persisted context does
not retain the thread selection. Default-none would lose execution; mixed legacy
local default may permit host execution before later rebind. This remains source
evidence pending the bounded native regression, not a failed run or final product
conclusion. Architect0 owns architectural reconciliation; no production creation
or dependent package is released through that gate.

### Cold gate implementation/review

Implementer0 completed additive proof commit
`e6fc43e54eca256c421d0214c8fe2c7038e76d46` atop preserved passed baseline
`6c3ec464...`; canonical base unchanged c2182254. Clean tree, two coherent proof
commits. New 2-file diff +103/-4, no production/dependency/migration changes.
Quick Nix compile/skip 0.057 s, gofmt and whitespace checks passed. Exact schema
confirms loaded Thread.environments is emitted; actual sentinel command remains
essential to product gate. Public API absence and source citations are saved in
[stock cold-resume source evidence](verification/cold-resume-source.md); downloaded
inspection source removed. No native build or upgrade occurred.

Reviewer0 assigned final review `d63334f3-73ba-4980-8437-350c6d02fa68`, same saved
Sol/xhigh/read-only, all four lanes, before uncertain native execution. Native
run unlaunched. Collector/UI contracts are recorded but dependent production
packages remain unreleased through the cold-binding gate.

A truly independent read-only check is assigned to implementer1
(`27e70e35-bbc7-4827-a045-a7240638b815`): determine whether an official newer
stable Codex release already fixes pre-auto-work environment restoration. No
upgrade/install/build is authorized or performed. This avoids proposing a costly
native patch if a supported stock dependency exists; absence remains an honest
result, not a reason to scan broad upstream history.

### Cold gate independent review

Reviewer0 completed all four lanes at e6fc43e5. No Blocking/Important findings;
whole series remains two coherent proof commits, no migrations/dependencies or
obsolete history. Advisory: distinguish absent from empty wrong-root sentinel.
Implementer0 is making that narrow fix in the new owning commit; direct focused
inspection/quick checks suffice before native run. Restart/client/cleanup order
and desired-contract failure semantics were independently checked.

Independent read-only public-source check found official stable rust-v0.166.0
(commit 6ff1e1ca3b30fc8b914720681fcf5fe62e95f856) but no evidenced pre-auto-work
binding fix; no upgrade or build was attempted. Release/source citations are
being saved by implementer1. Actual stock0.165 regression remains the immediate
gate, not an assumed passing upgrade.

The sentinel advisory was fixed in amended owning commit
`36f068346c02ed61a1769e5ea1240d65579e0546`; direct focused inspection confirmed
host/beta absence is distinct from empty files (+5/-3). Quick compile/skip
0.045 s and whitespace checks passed; tree clean. A fresh prescribed Luna/low
utility `cold_gate_run_1` now runs the exact manifest once, including
CONTAINER_EXECUTOR_COLD_RESUME=1. Actual result remains pending; release gate
failure will be reported as failure, not observational success.

[Latest stable source feasibility](verification/latest-stable-cold-resume.md)
records implementer1's completed read-only check. No supported stock0.166
pre-auto-work binding fix was evidenced; no update/build was performed.

## Actual cold-resume release gate result

FAIL on `36f068346c02ed61a1769e5ea1240d65579e0546`, exit 1 after 27.654 s.
The single prescribed actual-binary run repeated passing baseline routing,
then restarted the private App Server with the same database/configuration.
Cold resume returned `environments: []`; the next actual tool call returned
“No usable execution environment is available.” Host/alpha/beta sentinel files
were all absent. This is an explicit native capability failure, not a harness
crash or observation labelled PASS. No host fallback occurred with default-none;
that refusal still fails the required lifecycle functionality.

- [Cold run output](verification/cold-gate-run-1.log)
- [Run receipt](verification/cold-gate-run-1-result.json)
- [Release gate artifact](verification/container-executor-1540340711/cold-resume-gate.json)

Implementer0 is reconciling exact fixture root /tmp/container-executor-demo-407241217,
containers ending -alpha/-beta, original PID 648160 and restarted PID 650155;
watcher observed both PIDs and root absent, with teardown no errors. No retry,
upgrade or native patch is authorized by the failed gate.

A product decision is pending through the user question: minimal executor-binding
Codex fix plus one native build; wait for a stock fix; or explicitly deliver
independent host/resource UI first and defer containers. No answer will be
inferred from elapsed time. One-host authentication remains unchanged; this
blocker is execution restoration, not credential sharing.

Cold-run exact cleanup acceptance is complete: both recorded native PIDs/groups
648160/650155 absent, private root/store/runtime absent, scoped process scan
empty, no Podman invocation recreated deleted state. See
[cleanup receipt](verification/container-executor-1540340711/acceptance-cleanup.json)
and [cold-gate walkthrough](verification/coldgate-results.md).

Reviewed regression head 36f068346c02ed61a1769e5ea1240d65579e0546 is published
on the feature branch, remotely verified over SSH; fresh origin/master remains
c2182254, comparison captured. Publication is a reproducible failing capability
proof, NOT production readiness or a passing cold gate. No integration/deployment.
The previous baseline run/CI evidence remains attached to 6c3ec464.

CI run 41322045115 started automatically on the published regression head.
Its ordinary checks do not enable the opt-in cold-resume gate; any CI success
must not be confused with supported lifecycle behavior. The native gate remains
explicit FAIL and production adoption remains blocked on the user's requested
scope decision. No native build, dependency upgrade, lifecycle workaround or
partial UI delivery has been started in lieu of that decision.

## Upstream investigation completed 2026-11-01

The user's request to check upstream issues, PRs and unreleased commits is
complete. Architect0 inspected main at
`4b4a5cf25aa5b064c866218b405c848745fd280f` (commit time 16:44:41 UTC),
including cold startup, persistence, capability-root restoration and idle-work
ordering, plus targeted changes since the 0.166.0 tag. Implementer1 independently
searched open/closed issues and PRs and inspected candidate diffs/tests.
Retained settings/access were preserved; assignment IDs were
`c7eaad42-1cf7-4c4c-b279-ae7eab593f75` and
`b092b301-0e2e-4453-8f74-78dd8a6732b2` respectively.

- Exact proposal [#20520](https://github.com/openai/codex/pull/20520) persists
  selections and restores before spawn, but is a closed unmerged draft. Its
  head is not an ancestor of pinned main; current startup/persistence code
  also lacks the behavior, so the conclusion does not rely on ancestry alone.
- Open draft [#31116](https://github.com/openai/codex/pull/31116) covers child
  reloads and explicitly excludes normal resume. Merged #55375 and #57866
  cover child eviction and transient startup retry, respectively.
- Main still supplies neither explicit nor inherited environments on public
  cold resume and falls back to manager defaults before idle lifecycle work.
  Persisted capability roots decorate existing selections; they do not restore
  a missing selection. No evidenced equivalent fix or fixing prebuilt was found.
- Closest open issues report executor unavailability/disconnection, without the
  demonstrated restart-to-empty-selection reproduction or an established fix.

Parent read both completed reports and accepted their bounded conclusions.
Detailed queries, immutable source links, PR states and coverage limits are in
[the PR report](verification/upstream-environment-issues-prs.md) and
[the main assessment](verification/upstream-main-environments.md); the latter
is source analysis, not execution proof of main. Design opening is reconciled.
No source edits, tests, upstream posts, native build, upgrade, deployment or
session lifecycle action were performed by this investigation. Routine findings
and tracking updates do not trigger another mandatory deliverable review.

Next: choose a separately authorized native fix/build, wait for an upstream
fix/release, or explicitly change scope. The accepted full lifecycle scope and
failed production gate remain in force; no choice is inferred from this search.
