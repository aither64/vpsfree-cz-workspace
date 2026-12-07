# vpsAdminOS CI source/history evidence

Investigator: implementer1, 2026-12-07. Read-only repository/history and retained
log inspection; no tests, builds, evaluation, dispatch, repository edits or commits.
Only this evidence file was written. Scope: explain the ordinary `ci` suite's
critical path and rank coverage-preserving options, not implement a change.

## Compared sources and timing provenance

- Baseline successful staging push: [run 32848649553](https://github.com/vpsfreecz/vpsadminos/actions/runs/32848649553),
  [b8d492b153bf33dfa8725cd0b071191ce8086ce5](https://github.com/vpsfreecz/vpsadminos/commit/b8d492b153bf33dfa8725cd0b071191ce8086ce5), Aug 25.
- Successful slower staging push: [run 44221856155](https://github.com/vpsfreecz/vpsadminos/actions/runs/44221856155),
  [ccd51ed38ebffa2e744f7f8847668bc2e3413378](https://github.com/vpsfreecz/vpsadminos/commit/ccd51ed38ebffa2e744f7f8847668bc2e3413378), Nov 18.
- [Complete comparison](https://github.com/vpsfreecz/vpsadminos/compare/b8d492b153bf33dfa8725cd0b071191ce8086ce5...ccd51ed38ebffa2e744f7f8847668bc2e3413378).
  implementer0 supplied job timings: build 4m03 → 3m29; test 53m52 → 121m40
  (+67m48); workflow span approximately 63m30 → 128m47.
- Nov 18 retained log, downloaded by implementer0 and inspected here:
  `/tmp/2026-12-07-test-suite-performance-timings/testlog-44221856155.txt`.
  Selected **110 tests / 324 scripts**; prebuild **1727.144s (28m47)**;
  VM runtime **5498.49s (91m38)**. Runtime budget 90GiB / 72 CPUs.
- Canonical bare reads: `repos/vpsadminos.git`. Its inspection-time
  `origin/staging` was `f2b3b9820d7b4d59a28d2b11a506b3ab098bba70`;
  conclusions below use the historical Nov 18 source unless stated otherwise.
  Guidance: root `AGENTS.md`, `README.md`, `docs/os/testing.md`; no nested
  AGENTS files at the historical head. No peer worktree was used.
- Old successful run logs have expired (HTTP 410 per timing owner), so a full
  old/new per-test slowdown decomposition is unavailable. Nearby failed Sep 12
  and Oct 5 runs had 80 tests / 270 scripts and about 46 minutes VM runtime.
  Those are diagnostic context, not successful baseline equivalents.

## Findings tied to the critical path

### New serial persistence suite is the observed final bottleneck

[d3bf74bc92ea0ced100df12ba10e1dadd7fd1ec5](https://github.com/vpsfreecz/vpsadminos/commit/d3bf74bc92ea0ced100df12ba10e1dadd7fd1ec5)
(committed Oct 15; authored Oct 14) introduced
`dist-config/nixos-persistence-upgrade`; it did **not** exist in August.
It protects actual old-to-new allocation-map/persistence adoption, fresh
allocation, ancestor/direct binds and failure refusal across three releases.

- [Twelve variants](https://github.com/vpsfreecz/vpsadminos/blob/ccd51ed38ebffa2e744f7f8847668bc2e3413378/tests/fixtures/nixos-persistence-guests.nix#L295)
  share one VM and run serially: the suite does not override
  [default `testScriptJobs = 1`](https://github.com/vpsfreecz/vpsadminos/blob/ccd51ed38ebffa2e744f7f8847668bc2e3413378/tests/make-test.nix#L81).
- Each variant [copies its closure to a private container store](https://github.com/vpsfreecz/vpsadminos/blob/ccd51ed38ebffa2e744f7f8847668bc2e3413378/tests/suite/dist-config/nixos-persistence-upgrade.nix#L140),
  boots a real guest, switches generations, asserts IDs/data/bind identity,
  [repeats candidate activation and restarts](https://github.com/vpsfreecz/vpsadminos/blob/ccd51ed38ebffa2e744f7f8847668bc2e3413378/tests/suite/dist-config/nixos-persistence-upgrade.nix#L236).
  Readiness has a 180s deadline, not a mandatory 180s sleep. Failure diagnostics
  are bounded and failure-only; they do not explain this successful run.
- Measured test duration **3494.77s (58m14)**; twelve script durations sum
  **3473.16s**, ranging **205.43–638.31s**. This demonstrates serial useful
  scenario work, not one unexplained hour-long timeout. The largest script is
  `storage-failures-26.05` (638.31s). Command-level copy/activation costs were
  not measured separately.
- It began at **03:25:31 UTC**, **33m23.7 after VM runtime started**, and ended
  **04:23:46**, last. All other tests finished by **04:02:50**, leaving an
  observed **20m56 tail**. This is a scheduling opportunity, not proven savings.

### NFS is new coverage with a costly sequential protocol/cycle matrix

[3f1639b303b320c98c6098d5fbf88deb8ecbd9b0](https://github.com/vpsfreecz/vpsadminos/commit/3f1639b303b320c98c6098d5fbf88deb8ecbd9b0)
(Sep 9) added `osctl/nfs-cancellation` and CI registration; it was absent in
August. [f376c14f0454629d5d29c2aaa14c439e26a1cb9f](https://github.com/vpsfreecz/vpsadminos/commit/f376c14f0454629d5d29c2aaa14c439e26a1cb9f)
and [abf1eb44e69dd7547eeb6c1ec25878231e15e498](https://github.com/vpsfreecz/vpsadminos/commit/abf1eb44e69dd7547eeb6c1ec25878231e15e498)
(committed Oct 13) extended/pinned the fixtures, including repeated cycles.
[eedc1254d309cac861cb0f7af080ee8de8296506](https://github.com/vpsfreecz/vpsadminos/commit/eedc1254d309cac861cb0f7af080ee8de8296506)
(committed Nov 12) selected stable 6.12.117 and consolidated the older
kernel-version matrix to one canonical suite while retaining 66 examples.
The protocol matrix below remains; these are different matrix dimensions.

- One script [runs NFS 3, 4.0, 4.1 and 4.2 groups sequentially](https://github.com/vpsfreecz/vpsadminos/blob/ccd51ed38ebffa2e744f7f8847668bc2e3413378/tests/suite/osctl/nfs-cancellation-common.nix#L637),
  testing isolation, terminal teardown, lock waits, namespace admission,
  restarts and dirty init exit. Shared machine state/order matter within groups.
- [25 forced stop/start/mount cycles per protocol](https://github.com/vpsfreecz/vpsadminos/blob/ccd51ed38ebffa2e744f7f8847668bc2e3413378/tests/suite/osctl/nfs-cancellation-common.nix#L1408)
  mean **100 cycles**. Each creates a 16MiB writer payload, waits 5s under an
  outage, proves it has not completed, stops, restores, starts, remounts and
  verifies fresh controls/data writes.
- Measured total **4006.46s (66m46)**. The four cycle examples alone take
  **628.78 + 548.16 + 519.36 + 500.48 = 2196.78s (36m37, 54.8%)**.
  The explicit cycle sleeps account for only **500s (8m20)**. Remaining time
  includes real setup, cancellation, start/mount and I/O; no evidence attributes
  it all to intentional waiting or to timeout expiration.
- Other bounds include stop 60s, graceful `--timeout 5` with outer 90s,
  blocked-mount observation 30s and a monotonic 30s busy-write retry deadline.
  These are failure ceilings. Shortening them indiscriminately risks flakes
  and weaker regression coverage. The successful log does not show assertion
  failures for these 66 examples.
- NFS started with VM execution and finished 24m52 before the suite ended;
  shortening NFS alone would not directly remove the persistence tail in this
  run. It could release capacity earlier; contention effects are unquantified.

### Fourteen kernel scripts are selected twice

[4cfe2d271ae90d1dcd4b34f817067b649806ccd3](https://github.com/vpsfreecz/vpsadminos/commit/4cfe2d271ae90d1dcd4b34f817067b649806ccd3)
(committed Oct 12; authored Aug 7) restored ten split entrypoints while
retaining the `ci` umbrella `kernel/vpsadminos`. Use commit date/topology for
the onset; author dates alone are misleading in this replayed history.

The [umbrella](https://github.com/vpsfreecz/vpsadminos/blob/ccd51ed38ebffa2e744f7f8847668bc2e3413378/tests/suite/kernel/vpsadminos.nix#L7)
imports the same script owners and common machine constructor as the split
[loadavg](https://github.com/vpsfreecz/vpsadminos/blob/ccd51ed38ebffa2e744f7f8847668bc2e3413378/tests/suite/kernel/loadavg.nix),
[CPU](https://github.com/vpsfreecz/vpsadminos/blob/ccd51ed38ebffa2e744f7f8847668bc2e3413378/tests/suite/kernel/cpu-view/cgroups-v1.nix),
[memory](https://github.com/vpsfreecz/vpsadminos/blob/ccd51ed38ebffa2e744f7f8847668bc2e3413378/tests/suite/kernel/memory-view/cgroups-v1.nix),
[misc](https://github.com/vpsfreecz/vpsadminos/blob/ccd51ed38ebffa2e744f7f8847668bc2e3413378/tests/suite/kernel/misc.nix),
syslogns, tmpfs and uptime wrappers. Nov 18 log proves both forms executed:

`cpu-view-cgroups-v1`, `cpu-view-cgroups-v2`, `loadavg`,
`memory-view-cgroups-v1`, `memory-view-cgroups-v2`, `misc-attrs`, `misc-mknod`,
`misc-nice`, `misc-oom-kill`, `misc-proc`, `syslogns`, `tmpfs-cgroups-v1`,
`tmpfs-cgroups-v2`, `uptime` — **14 duplicate underlying scripts**.

The umbrella reserved **16GiB / 16 CPUs**, ran **1940.72s (32m21)** and selected
all 14; split loadavg alone ran **1431.35s (23m51)** versus umbrella loadavg
script **1531.10s**. Loadavg deliberately observes 1/5/15-minute curves with
5s polling and bounded decay, so repetition is costly. Exact script bodies
overlap; topology/shared-VM execution differs. Preserve all behavior assertions
and explicitly check any intended concurrent/shared-VM contract before choosing
one CI form. Neither duration is additive wall-time savings.

### Preparation and resource-aware random scheduling

[49636f902704ce6019a7a8ae47ec0b3ca6902f68](https://github.com/vpsfreecz/vpsadminos/commit/49636f902704ce6019a7a8ae47ec0b3ca6902f68)
(Oct 17) enables push-CI prebuild: all selected configurations/image closures
finish before any VM starts. The [prebuild implementation](https://github.com/vpsfreecz/vpsadminos/blob/ccd51ed38ebffa2e744f7f8847668bc2e3413378/test-runner/lib/test-runner/prebuild.rb#L71)
sizes local builds from available memory minus reserve, /8192MiB, capped by
inherited Nix max-jobs. Nov 18 used 11 preparation jobs. This creates a measured
28m47 serial phase, but August per-test builds were included in runtime, so it
cannot be treated as wholly new work or all removable overhead. Timing owner's
Oct 12/13 slow failed runs predate this change: it does not explain onset alone.

The [executor randomizes tests and scripts](https://github.com/vpsfreecz/vpsadminos/blob/ccd51ed38ebffa2e744f7f8847668bc2e3413378/test-runner/lib/test-runner/executor.rb#L160)
and [takes the first resource-fitting test](https://github.com/vpsfreecz/vpsadminos/blob/ccd51ed38ebffa2e744f7f8847668bc2e3413378/test-runner/lib/test-runner/executor.rb#L236).
That policy already existed in August; its tail effect grows with new long
tests. Ordinary CI keeps `--jobs auto -t ci`, unchanged CI registry mirrors and
`needs: build`. There is no suite sharding. Raising timeout limits permits
completion, not extra work by itself. Full ZTS/proxy-exec are opt-in and should
not be blamed on default CI. New build checks do not explain this matched
sample's regression because the measured build job is shorter.

## Ranked options, with measured scope and limits

1. **Start known long tests early, retaining resource budgets and an optional
   random-order diagnostic mode.** Low change surface, all coverage retained.
   Persistence's 33m24 delayed start and 20m56 unique tail are direct evidence.
   Scheduling may shift contention and other finishers; no guaranteed minutes.
2. **Remove duplicate kernel selection after verifying topology intent.**
   Fourteen scripts are proven repeated. Keep selectors usable and one complete
   CI assertion set. Removes redundant VM/image/resource demand; actual wall
   gain needs measurement because most execution overlaps the critical path.
3. **Shard persistence's twelve variants across a small number of independent
   VMs, with explicit aggregate resource accounting.** Targets measured58m14
   serial work. Keep all releases/layouts, old-to-new transitions, repeat
   activation, failures and data checks. Extra boots, closure copies and memory
   may offset gains. Merely raising script jobs on the shared VM risks mount,
   activation and capacity interference; do not assume safe independence.
4. **Shard NFS by protocol on independent VMs.** Preserve all66 examples,
  100cycles and ordered per-protocol setup/cleanup. Targets a66m46 serialized
   test, including36m37 cycle work. More VM/I/O demand; NFS was not final on
   Nov18. An observed blocked-writer readiness condition could later replace
   fixed5s sleeps only if it preserves outage/race semantics and is verified.
5. **Improve preparation cache reuse/capacity from actual build logs.**
   Targets measured28m47; inspect misses and repeated image closure construction
   before tuning. Existing Nix store reuse and per-test closure preparation
   already exist; do not promise a new cache removes all preparation. Do not
   disable the phase blindly: it was introduced to prevent builds competing
   with guests for memory. Runner resource differences can materially affect
   both preparation and VM concurrency (timing owner's separate evidence).

No recommendation removes supported upgrade paths, protocol variants, stress
cycles or assertions. This package establishes source mechanisms and one run's
measured critical path; causal percentages across the whole67m48 regression,
per-command stalls and projected savings remain unmeasured.
