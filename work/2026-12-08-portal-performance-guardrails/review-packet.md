# Final independent review

Request: continue portal CPU optimization and create developer instructions/checks
against performance regression. Review completed committed deliverables; quick
checks pass. No merge authorization for this batch. See plan.md, design.md and
state.md in this directory. Canonical workspace /home/aither/workspace/ai/vpsfree.cz.
All worktrees under worktrees/2026-12-08-portal-performance-guardrails/.

## Exact ranges and history

dev-workspace: afc4183f6528482ec51a87506ac492473e08cdbe..e75878269e58c8f006da393e5cac961cdec98bc9
e7587826 docs: require performance assessment for recurring portal work
f7d8ff46 maintenance: reuse strict wire validation for unchanged operations

workspace: a8c04378e50d23b210cd3fd4062231de4602976d..9627c7bf29386f7d66ecb5f0f034bdaa56c41ce2
9627c7bf2 inputs: select portal performance guardrails
69e31e68c tracking: plan portal performance and regression checks (routine coordination)

vpsfree-cz-configuration: d1f0f6ebca5e0171aa6e758f16e2a772c37462aa..16c687aae154dd5d4559cc99aebf988cfc580f8c
16c687aa inputs: set devWorkspace to e7587826

Runtime has two independently reviewable commits: maintenance parser reuse with
its correctness/performance tests, then contributor instructions/docs.
Workspace and configuration each have one mechanical runtime-pin update. No
superseded approach/fixup or repeated pin stream remains. No migrations, new
schemas, stored formats, public APIs or backend changes. No intermediate version
of this batch has been deployed or consumed by a supported release. Existing
schema1 owner routing and schema2 semantics are unchanged.

## Scope and invariants

One existing WireValidation helper retains at most1MiB of exact operation bytes.
Only the YAML duplicate/alias pass is reused; private reads and typed/semantic
validation remain fresh. Historical owner replies, startup/pointer reads and
nested bindings keep their strict decoders. No admission-result cache, decoded
object cache, custom JSON parser, polling/latency change or lifecycle mutation.
Preserve maintenance fences, IDs, profile checks and old source-owner routing.
Concurrent cold duplicate work is allowed. The local operator is trusted under
the runtime AGENTS; ordinary races/misconfiguration/data integrity remain in scope.

Owner: dev-workspace maintenance package; consumers include web admission,
workspace-host maintenance commands and native execution fences. Existing
userstate.WireValidation is internal and unchanged. Dependency pins select the
runtime through the workspace nested input and configuration devWorkspace role;
no extension/native Codex/codex-web revision change.

## Evidence and risk

High risk due to execution/maintenance fence. Apply general, architecture and
repetition, scope/proportionality and risk/compatibility lanes. No retained review
member in this threadless initiative. Installed package5brs7nmp... catalog default
delegated reviewer is gpt-6.1-sol/xhigh; use fresh standalone reviewer without
nested delegation. Review the complete series and final diffs independently.
Explicitly conclude history, migration, repeated-pin and documentation placement.

Quick maintenance/userstate suites pass; race-enabled suites pass.
New allocation gate:61 vs401 and1677 vs14280 allocations, at1/100 participants.
Negative control with Store.Load restored to the cold decoder fails both budgets
415/14513; source restored before final verification/commit.
Three diagnostic benchmarks: cold16.81–17.64ms/1.420MB/14279 allocations;
warm fresh-file4.53–4.62ms/0.412MB/1676 allocations.
Full logs quick-maintenance.log, negative-gate.log, race-benchmark.log.
Composition contract passes. Configuration Nixfmt/commit hooks pass (generated
changelog width warnings preserved under repository policy). Runtime/workspace
have no declared hook framework. Working trees clean after commits.
CI run48135686240 attempt1 in progress; full package/composed build after review.

## Documentation routing and deployment

