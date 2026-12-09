# Portal performance guardrails rollout

Both batches deployed and verified; follow-up CPU comparison completed.
Current profile352 selects8fny1rpfli492xizgw4z5gnw7ysn3r22, runtime1df0bc8a;
portal398375, native246026 preserved. See the follow-up section below for final
lineage and evidence. No integration approval for this initiative.

The following initial-batch record preserves preparation and execution history.

Initial batch source lineage:
- runtime e75878269e58c8f006da393e5cac961cdec98bc9 (base afc4183f)
- workspace9627c7bf29386f7d66ecb5f0f034bdaa56c41ce2 (base a8c04378 plus
  tracking69e31e68c; one final runtime pin)
- configuration16c687aae154dd5d4559cc99aebf988cfc580f8c (base d1f0f6eb)
- extension39470c642bace7a09d25194aea30100575c5efe2 unchanged
- codex-web d69f424f00757c503f34ec54aab0aa118ec137e4 unchanged
- native /nix/store/bw7sgyqydxn8694d5w1xxn89dj7ag7qs-codex-package-0.174.0

Initial predecessor application /nix/store/5brs7nmpqvlhckvhfrgn72c4b9wl3zxq-dev-workspace-0.2.0,
profile350, portal2662024, native246026. System and system profile both
/nix/store/vgg27nhz4276gm838jr9qfnbgs1f314q-nixos-system-aitherdev-26.05.20261204.64ac961.
Host configuration is unchanged; application-only ordinary profile switch.
Prior profile is retained for diagnosis; package selection recovery is forward-only.

Sequence: final review; CI application checks and session creation smoke; composed
workspace package build with owned GC root; fresh typed machine claim and verify;
ordinary switch from current selected package with exact session+claim environment;
health/root/session HTTP, native/naming model-list probes and native PID continuity;
multiple CPU windows plus20s perf. Keep machine claim held until deployed lineage
is integrated. No lifecycle action is authorized by delivery.

Baseline cpu-before-180s.json:144.28% (five-second range62.19–218.95%).
perf-before.txt:2293 samples; maintenance admission7.20%, strict decode6.93%,
GC15.83%, instruction reconciliation13.52%, receipt verification11.82%.
Input/workload not fixed; do not infer precise total saving from one before/after.

Pre-deployment read-only size check: current terminal schema2 operation is
189846 bytes, below1MiB retention bound. It has0 captured participants; other
retained fields account for its size. No live operation contents copied to
fixtures or output. The synthetic100-participant benchmark is cost evidence,
not an assertion that it reproduces the live record's exact topology.

Preflight probes: native11 models, naming1 model; portal health ok. Profile and
system paths above unchanged, native PID246026. Probe binary compiled from
copied read-only ListModels helper in the candidate's Nix shell (exit0).
Independent final review passed all lanes with no findings (review.md).
Fresh utility /root/guardrail_build_ci owns composed build and observation of
existing CI48135686240 attempt1; build-and-ci.log/ci-final.json are raw evidence.
The candidate root release condition is successful profile selection and verified
profile-root protection. Perf root release condition is completed after-profile
with compact report retained. No raw live record copied into session artifacts.

Build/CI passed. Candidate gx5aii4q0iwhadhgwkb4n9vyxz763d8v, deriver
gykmhadrvcvvhlxivznq6jfns69kj6cb, rooted at gcroots/candidate. Exact CI runtime
head e7587826 passed both active jobs in run48135686240 attempt1; extended jobs
skipped. Compose build used workspace9627c7bf. Claim request
c88f4e01-7aff-4a87-baae-d6c01a60d461 prepared. Workspace-host coordination acquire
is unsupported by selected CLI (exit2, no effect); installed guide's dev-session
coordination acquire is the correct path and its original request is in flight.

Switch command7403 waited on transition.lock. Read-only inspection identified
active auto-archive scan PID3804441 holding shared lock for>10min, traversing
session-observe/worktree-list reads. Existing pending reconcile3862930 also
waited for exclusive transition. Under standing administrative recovery,
stopped only workspace-auto-archive@vpsfree-cz.timer and scan service (stop exit0).
Timer was active+enabled. Restore after original switch completes; no lifecycle
journal or record changed, no session/native conversation stopped. Original
switch continues under original machine claim; no retry or alternate activation.

