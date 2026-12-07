# CI optimization plan

Revised 2026-12-07 by architect0. The user has now authorized implementation and
measured CI results for this optimization. Architects own design/measurement
planning only; assigned implementers own application changes and checks. Long
verification follows quick checks, completed commits and mandatory independent
final review. This revision supersedes bounded jitter and cost-weighted ordering.
Affected-path selection is deferred in its entirety. Only this design is current;
supporting notes retain earlier alternatives. Integration is not authorized.

## Scope and fixed boundaries

Optimize the shared runner for vpsAdminOS and vpsAdmin, annotate measured test
costs, document their maintenance, remove current kernel duplication, and retire
the two host-upgrade cases explicitly selected by the user below.
Keep heterogeneous runners, resource limits and the new OOM-safe image-prebuild
batches unchanged. No production deployment or broader support retirement is
included.

Source evidence was collected at OS staging
`f2b3b9820d7b4d59a28d2b11a506b3ab098bba70` and vpsAdmin master
`c45b205fc75ce7705d78454f7af90209bb8b7cf3`; vpsAdmin pins OS
`e9d55bada43c888ae91139d549d156a0831817de`. These are recorded inspection heads,
not a claim that remote branches remain unchanged during future implementation.

## Scheduling contract

Add typed positive integer **`schedulingCost`** to the whole parent test,
**default 10**. It is an ordinal priority rank, not duration, probability, RAM,
CPU, timeout or a multiplier. Ratios between values have no meaning.

At queue construction, group selected parents by exact cost, shuffle each group
uniformly once, then concatenate groups in descending cost order. For example,
all cost-50 parents are shuffled before the shuffled cost-20 group, then 10, 5,
and 1. Do not apply jitter, a lottery or deterministic ordering within a group.
Keep script/example randomization unchanged. Keep one priority order through
resource waits and retries; there is no scheduling-seed subsystem.

This is **queue preference, not a runtime barrier**. Preserve the existing
first-fitting-parent scan and backfill: if a higher-cost parent cannot fit,
a lower-cost fitting parent can run. Do not idle smaller workers waiting for
an entire high-cost group to finish. Preserve condition-variable waits, resource
refresh/release wakeups and the current warned oversized-alone fallback when
nothing runs and no pending parent fits. VM resources are not priority controls.

Add `--test-order cost-random|random`, default `cost-random`. Here `cost-random`
means descending exact-cost groups with random order within each; `random`
restores uniform parent ordering. Missing legacy metadata defaults to 10;
explicit invalid values fail before VM execution. A focused subset keeps its
parent's coarse rank; do not multiply by scripts, examples, cycles or retries.
Fresh ordinary RNG per invocation is sufficient; existing example seeds do not
replay parent admission. Use a controllable RNG only in scheduler unit tests.

### Common authoring bands

Use this small shared scale in both repositories. Thresholds guide manual
classification; they are not enforced duration limits or promises.

| Cost | Typical successful whole-parent VM execution |
| ---: | --- |
| 1 | At most 2 minutes |
| 5 | Over 2 through 5 minutes |
| **10 (default)** | Over 5 through 15 minutes, or not yet measured |
| 20 | Over 15 through 30 minutes |
| 50 | Over 30 minutes |

Only exceptional short/long parents need explicit annotations; ordinary or
unknown tests inherit 10. Avoid many unique values, which would eliminate useful
random groups. The typed interface accepts positive integers, but maintainers
should use these established bands rather than invent a new rank per test.

Calibration uses completed parent start-to-finish VM execution, excluding queue,
image preparation and workflow build time. Never sum concurrent script times or
infer cost from CPU/RAM. Prefer several comparable successful runs and a typical
value; retain source, selected-script coverage, runner capacity and timing range.
A cheap focused subset does not establish a cheap full parent. Treat changed
fixtures/scripts/profile and heterogeneous-runner boundary cases explicitly.

Initial OS calibration is available in [vpsadminos-costs.md](vpsadminos-costs.md):
114 parents across three successful December runs, with ranges, medians and
nineteen boundary flags. The clearest initial annotations are:

| OS rank | Parents supported by retained timings |
| ---: | --- |
| 50 | `osctl/nfs-cancellation`, `dist-config/nixos-persistence-upgrade` |
| 20 | `kernel/loadavg`, `dist-config/start-stop`, `docker/almalinux`, `system/install-zfs` |
| 1 | `driver/rspec`, `driver/nixos`, `secrets`, `prometheus/exporters`, `system/boot/runit`, `system/switch-to-configuration`, `defaults`, `cgroups/system-v1`, `cgroups/system-v2`, `osctl/ct-cat` |

The full table proposes bands for other measured parents, including rank 5 short
tests; it does not require annotating every default-10 row or tuning every
boundary case. Confirm current identities/fixtures before applying historical
rows. Current `kernel/vpsadminos` belongs at default 10: its composition changed
and December median is 679 seconds, versus 1941 seconds in November. Do not
copy that obsolete long classification.

Implementation reconciliation: remove
`upgrade/impermanence-from-2abbe3cc1c10@v1` and
`upgrade/impermanence-from-2abbe3cc1c10@v2` under the user's retirement decision
below. This supersedes the earlier compatibility-default-10 exception; neither
case needs a cost annotation or a legacy-template metadata workaround.

[vpsAdmin calibration](vpsadmin-costs.md) covers all 125 current parents in one
successful full run, with an older full run and a newer six-parent run as qualified
cross-checks. Start with the firm assignments below; leave its thirteen additional
provisional rank-20 candidates at default 10 until comparable evidence supports
changing them.

| vpsAdmin rank | Initial assignment and observed parent execution |
| ---: | --- |
| 50 | `vps/user-data`: 42.8–49.8 minutes |
| 20 | `cluster/node-evacuate-concurrency`: 22.3–24.4 minutes; `storage/complex-destroy-order`: 16.8–19.4 minutes |
| 5 | Eleven confirmed short parents listed in the calibration, including `cluster/1-node`, `cluster/2-node`, `pool/create`, and four `tx/*` parents: roughly 2.8–4.6 minutes |
| 10 | Other/boundary parents initially, including current mock `webui`: 14.6–21.7 minutes |
| 1 | None justified by the observed vpsAdmin runs |

The obsolete three-VM WebUI result must not give the new one-VM mock a rank of 50.
Source/fixture changes and different runners prevent blindly pooling all samples.
Full row tables preserve evidence for later updates without becoming a runtime
database or a requirement to annotate every parent.

## Coverage retained and actual duplication removed

### User-declared completed host transition

The user explicitly said: **"i said I want to remove
upgrade/impermanence-from-2abbe…@v1/@v2"** and **"the upgrade is done and we no
longer need to test it"**. This is the user's declared completion/retirement
decision, not a claim that this investigation collected independent production
proof. Implementer1 removes exactly
`upgrade/impermanence-from-2abbe3cc1c10@v1` and `@v2`, their registration and
definition, and exclusively owned fixtures/documentation. Preserve shared
fixtures, general impermanence behavior/regressions and existing recovery
contracts. This retires real host-transition coverage; it is not kernel test
deduplication and must be reported separately in before/after inventories.

### Guest persistence and remaining kernel coverage

Keep `dist-config/nixos-persistence-upgrade` in **ordinary CI**, with all twelve
variants and existing standalone checks. It covers supported guest-module
adoption, persistent ownership/data and repeat activation. A host-daemon upgrade
test or pure activation check does not replace that transition. Neither deletion
nor relevance-based omission is part of this optimization.

Keep the current two-VM `kernel/vpsadminos` umbrella in CI. Remove `ci` only from
its four duplicate split cases: `kernel/misc`, `kernel/tmpfs/cgroups-v1`,
`kernel/tmpfs/cgroups-v2`, and `kernel/uptime`. They repeat eight scripts: five
`misc-*`, two `tmpfs-*`, and `uptime`. Retain direct diagnostic selectors and
unique CPU-view-v2 stable/unstable affinity, syslogns and release-owned tests.
Document canonical CI-filtered diagnostics such as
`kernel/vpsadminos#misc-attrs`; a split selector without `ci` cannot continue to
work unchanged in a dispatch that imposes `-t ci`. Preserve assertion bodies,
profiles and existing umbrella topology. Four duplicate VMs disappear; elapsed
savings remain unmeasured.