Contributor cost/scaling/cache/check guidance -> developers/how-to ->
dev-workspace/docs/how-to/portal-performance.md, linked from AGENTS and README.
Commands and tests verified above; existing docs/cpu-benchmark.md remains the
owning opt-in experiment. Nearby source comment owns wire-certificate invariants.
No content moved, recovery/upgrade guidance preserved. Live evidence -> execution
record -> this initiative state/design/rollout; no private rollout facts added
to product docs. Writing skill applied by context-owning lead.

Application-only deployment planned using compatible profile switch after review,
CI/package build and fresh machine claim. Configuration system deployment is not
needed (host behavior unchanged). Native Codex and naming readiness/continuity
must be checked, then multiple CPU windows. Current baseline144.28% CPU with
wide variation; maintenance7.20% in20s perf. Do not equate microbench gain to total
CPU saving. Retain recovery profile and hold deployed machine until integration.

Return findings and explicit lane conclusions; optionally write review.md here.
Do not edit source or run long checks. Review directly; no nested agents.

## Follow-up final review (supersedes exact-range and rollout status above)

User: "nice. continue with optimizations." Same initiative and no merge approval.
Read the follow-up design, state and actual complete base-to-head series. Prior
review remains review.md; write this follow-up report to review-round2.md.

Final ranges:
- runtime afc4183f6528482ec51a87506ac492473e08cdbe..1df0bc8a606e937517b852239bccbea6636c88be:
  f7d8ff46 maintenance parser reuse; e7587826 contributor guide;
  1df0bc8a early current-lead idle refusal and work-count regression.
- workspace21e31fb356176ce9980485fab555458e49b52363..37de0ecbeecab9a9b44392e0e9a66ceb6eb80390:
  one final nested-runtime pin. Rebased over tracking-only21e31fb35; old9627c7bf
  superseded. No product baseline changes.
- configuration d1f0f6ebca5e0171aa6e758f16e2a772c37462aa..f951cf2f749fbac69988ce5595a99f707a2fce8a:
  one final devWorkspace pin. Squashed16c687aa + cebdb6ce. Generated changelog
  corrected to cover the actual base-to-final range; exact prior rollout SHAs
  remain in rollout.md. No redundant pin updates or obsolete approaches remain.

Prior e7587826/9627c7bf/16c687aa deployed successfully as profile351/gx5aii4q;
new runtime descends from it and produces no new state. No migrations in either
batch, no interface/protocol/schema/native/dependency changes. Forward-only
compatible package selection, native conversations preserved. Machine claim
c88f4e01-7aff-4a87-baae-d6c01a60d461 remains held under normal retention.

New path has11 production lines. Existing team client already requires
RequireThreadTurnsIdle: use that operation after fresh current-route resolution,
before full retained observation. Refusal only; pending never completes from the
preflight. Idle attempts still run complete observation, final team ownership,
fresh session/authority/profile/receipt proofs and adapter idle check. No cached
admission and no cadence change. Shared lifecycle observation remains untouched.
Initial optional capability design was removed before commit because team service
already requires the read. No new compatibility fallback to preserve.

50s live profile: current reconciliation10.82%, retained observation10.64%, receipt
verification7.69%. Busy path replaces all retained/history scans with one current
route read and normally one latest-turn RPC without items; idle path adds this
small preflight. Existing current-child and authority schema/revision/incarnation
checks pass. New test covers20 busy/unavailable passes with zero observations or
writes, then idle success, and failed retained evidence despite idle preflight.
Removing preflight makes the regression fail (round2-negative.log), restored
byte-for-byte; focused reconciliation tests pass (round2-quick.log). Race check
and fresh CPU baseline are owned by round2_checks; result appended when complete.
Composition contract passes at exact runtime1df0bc8a. Config hooks passed.

