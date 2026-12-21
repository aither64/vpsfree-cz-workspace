# RTNL capture workload selection

Read-only central Prometheus on mon1, 24 hours ending 2026-12-20 at
23:00 CET. All 12 hypervisors in the nodes job are included. The backup
server had no running-container count and a median of zero calls/s.
The hierarchy column is configured boot mode on configuration master,
not direct runtime verification. An explicit boot override can change it.

| Host | Mode | Peak CTs | Processes | Threads | D | Median/s | Max/s | Short max/s | CPU % | Worst p99 s |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| node1.pgnd | hybrid | 66 | 6996 | 19450 | 2 | 9.8 | 30.7 | 64 | 21 | 0.123 |
| node1.stg | unified | 54 | 5641 | 23137 | 2 | 10.3 | 38.0 | 62 | 33 | 0.737 |
| node19.prg | hybrid | 198 | 22508 | 65980 | 11 | 71.9 | 85.4 | 101 | 29 | 0.908 |
| node2.stg | unified | 68 | 13136 | 38095 | 35 | 11.2 | 103.5 | 148 | 37 | 0.346 |
| node20.prg | hybrid | 175 | 19119 | 55948 | 80 | 17.1 | 39.2 | 44 | 33 | 0.200 |
| node21.prg | unified | 207 | 20826 | 77881 | 95 | 24.9 | 50.9 | 72 | 51 | 1.791 |
| node22.prg | hybrid | 220 | 23875 | 79367 | 33 | 85.7 | 111.0 | 139 | 36 | 0.120 |
| node23.prg | unified | 344 | 34278 | 115314 | 88 | 37.5 | 57.7 | 63 | 50 | 31.769 |
| node24.prg | hybrid | 299 | 28216 | 90116 | 159 | 117.2 | 222.1 | 424 | 36 | 5.121 |
| node25.prg | unified | 346 | 35569 | 133851 | 378 | 69.7 | 102.8 | 112 | 57 | 14.603 |
| node5.brq | hybrid | 185 | 16929 | 45662 | 6 | 41.1 | 73.1 | 84 | 25 | 0.152 |
| node6.brq | unified | 114 | 10900 | 36247 | 14 | 27.7 | 35.2 | 45 | 10 | 0.009 |

- Peaks are independent sampled maxima. Every 5 minutes, take the sum of
  osctl_container_state_running by alias, node_processes_pids,
  node_processes_threads and summed osctl_container_processes_state for D.
  CPU is median non-idle percent from 5-minute node_cpu_seconds_total rates.
- Median and maximum acquisition counts are 2-minute rates of
  ebpf_exporter_rtnl_lock_latency_seconds_count sampled every minute.
  Short maxima use irate over the last two scrapes, sampled every 30s.
  Worst p99 uses histogram_quantile on 2-minute bucket rates every minute.
  Scrape gaps and histogram interpolation limit precision.
- The exporter only observes calls through rtnl_lock. Kernel disassembly
  confirms inlined callers bypass this symbol. These are lower bounds on
  call traffic. There is no comparable fleet series for all kernel mutex
  activity. Never project the whole-node cost from these rates alone.
- Read-only central watchdog logs from 22:09:22 through 23:28:14 CET show
  330 of 3481 completed probes over one second on node25 and one of 4717 on
  node19. None crossed a second on the other hosts during that window.
  This differs from a full-day maximum and the exporter's acquisition wait.
- Test profiles combine these ranges and overshoot the sampled traffic.
  They simulate concurrent callers and busy unrelated tasks, without
  reproducing all threads, tenant processes or kernel paths.

## Seven-day cross-check

Ending at the same time, ten-minute samples of summed running containers
still peaked at 346. Five-minute maxima reached 45,561 processes on node23
and 135,192 threads on node25. The highest five-minute rate was 159.45/s on
node24. This supports the paced and burst workload choices. The two busy
readers deliberately stress generic mutex calls. The VM does not reproduce
the task census, number of physical cores or scheduler contention.

Prometheus increase of rtnl_watchdog_overdue_probes_total over seven days
estimated 1125 on node25, 500 on node24, 439 on node21 and 391 on node23.
Several smaller hosts also crossed the deadline. Counts are probes, not
independent incidents. Scraped last duration reached 20.55s on node21,
16.00s on node24 and 9.40s on node25. The central log peak of 11.95s on
node25 illustrates what the sampled last duration misses. Neither the
overdue counter nor the wait histogram identifies the owner.
