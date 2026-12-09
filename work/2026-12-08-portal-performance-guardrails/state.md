---
lifecycle: active
---

# Portal performance and regression guardrails

Phase: deployed and verified; ready, awaiting merge approval.
The measured sustained CPU target was reached in two separate settled windows:
96.15% over 180 seconds and 96.27% over 300 seconds. A profiling/latency interval
separated them; these were not eight uninterrupted minutes. The first
post-deployment 180-second window averaged 114.70%. Five-second peaks in the
settled windows reached 146.97% and 184.77%, with 15/36 and 23/60 samples at or
above 100%. This meets the measured average target, not a hard CPU ceiling.
Live workload is uncontrolled; no exact causal savings claim is made.

- [x] Six optimization passes and contributor performance regression guidance
- [x] Metadata-only idle/receipt prefilters with fresh full action admission
- [x] Deterministic store/worker allocation gates and failing negative controls
- [x] Independent four-lane final review, exact CI and composed package build
- [x] Profile 356 deployment, health/native/naming continuity and CPU confirmation
- [x] Final probes and cleanup of owned temporary captures, roots and probe binary
- [ ] Explicit merge approval for runtime/workspace/configuration and integration
- [ ] Release machine after complete deployed lineage is integrated and settled

Current clean published heads:

- dev-workspace: `a4d387814017f57dbb70fbc9742194566604ca56`
- workspace: `cb46fefe37b7eeba43ff07627a948030bb5ca5af`
- vpsfree-cz-configuration: `e8bc9905df361fd3216ce433b62f85a710a97970`

Each consumer contains one consolidated final runtime pin; complete history and
absence of migrations were independently reviewed. All final comparisons were
captured; fresh remote feature/default reads matched recorded heads/bases. No
feature branch has been merged. Shared-master tracking changes remain separate.
Live profile 356 selects
`/nix/store/vp3ld801mzhjajn3rqjspcckpk730p2z-dev-workspace-0.2.0`;
portal PID 3068438 and native PID 246026 were confirmed by final probes.
The package retains the original JSON implementation and parallelism cap of 8,
with no service override. Predecessor profile 355 remains recovery evidence;
system and native packages are unchanged.

Latest baseline averaged 116.60%, with a five-second peak of 181.37%. Final
session latency median was 485.04 ms versus 469.23 ms before; index median was
167.89 ms versus 150.10 ms. Maxima were 1.391 s/222 ms versus 1.428 s/243 ms.
Small uncontrolled samples do not establish a latency change. No polling cadence
or CPU quota changed. Exact CI run 48283754336, attempt 1, passed the essential
application contracts and creation smoke; optional extended jobs were skipped.

Evidence: [review](review-round6.md), [complete review packet](review-packet.md),
[design](design.md), [rollout](rollout.md). Small CPU/latency/CI/source logs remain
ignored. Contributor guidance is runtime `docs/how-to/portal-performance.md`,
routed from AGENTS/README. Product docs contain no private rollout records.

Machine claim `c88f4e01-7aff-4a87-baae-d6c01a60d461` stays held until all deployed
feature lineage is merged and effects have settled. Effects are settled. The next
required action is explicit integration direction for all three repositories to
master, followed by fresh pre-merge checks. There is no archive/delete/stop
authorization. Preserve unrelated work. No source, review, check or deployment
work remains for this batch.

Optional further optimization: the recovery sweep computes an unused
`ExecutionHeld` result; evidence and possible scope are recorded below.
No further implementation is selected.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-08-portal-performance-guardrails/

## Implementation and verification

- Runtime f7d8ff46 reuses one1MiB exact-byte wire certificate only for maintenance
  operations; fresh file/typed/identity/semantic validation remains. e7587826 adds
  contributor cost/scaling guidance. Each consumer has one final pin commit.
- Full maintenance/userstate suites pass; race suites pass. Warm allocation gate
  at1/100 participants is61/1677 versus cold401/14280. Negative control restoring
  cold Store.Load fails both budgets (415/14513), then original source restored.
