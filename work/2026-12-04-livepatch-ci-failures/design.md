# Staging livepatch CI investigation brief

## Active corrective package J: distinguish controller warnings from kernel noise

I trial 1 completed its VM test successfully and shut down without RSS/fatal
console evidence, but `validate-generic-result.sh` rejected the outer controller
log's scheduler-capacity `WARNING: ... running alone`. This is a reproduced
validator false positive; trial 2 did not run. Preserve its logs and result
provenance. This defect is separate from the original real Intel RSS warning.

**Owner/files:** implementer1 owns the narrow correction in
`tools/livepatch/validate-generic-result.sh` and regression cases in
`tools/livepatch/tests/generic-safety.sh`. Existing `run_case` already supplies
separate outer `extra` and inner `semantic_extra` log lines; extend those cases,
not the harness or receipt schema. A short source comment explains the two log
roles. No VM, scheduler-limit, payload, detector or CI changes are needed.

**Settled behavior:** retain all non-WARNING fatal signatures in both log roles.
Keep bare `WARNING:` rejection for semantic/guest evidence. In the outer
controller log, replace the bare `WARNING:` match with recognizable kernel
warning forms (`WARNING: CPU: ...` and `WARNING: at ...`, including surrounding
log/timestamp prefixes). An ordinary scheduler/resource or other application
`WARNING:` alone must not count as a kernel warning. Use two small role-specific
patterns composed from the existing shared fatal pattern; do not filter entire
warning-bearing lines, whitelist a test name/resource value or suppress a
different fatal signature on the same line. Existing runner exit, result identity,
success summary, semantic marker and cleanup checks remain unchanged. The
semantic regex and underlying shutdown detector are not relaxed.

**Acceptance/tests:** existing valid evidence plus the actual scheduler-capacity
warning is accepted; a generic outer application warning alone is accepted.
Outer kernel `WARNING: CPU:` and `WARNING: at`, semantic bare `WARNING:`, and
both logs' existing BUG/RSS/panic/error cases remain refused. Include a combined
benign outer warning plus fatal kernel signature to prevent accidental whole-line
suppression. Retain all existing bad-status, missing/duplicate summary, forged
context and unclean-marker negative cases. These tests exercise changed
acceptance boundaries, not merely regex implementation details.

**Checks/delivery:** run shell syntax checks on both owned scripts and the
existing generic-safety suite through its repository check/wrapper, whose exact
dependency-rich invocation is in `os/livepatches/tests/default.nix` (the
`livepatch-qualification-check` derivation). Use the repository Nix environment;
do not invent a standalone invocation that omits its generated workload/config.
Reuse the retained clean trial evidence for a focused validator regression with
a new output and preserved originals; no VM rerun is necessary to prove this
false positive. Commit the narrow changes with required hooks, then provide
evidence for lead's independent final review before any long post-fix VM repeat.
Long/uncertain checks use the monitor workflow. No local kernel compilation.

**Compatibility/risk:** no CLI/receipt/JSON or guest contract changes. The risk
is wrongly accepting real kernel warnings; the positive/negative role matrix
above is mandatory. Source and validation evidence must distinguish corrected
controller classification from the unresolved original RSS defect. This brief
is sufficient for implementation now; no further study or approval gate.

## Active execution brief H: selected local AMD diagnostic

User explicitly directs selected local testing. This supersedes the earlier
Intel-first/CI-first recommendation: the observed failure is not established
as Intel-specific, and the admitted AMD counterpart is a useful diagnostic.
Lead released H to implementer1, whose previous package is accepted.

- **Scope/inputs:** current selected source
  `7d55f313f9cfbc84105a6d9a7fccb8aa6f592803`; exactly one existing row,
  `6.12.48.1--set-vendor-busy-transition--amd`, on local AMD/KVM. Use an owned
  checkout, fresh short state directory and existing discovery/capture/verify/
  `run-profile.sh` interfaces. Do only required input/cache preflight; proceed
  without an exhaustive closure audit. Preserve exact evaluated kernel, payload,
  guest and source identities in H evidence.
