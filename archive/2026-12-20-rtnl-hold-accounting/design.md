# RTNL capture and verification brief

## Production and daily updates

On vpsfree-cz-configuration master a62f97d6, select production's vpsadminos
role via confctl at the exact revision in the staging configuration,
fd0b5d58a. Verify the input graph and the anticipated nested stable container
input change. Move the staging flag to the shared oomd settings. All
13 machines must have the same diagnostic defaults and watchdog service.
Keep the RTNL restart gate off and preserve existing load policy, current
kernel selection and both cgroup modes. New OS before option, roll back
the option before the OS. Independent hosts may roll gradually. No API,
state, migration or client changes. Verify assertions, rendered service,
packages and the confctl build at the final revision. Local image creation
requires external deployment keys. No machine activation.

Scheduled updater run 51051555756 rejects removed treefmt-nix paths.
Codex has used devWorkspace's codex-native export since 847ef713. Remove
the old job step that advances the separate llm-agents input based on
Codex releases. Keep the channel available and locked. Preserve all
other updates, hooks and both forward checks. Check compatible upstream
action versions, workflow syntax and body, review the entire range and
exercise updates in isolation without pushing daily changes. Reverting the
workflow commit restores the previous behavior and its known failure.

## Slow livepatch qualification on loaded runners

Lead owns this bounded follow-up in the existing vpsadminos worktree.
Decode only the generic observer's JSON lines in test-runner.log. Scan
each diagnostic string line for the same fatal patterns as plain guest
logs. Reject malformed records. Preserve the controller warning rules,
original logs and marker and receipt checks. Cover benign cross-line
matches, malformed diagnostics and actual faults in or outside snapshots.
Give successful generic load, disable and removal commands a 180 second
OsVm budget on all rows, with or without observers. A deliberate duplicate
insertion remains a negative check. Keep snapshots at 30 s, the special
NMI restriction, separate convergence, workload progress, cleanup and
primary exceptions. No retry or release exception.

A third test-only fix is needed for checks.x86_64-linux.livepatch-qualification.
Confirmed on unchanged fd0b5d58a that the synthetic host override tries to
merge a missing Nixpkgs 26.11 linux-kernel attribute. Supply the test override
when absent, keep the metadata rejection assertion and validate via Nix.
The synthetic manager fixture also needs deterministic permission error
injection in its row-level inventory test. Python 3.14 masks OS errors
in is_file. Keep the row assertions unchanged, exercise the actual status
handler for the same two modules and repeat the complete Nix test.
No persisted data, schema, API, CLI, kernel, daemon
or deployment change. Reverting the commits restores earlier CI behavior.
Check shell and Nix syntax, extracted Ruby tests and fake timing, replay
the saved runner failure without altering any evidence. Run independent
review, the livepatch qualification Nix check and the full relevant
GitHub livepatch matrix. Ordinary OS suite can run independently per the
user. Verify exact remote staging after the fast-forward.

## Overload recovery

On the merged baseline the Rust process drops BPF links before returning
JSON and Ruby waits for process exit before parsing it. Both have a
five-second grace interval. One slow phase can erase all evidence.
Retain the kernel deadline and all BPF operations. After disarming, allow
preempted writers to drain, reject an unsafe read or changed rounding,
flush one complete JSON line before releasing links. Never read a live
counter while a pre-disarm writer can still mutate it. The standalone
alarm stays bounded. Sending before detach lets the daemon use a valid
measurement when a link close stalls. A blocked stdout can keep disabled
links attached until the fail-safe.

Treat the single validated newline-terminated report as the completion
of measurement. Keep readiness on stderr and handle independently ordered
pipes. The same worker drains and reaps, retaining the lock and preventing
overlap. Distinguish timeout before readiness, before report and during
cleanup. Separate startup, measurement grace and cleanup budgets tolerate
descheduling without extending accounting or reducing cooldown. Leave
the packet size, paging and policy limits intact. Report a timeout
before waiting for the child to exit. If the evidence writer is stuck
on the first two diagnostic batches, allow one extra line of up to
3072 bytes for the cleanup error. A failure after
the report must not create another capture result. New Ruby can read
old newline reports and new Rust emits the original CLI and fields.
Roll out the paired package through staging. Revert to the prior pin or
disable diagnostics. No migration or cross-node protocol change.