Original switch7403 exited0. Selected package gx5aii4q..., profile351, portal
PID3956430; native PID246026 preserved. Health/root/session HTTP200; native11
and naming1 model probes pass. Naming socket now naming-4246694229/app.sock.
Reset only stopped scan's systemd failed diagnostic; auto-archive timer active
and enabled again. No lifecycle state changed. Profile351 root protection
verified; extra candidate GC root now redundant and removed. Machine claim
remains held pending integration, no unresolved activation effects.
Two180-second process CPU windows follow; native sampling identity retained.

Post-deploy perf20s/99Hz captured3292 samples. Inclusive share:
maintenance admission3.65% (before7.20%), operation decoder3.04% (strict
before6.93%); remaining strict decode0.24%. GC12.76% (before15.83%),
instruction reconciliation17.04%, receipt verification12.88%. Workload is
variable; relative profile shares alone do not prove total process savings.
Raw symbol report perf-after.txt retained; owned perf recordings removed after
report export and tool completion, perf GC root released. CPU command64598
continues its two180s windows; read-only sampling, no native prompt mutations.

First post-deployment180s window:157.45% process CPU, five-second range
55.59–270.75%. Baseline144.28%; no reliable whole-service improvement established.
Targeted profile and fixture show reduced parsing work; workload variation and
other recurring reconciliation dominate total process figures. Second180s window
is still running in original session64598. System/profile unchanged from baseline.

Second post-deployment180s window: 136.51% CPU, range
57.99–208.56%. Both windows completed exit0 in command64598.
No reliable total CPU reduction: baseline144.28%, after157.45% and136.51%.
The measured maintenance path improved; further whole-service optimization
would need to address recurring instruction reconciliation and receipt checks.
Final health/native/naming probes still pass, native PID246026 unchanged, timer
active. All activation/sampling effects settled. Claim remains held pending
integration. Extra candidate/perf roots and large raw perf captures removed;
small build/check/measurement evidence retained for merge. Compiled read-only
probe removed after last use. No session archived, deleted or stopped.

## Follow-up batch

Prepared runtime1df0bc8a606e937517b852239bccbea6636c88be;
workspace37de0ecbeecab9a9b44392e0e9a66ceb6eb80390 on tracking base21e31fb35;
configurationf951cf2f749fbac69988ce5595a99f707a2fce8a. Each consumer has one
consolidated pin stream; prior deployed SHAs retained above. New runtime descends
from e7587826; no migrations or compatibility changes. System, extension, native
and codex-web unchanged. Claim remains c88f4e01-7aff-4a87-baae-d6c01a60d461;
fresh verify-machine checks final committed configuration mapping. Full-series
independent review and quick checks precede composed build/CI acceptance/switch.

Owned root gcroots/round2-candidate will protect the composed candidate on
local aitherdev until selected profile protection is verified. Existing perf
root gcroots/perf-round2 protects exact perf tool until after-profile exported.
Before captures /tmp/portal-guardrails-round2-{before,long}.perf remain owned
and complete, can be removed after final comparison; compact reports retained.
Native probe binary is disposable after final readiness/continuity checks.

Follow-up build and exact CI48150059915 attempt1 passed; essential application
contracts and session creation smoke successful, optional extended jobs skipped.
Parent-owned52515 exited0 and probe compiled. Candidate
/nix/store/8fny1rpfli492xizgw4z5gnw7ysn3r22-dev-workspace-0.2.0,
deriver/nix/store/82r5lh1vm42w5v9yrq4fkrgmh8xkbqbs-dev-workspace-0.2.0.drv,
root gcroots/round2-candidate verified. Native246026 unchanged, portal3956430
healthy before switch. System/profile unchanged from earlier recorded paths.
Fresh180s baseline160.17%, range74.19–244.36%; live activity remains variable.
Ordinary switch launched once under existing exact session and held claim.

