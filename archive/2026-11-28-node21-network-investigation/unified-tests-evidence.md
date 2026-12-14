# Unified watchdog test package

Current result: published `a2c7a56f` run49280578925/attempt2 passes selected
integration qualification:29scripts/9parents, including all22watchdog cases and
the previously failing browser scenario. Attempt1 remains recorded as failed.
See “Final selected integration outcome” below for evidence and limits.

Owner: implementer0. Source baseline: `b9559e06fd6455c7c1c8c25bcdf92f7822163072`.
The prior packaging investigation remains parked; none of its checks resumed.
Runtime/spec/docs and the sole index/commit window belong to implementer1.

## Source handoff

Only three project files changed: `tests/suite/admin/nodectld-minimal-watchdog.nix`,
`tests/ci-selection.yml`, and `tests/ci-selection-test.rb`. Inventory is unchanged:
existing backend/noncore scripts remain `admin/nodectld-minimal-watchdog#recovery`
and `admin/nodectld-minimal-watchdog#watchdog` (6+16 distinct examples).
The new exact policy path maps through `node-control-runtime`, preserving its
existing union and both backend scripts. Scheduling cost remains the existing
default10; changed full-parent duration is unknown and no timing-only run occurred.

The fixture removes simulated transaction progress. In one guest call it starts
the pending required AMQP operation, waits at most5s for the original PID marker,
then immediately rejects real SQL traffic before the10s accelerated deadline.
Atomic status snapshots retain real transaction/AMQP timestamps and add only a
capture timestamp. Fresh cursors, both elapsed deadlines, a pending fixture
operation, a completed failed two-reason decision, responsive control and identical
wrapper/child are required. Three increasing capture timestamps sustain that
assertion. Cleanup restores SQL even after failure. Restoration requires one fresh
healthy-authorized restart (both reasons or remaining AMQP), removal of old PIDs
and completed real mail/DNS transaction work. Existing transaction-only, AMQP-only
and stopped-child cases now require fresh exact authorization logs and exactly
one restart. Recovery, pause, operator and startup coverage remains.

## Quick checks

- Root declared `nix develop .#vpsadmin`: selector61 tests/823 assertions,
  qualification33/195, inventory check, touched RuboCop: all pass.
  Selector subprocess alone uses the retained minitest GEM_PATH and clears
  Bundler variables; lint retains the natural root bundle.
- `nixfmt --check` and `nix-instantiate --parse` on the fixture: pass.
- Fixture Ruby plus both Nix-rendered full script bodies compile.
- Existing composition harness against final rendered bodies: both script orders,
  fresh startup/fast profile, unlock failure semantics and22 unique registrations
  pass. These are prerequisite checks, not a VM execution of new outage assertions.
- Owned diff whitespace passes. No project index/commit/hook mutation by I0.

Logs and render inputs: `raw/unified-tests/{quick.log,fixture-final.log,rendered-final-check.log,render.nix}`.
Final handoff SHA256:

```
860ad4075be8129f8981f8a47103e376637cd3b8e0ed927b86fa65f2f3b585c0  tests/suite/admin/nodectld-minimal-watchdog.nix
58c7e2582a61aca93b311dcdb836ffb003934b7cec2ae4bb79f141e8deba328b  tests/ci-selection.yml
c66fd9aaacac7fad5aea9755664995a37b883907fa1a2aef2436a8100c54fa0b  tests/ci-selection-test.rb
```

## Remaining dependency

Final committed candidate selection is verified below. Long VM/test execution requires final independent
review and lead release; no VM, package realization, push, merge, deployment or
lifecycle action occurred. No schema/migrations or dependency stream changes in
this package. Raw data is small, ignored and retained for final-head verification;
no output roots created or peer roots touched.

## Final-head verification passed

Implementer1 committed `ba5a8cb873656e760b4d773f97111ed43cd62fb6` on
`28a89129db914db7b459a419187938f62bc11f81`; all three handoff hashes match.
Clean source and current identity/roster were verified. Fresh installed-policy
Luna/low utility `/root/unified_native_selection` ran the config/render-input
evaluation and native CI-tag union listing once. Tool53588 exited0, all owned
sessions terminal,10:07:34–10:11:49UTC (4m15s).

