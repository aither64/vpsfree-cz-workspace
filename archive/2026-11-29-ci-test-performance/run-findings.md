# vpsAdmin Actions duration evidence

Investigator: implementer0. Read-only GitHub investigation on 2026-11-29;
no workflow mutations, builds, reruns or cancellations. Source/selection analysis
belongs to implementer1; architect0 owns recommendations and synthesis.

## Findings

- The reported roughly 12-hour run is real, but includes substantial waiting:
  [45903067333](https://github.com/vpsfreecz/vpsadmin/actions/runs/45903067333)
  took **12h26m40s** creation-to-final-update, with **5h02m12s before job start**
  and **7h24m27s assigned runner time**. Its `Run tests` step took 442m07s.
- Waiting is not the whole problem. The longest assigned job in the sample,
  [46230309922](https://github.com/vpsfreecz/vpsadmin/actions/runs/46230309922),
  occupied a runner **9h39m35s**, including **577m08s** in `Run tests`.
  The successful full run
  [46193471520](https://github.com/vpsfreecz/vpsadmin/actions/runs/46193471520)
  still occupied a runner **6h53m28s**.
- The selector demonstrably runs before preview/test execution. Four inspected
  full runs explicitly matched broad full-suite rules. Two selected runs really
  executed subsets: **27 scripts/22 tests** and **107 scripts/100 tests**.
  There is no observed zero-match fallback in these logs; the fallback text is
  printed as part of the shell program, which must not be mistaken for execution.
- **WebUI is the clearest critical path:** it finished last in all six inspected
  runs that executed tests, taking **76–211 minutes** as a grouped parent test.
  In the worst run it started six hours into dispatch and then ran 19 scripts
  sequentially. Other tests finished **2h14m41s** before WebUI. The successful
  full run also had a **2h08m54s** WebUI-only tail.
- The downloaded worst-run artifact supports scenario execution/throughput as
  the dominant cost, rather than hours spent compiling a kernel or one heavy
  missing dependency. Local derivation builds exist, but every child reached
  its first script within 189 seconds of dispatch. Exact build-time/cache-hit
  accounting and actual host CPU/I/O pressure were not collected.

## Scope and timing method

At 19:34:17–19:34:18 UTC, queried the last **30 completed `ci.yml` runs**, plus
one bounded active/queued snapshot. All 30 completed runs were push events;
29 were attempt 1, while cancelled 45905000812 was attempt 2. This sample covers
creation times 2026-11-26T21:54:47Z–2026-11-29T17:28:45Z. It is a recent,
cancellation-heavy sample, not a historical distribution or controlled benchmark.

`Wall` below is `run.updatedAt - run.createdAt`, an elapsed-time proxy including
queueing and finalization. `Assigned` is `job.completed_at - job.started_at` only
when a runner is assigned and steps exist. `Pre-job` is the run-creation-to-job-start
interval for those assigned jobs: it includes queue/setup and is not independently
measured runner queue time. All runs have one latest-attempt job. GitHub supplies
no CPU-time or actual resource utilization evidence in these queries.

**Important API trap:** six cancelled jobs have `runner_id=0`, empty runner name,
and no steps, yet populated start/end timestamps. Those timestamps are not
runner occupancy. The maximum wall-time example, attempt-2 45905000812, spent
17h30m31s elapsed without evidence of ever acquiring a runner. Its original
creation-to-attempt-2 interval is not an attempt-2 queue-duration measurement.

Across the sample: **15 cancelled, 9 failed, 6 successful**. The 24 assigned jobs
sum to **94.68 runner-hours** (61.21 failed, 20.98 successful, 12.49 cancelled),
including **93.57h / 98.8% in `Run tests`** and 0.92h in preview. Their pre-job
intervals sum to 42.11h; the six unassigned runs sum to 22.04h wall time. These
are sums across overlapping runs, not elapsed campaign time or CPU-hours.

## Representative job/step evidence

All times UTC. Wall proxies and inventory use the same retained 19:34:17Z run-list snapshot. Head SHAs and complete sample inventory follow below.

| Run / exact job | Creation → job start → job end | Wall / assigned / pre-job | Dominant steps |
| --- | --- | --- | --- |
| [45903067333 / 140193225587](https://github.com/vpsfreecz/vpsadmin/actions/runs/45903067333/job/140193225587) | Nov26 22:10:39 → Nov27 03:12:51 → 10:37:18 | 12:26:40 / 7:24:27 / 5:02:12 | Select 3s; preview 1m53s; Run tests 442m07s |
| [46230309922 / 141244418354](https://github.com/vpsfreecz/vpsadmin/actions/runs/46230309922/job/141244418354) | Nov29 05:42:38 → 05:53:56 → 15:33:31 | 9:50:53 / 9:39:35 / 0:11:18 | Select 4s; preview 1m58s; Run tests 577m08s |
| [46193471520 / 141129303979](https://github.com/vpsfreecz/vpsadmin/actions/runs/46193471520/job/141129303979) | Nov28 21:48:43 → 22:27:13 → Nov29 05:20:41 | 7:31:59 / 6:53:28 / 0:38:30 | Select 4s; preview 2m13s; Run tests 410m55s |
| [46005898765 / 140528852139](https://github.com/vpsfreecz/vpsadmin/actions/runs/46005898765/job/140528852139) | Nov27 13:17:57 → 13:17:58 → 14:39:34 | 1:21:37 / 1:21:36 / 0:00:01 | Select 6s; preview 2m33s; Run tests 78m37s |
| [46068555665 / 140739694648](https://github.com/vpsfreecz/vpsadmin/actions/runs/46068555665/job/140739694648) | Nov27 21:10:37 → Nov28 01:52:00 → 07:20:12 | 10:09:35 / 5:28:12 / 4:41:23 | Select 4s; preview 2m37s; Run tests 325m07s |

### Selection and actual execution

Counts come from the runner's `Running N scripts of M tests` output. Scripts
are selectable scenarios; tests are grouped parent definitions, so they differ.

| Run | Logged mode/reason | Scripts / parents | WebUI parent duration |
| --- | --- | --- | --- |
| 45903067333 | full; `api/db/seeds/test.nix` full rule | 137 / 119 | failed, 151.27m |
| 46230309922 | full; `packages/libnodectld/Gemfile.lock` full rule | 139 / 120 | failed, 211.44m |
| 46193471520 | full; `api/db/migrate/20261125120000_add_vps_evidence.rb` full rule | 139 / 121 | passed, 160.54m |
| 46021440707 | full; `nixos/modules/vpsadmin/nodectld/nixos.nix` full rule | 138 / 120 | failed, 199.95m |
| 46005898765 | selected; matched 1 runtime path; admin/node/nodectl/tx tags | 27 / 22 | passed, 75.98m; six WebUI scripts |
| 46068555665 | selected; matched 9 runtime paths; client/dns/network/node/storage/storage-backup/storage-rollback/storage-snapshot-download/supervisor/vps/webui-storage-backup-export tags | 107 / 100 | passed, 129.13m; eight WebUI scripts |
| 46067883166 | skip; no changed files | 0 / 0 | skipped; job 17s after 5h25m20s pre-job |

These are intentional `full` rules in the inspected logs, not proof that a
narrow selector has silently stopped working. The 100-parent selected example
also shows that selection can be too broad to produce quick feedback.

## Decisive failed-run artifact

[Run 46230309922 artifact 15317202478](https://github.com/vpsfreecz/vpsadmin/actions/runs/46230309922/artifacts/15317202478),
`vpsadmin-test-logs-46230309922`: 5,864,038-byte zip, 1,393 files,
SHA256 reported by upload step
`5568ce8204a557006043475b168e2f086dcd42ad76d8107b6222916a9a168c17`.
Inspected its 120 `*/test-runner.log` files and WebUI result; no further artifact
was downloaded. Relevant members: `os-test-webui-fd1a3b33/test-runner.log`,
`os-test-webui-fd1a3b33/test-result.txt`, and the job's outer runner log.

- Dispatcher starts **05:58:00.621Z**, reporting 139 scripts/120 parents.
  Initial reservations consume 88GiB of a 91.3GiB memory budget and 68 of 72
  vCPUs: five two-VM tests, one single-VM test and one zero-VM test. The log's
  “at most 120 tests” is not observed concurrency. Repeated resource-wait
  messages establish admission limits, not physical CPU or memory saturation.
- WebUI dispatches **12:01:49.438Z**. Its first script starts **12:04:58Z**
  (artifact timestamps are +0100 and converted here), a preparation interval
  of **188.56s** including local Nix work. Then 19 sequential scripts run to
  **15:32:28Z**, with the parent failing at **15:33:15.585Z**. This is about
  207½ minutes of sequential script span within a 211.44-minute parent.
- The preceding final non-WebUI test finishes **13:18:34.522Z**. WebUI alone
  extends this job by another **2h14m41s**. In successful 46193471520 it starts
  02:40:02.254Z, lasts 160.54m, and finishes 05:20:34.460Z; every other parent
  has finished by 03:11:40.102Z.
- Worst-run WebUI's largest successful script is `vps-admin-core` at 22.14m;
  `security-advisories` 19.79m, `vps-lifecycle` 18.26m and
  `storage-backup-export` 17.23m. Failing scripts are `vps-admin-ops`,
  `vps-user-ops`, and `vps-user-core`; the last two include 15s
  `locator.click` timeouts. Underlying application/test failure causes remain
  unresolved. Earlier failed runs also include non-WebUI failures, such as
  dataset-expansion task (37.85m) and nodectld watchdog (32.05m).
- All 120 children reach their first `Running script` timestamp within 188.56s
  of outer dispatch (median 58.56s). Those preparation intervals sum 131.43m
  across parallel children. This is an upper-bound bracket for builds plus
  preparation, not exact Nix duration or wall time. It cannot explain a 9½h
  job as heavy compilation alone.
- The 120 artifact logs contain 356 **unique** `building '/nix/store/…'` paths,
  with no repeated derivation in that run and no Linux kernel build marker.
  WebUI builds 21 small configuration/system/image/suite derivations.
  This establishes local realization work but not cache-hit rates, cold-cache
  cost or cross-head reuse. Shared dependencies may already have been built by
  another child; no claim is made that every child builds an entire system.
- Preview and execution each log a different `test-runner-repository-source`
  derivation. Preview costs roughly 2–3m in these examples. Its repeated
  metadata/preparation is real but much smaller than scenario throughput.
  Source causality and cross-head invalidation are covered by implementer1.

## Ranked implications for synthesis

1. **Shorten WebUI's serial critical path and admit it early.** Its last-finisher
   recurrence is stronger evidence than generic cache tuning. Long-test-first
   dispatch can overlap more WebUI time with the other parents; splitting scripts
   into independently isolated groups could remove serial span but needs the
   fixture/resource-safety analysis from the source owner. The observed 2h09–2h15
   solo tail is an opportunity bound, not a demonstrated saving.
2. **Reduce unnecessary suite breadth without losing coverage.** Preserve safe
   full fallbacks; review broad rules/tags and per-push diff semantics with the
   source owner. The observed selected 22-parent run costs 1h22, whereas 100-parent
   selection costs 5h28. Different heads/runners prevent a causal speedup estimate.
3. **Prevent obsolete/redundant runner work with coverage-aware scheduling.**
   Queue/setup is material, and failed/cancelled assigned jobs consume 73.70 of
   the 94.68 runner-hours. Do not simply cancel earlier pushes if the replacement
   only selects its own last-commit diff; cumulative coverage must be preserved.
   Cancellation semantics and desired complete-suite policy need architect/lead
   design, not a read-only investigation action.
4. **Keep build improvements proportional.** Reusing preview metadata/source
   and first-party closures may help, but this artifact gives no basis for blaming
   a multi-hour cold-cache/kernel build. Record phase times and cached/local
   realization receipts before promising build-related savings. Diagnose the
   observed browser failures with focused reproduction rather than rerunning a
   complete multi-hour suite for each small fix.

## Active snapshot (not monitored)

Run list captured 19:34:17Z; job details captured approximately 19:35Z. No queued
runs were returned. These are point observations, not a watcher or final outcomes.

| Run / job | Event / head | Job observation |
| --- | --- | --- |
| [46281873289 / 141405660873](https://github.com/vpsfreecz/vpsadmin/actions/runs/46281873289/job/141405660873) | push; `8df386afd5c32d8c03589fa4bd60f77509780a90` | listed active, then job completed cancelled 19:35:06Z; assigned 16:54:16Z |
| [46281182789 / 141403482426](https://github.com/vpsfreecz/vpsadmin/actions/runs/46281182789/job/141403482426) | push; `0e6c892e8543fcd8ede0769ad8bb9761f90d1e84` | active; assigned 19:21:25Z, run created 15:56:20Z |
| [46253619225 / 141317198109](https://github.com/vpsfreecz/vpsadmin/actions/runs/46253619225/job/141317198109) | schedule; `e1ec33c7090c4d1cb94c0955f945c41a62604e87` | active; assigned 10:44:34Z, run created 10:42:17Z |

## Reproduction and limits

Read-only commands, run from the workspace (no checkout required):

```sh
gh run list -R vpsfreecz/vpsadmin --workflow ci.yml --limit 30 --status completed \
  --json databaseId,workflowName,status,conclusion,createdAt,startedAt,updatedAt,headSha,headBranch,url,event,attempt
gh api 'repos/vpsfreecz/vpsadmin/actions/runs?per_page=100&status=in_progress'
gh api 'repos/vpsfreecz/vpsadmin/actions/runs?per_page=100&status=queued'
gh api 'repos/vpsfreecz/vpsadmin/actions/runs/RUN_ID/jobs?per_page=100&filter=latest'
gh api --allow-escape-sequences repos/vpsfreecz/vpsadmin/actions/jobs/JOB_ID/logs
gh api repos/vpsfreecz/vpsadmin/actions/runs/RUN_ID/artifacts
gh api repos/vpsfreecz/vpsadmin/actions/artifacts/15317202478/zip
```

Job API fetched once for every sample run. Seven completed job logs inspected;
artifact metadata read for three failed examples; only 46230309922 artifact fetched.
The first log API attempt refused terminal escape sequences; the read was retried
with `--allow-escape-sequences` into local files, not printed as raw logs.
All raw JSON, logs and the extracted artifact remain in `raw/`, verified ignored
and untracked before/after retention. They are disposable; this compact report
contains the durable evidence. No secrets/raw guest values retained here.

Limits: latest-attempt job data only; no original attempt1 job history for the
attempt2 cancelled example; `updatedAt` is not a dedicated finished timestamp;
no billing/CPU/IO pressure, cache telemetry or controlled timing experiment;
no live host inspection; no proof of why jobs waited; and no general conclusion
about all Actions workflows from this integration-focused sample. No new tests
were appropriate for read-only findings. Lead owns tracking and commits.

## Completed sample inventory

All times UTC; full heads are exact. `—` means no assigned-runner evidence.

| Run (attempt) | Created | Head SHA | Result | Wall | Assigned | Pre-job |
| --- | --- | --- | --- | --- | --- | --- |
| [46289804486](https://github.com/vpsfreecz/vpsadmin/actions/runs/46289804486) (1) | 2026-11-29T17:28:45Z | `8df386afd5c32d8c03589fa4bd60f77509780a90` | cancelled | 1:59:38 | — | — |
| [46248374306](https://github.com/vpsfreecz/vpsadmin/actions/runs/46248374306) (1) | 2026-11-29T09:38:05Z | `0e6c892e8543fcd8ede0769ad8bb9761f90d1e84` | cancelled | 6:26:55 | 0:28:04 | 5:58:50 |
| [46230309922](https://github.com/vpsfreecz/vpsadmin/actions/runs/46230309922) (1) | 2026-11-29T05:42:38Z | `cd5f2c65c3b548f5f920495ef2c3dc5805c27558` | failure | 9:50:53 | 9:39:35 | 0:11:18 |
| [46213641918](https://github.com/vpsfreecz/vpsadmin/actions/runs/46213641918) (1) | 2026-11-29T01:59:05Z | `e1ec33c7090c4d1cb94c0955f945c41a62604e87` | failure | 7:32:29 | 6:24:12 | 1:08:16 |
| [46196000137](https://github.com/vpsfreecz/vpsadmin/actions/runs/46196000137) (1) | 2026-11-28T22:18:40Z | `2eb7974d0d463a906a965ff80986ff7031d29cc1` | failure | 6:46:29 | 5:58:09 | 0:48:19 |
| [46193471520](https://github.com/vpsfreecz/vpsadmin/actions/runs/46193471520) (1) | 2026-11-28T21:48:43Z | `0fd224ed2145eb2f213ebc2624d15728d008942f` | success | 7:31:59 | 6:53:28 | 0:38:30 |
| [46193014266](https://github.com/vpsfreecz/vpsadmin/actions/runs/46193014266) (1) | 2026-11-28T21:43:14Z | `c7e731c0fa313d807fece70884710f9c9e2494cf` | cancelled | 0:40:41 | 0:32:07 | 0:08:33 |
| [46189779861](https://github.com/vpsfreecz/vpsadmin/actions/runs/46189779861) (1) | 2026-11-28T21:05:37Z | `e7f4dd790d63c00d07c18f321c4132791c487a91` | cancelled | 0:42:38 | — | — |
| [46184554696](https://github.com/vpsfreecz/vpsadmin/actions/runs/46184554696) (1) | 2026-11-28T20:05:38Z | `b503001cb21929ac141d5e24611d8bf04bfc5c6c` | cancelled | 1:02:16 | — | — |
| [46179585942](https://github.com/vpsfreecz/vpsadmin/actions/runs/46179585942) (1) | 2026-11-28T19:08:23Z | `e1ec33c7090c4d1cb94c0955f945c41a62604e87` | success | 6:40:37 | 6:23:33 | 0:17:03 |
| [46179295769](https://github.com/vpsfreecz/vpsadmin/actions/runs/46179295769) (1) | 2026-11-28T19:05:09Z | `098a8e3f565e65961097f0221a0884ceb8e83e70` | cancelled | 2:46:29 | 1:55:27 | 0:51:01 |
| [46143580386](https://github.com/vpsfreecz/vpsadmin/actions/runs/46143580386) (1) | 2026-11-28T12:13:28Z | `53f3e1c2be328b96f295e3c6331c5e3f48285e2b` | cancelled | 6:53:57 | 2:22:17 | 4:31:40 |
| [46141512299](https://github.com/vpsfreecz/vpsadmin/actions/runs/46141512299) (1) | 2026-11-28T11:47:17Z | `425458447af34477754f722d0351ee6c0734f24b` | cancelled | 0:28:12 | — | — |
| [46130995797](https://github.com/vpsfreecz/vpsadmin/actions/runs/46130995797) (1) | 2026-11-28T09:33:05Z | `bd5e87cd7c830a1a3ddc0c3ab0b709e27af0ecec` | success | 9:14:23 | 6:19:27 | 2:54:55 |
| [46111846831](https://github.com/vpsfreecz/vpsadmin/actions/runs/46111846831) (1) | 2026-11-28T05:22:52Z | `8a2c9abb8b6beaee946b51a7fc0d6eb3b54cd50b` | cancelled | 6:26:53 | 5:49:45 | 0:37:07 |
| [46068555665](https://github.com/vpsfreecz/vpsadmin/actions/runs/46068555665) (1) | 2026-11-27T21:10:37Z | `6c45b87ab4f1934f90f0575f58e1149e72c8f0b6` | failure | 10:09:35 | 5:28:12 | 4:41:23 |
| [46067883166](https://github.com/vpsfreecz/vpsadmin/actions/runs/46067883166) (1) | 2026-11-27T21:04:41Z | `6c45b87ab4f1934f90f0575f58e1149e72c8f0b6` | success | 5:25:38 | 0:00:17 | 5:25:20 |
| [46043063780](https://github.com/vpsfreecz/vpsadmin/actions/runs/46043063780) (1) | 2026-11-27T17:35:39Z | `12f02d1f0b9d941212b8282ad10684cb842fbcc0` | failure | 8:16:11 | 3:22:42 | 4:53:28 |
| [46027092491](https://github.com/vpsfreecz/vpsadmin/actions/runs/46027092491) (1) | 2026-11-27T15:41:09Z | `bc014cdeab49961e076a4fd585c38378ccccb7be` | failure | 10:29:11 | 6:30:55 | 3:58:15 |
| [46021440707](https://github.com/vpsfreecz/vpsadmin/actions/runs/46021440707) (1) | 2026-11-27T15:03:26Z | `a8ef7163832f3c246bb3927f00d68dd5a001818b` | failure | 8:31:13 | 8:31:11 | 0:00:02 |
| [46005898765](https://github.com/vpsfreecz/vpsadmin/actions/runs/46005898765) (1) | 2026-11-27T13:17:57Z | `a8ef7163832f3c246bb3927f00d68dd5a001818b` | success | 1:21:37 | 1:21:36 | 0:00:01 |
| [46005078324](https://github.com/vpsfreecz/vpsadmin/actions/runs/46005078324) (1) | 2026-11-27T13:12:16Z | `6dd2e06b51ee54ee57e9e115e849717a6223094e` | failure | 7:53:00 | 7:52:58 | 0:00:02 |
| [46002774278](https://github.com/vpsfreecz/vpsadmin/actions/runs/46002774278) (1) | 2026-11-27T12:56:04Z | `f3a74127a30fffc9d14a26100636ce2cfed91110` | cancelled | 0:22:26 | 0:22:24 | 0:00:02 |
| [46001497953](https://github.com/vpsfreecz/vpsadmin/actions/runs/46001497953) (1) | 2026-11-27T12:46:45Z | `258a62e4ac7234639aecebf6cdce726ef9c5fcd7` | cancelled | 0:09:58 | 0:09:55 | 0:00:02 |
| [45992192329](https://github.com/vpsfreecz/vpsadmin/actions/runs/45992192329) (1) | 2026-11-27T11:38:54Z | `fb1a387147397654addfa6a1d4369eb6ee56e14f` | success | 0:00:21 | 0:00:18 | 0:00:02 |
| [45990245752](https://github.com/vpsfreecz/vpsadmin/actions/runs/45990245752) (1) | 2026-11-27T11:24:39Z | `d5c30654e8f0b89a602f730cbce41d3a2e4f155a` | cancelled | 0:15:54 | 0:15:52 | 0:00:02 |
| [45985677817](https://github.com/vpsfreecz/vpsadmin/actions/runs/45985677817) (1) | 2026-11-27T10:51:58Z | `830242d322cb8762d7cd152150ab37c79ec82de6` | cancelled | 0:33:54 | 0:33:51 | 0:00:02 |
| [45905000812](https://github.com/vpsfreecz/vpsadmin/actions/runs/45905000812) (2) | 2026-11-26T22:28:24Z | `cc494afeca6757a7cafb7476271e0342e7347b1b` | cancelled | 17:30:31 | — | — |
| [45903067333](https://github.com/vpsfreecz/vpsadmin/actions/runs/45903067333) (1) | 2026-11-26T22:10:39Z | `e046879320e1e362d525462eeca3a33761246dc5` | failure | 12:26:40 | 7:24:27 | 5:02:12 |
| [45901322117](https://github.com/vpsfreecz/vpsadmin/actions/runs/45901322117) (1) | 2026-11-26T21:54:47Z | `7b201e8e390dca888e78688fcaaad1cf6e9db2a0` | cancelled | 0:19:04 | — | — |


## Observed results after implementation — package0380, 2026-12-03

Existing successful hosted evidence now answers the performance question. No
new test, CI request/download, source/Git read or benchmark was run for this
comparison. Prior0378 was closed and all effects joined; fresh current identity
and roster42 retained implementer0/Sol xhigh/workspace_write/full_access.

| Observation | Before: successful full46193471520 | After: successful46893630151 attempt2 | Observed difference |
| --- | --- | --- | --- |
| Assigned native integration job | 6h53m28s | 5h25m32s | 1h27m56s shorter, 21.27% |
| WebUI grouped parent, 19 scripts | 160.54min | 28.24644min (1694.786611433s) | 132.29356min shorter, 82.41%; 5.68x ratio |
| Required native inventory | 139 scripts / 121 parents | 142 scripts / 124 parents, all pass | Coverage/architecture changed |
| WebUI configured admission resources | 3 VMs / 24GiB / 16 vCPUs | 1 VM / 2GiB / 2 vCPUs | Reservation reduction, not measured utilization |

The current19 WebUI script elapsed times sum to1476.354431492s (24.60591min).
That sum differs from the1694.786611433s parent duration by218.43218s; this is
an overhead bracket, not an isolated preparation measurement. Parent duration,
script-time sum, reserved VM resources and assigned job wall time are distinct.

The new WebUI uses a lightweight packaged PHP/browser fixture VM instead of the
old real cluster. Its browser display/interaction contract, separate real
PHP/API wire proof and physical backend tests have different responsibilities.
The current native result has122 backend,19 mock-browser and1 wire script,
all passing; final qualified=true. Different source heads, architecture/coverage,
preparation/cache context and runner conditions prevent controlled causal
attribution of the observed reductions. A faster successful full/native result
is nevertheless directly observed. The original12h26m40s complaint included
5h02m12s before job start and7h24m27s assigned time; it is not a12-hour execution
baseline. No queue-delay improvement was measured here.

Attempt2 reused successful prerequisite/component jobs from attempt1. Its
40575 assigned-job-seconds work_observation was explicitly incomplete and
includes retained prerequisite work. Neither that snapshot nor the native job
interval is a measured fresh rerun of all components or total compute cost.
Original failures, diagnostic limits and recovery evidence remain unchanged.

Existing final P1 regression/release evidence also supports narrower ordinary
selection: a private advisory helper selects1 browser script rather than the
old19-browser umbrella (old alert/support backend obligations also existed);
auth.spec.cjs selects its1 browser script without unrelated backend auth cases;
a test-owned backend scenario selects its1 exact parent rather than a runtime
domain. Exact old total subset counts for the latter examples are unavailable
in these bounded records and are not inferred from obsolete proposal counts.
These are demonstrated selection/work reductions with independent required
component checks; no post-baseline ordinary feature-push latency measurement
was established. Full/manual qualification does not measure typical push time.

Exact sources: existing raw/jobs-46193471520.json job141129303979 (head0fd224ed)
and run-findings historical WebUI160.54min; raw/logs-46193471520.txt:1471 records
old WebUI reservation. R/.gems/p1-0379/jobs-attempt2.json job143832119072 binds
23:14:35Z–04:40:07Z and headb0f677f4. Its qualification.json SHA256
005574bdd56dd0ded217f4bd30e462a843f2ba22dd1190a19f3a3c8e229024d9 contains
parent_results[id=webui], all19 script_results and work_observation. The exact
native.zip member results/inputs/fd1a3b33a0876bb466e75f49c840ae0fbbcff19958a24c126778afcadb9299c3-final-9f4d004c77b6e131324158eb23ef0e06c2b0c5192d98b051603e4a1aa9b841e2.json
records current resources and testScriptJobs=1. Final P1 release/regression
scopes are in p1-evidence.md (final reconciliation and retained current selector
passes); qualification-findings.md supplies the historical pre-change mappings,
not current proposal authority. No selector execution or new evidence campaign.

All derivation/read/tool/message/prose effects joined; READ/EVIDENCE capacity
released. Lead owns acceptance, final user wording/state and continuation.