Full NFS remains the default: four protocols, all semantic assertions and
25 cycles per protocol, 100 total. Scheduling and deduplication come first.
A separate **optional** frequency proposal is quick=3 cycles per protocol
(12 total) on ordinary pushes and full=25 on nightly/manual full runs. It reduces
endurance depth while retaining protocol/assertion types. Without an affected-path
classifier, it cannot be described as automatically choosing full for relevant
or risky changes. Choosing it requires explicit workflow/profile wiring and
visible quick/full claims before discovery/prebuild; missing or invalid profile
must never silently mean quick. It is not an active implementation dependency.

The user prefers nightly full coverage and has no release process. Preserve that
preference for any later frequency proposal; do not add a release gate or an
unrelated scheduling workflow merely because selective CI is deferred. Do not
split NFS into four concurrent VMs on the small runner, cut failure timeouts,
or replace blocked-state evidence with a writer-start marker.

## Implementation packages and file ownership

Lead has assigned the following boundaries and accepts their release and results.
The contracts above are settled; exact baseline/capacity observations do not block
independent implementation. Lead sequences shared files and owns CI dispatch and
monitor registration. No session lifecycle actions are authorized.

| Package / owner | Deliverable and files | Dependency / acceptance |
| --- | --- | --- |
| Kernel dedup, host-transition retirement and OS annotations / implementer1 | Four split definitions and calibrated parent definitions under `tests/`; exact two `upgrade/impermanence-from-2abbe3cc1c10` cases, registration/definition and exclusive fixtures/docs; coordinate shared documentation with implementer2 | Independent of scheduler mechanics. Eight duplicated kernel assertions selected once; two user-retired host-transition cases removed separately; guest persistence's twelve variants, general impermanence and all other distinct coverage/direct diagnostics retained; costs match evidence. |
| Shared scheduler and OS instructions / implementer2 | OS `tests/make-test.nix`, `test-runner/nix/lib.nix`, `test_list.rb`, `test.rb`, `executor.rb`, CLI app/command, nearby specs/man page, `AGENTS.md` testing pointer and `docs/os/testing.md` | Additive parent metadata; grouped shuffle and uniform opt-out; unchanged scripts, resources, prebuild and results. No `TestScript` metadata change. Incorporate implementer1's diagnostic paragraph in the owned documentation window. |
| vpsAdmin adoption, annotations and instructions / implementer0 | Provider pin via `tools/update_vpsadminos_flake.sh`, calibrated parent definitions, `AGENTS.md` testing pointer, `tests/README.md`, consumer checks/evidence | Published reviewed OS provider first. Prepare disjoint annotation/docs work beforehand; verify packaged framework, runner and native result capture together; preserve existing CI selection/recovery contracts. |
| Baseline and final measurement evidence / implementer3 | Existing session timing/calibration records plus a compact before/after measurement record | Exact run/head/attempt/profile, capacity and phase accounting; no repeated source investigation or check launches. Reports gaps to lead/architect; lead dispatches and monitors accepted checks. |
| Measurement design / architect0 | This document only | Own comparison choice and causal limits; source/check execution stays with assigned owners. |

No affected-path selector, `--tests-from`, workflow base policy or NFS profile
implementation is included in active packages, dependencies or checks.
`selection-plan.md` is future reference only. Existing vpsAdmin selection stays
unchanged; both repositories get scheduling through the same runner, not separate
implementations.

### Required maintenance guidance in both repositories

When adding a test, review its whole-parent cost: use an established band when
measured, otherwise default 10 with the uncertainty noted in normal change
records. Explicitly lower genuinely short tests when useful. When modifying
fixtures, script counts, cycle depth, setup, VM work or other runtime-relevant
behavior, review the rank against completed CI evidence and update it when its
classification changes. Preserve substantial equal-cost groups.

Record run/attempt, source, full-parent coverage, observed execution range and
classification rationale in ordinary review/session evidence, not a duration
registry. Do not force a new expensive run solely for a rank when existing
applicable evidence suffices. No automatic cost updater, service or database is
needed. Never alter CPU/RAM reservations, deadlines or assertions to achieve a
preferred rank or duration.

## Checks, compatibility and recovery

