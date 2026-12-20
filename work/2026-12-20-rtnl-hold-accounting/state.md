---
lifecycle: active
---

# RTNL hold accounting

Lead owns design and implementation on vpsadminos staging
539d4823c999175b97c429bc9e016999c886d3b9. Next, settle acquisition coverage
and cgroup attribution. No confirmed culprit. Node access revoked, central
monitoring only. No deployment, integration or automatic interventions.

- [x] Reconstruct the failure and compare fleet workloads.
- [ ] Design, implement, document and run quick checks.
- [ ] Commit, capture comparison and independently review.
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