Retain same independent reviewer /root/guardrail_review, model gpt-6.1-sol/xhigh;
installed gx5aii4q catalog file digest21d167b143a8deb5d47120ccecfdd1b8d5010e28bcbc469a20af615d9251635f,
policy digest4ae58b06cf34c345d952f2ce0288a78d739c5ee06584292062220a217e7f7922,
default delegated review-purpose role unchanged. Threadless roster still absent.
High risk due instruction admission plus existing maintenance fence. Cover all
four lanes and whole-series history/migrations/pin consolidation. Verify your
retained model/effort and independence. Do not edit source or spawn agents.

Documentation inventory unchanged from prior review: developer guide is durable
how-to; this implementation invariant belongs in server.go source comment and
server_test.go. Existing contributor guide already covers bounded reads and fresh
admission; no additional product page is needed. Rollout/evidence stays here.
No content moved, supported recovery or upgrade instructions removed.

New exact CI48150059915 attempt1/workflow354263807 was triggered by publication;
application checks and creation smoke need successful final results. Composed
build and deployment start only after this review and quick checks pass. No broad
benchmark framework, timer throttling, unrelated parser work or UI changes.
Focused race check now passed (6.042s test execution, round2-race.log); no source
changes after commit. Read-thread API accepts UUID only, not collaboration path;
parent's retained agent list confirms same completed reviewer and prior report.

## Third-pass final review (supersedes prior final ranges/status)

User explicitly requested another optimization pass after the deployed improvement.
Same initiative and no merge approval. New design in design.md, source in the same
runtime worktree. Reviewer remains /root/guardrail_review with verified retained
gpt-6.1-sol/xhigh settings; installed8fny1rpf catalog has unchanged file/policy
digests and default review-purpose role. No roster or independence change.
High risk: roster reads contribute to identity/admission; all four lanes apply.

New runtime head eb8c9cdd4f253acbe87547d75d13f336b76c18cf from baseafc4183f...
adds one independent roster-cache commit after f7d8ff46/e7587826/1df0bc8a.
Deployed1df0bc8a remains an ancestor. No migrations, schemas, protocols, backend
interfaces or native/extension/codex-web changes. Prior decoded wire and instruction
preflight behavior remains intact. Inspect complete series, not only new commit.

New cache owned by internal/teamruntime Store.load:8 FIFO entries,1MiB exact
input bytes,128 members total per retained object including ForkSource members.
Data beyond retention bounds remains accepted through ordinary decoding. Keys
are complete bytes, not timestamps. Every load still opens/reads the file and
validates caller workspace/slug/root with existing semantics. Only successfully
validated decode enters cache; no authority, route, existence, admission or error
is retained. Cache and caller copies detach Members, RemovedAt pointers,
ForkSource and its Members. Mutex covers map/copies only, no I/O/native work.
Unknown legacy fields and present fork-source extension validation unchanged.

Fresh50s trace: roster load6.08%, GC13.68%, reconciliation6.17%, receipt4.71%.
Perf inherits helpers by default (portal84.79% command samples); scope these as
inclusive diagnostic shares and use no-inherit next. No total saving asserted.
Inventory207 retained files2.98MB/max29.6KB, only aggregate sizes retained;
cache deliberately shares nearby repeated reads rather than retaining all sessions.

Focused tests passed, including1/64-member allocation gate19/225 warm versus
105/873 cold, with budget75% of cold. Negative control bypassing get fails117/896;
restored byte-for-byte before commit. Tests cover cold/warm nested result mutation,
changed caller identity, discover mode, same-size/mtime replacement, malformed
syntax/semantic/fork metadata, file deletion/recreation, entry+byte+member bounds,
and concurrent atomic Update/read. Diagnostic benchmark and teamruntime race suite
are underway in round3_checks, results appended before acceptance. No elapsed-time
CI gate; all regression checks join ordinary Go package checks.

Documentation: no new broad page is needed. Source cache comment owns retained
limits and detached/fresh-read invariant; tests own regression rationale. Existing
README/AGENTS-routed performance how-to already covers this cache contract.
Implementation evidence/profiling/rollout remain here, no live content in fixtures.
No content moved or recovery/upgrade guidance changed. System/native stay intact;
ordinary compatible application profile switch after review/CI/composed build.
Keep held machine claim and forward recovery policy. Exact consumer heads follow.