Test fragmented readiness, large and partial stdout, delayed/nonzero exit,
busy lock, phase timeouts, exactly-once evidence, and shutdown. Run the
oomd suite, formatting, Rust package checks and independent review, then
hybrid/unified loaded guests. Compare timing and counts with previous
evidence. The operator guides own ordering, budget and failure details.

## All-holder diagnostic output

The lead extends only the Ruby collector consumer, optional evidence queue,
OS module and operator references. A nullable max_holders under
rtnl_diagnostics selects all by default or the top 1 to 1024 by conservative
completed time and count. Limit before paging. Keep the existing first
result with full trigger context, active, host, unmapped and omitted.
Continue ranked rows in rtnl_capture_holders records with matching
capture_id and one-based page/pages. Keep whole identities and a count
for detecting missing rows. The number of rows is bounded by the current
1024-root inventory. No zero-activity rows, new BPF hooks, refresh or
per-process scans. A different root ID after restart is unmapped.

Admit the entire result as one optional batch of bounded 3072-byte lines
under the ordered writer lock, keeping the two diagnostic slots distinct
from policy reservations. Drop a blocked or oversize batch as a unit and
account for loss. Delivery beyond the process remains best effort.
The option, extra fields and continuation type add no persistent state or
control semantics. Readers of only the first line see a prefix for large
captures. Change the staging pin to the published provider as one logical
update. Roll back the matched generation or disable diagnostics.

Check ranking, limits, one and many pages, 346 and 1024 roots, complete
reconstruction, blocked output, control capacity and diagnostics errors.
Run oomd specs and hooks before final review. Check staged generation
settings against the published pin, run applicable CI and inspect failures.
Keep earlier kernel-path performance evidence separate from userspace
logging checks. No system deployment or integration.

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

## Automatic diagnostics proposal

Lead-owned brief for the next implementation. The [plan](plan.md) owns
trigger choices, timing, configuration and rollout. The following scope
supersedes the original standalone-only scope for future work. The existing
tool and watchdog remain unchanged during planning.

### Rust collector

Follow the layout of `rtnl-watchdog/`, keeping `rtnl-hold` a separate
x86-64 Linux package and flake output. Replace `hold.cc` and the C++ JSON
dependency with a Rust command, serde_json and libbpf-rs. Evaluate generated
skeletons using libbpf-cargo with the packaged clang and libbpf in the Nix
sandbox. Keep `hold.bpf.c` and its data layouts. Confirm reproducible offline
builds and library linkage before selecting versions. Isolate unsafe map
access and check ABI sizes, alignment and atomic publication explicitly.

Preserve CLI bounds, exit codes, stdout JSON, readiness on stderr, acquisition
paths, host/unmapped distinctions, hybrid and unified inventory, cgroup-root
limits, open holds, pairing counters, deadline and in-flight writer checks.
Keep the BPF clock protection and `min_total_ns` calculation. Detach every
link on normal exit, failure or termination. Keep license GPL-2.0-only.
A Rust port alone offers no reason to expect lower mutex dispatch cost.

### Integration boundaries

- In `WatchdogState`, expose a current validated observation from the same
  read used by `Controller#tick`. Clear it on every invalid or unbound frame.
  The existing raw observation for logging and cached details on their own
  are unsuitable for scheduling. Keep the existing policy episode calculation
  intact. Do not set `rtnl_watchdog.enable` to obtain diagnostic observations.
- Pass the sibling settings through the Nix module, CLI config, Watcher and
  Controller. Require positive bounded values and a cooldown longer than the
  capture plus supervision margin. Inject the helper path from the OS package.
  When disabled, launch no helper or diagnostic worker. Keep the current
  watchdog schema and old configurations usable. The site already enables the
  producer with the action gate disabled in `nodes/common/all.nix`.
- Schedule from the controller tick even when Top is delayed. Hand off only
  fresh, deduplicated work to one independent worker. Spawn with an argv
  array, close unrelated descriptors, bound and drain both pipes concurrently,
  and limit output before parsing. Never wait for the capture on the polling
  thread. Catch worker and child errors locally, including executable missing,
  unsupported probes, malformed output, timeout and shutdown.
