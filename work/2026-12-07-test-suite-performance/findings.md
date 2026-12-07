# Why vpsAdminOS CI became slower

Investigation completed 2026-12-07. Scope: historical `.github/workflows/ci.yml`
runs and source history only; no implementation, builds, tests or CI dispatches.

The increase is real and is mainly inside the test job. The strongest supported
explanation is substantial new NFS and persistence-upgrade coverage, compounded
by duplicated kernel tests and a scheduler that can start hour-long cases late.
Image preparation and unequal runner capacity add further costs. Expired old
logs prevent assigning an exact number of regression minutes to each change.

## Measured comparison

Both endpoints are successful ordinary `push` runs on the default branch,
`staging`, attempt 1. They are comparable invocations, not controlled runs with
identical inputs and hardware.

| Measure | [Aug 25, run 32848649553](https://github.com/vpsfreecz/vpsadminos/actions/runs/32848649553) | [Nov 18, run 44221856155](https://github.com/vpsfreecz/vpsadminos/actions/runs/44221856155) | Change |
| --- | ---: | ---: | ---: |
| Whole workflow, creation to last job completion | 1:03:30 | 2:08:47 | +1:05:17 |
| Build job | 0:04:03 | 0:03:29 | −0:00:34 |
| Test job | 0:53:52 | 2:01:40 | +1:07:48 |

Exact heads: `b8d492b153bf33dfa8725cd0b071191ce8086ce5` and
`ccd51ed38ebffa2e744f7f8847668bc2e3413378`. Other successful August/early
September samples take roughly 42–61 minutes in the test job; November examples
range from 103 to 180 minutes. This is not a single anomalous pair.

The November 18 test step consists of **28m47 image preparation**, **91m38 VM
runtime**, and about one minute of discovery. The separate build job prepares
the OS/cache and runs checks; test-image preparation happens inside the test
job. A stable build-job duration therefore does not imply free test preparation.
Parallel jobs and test durations are not summed as elapsed workflow time.

## What changed, and how certain it is

- **New persistence-upgrade coverage is an observed bottleneck.**
  [d3bf74bc, October 15](https://github.com/vpsfreecz/vpsadminos/commit/d3bf74bc92ea0ced100df12ba10e1dadd7fd1ec5)
  introduced `dist-config/nixos-persistence-upgrade`, absent in August. Twelve
  variants run serially in one VM, exercising real old-to-new transitions,
  closure copies, activation, restarts and data/identity checks. On November 18
  it took **58m15**, began **33m24 after runtime started**, and finished last,
  **20m56 after every other test**. The twelve script durations account for
  almost the entire case; a readiness deadline is not a mandatory sleep.
- **NFS added substantial sequential work.**
  [3f1639b3, September 9](https://github.com/vpsfreecz/vpsadminos/commit/3f1639b303b320c98c6098d5fbf88deb8ecbd9b0)
  introduced `osctl/nfs-cancellation`; October changes expanded its cycles.
  November 18 ran 66 examples across NFS 3/4.0/4.1/4.2 in **66m46**.
  Four examples perform 25 cycles per protocol, **100 cycles total**, taking
  **36m37**. Only **8m20** is their explicit five-second sleeps; the rest includes
  mount, stop/start, cancellation and I/O. Failed timeout expiration is not
  established. This case started immediately and overlapped persistence, so
  these two durations cannot be added to explain the regression.
- **Fourteen kernel scripts now execute twice.**
  [4cfe2d27, committed October 12](https://github.com/vpsfreecz/vpsadminos/commit/4cfe2d271ae90d1dcd4b34f817067b649806ccd3)
  restored ten split entrypoints while retaining the `ci` umbrella
  `kernel/vpsadminos`. Source imports and the November log confirm fourteen
  shared script keys execute through both forms. The umbrella took **32m21**
  while reserving **16 GiB/16 CPUs**; split loadavg alone took **23m51**.
  Repeated work is confirmed, but topology/shared-VM intent must be checked
  before removal, and overlapping execution prevents claiming those durations
  as wall-time savings.
- **Existing random scheduling magnifies the new long cases.** The executor
  randomizes tests and chooses the first resource-fitting test. This policy
  already existed in August. Persistence's late launch and final tail show its
  current cost; on the latest sampled December run persistence starts 41m21
  late and again finishes last. This is an opportunity, not a measured result
  of an alternative scheduler.
- **Prebuild makes preparation a serial phase, but is not the sole cause.**
  [49636f90, October 17](https://github.com/vpsfreecz/vpsadminos/commit/49636f902704ce6019a7a8ae47ec0b3ca6902f68)
  prepares all images before VMs start. The measured 28m47 is real, but older
  per-test image builds were included in runtime. It is not wholly new or
  automatically removable work. Slow failed October 12 jobs predate this change.

The selected November log has **110 tests/324 scripts**. Nearby retained failed
September 12/October 5 runs have **80/270** and about 46 minutes runtime. Those
qualified observations support workload growth, but do not replace the expired
successful August selection or establish a precise regression commit.

December has additional variability. One runner provides only **38.8 GiB/45
CPUs** to runtime versus about **91 GiB/72 CPUs** elsewhere; its same-count
114-test suite takes **193 minutes** versus **93–111 minutes** in the other
sampled December runs. Different SHAs/order/contention prevent treating that as
an isolated hardware speed ratio. Whole CI can also grow outside tests: the
latest sampled build includes **20m51 of persistent-activation and guest
compatibility checks**, within a 24m21 build job. Queue delays are separately
large on some days.

## Recommended order

| Priority | Proposal | Measured target and tradeoff |
| --- | --- | --- |
| 1 | Start known long tests early, retaining resource limits and a random-order diagnostic mode. | Persistence has a 20m56 exclusive tail and a 33m24 late launch. Small change surface, coverage preserved. Contention may move the bottleneck; 21 minutes is an observed opportunity, not promised savings. |
| 2 | Select one complete kernel CI form after checking topology/concurrency intent. | Fourteen underlying scripts are repeated. Removes genuine duplicate VM/image/resource work; retain every assertion and useful selector. Wall-time gain needs measurement. |
| 3 | Normalize runner capacity or route this suite to a consistent resource class. | The 38.8 GiB worker admits much less concurrent VM work than the roughly 91 GiB workers. Improves predictability but costs capacity or queue time; increasing `--jobs` alone does not bypass RAM/CPU budgets. |
| 4 | Split persistence variants and NFS protocol groups across a small number of independent VMs. | Targets 58m15 and 66m46 serial cases. Preserve all releases, layouts, transitions, protocols, stress cycles and data checks. Extra boots, closure copies and I/O consume resources; merely raising script concurrency on shared VM state is unsafe without isolation. |
| 5 | Inspect preparation misses/repeated closure work and tune cache/build capacity. | Targets approximately 29–32 minutes of preparation in representative runs. Existing Nix reuse already applies. Do not disable prebuild blindly: avoiding competing builds and guests is its memory-safety purpose. |

Optimize the measured work before reducing coverage. Shortening failure deadlines
does not accelerate successful readiness checks, and dropping supported upgrade
paths or stress cycles would change what CI proves. None of these proposals has
been implemented or benchmarked by this investigation.

## Evidence and limits

[Run timings](run-timings.md) contains exact run/job links, full heads, phase
timestamps, successful comparison accounting, runner observations and collection
commands. [Source history](source-history.md) contains introduction commits,
exact source anchors, all fourteen duplicate keys and per-example costs.

August 25 and September 2 job logs return HTTP 410; metadata remains. Retained
successful full runs leave a gap between early September and November, while
October successes include filtered manual runs and failures cannot establish
successful-run equivalence. Consequently the evidence establishes increased
work and current bottlenecks, but not additive causal percentages of the full
67m48 test-job regression, cache-hit history, or guaranteed speedups.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-07-test-suite-performance/