Third-pass consumer ranges:
- workspace21e31fb356176ce9980485fab555458e49b52363..7deea4875690ea412ba6849ddf58f30764696de8,
  one amended final nested runtime pin, superseding37de0ecbe.
- configurationd1f0f6ebca5e0171aa6e758f16e2a772c37462aa..d9955b7412a952a35285cae1927df07b7b1d3e25,
  one consolidated final runtime pin, supersedingf951cf2f plus82eb1c1b.
No redundant update streams remain; generated changelog covers base-to-final.
Both locks select eb8c9cdd with sha256-kkkj73oiGsxIeujeLfkZDxv/9ddzPy4V6FMoHpVOCyM=;
only runtime node changed. Composition contract passes, config hooks passed.
Prior deployed exact SHAs remain rollout evidence. Default bases unchanged.
CI48164695584 attempt1/workflow354263807 running for runtimeeb8c9cdd.

Third-pass checks completed at eb8c9cdd: full teamruntime race suite passed
(29.587s); benchmark cold 3.138–3.337 ms, 207.8 KB, 873 allocations; warm
0.701–0.726 ms, 235.3 KB, 225–226 allocations. Warm total bytes are higher,
so live CPU/GC measurement remains required. Log round3-checks.log. Fresh180s
baseline PID398375:179.70% total CPU (150.62 user,29.08 system). User now
explicitly requests continued rounds toward sustained process CPU below100%.
No code changed after committed input; all three worktrees clean. Please write
review-round3.md; existing reports retain their original scope.

## Fourth-pass final review (supersedes prior final ranges/status)

Retain the same independent reviewer, gpt-6.1-sol/xhigh, all four lanes.
User requests continued rounds toward sustained process CPU below100%.
Review complete branch history and final diff, plus the small new startup cap.
No source edits, nested agents or long checks. Write review-round4.md.

dev-workspace: afc4183f6528482ec51a87506ac492473e08cdbe..bd258888f91aeea853192e58c5c389e5ab8edc40
bd258888 portal: cap default Go execution parallelism on large hosts
eb8c9cdd teamruntime: reuse decoding of unchanged roster bytes
1df0bc8a portal: defer retained instruction scans while the lead is busy
e7587826 docs: require performance assessment for recurring portal work
f7d8ff46 maintenance: reuse strict wire validation for unchanged operations

workspace: 15dbf66a59362f9eb9f9533e99015cf1c8d5be9e..ef6f71d56054fd3497a70ec38c1385846cf0a4f9
ef6f71d56 inputs: select portal performance guardrails

vpsfree-cz-configuration: d1f0f6ebca5e0171aa6e758f16e2a772c37462aa..f49fd976a863c3d3795b0ece0a8b3e31339512f4
f49fd976 inputs: set devWorkspace to bd258888

Runtime adds one independent default-parallelism commit atop the prior four.
Each consumer still has one consolidated final runtime pin; workspace7deea487
and configurationd9955b74/40a951df are superseded. No obsolete implementation
approaches or migrations, schemas, protocols or persisted-format changes.
Prior deployed runtimeeb8c9cdd remains an ancestor; rollout SHAs remain records.
Workspace rebase over master15dbf66a changes only tracking; range-diff equal.
Both locks change only the runtime node; hash sha256-8ZI/et4ufnEw4eUM7URtPhiLd+5XG757vmwt8QtuUdc=.
Extension/native/codex-web/follows remain unchanged. Composition contract passes.
Configuration declared hooks pass; generated changelog width warnings retained.