- Hold a per-host exclusion lock for the automatic child's lifetime and retain
  the last attempt in root-owned boot-local state under /run. Preserve the
  cooldown through oomd restarts, scope timestamps to a boot and fail closed
  for diagnostics on uncertain ownership. An overdue child gets termination,
  bounded escalation and reaping. An uninterruptible child may survive a
  signal. Never start a replacement until the old child is gone. Stop new
  captures on shutdown. No persistent BPF links.
- Write compact structured results with capture ID, watchdog epoch/probe,
  trigger, timestamps, completion or failure, current holder and observed age,
  top completed owners by `min_total_ns`, counts, maximum, zero count,
  rounding, host/unmapped totals, pairing errors and omitted-row count. Limit
  the summary to a few owners and respect the 3072-byte line limit. Distinguish
  disabled, suppressed, failed, incomplete and empty observations. Prefer
  bounded optional output with separate capacity. Never consume action or
  mandatory sample reservations, write directly into the ordered stream or
  block scoring for diagnostics. Account for dropped summaries under pressure.
- A capture cannot identify a lock acquired before attachment. Report this
  limitation on a pending trigger and leave ownership unknown when needed.
  A later acquisition in the same window cannot be assigned retrospectively.
  Repeated small holds may be invisible in the lower bound. Counts give
  context without proving a cause. No diagnostic input flows into qualification,
  restart or stop budgets, action clients or broadcasts.

### Acceptance and verification

1. Quick checks cover Rust formatting, tests, locked Nix package builds, CLI
   bounds, JSON parity and BPF ABI. Exercise Ruby settings, trigger and
   controller specs with a monotonic test clock. Cover three slow responses,
   a reset at exactly 1,000 ms, intervening fast responses, the 5-second
   pending boundary, dispatch without start, epoch changes, gaps, stale state,
   repeated frames, cooldown, pending-to-completed deduplication and recovery.
2. Compare policy decisions, scores, permitted actions and broadcasts on
   identical inputs with capture disabled, successful and failing. Test with
   both policy gates off for zero actions, plus independent load protection
   and existing RTNL policy settings. Include missing Top samples, stalled
   logging, invalid or excessive output, worker failure, hung or killed child,
   shutdown and restart. No action slots, unbounded threads or queued work.
3. Before long checks, review the final committed changes, including probe
   equivalence, isolation, Nix wiring, docs and history. Exercise the existing
   `rtnl-hold#*` and `rtnl-watchdog` VM suites in vpsadminos. Use the real
   watchdog fixture to trigger capture and deliberately acquire a second hold
   after attachment to verify attribution. Include an unobservable first hold,
   many waiters and no container action. Confirm detach and clean reattachment.
4. Repeat [the benchmark](benchmark.md) on the Rust tool and compare setup,
   CPU, tail latency, side effects on unrelated mutexes and exact counts.
   Verify the daemon keeps polling during capture and releases child resources.
   Existing C++ results do not validate the port or the integrated control loop.

## Implementation decision, December 21

The user authorized the Rust port and diagnostic integration, suggesting 15
or 30 seconds. Choose a configurable 30 seconds with the same 300-second
start-to-start cooldown. A hold acquired before attachment stays invisible
at any duration. An open hold acquired during the window is reported even
before it ends. A longer window increases the chance of observing later
acquisitions in a burst. Add a loaded 30-second diagnostic case to the
short paired benchmark. Keep the general OS default off and leave site
configuration and production unchanged.


## Staging configuration verification brief

A bounded Nix option change follows a separate confctl-generated staging
pin on the same feature branch. Only the two staging nodes import the target
file. Verify the input graph and the staging consumers, evaluate the resulting
settings for each and build both with confctl after review. The common watchdog
cutoff and policy switches stay unchanged. No kernel changes, new persistent
data, API, migration or synchronized rollout. Roll back by disabling diagnostics
before reverting to an older daemon. Revisit the pin against the then-current
target before integration. No activation in this task.