- **Owner/boundary:** implementer1 prepares the command, prerequisites and
  diagnostic evidence/cleanup. Lead registers the prepared long command with
  one verification watcher under `dev-session-monitor`. No product edits,
  no-payload fixture, CI/workflow change, remote dispatch or upstream search.
- **Checks/invariants:** retain existing row admission, payload transition,
  workload progress, cleanup and fatal console checks through complete shutdown.
  Stop unexpected local kernel compilation and diagnose substitution/output
  availability. Do not mask warnings or alter vendor admission. Missing routine
  inputs are preparation work, not a reason to require perfect closure proof.
- **Evidence/stop:** one selected row, complete bounded log references, runner
  exit/result, full shutdown outcome and ownership-aware VM/process cleanup.
  Stop on input/admission conflict, uncertain cleanup or unexpected kernel build;
  otherwise report its actual result. No automatic repetitions or wider suite.
  Prepared runtime is expected to be minutes; preparation/substitution time is
  separate. The watcher reports evidence; architect/owner diagnose any failure.
- **Interpretation:** reproducing the RSS warning locally disproves a necessary
  Intel-only trigger for that reproduction and enables focused diagnosis. A
  clean AMD run is useful current-input evidence, not proof the Intel warning
  is fixed or absent. Runtime evidence selects the next smallest fix/check.

This brief is sufficient for H preparation/execution now; no additional
planning package, user approval or Intel resource is required for this local row.

H reported one actual current-head AMD pass: watcher session `89549`, exit 0,
4m54s overall, test 234.53s, `1 tests successful`, state
`/tmp/lp-h.tida8z/profile-utf8`. Final console/input/cleanup acceptance is with
implementer1 and lead; no rerun is launched here. This establishes one AMD
success, not a fix, Intel-specific cause or proven nondeterminism across otherwise
identical inputs. After H acceptance, the preferred next discriminator is one
existing selected Intel busy row with reused current inputs and proper Intel
execution ownership. That exact row requires Intel/KVM admission. If an Intel
window is not promptly available, a bounded recurrence probe of at most three
fresh local AMD trials can reuse H preparation (about 15 minutes at observed
runtime), stopping at the first warning or uncertain cleanup. No automatic
extension, broader suite or speculative product patch. Reproduced evidence
selects same-host payload/no-payload isolation or focused instrumentation;
clean trials remain bounded non-reproduction evidence. Lead selects/releases
the next execution after H acceptance; these are proposals only.

**Released I:** lead accepted H after console, runner and process verification,
then assigned implementer1 **two** fresh serial AMD repeats with the same verified
current inputs, for **three trials total including H**. One fresh watcher owns
this batch. Stop at the first RSS/fatal warning, uncertain cleanup, input mismatch,
unexpected kernel compilation or unrelated first cause. No product/control edits
or Intel scheduling. If both additional trials pass, end this recurrence campaign;
do not extend it or treat three clean AMD results as a fix. Synthesis follows
the actual outcome, with no new design study or execution gate.

## Active corrective phase: current staging only

Latest user steering requests fixes for recent staging-head failures and asks
for the proposed approach first. This supersedes the original report-only
scope below. The present phase remains read-only evidence/design until lead
presents the concrete fix/check path; no implementation or reproduction package
is released yet. Development and necessary verification are in the intended
scope, but merging/deployment are not authorized. Historical November issues
and their earlier mitigation recommendations are reference only, not current
corrective work unless freshly shown relevant.

Fresh E snapshot: staging is `7d55f313f9cfbc84105a6d9a7fccb8aa6f592803`, a
nixpkgs-only `flake.lock` update whose direct parent is the original anchor
`0b63ba353659632a98efa9b8e1e6722cd8718c81`. No ordinary CI or livepatch
qualification run was found for this head; observed kernel-build checks are
successful/queued. Missing qualification is not passing qualification. The
parent's qualification snapshot still has the same Intel 6.12.48.1 busy row
shutdown failure, with 31 passed, one failed, one skipped and three queued jobs.

