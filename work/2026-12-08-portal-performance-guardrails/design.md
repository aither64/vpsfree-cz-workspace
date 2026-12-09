# Maintenance parsing and portal performance checks

Lead-owned bounded design. Fresh live evidence: 180-second process sample
144.28% CPU, five-second range 62.19–218.95%; 20-second perf capture attributes
7.20% to maintenance admission and 6.93% to its strict decoder. Reconciliation
and receipt verification remain other costs. No whole-service saving is assumed.

Reuse only successful duplicate/alias wire validation of the exact latest
maintenance operation bytes, using the existing userstate.WireValidation helper.
Keep one process-wide slot capped at 1 MiB; larger accepted operations still use
the full decoder. Identity and Load share this pure wire certificate. Every call
still opens and checks the private file, reads current bytes, strictly decodes
the requested JSON type and validates current profile, ID and semantic meaning.
Do not cache decoded state, permission, admission, historical-owner results or
missing-active-pointer scans. Different inputs replace the slot safely; concurrent
cold validation may repeat. Existing nested binding decoders remain strict.

No persisted format, protocol, schema, package policy or backend interface changes.
Old records keep owner routing and active-pointer rechecks. Rollback uses the
ordinary compatible package selection; this change produces no new state.
Reject a parser rewrite, decoded-object cache and retry cadence changes for this
bounded pass: they expand semantic risk without being needed for the measured cost.

Tests: use the real Store.Load path at small and larger participant counts. Gate
warm allocation counts relative to the unchanged cold strict decoder, with broad
headroom and no wall-clock threshold. A reverted optimization must fail the gate.
Test changed bytes, malformed/duplicate/unknown fields, changed profile, file
permissions, result mutation and concurrent reads; retain historical-owner and
missing-pointer coverage. Add a diagnostic warm/cold benchmark. Existing idle
retry work-count tests remain routine CI gates; no new benchmark framework.

Contributor guide belongs in docs/how-to/portal-performance.md, linked from
AGENTS.md and README. Require cost/scaling assessment for polling, native reads,
status handlers and retained-state decoding; deterministic work/allocation checks,
fresh authority and cache invalidation; opt-in timings and representative live
evidence for material changes. Link the existing controlled CPU experiment.

Quick checks: maintenance/userstate tests, targeted new allocation and invalidation
checks, benchmark comparison. Commit complete implementation and docs, publish,
then independent review (all four lanes: maintenance is an execution fence).
Longer: package checks/CI and composed package build after review. Deployment via
new workspace/config pins and fresh machine claim; ordinary application switch,
health/native/naming probes, multiple CPU windows and a compact perf comparison.
No new merge approval. Stop scope expansion once this measured optimization and
durable guardrails pass review and deployment checks.

## Follow-up: defer instruction scans for an active current lead

The 50-second, 49 Hz live profile attributes 10.82% to current-lead instruction
reconciliation, 10.64% to retained observation, and 7.69% to receipt verification.
Choose a narrow early refusal before the all-conversation retained observation.
Resolve the current lead through the existing route store, then use the team client's
existing required RequireThreadTurnsIdle operation for a bounded native read.
Busy or unavailable turns defer this attempt. Never mark pending
work complete from this preflight. An idle result still runs the original full
observation, locks, fresh binding/authority/profile/receipt proofs and final
adapter idle check. Do not retain the preflight result or use it for admission.

This removes O(retained conversations + receipt history) work from a busy-lead
retry, replacing it with one route read and normally one latest-turn RPC without
items. Idle attempts add that read; retry timing, cancellation and pending-work
semantics stay unchanged. Current child identity, rather than the historical
root, is essential. No backend interface, protocol or persisted format changes;
no migrations. Existing Codex-specific reconciliation remains at its existing
adapter boundary. Shared lifecycle observation semantics stay unchanged.

Acceptance: repeated busy and unavailable attempts perform zero retained
observations and zero reconciliation writes; the next idle attempt observes and
reconciles once. Failed full observation and changed authority still refuse
after a successful preflight. Check the current child target. Demonstrate the work-count test fails without the early
refusal. Existing authority-schema/revision/incarnation tests remain applicable.
Use source comments/tests for this implementation invariant; existing contributor
guide already covers bounded reads and fresh admission, so no additional broad
product documentation is needed. Quick focused web/workspacecodex checks before
commit/review; exact application CI and composed build after independent review,
then authorized profile switch and multiple live CPU windows. Preserve current
machine claim and prior deployment evidence; consolidate downstream pin streams.

## Third pass: reuse unchanged roster decoding