- Diagnostic three-run benchmark: cold16.81–17.64ms,1.420MB,14279 allocations;
  warm fresh-file4.53–4.62ms,0.412MB,1676 allocations. This is not a total CPU claim.
  Logs: quick-maintenance.log, negative-gate.log, race-benchmark.log (ignored).
- Independent /root/guardrail_review, gpt-6.1-sol/xhigh, all four lanes, high risk
  due execution fence: no findings. Complete history, no migrations, one pin per
  stream and documentation placement independently confirmed; focused suites
  independently rerun. No code change afterward.
- Composition contract passes; configuration Nixfmt/hooks pass. Generated
  changelog width warnings preserved under repository policy. Runtime/workspace
  have no declared hook framework.
- Exact CI48135686240 attempt1, e7587826: essential application contracts and
  session creation smoke pass; optional extended jobs skipped. Full application
  source checks supplied by CI, no duplicate local suite. ci-final.json retained.
- Composed build9627c7bf and CI observation succeeded in ~94s; build-and-ci.log.
  Native PATH-alias warning is nonfatal; no check failure/retry.

## Live evidence and recovery

Before180s:144.28% CPU (62.19–218.95%). First after180s:157.45%
(55.59–270.75%). Second window: 136.51% (57.99–208.56%). Original command64598 exited0.
20s profiles: maintenance admission7.20% to3.65%; strict maintenance decoder
6.93% to0.24%, cached decoder3.04%; GC15.83% to12.76%. Instruction reconciliation
and receipt verification remain substantial. Workload varies; no reliable total
process CPU reduction established. The current189846-byte terminal operation
fits retention budget; no live contents copied to fixtures or artifacts.

Original switch7403 exited0. It waited on auto-archive scan3804441's shared
transition lock for>10min of session-observe/worktree-list reads. Under standing
administrative recovery, stopped only scan+timer, let original switch finish,
reset the scan's systemd failed diagnostic and restored timer active+enabled.
No lifecycle state/journal removed or native conversation stopped. Recovery is
forward-only through ordinary compatible profile selection. Exact evidence and
source/system/package lineage are in rollout.md.

## Ownership, tools and retention

This conversation created the threadless initiative using --as-is --no-attach
--no-codex. No inherited binding or retained roster; team list refuses absent
lead thread. Main agent owns investigation/design/implementation. Initial
tracking commit69e31e68c; remaining records consolidated under normal cadence.
No merge, archive/delete/stop authorization for this batch.

Fresh native verification utilities /root/guardrail_checks and
/root/guardrail_build_ci used installed gpt-6-luna/low/full_access utility
`dw_318b9dc041ba4a34341a3afb985331828740176eb559fd46`. Catalog file SHA256
21d167b143a8deb5d47120ccecfdd1b8d5010e28bcbc469a20af615d9251635f,
policy digest4ae58b06cf34c345d952f2ce0288a78d739c5ee06584292062220a217e7f7922.
Runtime monitor tool unavailable; no managed registration attempted. Both
utilities finished all owned cells/sessions. Live sampling was parent-owned64598 and exited0.

Configuration worktree post-checkout hook initially failed outside Nix for missing
Ruby gems; checkout was preserved, hooks installed/signed in Nix and registration
completed separately. No hook bypass. workspace-host coordination acquire is
unsupported (exit2/no effect); used installed guide's dev-session coordination
acquire with original request. Nix emitted an ignored eval-cache-busy diagnostic
while building the read-only native probe; original command succeeded.

Owned candidate GC root removed after profile351 root proof. Owned perf root and
/tmp/portal-guardrails-{before,after}.perf removed after captures completed and
compact symbol reports were exported. Raw small logs/CPU JSONs remain as merge/review evidence; compiled read-only
probe removed after final health/native/naming checks passed. No owned command
sessions or code cells remain running. Selected profile protects deployed package; predecessor profile
remains for recovery evidence. Preserve unrelated shared-checkout changes.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-08-portal-performance-guardrails/

## Follow-up request