Future quick checks: typed metadata/default/invalid-value tests for ordinary and
template parents; controlled-RNG equal-group permutations and descending groups;
uniform opt-out; focused subset executes once without multiplying rank; existing
first-fit/backfill/wakeup/oversized-alone regressions; unchanged selected IDs,
script order policy and prebuild options; kernel assertion inventory and focused
selector behavior; separate removal of the two user-retired host-upgrade IDs
with guest-persistence/general-impermanence coverage preserved; applicable
Ruby/Nix/workflow lint and declared hooks. Metadata71 completes its prior-state
check before implementer1 refreshes the inventory/evidence for the retirement;
the earlier inventory must not be presented as the final selected set.

After committed implementation and independent final review, exercise the native
scheduler on fixed runner resources and one ordinary full OS suite. Keep exact
inputs/selected/completed IDs and preparation/runtime/tail measurements. Retain
full NFS and persistence; compare whole elapsed execution rather than sums of
parallel durations. One random run does not prove a guaranteed speedup.

Adopt OS in vpsAdmin only after provider availability. Its older pin also lacks
other prebuild/resource/Nix changes: review the entire pin delta and validate
packaged metadata, runner, native capture adapter and existing selection/
qualification checks plus representative native behavior. Annotation evidence
must cover both projects before claiming both benefit from long-test ordering.

New runners read old metadata as 10; additive fields can be ignored by old
runners, but new CLI options require the new provider. No production state
migration or node rollout is required. Recovery is uniform random ordering or
reverting the consumer pin. Keep original preparation roots, OOM-safe batches,
cancellation, cleanup, expected failures, retries and vpsAdmin exact-result
recovery contracts intact. Integration/deployment remain separate later actions.

## CI measurement brief

The requested result is observed **full CI duration and time saved for both
repositories**, not a theoretical sum of expensive tests. Implementer3 owns
detailed baseline/result inventory; this section sets the minimum comparison.
Lead owns dispatch and registered observation. Do not start new long CI before
intended changes are committed, quick checks pass and mandatory final review is
complete. Existing completed runs may be inspected/reused now.

Review is staged around the provider dependency: first complete/commit/quick-check
the coherent OS provider and review it with planned consumer compatibility; then
publish it. After the consumer pin exists, commit/quick-check and review vpsAdmin
including the whole pin delta before its native CI. Do not require a fictitious
joint final review before that pin exists. Lead selects the retained independent
reviewer and may queue the unchanged vpsAdmin baseline after the applicable
review stage. Publication and CI do not authorize integration.