Original switch34381 exited0. Profile352 now8fny1rpf..., portal398375; native
PID246026 preserved. Health/root/session HTTP200; native11 and naming1 model
probes pass at new naming-2269401603/app.sock. Auto-archive timer active+enabled,
scan finished ordinarily; no administrative stop needed. Final transition-lock
wait resolved normally. Profile352 root protection verified. Two180s CPU windows
and50s49Hz perf follow with settled new PID. System paths unchanged.

After50s49Hz profile3236 samples: reconciliation15.73%, retained observation15.45%,
receipt verification12.14%, GC13.41%. Earlier50s profile2717 samples:10.82%,10.64%,
7.69%,15.35% respectively. Busy lead now logs early refusal, but other retained
sessions still require full observations; startup/backlog and live workload differ.
These profiles do not establish total process improvement. Compact before/after
reports retained, completed owned raw captures removed. Profile352 roots selected
package, so extra candidate root released; completed perf root also released.


Follow-up CPU command66188 completed both180s windows, exit0:147.67%
(range76.59–211.56%) and134.91% (64.59–229.56%), versus baseline160.17%
(74.19–244.36%). Promising live averages, not a controlled causal comparison;
frequent >100% use and other full retained observations persist. Final native11,
naming1, health and native PID246026 continuity verified; timer active. All
activation/capture/check commands exited. Compiled native probe removed after
final use. Claim remains held pending explicit integration of final three heads.

## Third pass: deployed roster decode reuse

Reviewed exact runtime eb8c9cdd, workspace7deea487, configurationd9955b74.
All4 lanes no findings, full teamruntime race and required CI48164695584 attempt1
passed; composed build produced vyh1ppgnm0p372ji5r88mskdmyyd2smd from
110fm72ylv6zzh3ri1zh5h0nrs7nm94n.drv. Claim verify-machine returned current
configurationd9955b74. Original switch50388 exited0 with no recovery intervention.
Profile353 selects vyh1ppgn; portal1154174, native246026 preserved. Health/root/
session HTTP200, native11/naming1 model probes passed. Naming socket now
naming-17227573/app.sock; initial probe used retired old naming path and was
corrected after locating current socket. Initial /health404 was corrected to
repository-owned /healthz200. Timer active; systemvgg27nh unchanged. Forward-only
recovery and machine hold continue. Composed build root can retire after sample;
profile353 now protects selected output. Raw no-inherit before profile retained
for direct comparison; after measurements underway. No merge approval.

Pre-experiment latency probe (ten requests/route): health median1.217ms/max3.789ms,
index147.49ms/max202.313ms, own threadless session493.857ms/max1509.579ms.
All HTTP200. Probe overlaps the second after CPU window; treat that window as
including this small additional read workload. It covers HTTP responsiveness,
not model completion or all active-native operations. round3-latency-default.json.

Third-pass after CPU windows:166.66% and141.96%,180.03s each, PID1154174.
Before179.70%; uncontrolled workload and warmup variation prevent causal claim.
No-inherit50s profile: roster load5.88%→4.59%, GC16.26%→14.45%, instruction
reconciliation8.95%→11.65%, submission proof8.74%→10.89%; these are inclusive
sample shares, not total CPU savings. No sustained<100% result yet. Watcher
round3_measure command3664 exited0, all effects joined. Its reported shared
checkout HEAD15dbf66a is not runtime identity; actual measured packagevyh1ppgn
selects runtimeeb8c9cdd, as verified before/after. Timings are two180s windows
plus50s trace; watcher wall-time summary was inaccurate.

Fresh verify-machine at configurationd9955b74 preceded runtime parallelism
experiment. Owned runtime drop-in90-portal-cpu-experiment.conf sets only
GOMAXPROCS=8 for workspace-portal@vpsfree-cz.service. Original absent; preexisting
store override for Pi dirs preserved. Restart command28286 in progress. Package,
profiles, native daemon and polling/admission contracts unchanged. Recovery in
parallelism-recovery.txt; delete exact owned file and reload/restart portal.

Parallel8 trial completed: command55685 exit0,180s CPU143.78% then123.84%; GC
sample share12.27%. Native unchanged. Latencies median health1.128ms, index140.016ms,
session484.918ms; session max1.665s. All200, no clear latency regression. CPU
ranges overlap earlier default windows, so no permanent tuning accepted yet.
Removed exact experiment drop-in, removed now-empty owned directory, daemon-reload
and restart75815 exited0. Portal1308446 has no GOMAXPROCS env; native246026
preserved, health200; naming3830432288. Final default comparison underway. These
restarts affect startup reconciliation, so comparison remains uncontrolled.

