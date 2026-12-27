# Identifying which VPSes contribute to RTNL contention

**Goal** — Identify zero, one or several likely contributors to each
slowdown. RTNL has one holder at a time, but several VPSes can take turns
holding it and together sustain a backlog. Each can matter without ever
ranking first or accounting for a majority. Approximate durations are useful
if the evidence for each contributor survives plausible measurement errors.
A holder can itself be stalled by host scheduling or other kernel work.

**Scope** — Diagnostics only. Keep the existing on-demand 30 s capture,
300 s cooldown, configurable all-holder logging, raw ordering and result
labels initially. Keep oomd scoring, action workers and notifications
independent. No individual VPS investigation, automatic action, kernel
change, merge or deployment in this implementation.

## 1. Measure how stable the group of contributors is

Start offline. Reassemble pages by node, boot, process and capture identity.
Verify page continuity, counts, omitted rows and drop counters. Keep partial
records for diagnostics and flag where the ranking cannot be checked.
Correlate the ordered watchdog stream by node, boot, watchdog epoch, probe
and monotonic time. Missing coverage remains unknown.

For each window, examine all holders. Report each VPS's `min_total_ns`,
count, zero count and share of recorded time. Show the group's combined
share and the remaining activity. Include host and unmapped totals in
the overall denominator and show them separately. Keep open holds apart.
Recorded time can miss real occupancy. A group of waiting processes
can acquire the lock briefly as the queue drains. Neither the number of
waiters nor the number of acquisitions proves responsibility.

Test sensitivity to one falsely long pair for each VPS in turn. Remove
its largest contribution, leave all other rows unchanged and recompute
the shares and candidate set.

```
remaining = min_total_ns - max(0, max_ns - rounding_ns)
```

Distinguish changes in membership from changes in order. If A and B
swap places but both still contribute materially, the diagnosis stands.
If B depends on one hold, flag B separately and retain the evidence for
A. A single long hold may be genuine. This test cannot recover missed
competitors or multiple bad pairs. Never select a fixed number of VPSes
or fill a cumulative quota by adding weak candidates.

Separate three questions in the report.

- Which VPSes contributed materially, individually and together?
- Which holders can be linked in time to slow probes? Existing totals
  alone cannot establish that link.
- Was the original holder already inside the critical section at attachment?
  Its identity can be unknown even if subsequent rankings look stable.