configurePortalParallelism runs only in serve, before background work. When
GOMAXPROCS is absent, lower runtime value to8 only if currently larger. Smaller
affinity/quota/default values and explicitly present overrides remain Go-owned.
No child environment, I/O concurrency, worker count, timer or quota changes.
Applying the cap disables automatic runtime updates; docs disclose the tradeoff.
The experiment was fully removed, default service restored before implementation.
Trial averages143.78%/123.84%, restored control161.26%; uncontrolled workload and
wide latency variation prevent exact causal savings claims. This cap allows800%,
so below100% remains unproven. See design.md and parallelism recovery evidence.

Focused serve tests pass,0.183s (round4-quick.log). Test exercises serve argument
refusal, without starting services; serial global runtime/env restore. Negative
control removing startup call fails large-default32 versus8, original bytes
restored before commit (round4-negative.log). Source and regression test plus
operator paragraph are one inseparable behavior commit. CI48173252644 attempt1,
workflow354263807 running; composed build/deploy will follow final review.

Documentation: startup invariant -> maintainer/source comment in main.go;
parallelism default/override/automatic-update limit -> operator/developer how-to
in docs/how-to/portal-performance.md, already README/AGENTS linked. No rollout
claims or private context in product docs; no moved/deleted recovery guidance.
Main-agent writing skill applied. Individual evidence stays in this initiative.
High overall risk retained for complete admission/cache series and deployment;
new bounded startup behavior is medium risk. System package/native daemon stay
unchanged. Ordinary forward-only application switch under held machine claim;
health/native/naming checks and repeated180s CPU windows after CI/build.
No merge authorization, no lifecycle action. Verify your actual retained settings
and independence, and state explicit history/pin/migration/docs conclusions.

## Fifth-pass final review (supersedes prior ranges and status)

User explicitly asks to continue below100%, and to examine architecture, streaming
and redundant guards. JSON experimental build candidate is PARKED, not committed
or selected; current deliverable uses the original standard JSON implementation.
Review the completed source/pins, all four lanes, high risk because an unnecessary
aggregate guard is removed from a settings mutation. Retain the same independent
reviewer and settings (gpt-6.1-sol/xhigh). No nested agents or source edits.
Write review-round5.md.

dev-workspace: afc4183f6528482ec51a87506ac492473e08cdbe..6013dc34001f46320515c698bf2db78315c4bc30
6013dc34 portal: scope instruction reconciliation to the current lead
bd258888 portal: cap default Go execution parallelism on large hosts
eb8c9cdd teamruntime: reuse decoding of unchanged roster bytes
1df0bc8a portal: defer retained instruction scans while the lead is busy
e7587826 docs: require performance assessment for recurring portal work
f7d8ff46 maintenance: reuse strict wire validation for unchanged operations

workspace: 15dbf66a59362f9eb9f9533e99015cf1c8d5be9e..89cb88255f0d2b42566b14630c36af57f75ad86b
89cb88255 inputs: select portal performance guardrails

vpsfree-cz-configuration: d1f0f6ebca5e0171aa6e758f16e2a772c37462aa..feba79941232f961ef184b663ea696516375c5e2
feba7994 inputs: set devWorkspace to 6013dc34

Runtime adds one target-scoping commit. Earlier busy-preflight remains useful
and deployed behavior is its ancestor; this extends the optimization to idle
lead updates by removing unrelated whole-session observation. Only its unused
formatter/tests are removed. Runtime has no obsolete abandoned implementations.
Both consumer pin streams remain one consolidated commit; workspace ef6f71d56
and config f49fd976/8e6de553 superseded. No migrations or new persistence/protocol/
schema/native/extension/codex-web changes. Prior rollout SHAs remain in records.

Rationale to assess independently: created sessions already have current-target
ownership proof. The mutation updates only current lead settings. ObserveRetained
scans all current/historical members and monitors, but this caller uses only
ActivityKnown (not aggregate idle/token/subjects). The adapter already validates
current lead identity/materialization, idle, queue/requests/retry work, submission
receipts and repeated current binding/policy before native settings/resume.
Keep transition SH, runtime EX, final team owner, current generation/maintenance/
backend/lifecycle/creation/recovery checks, original root match, current authority/
schema/tmux/route proof, native verification and saved policy. Creation-less
retained ownership reconstruction stays unchanged. Aggregate observer still serves
all other lifecycle consumers. Please check the removed guard's contract and
actual remaining adapter checks, rather than assuming any check is redundant.

