# Attribute RTNL stalls before automating recovery

Give operators evidence about which workload holds the host-wide network
configuration lock when unrelated containers pile up in D state. First ship
an on-demand diagnostic and measure its cost in vpsadminos. Central Prometheus
and logs are read-only inputs. No further node access or production changes.

## Approach

1. Reconstruct the incident, compare fleet activity and size benchmarks using
   active lock traffic, cgroup cardinality and contention. A freeze coinciding
   with recovery does not prove which tenant caused a stall.
2. Collect time from successful acquisition to release per container and
   separately for host or unresolved owners. Make an in-flight hold observable.
   Keep the default path free of new probes, process scans and metric series.
   Bound diagnostic cost and expose missing data. Compare on/off under load.
3. Later evaluate a local watchdog trigger for short capture windows during
   sustained stalls, with cooldown, logs and a shadow-only decision report.
   Cross-check waiting latency and spread of D state. Scrapes can fail during
   stalls. Validate holder concentration, repeated samples and secondary
   causes such as RCU delays before considering action.
4. Only after prospective validation, consider a separate RTNL intervention
   path in osctl-oomd. Keep memory protection intact. Suppress action for
   uncertain attribution, host work or secondary stalls. Verify container run
   identity, never freeze a task while it holds RTNL, limit to one reversible
   intervention with independent timed thaw, observe recovery, rate limit and
   audit. Consider restart only under a separately approved recurrence policy.
   Stages 3 and 4 need separate decisions and are outside this implementation.

## Compatibility and deployment

Use stable kernel interfaces and existing host cgroups. No kernel changes, new
daemon or downstream pin. Verify support at runtime. Document invocation and
limits alongside the watchdog. Future rollout starts with a manual canary,
comparing CPU, latencies and lost observations. Stop capture to roll back.

## Testing

Run targeted build and static checks, commit and review, then exercise real lock
acquisitions, ownership, contention, cleanup and repeated measurements in an
isolated guest. Compare typical and busy fleet rates, large container counts,
nested groups and bursts beyond the existing histogram's coverage. Report
sample sizes, uncertainty, costs and limits of extrapolation.