Fresh50s/49Hz profile on profile352: roster Store.load6.08%, GC13.68%, instruction
reconciliation6.17%, receipt verification4.71%, activity reads4.65%, settled retry
8.56%. Perf inherited short-lived helpers (portal84.79% of sampled commands), so
report process CPU separately and use --no-inherit in subsequent captures.
Roster decoding recurs across polling, route lookup and retained observation;
its immutable instruction strings dominate repeated parsing. Optimize this local
owner rather than changing polling, shared receipt semantics or native protocol.

Use a process-local bounded FIFO of decoded rosters keyed by complete exact file
bytes. At most8 entries and1MiB of input bytes; each accepted file remains capped
at256KiB. Retained decoded shape is additionally bounded by successful existing
roster validation and the input limit. Avoid per-session lifetime growth. Every
Load still opens/reads the file with the same bound, derives discover-mode root
freshly, and runs Roster.Validate against the caller's current workspace/slug/root.
Cache only after validation succeeds. Never cache file existence, resolved routes,
authority, permissions, admission, binding or errors. Missing/replaced/malformed
files keep their normal behavior. Return a detached copy: roster Members,
RemovedAt pointers, ForkSource and its Members must not alias cached state. Cache
access is mutex-protected; no I/O/native call occurs under the mutex. Concurrent
cold decoding can repeat harmlessly. Exact bytes, not timestamps, select reuse.

No interfaces, backend capabilities, persisted schema or protocol changes. Existing
permissive JSON fields and fork-source extension validation stay unchanged. Current
and predecessor packages read identical state; forward-only ordinary package
switch remains the recovery path. Comments/tests own the implementation contract;
existing contributor how-to already covers cache limits/fresh validation.

Acceptance: small/large roster warm real-Load allocation budgets against cold
JSON+Validate with broad headroom; negative control must fail. Mutation of returned
nested fields cannot alter later reads. Changed data (including same length and
preserved mtime), malformed fork metadata, identity changes, missing file,
discover-mode reads, concurrent replacements and FIFO/byte bounds stay correct.
Diagnostic warm/cold benchmarks; focused teamruntime and race checks before final
review. Full CI/composed build and live before/after after review. Consolidate
consumer pin streams and retain previous deployed lineage. No merge authorization.

Memory refinement before implementation: retain only rosters with at most128
members including ForkSource.Members. This also bounds permissive legacy fork
snapshot object overhead independently of byte size; larger valid records use
ordinary decoding. Byte/entry limits remain1MiB/8. No format acceptance limit changes.

## Next investigation: portal runtime parallelism

After the third-pass CPU/profile completes, run a reversible portal-only service
environment experiment with GOMAXPROCS=8. Live portal sees64 CPUs and no explicit
Go tuning; no-inherit baseline attributes16.26% inclusive CPU to GC, including
8.28% self span-scan coordination. Eight permits800% process CPU, well above the
observed load, so it tests execution/GC overhead without capping usage at the
user target. No OS CPU quota, affinity, polling interval, queue or concurrency
policy changes. Native Codex and other services remain untouched.

Use a uniquely owned runtime systemd instance drop-in under
/run/user/1000/systemd/user/workspace-portal@vpsfree-cz.service.d/
90-portal-cpu-experiment.conf. Verify absent first, write only [Service] and
Environment=GOMAXPROCS=8; daemon-reload and restart only that portal service under
held machine ownership. Track original/new PIDs and health/root/session/native/
naming continuity. Existing package remains selected. Remove only this file and
reload/restart to restore default; preserve any unrelated drop-ins. Record
interruption recovery path before mutation; no permanent delivery claimed.

Measure two180s candidate windows plus no-inherit profile after startup settles.
Compare public root/session HTTP response times separately and inspect service
errors. If CPU improves, restore and take a comparable default window to check
workload confounding before choosing a permanent setting. If it regresses,
restore immediately and retain evidence. A permanent default requires source
change, applicable quick checks, independent review and normal package rollout;
this exploratory setting is not a new supported interface or deployment claim.

## Fourth pass: bounded default Go parallelism

The restored-default180s control was161.26%, versus the eight-worker trial's
143.78%/123.84%. The prior default windows were166.66%/141.96%. Results consistently
favor eight in comparable startup order, but workload remains uncontrolled; do not
claim an exact causal reduction. HTTP medians remained similar (index147→140ms,
session494→485ms), with wide max latency. The trial showed no continuity issue.
Accept a conservative bounded default as a further measured optimization, while
continuing to report that sustained<100% is unproven.