Owned raw perf captures removed after exporting compact before/after/caller reports:
/tmp/portal-guardrails-round3-before.perf, round3-baseline-noinherit.perf,
round3-after.perf and parallel8.perf. Removed exact owned gcroots/perf-round3 and
round3-candidate. Profile353 independently roots selectedvyh1ppgn. No command was
using the raw captures when removed. Compact logs/JSON/reports remain ignored;
Markdown records preserve results. No other roots or shared temp data touched.

## Fourth pass: default execution parallelism

Reviewed runtime bd258888f91aeea853192e58c5c389e5ab8edc40, workspace
ef6f71d56054fd3497a70ec38c1385846cf0a4f9, configuration
f49fd976a863c3d3795b0ece0a8b3e31339512f4. Runtime base afc4183f, workspace
base15dbf66a, configbased1f0f6eb. Exact CI48173252644 attempt1 passed,
all four review lanes no findings. Consumer pin streams consolidated; previous
evidence remains above. Runtime extension/codex-web/native and system unchanged.

verify-machine returned held exact mapping at configurationf49fd976. Ordinary
switch91636 exited0, selecting profile354:
/nix/store/scfd9wza1293x539cqqch2csz290hq7b-dev-workspace-0.2.0
Deriver /nix/store/a3v407g96v9m5h3dkvgghpklyc97rb1m-dev-workspace-0.2.0.drv.
Portal1571911 replaced1308446; native246026 preserved. Health/root/session200;
native11/naming1 models, naming-817996324/app.sock; auto-archive timer active
and enabled. GOMAXPROCS environment absent, packaged cap applies. Original
switch finished with no recovery intervention. Profile353 remains predecessor
evidence; recovery forward-only. Machine claim remains held pending complete
integration plus settled effects. Two180s samples and50s profile in89272.

Packaged-cap CPU windows (180s each): 138.03% average / 214.36% five-second peak, 122.01% average / 193.96% five-second peak.
Restored-default control161.26%; workload uncontrolled, so no exact causal
savings claim. Sustained below100% remains unproven.

## Two-worker follow-up experiment

Fresh verify-machine passed at configf49fd976. Temporary owned drop-in set
GOMAXPROCS2; portal restart93210 exited0, PID1636591, native246026 preserved.
Health/root/session200 and native11/naming1 passed. Parent-owned measurement
88116 exited0:180s windows120.39%/109.03%, peaks161.57%/165.17%. The target
was still not reached. Health median0.971ms, index201.53ms (cap8:158.26ms),
session512.93ms (cap8:505.25ms). Index max397.86ms versus215.07ms. RSS at
a late sample314.5MB versus cap8 sample272.4MB; no causal memory claim.
Fresh50s/49Hz no-inherit profile: JSON29.64%, instructions12.93%, receipt12.03%,
settled retry10.96%, GC8.40%; workload varies, shares not additive savings.

Do not adopt cap2 from this trial: it reduces observed CPU but worsens index
latency and does not establish sustained below100%. Keep conservative reviewed
cap8; targeted recurring observation remains the next work area. Exact owned
drop-in removed, daemon-reload done, restoration command61297 running.
Evidence: parallel2-cpu-after-{1,2}.json, parallel2-latency-after.json,
parallel2-after-inclusive.txt, parallel2-measure.log, parallelism2-recovery.txt.

Restoration61297 exited0; final portal1692266, native246026. No override file
or GOMAXPROCS environment remains. Final67195 health/root/session200 and
native11/naming1 probes pass, timer active+enabled. Selected profile unchanged.
Both owned raw captures and perf/candidate roots removed after compact reports
and profile root proof; compiled probe removed. No uncertain effects remain.

## Fifth pass: current-lead-only instruction reconciliation

