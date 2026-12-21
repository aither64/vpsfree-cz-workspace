# RTNL capture and verification brief

Owner is the lead. Implement a standalone x86-64 Linux tool in vpsadminos,
packaged in the OS overlay and exposed by the flake. No installation by default.
Run from the host as root in the host cgroup namespace for 1–300 seconds.
One JSON summary after the window, including any hold still active at the
deadline. No file persistence, background observer, HTTP, pins or decisions.
Stop the process to release its links. No osctld call or task enumeration.

## Invariants

* Use libbpf and attach fexit to rtnl_lock, rtnl_lock_killable (zero),
  rtnl_trylock (nonzero), refcount_dec_and_rtnl_lock (true) and fentry to
  __rtnl_unlock. Require all links before enabling capture. Only the global
  mutex serializes these events, independently of CPU migration. Verify
  pid/tgid on release, count discontinuities and discard invalid pairs.
  The measured interval starts after waiting and ends before mutex unlock
  and subsequent cleanup. Wall time includes preemption and secondary waits.
* Snapshot cgroup v2 roots once, only following host-managed osctl/pool.*,
  group.* chains, user.* and ct.*. Key by kernel cgroup ID. Never descend
  into delegated subtrees. Use the distinct root depths to look up the
  acquisition-time ancestor. Bound counts and depth, reject overflow.
  Show host and unmapped separately, never assign new roots by name. Scope
  identity to this window and root ID. No run-identity or causality claim.
* Aggregate count, sum and maximum directly in the kernel. Use fixed storage
  per root, a single active record and monotonic deadline. Attach on demand
  only. No full participant list, unbounded event queue or per-event output.
  Report a pre-existing owner's release as unmatched. An acquisition that
  predates capture is invisible. Exclude unfinished holds from completed sums.
* Main risks are gaps in compiler-visible wrappers, path assumptions,
  delayed scheduling, kernel helper and BTF availability and tracer overhead.
  Target deployed 6.12 and current stable kernels. Unsupported hosts must
  fail visibly. A clean interval cannot prove complete lock coverage.

## Acceptance

Quick checks cover Nix evaluation and tool build, argument bounds, test list,
format and hooks. Review the committed range before long VM integration.
Use the real RTNL test module and stable kernel in an isolated VM. Exercise
success/failure, waited and incomplete holds, two pools, trusted ancestors,
unknown roots, termination and reattachment. Measure loaded on/off intervals
with nested groups, active workers and repeated runs at typical, busy and
burst traffic. Include caller CPU and latency plus separate capture process
cost. Inspect discrepancies instead of asserting noisy performance thresholds.
Use no private fleet identifiers in product tests or docs.

## Fleet coverage adjustment

Current configuration sets six of twelve hypervisors to hybrid cgroups,
including the busiest node. vpsAdminOS also mounts cgroup v2 on hybrid hosts
at the unified subdirectory and osctld creates the hierarchy in each mount.
Use that view for both modes, verify a real running container's membership and
attribution in both guests and refuse missing mounts. No support for pure v1.
Scrape-pair rates sampled every 30s reached 423.6/s. Add 430/s alongside the
sustained 230/s case. Preserve the same inexpensive ancestor helper.

## Correction after independent review

Both 6.12.113 and 6.12.123 inline rtnl_lock into the incident and watchdog
call paths. Probe actual mutex_lock, mutex_lock_killable, mutex_trylock
returns and mutex_unlock entry with the static rtnl_mutex address resolved
from host kallsyms. This covers refcount helpers and avoids double counting.
Filter before any helper or shared write. Other mutex callers now pay a probe
dispatch cost during the window. Measure unrelated seq_file reads with two
busy workers on four CPUs and document this cost. Stop result updates by
clearing the deadline and rejecting captures with an in-flight writer.

## Timing granularity discovered in real guests

vpsAdminOS deliberately rounds BPF ktime reads in non-initial user namespaces
to 5ms by default (os/modules/config/tunables.nix and downstream Linux
65feb0c6fad58). Both real containers acquired the mutex twice and measured
zero total for those short dump calls. Keep the protection intact. Surface
the configured clock quantum and per-row zero durations. For long holds,
sum conservative per-hold lower bounds after subtracting one quantum with
saturation at zero. Do not rank short holds by nominal nanoseconds or infer
precise cutoff timestamps. Test actual container rounding and the lower bound.
