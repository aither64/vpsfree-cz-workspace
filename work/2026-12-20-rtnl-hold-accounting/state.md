---
lifecycle: active
---

# RTNL hold accounting

The published vpsadminos feature branch is **ready, awaiting merge approval**
for staging. The lead verified `2026-12-20-rtnl-hold-accounting` at
`02fd5980dd9b2b1434abe74c051053a1c0114987` against staging
`539d4823c999175b97c429bc9e016999c886d3b9`.
Two complete local VM runs, independent review with the narrow fix below
and all three CI workflows passed. Keep capture on demand for 5–10 seconds.
No confirmed culprit. No further node access, deployment or intervention.
Next step after integration approval is a fresh staging and branch check.
Any production canary or watchdog automation needs a separate decision.

See [fleet data](fleet.md), [loaded benchmarks](benchmark.md), the
[overall plan](plan.md) and [operating instructions](https://github.com/vpsfreecz/vpsadminos/blob/02fd5980dd9b2b1434abe74c051053a1c0114987/docs/os/rtnl-watchdog.md#find-which-containers-hold-rtnl).

- [x] Reconstruct the failure and compare fleet workloads.
- [x] Design, implement, document and run quick checks.
- [x] Commit, capture comparison and independently review.
- [x] Exercise the isolated guest, measure overhead and report limitations.
- [x] Publish development branch.
- [x] Check CI and release local test resources.
- [ ] Integrate into staging only with approval.

## Evidence and commands

Read-only Prometheus and log reader, 2026-12-20 CET. On node25, load reached
735 and D state crossed 170 containers. Earlier authorized thread snapshot
showed hundreds waiting at rtnl_dumpit plus RCU waiters. Recovery coincided
with the second operator freeze and a competing CPU workload ending.

Replayed 2,898 ordered watchdog probes from 21:45 to 22:54, 332 above one
second. The 30-second RTNL gate would have opened at 22:13:18, after load
activation at 22:12:34. RTNL monitoring in oomd was disabled. The standalone
watchdog was active. Zero qualifying candidates in 81 relevant samples under
the shared memory, CPU and load-ranking gates. Enabling the gate alone would
not have caused intervention. A one-minute alert combining 2-minute p99 wait
above 2s and D tasks across at least 20 containers would have fired around
22:14 and also the previous day. No alert change applied.

Across 12 hypervisors in the 24h to 23:00, peaks ranged from 54 to 346
running containers, 5,641 to 35,569 processes and 19,450 to 133,851 threads.
One-minute samples of two-minute acquisition rates had node medians 9.8–117/s,
peaking at 222/s on node24. Node25 median 69.7/s, peak 102.8/s. Node23
had 344 containers and a sampled p99 near 32s. Existing exporter counts
rtnl_lock only. These rates omit other entry points and shorter bursts.

## Session and cleanup

dev-session current initially unbound. Start rejected an unrelated portal
preparation identity. Used worktree add under administrative recovery after
checking the unused slug. Tracking-only initiative without a retained roster.
Feature worktree worktrees/2026-12-20-rtnl-hold-accounting/vpsadminos,
same-named branch. Overcommit required first-checkout trust in nix develop.
No services, test assets or production changes. Keep tracking active.

Overcommit signed successfully in nix develop. Design recorded in design.md.
Central log comparison 22:09:22–23:28:14 across 12 nodes and backup showed
330 completed watchdog probes over 1s on node25, one on node19 and zero on
the others, including the busiest measured node24. Peak 11.9485s on node25.
Proceed with independent traffic and stalled-holder cases.

## Implementation and review

Lead implemented 1c4e6c4106dff390cbdfdbcef30a353f4a7036e5. The standalone
rtnl-hold flake package compiled and passed CLI checks with nix build,
root verified via nix-store --query --roots. Test runner listed rtnl-hold
and rtnl-watchdog. Python parse, diff check and hooks passed. New unmeasured
VM parent keeps default schedulingCost 10. The shared watchdog fixture build
recipe moved unchanged, no added watchdog runtime. High risk due to privileged
host tracing and attribution. All four review lanes applied, covering general review, architecture and
repetition, scope and proportionality, and risk and compatibility. Used the
installed standalone reviewer because tracking has no retained lead or roster.
See docs/os/rtnl-watchdog.md and tests/suite/rtnl-hold/README.md in vpsadminos.

Independent review /root/review (standalone gpt-6.2-sol xhigh) found a blocking
inlined-acquisition gap and important detach race on 1c4e6c410. Both confirmed.
No obsolete history, migrations or repeated update streams. Documentation
placement accepted. Corrected both per design.md. Hybrid vpsAdminOS mounts
v2 alongside v1. Added both guest modes, a real container and unrelated mutex
pressure. Re-review needed due to changed probe and coverage boundaries.

See fleet.md for 24-hour ranges, shorter peaks and log methodology.
Revised package root 5gq4h11vrlwsxijz030qjffbamba7vzz-rtnl-hold-1.
Captured range 539d4823c..64cb4dae48ef0c2e8ff39aea9dad2aa4db59db3f.
Both first-party and real-container tests registered. Quick checks passed
again. Retained reviewer assigned follow-up for all affected lanes.

Independent review passed for full 539d4823c..64cb4dae4 range. No blocking
or important findings, obsolete history, migrations or repeated update streams.
All four mutex symbols and ftrace entry points confirmed on stable build.
Test-runner build and results belong to the initiative worktree under result/.
Local tool root work/2026-12-20-rtnl-hold-accounting/gcroots/tool on aitherdev
points at /nix/store/5gq4h11vrlwsxijz030qjffbamba7vzz-rtnl-hold-1 for verification.
Release after the isolated test and diagnostic follow-up. Portal comparison
capture reported both revisions, but browser confirmation from this shell
is blocked by the local portal certificate trust chain.

First test selection 'test rtnl-hold' stopped before any guest because the
parent has two scripts (vm1.log). Corrected README to 'rtnl-hold#*' as in
docs/os/testing.md. b444894c1 differs from reviewed 64cb4dae4 by that command
alone. Hooks passed and comparison recaptured. VM run assigned to fresh
verification watcher /root/vm2, installed catalog 150d39be, full access,
gpt-6-luna low.

VM2 b444894c1 (760.57s) failed the real container case in both modes. Actual
init hierarchy assertions passed but ct exec startup took longer than the
5s capture (daemon received ct_exec at 00:06:13 and next ct_show at 00:06:24).
Ownership and all five loaded profiles passed on both. Retained bench-vm2-*.json.
VM state /tmp/os-test-runner/os-test-rtnl-hold-e2fed9bf on aitherdev retained
for retry evidence. VM disks removed by runner. Synchronized fixture now waits
for the actual container shell before enabling capture and releases it via
a marker. No change to product or benchmark. Quick parse and hooks passed.

Final combined review by /root/review passed for cd8ab028df8979a7b32f59c30b03884a63ee03ca.
Confirmed only test synchronization and its README command changed since
64cb4dae4. No product or benchmark code change. Comparison recaptured after a
transient session lock. Exact branch published and checked by SSH ls-remote.
Current tracking is threadless so dev-session monitor status refused a native
caller. No registration made. Fresh Luna/low utility /root/ci assigned
attempt 1 of CI 50693158309, Build all kernel versions 50693158324, Livepatch
qualification 50693158444 on the exact branch SHA. Base staging suite already
running. Kept only one feature branch push to avoid duplicate expensive runs.
Local full VM repeat /root/vm3 covers the actual synchronization fix and
adds a second set of paired measurements. No deployment.

VM3 passed all six checks in 715.21 seconds (cd8ab028). Both guests attributed
the real container dump (two acquisitions each), but both durations were zero.
Confirmed 5ms timestamp rounding for non-init user namespaces from Linux
65feb0c6fad58 and os/modules/config/tunables.nix. Applied the design correction
and strengthened real guest assertions. No protection or sysctl changes.
a114c556c built successfully and passed CLI, Python parse, diff and hook checks.
The new root gcroots/final on aitherdev points to
/nix/store/h5fh2gaskxxi8ncf26kxrsblwaz41vms-rtnl-hold-1 until verification.

Independent review /root/review of 539d4823c..a114c556c accepted the conservative
timing semantics and history, with one important signed-sysctl check. Fixed
by rejecting negative values before attachment. Focused two-line diff,
package build, CLI validation, diff and hooks passed. Final registered head
02fd5980dd9b2b1434abe74c051053a1c0114987 captured and published with an
explicit lease on cd8ab028d, SSH remote head verified. Final local guest
coverage /root/vm4. Protected verification root gcroots/final-fixed points at
/nix/store/ppm62hnvw9yifm56778fcafjjc83jay2-rtnl-hold-1 on aitherdev.
Retain only until guest verification and evidence extraction.

The clock correction warranted another push. New CI, kernel matrix and
livepatch attempts 1 are 50695175314, 50695175177, 50695175278. Requested
cancellation of superseded suite and kernel matrix on this branch after
verifying SHA, branch, attempt and newer runs. Previous suite had only
just started on a shared runner, and the previous kernel jobs were queued.
Livepatch uses its branch concurrency policy. No changes to other branches.

Final VM4 on 02fd5980d passed all six examples across both guests in
655.31s. The real container on each had two acquisitions and zero_count=2.
The two synthetic stalls charged 472.43 and 444.54 ms to the original owners.
Conservative totals were 467.43 and 439.54 ms while their waiters held the
mutex only 16.8 and 14.5 microseconds. All 230784 captured load requests
matched exactly. Results in bench-vm4-{1,2}.json. The unified 30/s baseline
had a p99 over 11ms and one 70/s capture reached 40ms, with reader CPU cost
varying almost tenfold. Repeat the same guest batch once for paired estimates
while waiting on CI. Do not discard outliers or claim whole-node cost.

Superseded CI runs confirmed cancelled. Attempt 1 on 02fd5980d passed the
kernel matrix and livepatch qualification. OS build passed, full CI suite in
progress. Monitor utility exited early on previous revision and no native
binding available. Following exact run attempts directly.

## Final measurements and cleanup

VM5 passed all six checks on the same head in 640.41 seconds. Exact commands
and results for the two final runs are in [benchmark.md](benchmark.md).
All 461,568 traced synthetic requests matched, including 442,880 burst
requests. The collector adds measurable cost to unrelated mutex users.
The 5 ms rounding caveat held in all four real container samples.

Rechecked the registered worktree and SSH branch SHA. The authenticated
Repositories tab's history endpoint returned the exact staging and feature
SHAs above, one commit. TLS verified with the configured host CA. No portal
blocker remains. One clean commit with no migrations, superseded approaches,
pin streams or obsolete commits. The last review's signed-value correction
was checked directly as a two-line fix. No kernel changes or rollout.

On aitherdev removed obsolete verification roots tool and final, and after
the second pass released final-fixed and result/test-runner
(/nix/store/3b7cr17pgq4kkyfxifs5gcq2c4y3l2ls-test-runner). Removed the
superseded fixture draft and the owned guest directory after confirming
runner exit, test success, disk teardown, free lock and no remaining guest
references or mounts. Retain the compact raw sample JSON and runner summaries
for the performance discussion, with durable results above. No services.


## CI and handoff

All three attempt 1 runs succeeded at 02fd5980d. [CI](https://github.com/vpsfreecz/vpsadminos/actions/runs/50695175314)
passed OS build job 156431197688 and full suite job 156436375160, followed
through completion at 02:31 CET. The [kernel matrix](https://github.com/vpsfreecz/vpsadminos/actions/runs/50695175177)
and [livepatch qualification](https://github.com/vpsfreecz/vpsadminos/actions/runs/50695175278)
also passed. Rechecked SSH branch, target and portal comparison after CI.
Clean worktree, one commit, no remaining review findings or test blockers.
No merge authorization, no production changes and no automatic actions.