Quick checks: TestCurrentLeadInstruction* and startup duplicate suppression pass
7.473s on final source. Tests cover schema3/4 authority revisions/incarnations, busy
and unavailable leads, native identity and adapter refusal, and zero aggregate
member observations. Restoring HEAD's previous server.go fails every new target
regression branch (4/8 observations; unrelated failure blocks update); exact
candidate bytes restored before commit. Logs round5-target-quick.log and
round5-target-negative.log. Source diff whitespace and composition contract pass.
Config declared Nixfmt/hooks pass with allowed generated changelog width warnings.
Automatic CI48277402248 attempt1 at runtime6013dc34 is running; full composed build
and deployment wait for review. Fresh baseline180s at PID1692266:147.77% average,
peak221.16%. Prior profile attributes11.80% inclusive to instruction reconciliation;
not an exact savings prediction.

Docs inventory: operation-specific guard scope -> developer/how-to -> runtime
docs/how-to/portal-performance.md (README/AGENTS linked); actual concurrency and
legacy invariants -> source comment in server.go; regression -> server_test.go.
Main-agent vpsfree-user-facing-writing/humanizer applied. Removed diagnostic code
has no remaining caller. No product documentation moved; all recovery/upgrade
instructions preserved. Experiment/design/results -> these records only.

Owner/consumers: web startup instruction owner calls workspacecodex current-lead
adapter with existing concrete client/interface. Full teamruntime observer is
unchanged for lifecycle, archive/recovery and collection. Consumers select runtime
through direct nested workspace input and configuration devWorkspace role, both
6013dc34/hash sha256-teO/wJISUmi4uRPcQ6dK3bEzj9/7MQ4R5VVfQ2NyuOQ=.
Local operator trusted; remote request validation, identities, provider authority
and fresh mutation admission remain required. No timer changes or cached authority.

Application-only compatible profile switch after review and exact CI/build, held
machine claim retained; health/native/naming/latency and two180s CPU windows.
Native PID246026/system unchanged; forward compatible recovery. Goal below100%
remains open; no merge or lifecycle authorization. Explicitly conclude complete
history, consolidated pins, no migrations and documentation placement/preservation.

Comparison capture uses origin/master21e31fb35 for workspace; local shared target
master15dbf66a also includes unrelated coordination-only commits01b662eb7 and
15dbf66a (runner initiative tracking/archive, no product changes). The full remote
comparison includes those two routine commits plus89cb88255; review final product
range remains local target15dbf66a..89cb88255. No rebase or code input changed.


## Sixth-pass final review (supersedes prior ranges/status)

Review all four lanes, high risk due persisted evidence and execution admission.
Same independent retained reviewer, gpt-6.1-sol/xhigh, full access; no overrides,
no nested agents. Verify your actual settings. Write review-round6.md.
Source/pins are complete, clean, committed and published; focused checks pass.
User outcome remains sustained portal CPU below100%, with architecture/redundant
work and regression checks prioritized. No parser replacement/experiment, polling
slowdown, native version or schema changes. No merge/lifecycle authorization.

dev-workspace: afc4183f6528482ec51a87506ac492473e08cdbe..a4d387814017f57dbb70fbc9742194566604ca56
a4d38781 turnretry: read metadata for passive retry decisions
6013dc34 portal: scope instruction reconciliation to the current lead
bd258888 portal: cap default Go execution parallelism on large hosts
eb8c9cdd teamruntime: reuse decoding of unchanged roster bytes
1df0bc8a portal: defer retained instruction scans while the lead is busy
e7587826 docs: require performance assessment for recurring portal work
f7d8ff46 maintenance: reuse strict wire validation for unchanged operations

