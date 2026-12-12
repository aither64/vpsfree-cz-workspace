### UI-DEP-PENDING: admission, task execution and native-process provenance

**Bounded design recommendation, 2026-10-19; no API/code release.** Current
session and both environment markers match the thread binding. Live roster22
retains architect0 Astra/xhigh and both implementers Sol/xhigh with their saved
write access. Applicable guidance was reused and confctl AGENTS.md read. This
assessment reads only existing event/presentation and bounded scheduling source;
it does not inspect the UI-01 candidate, run it or audit operational outcomes.
Owner1's subsequent retained-source relay confirms the same event/model facts.

**Source facts.** Paths below are relative to the current confctl worktree:

| Anchor | Consequence |
| --- | --- |
| src/events.rs:41,109–127 | TaskState contains final outcomes only. TaskStarted carries TaskId/description; TaskProgress and TaskFinished carry no queue or spawn provenance. LogAvailable already carries TaskId. |
| src/events.rs:181–195 | EventSink.emit waits for the sole consumer's acknowledgement and propagates delivery failure. It does not prove execution, native spawn or final status. |
| src/presentation/model.rs:69–108 and live.rs:96 | TaskStarted registers state=None, which live rendering labels running. The current interface has no distinct admitted-but-unstarted state. Progress is not a lifecycle transition. |
| src/runtime_kernels.rs:241–331 | refresh validates an already-confirmed selected scope and constructs borrowed probe futures, then polls/joins them all. Its variable named pending contains both not-yet-polled and suspended in-flight futures. Poll::Pending does not establish queued or unstarted work. No bounded-capacity queue is established by this code. |
| src/runtime_kernels.rs:24–33,291–297 | All probes use the caller's ctx.task. The current mapping does not supply distinct per-host TaskIds. A renderer cannot manufacture per-host execution states from this shared identifier. |
| src/process/mod.rs:390–437,703–740,793–813 | Supervisor admission spawns an async owner worker, which performs cancellation/resource/setup checks before native spawn. Admission, worker creation and ProcessOutcome.started (captured before spawn) are not proof of a successful native spawn. The caller receives a joined result, not a live spawn notification. |
| src/presentation/model.rs:129–138; presentation/mod.rs:769–780,865–872 | Sanitizers are keyed by task/stream, but the tail is shared and unlabelled; current latest/final log display drops the already supplied TaskId. This corroborates owner1's attribution scope, without assessing its proposed correction. |

The inspected src/operations currently contains mod.rs, inputs.rs and
machines.rs; the previously planned build/deploy/health/ssh/connection/gc/compare
modules are future route dependencies, not existing scheduling implementations
proved here. No broad command audit is implied. The existing facts suffice to
attribute observations to their supplied TaskId and to show current logical
task states; they do not suffice to infer queue membership or native liveness.

**Recommended smallest interface.** Add one private UiEvent variant in a later
separately released UI-02 dependency: TaskPending { task, description }. Keep
TaskState as final outcomes; do not add Pending/Running to TaskFinished. Pending
means the operation owner has admitted this identified unit into its actual
work set and has not entered its execution body. It does not mean a child was
spawned, a future was polled, or an OS scheduler is withholding CPU time.

Use the label pending/not started. Do not introduce a distinct queued label or
queue counter from the current facts. Where a future operation has a real
application queue/permit, its source mapping can describe pending as waiting
for that named admission resource. A distinct queued subtype would require
that concrete emitter and transition map, not a generic inference in the
renderer. No new scheduler, semaphore, admission delay or queue is justified
just to make that label possible.