Reviewed runtime6013dc34, workspace89cb88255, configurationfeba7994; all published.
Candidatexc7125sa9bspvylyhwk614gk6wf7srjh built with original JSON implementation.
Independent four-lane review no findings, exact CI48277402248 attempt1 success.
Baseline180s147.77%, peak221.16%; health/index/session median1.03/115.70/495.54ms.
Held claim freshly verified. Predecessor profile354/scfd9wza and native246026
are recovery evidence. Ordinary application-only profile switch next; no system
change or native restart intended. Retain machine until verified integrated lineage.


Fifth-pass switch59164 completed exit0, selected profile355/xc7125sa, portal2784712,
native246026 preserved. Health/root/session200, native11/naming1; timer active.
Native/system packages unchanged; no GOMAXPROCS override or JSON experiment.
First180s116.44%, peak185.96%; second180s103.17%, peak159.97%. Session median
485.29ms/max1.464s; index157.02ms vs pre115.70ms. Live workload uncontrolled,
so no exact causal claim. Raw traces retired after compact export; no pending
commands. New baseline before sixth pass116.60%/peak181.37%, latencyhealth0.94ms,
index150.10ms, session469.23ms. Goal still open.

## Sixth pass: passive retry metadata

Published runtimea4d387814017f57dbb70fbc9742194566604ca56,
workspacecb46fefe37b7eeba43ff07627a948030bb5ca5af,
configuratione8bc9905df361fd3216ce433b62f85a710a97970.
Both consumer streams consolidated to one commit with full runtime lineage;
previous intermediate pins remain recorded above, not retained as redundant
branch commits. Native/extension/codex-web/system unchanged. Composition passes.
Independent final review in progress; exact CI48283754336 attempt1 auto-triggered
by publication. Application build and switch wait for review. Profile355 and
native246026 remain selected recovery references; compatible forward recovery.

Sixth-pass exact CI and composed build passed; independent review-round6.md has
no findings. Original switch32299 exited0 and selected profile356/vp3ld801;
portal3068438 replaced2784712, native246026 preserved. Probes17162 passed all
health/native/naming checks; timer active+enabled, no parallelism override.
Systemvgg27nh unchanged. Source/build binding is round6-build-source.json, source
zwn5gyhslqyqv6v36npjw2554xq9pim9. Duplicate candidate root retired after selected
profile356 proof; profile355 remains predecessor evidence. Exact machine mapping
verified at configuratione8bc9905 before deployment.

First180s114.70% (peak173.77%); next180s96.15% (peak146.97%). Fresh profile and
latency exported, original command41335 exit0. Further300s confirmation underway;
sustained target not yet declared. Live workload remains uncontrolled. Execution
checks and response cadence are unchanged; no exact causal savings claim.


Final300s confirmation completed exit0 at unchanged PID3068438:96.27% average,
184.77% five-second peak. Combined with preceding180s96.15%, the settled average
target is reached across480.09s. Initial114.70% window remains part of the evidence.
Bursts at/above100% occurred in15/36 and23/60 settled samples. This is no hard CPU
ceiling and no promise for all workloads. Final latency: health1.08ms median,
index167.89ms/max222.48ms, session485.04ms/max1.391s; pre0.94/150.10/469.23ms,
maxima243.17ms/1.428s. Uncontrolled samples limit causal conclusions.

No new source after review. All six-pass deployment effects settled; machine claim
remains held solely for unmerged complete deployed lineage. No merge, archive,
delete or session stop was requested. Optional unused recovery-hold computation
is recorded for future work without expanding the completed implementation.


Final continuity probes (command 30187, exit 0) passed after the 300-second
confirmation: health/root/initiative HTTP 200, native 11/naming 1 models,
auto-archive timer active and enabled, unchanged portal/native PIDs and selected
package/system, and no GOMAXPROCS override. The two below-100% windows were
separated by profiling and latency measurement; 480.09 seconds is their combined
measured duration, not one uninterrupted observation.

Cleanup completed after captures/export and final probes: removed the owned
round6 raw perf capture, perf-round5 GC root, generated round5-schema directory
and compiled probe-native. The duplicate round6 candidate root was already
removed after profile 356 protection was proved. Profiles 356/355 retain the
selected/predecessor packages. Small ignored reports and the parked JSON patch
remain for review. No command session or uncertain effect remains; the held
machine claim is unchanged pending integration of the complete deployed lineage.