The immediate earlier `473c7383` ordinary CI failure was a 112-test suite
preparation exit before any VM examples; its retained log does not identify a
failed derivation. The same 112-test suite subsequently passed at `0b63ba`.
That superseded preparation incident currently supplies no product-fix target;
do not reopen it or the November failures without fresh contradictory evidence.

| Package / owner | Deliverable, boundary and acceptance | Status/dependencies |
| --- | --- | --- |
| E / implementer0 | `recent-head-evidence.md`; fresh exact staging/run/job/signature inventory and immediately recent ordinary-suite applicability, no CI wait/rerun | Released; source of current applicability facts. |
| F / implementer2 | `rss-candidates.md`; read-only search for later stable fixes matching C's exact final-mm `MM_FILEPAGES`/RSS-counter signature. At most three candidates, with exact commit/range, absence/presence in pinned .48, required trigger versus observed workload, counterevidence and a discriminating check/backport assessment | Released by lead. First checkpoint about ten minutes; first-pass ceiling thirty minutes, stop sooner on a useful candidate/probe. Existing local source first; no broad CVE/kernel-upgrade search, builds, tests or product changes. |
| G / implementer1 | `reproduction-plan.md`; exact supported command/entrypoint and minimal future no-payload driver boundary, known cached inputs versus current-head unknowns, local Intel/KVM and retained runner match, duration/log/stop criteria | Released by lead; planning only, first checkpoint about five minutes and ten-minute pass ceiling. Read-only known paths/store metadata; optionally one existing current .48 build receipt. No prototype, Nix evaluation, build, test, remote mutation or exhaustive closure audit. |

F is safely independent of the pending current-head runtime result: its output
is a bounded causal hypothesis, not proof the current head fails. Search terms
and source paths follow C's `check_mm`/`__mmdrop`, `rss_stat`, `MM_FILEPAGES` and
per-CPU accounting evidence. A title/keyword match alone does not establish a
candidate. Any changed nixpkgs/kernel derivation inputs must be captured before
reusing prior runtime evidence.

The first decision milestone is E/F evidence plus a concrete current-applicable
fix or reproduction plan for lead to present. If F establishes a narrow likely
accounting defect, the plan must give its trigger, absent source change, minimal
correction and a check that distinguishes it. If F is inconclusive, the next
useful step is a controlled current-input Intel pair using the existing workload
and exact-target payload: full payload lifecycle versus an explicit no-payload
diagnostic, both through VM shutdown. Do not stop merely at unknown attribution.
That pair is planned, not launched or released in this phase.

Future execution must use an owned isolated worktree/diagnostic directory,
record exact kernel/configuration/nixpkgs/payload/CPU identities and preserve
the original qualification assertions. Use prebuilt/cached kernel outputs;
identify missing outputs before any build and stop unexpected local kernel
compilation. A clean AMD run is not matching Intel validation. No-payload control
needs its own explicit diagnostic script, not a bypass that makes the production
qualification test pass without exercising the payload. Prefer one controlled
pair before deciding whether a bounded repeat is informative; do not launch the
112-test suite to diagnose this one row.

The verification plan follows `dev-session-monitor`: exact prepared long checks
have one watcher/owner, complete logs and stop/escalation conditions; the design
owner diagnoses returned evidence. Preparation must estimate cache/build cost
and name the uncertainty each run resolves. A later substantive fix must have
quick checks, committed final changes and independent final change review before
long integration validation. Exploratory evidence collection is not final fix
validation. No warning suppression, weaker shutdown checks, speculative blanket
kernel upgrade, silent removal of the old-target qualification, merge or
deployment is part of this plan. Compatibility must preserve exact-target
payload ABI, production manager/receipt contracts and ordinary recovery behavior.

### Plan-first checkpoint after E/F/G

[E](recent-head-evidence.md) confirms only the inherited Intel shutdown warning
as a concrete recent qualification failure; current-head qualification is
missing. [F](rss-candidates.md) found no well-matched later stable fix. Its file
huge-PMD ordering candidate needs an unobserved huge-page path and naturally
accounts in 512-page units; the device-DAX/PUD-remap candidate needs unsupported
fixture/configuration. Neither supports a backport or upgrade as this fix.

