---
lifecycle: complete
---

# RTNL hold accounting

**Complete — both fixes merged into configuration master on December 22.**
Remote master and the published configuration branch are at
[65be458e](https://github.com/vpsfreecz/vpsfree-cz-configuration/commit/65be458e6bb5422e2bda69fa44924a40bc4ec571).
Production selects the tested staging OS fd0b5d58a. All 13 nodes have
diagnostics enabled with no RTNL intervention. The updater passed
locally through the final guard without a push. No deployment or manual
workflow dispatch. Next operator step is normal deployment from master
with the initrd key available. The next scheduled job runs at 04:30 UTC.
See [verification](#all-node-verification-on-65be458e),
[workflow and history](#daily-rehearsal-and-pre-merge-decision),
[merge evidence](#production-integration) and the
[operator guide](https://github.com/vpsfreecz/vpsadminos/blob/fd0b5d58a9f9a97dc168c6d71bde8816a269a31e/docs/os/oomd.md).

The user requested production vpsAdminOS and RTNL diagnostics everywhere,
then the daily workflow repair. The user approved “Merge into
vpsfree-cz-configuration/master after verification” and confirmed both
with “Yes, merge both fixes after verification”. No deployment. Lead
owns both under the same threadless recovery. See [the brief](design.md).
Base a62f97d6b9c26ca9a38dd28d97b27bb4f843bcc7 in
worktrees/2026-12-20-rtnl-hold-accounting/vpsfree-cz-configuration.

- [x] Inventory production and staging, inspect failed runs and ownership.
- [x] Pin the staging build, move the flag and repair the updater.
- [x] Quick checks, independent review and publication.
- [x] Verify node settings and service builds on 65be458e. The full image
  requires the deployment initrd key, unavailable on aitherdev.
- [x] Rehearse the updater without a remote push.
- [x] Merge configuration master, verify remote and release resources.

## Earlier livepatch handoff

**Current phase — merged into vpsadminos staging on December 22.**
On December 22 the user wrote “yeah proceed with the fixes, merge it
when verified” after the 180 s timeout and line-aware validator proposal.
This follow-up affects vpsadminos staging only, from fd0b5d58a. Same
threadless tracking in the existing session, no retained team. The lead
owns implementation under the previous administrative recovery.
No deployment. The remote staging branch is verified at d601e8811.
Independent review, local Nix qualification and all 44
[VM cases](https://github.com/vpsfreecz/vpsadminos/actions/runs/51061989141)
passed. The ordinary OS suite and post-merge workflows continue independently.
See [integration](#livepatch-integration), [the brief](design.md#slow-livepatch-qualification-on-loaded-runners)
and the [test guide](https://github.com/vpsfreecz/vpsadminos/blob/d601e8811c88fb212f325b7e60aca1c13d061498/docs/os/testing.md).

- [x] Diagnose the two independent failures on runner5.
- [x] Fix the log check and generic mutation budget with regressions.
- [x] Quick checks, independent review and publication.
- [x] Verify the Nix qualification check on d601e8811.
- [x] Verify the livepatch workflow.
- [x] Integrate, verify the remote and release temporary resources.

## Staging capture follow-up, December 22 at 17:24 CET

Read-only central log check since the 09:08:36 failure. No new attempt
on node1.stg. On node2.stg watchdog probe 667571 began at 12:48:56.091
and took 13.934 s. The 5.006 s pending trigger started capture
d65cedf3fef4a76a13aef34b at 12:49:01.385. At 12:49:32.305 all three
pages arrived with 50 unique holders, no omissions or diagnostic drops.
Result incomplete with 55 unmatched releases and no overwritten entries.
VPS 30750 led with 1,740 completed holds, 6.390 s measured, 5.485 s
conservative and 350 ms maximum. Next was 29988 with 440 ms conservative.
A pre-existing holder cannot be identified from this window.

Mon1 node_os_info reported 6c8f501 at capture time. Both nodes switched
to fd0b5d5 around 13:02. No further events through 17:24:49 on node2 and
17:24:51 on node1. No sequence gaps within oomd epochs. The overload
change has yet to produce a live report in these staging logs.

## Overload fix status

**Phase — merged on December 22. Deployment left to the user.**
The remote OS staging branch was verified at fd0b5d58a. Configuration
master was verified at a62f97d6. Full CI continues independently on
GitHub at the user's request. No active local observation or node work.
See [integration](#overload-integration).
The user wrote "merge it when verified + update staging in
vpsfree-cz-configuration again", repeating the named integration from
December 21. Integrate vpsadminos into staging and the staging channel
update into vpsfree-cz-configuration master after verification. No deployment.
See the [overload change](#overload-change-december-22) for the current review.
See the [overload design](design.md#overload-recovery) for decisions.

- [x] Confirm the failure on node1.stg and trace the timeout paths.
- [x] Update the collector, supervisor, documentation and tests.
- [x] Run quick checks.
- [x] Independently review and publish the fix.
- [x] Verify both loaded guests on 213ee366e.
- [x] Recheck the rebased OS patch and updated staging input on current targets.
- [x] Verify the rebased change under load in both guests.
- [x] Verify the focused checks. Full CI continues on GitHub per user direction.
- [x] Prepare, review, verify and publish the staging pin.
- [x] Fast-forward both approved targets and verify remote refs.

## Merged baseline
vpsadminos staging includes 6c8f501bcd1b7d3ae5286c66c7f80afb13b4f0f1.
vpsfree-cz-configuration master includes 6960945b1ef1840d2502d8c00214291cacc1d575.
The updated OS guide covers [configuration and log reconstruction](https://github.com/vpsfreecz/vpsadminos/blob/6c8f501bcd1b7d3ae5286c66c7f80afb13b4f0f1/docs/os/oomd.md#read-the-capture-log).
See [logging verification](#logging-verification) and the [synthetic 346-holder output](pages-346.jsonl).
The [staging log check](#staging-log-check) follows the user's deployment.
Local full image builds remain unavailable without deployment keys.
The user wrote "you can merge it when verified" and explicitly selected
"Both, vpsadminos into staging and vpsfree-cz-configuration into master"
in the follow-up on December 21. The user deployed both staging nodes.
The agent made no changes on the nodes. The production
control, two focused staging builds and all-holder checks passed.

- [x] Check the inventory, cgroup cleanup and diagnostic log limits.
- [x] Implement paged logging and tests, update operator docs and run quick checks.
- [x] Independently review and publish the OS revision.
- [x] Refresh, review and publish the staging pin. Verify effective services.
- [x] Check GitHub RSpec and RuboCop. Verify local log size and CPU cost.
- [x] Evaluate all 544 Nix assertions on each staging node and 541 on the control.
- [x] Check the [final integration suite](https://github.com/vpsfreecz/vpsadminos/actions/runs/50840183509).
- [x] Obtain explicit merge approval for both repositories and targets.
- [x] Prepare clean detached targets and verify hook bundles outside claims.
- [x] Fast-forward vpsadminos staging and verify the remote.
- [x] Fast-forward vpsfree-cz-configuration master and verify the remote.
- [x] Release claims and remove temporary checkouts.
- [x] Check staging logs and Prometheus after the user deployed both nodes.
- [x] Stop local monitoring at the user's request. Remote CI left running.

## Previous staging revision

The lead owns vpsfree-cz-configuration at 6a1c54ef125fb297fbc72cf2b1153e9c0037bc58.
See the [staging replay](#staging-replay) for expected capture frequency. No deployment
or integration is authorized.
The lead owns the OS commits on vpsadminos branch 2026-12-20-rtnl-hold-accounting.
The published head is 1c63676a313b9fcd50e509cb4975be199c0b9dda, based on
staging 539d4823c999175b97c429bc9e016999c886d3b9. The portal shows both commits.
Production remains unchanged. No merge approval.
All five workflows passed. Independent review findings resolved. The full
suite passed on attempt 2 after an unrelated guest boot timeout. Both
local cgroup modes passed twice. Site activation needs separate approval.

With diagnostics enabled, three consecutive watchdog probes above one
second or a single confirmed pending probe for five seconds start a
30-second capture. The 300-second cooldown survives oomd restarts.
No automatic action is derived from these reports. A pre-existing lock
holder is invisible. Clock rounding can hide brief holds. Account for
extra mutex overhead and the earlier guest stall on detach before rollout.

The user approved implementation with a longer capture. Use 30 seconds,
configurable. No diagnostic input may drive actions. The previous C++ head
02fd5980dd9b2b1434abe74c051053a1c0114987 remains in the local backup ref.
The evidence through the first CI handoff below covers that implementation.

See [fleet data](fleet.md), [loaded benchmarks](benchmark.md), the
[overall plan](plan.md) and [operating instructions](https://github.com/vpsfreecz/vpsadminos/blob/1c63676a313b9fcd50e509cb4975be199c0b9dda/docs/os/oomd.md#capture-rtnl-holds-automatically).

- [x] Reconstruct the failure and compare fleet workloads.
- [x] Design, implement, document and run quick checks.
- [x] Commit, capture comparison and independently review.
- [x] Exercise the isolated guest, measure overhead and report limitations.
- [x] Publish development branch.
- [x] Check CI and release local test resources.
- [x] Replay diagnostic trigger options and prepare Rust and oomd plan.
- [x] Port userspace to Rust and verify the package.
- [x] Compare loaded Rust results against the C++ baseline.
- [x] Implement automatic diagnostics and verify action isolation.
- [x] Independently review the two commits and address findings.
- [x] Verify the integrated guest scenarios, publish and release temporary data.
- [x] Confirm the full CI run and final comparison.
- [x] Prepare and review the staging configuration and estimate trigger rates.
- [x] Publish the configuration feature branch and confirm its remote head.
- [x] Evaluate both staging node configurations and check a production control.
- [x] Build and check the shared generated service outputs and release local roots.
- [ ] Verify full node builds in a deployment environment with the initrd key.
- [ ] Obtain explicit merge approval before any default branch integration.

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


## Diagnostic trigger planning, 2026-12-21

Read-only review of WatchdogState, Controller#tick, Watcher and Evidence,
the Rust watchdog, the Nix modules and common site config 70abe6839ea50.
Watchdog observations already exist with the RTNL restart gate off. The
diagnostic scheduler can reuse the validated reader even with Top stalled.
Keep the existing load policy independent.

Replayed 2026-12-20 central log-reader watchdog events for all 12 hosts,
21:45–22:54 CET, using start/completion pairs and continuous producer event
sequences. The proposed three slow probes or one pending for five seconds,
10-second capture and 300-second cooldown yielded six estimated requests
on node25 and zero elsewhere. First trigger at about 22:12:32, compared
with 22:13:18 for the existing gate. See the [plan](plan.md) for limitations.
This replay cannot attribute the historical incident. No program, packages,
tests or service settings changed during planning.

## Port and control integration

Standalone Rust commit ee267a87817cec258cbdf8425e3c81079600fad7 replaces the
C++ implementation from refs/backup/2026-12-21-rtnl-hold-cxx. Probes and
header moved unchanged. Build and install checks passed on that exact tree
34507aeb2e073e83d2dd7d0cb1207a0265d11655 with two Rust tests. Aitherdev root
gcroots/rust1 points at /nix/store/p5m56xczx4vv7jiliihbkzsayxy9azzp-rtnl-hold-1.0.0
and is verified until guest checks finish. Installed watcher package
ygwcrfhqzgd3n5a5ixd75a54ig615j38-dev-workspace-0.2.0, digest 150d39be,
utility dw_13fd26dc979c8f42bf9223b9d8c4bbd758ec35dac3231f43 (Luna low,
full access). Using existing standalone /root/review for changed lanes.
Root bundle lacks RSpec by design, use .#rspec with the per-suite bundle
and compiled libosctl native extension per run-rspec-all.sh. The first
suite run needed the CLI forwarding expectation updated for the new settings.
201 examples passed after updating and adding capture, scheduler, freshness,
backpressure and shutdown tests. Policy isolation and guest tests follow.


## Independent review of the two commits

Lead implemented f208cb86d857af168bfd4bd515d52c8796ff8bbe on top of the Rust port.
The watchdog reader exposes one validated observation to a separate scheduler.
A bounded worker runs the collector with a boot-local cooldown and the logger
has two independent slots. A suppressed trigger after restart now preserves the
original deadline. No changes to scores, permissions or action workers.
Nixfmt, RuboCop, Python parsing, hooks, test listing and all 205 osctl-oomd
examples passed. Logs ruby7.log, ls-rtnl.log and oomd-commit.log. Confirmed
the two-commit range by reading authenticated portal repository history.

High risk due to privileged probes, the cooldown state and the host policy
process. Same independent standalone reviewer /root/review, gpt-6.2-sol
xhigh, all four lanes. No retained session team. The Rust client replaces
the unpublished-to-staging C++ implementation in the first logical commit.
The second owns the opt-in integration, operator instructions and verification.
No migrations, repeated updates or site configuration changes.


## Review response and guest validation

Reviewer confirmed the history, migration and documentation inventory on
539d4823c..f208cb86d and reported two Important findings. No Blocking or
Advisory findings. Arm the standalone timeout before readiness output and
wait for actual probe attachment before releasing the first guest lock.
Folded both fixes into the respective commits a3d8da69fce05c1327c96d1a06fba83bbfee73b3
and d1e5cfbff08a6cac1181b302198e353666fd4ed4. The start log now follows the
existing helper readiness line. A failed launch has only a result event.
Verified these narrow requested fixes directly by range-diff, code inspection,
Rust formatting, package and install checks, Python parsing, hooks, RuboCop,
Nixfmt and 206 passing oomd examples (ruby8.log). Confirmed the new portal
comparison, two commits, unchanged policy, no outstanding review findings.

Rebuilt package after arming the alarm earlier. Staged tree
d5b79a1a287be5dbebc386c3ad63f155d72b5639, rtnl-hold subtree 570573e37
unchanged in the final tree, derivation i50fyv0dlnzz5q7rh6cgbyl5vfsgz33p,
output /nix/store/y0kfqbnpklrz6b7grl4k106g1zsn4kwa-rtnl-hold-1.0.0.
Verified root gcroots/rust2. Same installed watcher policy and catalog
for /root/rust_build2 and /root/rust_vm. Run
`./test-runner.sh test 'rtnl-hold#*' rtnl-watchdog` on d1e5cfbff
in the clean registered checkout, retaining rust-vm1.log.
Earlier full parent CI 50695175314 attempt 1 (02fd5980d, both scripts)
took 330.47s. Keep schedulingCost 10 pending the new integrated results.


## First integrated guest run

On d1e5cfbff rust-vm1.log recorded one failure. The runner consumes a single
path pattern, so the second argument had no effect and only the two hold
scripts ran. Both 30-second service examples passed with no actions. After
the unseen first acquisition the second holder accounted for 2.56s and 2.57s.
Twelve waiters combined held for 124,732 ns and 93,867 ns. Both reports were
incomplete (two unmatched releases) with zero overwritten acquisitions.
Both standalone ownership and real-container cases also passed. Saved
auto-rust1-{1,2}.json, bench-rust1-2.json and hybrid-failure.log.

Hybrid load failed when communicate timed out after 12s on a five-second
capture in the first 346-caller profile. Barrier exceptions followed the
parent failure. The nested KVM guest logged 2.85s and 18.30s clocksource
gaps and a CPU3 soft lockup of 28s. The timer interrupted BPF link release
in ftrace_shutdown and sampled scheduler balancing. Mon1 recorded 12.85s
of full memory stalls in the surrounding one-minute interval on aitherdev,
then 5.58s more, with no OOM kills. This supports an environment stall but
cannot rule out kernel detach latency. Recheck the unchanged full batch
with the single pattern rtnl-* after pressure subsides. Preserve the timeout,
load, assertions and kernel. No deployment until operational evaluation.


## Publication and verification

Started the complete pattern `./test-runner.sh test 'rtnl-*'` on d1e5cfbff
with fresh /root/rust_vm2 under the same utility policy, rust-vm2.log.
No prior CI runs were active and the new port and daemon code need coverage
in the CI runner environment. The first push outside the Nix environment
hit missing hook trust and left the remote unchanged. Used nix develop with
hooks and the explicit lease for 02fd5980d. Confirmed SSH feature branch
d1e5cfbff08a6cac1181b302198e353666fd4ed4 and unchanged staging 539d4823c.
No PR, integration or production access. Runtime observer unavailable, sole
native watcher occupied. Following exact GitHub attempts directly.

All attempt 1 on d1e5cfbff. CI 50774300316, kernel matrix 50774300191,
livepatch qualification 50774300350, RuboCop 50774300569, RSpec 50774300584.


## Benchmark fixture correction

The second run on d1e5cfbff passed the complete hybrid suite and all nine
rtnl-watchdog examples. Both automatic captures passed again including
continued samples and no action events. Saved auto-rust2-{1,2}.json and
bench-rust2-1.json. The two complete benchmark scripts across the first
and second runs each observed 115,392 requests exactly. The unified test
failed this time with ZeroDivisionError (unified-failure.log). Both busy
readers woke after the common 3.5s load deadline. There was no corresponding
guest soft lockup or comparable outer memory stall. The existing deadline
started before the 349-party barrier resumed and the readers could miss it.
No evidence of a failed automatic capture. Preserve these runs separately.

New local range 539d4823c..910e07bfc97dab6258cfedabbe3948e28b4cc00c contains
80935a2d570e87a37fe2aec6feca941320fcb8b6 and the unchanged integration patch.
Only tests/suite/rtnl-hold/load.py and its README changed since d1e5cfbff.
Both readers now warm up and synchronize before scheduling requests, measure
for 3.5s each and must overlap actual request times. Missing reads fail with
the profile and timestamps. All existing assertions, timeouts and resources
remain. Python parse, injected six-second wakeup delays on all four reader
windows, git diff --check and hooks passed. Two-commit portal history verified.


## Final test synchronization and publication

Independent /root/review (same standalone Sol xhigh) reviewed the full
539d4823c..910e07bfc series, including the fixture changes, verified both
earlier findings resolved and confirmed no obsolete commits, repeated streams
or migrations. One Important issue with measurement fidelity. A late-starting
reader could include untraced reads in an enabled sample. Direct correction
in 1c63676a313b9fcd50e509cb4975be199c0b9dda checks both readers' monotonic
intervals inside the collector's start_ns..end_ns. Folded into
221433fd58a426f0179860445bc560106557b1f0, with updated fixture README.
Verified range-diff, generated Python AST, delayed starts, both boundaries
and two negative interval cases, hooks and exact two-commit portal history.
No action, collector, watchdog or kernel changes since d1e5cfbff.

Watcher /root/rust_vm3, same catalog, checking both hold scripts on the final
head. No change to the standalone watchdog script, which passed nine examples
in rust-vm2.log. Published the corrected history with lease on d1e5cfbff,
verified via SSH. That head passed OS build, RuboCop, RSpec, livepatch and
kernel matrix. Cancelled superseded suite 50774300316 attempt 1 after
confirming the current run includes the fixture correction. Its suite was
less than 20 minutes in and both revisions would compete for costly runners.
Confirmed cancelled. Following attempt 1 on 1c63676a3 directly for
[CI](https://github.com/vpsfreecz/vpsadminos/actions/runs/50780002330),
[Livepatch](https://github.com/vpsfreecz/vpsadminos/actions/runs/50780001865),
[Kernels](https://github.com/vpsfreecz/vpsadminos/actions/runs/50780001836),
[RuboCop](https://github.com/vpsfreecz/vpsadminos/actions/runs/50780001701)
and [RSpec](https://github.com/vpsfreecz/vpsadminos/actions/runs/50780001812).


## Verified benchmark run

All eight examples passed on 1c63676a3 in 734.12s. Hybrid and unified
benchmarks captured exactly 230,784 requests. The two loaded 30s examples
logged the later long owner, no actions and continued sampling. Unrelated
read cost rose in 19/20 pairs (median +9.44%). Individual p99 samples
exceeded 15ms in both directions. Repeating the paired comparison once
for the same eight windows per profile per mode of tracing as the C++
baseline. No further repetitions for noisy tails. OS build and four other
workflows passed. Full CI job 156713672318 in progress.


## Final local measurements and cleanup

Same watcher policy with fresh /root/rust_vm4. The second full run of both
hold scripts passed in 804.97s on 1c63676a3. The [benchmark](benchmark.md)
now gives paired results for 40 captures with all timing checks in place,
461,568 exact traced requests, 53.1 million unrelated reads, 9.3% median
paired read overhead, and noisy p99 values up to 103.1ms while attached.
No detach timeout or guest soft lockup in either final run. All four
integrated cases observed a 2.56–2.58s holder and less than 130 µs of
combined holding by twelve waiters. All four reported two unmatched
releases. The original owner was deliberately present before attachment.
No restart, stop or other policy action from captures. No whole-node claim.

On aitherdev retained the small raw sample JSON and failure excerpts for
the performance discussion. Verified test completion, runner and guest
exit, native disk destruction, no mounts, free locks, no remaining runner
references and matching config links before removing the two owned guest
directories under /tmp/os-test-runner (os-test-rtnl-hold-e2fed9bf and
os-test-rtnl-watchdog-03a6edae). Verified and unlinked gcroots/rust1,
gcroots/rust2 and result/test-runner (3b7cr17pgq4kkyfxifs5gcq2c4y3l2ls).
Kept the existing local bundle for the checkout hooks. No live services.


## CI attempt 1 diagnosis

50780002330 attempt 1 on 1c63676a3 passed build 156703643865 but failed
suite 156713672318. Inspected job log and artifact 17440041156. Both
rtnl-watchdog and rtnl-hold expected_success, including both hold scripts
(212.59s hybrid, 203.95s unified, 432.57s full parent). Retain default
schedulingCost 10, consistent with the earlier successful full CI parent.
driver/rspec#script-attempts is an expected failure. Sole unexpected
failure kernel/vpsadminos#tmpfs-cgroups-v1 waited 1201s for pool tank.
Console stopped at Booting from ROM with no OS output, all guest shells
empty, KVM vCPUs blocked on the runner. No tmpfs assertion ran. No
kernel, boot, test-runner or tmpfs fixture changes here, and automatic
diagnostics off in this unrelated guest. This looks like a guest boot
stall, with no established lower-level cause. Retry only the failed
GitHub job on the same head, leaving checks and timeouts unchanged.


## Delivery, 2026-12-21

[CI attempt 2](https://github.com/vpsfreecz/vpsadminos/actions/runs/50780002330/attempts/2)
passed all 109 tests on 1c63676a313b9fcd50e509cb4975be199c0b9dda.
Suite 156789524138 finished successfully at 14:53 UTC. The previous tmpfs
guest passed in 610.12s. The watchdog passed in 215.26s. The full hold
parent passed in 443.32s, with both scripts (207.36 and 218.57s), confirming
the existing cost band. All other workflows linked above passed attempt 1.
Removed the downloaded 28,928,815-byte artifact after recording diagnosis.
The active branch is clean and its SSH head matches the authenticated
portal comparison against 539d4823c999175b97c429bc9e016999c886d3b9.
The final series is the reviewed standalone Rust tool and the independent
opt-in oomd integration. Only the documented reader timing assertion and
fixture README changed after final independent inspection. No obsolete
history, migrations, repeated pins or pending review items. Approval to
implement does not authorize integrating or rolling out.


## Staging configuration, 2026-12-21

User requested enabling diagnostics in vpsfree-cz-configuration for staging
nodes. The lead owns worktrees/2026-12-20-rtnl-hold-accounting/vpsfree-cz-configuration,
branch 2026-12-20-rtnl-hold-accounting from master 22cdae1b16f7d2524448441cc38f331aa00d5268.
The only two staging nodes use cluster/cz.vpsfree/nodes/stg/common.nix.
Both use unified cgroups, the staging channel and the shared node settings
with load policy on, RTNL policy off and producer cutoff 1000ms. Only pin
the staging vpsadminos role, then set the diagnostic switch in that scope.
Checkout was registered and clean despite the known post-checkout hook
missing its worktree gems. Recover the hook through the repository Nix shell.

The inherited pinning command completed in this conversation. The Nix
shell and Overcommit hooks succeeded. Generated commit 7fda07c7 only
changes the staging OS revision, timestamp and hash. On resumption
dev-session current was still unbound and team list had no lead thread.
Continue under the same tracking-only administrative exception, without
claiming a portal identity. Verified the inherited command finished, the
registered branch and updated pin matched, master was unchanged and
there were no competing writers. The lead adds only the diagnostics
enable flag to the shared staging node profile. Check formatting,
the exact pin and host scope, review the whole configuration branch,
then build both node closures. Remove the flag before reverting the pin.
Read-only Prometheus and central logs will establish how often the
defaults could have run. These estimates belong here, outside product docs.

The staging flag is commit 6a1c54ef on top of the single confctl pin.
Overcommit, nixfmt --check and git diff --check passed. Use confctl
inputs channel ls staging without a role argument. Confirmed the selected
OS revision and the two targets with confctl ls. Captured the full range
and verified both exact base/head pairs in the authenticated portal.
High risk due to privileged tracing on live nodes if deployed. The same
independent reviewer /root/review (standalone gpt-6.2-sol xhigh, no
retained roster) inspected the configuration series 22cdae1b..6a1c54ef
and provider, including scope, general, architecture and risk lanes.
No findings, redundant updates, obsolete history or migrations. Existing
OS docs own operation and limitations. The configuration README covers
builds. No documentation move or new workflow. Verification uses
/root/stg_check for the scoped local confctl build, native fallback,
installed package ygwcrfhqzgd3n5a5ixd75a54ig615j38-dev-workspace-0.2.0,
catalog 150d39be, full access gpt-6-luna low, utility
dw_13fd26dc979c8f42bf9223b9d8c4bbd758ec35dac3231f43.

## Staging replay

Read-only mon1 and log-reader on December 21. The seven days ending
2026-12-21 at 16:00 CET include today's slow streak. Count distinct
runs of at least three consecutive valid responses over one second,
and probes whose acknowledged pending time reached five seconds.

| Host | Over 1 s | Runs | Pending ≥5 s | Longest response | Estimated attempts |
| --- | ---: | ---: | ---: | ---: | ---: |
| node1.stg | 83 | 3 | 6 | 26.927 s | 5 |
| node2.stg | 129 | 0 | 2 | 7.266 s | 2 |

The +Inf bucket minus the 1.0 and 5.0 buckets of the watchdog response
histogram, using 7d increases, agrees with the logged counts after
rounding. The two criteria overlap on node1 on December 20. Its oomd
host log records a valid run with slow_count 3 at 14:02:19. The next
streak ended at 14:41:10 on December 21 after probes 316817–316819 took
2.364, 1.404 and 3.030 seconds. Oomd also observed node1 probe 68173
pending at 5.506 s on December 15, and node2 probe 93385 at 6.758 s that
evening. For December 14–20 as complete calendar days, the corresponding
attempt estimates were four and two.

The busiest day identified by the longer Prometheus check, December 3,
had a node2 probe lasting 49.461 s. Oomd recorded continuous valid
pending observations for probe 770461 from 5.255 to 46.818 s, starting
at 21:10:41. The two-day December 3–4 replay yielded 34 and 5 attempts
on node2, including both trigger types. No attempts on node1 that pair
of days. Peaks in sampled pending age alone were 5.755 and 48.320 s
over the 45-day query, which had data from mid-November onward.

Filtered the central localhost stream for the two staging FQDNs and
rtnl-watchdog probe_evidence, matching dispatch, start, completion,
epoch, coverage and consecutive event and probe numbers. Restored a
pair spanning the December 3 midnight rotation. Break streaks at gaps
or coverage changes. Count each probe once at the earlier qualifying
time, apply the 300 s per-node cooldown, and skip suppressed probes.
These are estimated opportunities assuming prompt reads, no active
worker past cooldown and no output loss. The old daemon does not record
every 250 ms control tick. With a 250 ms delay in observing pending
age, the estimates become five and one for the week, as the 5.091 s
response on node2 can be missed. With a 500 ms delay the figures are
four and one. A blocked request does not prove a single long hold, and
tracing cannot recover an acquisition made before attachment.

## What the log contains before pagination

The [actual VM result](rtnl-capture-result-vm.json) is the pretty-printed
summary from auto-rust4-2.json. Verified the fields against the Ruby
capture worker, scheduler and evidence writer, and the downloaded JSON
against the original. It shows a later holder with one 2.579 s acquisition
and twelve former waiters with 122.299 µs of combined completed holds.
The first acquisition predated attachment, and two unmatched releases
made the result incomplete. Both observations are possible in the same
capture. The log cannot prove the identity of the original holder.

The node log is /var/log/osctl-oomd/current and the service also forwards
to syslog. Match rtnl_capture_started to rtnl_capture_result by capture_id.
The first record gives the trigger evidence. The second reports end
state, completed holds by owner, any open hold and pairing errors. Refer to
the [OS guide](https://github.com/vpsfreecz/vpsadminos/blob/1c63676a313b9fcd50e509cb4975be199c0b9dda/docs/os/oomd.md#read-the-capture-log).
No product changes needed to answer the logging or replay questions.

The SSH-published configuration head is 6a1c54ef125fb297fbc72cf2b1153e9c0037bc58.
Verified master remained 22cdae1b. This repository has only scheduled
or manually dispatched daily updates and no CI triggered by the push.
The confctl build prompt listed exactly the two staging hypervisors.

## Staging build and log sizing

The original confctl process continued after checking its build-only
target list. It failed while forcing node1's toplevel because the
deployment key /secrets/nodes/initrd/ssh_host_ed25519_key is absent, as
described in the [workspace note](../../notes/vpsfree-cz-configuration/2026-07-13-confctl-node-build-initrd-secret.md).
Neither full system was built. No secrets supplied or bypassed, no
generation produced, no unexpected local kernel build. See config-build.log.

Using the selected confctl modules and build plan at the same clean Git
revision, the focused stg-nodes.nix evaluation returned identical service
derivations for the two staging nodes. Asserted both switches and all
diagnostic defaults, the matching producer cutoff and unified mode.
node19.prg keeps the original OS and diagnostics off. First attempt to
realise the two derivations lost the unrooted generated configuration
derivation between evaluation and build. Repeated evaluation gave
byte-identical stg-nodes.json and stg-nodes2.json, followed immediately
by the rooted build. Fresh watcher /root/stg_oomd under the same installed
policy could not read its assignment and never launched. Lead used the
visible fallback. No competing attempt.

The collector sets up per-run roots, read-only inventory and shared
results through libbpf. Probes record the owner after successful locking,
charge elapsed time on unlock, and never emit per-event userspace messages.
On normal completion Rust clears the deadline, releases four links, rejects
a sample with active writers or changed rounding and builds the JSON from
the mapped results. No pinned objects. The ownership fixture exercises
killing the collector and running a new capture, without enumerating
kernel objects after exit.

The three-row cap applies in the Ruby summary, after all completed rows
reach userspace. Size check using compact Ruby JSON with five-digit VPS
IDs, eight-digit cgroup IDs, tank pool, host and unmapped rows, an active
holder and event metadata yielded 1,331 bytes for three, 2,458 for ten
and 2,780 for twelve rows. Twelve used 2,633 bytes of the 2,700-byte
summary budget before the envelope, under the final 3,072-byte ceiling.
These are illustrative sizes. More complete rows could fit dynamically.
No logging change requested or applied in this check.

## Focused build outcome

The focused build passed on aitherdev for the identical staging service
inputs. Config derivation f0g78n7alapvbkjwz6fdilvnfhfpf2f3 and daemon
derivation 2i5fbp6qj3nqnb91376gair2m3q0ldzg were realised with nix build.
Verified the following temporary roots under this tracking directory
using nix-store --query --roots before inspection.

- gcroots/staging-oomd → /nix/store/ag4j38yz8rnn310vdp24v2n5akfwp7nf-osctl-oomd-config.json
- gcroots/staging-oomd-1 → /nix/store/cczxa6n83y93j8l7rlp79la2xymlgd86-osctl-oomd-26.11.0

Verified the package path in each runit command before resolving its
internal executable symlink. A first comparison had followed that symlink
too far. Both --help checks passed, including the configured helper
/nix/store/y0kfqbnpklrz6b7grl4k106g1zsn4kwa-rtnl-hold-1.0.0/bin/rtnl-hold.
Confirmed JSON matches all expected defaults, load enabled and RTNL
restart policy disabled. Preserved the small identical JSON as
staging-oomd-verified.json. Released both roots after inspection and
process exit. No images, services or deployments to retain. The next
verification step needs a configured deployment builder for both full
images. No further tracking commit today under the checkpoint cadence.

## Logging verification

The user requested all observed holders by default and a configurable cap.
The inventory remains fixed at startup. osctld normally removes the base
cgroup on unified stop and start to reset counters. Recreated roots are
unmapped until the next capture. A removal racing the initial inventory
can also make the collector fail before attachment. Earlier totals survive
a later stop. If the root survives a restart its totals combine across runs.
The Rust collector and BPF program have not changed in this follow-up.

On the existing registered branches the original remote and local heads
matched and both worktrees were clean. No valid retained lead or roster.
The same independent standalone /root/review (gpt-6.2-sol xhigh) checked
the whole high-risk OS range 539d4823c..a9a1ac472
across general, architecture, scope and compatibility lanes. Privileged
diagnostic capture and daemon log capacity require policy isolation.
No Blocking or Important findings, superseded commits, repeated streams
or migrations. Fixed the sole advisory in the same commit, clarifying
that only holder lists carry pagination fields. Inspected the one-paragraph
diff against result_pages. The two commits remain 221433fd5 and 6c8f501bc.
Verified the portal comparison and the exact SSH-published feature head.
Staging remained 539d4823c. No other CI was queued or in progress on the
repository. Keep CI because the Nix module and daemon changed.

Nixfmt, RuboCop on all six Ruby files, git diff --check and mandatory hooks
passed. The osctl-oomd bundle in nix develop .#rspec passed 211 examples
with seed 35392. See pages-lint.log and pages-rspec.log. The only change
after these checks was the reviewed wording fix. The local pages-size.rb
exercise sends simulated collector JSON through a real child pipe, Ruby
ranking, scheduler and writer. With 346 five-digit VPS IDs, pool tank,
eight-digit cgroup IDs, active, host and unmapped rows, all rows reassembled
in order across 22 pages. Largest line 2718 bytes. Total 59727 bytes with
the start event. Limits of 10 and 1 produced one page, omitting 336 and
345 respectively. The exercise measured log volume only.

## Final configuration review scope

The registered worktree vpsfree-cz-configuration at 22cdae1b16f7d2524448441cc38f331aa00d5268
through 6960945b1ef1840d2502d8c00214291cacc1d575 contains two changes.
The generated staging OS pin 2e48ab092b014b7955dd9ac2864a7b63dde35be5
replaces the previous 7fda07c7 pin. The separate staging flag commit
6960945b retains the identical stg/common.nix content from 6a1c54ef.
No migrations, repeated pin streams or obsolete changes in the final series.
Verify both commits and the full diff. Check dependency graph and settings
for node1.stg and node2.stg against provider vpsadminos
539d4823c999175b97c429bc9e016999c886d3b9 through 6c8f501bcd1b7d3ae5286c66c7f80afb13b4f0f1.
The OS range has two commits. 221433fd5 owns the Rust collector and
6c8f501bc owns the oomd integration. Only the documentation clarification
above followed that provider review. The high-risk scope includes
privileged host tracing, policy isolation and mixed revisions. Diagnostics
use a 30 s capture, all completed VPS holders by default and an optional
whole-capture limit. The RTNL restart gate stays off, load protection on.
Keep production unchanged. Remove the flag before reverting the pin.
No deployment or merge. Operator guidance belongs in docs/os/oomd.md
and docs/os/rtnl-watchdog.md. The configuration README owns build
commands and this record owns deployment evidence.

Passing checks include generated lock comparison against master, Nixfmt,
Overcommit hooks, git diff --check, confctl inputs channel ls staging
and confctl ls for both staging nodes. Only vpsadminosStaging's rev,
lastModified and narHash changed in flake.lock. Replayed the existing flag
with git commit -F to run hooks and verified exact tree equality with
the initial cherry-pick. The portal shows both exact base and head pairs.
Full confctl images remain blocked by the deployment secret. Focused
service evaluation and build follow independent review.

## Final staging checks

The same independent reviewer checked 22cdae1b..6960945b
across all four lanes. No findings, superseded commits, repeated streams
or migrations. The configuration guide and OS guide have distinct owners
and no evidence needs to enter the configuration repository. The SSH
feature ref matched 6960945b1ef1840d2502d8c00214291cacc1d575 after the
leased update and master stayed at 22cdae1b. No push workflows.
Local backup/<slug>-three-holders refs retain both previous published
heads. The local configuration -repin ref holds the identical tree before
replaying the flag with hooks.

Evaluated stg-nodes-pages.nix at the committed configuration SHA. Both
staging machines use identical service inputs. Generated JSON matches
the previous service with only max_holders set to null added. Verified
the production control's full evaluated service is unchanged, with the old
OS pin. Both binaries passed --help and the three packaged Ruby files
match the OS source. The [logging measurement](benchmark.md#logging-all-observed-holders)
used this exact package. The portal served the 346-row example byte for byte.

The lead monitored the focused nix build because the single allowed
watcher was observing CI. On aitherdev the runit derivations 0mkq7mvm
and prgkri4c built successfully. Verified the following registered roots
with nix-store --query --roots before inspection, then unlinked them after
the final timing run and process exit. See pages-svc-build.log and
staging-oomd-pages.json. No new services, node access or deployments.

- gcroots/pages-svc → /nix/store/mwxzzs1blkc7l78ilr4s7k87lfhhh8kz-osctl-oomd-26.11.0
- gcroots/pages-svc-1 → /nix/store/0ncbr535wf770dhv2lzr93sxcll99yk5-osctl-oomd-config.json

No runtime monitor tool. Fresh native /root/pages_ci used the selected
ygwcrfhqzgd3n5a5ixd75a54ig615j38-dev-workspace-0.2.0 package,
catalog 150d39be and utility dw_13fd26dc979c8f42bf9223b9d8c4bbd758ec35dac3231f43
(gpt-6-luna low, full access) for the OS push on 6c8f501bc. GitHub
RSpec 50840183539 and RuboCop 50840183122 passed attempt 1.
Watcher ended incomplete while the OS build was running. Lead resumed
bounded direct observation of the same attempt. Build 156909997559
passed and VM suite 156930138421 began at 16:26:57 UTC.

Pre-merge checks at the exact configuration revision included all Nix
module assertions in stg-assert.nix. Zero failed on either staging node or
the production control. Full images require both external initrd keys.
The host-specific netboot module did not change. The focused service
builds, checks of the locked input graph, assertions, change-specific
tests and OS CI cover the requested changes for integration. A full
image build remains a deployment check in the secrets environment.

At the 18:28 UTC status request GitHub showed the VM suite running,
without a reported failure. Both default branches remained at the reviewed
bases. Prepared detached merge-vpsadminos and merge-vpsfree-cz-configuration
under the initiative worktree group. Remove each using git worktree remove
after release and remote proof. For the OS default Nix shell leave GEM_HOME
as configured. Setting BUNDLE_PATH to .gems there incorrectly looked for
Ruby-version subdirectories. The OS Gemfile.lock is ignored and fresh
resolution in the detached target requested a newer rexml. Verified the
same Gemfile and copied the tested ignored lock to the temporary target.
Bundle and checkout hooks passed. The configuration shell uses BUNDLE_PATH
and its own bundle passed in the temporary target as well.

## Integration

The full VM job 156930138421 passed on 6c8f501bc at 18:55:51 UTC
on attempt 1. All three OS workflows passed. Neither target moved.
Rechecked both complete two-commit ranges and comparison captures against
the final independent reviews before merging. No superseded changes,
obsolete pin commits or migrations. The same reviewed configuration
pins the exact tested OS commit. No rebase, modification or deployment.
No competing OS workflow was queued or running at the pre-merge check.

Used the installed guide's dev-session coordination CLI from the selected
profile. Acquired, checked and released the two repository claims in
order. Git merge --ff-only and normal SSH pushes from the clean detached
targets passed with hooks enabled. Fresh ls-remote confirmed the exact OS
head on staging before the configuration merge and the exact configuration
head on master after it. Both claim-status checks returned released.

- vpsadminos 23554b62-3840-4a1c-95cc-9a1bc41ce157 at 6c8f501bc.
- vpsfree-cz-configuration 25394e08-d4fa-41c5-a05e-37ede9248844 at 6960945b.

Removed both clean disposable targets and the temporary copied lock.
The registered worktrees remain clean, with development refs preserved.
The configuration push triggered no workflow. OS staging started five
workflows on the exact tested head.

## Staging log check

The user reported deploying both staging nodes and requested a log check.
Read-only checks on December 21 using mon1 and the central localhost stream.
node_os_info reported build_id 26.11.git.6c8f501 on both nodes.
The stopped daemons logged controller_stopping followed by SIGTERM at
20:07:45 and 20:07:56 CET. Their replacements started fresh sample
sequences at 20:07:55 and 20:08:06 respectively. Through 20:12:42
both had a single new epoch, continuous event sequences, valid, healthy
watchdog frames, load enabled and the RTNL restart gate off.

| Node | Probes from shutdown | Maximum duration | Oomd samples | Captures |
| --- | ---: | ---: | ---: | ---: |
| node1.stg | 297 | 10.433 ms | 50 | 0 |
| node2.stg | 286 | 51.818 ms | 54 | 0 |

Neither rule qualified. No watchdog errors, lost coverage, paused
evidence or reported evidence failures. Ordinary host records expose
the restart gate as rtnl_enable. They do not expose the diagnostic enable
flag. The observed OS build and evaluated configuration support the
expected rollout. Neither proves live probe attachment or page delivery.
No synthetic contention or host access used. See stg-log-check.py.

At 20:13, stg-inventory-check.py showed node1's inventory_pending on all
52 host samples in the five minutes before shutdown and all 58 after
restart. Last consumed replies succeeded in 348–535 ms after restart
(median 426 ms, previously 398 ms). Top waits 250 ms and uses its cache.
The initial 53 unknown targets cleared on the next sample. Node2 had
complete inventories and a 50 ms median. No change to Top here.
Controller#tick reads the validated watchdog frame independently.

At 20:44 CET the staging logs still showed no capture or sequence gap.
Node1 had 2182 completed probes with a maximum of 25.94 ms. Node2
had 2165 with one 1396 ms response, no qualifying streak or 5 s stall.
The user asked to stop. Stopped the local read-only GitHub observer.
Post-merge RSpec 50875365745 and RuboCop 50875366172 passed. Final
results of CI 50875366096, kernels 50875365811 and livepatch 50875365755
were not observed. Remote runs were left alone.

December 22, 08:41 CET. On request, checked the central localhost
stream across the midnight rotation from each daemon's first new sample.
No rtnl_capture events or helper errors. No gaps in either daemon or
watchdog sequence, coverage errors or pending probes at the end.
Node1 completed 45,115 probes, maximum 416.1 ms at 04:50:40.
Node2 completed 45,113 probes, maximum 1396.0 ms at 20:43:44
on December 21. That was the only response over one second. Neither
trigger qualified. Live capture and page delivery remain unobserved.

## First live attempts, December 22

After the user reported high load on node1.stg, the central localhost
log confirmed three pending triggers. All reached readiness and failed
with capture timeout. No diagnostic drops. The trigger-to-failure
interval includes any wait for the child to exit after termination.

| Start CET | Probe | Pending at trigger | Result CET | Qualification to failure |
| --- | ---: | ---: | --- | ---: |
| 08:57:02 | 382411 | 5.016 s | 08:57:38 | 37.35 s |
| 09:02:21 | 382501 | 5.007 s | 09:03:08 | 47.09 s |
| 09:07:57 | 382568 | 5.006 s | 09:08:36 | 40.14 s |

Load reached 575.32 at 09:03:45. Probe 382529 took 98.031 s. At
09:08 mon1 showed container 30991 load1 301.16, followed by 29329
at 47.98. Neither this ranking nor D state counts establish RTNL
ownership. No SSH access to the hosts. No future monitoring requested.
The host log has no marker for report generation or detach. The earlier
VM stall suggests teardown as one possibility, not a confirmed cause.

## Overload change, December 22

The registered OS branch now has one commit 213ee366efba14ed64f220c2ed15016f8632c60a
on staging 35bd70de3f03b046b877ab7a007d6beda29b4d22. The portal comparison
matches. One report protocol change spans the Rust producer, Ruby receiver,
operator docs and regression tests. No BPF change, dependency updates,
schema or migrations. Existing CLI and JSON line stay compatible.
High risk because both run on the node. Review requested from the same
independent standalone Sol xhigh reviewer across all four lanes. The
session has no bound team. See design.md for the recovery contract.

Rustfmt, Nix rtnl-hold build with three tests, four-file RuboCop,
218 oomd examples, Python compilation and git diff --check passed.
Overcommit passed with text width warnings within the 80-column rule.
The installed VM test now stops the helper until 38 seconds after readiness
and checks exclusion of a thirteenth waiter acquisition. Keep scheduling
cost 10. CI 50780002330 attempts 1 and 2 on 1c63676a3 covered both scripts
in 432.57 and 443.32 seconds. An extra eight seconds per guest stays in
the same 5 to 15 minute band. No new VM results yet.

The independent reviewer /root/review (gpt-6.2-sol xhigh) found one
Important issue in the risk lane on initial 035b88f00. The timeout
could wait indefinitely for the child to exit before logging. Accepted.
Moved the error callback ahead of termination, kept the child lock and
worker, guarded against a second failure. A stalled-writer regression
exposed that the two batches could already be occupied by start and
result. Allow a third batch only for one cleanup warning. Updated
docs/os/oomd.md, the operator reference, and added queue and blocked
reap coverage. Folded into 213ee366e, replacing unpublished 035b88f00.
No migrations or repeated change streams. Hooks and six-file RuboCop
passed, all 219 oomd tests passed and the 30 affected cases passed again
with the previously failing seed 60383. Unchanged Rust output
zwz17kbpv9pi4nq6p3xn4kzkg21ncxff-rtnl-hold-1.0.0, confirmed through
the flake. Updated portal comparison verified. Review the additional
queue behavior under the same general, architecture, proportionality
and risk criteria before running loaded guests. All other acceptance
criteria and non-goals are unchanged. Keep the rollout record here.

The same reviewer checked the complete 35bd70de..213ee366 range and
the additional queue exception with no outstanding findings. No obsolete
approaches, repeated update streams or migrations. The operator guides
and test README preserve the contract. Backpressure can still delay
log delivery. No coordination of running nodes required. The matched
collector and daemon are needed for the full fix. Both standalone and
integrated rollback use the prior channel pin.

OS feature publication confirmed at 213ee366efba14ed64f220c2ed15016f8632c60a.
No competing CI was running. Retain the five GitHub actions on this
revision, all attempt 1, for the new regression and updated baseline.
The branch includes staging's previously merged retirement of the 6.12.118
catalog entry. New checks are [CI](https://github.com/vpsfreecz/vpsadminos/actions/runs/51010650060),
livepatch 51010650099, kernels 51010650144, RuboCop 51010650143,
RSpec 51010650325. No runtime monitoring tool available. Local package
and loaded guest tests use /root/overload_package and /root/overload_vm
respectively, gpt-6-luna low from n8j73jgpzpv239kjmblp2bnis9j92xjl,
catalog 150d39be, full access, utility dw_13fd26dc979c8f42bf9223b9d8c4bbd758ec35dac3231f43.

The staging pin 31947ed4ca6129d6a3c7c8f1f5225725426897ba is the only
commit after 6960945b1ef1840d2502d8c00214291cacc1d575 on the registered
configuration branch. Generated with confctl inputs channel set --commit
staging vpsadminos 213ee366efba14ed64f220c2ed15016f8632c60a.
The input graph changed only at vpsadminosStaging revision, NAR hash and
timestamp. Hooks passed with the generated changelog width warning.
Same independent reviewer, all four lanes due to rollout risk, covered
the complete range. No findings, superseded or repeated updates or
migrations. The OS guides cover changed behavior, configuration README
covers builds. The previous pin is merged history. Unchanged staging
kernel selector. Verified portal comparison and remote feature ref.
No configuration workflow was triggered.

With the verification utility on the loaded guests, lead checked the
service builds. The targeted stg-overload.nix evaluation accepted all
544 assertions on each staging machine and 541 on node19.prg. Evaluated
production service unchanged. Both staging run scripts select the
same daemon and JSON configuration. The three packaged Ruby files match
the OS commit in the actual gem in the wrapper closure. The selected
collector matches the Nix package byte for byte. Both --help checks pass.
The only JSON change from the deployed config is the collector store
path. Load protection stays on and RTNL action policy stays off. See
overload-svc.log and staging-oomd-overload.json. Verified the temporary
roots gcroots/overload1 (zwz17kbp), overload-svc (rgzyv48a), and
overload-svc-1 (pmsyrlh4). Prepared detached merge-vpsadminos and
merge-vpsfree-cz-configuration under the initiative worktrees. Checked
the matching Gemfiles, bundles and hooks before obtaining any claims.

The full confctl build selected exactly the two staging nodes. First
invocation got EOF at confirmation. With build confirmation, the image
evaluation stopped at missing /secrets/nodes/initrd/ssh_host_ed25519_key.
The paired RSA key is absent too. Neither the common netboot module nor
the selected stable kernel changed. The service builds and assertions
above cover the change. Verify the whole image in the deployment
environment. No substitutes for the missing keys and no activation.

Local roots on aitherdev for the overload tests. Release the package
and service links after comparing the generated settings and packaged
source. Retain the runner and /tmp/os-test-runner/os-test-rtnl-hold-e2fed9bf
until the two guests stop and results are recorded.

- gcroots/overload1 → /nix/store/zwz17kbpv9pi4nq6p3xn4kzkg21ncxff-rtnl-hold-1.0.0
- gcroots/overload-svc → /nix/store/rgzyv48a3fmx6r17jnalmh6r576hvb54-osctl-oomd-26.11.0
- gcroots/overload-svc-1 → /nix/store/pmsyrlh4sgr094q1qqh93d8wwapfk1x7-osctl-oomd-config.json
- vpsadminos/result/test-runner → /nix/store/3b7cr17pgq4kkyfxifs5gcq2c4y3l2ls-test-runner

The local ./test-runner.sh test 'rtnl-hold#*' run passed all eight
examples on 213ee366e in 819.32 s. Hybrid 354.13 s, unified 343.03 s.
See [delayed reports](benchmark.md#delayed-reports) and overload-vm.log.
Verified guest exits, disk destruction, no mounts, free lock, no open
references, test result and matching config, then removed the completed
runner directory and runner link. Released the three package roots above
once the focused verification finished. Kept only compact JSON samples,
logs and the existing developer bundles. No running service or kernel build.

GitHub kernel build, livepatch, RSpec and RuboCop succeeded on attempt 1.
The native CI watcher /root/overload_ci on the same installed utility
could not read its assignment. No operation started there. The lead took
over bounded observation of CI 51010650060 attempt 1 directly, checking
the exact SHA. No duplicate workflow or rerun.

## Scheduled OS input update

The upstream staging branch advanced at the daily update. Commit
797360a3ef097e4f989eaa2e6cc322402289426b updates only nixpkgs and
nixpkgsContainerStable from 278fc0985 to 1fbe61b5b. The rebased OS head
fd0b5d58a9f9a97dc168c6d71bde8816a269a31e has a single commit,
the same 11-file diff as 213ee366e. Git range-diff shows equality and
the stable patch ID is 68d257dfa70562fa9cc7ea8cdb955f20250c129c.
No conflict or scope change. The December 22 approval still applies.
No new migrations or repeated update streams. The same operator docs
and test README apply. The obsolete detached OS target was removed.
Quick checks on fd0b5d58a passed. RuboCop, 219 oomd examples, rustfmt,
Python compilation and the Rust package at the identical derivation
lf2lwjn9fzyk26z55dabzbv62xvflmyz, output zwz17kbpv9pi4nq6p3xn4kzkg21ncxff
now under gcroots/rebased. Redo the guest run and CI on current inputs.
Regenerate a single configuration commit from the merged pin.

Final independent review by /root/review, gpt-6.2-sol xhigh, all four
lanes on both complete ranges, found no issues. The OS range is
797360a3..fd0b5d58a. The configuration range is 6960945b..a62f97d6,
one confctl commit a62f97d6b9c26ca9a38dd28d97b27bb4f843bcc7 in place
of 31947ed4. It changes vpsadminosStaging to the rebased OS head plus
the upstream container input nixpkgsContainerStable_4 only. Each change
was limited to the exact expected revision, timestamp and hash. Follows
paths intact. No obsolete commits, repeated streams or migrations.
Generated changelog left intact. No new behavior or documentation.
Both portal comparisons verified. Feature refs updated with explicit
leases on previous unmerged tips. Neither default was rewritten.

Final staging checks passed with the same package and run script inputs.
All 544/544/541 assertions passed. The two staging service builds, both
CLI checks, packaged Ruby sources, collector and configuration match
the verified outputs above exactly. Production control unchanged.
The host-specific netboot key requirement still blocks full local images.
No new config workflow. Replaced the OS merge target after the baseline
change. The registered worktrees and the detached targets are clean.

The superseded OS workflow 51010650060 completed the build, then
its suite was cancelled after 71 minutes in favor of the replacement
with changed inputs on the same limited runner pool. Confirmed cancellation
after the replacement started. Superseded coverage is not final evidence.
Current [CI](https://github.com/vpsfreecz/vpsadminos/actions/runs/51028509802)
and checks 51028509958, 51028509992, 51028509966, 51028509999, attempt 1
on fd0b5d58a. Rebased VM watcher /root/rebased_vm on the same
package/utility could not receive its assignment. It launched no commands.
The lead took over verification. Temporary roots gcroots/rebased,
gcroots/final-svc and gcroots/final-svc-1 point at the same three outputs
as overload1, overload-svc and overload-svc-1 respectively. The new
runner link points at /nix/store/0dk8pj5i7gx989gwsh24nrzjj4igldm7-test-runner.
Same guest directory and release conditions as the first run.

On fd0b5d58a the first local VM run passed hybrid in 368.37 s.
Unified passed ownership, load and automatic capture. Both delayed
reports arrived at 38.074 and 38.043 s with 12 waiter holds, a later
holder of 2.592 and 2.577 s respectively, no drops or policy actions.
The separate real container case hit the outer guest shell timeout
in the unified guest at 113.24 seconds. OsVm reserves seven seconds of
the 120-second command for protocol and termination. The guest returned
timeout status 124, no stdout. Failure diagnostics show 92 seconds
to reach RUNNING before any collector launch, STOPPED by 11:14:45 and
container deletion at the 11:14:48 deadline. No kernel warnings.
The underlying cause of slow setup is unknown. A timeout during fixture
cleanup cannot prove the assertion result. Preserve rebased-ct-timeout.log,
rebased-vm.log and per-guest JSON, then rerun the unified script against
the same commit and deadlines. Guest exit, native disk destruction and
lock release verified before removing the failed guest directory.

The same-image unified rerun on fd0b5d58a passed all four cases with
unchanged timeouts. The real container case took 37.09 s, full script
382.51 s. The report arrived 38.125 s after the start with a 2.563 s
holder and 12 waiter holds totalling 129,975 ns. No drops. The loaded
case passed all 115,392 traced requests per guest per run, including
the first unified run. See unified-recheck.log, recheck-auto-2.json
and recheck-bench-2.json. Runner stayed on the same
p0k2s4vps395qhqrabkpbr3klxmgmb7y guest configuration. Released the
verified local roots and guest data after exit and evidence capture.

On fd0b5d58a RuboCop 51028509992, RSpec 51028509999, the kernel
matrix 51028509966 and the main CI build 157546273477 passed.
[Livepatch attempt 1](https://github.com/vpsfreecz/vpsadminos/actions/runs/51028509958/attempts/1)
had three failed Intel transitions. Reviewed the failed step logs, VM
test-runner diagnostics and consoles. All three ran sequentially on
gh-runner5, with two passing lifecycle jobs interleaved. At 30 s
each kernel still reported transition 1. Each transition eventually
completed, with no kernel panic or lockup message.

| Job | Case | Observed command time | Observed transition | Artifact |
|---|---|---|---|---|
| 157550741406 | 6.12.113.7 aged, insmod .4 | 55 s | 54.9 s | [17536366618](https://github.com/vpsfreecz/vpsadminos/actions/runs/51028509958/artifacts/17536366618) |
| 157550741978 | 6.12.120.1 aged, insmod | 60 s | 73.1 s | [17537910366](https://github.com/vpsfreecz/vpsadminos/actions/runs/51028509958/artifacts/17537910366) |
| 157550742357 | 6.12.48.1 busy, disable | 60 s | 65.2 s | [17538615168](https://github.com/vpsfreecz/vpsadminos/actions/runs/51028509958/artifacts/17538615168) |

Aggregate 157603742033 rejected the missing receipts. Slow convergence
exhausted the VM command budgets. Its cause on that runner is unknown.
These fixtures don't enable the RTNL collector. This patch changes no
kernel, module, livepatch code or test in that workflow. Rerun the whole
livepatch workflow unchanged on the same SHA, as the plan, captures and
receipts are scoped to a single run attempt. Keep the main CI run.

[Livepatch attempt 2](https://github.com/vpsfreecz/vpsadminos/actions/runs/51028509958/attempts/2)
on the same SHA, observed by /root/qualification, installed Luna low
utility. Job [157613728475](https://github.com/vpsfreecz/vpsadminos/actions/runs/51028509958/job/157613728475)
on gh-runner5, 6.12.120.1 Intel busy,
[artifact 17542758376](https://github.com/vpsfreecz/vpsadminos/actions/runs/51028509958/artifacts/17542758376).
Runner status 0, patching in 46.35 s and unpatching in 13.88 s.
The log validator rejected a single 79,828-character JSON diagnostic
line. Its livepatch.*error alternative matches the diagnostic heading
and missing error.cpu file on that same line. It also matches the
failed module signature check in the snapshot. No lockup, stall,
kernel warning or panic was found. The failed run is not evidence
of successful livepatch qualification. No validator or CI changes.

Checked relevance using the workflow's
[plan artifact](https://github.com/vpsfreecz/vpsadminos/actions/runs/51028509958/artifacts/17542462920).
The push range 213ee366e..fd0b5d58a contained only flake.lock, the
scheduled update already on staging. That path selected all 44 rows.
None of the 11 files in the actual 797360a3..fd0b5d58a merge match
the workflow push filters. Replayed tools/livepatch/discover.sh with
the same full plan and the actual merge diff in the Nix shell. Zero
affected targets and zero rows. The configuration patch changes no
livepatch selector. The staging branch has no required livepatch status.
Treat this workflow as a separate upstream issue, finish observing it
and do not retry again. Require the ordinary OS CI, changed services,
loaded guests, quick checks, kernel build and independent review.

Before integration the user chose “Merge both now and let the full OS
suite finish in the background” on December 22. This supersedes waiting
for CI, including the unrelated livepatch workflow. No deployment.
Re-fetched both targets and confirmed the reviewed, clean, one-commit
ranges 797360a3..fd0b5d58a and 6960945b..a62f97d6. Checked their final
diffs, patch ID, lock values and both refreshed portal comparisons.
Same exact heads as independent review. No obsolete commits, repeated
updates or migrations. Sole upstream transitive change matches OS lock.

## Overload integration

Fast-forwarded with normal hooks and SSH and verified each remote before
releasing ownership. OS staging fd0b5d58a9f9a97dc168c6d71bde8816a269a31e,
claim 81fac17e-92b8-423b-822f-7a2078f6d4fa. Configuration master
a62f97d6b9c26ca9a38dd28d97b27bb4f843bcc7, claim
28b7cd05-6ec1-43e5-867a-b1f59d41c4a7. Both released. Before acquisition
the coordinator inherited the OS shell's incompatible Ruby extension.
Confirmed no ownership or mutation, then isolated the CLI from those gem
variables. Removed the two clean detached targets, retained both clean
registered branches. Production unchanged. No deployment. Ended local
observers only. Remote CI continues independently, no green claim.

The user identified gh-runner5 as a guest on node1.stg. No causal proof
of scheduling delay. Replaying validate-generic-result.sh's exact expression
on 17542758376 gave one hit on the JSON diagnostic alone. Its prefix through
error.cpu already reproduces it. No hit on the decoded individual lines,
remaining semantic log or guest shell. The VM command took 46.45 s.
[Retry job 157613728261](https://github.com/vpsfreecz/vpsadminos/actions/runs/51028509958/job/157613728261)
on that same runner, [artifact 17542869010](https://github.com/vpsfreecz/vpsadminos/actions/runs/51028509958/artifacts/17542869010),
timed out inserting 6.12.113.7 at 60.014 s with no completion in the log.
In livepatch-set.nix a 30 s observer runs independently. Most mutations
have a 60 s deadline. OsVm reserves 5 s for the protocol and 2 s
for termination. The guest timeout starts terminating at about 53 s.
The first attempt's 55 s observation is elapsed time, not a configured
55 s command limit. Possible separate follow-up is line-aware validation
and a longer bounded mutation timeout with the early evidence retained.
No changes to livepatch testing here.

## Livepatch test review

Complete vpsadminos range fd0b5d58a..a1b5448efaf0e9c364b829cc78d364d57146edf6.
Two independent fixes with their own tests. 0aaee0c86 decodes observer
records for the semantic noise gate. a1b5448ef sets the generic successful
mutation budget to 180 seconds. Both supersede no unmerged work.
Intermediate temporary-file cleanup and a bash compgen portability fix
are folded into the validator commit. No migrations, deployment changes,
producer or public contract changes, repeated updates or dependency pins.
Hook checks passed with one TextWidth warning on the second subject.
Scheduling cost stays at default 10. Normal command duration and resources
unchanged. One VM test took 118.27 s in attempt 2, 51028509958 on fd0b5d58a.
A single unaccepted busy row cannot classify the whole parent.

Quick checks passed. Shell syntax, Nix parse, nixfmt, RuboCop, extracted
generic-safety and reverse methods, 36 vpsadminos_failure_logs examples
via nix develop .#test-runner. Replayed runner5 job 157613728475 with its
actual plan and capture. The old validator rejected the VM success, the
new one accepted it, inputs unchanged. It refused nested livepatch failure
and warning, malformed JSON and a null diagnostic with no leftover files.
Maintainer documentation on separate waits and diagnostic interpretation
belongs in docs/os/testing.md under numbered livepatch qualification.
The release process and runtime interfaces are unchanged. Risks are
false passes and implicit timeout changes, medium in CI only. No roster,
standalone catalog reviewer gpt-6.2-sol xhigh for this independent area.

The livepatch qualification dry run and nix eval on unchanged fd0b5d58a
failed in the manager fixture at default.nix line 137. Nixpkgs 26.11
lacks hostPlatform.linux-kernel. A small synthetic fixture adjustment
is needed for the changed generic-safety test to run. No production change.

The independent review now covers the entire three-commit range from
fd0b5d58a9f9a97dc168c6d71bde8816a269a31e to
4494395f831c4cbffc85f085b8568679cff33717. The last commit is a
one-line fixture repair only, with no change to compatibility,
deployment or test intent. The previous packet, all four lanes and
no-migrations, no dependency stream conclusions apply to the full range.
The head is clean. Hook checks, diff check and dry run passed, confirmed
nix eval of the locked qualification derivation at
p9kwrs50aa6a5qkifb9pay426xvx6q5z-livepatch-qualification-check.drv.
Both endpoints of the updated portal comparison have been verified.

Independent review by /root/livepatch_review, gpt-6.2-sol xhigh, all
four lanes for fd0b5d58a..4494395f8, no Blocking or Important issues,
no obsolete commits, repeated streams or migrations. Both advisories
resolved in their original commits before publication. Mention missed
and skipped snapshots, install cleanup traps before mktemp, shorten the
second subject. Range-diff, focused inspection and replay with simulated
second and third allocation failures verified cleanup and unchanged
positive and negative results. No new behavior requiring another lane.
Final series 1e291bd7e, 6a1086bf1, ef4cc217e1b7691e24986eac64b4f8b832742019.
Verified the clean branch and portal comparison. Detached target at
fd0b5d58a with the same signed hook configuration and matching bundle.
The earlier livepatch campaign already failed twice. Publishing the
fix on the same feature ref may supersede its remaining rows through
GitHub concurrency. The previous ordinary OS suites stay independent.
Use current livepatch results for the slow-transition changes. Check
the Nix qualification with a single temporary out-link lp-check-result
and retain the log for diagnosis. Release the link on evidence capture.

Published ef4cc217e after verifying hook configuration against staging
and signing in the feature environment. The initial pre-push refusal
made no remote change. New workflow attempt 1 is
[51056270483](https://github.com/vpsfreecz/vpsadminos/actions/runs/51056270483).
Other attempt 1 IDs are RuboCop 51056270267, RSpec 51056270410,
kernel build 51056270436 and ordinary CI 51056270692. The old
51028509958 attempt 2 had two failures and six cancellations during
workflow replacement. No old rows are counted toward the new result.
Runtime registration unavailable. Both utilities launched on installed
n8j73jgpzpv239kjmblp2bnis9j92xjl catalog 150d39be, full access,
dw_13fd26dc979c8f42bf9223b9d8c4bbd758ec35dac3231f43, gpt-6-luna low.
/root/lpnix could not read assignment, no command launched. Lead
started and monitored the Nix check. /root/lpci observes the exact
new livepatch run. Keep generic qualification logs for result checks.

On ef4cc217e the local qualification derivation v6rda8xps2qa9yv0i1ins8w1gnnhzqgl
reached the manager suite. 120 task and 4 config cases passed. One
of 75 manager cases failed, test_later_configured_and_unknown_row_io_failures_keep_partial_json.
Python 3.14.10 Path.is_file converts permission errors to False. The
chmod fixture produced an unreadable retained row [1,2,3], where the
test expected the row-level collection exception path [1,3]. Confirmed
the pinned interpreter behavior. Change only the manager unit fixture
to raise the intended PermissionError at the exact state file for both
configured and unknown rows. Retain all original output assertions and
the real neighboring unreadable-field test. No production code change.
/root/lpci ended incomplete while the run was pending with no jobs.

### Final reviewer follow-up
Reviewed the complete committed range fd0b5d58a..85bcbf8a465c9bed5e25d93fdff05c8b358febfc
under the same mandatory review skill and lanes as before. Same goals and
scope as the packet above with one independent test fix, no migrations
or repeated updates. Series 1e291bd7e validator, 6a1086bf1 180 s commands,
ef4cc217e Nix evaluation and 85bcbf8a4 permission fixture. The latter
has no operational effect and no need for product documentation.
Quick Nix subset exercised the actual two inventory cases, 120 task
and 4 config tests, all passed. Hooks, clean checkout, diff and refreshed
portal comparison verified. Full Nix and dedicated VM qualification next.

Independent /root/livepatch_review, gpt-6.2-sol xhigh confirmed all
four lanes for fd0b5d58a..85bcbf8a, no issues, earlier advisories resolved,
no obsolete commits, repeated streams or migrations. Previous workflow
51056270483 was still pending with zero jobs. 51056270436 had fifteen
kernel jobs queued and 51056270692 had only its OS build in progress.
Use new branch CI for the final revision. Cancel redundant self-hosted
work on ef4cc217e once replaced. Leave the RTNL workflows alone.


### Livepatch verification on 85bcbf8a4

The branch at 85bcbf8a465c9bed5e25d93fdff05c8b358febfc is published.
GitHub attempt 1 started [livepatch qualification](https://github.com/vpsfreecz/vpsadminos/actions/runs/51058897369)
on runner3. Kernel build 51058897363 and ordinary CI 51058897364 are
independent. RuboCop and RSpec succeeded on ef4cc217e and the only
subsequent change was a Python unit test. On ef4cc217e the pending
qualification was superseded and the lead canceled redundant kernel
and ordinary CI runs to avoid runner contention. All three are confirmed
canceled. No default branch runs or earlier RTNL suites canceled by the lead.
The fresh /root/lp_verify utility could not read the assignment and ran
no commands. No runtime registration or native continuation was available.
The lead monitors the exact livepatch run and local Nix derivation
w8zg0cc36dh805y67hvbb64a6r41zlmg-livepatch-qualification-check.drv
in this turn.


### Additional review of the multi-set test fixture

The Nix build on 85bcbf8a4 passed 120 task, 4 configuration and
75 manager tests. The generic safety matrix then failed at target-second.
Reproduced on the unchanged staging checkout fd0b5d58a. Both context
selectors reject the fixture where the synthetic 6.12.48 set retained
the 6.12.113 target requirements of the original set. Kept the selectors
unchanged. Set the kernel version on the copy and use the exact former
mismatch in a new rejection case for both selectors. The complete generic
safety script passed directly with the derivation's pinned inputs. Syntax,
hooks, git diff --check and the primary portal comparison passed.

The independent reviewer /root/livepatch_review should inspect the
affected tests and full history of the committed range
fd0b5d58a9f9a97dc168c6d71bde8816a269a31e..d601e8811c88fb212f325b7e60aca1c13d061498
in worktrees/2026-12-20-rtnl-hold-accounting/vpsadminos. The previous
review packet and scope apply. Only two new test lines in generic-safety.sh
on top of the four reviewed commits. Independent baseline fixture issue
with no migration, deployment, pin, documentation or runtime effects.


### Livepatch verification on d601e8811

The same independent reviewer passed the affected tests and full
fd0b5d58a..d601e8811 range with no findings, no obsolete commits or
migrations and no repeated streams or pins. Hook warning on the initial
fixture subject resolved before review. No changed tree in the amendment.
Final head d601e8811c88fb212f325b7e60aca1c13d061498 confirmed over SSH.
Published the final revision after review. The only change since 85bcbf8a4
is the two-line unit fixture repair. Livepatch qualification selects all
retained VM sets on both pushes. Prior work had reached only discovery.
The new [run](https://github.com/vpsfreecz/vpsadminos/actions/runs/51061989141)
is attempt 1 of workflow 418457006. The independent ordinary CI run is
51061988852, attempt 1. RTNL CI 51028509802 on fd0b5d58a passed.

The preceding livepatch run 51058897369 was canceled through GitHub concurrency.
The aggregate job 157660397621 failed because cancellation left no results
directory. Verified via its log and sole plan artifact 17547616281.
No VM row started. Confirmed cancellation of duplicate branch CI 51058897364
and kernel matrix 51058897363. The only changes under os since the successful
kernel run 51028509966 were synthetic manager tests, with no change to kernel,
recipes, modules or build dependencies. Staging CI is independent.

Local verification utility /root/lp_fixture_nix ran the full qualification
on the selected package and utility settings above. Its conflicting status
reports described stderr from intentional negative cases. Verified the
realized baqk9klw5h51zsjc90jdqifl47qy96am-livepatch-qualification-check.drv
and vgh1ydrr6fvp1lis741nij94zg6sxp5q output via nix-store --check-validity
and nix build --offline --no-link --print-out-paths on the same clean
checkout, exit 0. No second build. Output files confirm tool closure,
capture verifier, both context selectors, workload failure, timeout and
cleanup matrices, reverse, profile and safety validator all passed.


The local check root was unlinked after evidence capture. The lead used
minimal-output parent monitoring on run 51061989141 attempt 1 after
the runtime monitor was unavailable and the previous delegated CI
observation ended incomplete. The [plan](https://github.com/vpsfreecz/vpsadminos/actions/runs/51061989141/artifacts/17546889584)
for d601e8811 selects 44 cases, 24 profile and platform combinations
plus 20 targeted cases. Both 6.12.48.1 aged cases require a 1,800 s
dwell, the other four aged cases require 300 s.

Runner5 passed the [6.12.113.7 Intel busy test](https://github.com/vpsfreecz/vpsadminos/actions/runs/51061989141/job/157665802016).
The [result](https://github.com/vpsfreecz/vpsadminos/actions/runs/51061989141/artifacts/17549551525)
contains a 46.47 s disable of the 6.12.113.1 member. The exact old noise
expression from fd0b5d58a matched once in the entire semantic log and
once in the 82,297-byte diagnostic, which included error.cpu. The same
expression matched zero lines after decoding the JSON. The new validator
accepted the complete VM evidence. Runner5 also passed the 30-minute
6.12.48.1 Intel aged case 157665802581. All Intel jobs passed. The
ordinary OS build succeeded. Its full test suite is independent.


### Livepatch integration

At 15:22 CET the dedicated workflow on d601e8811c88fb212f325b7e60aca1c13d061498
completed successfully on attempt 1. Exactly 44 successful rows, discovery,
capture and [aggregation](https://github.com/vpsfreecz/vpsadminos/actions/runs/51061989141/job/157724709671)
passed. The optional target-specific ordinary CI job was skipped by the
workflow. See [accepted results](https://github.com/vpsfreecz/vpsadminos/actions/runs/51061989141/artifacts/17555917408).
Reviewed timings from every busy and aged profile. Only the single
46.47 s disable above emitted a slow-command diagnostic. The 75 s
command is covered by the synthetic regression. No observed transition
beyond 60 s in those diagnostics in this run.

Rechecked complete history and final diff on fresh staging
fd0b5d58a9f9a97dc168c6d71bde8816a269a31e to
d601e8811c88fb212f325b7e60aca1c13d061498. Same reviewed five commits,
eight files, 99 insertions and 48 deletions. Distinct test fixes, no
superseded commits, no dependency streams, no migrations. No rebase or
new release needed. Captured and confirmed the portal pair. The user's
December 22 direction above covers this vpsadminos staging merge only.
Temporary target worktrees/2026-12-20-rtnl-hold-accounting/merge-vpsadminos.


Fast-forwarded vpsadminos staging from fd0b5d58a to
d601e8811c88fb212f325b7e60aca1c13d061498 at 15:23 CET via the detached
target and a non-force SSH push. Verified remote staging and the retained
feature ref both at the reviewed head, before and after releasing
d72e0dab-a78e-44ad-b24e-95fe37e5cc26. The registered configuration
branch and remote master remain at a62f97d6b9c26ca9a38dd28d97b27bb4f843bcc7.
No configuration update or deployment. Both feature worktrees clean,
temporary target removed, all downloaded ZIPs and replay copies released.
No active local observations. At handoff the [ordinary OS suite](https://github.com/vpsfreecz/vpsadminos/actions/runs/51061988852)
and the [staging runs](https://github.com/vpsfreecz/vpsadminos/actions?query=branch%3Astaging)
continue independently on GitHub per user direction. This change only
affects qualification. It does not explain the underlying slow transitions
or change livepatch behavior on nodes.


## Production and daily workflow evidence

The nightly [job](https://github.com/vpsfreecz/vpsfree-cz-configuration/actions/runs/51051555756/job/157624704001)
at a62f97d6 failed in the Codex step on 0.172.0 to 0.179.0, status 3,
no artifacts. The older failure 49152978134 has the same four removed
paths. Upstream [b8e0e208](https://github.com/numtide/llm-agents.nix/commit/b8e0e208225e44165451d0f72f1a485f0b082dea)
dropped treefmt-nix on December 1, including its bun2nix alias and two
nixpkgs paths. The locked confctl guard correctly refused. The sibling
llm-agents channel is distinct from the runtime-owned Codex input.
The current staging channel has fd0b5d58a, tested on both staging hosts.
Full OS CI 51028509802 and 51051420515 passed for this revision.
The newer upstream d601e8811 only changed qualification, tests and docs.
Livepatch CI passed. General CI 51081369635 and 51061988852 failed
in cgroup CPU and memory view and switch-to-configuration respectively.
Keep production at the exact green node-tested revision.


### Production configuration and daily workflow review

Review in worktrees/2026-12-20-rtnl-hold-accounting/vpsfree-cz-configuration.
Complete base a62f97d6b9c26ca9a38dd28d97b27bb4f843bcc7 to head
65be458e6bb5422e2bda69fa44924a40bc4ec571. Inspect full git log and
diff, 4 files +8/-41. The user asked for production vpsAdminOS and RTNL
diagnostics on all nodes, then the daily update repair. Both approved
for master subject to verification. No activation or manual push of daily
updates. This is a new configuration and automation deliverable. No retained
team. High risk because of node behavior and automatic publishing, use
standalone catalog Sol xhigh and all four mandatory review lanes.

- 0969335b is the single confctl production OS pin to fd0b5d58a. Staging
  and production now have equal OS and host and nested container Nixpkgs
  identities. Exact generated lock changes are only vpsadminosProduction
  and nixpkgsContainerStable_3. No other updates, obsolete history,
  repeated pins or migrations. The removed kernel 6.12.118 was already
  retired upstream and has no cluster selector. No change to stable kernel.
- b85b7aee moves the enable flag from staging to the shared configuration,
  including the storage host through storage.nix. Preserve all policy
  options, thresholds, broad holder reports and the disabled restart gate.
- 65be458e removes the unused Codex-driven update only and updates the
  supported Ubuntu Nix action. Check the upstream removal and consumer
  evidence above. Do not remove the sibling channel or update Codex.
  Official release checks on December 22 confirm checkout v7.0.1, cache
  v6.1.0, install-nix-action v32.1.1 at the selected major refs.

Quick checks passed. Hook Nixfmt and commit messages, only the expected
generated message width warning. Git diff --check, nixfmt, actionlint
1.7.12, nested Bash syntax, input graph and unchanged workflow guards,
confctl inventory of 13 nodes, refreshed comparison verified in the portal.
The vpsAdminOS operator guide docs/os/oomd.md owns existing diagnostic
behavior, skills/update-aitherdev-codex/SKILL.md owns runtime selection.
No new end-user interface or new operator tasks. Configuration and workflow
sources own the selection and job. Rollout and test evidence here only.
Next verify node assertions/services, attempt confctl build and rehearse
the workflow locally without external pushes. Full image builds are
expected to need deployment secrets here.


The branch is published and verified at 65be458e6bb5422e2bda69fa44924a40bc4ec571.
Independent /root/prodreview gpt-6.2-sol xhigh cleared all four lanes on
a62f97d6..65be458e. No findings, superseded commits, repeated streams or
migrations. Documentation ownership confirmed. The working tree has no
ignored runtime map. Mon1 node_uname_info at 21:27 CET reported all 13
nodes on 6.12.113.7, 6.12.120.1, 6.12.48.1 or 6.12.122. All four base
kernels are in the fd0b5d58a catalog. Deployment's confctl hook refreshes
the runtime map before live operations.

On aitherdev the disposable merge-vpsfree-cz-configuration target
under the worktree group is detached at a62f97d6. Recovered initial
post-checkout missing gems by copying the matching local bundle,
checking dependencies and rerunning the signed hook in nix develop.
The separate SSH clone daily-rehearsal at 65be458e has no tracked
output for delivery. It is the only checkout for the scheduled test
commits. Use prod-daily-tmp/daily-update-dev-shell and gcroots/prod-svc*
under this initiative as local Nix roots while validating. Remove
those links and temporary checkouts after verification and integration.
No machine claim or deployment.

### All-node verification on 65be458e

The prodverify utility owns the local batch on aitherdev. Services
passed. nix eval --impure --json --file prod-assert.nix evaluated the
confctl plans and node modules on fd0b5d58a. All 7,048 assertions passed
across 11 production and 2 staging nodes (7 unified, 6 hybrid), including
backuper2. The lead also repeated this with a temporary kernel map from
node_uname_info. All 7,048 passed again. Default 6.12.123 and running
kernels (10 on 6.12.113, one each 6.12.120, 6.12.122 and 6.12.48)
gave identical service and policy results in prod-assert.json and
prod-runtime.json. No checkout or deployment map change.

Built both distinct service dependencies and verified registered roots
on the local Nix store. gcroots/prod-svc points to
/nix/store/rgzyv48a3fmx6r17jnalmh6r576hvb54-osctl-oomd-26.11.0
and gcroots/prod-svc-1 to
/nix/store/pmsyrlh4sgr094q1qqh93d8wwapfk1x7-osctl-oomd-config.json.
The rendered JSON points to an executable rtnl-hold 1.0.0. Three
consecutive slow probes or a 5 s pending probe trigger a 30 s report
for all holders with 300 s cooldown. The RTNL restart gate is off and
the existing load policy is on. See prod-node-verify.log. The full
confctl build --yes 'cz.vpsfree/nodes/*' selected all nodes but stopped
at node5.brq needing /secrets/nodes/initrd/ssh_host_ed25519_key.
See prod-build.log. No synthetic keys, local kernel build or activation.
The daily-update-dev-shell profile in prod-daily-tmp protects
/nix/store/6zc9ddpjsmih9bizjvr5ksv1d72ay7w0-nix-shell-env for the
workflow rehearsal. Release the roots after verification and integration.

### Daily rehearsal and pre-merge decision

The native prodverify utility (Luna low) finished prod-batch.sh on
December 22. Overall exit 1 solely from the missing initrd key above.
The daily rehearsal exited 0 at 22:01 CET. In the independent SSH clone,
prod-daily.sh ran the five shell steps from the committed workflow with
an existing per-user GC root directory and the push replaced by a marker.
All three forward-only updates and the final baseline-to-HEAD guard
passed. The packages updated with signed hooks, 194 examples passed,
39 files passed RuboCop and the dependency audit was clean. See
prod-daily.log, prod-batch-status.log. The six local rehearsal commits
through a0139c80 are disposable. No dispatch, GitHub cache or push test.

Immediately before integration the lead checked all three commits and
the entire four-file diff against the independent review. Exact remote
master a62f97d6b9c26ca9a38dd28d97b27bb4f843bcc7, published branch and
registered HEAD 65be458e6bb5422e2bda69fa44924a40bc4ec571. Clean trees,
one production pin, flag move and workflow fix. No superseded history,
repeated streams, migrations or changes since review. Verified portal
comparison endpoints and the unchanged workflow guards and lock scope.
Both master approvals recorded above apply. The image build limit is
confined to deployment secrets. The service builds and both evaluations
provide coverage for this configuration change. No activation.

### Production integration

On December 22 at 22:04 CET the lead fast-forwarded the prepared
configuration target from a62f97d6 to 65be458e, checked the hook output,
pushed over SSH and verified master and the published branch at
65be458e6bb5422e2bda69fa44924a40bc4ec571. Claim
a7c8cef7-ad23-4c88-85e3-2966ae6da5d4 released and status verified.
A fresh fetch proved master again. No GitHub run was created by the
push. Daily update is scheduled or manually dispatched. Its next
scheduled execution is the first hosted check of this change.

Also verified vpsadminos staging and the retained branch at
d601e8811c88fb212f325b7e60aca1c13d061498. Both registered worktrees
are clean. After checking ownership and quiescence, removed the
disposable rehearsal clone and merge worktree, temporary runtime map,
updater scratch, shell profile and both prod-svc roots. Kept the
registered worktrees, refs and compact evidence. No claim, CI wait,
approval, cleanup or deployment remains in scope.