Record how often membership changes, how often only order changes and
how often evidence is insufficient. Compare `observed` and `incomplete` samples. See the
[anonymous baseline](state.md#anonymous-baseline) for the first three windows.

## 2. Add the smallest missing evidence in vpsAdminOS

1. In Rust `rtnl-hold`, read each of the four programs' kernel
   `recursion_misses` before arming and after disarming, while the program
   handles remain open. Log deltas, with unknown for unsupported or failed
   reads. These counts include unrelated mutexes and slight boundary skew.
   Use them to diagnose the tracer. Never deduct them from holder counts
   or reject the whole window solely because they are nonzero.
2. In `hold.bpf.c` record first and last times of observed pairing errors
   by reason, including overwrites. Preserve the existing counts. Compare
   early bursts of missing starts with later losses. Timing suggests a
   backlog or ongoing loss but cannot prove either. Keep the unrelated
   mutex fast path untouched.
3. Add a bounded time breakdown per owner to distinguish activity during
   a stall from work after recovery. Prototype six equal slices for a
   30 s window. Keep counts and conservative time by completion slice,
   and start/end offsets of the longest completed hold. Bound storage
   for all supported window lengths and 1,024 roots. A hold crossing
   slices counts once. Use its interval for overlap, never as repeated
   evidence. Mark edge ambiguity from clock rounding. Open holds remain
   separate and unconfirmed. Compare the five-second resolution with
   actual slow intervals before deciding whether finer detail is useful.
4. Have `osctl-oomd` validate and forward optional fields through its
   existing diagnostic worker and paginated logs. Preserve all rows and
   the existing `max_holders` option, 2 MiB helper limit, 3,072-byte log
   line limit and result publication before detach. Old reports lack the
   new evidence. Keep that distinct from measured zero. Test both version
   combinations, delayed cleanup and failures of optional reads.

No per-process scan, per-lock userspace stream or always-on tracer.
Keep the first ranking analysis offline. Avoid adding a production score
before testing whether the extra data changes the answer.

Group by node, boot, pool and cgroup ID. For each distinct slowdown,
compare each owner's hold time per second and acquisition rate with its
own healthy periods, where available. Assess absolute time, share of
observed contention, recurrence and dependence on one hold independently
for every VPS. A tie can support several contributors. Give each its own
evidence and uncertainty. A large combined share alone cannot implicate
every member. Report diffuse load or insufficient coverage explicitly.
Calibrate materiality from the tests below.

Distinguish alternation within one slowdown from separate slowdowns
with different contributors. Preserve each incident's membership before
looking for recurrence across incidents. Do not count several slices
of one hold as independent evidence.

## 3. Test attribution under load

Use the disposable vpsAdminOS RTNL fixture to record known acquisitions
and release intervals independently of the BPF program. Compare both the
current and proposed methods against that record. Retain the existing
controlled correctness checks and add separate noisy stress trials.

| Scenario | Expected interpretation |
| --- | --- |
| One repeated holder behind slow probes, many more tasks waiting in another cgroup | Identify the holder even if the waiters later acquire more often. |
| Two or more VPSes repeatedly take turns in one stall, with equal or unequal shares | Recover every material contributor even when none holds a majority. Exclude the busy waiters. |
| Contributors change across slowdowns in one capture | Report the correct group per slowdown. Do not carry a previous contributor forward without evidence. |
| A missed pair inflates one row alongside several real contributors | Flag the fragile row while retaining the other contributors. |
| One genuine long hold and a synthetic missed release followed by a missed acquisition in the same thread | Show dependence on one hold. Do not treat either alone as repeated evidence. |
| Many short acquisitions below the 5 ms clock quantum | Compare counts, unadjusted time and zero counts. Report the pattern separately if duration cannot establish responsibility. |
| Holder predates attachment, then a different VPS leads after recovery | Leave the original cause unknown. Retain the later ranking. |
| Host or unmapped work, or diffuse activity across normal VPSes | Avoid naming VPSes solely because they rank highest. |
| Restart, cgroup recreation, migration or open hold at cutoff | Keep cgroup identity at acquisition. Do not merge reused names or charge stale open time. |

Use full preemption, unrelated mutex traffic on shared and separate CPUs,
rounded user namespaces and both cgroup hierarchies. Exercise synthetic
loss deterministically and repeat the real scheduling stressor. Include
quiet and busy profiles, roughly 350 roots, the busiest fleet sizes and
realistic request bursts. Calibrate activity from fleet observations.
35,000 resident tasks matter for host load but do not imply 35,000 active
RTNL callers.

Measure precision and recall per incident against known contributors.
Report added victims, missed contributors, exact group matches and
inconclusive cases separately. Include cases with zero, one and several
contributors. Require the full expected set in clear controlled cases
and no false attribution in victim-only or post-recovery controls.
Evaluate noisy trials on separate runs from those used to tune any rule.
Compare tracing off, current tracer and proposed tracer for setup latency,
caller CPU and p99 latency, unrelated mutex throughput, collector CPU,
map memory, bytes and pages, and impact on the watchdog and oomd loop.
Keep new evidence only where it improves interpretation at acceptable cost.

## 4. Improve coverage only where the data warrants it

Replay the existing triggers and shorter pending thresholds such as 1 s
and 2 s against complete watchdog histories from quiet and busy nodes.
Include the three-slow-response path, measured setup delay, cooldown and
suppressed later events. Compare time spent tracing, log volume and the
number of slow intervals and subsequent acquisitions covered. Starting
earlier can catch repeated holds. It cannot reconstruct an acquisition
that already happened. Extending the tail of the capture cannot do that
either.

If timing remains the main blind spot, evaluate an independent, on-demand
observation of the current RTNL owner during a stall. If missed pairs
materially change who gets identified, compare RTNL-specific kernel instrumentation
with the existing generic mutex probes in a separate experiment. Check all
acquisition paths and cost before proposing a kernel change. Leave these
options deferred while the existing tracer gives useful results.

## Verification and rollout

Implementation belongs in vpsAdminOS. Update the collector and
oomd references alongside the fields. Run Rust tests, oomd specs and log
size and compatibility checks, then independent review and the hybrid and
unified `rtnl-hold#*` VM suite. Verify continued diagnostics under load
and no change in action decisions with identical policy inputs.

After separate approval, try staging first, then a busy node. Compare
anonymous results with the baseline and measure any logger drops. Roll
back with the previous OS pin or disable only RTNL diagnostics. No
synchronized upgrade or persistent schema migration is expected.
A later configuration change would go through vpsfree-cz-configuration.
Any decision to freeze or restart VPSes needs separate policy design
and evidence on misidentification risk.