User said "nice. continue with optimizations." Continue this conversation's
existing active initiative and held machine claim; no new merge approval.
Live portal remains3956430. Roster absent as before. Fresh20s trace in command87282,
perf root gcroots/perf-round2 on aitherdev was retained through comparison, then removed.
Reconciliation logs still show changing route/monitor activity and deadline
refusals on retained teams; investigate expensive observations before choosing
an implementation. Prior reviewed/deployed changes remain intact.

Follow-up implementation: runtime1df0bc8a606e937517b852239bccbea6636c88be adds
11 production lines for a current-lead latest-turn early refusal before retained
observation. 50s/49Hz profile: reconciliation10.82%, retained observation10.64%,
receipt verification7.69%. Current child is resolved afresh; idle attempts retain
all original observation/admission checks. Retry cadence and formats unchanged.
Focused current-lead/legacy-reconciliation tests pass. Negative control removing
the early refusal fails busy/unavailable/required-preflight cases, then source
restored byte-for-byte before commit. Initial no-capability fixture failed because
the existing team client already requires this method; removed unnecessary
optional interface, used the existing service client and reconciled the design.
Fresh round2_checks utility owns focused race check and180s baseline sampling;
exact brief round2-checks-brief.txt and logs kept. Runtime published; downstream
pins being consolidated before full-series final review. Shared master has only
tracking changes since prior base; workspace pin rebased cleanly onto21e31fb35.

Round2 checks utility completed exit0: focused race execution6.042s, full shell
~91.4s; baseline180.03s CPU160.17%, five-second range74.19–244.36%.
Sessions5887/66764 exited0; no owned effects remain. Final heads runtime1df0bc8a,
workspace37de0ecbe, configf951cf2f published. Composition passes and machine
verify mapping matches exact configf951cf2f. Independent follow-up review active.

Follow-up independent review passed all four lanes with no findings; retained
reviewer settings/identity independently verified in review-round2.md. Whole
series/pin consolidation/no migrations/documentation placement approved.
Composed build plus exact CI observation now assigned to fresh round2_build_verify
utility, selected unchanged gpt-6-luna/low/full_access catalog. No monitor runtime
available/registration submitted. Parent retains deployment authority.
Fresh build watcher launch did not occur; native delegation invocation was
unavailable in this continuation. Correcting preceding intended assignment:
parent monitors the single build/CI operation directly under monitor fallback.
No runtime registration or duplicate build/watch launch exists.


## Final follow-up result

Ready, awaiting merge approval. Implementation, deterministic/negative-control
checks, race checks, independent all-lane review, exact CI, composed build and
authorized deployment all completed. No blockers or unresolved deployment effects.
Current heads and profile are at the top; source worktrees are clean and fresh
remote feature/default reads match recorded heads/bases. No default branch merge.

Two180s post-deployment samples:147.67% CPU (76.59–211.56%) and134.91%
(64.59–229.56%), versus160.17% before (74.19–244.36%). The readings are encouraging,
but live workload/backlog was not controlled; do not claim a causal percentage
saving. Some recurring retained observations and receipt scans remain substantial,
and frequent >100% usage persists. Detailed profiles and limits are in rollout.md.
Busy-lead work-count regression is deterministic and fails without this change.

Original switch34381, build/CI52515, perf88971, CPU66188 and all check/remote-read
sessions exited0. No own command session remains. Final native11/naming1 probes,
health and native PID246026 continuity pass; auto-archive timer remains active.
Owned perf captures, perf/candidate GC roots and compiled probe removed after
report export/profile352 root proof/final probes. Prior profile351 retained by
ordinary policy. Small raw logs/JSON evidence remain for review/merge. The initial
forceful cleanup form was rejected before execution; explicit non-force removal
of the same verified owned files succeeded. No unrelated data changed.

Machine claim stays held until the complete deployed runtime/workspace/config
lineage is integrated and settled. No archive/delete/stop requested. Tracking
remains current in the shared working tree; prior daily checkpoint21e31fb35 already
exists, so this continuation does not add another tracking-only commit.


## Third optimization pass