Exact command: `./test-runner.sh ls --filter 'tag=ci-case-admin.nodectld-minimal-watchdog..recovery || tag=ci-case-admin.nodectld-minimal-watchdog..watchdog'`.
It lists exactly the two existing scripts. Both retain backend/node-control
tags, one script worker, schedulingCost10 and two machines/10CPUs/10240MiB.
Actual final rendered bodies equal the previously quick-checked render; Ruby
syntax and the existing composition harness on these actual bodies pass for
both orders and22 unique registrations. No component suite was rerun by I0.
Logical index equality and clean HEAD were checked before/after.

The3 handoff hashes match both checkout and Nix source. The new policy is in
that source (SHA256 `7857f99e1466c334be29b049f416bd250598cd11da03c0ca9f6818d638b53078`).
Final receipt: `raw/unified-tests/final-ba5a8cb8/final-input-receipt.json`.
Logs: `evaluate.log`, `native-selection.log`, `render-check.log`, terminal status.

- Source: `/nix/store/il6frswlg6yry7pg81jy0jim9i69xyqp-source`.
- Config: `/nix/store/qyaymkjiyx41inr6xm2m7kplrm2c74cc-os-test-admin-nodectld-minimal-watchdog.json`.
- Config drv: `/nix/store/gg2h1winc23dxwcy2jv8c22q277av340-os-test-admin-nodectld-minimal-watchdog.json.drv`.
- Recovery body SHA256: `f8218ad910a2df59c85cc0de5ca2666aa9105ab028bf7d623fd688c3502ad5e7`.
- Watchdog body SHA256: `a4096f67fa464f0d63c5a526c6e386d706178fc73e90ffa4ffcc48fcda03499d`.
- Flake lock SHA256: `27d2d45b7309575e20cea550ca28224a7be6b45f9b968c61d4133385997f4054`.

Only source/test-runner snapshot preparation derivations were realized. No VM,
service, kernel, livepatch, CI execution or packaging check ran. No output roots
were created/touched; store references do not claim GC protection. Raw copied
inputs/evidence remain for review; later execution must build/root its own inputs.

Package complete for acceptance. I2 owns commit/history provenance and the
separately reassigned packaging check; old I0 packaging work remains parked.
No migrations/dependency stream changes in I0's3 paths. The dual-outage runtime
assertions remain unrun pending independent review and lead release.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-28-node21-network-investigation/

## Obsolete b955 artifact retention

At lead direction, the old I0 isolation attempt's disposable copies were removed
on2026-12-14 after the old native check/diagnostic were terminal and I2 confirmed
no queued/current use or planned resume. A fresh process scan found no references
in cmdlines, working directories, file descriptors, mapped files or mount records.
Only `raw/i1-isolation-b9559e06-a0e3c2/packet/`'s baseline+10 variant directories
and `diagnostic/{upstream,upstream-libnodectld-metadata,upstream.tar}` were removed.
All27 retained logs, manifests, diagnostic programs and result files were hashed
before/after and unchanged. Root size fell361536KiB→1448KiB (360088KiB reclaimed).
Exact scope, quiescence and retained hashes are in that attempt's
`retention-cleanup.json`. No roots, store paths, peer artifacts, project source,
Git/index state or lifecycle state were changed. No package evaluation ran.
The newer package check belongs to implementer2 and uses fresh inputs.

## Native listing reuse for the reload correction

Verified clean revised head `0a42344744a5c647eed626e0abb4f69c3f8090c0`
against tested `ba5a8cb873656e760b4d773f97111ed43cd62fb6`, same base
`28a89129db914db7b459a419187938f62bc11f81`. Full Git tree comparison finds
exactly6 changed paths: config, daemon, DB probe, config/probe specs and the
operations paragraph. All other tracked blobs/modes are equal.