| Repository | Before source/run and capacity | Required after scope |
| --- | --- | --- |
| OS | Exact implementation base `f2b3b9820d7b4d59a28d2b11a506b3ab098bba70`; successful unfiltered push [47858054301](https://github.com/vpsfreecz/vpsadminos/actions/runs/47858054301), attempt 1, native job `146777776817`; runner3, 100 GiB assigned, 91.3 GiB runtime pool, 72 CPUs. All 114 parents/321 scripts declared, admitted and completed with expected-failure semantics accounted for. Whole workflow 3:35:05; Run tests 3:01:31; preparation 1:00:55.878; VM runtime 1:56:08.587. NFS starts 52:45.827 into runtime and finishes last. | One full ordinary `ci` run at committed reviewed final feature head, unchanged full NFS/guest-persistence and prebuild settings. Account separately for four duplicate kernel parents/eight repeated scripts and the two user-retired host-upgrade cases. Verify remaining IDs and unique retained assertions, including all twelve guest-persistence variants/general impermanence. Prefer the same existing capacity class; record actual assignment. |
| vpsAdmin | Implementation base currently `c45b205fc75ce7705d78454f7af90209bb8b7cf3` has no CI run. Existing full [47162634658](https://github.com/vpsfreecz/vpsadmin/actions/runs/47162634658), attempt 1, job `144460066158`, is at older `89d6bd6d95bd5d3e0c5154087af186619512823d`: 125 parents/145 scripts, runner2, 96 GiB assigned, 87.3 GiB runtime pool, 63 CPUs. Twenty-eight intervening files include browser/scenario/dependency changes, so it is historical context only. | One explicit `mode=full` run at the frozen actual implementation base, then one `mode=full` at reviewed final feature head. Match native parent/script inventory and compatible fixed runner capacity. Never substitute selected `auto` or a focused parent run for full CI. |

This is **three new full runs at most for the initial plan**: two optimized
runs and the missing vpsAdmin baseline. Reuse an existing qualifying run or a
needed run already in progress instead of duplicating it. Reconfirm exact bases
from worktree records before dispatch; a moved base invalidates the table's
identity until the evidence owner reconciles it. A dispatch ref must resolve to
the intended source, and its actual run SHA/attempt is the authority.

The older vpsAdmin reference is 6:23:05 whole workflow, 35:44 native queue and
5:29:28.764 native execution for all 125 parents/145 scripts. Its pinned runner
defaults prebuild off and the workflow does not enable it. Consequently that
native interval includes in-parent evaluation/image build/setup: it is **not pure
VM execution**, and no separate prebuild duration may be inferred or subtracted.
Check the frozen current-base and optimized modes explicitly and compare the
same phase boundary. If the mode changes with provider adoption, report the
combined preparation/execution interval and disclose the change rather than
claiming a scheduling-only reduction.

Freeze the chosen baseline and comparison scope before inspecting optimized
results. Keep full-suite inputs, NFS depth, prebuild mode/batches, native limits,
stop-on-failure and expected-failure semantics explicit. Record runner name and
assigned/runtime RAM/CPU/shared-memory budgets, plus source/lock/provider heads.
Do not change runner resources to manufacture a match. If capacity differs, raw
durations remain real observations but the paired savings claim is confounded.

For each before/after pair, retain one compact row with:

- Run URL, attempt, workflow/input mode, exact source and provider/lock identity;
  selected/completed parent and script IDs and intentional coverage differences.
- Workflow elapsed time from run/attempt start to latest actual job completion,
  plus the critical job chain. Never use mutable `updated_at` as completion.
- Initial and between-job scheduling/queue delay on that chain; build/check time;
  native discovery, image preparation, VM execution and final qualification/
  artifact tail. Do not sum parallel jobs or parent runtimes as wall time.
- Long-parent launch offsets and final tail, actual capacity and available cache/
  build evidence. Missing cache evidence is unknown, not a warm-cache assumption.

Report signed deltas `before − after` in minutes and percent separately for
workflow elapsed and VM execution; also show build/prebuild/queue deltas so a
cache hit or queue change is not presented as scheduler savings. Negative values
mean slower. One matched pair establishes an observed difference, not a guaranteed
average speedup. If a run fails or is incomplete, report that outcome and do not
use early termination as a fast successful result.

OS before/after measures the combined scheduler/annotations/kernel-dedup change
and user-directed host-transition retirement. Savings cannot all be claimed as
equivalent-coverage scheduling improvement: show the two retired IDs separately
from the eight duplicated kernel scripts removed. vpsAdmin
adoption also includes the broader provider-pin delta, so its total difference
cannot be attributed solely to ordering. Existing workflows have no order/extra
argument dispatch input. Do not add a benchmark workflow or automatically run an
extra A/B pair. Only if the initial evidence cannot support the requested claim,
lead and architect reassess one named gap: a same-head, same-selection
`random` versus `cost-random` comparison can isolate ordering, but excludes
dedup savings and requires a reviewed invocation path. A capacity/cache mismatch
may instead need one matched observation; do not broaden into a timing campaign.

Stop when both full optimized outcomes and the strongest affordable comparison
are recorded. If evidence still cannot isolate savings, say exactly which actual
durations were observed and why attribution remains limited. Do not rerun passing
CI merely to obtain a favorable random order or an impressive percentage; timing
is not a pass/fail budget and creates no release gate.

## Evidence

[Historical findings](findings.md), [current persistence/kernel assessment](persistence-kernel-plan.md),
[original scheduler interface inventory](scheduling-plan.md), and
[NFS costs/profile tradeoff](nfs-plan.md), [OS cost calibration](vpsadminos-costs.md),
and [vpsAdmin cost calibration](vpsadmin-costs.md).
The scheduler note's jitter/default-1
proposal is superseded by this document; its source/interface observations remain
useful.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-07-test-suite-performance/
