---
lifecycle: active
---

# RTNL hold accounting

Lead owns fleet compatibility and verification on vpsadminos staging
539d4823c999175b97c429bc9e016999c886d3b9. Running VM checks for 64cb4dae4 on hybrid
and unified cgroup attribution. No confirmed culprit. Node access revoked, central
monitoring only. No deployment, integration or automatic interventions.

- [x] Reconstruct the failure and compare fleet workloads.
- [x] Design, implement, document and run quick checks.
- [x] Commit, capture comparison and independently review.
- [ ] Exercise the isolated guest, measure overhead and report limitations.
- [ ] Publish development branch and check CI. Integration needs approval.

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
same-named branch. Overcommit first-checkout trust needs signing in nix develop.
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
host tracing and attribution. All four review lanes next, standalone installed
reviewer because the tracking initiative has no retained lead or roster.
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