Only workspace-portal serve startup changes. If GOMAXPROCS is explicitly present,
leave Go's selected value untouched, including empty/invalid values interpreted
by Go. Otherwise read the current runtime value; reduce it to8 only when larger.
Never increase a smaller affinity/quota/runtime-selected value. This caps Go
parallel execution, not process CPU at100%, queues, worker counts, I/O concurrency
or native daemons. Explicit standard GOMAXPROCS remains the override. A cap disables
later automatic maxprocs updates only when applied; document this limitation so
operators needing dynamic CPU/quota policy can explicitly opt out. No environment
injection into children, schemas/protocols/persistence changes or migrations.

Put the small helper beside serve in main.go. Test actual runtime selection on
large and small defaults and explicit override, restoring global state and env;
no parallel test. Focused command package tests are quick checks; final CI covers
normal application contracts/creation, then composed build, normal compatible
profile switch, health/native/naming continuity and two180s live windows. Source
comments own runtime invariants; performance how-to owns operator override and
cost/latency guidance. The temporary experiment was fully removed before code.
Commit runtime change separately, consolidate consumer pins, retain existing
reviewer for all applicable final lanes and complete-series assessment. Recovery
remains forward-only compatible package selection; held machine claim continues.

## Follow-up experiment: two Go workers

Packaged cap8 averages138.03%/122.01%; session latency median505ms versus507ms
before switch. Fresh profile retains12.82%GC,21.40% settled retry,21.68%JSON
unmarshal. Test GOMAXPROCS=2 as another bounded experiment before choosing code:
it permits200% CPU and may reduce remaining coordination overhead, but can
raise latency. No CPU quota, worker count, timers or receipt changes.

Under existing held machine claim, fresh verify mapping; use the same uniquely
owned runtime90-portal-cpu-experiment.conf drop-in only if absent. Native daemon
remains untouched. Restart only portal, verify health/native/naming, sample two
180s windows and latency. Remove exact drop-in and empty owned directory, reload
and restart portal to restore packaged cap8. Record original/new PIDs and
completed commands. If target improves with acceptable latency, consider a
separately reviewed source default; no permanent setting from experiment alone.

## Fifth pass: faster standard-library JSON with v1 behavior

Fresh profile on unchanged cap8: JSON Unmarshal27.07%, GC15.23%, receipt11.14%,
retry16.23%. Caller attribution puts much JSON scan cost in transport envelopes
and receipt item pages. Synthetic100-item response decode under pinned Go1.26.6
measured63.9–66.2ms/1325 allocations with default implementation versus
31.5–34.4ms/712–713 with GOEXPERIMENT=jsonv2. This only tests local parser cost.

Select GOEXPERIMENT=jsonv2 for the Nix portal build and checked package; expose
the same value in its developer shell. Keep every import encoding/json (v1),
not encoding/json/v2: pinned Go source v2_options.go says v1 wraps v2 using
compatibility options that preserve historical behavior. No parser replacement,
new dependency, native protocol, timer, worker-count, schema or acceptance-policy
change. Package defaults remain cap8; explicit runtime settings preserved.

Risk is high because serialization participates in persisted digests and native
receipts. Experimental implementation can expose semantic differences despite
v1 compatibility. Add a golden digest of actual retry Snapshot/Binding payloads
generated under current default compiler, then require same bytes/hashes under
candidate. Existing duplicate/unknown/trailing JSON, legacy state and native
protocol tests must pass unchanged. Do not waive failures as timing noise.
Nix composition assertions must prove production/checked/composed packages and
source shell share this selection; negative control without flag must fail the
configuration gate. Existing validation/receipt checks remain unmodified.

Source comments own build rationale; contributor performance guide owns build
mode and its compatibility/verification requirement, README keeps existing link.
Quick relevant parser/state/hash tests and Nix evaluation before commit/review.
Same independent reviewer, all four lanes, whole series and consolidated pins.
Long package CI and composed build only after review; application-only profile
switch under held machine claim, health/native/naming/latency and multiple180s
CPU samples. If compatibility fails, diagnose within supported semantics or
discard flag candidate; do not broaden parser behavior. Recovery forward-only
compatible package, preserves all formats; flags can be reverted in successor.

## Fifth-pass refinement: scope instruction reconciliation to its target

User asks to examine architectural polling and redundant checks as well as parser
cost. JSON candidate passed focused state/hash/observation checks and the Nix gate
(including negative control), but is parked as round5-json-candidate.patch; no
parser flag is selected or deployed. Prefer removing unnecessary work first.

