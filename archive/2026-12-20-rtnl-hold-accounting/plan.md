# Automatic RTNL diagnostics from osctl-oomd

## Production and the daily updater, December 22

Promote the overload-safe staging OS to production and share diagnostic-only
RTNL capture across every registered node. Resolve the daily update failure
without loosening ancestry checks. Keep the two changes independently
revertible and merge them into configuration master after verification.
No deployment or direct node access. See [the design](design.md).

## Slow livepatch qualification on loaded runners

The user requested the two fixes found during RTNL verification, then a
merge into vpsadminos staging after verification. Change generic livepatch
test timeouts and the log validator, plus their fixtures. Keep the early
diagnostics and all checks for genuine failures. No OS runtime change,
release, node operation, shared OsVm change or configuration pin. Place
maintainer guidance under numbered qualification in docs/os/testing.md.

## Preserve evidence under overload, December 22

The user wants the collector to work during high load. Three live starts
produced no results within the old supervision deadline. Preserve the
fixed-duration measurement and per-VPS fields. Publish a checked snapshot
before cleanup and keep supervision separate from the policy controller.
Add delayed cleanup, timeout and ordering tests, verify loaded guests
and prepare a new staging channel pin. The user subsequently requested
the same two merges after verification on December 22. No deployment
or changes to running nodes.

**Implementation, 2026-12-21.** Have osctl-oomd run `rtnl-hold 30` when the local
watchdog sees sustained RTNL latency. Record who held the lock, how long and
how complete the evidence was. Leave every restart and stop decision unchanged.
No freeze, throttle, restart, stop, notification or intervention candidate
may be generated from these captures. Any mitigation needs a separate design
and explicit direction.