| State/fact | Producer authority and allowed display |
| --- | --- |
| Proposed/selected work | Existing preview/table before consent or admission. It is not a pending task and contributes no admitted/running counter. Selection alone does not commit to execution. |
| Admitted, not started | Actual operation-owned work record after required selection/consent and eligibility decisions, or an explicitly retained pending dependency. TaskPending uses the existing acknowledged channel; acceptance into the model establishes an attributed pending observation, not a process fact. If no such record exists, do not emit a synthetic pending interval. |
| Executing logical task | Existing TaskStarted emitted from the actual task execution body after existing scheduling/permit prerequisites. It promotes a matching pending row, or directly registers a task that has no queue phase. It means task execution has begun, including legitimate setup, not that a native child is alive or the remote effect occurred. |
| Native child started | A successful spawn is a different fact owned by Supervisor. The present caller/event interface does not publish it live. TaskStarted, an output byte, a timestamp or process-handle text cannot substitute. This proposal makes no native-running claim. |
| Terminal outcome | The owning operation publishes TaskFinished only from its result/skip/cancel/incomplete disposition under the existing outcome policy. UI progress counters never decide it. A missing final event leaves outcome unknown/incomplete, not successful, skipped or canceled by inference. |

For TaskStarted on an existing pending TaskId, require the same description and
preserve its identity/registration order; transition once to executing. Preserve
direct TaskStarted registration for existing callers. Repeated pending/start,
conflicting descriptions, start after final and progress after final are
producer errors, not task resets. Permit the existing identical terminal-result
repetition without creating another completion; reject conflicting final
outcomes. TaskProgress requires Executing and cannot promote Pending; do not
send fake zero progress to register work. Pending-to-Succeeded is invalid:
even a successful no-child/cache-reuse task must actually enter its logical
execution path, or be truthfully reported as skipped. The model should represent
Pending versus Executing versus Finished
explicitly rather than overloading Option<TaskState>. Keep whether execution
was entered alongside the final result so unstarted work is not counted as run.

This is an internal event change in one coherently built binary, not a persisted
format or remote protocol. Exhaustive consumer matches and local tests must be
updated together. No public CLI, process wait, timing, control or native evidence
interface changes are implied.

**Emitter and error invariants.** The operation owner chooses TaskIds for actual
logical units and retains their group/host/stage association. No renderer-side
IDs inferred from text or stdout are allowed. Current shared ctx.task may
describe the refresh batch only; per-host pending/running rows would additionally
need an explicit producer-owned mapping and exact source delta. Do not claim
that mapping already exists or add a global task registry/allocator framework.

Emit Pending only for actual admission. Emit Started inside execution, before
its first work action, through the existing acknowledged channel. If delivery
fails, do not knowingly continue new effects for that unit; retain the delivery
failure and follow existing owned cleanup/error propagation. Acknowledgement
proves event handling, not native start. An abandoned/failed delivery or missing
terminal message cannot justify a retroactive never-started assertion. Require
an authoritative owner disposition and coherent event history for that claim.
Do not add a second waiter, async Drop publisher or best-effort success event.

No extra consent, changed selection/ordering/retries/concurrency limits or fake
delay is permitted for UI observation. A fast direct task may transition without
an intermediate painted frame; ordered model events still remain truthful.
Never emit an artificial start just to register a skipped task or obtain 100
percent. An admitted task may finish without starting when the owning branch
actually decides to skip it, cancels it before entry, or records a real
pre-entry failure. Show its final disposition and not-started fact separately:
canceled-before-start is not killed, skipped is not successful execution, and
a pre-entry failure is not a child failure. Selection excluded before admission
belongs to the preview/selection result, not an invented queued task.

When an owner joins a coherent scope but lacks a task's result, display
incomplete/outcome unknown with the observed phase; this is UI coverage, not
process closure. Group finalization must not silently turn remaining pending
or executing rows into success, nor leave a final view claiming known live work
after ownership information is gone. Interruption of a remote effect retains
its existing uncertainty; no repaint can settle it.