User: "it's definitely getting better. proceed with further optimization."
Continue the same initiative/claim; prior deployment and source intact, no merge
approval. Current identity remains this conversation's threadless initiative;
current/team roster unavailable as previously, no conflicting environment values.
Lead investigates/designs/implements. Reuse unchanged procedures/skills read in
this context; reread project map and runtime AGENTS/performance guide. Perf tool
recovered and rooted at gcroots/perf-round3 on aitherdev until comparison ends.
50s49Hz capture49239 targets exact current portal398375. No source edits yet.

Third-pass implementation: bounded exact-byte decoded roster cache,8 entries,
1MiB wire and128 total members per retained object; all calls still read current
file and validate caller identity, detached nested results. All focused roster
checks pass: small/64-member warm allocations19/225 vs cold105/873. Negative
control bypassing cache fails117/896 vs budgets78.75/654.75; original restored.
Read-only inventory of207 retained roster files totals2,981,585 bytes, max29,632;
no live content copied to artifacts/fixtures. Cache primarily shares nearby
repeated reads, never assumes all retained sessions fit. Full race/benchmark and
fresh180s baseline delegated to round3_checks, installed unchanged policy digest
and native utility in round3-checks-brief.txt. No source edits by watcher.

Fresh watcher handoff unavailable for parallel8 observation; visible parent fallback
under monitor skill. Parent command55685 owns parallel8-measure.sh (two180s windows,
50s no-inherit trace,30 read-only latency requests). No retry, code mutation or
second observation owner. Portal1227658, selectedvyh1ppgn, native246026; only
GOMAXPROCS=8 env. Naming now2722619193; health/native/naming probes pass. Await
fixed batch before accepting or reverting experiment.

Fourth-pass runtime bd258888f91aeea853192e58c5c389e5ab8edc40 published.
Startup cap8 preserves smaller values and explicit GOMAXPROCS. Focused serve
checks passed (0.183s); removing the startup call fails TestServeParallelism
large-default case32 versus8, restored byte-for-byte before commit. Logs:
round4-quick.log and round4-negative.log. Workspace clean rebase over tracking-only
master15dbf66a preserved patch equivalence. Threadless roster refusal unchanged.

Fourth-pass independent review: no findings across all four lanes; report
review-round4.md verifies settings, whole series, consolidated pins, no migrations
and documentation placement. Runtimebd258888/workspaceef6f71d56/configf49fd976
are clean and published. Composition contract and verify-machine passed.
Build root gcroots/round4-candidate will protect the aitherdev package through
activation and continuity verification, then release after selected profile proof.

Fourth-pass build/CI delegated to fresh round4_build utility using selected
vyh1ppgn package catalog21d167b1, gpt-6-luna/low/full_access and native utility
dw_318b9dc041ba4a34341a3afb985331828740176eb559fd46. Native fallback, no
monitor_operation available/registered. Parent remains active for result.

Restored perf output zgjyk39qs775prf7isxwpv5q9l47x8fk-perf-linux-7.3.7 from
cache and rooted at gcroots/perf-round4 on aitherdev for the coming no-inherit
capture. Release after completed capture/report export. Raw capture will be
/tmp/portal-guardrails-round4-after.perf; remove after compact export.

Fourth-pass CI48173252644 attempt1/workflow354263807 passed at bd258888:
essential application contracts + creation smoke success, optional extended
jobs skipped (exact round4-ci-final.json). Build watcher command exited0 and
all effects joined. Candidate scfd9wza1293x539cqqch2csz290hq7b, deriver
a3v407g96v9m5h3dkvgghpklyc97rb1m, rooted. Ordinary switch command91636 owns
activation; native PID246026 before switch. No system deployment.

Switch91636 exited0 without intervention. Selected profile354/scfd9wza, portal
1571911, native246026 preserved. Health/root/session HTTP200; native11/naming1
models at naming-817996324/app.sock. Auto-archive timer active+enabled. No
GOMAXPROCS environment override; packaged cap active. Candidate profile root
verified. Fresh watcher handoff unavailable for measurement; visible parent
fallback command89272 owns round4-measure.sh, no managed operation submitted.