Browser conversations already use SSE and native transport uses WebSockets. The
activity observer subscribes to native changes. Retry remains an independent
polling worker. A larger event-driven scheduling change needs native disconnect,
cold-thread and file/policy-change semantics; do not casually replace fresh reads
with notifications. Next concrete finding is startup instruction reconciliation:
it repeatedly calls ObserveRetained for every current/historical member and
monitor, including receipt/history scans, even though its sole mutation updates
the current lead. It only uses ActivityKnown, never aggregate idle/token/subjects.
The full session inventory is appropriate for session lifecycle changes, but does
not authorize or affect this one target's instruction update.

For creation-backed binding-schema3/4 sessions, remove that aggregate observation.
Keep transition SH, runtime EX and final team owner, current profile/maintenance/
backend/lifecycle/creation receipt/recovery checks, original root match, current
authority/schema/tmux/route proof and retained policy. The adapter still proves
the selected current lead's materialized active native identity, idle turn,
requests/queue/retry state, original submission receipts and repeated binding/
policy validation before settings/resume. These checks cover the actual mutation.
Keep creation-less retained ownership reconstruction unchanged. No wire, state,
backend capability, scheduler cadence or native version changes; no migrations.
Remove obsolete aggregate-failure formatting helper and its isolated tests if no
other caller remains. Prove busy/unavailable leads still refuse; unrelated member
observation failure no longer blocks a valid lead; target adapter/native and
authority failures still refuse. Deterministic check requires zero aggregate
member observations for creation-backed reconciliation, including many members.
Negative control restoring the aggregate block must fail that regression.

Quick relevant web/current-lead tests and adapter tests; commit final source,
consolidate downstream pins, independent four-lane review before full application
CI/composed build. Deployment uses existing held machine claim and compatible
profile switch, with health/native/naming/latency and two180s CPU windows. Recovery
is forward compatible revert. Product scope belongs in the performance guide
and source comments; individual evidence stays here. Investigate lightweight
retry-state reads afterward if this does not meet the CPU target.


## Sixth pass: metadata-only retry scheduling reads

Latest fifth-pass windows are116.44% and103.17%, peaks185.96% and159.97%;
target remains unmet. Profile identifies retry settling22.98%, capture16.96%,
Store.Load7.26% and evidence loading6.28% (inclusive, not additive). Native and
browser transports already stream; avoid confusing transport with repeated
server work. This pass removes eager snapshot work from passive idle decisions.

Add Store.LoadMetadata sharing Load's scope/private marker/schema/metadata
validation and fallback-capability checks. For SQLite evidence it reads only
revision and metadata, retaining the existing lazy evidence view; legacy JSON
still loads and validates the whole record. Do not change full Load, locked
admission, migration, proof consumers or snapshot hashes/formats. Metadata still
includes and validates pending snapshot, binding, managed turn and fallback state.
Unmarked fallback-origin evidence must still be detected through its indexed
query even outside the first64 rows. No schema/API/native capability changes.

Only retryIdleCandidate uses the new read. Both candidate and under-lock settlement
hash metadata plus EvidenceRevision for SQLite, excluding its partial working
snapshot set. Every supported write increments the database revision, including
unloaded evidence changes; legacy state keeps complete snapshot hashing. Tokens
remain disposable scheduling hints, never send authority. Changed/due/uncertain
paths still acquire full admission and load/validate evidence. Direct database
edits without revision changes are outside the writer contract; corruption in
unread evidence is reported when that evidence is used, as with existing lazy
rows beyond the first batch. No cache, polling delay or new subscription.

Check metadata/full equivalence, pending proof validation, legacy no-migration,
missing database and migration sentinel, strict marker/permissions/scope and
unmarked fallback proofs. Use existing deadline/uncertainty/passive-read tests,
add digest equivalence and revision invalidation across loaded/unloaded rows.
Allocation gate compares real metadata versus full reads at1 and64 snapshots;
negative control eagerly loading snapshots must fail. Focused store/web checks
before commit and four-lane retained review; full CI/composed build afterward.
Deploy application under held machine claim, preserve native continuity, repeat
two180s CPU windows and latency. Recovery is a compatible forward successor.
Source comments own API/digest invariants; performance guide gets a brief reusable
rule about revision-based scheduling. Session records own results and rollout.

Sixth-pass scope refinement before commit: reconcileTurnRetry also loads state
only to test Uncertain and the migration sentinel, before Controller.ReconcileOnly
performs its own full Lock/Load. Use LoadMetadata for that prefilter too. Existing
uncertainty/disabled/held-authority/migration tests exercise the real caller;
extend the allocation regression to both idle scheduling and receipt prefilter.
The latter retains transition/runtime/team/conversation locks and identity proof,
and full locked evidence processing for uncertain or migrating records. No other
proof/status/fallback caller changes. This removes a second eager read without a
new mechanism or action-admission shortcut.