**Totals and aggregation.** Count admitted units from explicit owner records,
not renderer silence, task output, row visibility or Poll::Pending. A known
finite workload may report its fixed total when actually established; dynamic
work has an unknown total until its owner establishes one. A discovered count
is not the final denominator. Distinguish pending, executing and final buckets
and retain skipped/canceled/incomplete counts. If reporting settled/total,
label that metric explicitly: it is not successful/total. Within-task progress
uses the existing completed/optional-total contract and its genuine unit; never
sum byte, path and host counters into one percentage. Unknown/zero totals stay
indeterminate, and 100 percent cannot change a terminal result. No additional
aggregate event is required now: derive counts for a known declared scope, or
keep the denominator unknown. Closure of that scope requires producer knowledge,
not the current number of displayed rows.

**Exact dependencies and ownership for a later UI-02 source brief.**

- Owner0/shared interface dependency: src/events.rs and its existing tests for
  the one TaskPending variant and acknowledged event contract. No ProcessRunner
  or ProcessScope API change is required for logical task lifecycle.
- Owner1/consumer dependency, after current UI-01 freezes: a separate successor
  proposal for src/presentation/model.rs, live.rs, mod.rs and owning tests plus
  docs/terminal-and-output.md. Add explicit phases/transition validation,
  pending/final display and group-finalization treatment. Preserve UI-01's
  attributed tail/log fixes and required-output ownership. No edits to its
  frozen packet; lead must sequence these overlapping presentation files.
- Owner0/producer dependency: UI-02 route-matrix must name each actual existing
  scheduler admission, execution entry, terminal disposition and TaskId owner
  before proposing code. Existing operations/mod.rs, inputs.rs and machines.rs
  gain no fake queue or progress just to demonstrate the API. Future operation
  files remain their M2/M3 dependencies and require exact-path releases.
- Existing feature scheduling example: src/runtime_kernels.rs can support a
  logical refresh task; per-host states require the separate ID/emitter mapping
  described above. This is a named feature-owner dependency, not an owner0 or
  current UI-01 edit release. src/process/mod.rs stays unchanged for the
  recommended logical-task contract. A later demand for live native-spawn
  status would need a separately reviewed owner-to-consumer observation point
  after owned spawn/setup, preserving drains/cleanup on delivery failure; this
  note neither designs a new process hook nor releases one.

**Meaningful acceptance checks to propose, not execute.** Model tests should
show one admitted task pending while another executes; correct stable-ID
promotion; direct start; truthful pending-to-skipped/canceled/pre-entry-failed
outcomes; rejection of conflicting or backward transitions; no inference from
silence/progress/output; and unknown final outcome after lost delivery. Exercise
unknown/dynamic/zero totals and settled versus success counts. Keep TaskId and
stream attribution stable under interleaved partial lines and shared log paths,
using UI-01's own source proposal as the eventual dependency rather than
duplicating its implementation now.

Future producer tests use actual controlled admission/execution points in the
released operation fixture: observe pending before entry, executing only after
entry, and explicit cancellation/skip before entry with no work action. A fixture
spawn failure may have a running logical task and no child; it must not display
native execution success. Cancellation after entry is not recategorized as
unstarted. Test rejected/missing acknowledgements and finalization with missing
outcomes without hiding earlier effects/errors. Later real-app PTY checks
establish visibility, not lifecycle provenance by screenshots alone. No new
process topology or fault/monitor framework follows from these planned cases.

**Independent UI-01 progress and retained limits.** Owner1 may continue its
already released presentation-only proposal for task/stream tail fragments,
matching row IDs and TaskId-bearing latest/final log locators. It must retain
returned sanitized required-output behavior, raw captures and sole writer/input
ownership. Current interfaces stay unchanged in that package; mark this lifecycle
dependency unimplemented/unqualified there. This recommendation grants no peer
release or source mutation. Current724/O/P1/P2, original staging journal, fixed32/
22 runtime gates, max34/opaque-wait/external-HOLD limits and codec UNKNOWN/UNMET
SAFE HOLD stay unchanged. Root owns state/portal and all subsequent dispositions.

**Root staging acceptance, BA-01 release and UI-DEP-PENDING acceptance received,
2026-10-19.** This is attribution-only status reconciliation. The short
[staging acceptance](evidence/m2/helper-diagnostic-compiler-staging-release-v1/staging-acceptance.md),
lead-supplied SHA256
f8de530aebfe1c50aa69b43b6b127caf8dde5f32108aea2f806130d2aa5edde7,
was read in full; no underlying audit was repeated.