[G's concrete commands and input boundary](reproduction-plan.md) establish that
the local host is AMD, so it cannot satisfy the Intel row's admission. The
shared runner must be scheduled through its supported CI interface or a separately
owned verification window; direct SSH access/ownership is not assumed. Old
kernel/module/QEMU paths exist locally, but the old guest closure and canonical
campaign plan/capture are absent. Current inputs require later evaluation/cache
preflight; identical kernel release text cannot justify mixing old payload bytes
with newly evaluated inputs.

**Preferred first execution proposal:** after presenting this plan, use the
existing qualification workflow restricted to kernel 6.12.48 on freshly verified
staging. This establishes current-input coverage without changing workflows or
inventing a diagnostic facility before one is necessary:

```bash
gh workflow run livepatch-qualification.yml --repo vpsfreecz/vpsadminos \
  --ref staging -f kernel_versions=6.12.48
```

This is a proposal, not an executed command or newly released package. Before
launch, bind the refreshed head and resulting run/attempt, account for existing
same-branch runs and workflow concurrency, and use the monitor skill for the
exact new run. Inspect completed failure evidence promptly rather than waiting
for unrelated queued work. Because current staging has changed inputs and no
qualification result, this provides missing current evidence; it is not a blind
rerun offered as proof that the original warning was harmless.

The selector is only a kernel selector: it schedules all selected .48
qualification profiles/platforms **and an eligible ordinary regression suite**
with that captured stack. Manual dispatch cannot reuse ordinary push coverage.
The parent reference shape is nine qualification rows, one ordinary-regression
job and three orchestration jobs, not an evaluated promise for current staging.
Queue, preparation and full-run time are unknown. The previous single failed row
took 74 seconds, but that is not an estimate for this workflow. This corrects
the preliminary one-row/no-full-suite assumption above; the existing interface
cannot deliver that narrow CI launch.

**Conditional alternative:** strict one-row/pair execution needs explicit Intel
scheduling and a separate diagnostic entrypoint. The supported row command is
`tools/livepatch/run-profile.sh --plan PLAN --capture CAPTURE --evidence-dir DIR
--row-id 6.12.48.1--set-vendor-busy-transition--intel --state-dir STATE`, but its
wrapper builds the runner and prebuilds the selected guest; G lists necessary
later dry-runs and input checks. There is no existing no-payload flag. Its
minimal future control must reuse the guest/workload/cleanup and full shutdown
detector, assert no patch in the control, and preserve the original payload
transition/release assertions in the other arm. Diagnostic outputs must never
masquerade as accepted qualification receipts. No such code is written or
released now.

A future pair would use fresh serial VMs with matched inputs, workload exposure
and host conditions; G proposes a 30-second minimum worker window and flags
longer transitions as unequal/inconclusive exposure. This duration is a
diagnostic proposal, not an existing fixture option or final implementation
contract. With inputs prepared, its estimate is 2–3 minutes per arm, 5–6 minutes
for one pair, excluding scheduling, code/review, substitution and setup. Stop on
unknown ownership/cleanup, unexpected kernel compilation, admission/input
mismatch, or a decisive control failure. Both clean arms establish only one
non-reproduction; do not loop or widen to the whole suite automatically.

The standard target workflow is initially preferred for current coverage because
it needs no new code; its broader cost is explicit. If reproducing the current
warning or avoiding that broader suite warrants the controlled pair, release
one bounded diagnostic execution package with the missing scheduling/control
contract settled. Returned runtime evidence then selects the smallest actual
fix and focused validation. No product fix is currently justified by source
evidence alone, and no execution, approval question or additional package is
issued at this checkpoint.

## Original investigation scope and settled boundaries

Investigate existing vpsAdminOS staging CI at
`0b63ba353659632a98efa9b8e1e6722cd8718c81` and a bounded older sample.
Identify distinct failure mechanisms and recommend the smallest justified
solutions. This is investigation only: no product edits, commits/pushes,
workflow reruns, builds, deployments, integration or session lifecycle actions.
The lead owns tracking and allocation; architect0 owns this brief and synthesis.

The exact SHA exists in `repos/vpsadminos.git`, with subject
`os: batch livepatch blocker assistance`. Source reads use explicit revisions in
the canonical bare repository; no project worktree is needed. The verified
session is `2026-12-04-livepatch-ci-failures`. Both environment identity variables
were absent; `dev-session current` from its tracking directory matched the
trusted thread binding. Unrelated shared-checkout changes must be preserved.

Readers are maintainers deciding what to fix next. Evidence remains in this
session; product documentation changes are unnecessary. The lead maintains the
package status table in [state.md](state.md), avoiding duplicate status records.

## Released investigation packages

| Package / owner | Deliverable and file boundary | Dependencies, acceptance and limits |
| --- | --- | --- |
| A / implementer0 | [ci-evidence.md](ci-evidence.md), run/job chronology and compact signatures; raw downloads only in its assigned evidence directory | Exact anchor SHA plus bounded older staging sample. Record workflow/run/job IDs, attempts, SHAs, conclusion, failing step, first causal signature and artifact references. Distinguish cancellation/queued work from failed execution; sample nearest useful older failures and a green boundary. No source diagnosis beyond locating the signature; no reruns or waiting for queued jobs. |
| B / implementer1 | [source-tracing.md](source-tracing.md), workflow/test/manager contract trace | Start independently from exact-revision static topology, then use A signatures. Initial paths: `.github/workflows/{livepatch,livepatch-qualification,ci}.yml`, `tests/suite/kernel/livepatch-{set,batch,fix}.nix`, `livepatch-set/{manager,workload}.nix`, `os/modules/services/livepatches/live_patches.py` and focused tests. Map jobs to assertions and manager/fixture mechanisms; compare anchor versus parent for relevant contracts. No duplicate CI extraction. Extend only when evidence points elsewhere. |
| C / implementer2 | [shutdown-accounting.md](shutdown-accounting.md), shutdown warning and accounting trace | A supplied exact job/artifact. Trace `Bad rss-counter state` in the exact pinned 6.12.48.1 kernel source if available, osvm stop/kernel-error handling, and relevant fixture teardown; obtain shared fixture anchors from B. Compare only relevant kernel/payload/fixture identities at anchor and green `7019f933390d65284f5a1b0fc4ce51a35de6f55f`. Explain warning semantics, timeline, counterevidence, hypotheses and missing causal evidence. Preserve the warning as a real failure; earlier clean health does not make it harmless. |

The lead accepted B and C for release. Remaining implementers are reserved;
additional packages require distinct independent evidence gaps. Each owner
writes only its assigned evidence file(s), never this brief, product source or
the Git index. Same-session technical clarification uses actual sender addresses
and stable message UUIDs. Scope and consequential ownership changes go to lead.

## Evidence contract and invariants

For each distinct cause, retain the exact SHA/run/job/attempt and a short log
anchor, then connect it to revision-specific source and the expected behavior.
Separate the first causal failure from cleanup fallout and downstream skips.
Classify each conclusion as established, supported hypothesis or unknown.
Repeated failures of one signature need representative evidence and a frequency
statement bounded to the inspected sample, not another full investigation.

CI names and commit subjects are not causal evidence. Distinguish livepatch
manager regressions, patch/kernel behavior, fixture assertions, build/cache or
runner problems, and older unrelated CI failures. A later successful check does
not establish that an earlier failure was harmless. A pre-shutdown health sample
does not cover shutdown. Do not mask kernel warnings or weaken safety assertions
as a shortcut to green CI.

Use only task-relevant read-only Git/API/artifact inspections. Do not realize Nix
derivations, build kernels or start long tests. Existing peer-session content is
reference only, with source sensitivity checked before retention; no such
content is needed for the initial packages. Never retain credentials.

## Acceptance, checks and stopping conditions

Completion requires exact failing runs/commits and signatures, evidence-backed
mechanisms, smallest plausible remedies, explicit unknowns and validation
proposals. If the warning's producer is known but the corrupting path is not,
report that limit rather than assigning a speculative root cause. Older causes
must be separated from anchor livepatch behavior. Queued and cancelled jobs
remain incomplete evidence; this investigation does not wait for them.

Quick checks are explicit-revision source/log reads and consistency checks of
the evidence matrix. Owners stop when the mechanism is established or the exact
missing evidence is identified. Architect synthesis consumes their reports,
checks targeted contradictions and returns substantive gaps to the owner rather
than repeating extraction or tracing. Routine investigation and evidence do not
trigger final change review.

Longer validation is proposed only: identify the smallest existing focused
unit/static check or exact VM test, its required kernel/payload/CPU context,
expected observation and remaining limits. Any later runtime reproduction,
implementation or CI rerun needs a separate authorized work package. Preserve
kernel health checking through VM shutdown in future validation.

## Compatibility, deployment and recovery

This investigation changes no persistent schema, API, manager receipt/JSON
contract, kernel ABI or deployment state. Recommendations must identify effects
on those contracts and mixed kernel/payload versions where relevant. No machine
reservation, deployment ordering or rollback is needed for read-only evidence
collection. A future corrective package must retain exact-target patch/kernel
compatibility and recovery safeguards rather than changing defaults implicitly.

## Synthesis: current shutdown failure

At the requested SHA, ordinary CI and livepatch documentation passed. The
qualification run
[47224508561](https://github.com/vpsfreecz/vpsadminos/actions/runs/47224508561)
had one completed failure in the inspected snapshot: Intel
`6.12.48.1--set-vendor-busy-transition`,
[job 144760149850](https://github.com/vpsfreecz/vpsadminos/actions/runs/47224508561/job/144760149850),
artifact `15822996465`. Some jobs were still queued; this is not a claim about
their eventual outcomes. The example, workload cleanup and pre-shutdown health
sample passed. Shutdown then emitted
`BUG: Bad rss-counter state ... type:MM_FILEPAGES val:11`, and the harness
correctly failed the whole test with `OsVm::KernelFailure`.

[C's source and artifact trace](shutdown-accounting.md) establishes that pinned
Linux `5bbd15d9e42bca0ca4a8d102f5ea95cc71803e44` reports this from
`check_mm()` at final mm-reference release. It sums global and per-CPU RSS
counters, where zero is required. This is a genuine accounting invariant
violation, not merely an approximate read of an unflushed local counter. Eleven
residual file-mapping accounting units do not prove eleven physical pages leaked.
The warning has no stack or task identity, so the corrupting path remains unknown.
The log's `Power down` message precedes final guest execution; the detector must
continue through shutdown.

B establishes that this generic row directly loads, disables and removes the
module; it does not call the changed manager batching code. The parent-to-anchor
change touches manager code, focused tests and documentation, not this row's
workflow/fixture/payload. This excludes direct execution of that manager change
as the shown mechanism; it does not establish universal manager correctness or
exclude indirect payload/kernel timing effects. The payload replaces affinity
and NFS functions, with no direct RSS-accounting modification.

No introducing commit or matched green boundary is established. The latest green
run `46961918745` at `7019f933390d65284f5a1b0fc4ce51a35de6f55f` exercised
6.12.113.5; its source lacks the failing 6.12.48.1 payload. A found no matching
Intel 6.12.48.1 busy row among six sampled recent greens. The anchor's AMD row
passed, which does not establish an Intel-specific cause. Full chronology,
scope and gaps are in [A's inventory](ci-evidence.md).

The minimum proposed next diagnostic is an explicitly authorized controlled pair
on the same 6.12.48 source/configuration and Intel host context: the bounded
workload and shutdown without a loaded livepatch, versus the exact captured
payload's apply/reverse lifecycle, cleanup and shutdown. A separate diagnostic
script is needed for the no-payload control; removing `insmod` from the existing
qualification test would invalidate its transition assertions. Keep full console
capture and shutdown failure checks. Record CPU/microcode, exact inputs and
payload bytes. Failure without the payload shows that loading is unnecessary
for that reproduction; failure only with it strengthens association but does
not identify a defective patched function. A clean single run proves neither
absence nor resolution of an intermittent defect.

If the pair does not localize the path, instrument the nonzero final check with
task/mm identity and a stack, then earlier accounting events for the same mm as
needed. A destruction stack alone may still miss the earlier corrupting update.
Only then select an accounting fix, payload correction or fixture change.
Neither filtering the warning nor upgrading the kernel is an evidence-backed
fix from the present record. No reproduction or corrective validation was run.

## Synthesis: older failures and remaining operational issues

The older red runs expose different harness and runner defects as earlier
blockers were removed. They are not evidence of one persistent livepatch
manager regression. [B's exact-source trace](source-tracing.md) establishes the
following corrections as ancestors of the anchor and confirms their behavior
remains in its source. This is source/ancestry evidence, not fresh runtime
verification of each historical case.

| Older observed failure | Corrected mechanism already present at the anchor |
| --- | --- |
| Ruby `null` NameError | Parse quoted JSON instead of embedding JSON directly as Ruby (`42122b99`). |
| Reused profile/capture directories | Isolate run/attempt/job state and use fresh capture workspaces (`69eb0f00`, `ccd51ed3`). Preserve pre-existing-path refusal. |
| Unix socket path 141 bytes | Short state paths and an explicit prefix-byte budget (`a3dcbf36`). |
| QEMU 8 vCPUs versus 4-core topology | Explicit matching socket/core/thread topology (`a7d93754`). |
| Missing captured `kernelVersion` | Join captured members with the authoritative planned target (`d547a50f`). |
| Missing workload `/var/tmp` parent | Use `/tmp` and validate parents (`548be623`). |
| Successful workload converted to exit 1 | Keep normal `SystemExit(0)` outside the ordinary exception handler (`78b4c024`). |
| Reverse transition timeout after sysfs files disappeared | Recognize completed disable by directory disappearance while the module remains, then remove the module (`6e7ef9e9`). |

A's chronology supplies the full failing SHA, run and job for each row; B's
correction inventory supplies full correction SHAs and source anchors. The
downstream missing-receipt errors and cancelled matrix rows should not be counted
as additional kernel defects.

Three bounded gaps remain apart from the current kernel issue:

- Run `45038152266`, job `137420445583`, refused preparation because prior-run
  QEMU/virtiofs processes remained. The guard correctly prevented conflicting
  work. The evidence does not establish why cleanup failed or whether that work
  was still active. Any future recurrence needs exact run/process ownership
  reconciliation, then owned termination/reaping if stale. Preserve the guard;
  validate cancellation/timeout cleanup with existing lifecycle fixtures rather
  than killing arbitrary runner processes.
- The same run's collector, job `137506649230`, failed while Nix snapshotted a
  `path:.#livepatch-ci-tools` input whose `.git/objects/pack/*.rev` file disappeared.
  That is an established source-snapshot failure before semantic validation.
  Concurrent Git maintenance is a plausible explanation; the writer is unknown.
  The results checkout still lacks `maintenance.auto=false`, although neighboring
  jobs use it. Applying that existing convention to results is the smallest
  concrete mitigation proposal. It is not a proven cure. Validate the existing
  CI-tool check in that checkout context and observe any competing pack writer
  before claiming the race resolved.
- Earliest inspected run `43621834236` exited after substitutions without a
  meaningful first-cause diagnostic and uploaded no row state. The missing
  diagnostic is the limit; it does not support kernel or cache attribution.
  Preserve the pre-state failing command, stderr and exit status in any later
  authorized reproduction. No blind rerun is proposed as proof of resolution.

## Recommended order and completion

1. Keep the current shutdown failure visible and perform the controlled
   same-target Intel diagnostic pair described above when separately authorized.
   It directly addresses the remaining real kernel-health failure. Select a
   product correction only after attribution; retain exact-target payload
   compatibility and shutdown checks.
2. In a separate corrective package, align the results checkout's Git-maintenance
   setting with existing jobs, with the snapshot/competing-writer validation
   above. Treat this as a small, unverified mitigation for a different old error.
3. Address stale runner processes on demonstrated recurrence using ownership and
   cleanup evidence; improve early-failure diagnostics where evidence is absent.
   Existing historical fixture fixes need no duplicate patch or broad rerun.

Lead accepted A, B and C. Investigation synthesis is complete within the retained
evidence: exact current and older failures, source mechanisms, correction
ancestry, recommendations and unknowns are linked above. No product fix, build,
test rerun, deployment or Git mutation was performed by the architect or the
evidence packages. The current corrupting kernel path and historical sidecar
writer remain unknown; proposed validation has not been executed. Routine
investigation/evidence scope requires no final change review.

## Follow-up brief: why 6.12.48.1 changes affinity, and full payload scope

The user asks why this payload patches `sched_setaffinity`, what else it does,
and how the age of 6.12.48 affects interpretation. Lead released package D to
implementer2 after C acceptance and capacity confirmation. D owns only
[payload-contents.md](payload-contents.md); architect0 owns this addendum and
synthesis. Existing investigation guidance and no-build/no-mutation limits apply.

D reads exact-anchor payload defaults, every selected patch, metadata and
directly relevant recorded rationale/history. Acceptance is a complete
source-backed inventory of changed functions and effects, distinguishing
production fixes, qualification perturbations and module/release plumbing;
specifically establish why affinity is included and whether it is related to
NFS. Quote recorded intent where available and label any inferred rationale.
Separate semantic patch hunks from kpatch assembly/generated infrastructure;
do not equate the latter with additional unrelated kernel fixes. Source/binary
completeness limits must remain explicit if an existing artifact cannot prove
the emitted function set.

C's accounting findings remain the reference for the current failure. Kernel
age makes unrelated, later-fixed bugs plausible, but neither establishes this
warning's cause nor proves a newer kernel fixes it. No broad upstream bug search,
kernel comparison campaign, test, build or implementation is in this follow-up.
Stop once payload scope and documented rationale are established, or state the
specific missing rationale. The lead retains acceptance and user communication.

### Follow-up conclusion

[D's accepted payload inventory](payload-contents.md) resolves the rationale:
introducing commit `41a4da88a7ca837a1e2d1bcc0692585331990c5c` explicitly carries
forward the container-visible CPU affinity correction from the retired payload
while adding the NFS security fix. The affinity change is an intentional product
correction, not an artificial qualification perturbation. No source dependency
connects it to the NFS fix, and inclusion does not establish a past production
rollout. The earlier statement that affinity is patched was correct but omitted
this rationale.

- `sched_setaffinity`: intersect a container's requested CPU mask with its
  container-visible mask instead of rejecting a request that also includes
  hidden CPUs. Visible `{0,1}` plus request `{0,1,2,3}` yields `{0,1}`; request
  `{2,3}` still fails with `EINVAL`. Permissions and the host path are unchanged.
- `nfsd4_sequence`: check authentication overhead, the fixed SEQUENCE reply and
  any required following-operation error space before accepting the slot and
  restricting reply space. This prevents an undersized successful reply from
  overflowing the slot reply cache (`CVE-2026-99362`).
- One additive module contains both fixes. The shared framework checks the
  expected native/predecessor state, advertises `6.12.48.1` after patching and
  restores `6.12.48` after unpatching. Its three callbacks, helper functions and
  state record are release plumbing; their carrier in `kernel/bpf/core.c` does
  not add a BPF fix. `auth_rpcgss` supplies symbols, with no replaced function.

D matched the existing module/inspection identity to A's captured bytes; the
inspection lists exactly the two semantic replacements. This release does not
import all intervening stable-kernel fixes. Other bugs in the older 6.12.48 base,
including bugs fixed later, remain plausible. That is consistent with the
unresolved RSS warning, but does not identify its cause or prove a newer kernel
cures it. D and this synthesis are complete; no additional checks, builds or
changes are needed for the requested explanation.