The existing [standalone tool](https://github.com/vpsfreecz/vpsadminos/commit/02fd5980dd9b2b1434abe74c051053a1c0114987)
is the tested C++ baseline. The [fleet survey](fleet.md) and
[paired measurements](benchmark.md) explain why the probes should only be
attached briefly. The new work consists of a Rust port and diagnostic-only
integration in vpsadminos. No changes to running nodes are part of this plan.

## When to capture

Use the existing local `/run/rtnl-watchdog.json` reader on oomd's roughly
250 ms controller tick. No Prometheus query, process scan, Top sample,
load threshold, memory pressure or eligible VPS is required. Start on the
first fresh observation satisfying either rule.

| Trigger | Default |
| --- | --- |
| Consecutive completed probes | Three successive valid responses each took strictly more than 1,000 ms. Use the producer's `latency_run.slow_count` and its matching cutoff. |
| One blocked probe | The watchdog acknowledged the start and the same request has remained pending for at least 5 seconds of continuous coverage. |
| Capture duration | 30 seconds, with a separate 5 seconds of process supervision margin. |
| Repeat limit | One automatic attempt per host per 300 seconds, measured from launch on the monotonic clock. No overlap or queued retries. |

Only act on new evidence. Key completed observations by epoch and last slow
probe, and pending observations by epoch and probe number. Consume each
qualifying probe once even if it later completes. During the cooldown skip
triggers, including on failure. After it expires a new qualifying observation
can trigger again, including a new completion in a continuing slow run. A
replayed frame or a single permanently blocked probe cannot loop the tracer.
Let an admitted capture finish if latency recovers. Record recovery in the
summary when fresh evidence is available.

Reuse WatchdogState checks for boot, epoch binding, ownership, cadence,
freshness and continuous coverage. A completion at or below the cutoff
resets the streak. Errors, invalid frames and gaps cannot start a capture.
Pending age begins at the later of the acknowledged start and the coverage
boundary. Dispatch alone, a retained last duration or a lone overdue flag
is insufficient. These tests are separate from the existing 30-second RTNL
activation thresholds for the restart policy.

### Why these defaults

I replayed the ordered central watchdog events on all 12 hypervisors from
21:45 to 22:54 CET on 2026-12-20. The replay used paired starts and valid
completions, monotonic durations and sequence continuity. It found no
internal sequence or coverage gaps. On node25, 332 of 2,897 paired probes
exceeded one second. The earlier completion-only analysis counted one extra
completion at the window boundary. Node19 had one 1.39-second probe. The
other ten hosts had none above one second.

| Rule | First qualifying time on node25 |
| --- | --- |
| Two consecutive slow responses | 22:12:11 |
| Three consecutive slow responses | 22:12:32 |
| Existing 30-second activation rule | 22:13:18 |

Two slow probes would have caught an earlier short cluster and used up the
cooldown. Three would have started a capture just before a 6.62-second
request followed by a 3.01-second request. The pending rule covers a single
long stall before any response arrives. The proposed combination suggests
six requests for capture on node25 and none on the other eleven hosts. These
are estimates from recorded events. Poll timing, delivery gaps and startup
latency affect real captures. A slow probe measures request responsiveness,
and cannot identify a past holder.

At most 30 seconds of nominal capture per 300 seconds is 10% duty
during continuous trouble. Startup, detach and delayed scheduling are extra.
CPU usage depends on the workload. Check other incidents and ordinary days
before rolling out broadly.

## Proposed settings

Keep the existing policy switch independent. Default automatic diagnostics
to off in the general-purpose OS. The intended site configuration after
testing would include the following settings.

```nix
osctl.oomd.settings = {
  rtnl_watchdog.enable = false;
  rtnl_diagnostics = {
    enable = true;
    consecutive_slow_probes = 3;
    pending_seconds = 5;
    capture_seconds = 30;
    cooldown_seconds = 300;
  };
};
```

Share the watchdog's state path, freshness rules and latency cutoff. Preserve
the existing load policy and keep the watchdog service enabled when either
consumer needs it. Validate settings and producer compatibility in the Nix
module and in oomd. Use an absolute Nix store path for the helper. Avoid
a second latency summary, per-VPS metric series or a new resident service.

## Delivery sequence

1. **Port the collector to Rust.** Replace the C++ userspace program with a
   standalone `rtnl-hold/` Cargo crate following `rtnl-watchdog/`, with its
   own lockfile and `rustPlatform.buildRustPackage`. Keep the small eBPF C
   programs compiled by clang. Use Rust libbpf bindings for loading, maps,
   attachment and teardown. Preserve the existing standalone CLI, JSON,
   licensing, host support and error behavior. The watchdog stays independent
   of BPF. Check package build and repeat the loaded comparison before wiring
   the program into oomd.
2. **Add diagnostic scheduling and supervision.** Feed one validated
   observation from the existing watchdog reader to a separate scheduler.
   Keep the policy episode, scores, permits and action workers untouched.
   Use one bounded background worker for capture, timeout and cleanup. See
   [design and acceptance checks](design.md#automatic-diagnostics-proposal).
3. **Report evidence to operators.** Write bounded structured start and
   outcome records to the existing oomd logs. Identify open holds, the
   largest conservative completed hold totals, acquisition counts, host and
   unknown work, clock granularity and incomplete data. Never rank waiting
   tasks as owners. A task may itself be waiting on RCU or CPU while holding
   RTNL. Update `docs/os/oomd.md` and `docs/os/rtnl-watchdog.md` for operators.
4. **Verify before rollout.** Test both hierarchies, positive and negative
   triggers, failure paths and identical policy outcomes with diagnostics
   on and off. Review the committed range and run integration tests and CI.
   If the current branch remains unmerged, fold the port into its standalone
   tool commit and keep the oomd change separate. Preserve any merged history.
5. **Canary only after approval.** Once matching vpsadminos packages are
   available, enable diagnostics first on one hybrid and one unified host
   through vpsfree-cz-configuration. Check actual trigger frequency, service
   CPU, incidental latency, log delivery, attribution gaps and oomd health.
   Expand only after examining those results. Disable the diagnostic switch
   to roll back and verify the child exits and probes detach. No data migration
   or coordinated fleet restart is needed.


## Staging nodes requested, December 21

Enable diagnostics in the shared staging node profile for node1.stg and
node2.stg only. Keep the current load policy and the disabled RTNL policy.
Pin the reviewed vpsadminos revision 6c8f501bcd1b7d3ae5286c66c7f80afb13b4f0f1
through the staging channel so the helper and daemon are from the same
source. Leave production and the separate os-staging input alone. Both
staging nodes use unified cgroups. Preserve the hybrid guest checks as
evidence for a later expansion. Build locally. No activation or merge.

## All observed holders, December 21

The user replaced the top-ten request with configurable all-holder
logging. Default to every VPS with completed holds. Preserve the current
holder, host and unmapped totals separately. Publish one numbered result
and additional JSON pages only when needed. The 30-second window,
diagnostic-only policy and single initial cgroup inventory remain in
effect. Document what happens to starts, stops and replacement cgroups.
See the [design](design.md) for admission, compatibility and verification.
