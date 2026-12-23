# Cost of on-demand RTNL attribution

## Delayed reports

The December 22 run on [213ee366e](https://github.com/vpsfreecz/vpsadminos/commit/213ee366efba14ed64f220c2ed15016f8632c60a)
suspended the installed collector with SIGSTOP until 38 seconds after
oomd logged readiness. Both guests ran two busy readers and the actual
probe fixture. The kernel window remained 30 seconds. A thirteenth
acquisition in the waiting cgroup after the deadline was excluded.

| Guest | Report after start | Later holder | 12 waiters combined | Diagnostic drops |
| --- | ---: | ---: | ---: | ---: |
| Hybrid | 38.05 s | 2.586 s | 171.14 µs | 0 |
| Unified | 38.68 s | 2.676 s | 123.84 µs | 0 |

Both reports were marked incomplete with two unmatched releases. The
test deliberately acquired RTNL before attachment. The later holder
ranked first, oomd continued sampling and took no action. This tests
delayed scheduling past the old timeout. It does not reproduce node1's
exact fault or force the kernel to stall in link teardown.

All 230,784 requests during the 20 shorter captures across both guests
were accounted for. The median setup time was 262 ms. In 18 of 20
paired runs CPU per unrelated proc read increased, with a median change
of +7.71%. Maximum p99 with tracing was 8.46 ms. The two 30-second
automatic samples averaged 9.93 and 45.34 µs per read. Those samples
have no paired baseline. Host scheduling noise makes the absolute
cost variable. No BPF instructions changed. See overload-auto-{1,2}.json
and overload-bench-{1,2}.json.

## Logging all observed holders

The paginated logger at [6c8f501bc](https://github.com/vpsfreecz/vpsadminos/commit/6c8f501bcd1b7d3ae5286c66c7f80afb13b4f0f1)
uses the same kernel probes and Rust collector as the guest measurements
below. After the helper exits, the Ruby worker parses its JSON, validates
the rows, ranks them, splits the result into pages and queues them.

On aitherdev the packaged Ruby 3.4.13 and staging daemon code produced
these CPU times per capture for synthetic JSON. Each row represents one
container with a five-digit ID, eight-digit cgroup ID and four holds.
The fixture also has host and unmapped totals and an active holder.
Each comparison alternated the cap between three and all on identical
input, with 10 warmups and 100 measured iterations per setting.

| VPSes | Logged | Pages | Median CPU | p95 CPU | Median CPU to enqueue |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 346 | 3 | 1 | 7.13 ms | 8.34 ms | 0.032 ms |
| 346 | 346 | 22 | 8.11 ms | 10.54 ms | 0.474 ms |
| 1024 | 3 | 1 | 23.34 ms | 33.14 ms | 0.049 ms |
| 1024 | 1024 | 65 | 27.35 ms | 36.99 ms | 1.252 ms |

Most CPU time went into reading and validating the helper's full result
even with the cap. The queue measurement includes final JSON encoding
under its mutex. The [346-row sample](pages-346.jsonl) used 59,727 bytes
including the start message. The longest line used 2,718 bytes.
See pages-timing.rb and pages-timing.log for the measurement and results.
This exercise excluded process startup, BPF tracing, sink I/O and network
forwarding. It did not simulate 35,000 running processes or a blocked sink.

## Rust collector and automatic captures

On [1c63676a3](https://github.com/vpsfreecz/vpsadminos/commit/1c63676a313b9fcd50e509cb4975be199c0b9dda),
`./test-runner.sh test 'rtnl-hold#*'` passed all eight examples twice,
in 734.12 and 804.97 seconds. The [workload](#what-we-measured) now checks
that both background readers ran during the request interval and that
every enabled reader measurement was entirely inside the tracing window.
Each profile includes eight traced and eight plain windows across the
two guest modes and two runs. Values are window medians in µs, **off → on**.

| Requests/s | Callers | CPU/request | Median latency | p99 latency | Other CPU/read |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 30 | 60 | 196.59 → 194.84 | 146.57 → 142.79 | 319.77 → 303.97 | 9.61 → 10.20 |
| 70 | 200 | 196.08 → 187.00 | 127.96 → 139.30 | 434.84 → 374.69 | 9.74 → 10.72 |
| 230 | 346 | 153.00 → 188.96 | 108.56 → 106.40 | 386.87 → 1481.96 | 9.77 → 10.84 |
| 430 | 346 | 132.10 → 142.01 | 92.59 → 98.86 | 342.88 → 314.70 | 9.60 → 10.52 |
| Burst | 346 | 17.46 → 21.81 | 9.39 → 12.61 | 72.27 → 87.34 | 9.32 → 10.14 |

The tool counted all 461,568 traced synthetic requests, including 442,880
in bursts. Across 53.1 million unrelated reads, median CPU per read rose
from 9.61 to 10.42 µs. It increased in 38 of 40 adjacent pairs. The
median paired increase was 9.3%, with the middle half between 5.3% and
14.6%. Burst median per-request CPU rose 25% and latency rose 34%. All
eight burst pairs showed increased latency and CPU. The largest p99 values
reached 15.3 ms off and 103.1 ms on. Hybrid guest measurements varied
the most. At 230/s, both hybrid runs showed much higher tails during
capture while both unified runs showed lower ones. These samples include
all outliers. They cannot establish a typical tail penalty for production.

The collector used 387 ms of CPU at the median (327–859 ms) including
setup and reporting. Median attachment time was 278 ms (210–766 ms).
The C++ medians were 376 ms and 275 ms. The same mutex probes run under
both implementations. The data give no indication that rewriting userspace
removes their cost. Samples are from separate runs, with different reader
synchronization. No whole-node CPU estimate follows from these percentages.

### Installed oomd service

Both guests exercised the full 30-second duration with 352 roots, two
busy readers, a blocked watchdog and 12 waiters. The pending threshold was
2 seconds in this test to fit inside the fixture's 9-second limit. The
installed default of 5 seconds is covered by the Ruby tests. Both policy
gates were off. Sampling continued and no action was recorded.

| Guest | Later owner | Conservative total | All 12 waiters combined |
| --- | ---: | ---: | ---: |
| Hybrid, run 1 | 2.563 s | 2.558 s | 129 µs |
| Unified, run 1 | 2.581 s | 2.576 s | 97 µs |
| Hybrid, run 2 | 2.582 s | 2.577 s | 102 µs |
| Unified, run 2 | 2.579 s | 2.574 s | 122 µs |

The original acquisition preceded attachment and was invisible. All four
results correctly reported incomplete pairing (two unmatched releases,
no overwritten holds). The next owner could be measured without assigning
it the earlier delay. The separate open-hold test identified the correct
task after about 1.98 seconds. In the real container both short holds
measured zero on each guest with the default 5 ms BPF clock quantum.

Data files are `bench-rust{3,4}-{1,2}.json` and `auto-rust{3,4}-{1,2}.json`.
Earlier attempts had one guest timeout during kernel detach and one missed
reader interval. See [the failure evidence](state.md#first-integrated-guest-run).
The timeout did not recur on either final run. Keep kernel detach delay as a
canary risk. A process timeout cannot guarantee immediate kernel cleanup.

### Rollout recommendation

Keep the general OS setting off. After separate approval, canary the
30-second capture on one host per hierarchy. Check system CPU, kernel
stalls, attach and detach time, action policy health and actual capture
frequency. The default 300-second cooldown permits a nominal 10% tracing
duty under sustained distress, plus setup and teardown. A cooldown
limits frequency but cannot eliminate peak tracing cost. Never act on
one attribution report alone.

## What we measured

The [fleet survey](fleet.md) covers 12 hosts, including the node with the
most VPS, the one with the highest measured lock traffic and six configured
for hybrid cgroups. The existing histogram misses calls that the compiler
inlines. Treat the observed rates as a starting point for the load test.

On vpsadminos `02fd5980dd9b2b1434abe74c051053a1c0114987`, run
`./test-runner.sh test 'rtnl-hold#*'`. Each test uses a hybrid and a unified
guest with four vCPUs and 4 GiB each. Each profile runs off, on, on, off.
An enabled window lasts five seconds. Two other workers repeatedly read
`/proc/self/stat` for 3.5 seconds to keep the guest busy and exercise
unrelated mutexes. The load generator issues real non-dump RTM_GETLINK
requests, one caller per simulated VPS in a nested cgroup. The burst
sends 160 requests per caller with no pacing.

The inventory walks host-managed cgroups once. It stops at each container
root. The BPF program looks up the current task's ancestors only on RTNL
acquisition. These operations need no scan of the host's 35,000 processes.
The generic mutex probes still run their address check across unrelated
workloads while attached. Total mutex activity and scheduling contention
can dominate cost. The guests don't reproduce the production process
count, CPU topology or tenant mix, and Prometheus lacks a fleet-wide
count of all mutex calls.

## C++ baseline results

Two full runs passed on both guest modes. All 461,568 requests issued by
the synthetic callers during capture were accounted for, with the expected
counts for each caller and no overwritten holds. Of these, 442,880 were
unpaced. Each profile has eight baseline and eight enabled windows. Entries
show **off → on** medians across windows. CPU is the mean per request in
each window. Latency columns use within-window percentiles. All times in
the table are microseconds.

| Target requests/s | Callers | CPU/request | Median latency | p99 latency | Other CPU/read |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 30 | 60 | 185.55 → 193.89 | 125.83 → 144.75 | 432.06 → 355.25 | 9.65 → 10.43 |
| 70 | 200 | 186.35 → 195.28 | 119.36 → 139.96 | 494.73 → 413.29 | 9.72 → 10.38 |
| 230 | 346 | 171.21 → 150.98 | 109.43 → 112.85 | 473.22 → 354.26 | 9.64 → 10.48 |
| 430 | 346 | 119.92 → 135.75 | 83.84 → 99.84 | 275.48 → 311.43 | 9.69 → 10.48 |
| Burst | 346 | 18.39 → 21.51 | 9.30 → 12.45 | 80.17 → 81.64 | 9.21 → 10.16 |

- The most consistent signal was the CPU cost of unrelated reads. Across
  51.5 million reads the median window cost rose from 9.64 to 10.36 µs
  (+7.6%). Comparing each off window with its adjacent on window gave 36
  increases in 40 pairs. The median paired increase was 7.2%, with the
  middle half between 4.7% and 12.0%.
- At 430/s, median CPU/request rose 13.2% and median latency rose 16 µs.
  All eight unpaced pairs showed higher CPU/request and median latency
  during capture. Ratios of the burst medians increased by 17% and 34%.
- Across 40 captures, collector process CPU including startup and reporting
  was 376 ms at the median (282–1978 ms). Median time to attachment was
  275 ms (207–1704 ms). Probe execution costs in other tasks are additional.
- Timing varied widely. Individual p99 values reached 11.3 ms off and 40.0 ms
  on. One read loop measurement reached 90 µs/read and some reported costs
  declined with capture, including caller CPU at 230/s. The burst completed
  faster in some traced windows despite higher CPU/request. Keep the outliers
  and avoid conclusions about throughput, tail improvements or small deltas.
  These numbers cannot predict a whole-node overhead percentage.

### Ownership and clock checks

A deliberately blocked caller waited behind a 445–472 ms hold. All four
guests charged the stall to the original owner even after migration. The
waiters held the mutex for only 14–18 µs after acquiring it. An unfinished
hold appeared separately with the correct owner. A capture started after
acquisition could see only an unmatched unlock.

Synthetic callers run in the initial user namespace. In each real BusyBox
container, a separate `ip link show` produced two holds, both timed at zero.
vpsAdminOS rounds BPF time down to 5 ms in those namespaces. A short hold
can also register a full tick. Use counts for frequency, `min_total_ns`
for a conservative duration estimate and `active` for holds still open.
Repeated short holds can escape the lower bound. Time spent waiting on
another resource while holding RTNL still counts against its owner.

## Earlier standalone recommendation

The original standalone recommendation was a 5–10 second diagnostic when
watchdog delays persist. Collect a second sample after a cooldown if the
incident continues. Before any automated use, compare system CPU, request
latency and watchdog health during and outside capture on a canary in each
hierarchy. Record attach time, unknown owners and pairing errors. Do not
freeze a VPS on this evidence alone.

Raw local samples are `bench-vm4-{1,2}.json` and `bench-vm5-{1,2}.json`.
Suffix 1 indicates hybrid and 2 unified. The per-window timing definitions
are in `tests/suite/rtnl-hold/README.md`. The two earlier exploratory runs
used older revisions and are excluded.