workspace: 15dbf66a59362f9eb9f9533e99015cf1c8d5be9e..cb46fefe37b7eeba43ff07627a948030bb5ca5af
cb46fefe3 inputs: select portal performance guardrails

vpsfree-cz-configuration: d1f0f6ebca5e0171aa6e758f16e2a772c37462aa..e8bc9905df361fd3216ce433b62f85a710a97970
e8bc9905 inputs: set devWorkspace to a4d38781

Runtime adds one metadata-read commit to the previously reviewed/deployed series.
No obsolete approaches remain; previous independent optimizations still apply.
No migrations or new persistence formats anywhere in the series. Only internal
LoadMetadata and its boolean helper selection are added. Existing full Load,
admission, migration and proof consumers retain their eager working set. Legacy
JSON keeps full snapshot reads/digests. SQLite scheduling tokens hash metadata
plus the existing every-write revision. Every snapshot write, including unloaded
rows, advances it. Metadata retains pending proof/binding/managed/fallback checks;
unmarked provider-fallback proof query remains. Action paths still reload under
Lock. The two consumers are retryIdleCandidate and reconcileTurnRetry's initial
uncertainty test; the latter's Controller.ReconcileOnly loads full evidence again.
Please assess the distinction between disposable scheduling and execution proof,
checkpoint timing, revision coverage, marker/recovery and legacy behavior.

The local operator remains trusted. Out-of-band row changes without the writer's
revision are not supported mutations. Corruption in unloaded snapshots is checked
when used, as already applies beyond the first working batch. No new cache or
backend abstraction. Web action authority and remote validation remain unchanged.

Both consumer pin streams have one consolidated final update to runtimea4d38781,
sha256-vc22dPMQARnJmy6YTMw73759W+aSypUfZitUo6J0GoM=. Workspace89cb88255 and
configurationfeba7994/2d88ff28 are superseded in these branches; rollout records
retain exact deployed sources. Configuration generated changelog was corrected
only to span the complete consolidated base-to-final runtime update. Extension
39470c64, codex-webd69f424f, native0.174 and all other inputs unchanged. Composition
checker passes. Workspace remote comparison also includes the two already
reviewed tracking-only commits01b662eb7/15dbf66a atop remote21e31fb35; product
base remains local sharedmaster15dbf66a.

Quick checks (final source): focused metadata and web idle/deadline/uncertainty/
migration suites pass4.474s/8.448s, round6-final-quick.log. Store allocations:
1snapshot483/424;64snapshots3359/416 full/metadata. Actual worker idle951/949,
receipt550/551 empty/populated. Negative controls restoring both eager reads fail
at970/3498 and569/3100; exact candidate bytes restored before commit. Initial
scale suite including7200 passive observations passes69.073s; final CI repeats
full source suites. Note the first scale run overlapped a store negative-control
compile; treat final exact CI as authoritative for that final-source coverage.
No concurrent source edits in final quick runs or either worker negative control.
Whitespace and config Nixfmt/hooks pass, generated message width warnings allowed.
CI48283754336 attempt1 auto-triggered by publication; composed build/deploy await
review. Latest live baseline116.60%/peak181.37%, latencyhealth0.94/index150.10/
session469.23ms. Scope is about30 production lines, focused tests and guide text.

Docs inventory: revision-based passive reads -> contributor/how-to -> runtime
performance guide, README/AGENTS linked; API/digest invariants -> source comments;
caller and store cost regressions -> owning test files. Main-agent writing applied;
all existing recovery/upgrade guidance preserved, no documentation moves. Current
plan/results/deployment -> session design/state/rollout. Consumers discovered from
imports and actual locks; no external API or changed adapter interface.

Application-only switch under held machine claim after review and exact CI/build.
Preserve native246026, verify health/naming/native and sample two180s windows plus
latency. Recovery is a forward compatible successor. Explicitly conclude complete
history, pin consolidation, no migrations and docs placement/preservation.