Fourth-pass measurement89272 exited0. Average138.03%/122.01%, peaks214.36%/
193.96%. Health1.207ms, index158.26ms, session505.25ms medians; session max
1.446s versus baseline1.502s. No clear latency regression. Fresh profile
JSON21.68%, settled retry21.40%, GC12.82%, instructions9.17%, receipt8.29%,
retry Store.Load6.66%, readCreationJSON5.17%, roster4.29% (inclusive shares).
Next bounded trialGOMAXPROCS2; design recorded before mutation.

Two-worker trial restart93210 exited0, PID1636591, native246026 preserved.
Health/root/session200 and native11/naming1 probes pass, naming-1380730596.
GOMAXPROCS=2 verified. Recovery instructions parallelism2-recovery.txt, original
package cap8 retained. Round4 raw capture and candidate root removed after
report/profile-root proof; perf root retained for this trial.

Two-worker first180s sample120.39%, peak161.57%; second window pending.

2026-12-09 resume: no environment identity/current slug, same conversation-created
threadless initiative; roster refusal unchanged. Selected profile354 and native
unchanged. Fresh60s CPU160.04%, peak334.74%; session44920 exited0.

Fifth-pass benchmark watcher completed once exit0 (session23380). The script
ran from runtimebd258888 and used a synthetic ignored source under tracking;
watcher reported shared master15dbf66a as HEAD, which is not the runtime source
identity. Log round5-json-bench.log: Go1.26.6, default63.9–66.2ms/1325allocs,
jsonv2-compatible31.5–34.4ms/712–713allocs. Live profile27.07%JSON,15.23%GC.
Design recorded before build configuration edits.

JSON candidate quick checks passed: turnretry, maintenance, teamruntime and focused
web/workspacecodex observation tests; command-package selector matched no tests.
Commands76655/88192/91483/44119 exited0. Nix flag removal fails evaluation and source
was restored. Candidate parked, undeployed, after user architectural guidance.
Current work narrows instruction reconciliation from full retained-session scans
to current-lead authority already enforced by the adapter. Design rationale above.

Fifth-pass runtime6013dc34 committed/published. Both pin streams consolidated;
complete ranges and review assumptions in review-packet.md. Focused checks pass,
negative control catches prior whole-team scan and source restored; composition
and config hooks pass. Baseline watcher88271 exited0,147.77%/peak221.16%.

Independent review-round5.md: no findings in all four lanes. Retained reviewer
01a25704-488f-7f80-a11b-ea2729f4c63a/turn01a25a46-4bb4-7833-af19-479ec8e826b6
uses saved gpt-6.1-sol/xhigh, remains independent. Real adapter startup tests
and focused web checks independently pass; complete history/pins/no-migrations/
documentation conclusions accepted. No source changes after reviewed commits.

Fifth-pass composed build/CI uses visible parent-monitor fallback; native watcher
handoff unavailable for this batch, monitor_operation absent. No managed operation
submitted. Script round5-target-build-ci.sh owns build root round5-target-candidate,
exact CI48277402248 attempt1 and read-only model-probe compilation. Retain the root
until verified deployment/profile rooting or resolved rejection.

Build/CI parent command21651 exited0; exact run48277402248 attempt1 workflow
354263807 succeeds at6013dc34. Candidatexc7125sa9bspvylyhwk614gk6wf7srjh,
deriver rgdpwlckzvwchm65g3x86ffryp0bsyih, rooted at gcroots/round5-target-candidate.
Reviewed changed-source bytes match derivation source, GOEXPERIMENT absent. Nix
derivation show uses versioned derivations map; initial evidence reader failed
KeyError without mutation, corrected reader passes. Fresh machine verify succeeded
for configurationfeba7994 and original held claim; activation may proceed.