Explicitly compared385 registration/render/runner/package input blobs across
tests, tools, workflows, NixOS modules, packages and nodectld plus root flake,
lock, runner, Ruby/version and gemspec inputs. The fixture, network common,
seeds, machine definitions, make-test/all-tests, tags, inventory, selector and
qualification drivers are equal. Fixture SHA256 remains
`860ad4075be8129f8981f8a47103e376637cd3b8e0ed927b86fa65f2f3b585c0`;
flake lock remains `27d2d45b7309575e20cea550ca28224a7be6b45f9b968c61d4133385997f4054`.
The pinned framework is unchanged. The6 Ruby/docs changes are packaged runtime
or focused specs/documentation, not executed registration/render definitions.

The completed ba5 native listing and rendered-body prerequisite evidence can
therefore be reused for unchanged registration/selection/render semantics.
Keep the PASS attributed to ba5/tool53588; no listing or evaluation was repeated.
This establishes the same two backend script IDs and22 registrations, not the
revised runtime's correctness. Full Nix source/config/bundle/VM identities are
not asserted equal. I2 owns affected component evidence; implementer2 owns fresh
package inputs/checks, followed by review and published CI on the revised source.
No CI/VM/push/Git writes or longer merge preparation occurred here.

Exact mode/blob comparison and retained listing/body identities are in
`raw/unified-tests/reuse-0a423447.json`.

## Published CI selection artifact (execution not assessed)