Lead accepts E packet
7da33675ef078b879a12a72a860caf170f67888098d6c53cd7e330a576fba5b2
and manifest
5f7421042bfefd33fcccc33fb614aa9daa97cf64333abe95b59875da2b5ef19c
as STAGING EVIDENCE. Root reports verification of all29 support/exact31 files,
25 preserved old identities and31 external/reference identities; current live
and staged724 equality; closed O726; exact application projection and
1956/1122 binding recipe; all3831 journal extents/hash/row/ordinal anchors,
including201 null ordinals and726 actual='ABSENT' scalars; all726 full-write
counts/readbacks totaling4108710 bytes and100 directory identities. Saved1231
before/after preservation tables agree; current rawGit8/locks and all272
runtime/current-authority absences were checked by root. Saved copy body/request,
first handle24699 and final tool-terminal0 were read back. These are root's
metadata/evidence findings, not this architect's independent re-verification,
raw native-wait proof or a current1122 cache/closure audit.

This supersedes staging-acceptance-pending status only. Current724 is still
uncompiled/untested; current authorization/final execution-release remain absent.
The optional b11389 transcript/fragments/roundtrip/hash repair stay waived;
all history, unqualified internal digests and unavailable mismatch/os7 fields
remain preserved. E/O/source/controls/original journal are immutable. No Gate3,
product readiness or runtime acceptance follows.

The short [BA-01 source-preparation release](evidence/m2/behavioral-acceptance-preparation-release-v1/release.md),
lead-supplied SHA256
f3e6832e2ad49687e0178e9b79a5e9250614ad888f93cc4594855cb8157edeb2,
was also read in full. Owner0 is assigned only the isolated new
behavioral-acceptance-preparation-v1 package. Its closed proposed repository
delta contains these ten existing paths:

- tests/compat/core/run.py
- tests/compat/core/qualify_channels.py
- tests/compat/core/qualify_settings.py
- tests/compat/core/runner_test.py
- tests/compat/core/README.md
- docs/compatibility.md
- docs/compatibility-site.md
- docs/helper-diagnostics.md
- docs/remote-helpers.md
- tests/compat/helpers/qualification/README.md

The release permits only the isolated source/diff/contracts/check proposal;
expectation payloads, raw oracles, LOCK-JSON-01 authorities, current724/O/E and
all accepted driver/compiler/launch packets remain unchanged. No new repository
paths, live edits, candidate parsing/checks or execution are authorized. Additional
paths/APIs return as dependencies; terminal-and-output.md remains owner1-owned.
Coverage mapping does not establish implemented routes or retroactive parity.

Lead read and accepted UI-DEP-PENDING at7616–7788 as the future interface
contract: one private TaskPending tied to actual admission, logical execution
distinct from native spawn, terminal-only TaskState, truthful transitions/totals
and incomplete coverage. No invented queued/native-liveness state and no
API/code release. Owner0's later shared event/producer mapping and owner1's
separate consumer successor require later disposition, after UI-01 freezes and
with its attribution proposal preserved. Current UI-01 scope is unchanged;
runtime_kernels per-host mapping remains a separate named dependency.

Architect's current/session check and both present environment markers matched
the binding; applicable unchanged guidance was reused. Lead reports roster22
unchanged and root's markers both absent with current resolved from bound
tracking. Lead also reports one assignment refusal on a package-generation
transition, followed by re-verification and unchanged delivery, with no root
package mutation. This supplies no new package or runtime authority. Only this
design status was edited; no source/audit/runtime inspection, peer release or
lifecycle action. Root retains state/portal. P1/P2, current724/O, fixed32/22
runtime gates, max34/opaque-wait/external-HOLD limits and codec UNKNOWN wrapper
terminal/monitoring UNMET SAFE HOLD remain unchanged; no automatic next step.