Ordinary switch59164 exited0. Portal2784712 runsxc7125sa, native246026 preserved.
Probes63939 exited0: health/root/session200, native11/naming1 models at
naming-2493218860/app.sock, auto-archive timer active+enabled, no GOMAXPROCS
override. Existing cap8 remains. Source/build/CI all reviewed, original JSON.
Two180s CPU windows plus no-inherit50s profile and latency measurement in
round5-target-measure.sh. Parent monitoring fallback remains visible.

Selected profile355 roots deployedxc7125sa; duplicate round5-target-candidate
root removed after profile-root proof. Perf-round5 root/raw traces retained until
current measurement/export and any next diagnosis are resolved. Profile354 remains
predecessor evidence; systemvgg27nh unchanged.

Fifth-pass first180s sample116.44%, peak185.96% vs pre147.77%/221.16%.
Second window and fresh profile pending; target not yet achieved.


Sixth-pass runtime a4d387814017f57dbb70fbc9742194566604ca56 committed/published.
Metadata and receipt prefilters implemented. Final focused checks pass:
web8.448s, store4.474s. Store allocations at1 snapshot483/424 (full/metadata),
at64 snapshots3359/416; worker idle951/949 and receipt550/551 (empty/populated).
Negative controls restoring eager reads fail both worker budgets:970/3498,
569/3100. Candidate bytes restored before commit. Initial whole idle suite
including7200 passive observations passed69.073s; subsequent final focused
checks cover all changed paths; final CI repeats full coverage. Logs are
round6-final-quick.log, round6-negative.log, round6-prefilter-negative.log.
No format/protocol/schema/native or polling changes; original JSON retained.
Documentation/writing skills applied to concise performance guidance.
Fresh baseline utility round6_baseline completed all owned sessions:180.03s,
116.60% average and181.37% peak. Latency medianshealth0.94ms/index150.10ms/
session469.23ms. Selected packagexc7125sa catalog unchanged, gpt-6-luna/low,
full access. Native fallback, no monitor_operation available or submitted.

Sixth-pass consumers committed/published with one final pin each. Composition
passes, config declared hooks pass. Complete ranges/history/no-migration and
source cost/guard evidence supplied to retained reviewer in review-packet.md.
Prior profile355 still selected. Planned gcroots/round6-candidate will retain
composed build until deployment/selected-profile proof or resolved rejection.
No long local integration build started before final review.

Both owned round5 raw perf captures removed after completed capture/report export;
all original command sessions were joined. Perf-round5 GC root remains for round6
comparison. Root SSH lacks ambient fuser/python3; failed inspection attempts had
no mutation, ordinary explicit rm of the two owned files succeeded.

Independent review-round6.md has no findings in all four lanes. Reviewer
01a25704-488f-7f80-a11b-ea2729f4c63a turn01a25a67-4154-7462-a8e3-c7a9b41d8a54
verified saved gpt-6.1-sol/xhigh/full access; remains independent. Complete
history, consolidated pins, no migrations and docs preservation accepted.
Independent focused store/web checks passed4.570s/4.180s. Fresh verify-machine
confirms original claim mapping at configuratione8bc9905. Prepared build/CI batch
round6-build-ci.sh targets exact runtimea4d38781, workspacecb46fefe, CI48283754336
attempt1/workflow354263807. Fresh watcher uses selectedxc7125sa catalog unchanged,
gpt-6-luna/low/full access, same installed verification utility identity. No runtime
monitor tool available or operation submitted. Parent retains deployment authority.

Review accepted; fresh round6_build watcher now owns build/CI batch once, exact
source and logs in round6-build-ci.sh / round6-build-ci.log. Baseline watcher
completed, no overlapping verification utility. No source changes after review.

Fresh build watcher completed original batch exit0, no owned effects remain.
Exact CI48283754336 attempt1/workflow354263807 succeeds at runtimea4d38781;
application contracts8m44s and creation smoke passed, optional extended skipped.
Composedvp3ld801mzhjajn3rqjspcckpk730p2z, derivervzpl19bl6474wgk4g8dhs67686aqlm99,
sourcezwn5gyhslqyqv6v36npjw2554xq9pim9. Changed source bytes equal reviewed commit;
GOEXPERIMENT absent. Candidate root verified, composition and held mapping pass.
Original workspace-host switch now owns activation, log round6-switch.log.