Read only the completed artifact `16741318424`,
`ci-selection-49270319387-1`, from
[vpsfreecz/vpsadmin integration run49270319387 attempt1](https://github.com/vpsfreecz/vpsadmin/actions/runs/49270319387/attempts/1).
Producer context binds clean source `0a42344744a5c647eed626e0abb4f69c3f8090c0`,
tree `eef9c278400ba5c0ac24f621cf20fdd69b368d66`, the unchanged flake lock and
push event. Artifact ZIP SHA256 matches API metadata:
`895f612765966b5015cdf8e41abcc8b6605dce4cda6bdc9a9b7d9d6d118b2ad7`.
The selection/inventory digests match producer context using the qualification
driver's compact-JSON hashing convention.

The selected cumulative baseline is `28a89129db914db7b459a419187938f62bc11f81`
from qualifying run49181506806 attempt1. Policy version remains2; this
artifact's policy digest is `e233ba733a28d842e7618f6a8c89a5de4663689a7e17c038b41a54191e133679`.
Selection is automatic affected mode (`requested_mode=auto`, `mode=selected`),
covering32 changed paths. Rule composition is the union of
`node-control-runtime`, `shared-environment`, `exact-scenario` and
`qualification-policy`, with duplicate obligations removed.

Required: **29 distinct scripts**, **8 backend +20 mock +1 wire**, across9
parent definitions (7 backend parents,1 shared browser parent,1 wire parent).
Both watchdog scripts are required backend coverage, not deferred:

- `admin/nodectl-read-and-queue-control`
- `admin/nodectl-refresh-and-runtime-state`
- `admin/nodectld-minimal-watchdog#recovery`
- `admin/nodectld-minimal-watchdog#watchdog`
- `services-up`
- `tx/invalid-signature`
- `vps/migrate-with-data-check`
- `vps/start-stop-restart-boot`

All20 WebUI mock script IDs have prefix `webui#`:
`admin-cluster`, `auth`, `incident-escalation`, `jumpto`, `misc-pages`, `navigation-readonly`, `networking-dns`, `security-advisories`, `storage-backup-export`, `support-pages`, `theme`, `transactions`, `userns`, `users-admin`, `users-self-service`, `vps-admin-core`, `vps-admin-ops`, `vps-lifecycle`, `vps-user-core`, `vps-user-ops`.
The single wire ID is `webui-protocol`.

Deferred: **119 distinct backend IDs**, no mock/wire IDs. Deferred domain
counts are admin6, alerts4, client1, cluster5, console-router1, DNS3,
download-mounter1, network5, node1, pool1, storage43, supervisor1, tasks4, tx5,
user5 and VPS33. Exact required/deferred IDs are retained without abbreviation
in `raw/unified-tests/ci-selection-49270319387-1/selection-summary.json` and
the original `contents/selection.json`. They are disjoint and their union
covers all148 inventory IDs. Deferred cases remain weekly; selection does
not imply they ran here.

Local prerequisites are exactly **inventory, selector, workflow**. Neither
`mock-component` nor `http-log-protection` is requested in this artifact.
This record describes actual selected composition, not native execution order,
completed examples, prerequisite success or final qualification. The selection
artifact contains no native outcomes. Runtime-CI remains the sole observer;
no workflow polling, active log fetching, retry/rerun or remote mutation occurred.

Read-only retrieval commands were `gh api repos/vpsfreecz/vpsadmin/actions/artifacts/16741318424`
and the same exact endpoint with `/zip`. Raw metadata, ZIP and its5 files remain
under the prefix above for later completed native/qualification correlation.

## Completed CI failure and fixture-only remediation

Exact old source `0a42344744a5c647eed626e0abb4f69c3f8090c0`,
run49270319387/attempt1, completed integration job151586936944
(10:57:50–11:41:14UTC). Read only completed artifacts16748230373
`ci-evidence-49270319387-1` and16748300360
`vpsadmin-test-logs-49270319387-1`; both ZIP hashes match API digests.
Their metadata/ZIPs/files and compact `failure-summary.json` are retained in
`raw/unified-tests/ci-failure-49270319387-1/`. The completed job metadata reports
failed steps9 `Run required tests` and10 `Account for every required result`.
The optional completed-job log read was refused by gh's terminal-escape output
guard, so diagnosis uses the complete retained native/artifact logs; it was not
retried. No active/new run was queried or watched.

**Actual coverage.** All29 required IDs have exactly one native script event;
no missing, extra or duplicate scripts.28 pass/1fails;9parent results,8pass/1fails.
All20 browser mock scripts and the wire script pass. The only failing backend
script is `admin/nodectld-minimal-watchdog#watchdog` (860.56s); `#recovery`
passes (410.26s). Parentwatchdog is unexpected_failure, not a kernel failure.
The native runner reports29scripts/9parents in2200.48s (concurrent parent times
are not summed). Runner exit1; qualification `qualified=false`,
`native_complete=false`, errors: unexpected/incomplete script outcome,
unexpected watchdog parent outcome, runner unsuccessful. Local prerequisites
remain inventory/selector/workflow, but this intermediate native qualification
has `local_checks_result=null`; it is not proof of their final aggregate status.
No expected failures.119 weekly-deferred IDs remain outside this run.

**Case evidence.** Full22 cases ran: recovery6/6 PASS; watchdog14/16 PASS.
The two failures are mailer case4 and DNS case12, both
`defers both expired reasons during SQL outage until a fresh successful read`,
timing out while waiting `both watchdog reasons deferred` (76.30s/70.93s).
Both roles passed intentional pause, stale transaction polling, AMQP-only stall,
unresponsive child, crash/restart, nodectlstop and explicit servicestop/start.
Recovery passed real broker interruption+concurrent RPC cleanup without
replacement and subsequent real work for both roles. Exact22outcomes+source
line references are in `case-outcomes.json` and `failure-summary.json`.

**Cause established from completed evidence.** The helper called
`timeout 5 nodectl status` before reading the atomic watchdog snapshot.
`libnodectld/lib/nodectld/remote_commands/status.rb:6` opens `Db.new` and later
queries transactions. Real SQLrejection therefore makes this business status
hang. `services-shell.log:4259` records11:19:27–33UTC exit124, repeated for
original wrapper2316/child2331; `dns-shell.log:3817` shows the same at11:25:47UTC
for wrapper4567/child4576. The helper never reaches metadata/journal predicates.
This fixture observation defect was introduced by I0; it does not demonstrate
that unified runtime deferral failed.

Both actual one-guest-call AMQPmarker→SQLREJECT injections succeed. Original
PIDs persist through rejection. Fresh journal entries prove two-reason completed
failed deferral: mailer wrapper2316,50unique entries11:19:37.405690–11:20:28.846754UTC;
DNSwrapper4567,50entries11:25:57.485319–11:26:48.024130UTC.
Cleanup SQLrule deletion succeeds for both. Journals then show exactly one
`Watchdog: restart reasons=transaction,amqp db=healthy` from each original
wrapper at11:20:29.861629/11:26:49.205159UTC. These are retained observations;
the failed cases did not reach their postrestore replacement/work assertions.
Control-unavailable cases later pass both roles, with restart logs at
11:20:53.862072UTC (services-shell:5232) and11:27:09.946775UTC (dns-shell:4846)
and subsequent KILL/real work asserted by those passing cases.

Captured actual config SHA256 is
`20c0a9b6ec1d71f75a2009db24efc471859c0042d142240a96ffb30a8696170c`.
Both script hashes exactly match the earlier prepared ba5/0a bodies:
recovery`f8218ad910a2df59c85cc0de5ca2666aa9105ab028bf7d623fd688c3502ad5e7`,
watchdog`a4096f67fa464f0d63c5a526c6e386d706178fc73e90ffa4ffcc48fcda03499d`.
This is actual run input identity, not a claim that different full VM paths match.

**Lead-approved correction on7109c476a8605045d65dc07bf67ffe807d3287e5.**
Only `tests/suite/admin/nodectld-minimal-watchdog.nix`: remove the SQL-dependent
business status assertion; add2lines explaining that the existing atomic real
WatchdogStatus snapshots and3strictlyincreasing postdeferral capture times prove
responsive local control. Keep original wrapper/child PIDchecks, both realages,
pendingoperation, fresh faileddualreason journal, no restart during rejection,
ensure SQLrestore, freshsingleauthorized replacement and completed real work.
No new client/RPC, timeout/selector relaxation or product change. Architect and
I2 confirmed this matches the settled contract.

Other outage helper prerequisites are systemctl/proc, atomicJSONread and journal;
none uses SQL. Actual retained snapshot field shapes match the predicate
(pid, monotonic numeric progress/start, AMQPoperations/kind and DBprobe fields).
ProductionWatchdogStatus uses independent metadata and nonblocking try_db_config.
No additional concrete hidden-SQL or field-shape defect was found in that scope.

**Fast receipt.** `raw/unified-tests/fix-7109c476/` retains inputs/programs/logs.
Nixfmtcheck, Nixparse, fixtureRuby syntax, both Nixrendered fullRuby scripts and
owned whitespace checks pass. Existing composition harness passes both orders,
readiness/unlock rules and22distinct registrations. Actual rendered predicate,
exercised with captured fieldshape, passes without businessstatus; rejects wrong
wrapper/child/snapshotPID, freshTX/AMQPages, missingpendingoperation, missingfailed
deferral, restartduringoutage and partialJSON;3increasingtimestamps pass and an
unchangedtimestamp cannot pass freshness. An initial harness guard accidentally
matched `nodectld` service names as `nodectl`; only the raw guard was corrected to
word boundaries, then the predicatecheck passed. No implementation workaround.

Frozen fixture SHA256:
`997d99d54ad14ab33117c923da7a542272681bb96d21b5f14f9af5c31a7e4dd5`.
Exactly2insertions/1deletion in one project file; no I0index/Git writes.
No native listing rerun, VM/CI launch, dispatch/retry/cancel or deployment.
Runtime fixed-case acceptance still requires the later reviewed/publication CI.
The old0a failure remains failed. The pending7109 run was not observed by I0.

## Published corrected-source selection

Completed selection job151622030312 succeeds for run49280578925/attempt1,
published `a2c7a56fdefe35cee716f757d49258659380b62d`. Exact completed artifact
16748189385, `ci-selection-49280578925-1`, binds clean source/tree
`9e52e3cb2fdb6be3fab5c6e3e205d7513fddd6c1` and the unchanged flake lock.
ZIP digest `b346cbbc9f971b642f23f51106847febe743a930a2c1840ceea3b4bb698089d7`
and compact selection/inventory digests match their declared identities.

New cumulative baseline: `4e5027d1a0b7606bfa1e1e943f0e310d60fa3dd2`,
qualifying run49270808494/attempt1 (previous baseline was28a89129/run49181506806).
Selection obligations are otherwise identical to old0a run49270319387:
29required=8backend+20mock+1wire,119backenddeferred; exactrequired/deferred IDs,
filters/tags, layer partition,32changedpath names, matchingruleunion, policyv2/
digest and localprerequisites inventory/selector/workflow all equal. Both
`admin/nodectld-minimal-watchdog#recovery` and `#watchdog` remain requiredbackend.
This preserves the9parent composition described above; it is not an execution
or final qualification receipt. No new mock-component/http-log-protection duty.

Only named completed artifact/job metadata was read; no active logs or workflow
polling. Raw artifact+metadata and exact comparison:
`raw/unified-tests/ci-selection-49280578925-1/selection-comparison.json`.
Lead/runtime owns observation and will supply completed native/qualification
results. No project/Git/build/VM/CI launch, retry or remote mutation occurred.

## Corrected a2 completed CI: watchdog passes, mock authentication failure

Exact source `a2c7a56fdefe35cee716f757d49258659380b62d`, run49280578925/1.
Completed integrationjob151622341886 failed (11:56:56–12:30:11UTC);
aggregate151642708068 failed requiring a successful native producer. Only exact
completed evidence was read: artifacts16751247723(ci-evidence),
16751322915(testlogs) and16750963232(ci-work). All ZIPdigests match metadata;
source context is clean tree`9e52e3cb2fdb6be3fab5c6e3e205d7513fddd6c1`,
lock`27d2d45b7309575e20cea550ca28224a7be6b45f9b968c61d4133385997f4054`.
Raw inputs and compact `failure-summary.json`, `case-outcomes.json` and
`outage-proof.json` are under `raw/unified-tests/ci-failure-49280578925-1/`.
No workflow monitoring, live reads, reruns, build/VM or project/Git changes.

**Accounting.** All29required scripts observed exactly once,9parents;
no missing/extra/duplicate events.28scriptPASS/1FAIL,8parentPASS/1FAIL.
All8backend scripts and the wire script pass;19/20mock scripts pass.
The sole failure is `webui#vps-admin-core`;119deferredbackend IDs remain unrun.
Selectionjob151622030312 and its actual `Run local qualification checks` step7
succeed for inventory/selector/workflow. Native receipt remains
qualified=false/native_complete=false,runnerexit1, noexpectedfailures; errors
are unexpectedscriptoutcome, unexpectedparentwebui and unsuccessfulrunner.
Its local_checks_result=null is an intermediate receipt; final aggregate fails
on nativeproducer failure, not a localprerequisite failure. ci-work's run/job
snapshot was captured before aggregate completion and is labelled incomplete;
no final workflow wall time is inferred from that snapshot.

**Watchdog all22PASS.** `#recovery`6/6 in376.98s and `#watchdog`16/16 in661.39s;
wholeparentPASS1426.45s, no kernel failure. Both mailer/DNS real broker recovery,
concurrentRPC cleanup+actualwork, pause, transactiononly, AMQPonly, unresponsive
child, explicitrestart/crash/stop and servicecontrol cases succeed. Corrected
dualoutage cases4/12 succeed in43.59/37.22s, now reaching the postrestoration
single-replacement and actual mail/DNS transaction completion assertions.

The nativeconfigSHA256`8ac196d86eaf6ee457f5d33ace7ed3d73433f191dfbc1672dd095324ddf61ddb`
matches the captured script/parent input records. Actualbodyhashes are
recovery`2760e2c492a00210c345f243ab16e9343d846a4b4b6218299b933f3f36ac2ad2`
and watchdog`e8932ae0da460b938702423182a810b4f48bd22b23d27ea46c5b865abe1ca6bc`;
both contain the corrected helper, not the removed businessstatus assertion.
Exact machine paths/resources are in the summary, not equated with old systems.

Representative actual outage proof (UTC journals; monotonic snapshots):

| Role | Original wrapper/child | Three increasing overdue snapshots | SQL cleanup and authorization | Replacement |
| --- | --- | --- | --- | --- |
| Mailer |2328/2342, unchanged through rejection |571.9049→573.9142→575.9347; TX557.2570,AMQP557.2558,fixtureop pending |cleanup shell:5981 succeeds; failedtwo-reason entries12:21:56.959894 onward; exactlyone fresh healthy restart12:22:06.026271 |2671/2684; oldPIDabsence checks pass |
| DNS |4379/4393, unchanged through rejection |694.4581→695.4641→697.4885; TX682.0094,AMQP682.0072,fixtureop pending |cleanup shell:5093 succeeds; failedtwo-reason entries12:27:19.288378 onward; exactlyone fresh healthy restart12:27:25.333738 |4825/4839; oldPIDabsence checks pass |

Snapshots often show the next pending attempt; the wrapper's fresh completed
failed decision remains explicit before each newpending. Passing cases also
assert no restart while SQLblocked and actual work after authorized replacement.
This establishes this real fixture's contract, not the November exact race or
universal SQL write/lock/broker health.

**Timing/scheduling.** Whole2script22case parent: native1426.45s(23m46),
recoverythenwatchdog,1scriptworker,2VMs/10CPUs/10GiB; runnerpool72CPUs/90.9GiB,
7parents initially concurrent and29scripts/9parents overall in1432.08s.
Integrationjob33m15 includes preparation, not queuefree VM execution alone.
Parent receipt includes its own preparation:13:06:05local admission to
13:12:18firstscript (about6m13), with image/configbuild messages. Serial script
execution totals1038.37s(17m18), without that imagepreparation. Even excluding
preparation, this successful fullscope sample is in cost20's15–30min band.
Current metadata still cost10. Recommend considering20 in the owning test's
normal later maintenance after lead disposition; this is one successful sample,
not a stable multirun baseline. Old0a parent was failed and cannot supply a
successful calibration sample. No source/cost/deadline/resource change or
benchmark-only run was made.

**Real blocking failure.** Native`webui#vps-admin-core` fails at Playwright
`specs/vps-admin-core.spec.cjs:287` listmaintenance/migration/deletion case;
after secondDelete submit,line375 expects `Delete VPS #401`, but `#perex`
contains `Access forbidden / You have to log in...` for20s. Primary auth/session
failure boundary is after rejected-delete recovery and second submit/navigation.
Its browsercount is2PASS/1FAIL/1DIDNOTRUN, not3PASS. Strictcleanup reports13
missing futurecalls and0rejectedrequests, consistent with the interruptedjourney.
No retained evidence identifies the exact auth/session invalidation cause.
Guest screenshot/errorcontext/trace paths are named, but the log/txt/config
uploader did not retain these browser files; private capture remained outside
uploaded artifacts and was not inspected. No speculative productpatch or timeout
increase is justified.

**Bounded passing comparison.** Already-held0arun49270319387/1 passed the same
mockscript259.96s and all20browsermock scripts. Old/current actualscript hashes
are279fc81c…/317e7b42…; the launch bodies are equal after normalizing exactlyfour
preparedsuite path occurrences (wn0q…→c739…). Test/scenario/session/PHP/prepare
source definitions and pinned executable inputs remain equal; full0a→a2tree
delta is watchdogfixture plus upstream themeCSSmainpadding20/24→10/18px.
Both configs use1mockfixtureVM/4CPUs/2GiB,1worker/20scripts and samekernel/initrd;
fullsystems/preparedsuite identities differ, so no exactVM/input equality claim.
Oldscript ran10th; current20th in shared parent, leaving priorstate/order or
transientauthentication plausible but unproved. CSS/layout causation is also
not established. The module explicitly runs noAPI/DB/Redis/Rabbit/supervisor/
container node; preparation uses its own APItestbundle/temporaryDB and no
nodectldlib or nodeexecution. Thus no direct node dependency was identified.

A single lead-controlled ordinary failed-jobs rerun on exacta2 is justified as
a bounded diagnostic and requiredqualification attempt after preserving this
failure, with the successfulselection producer reusable. Its native job would
repeat29scripts/9parents(roughly33min job observed), not a wholecampaign.
A green rerun alone cannot explain the oldsessionfailure or declare it unrelated;
if it recurs, capture the existing browsertrace and safe sessiontransition
boundaries before anotherattempt. No rerun was executed byI0. Existing passing
watchdog evidence stays attributed to this exacta2run/attempt, independent of
failed overallqualification.

## Final selected integration outcome: attempt 2 passes

Run49280578925/attempt2 qualifies exact published
`a2c7a56fdefe35cee716f757d49258659380b62d`, clean tree
`9e52e3cb2fdb6be3fab5c6e3e205d7513fddd6c1`, unchanged lock and base4e5027d1.
Completed nativejob151646304945 and qualificationjob151678096619 both succeed.
Final artifact16754367832 says **qualified=true, native_complete=true,
local_checks_result=success, errors=[], runnerexit0**. Its validated origins
reuse selection16748189385 from attempt1 and native16756520160 from attempt2;
inventory/selector/workflow prerequisites succeed. Intermediate native receipt
is not mistaken for final qualification. Exact selection equals the held attempt1
selection. All29required scripts and9parents pass exactly once, with no missing,
extra or duplicate IDs:8backend+20mock+1wire.119weeklydeferred IDs remain unrun.
All4 named ZIPdigests (qualification/evidence/logs/work) match API metadata.
Raw receipts: `raw/unified-tests/ci-pass-49280578925-2/`, especially
`outcome-summary.json`, `case-outcomes.json` and `outage-proof.json`.

Both watchdog scripts again pass all22cases: watchdog16/16 in921.31s, then
recovery6/6 in177.65s. Reversed native order versus attempt1 exercises the
existing script composition. Both corrected postoutage cases complete
(mailer46.02s,DNS65.22s): same original PIDs and increasing overdue atomic
snapshots with pending fixture operation, fresh faileddualreason journal,
SQLcleanup, exactlyone healthy-current-reason authorization, replacement and
actual mail/DNS work assertions all pass. Mailer1382/1395→1711/1722 authorizes
at13:01:15.153031UTC; DNS2628/2642→3081/3096 at13:06:57.622051UTC.
Wholewatchdogparent1550.54s(25m50), same2VM/10CPU/10GiB/1worker scope;
serial script total1098.97s(18m19). Native29script/9parent execution2300.26s;
nativejob49m36 includes preparation. Existing cost10 is unchanged; these timings
remain consistent with the earlier cost20 recommendation, without a new test
or scheduling edit. Actual configSHA256`ef511e230368022aabd2ecde09bc49f9885005df3da9cf1e1a9c10dc27c771bd`
binds the native records; both bodyhashes equal corrected attempt1
(2760e2c4…/e8932ae0…). Full VM/config identities are not asserted equal.

Previously failing `webui#vps-admin-core` now passes70.55s. The exact same
actual script body reports4/4 browser examples PASS, including line287's
second-delete/rejected-draft scenario (fixture-shell.log:2430–2432).
It ran6th of20 rather than20th in attempt1. This successful rerun resolves
current selected qualification; it does not explain the earlier authentication
loss or erase its failed result. Attempt1 evidence and diagnosis remain above.

No actual gap remains in this bounded outcome check. Independent component
workflows,119deferred cases, integration approval and deployment are separate.
ci-work is a snapshot while the aggregate still ran, so no final workflow
walltime is inferred. No active workflow observation, private capture access,
check/retry/VM/build/product/Git/remote mutation occurred. All local retrieval
commands ended; outcome evidence is ready for lead acceptance.