Original switch32299 exited0, selectedvp3ld801; portal3068438 and native246026
preserved. Probes17162 exit0: health/root/session200, native11/naming1 at
naming-1674741986/app.sock, auto-archive active+enabled, GOMAXPROCS absent.
Systemvgg27nh unchanged. Measurement handoff unavailable in this continuation;
visible parent fallback owns round6-measure.sh once. No managed operation or
new native watcher submitted. Invalid wait-cell calls had no operation effects;
only actual command session IDs are used for work. Rooted candidate/perf remain
until current measurement and profile protection are verified.

Selected profile356 root verified; duplicate round6-candidate root removed.
Final comparisons captured for all three heads. Fresh remote reads match published
feature heads and unchanged defaults; source worktrees are clean. Workspace remote
comparison still includes the two reviewed tracking-only commits above21e31fb35.
Measurement command41335 owns two180s samples,50s no-inherit trace and latency.

Sixth-pass command41335 completed exit0:180s windows114.70%/96.15%, five-second
peaks173.77%/146.97%. Session median485.04ms/max1.391s vs pre469.23ms/max1.428s;
index167.89ms/max222.48ms vs pre150.10ms/max243.17ms. Uncontrolled samples do not
establish causality or a latency regression. Fresh50s profile: settled25.42%,
capture19.49%, GC14.86%, Unmarshal12.96%, recovery6.81%, recoveryHeld6.20%,
readCreationJSON6.25%, idle5.93%, evidence5.42% (inclusive, not additive).
Command45820 now samples300s at same PID3068438 to confirm whether settled CPU
stays below100%; preceding startup window exceeded it. No source changes planned
until confirmation. All build/switch/probe/first-measure effects are settled.

Next possible bounded improvement if needed: recoverRuntimeSession calls
normalizeInteractivity only to read Interactive, but the normalizer also computes
ExecutionHeld through recoveryHeld (reloads record/summary/current binding). The
fresh profile confirms cost remains substantial. A runtime-presence-only helper
could omit that unused result while the existing wrapper retains complete display/
control behavior. No design acceptance or source edit yet; evaluate full call paths
and deterministic coverage before selecting it. Browser/native streaming remains
in place; no new transport or timer change is justified by this finding.


## Sixth-pass final confirmation

Original300s command45820 exited0:96.27% average,184.77% five-second peak,
23of60 samples at/above100%. Previous180s96.15%,15of36 samples at/above100%.
Two settled windows total480.09s and meet the average target; bursts still exceed
one core frequently. First post-deployment sample114.70% is retained, not omitted.
No claim that all active workloads or instantaneous samples stay below100%.
Build/CI, switch32299, probes17162, measurement41335 and confirmation45820 all
completed. No outstanding source/review/check/deployment work or uncertain effect.


## Final probes and retention checkpoint, 2026-12-09

Final probe command 30187 exited 0 after the 300-second CPU confirmation.
`round6-final-probes.log` records HTTP 200 for health, root and initiative routes,
11 native models and 1 naming model, an active/enabled auto-archive timer,
unchanged portal/native PIDs and package/system selection, and no GOMAXPROCS
override. No command session or uncertain effect remains.

After completed captures and compact report export, removed the owned
`/tmp/portal-guardrails-round6-after.perf`, `gcroots/perf-round5`, generated
`round5-schema/` and compiled `probe-native`. The duplicate
`gcroots/round6-candidate` had already been removed after selected profile 356
root proof. Selected profile 356 protects the deployed package; profile 355
remains predecessor evidence. Small logs/JSON/reports and the parked JSON patch
remain ignored for review. No unrelated data was removed.

All three source worktrees were rechecked clean at the final heads above.
A fresh shared-workspace fetch found remote master `21e31fb35` and local master
`15dbf66a`, with two unrelated local tracking commits preserved. This consolidated
December 9 tracking checkpoint is local; it does not publish those unrelated
commits or integrate feature content. Feature branches are already published.
