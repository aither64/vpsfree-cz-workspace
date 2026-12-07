# Historical GitHub Actions CI timings

Collected 2026-12-07 by implementer0 for the bounded investigation package. Repository: `vpsfreecz/vpsadminos`; current default branch: `staging`; workflow `.github/workflows/ci.yml` (ID 162100852). Read-only GitHub API queries; no code changes, builds or CI dispatches.

## Findings

Successful full push runs confirm a test-job increase from roughly 49–61 minutes in August/early September to 103–146 minutes in the selected November successes. The recent December 7 successes take 128–223 minutes for the test job. Queue delays and build checks can add substantial independent wall time.

Matched illustrative endpoints are August 25 run **32848649553**, head `b8d492b153bf33dfa8725cd0b071191ce8086ce5`, and November 18 run **44221856155**, head `ccd51ed38ebffa2e744f7f8847668bc2e3413378`. Both are successful `push` runs on `staging`, attempt 1, using the ordinary CI selection. These are comparable workflow invocations, not a controlled identical-input/hardware benchmark.

Their complete workflow critical spans are **1:03:30 → 2:08:47 (+1:05:17)**. Exact elapsed accounting: test job **+1:07:48**; build job **−0:00:34**; initial scheduling delay **−0:00:48**; build-to-test gap **+0:01:36**; post-test livepatch tail **−0:02:45**. Thus the increase in this pair is overwhelmingly inside `Run tests`, rather than the OS build or queue.

## Successful-run timeline and overlap accounting

All rows below: full default-branch `push`, conclusion `success`, attempt **1**. Durations are `h:mm:ss` from second-resolution API timestamps. This is a bounded sample, not a population performance distribution.

- Initial = build start minus run `created_at`; includes API/orchestration and runner scheduling delay.
- Build = build completion minus build start.
- Gap = test start minus build completion; mostly test-job scheduling wait. Job `created_at` distinguishes its queue component from small orchestration delays.
- Test = test-job completion minus test-job start; includes discovery/preparation and runtime.
- Tail = latest completion of any job minus test completion.
- Whole = latest completion of any job minus workflow `created_at`. **Initial + Build + Gap + Test + Tail = Whole**. Parallel livepatch jobs are never added together or to the full test duration.

| UTC date / linked run | Initial | Build | Gap | Test | Tail | Whole |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 2026-08-08 [31276329294](https://github.com/vpsfreecz/vpsadminos/actions/runs/31276329294) | 0:00:01 | 0:00:14 | 0:00:02 | 0:49:01 | 0:00:00 | 0:49:18 |
| 2026-08-18 [32190301642](https://github.com/vpsfreecz/vpsadminos/actions/runs/32190301642) | 0:00:42 | 0:01:43 | 0:18:45 | 1:00:36 | 0:00:00 | 1:21:46 |
| 2026-08-25 [32848649553](https://github.com/vpsfreecz/vpsadminos/actions/runs/32848649553) | 0:00:50 | 0:04:03 | 0:02:00 | 0:53:52 | 0:02:45 | 1:03:30 |
| 2026-09-02 [33670276663](https://github.com/vpsfreecz/vpsadminos/actions/runs/33670276663) | 0:07:22 | 0:00:21 | 0:08:42 | 0:52:46 | 0:00:00 | 1:09:11 |
| 2026-09-03 [33726231479](https://github.com/vpsfreecz/vpsadminos/actions/runs/33726231479) | 0:00:03 | 0:02:11 | 0:00:02 | 0:49:05 | 0:00:00 | 0:51:21 |
| 2026-09-07 [34145897494](https://github.com/vpsfreecz/vpsadminos/actions/runs/34145897494) | 0:00:02 | 0:02:15 | 0:00:02 | 0:42:26 | 0:00:00 | 0:44:45 |
| 2026-11-14 [43654873747](https://github.com/vpsfreecz/vpsadminos/actions/runs/43654873747) | 0:00:02 | 0:14:12 | 0:00:01 | 3:00:18 | 0:00:00 | 3:14:33 |
| 2026-11-15 [43692440726](https://github.com/vpsfreecz/vpsadminos/actions/runs/43692440726) | 0:00:02 | 0:21:32 | 0:00:01 | 1:42:47 | 0:00:00 | 2:04:22 |
| 2026-11-18 [44221856155](https://github.com/vpsfreecz/vpsadminos/actions/runs/44221856155) | 0:00:02 | 0:03:29 | 0:03:36 | 2:01:40 | 0:00:00 | 2:08:47 |
| 2026-11-28 [46176837933](https://github.com/vpsfreecz/vpsadminos/actions/runs/46176837933) | 0:19:31 | 0:24:16 | 0:07:52 | 2:26:08 | 0:00:00 | 3:17:47 |
| 2026-12-07 [47744728293](https://github.com/vpsfreecz/vpsadminos/actions/runs/47744728293) | 0:00:02 | 0:30:24 | 0:00:02 | 2:07:41 | 0:00:00 | 2:38:09 |
| 2026-12-07 [47781030976](https://github.com/vpsfreecz/vpsadminos/actions/runs/47781030976) | 0:00:02 | 0:22:58 | 0:00:01 | 3:43:15 | 0:00:00 | 4:06:16 |
| 2026-12-07 [47829589381](https://github.com/vpsfreecz/vpsadminos/actions/runs/47829589381) | 0:00:02 | 0:24:21 | 0:01:09 | 2:23:43 | 0:00:00 | 2:49:15 |

August 25's Intel livepatch job starts at 13:38:25Z, overlaps the test until 13:38:36Z and ends at 13:41:21Z. Its queue delay overlaps the test; only the 2:45 after the test is added in the accounting above. All recent sampled November/December workflows have two jobs, with `build → test` and no parallel livepatch jobs.

The first successful full push run after the September 8 success in the retained default-branch success listing is November 14 **43654873747**; its test job is already 3:00:18. The intervening October 14 success **38503793221**, head `1150e37b1cc997b1728f2fda806a3433ef55b798`, is a manually filtered `workflow_dispatch` (`upgrade/from-6.18-guests-v1`) and is excluded. No precise first successful regression commit can be established across this gap.

### Exact successful-run heads

| Run | Full head SHA |
| --- | --- |
| 31276329294 | `02dfcc956bff56a2fb3dbce734dba259b9dfb123` |
| 32190301642 | `b0646d988cc8af3427a7997a1a00b06beb702acf` |
| 32848649553 | `b8d492b153bf33dfa8725cd0b071191ce8086ce5` |
| 33670276663 | `ee6d2f99d3c2ac51d4cbea54e1922808f345299d` |
| 33726231479 | `6bdf458fd9105379860234ff33d352e55844f08f` |
| 34145897494 | `2166e5934fe1167ed4c5af67c744bdf3b12df0d5` |
| 43654873747 | `42122b99b93becf6b84d109e53cb48d2b36538a5` |
| 43692440726 | `78b4c02480fad346ccccbdde9f219c4f2929c608` |
| 44221856155 | `ccd51ed38ebffa2e744f7f8847668bc2e3413378` |
| 46176837933 | `72e49d574a7c965a3869b56195ec72b46bc5632d` |
| 47744728293 | `5464ed3bc5265d48bf3879ec674e34c150c66f13` |
| 47781030976 | `ed4f459dc967f0f40bbab1b869bc88f831c4ab9b` |
| 47829589381 | `e5c0b2c82c4da0de069ba481c630f1f88f1a492b` |

## Retained test-log phase breakdown

The API's `Run tests` step contains both image preparation and VM/test runtime; treating its whole duration as VM execution is incorrect.

| Run / test runner | Selected tests / scripts | `Run tests` step | Preparation interval | Reported runtime | Runtime RAM / CPUs; preparation jobs |
| --- | --- | ---: | ---: | ---: | --- |
| [44221856155 / 134526873660](https://github.com/vpsfreecz/vpsadminos/actions/runs/44221856155/job/134526873660), runner3 | 110 / 324 | 2:01:28 | 0:28:47.144 | 1:31:38.49 | 90.0 GiB / 72; 11 |
| [47744728293 / 146394764427](https://github.com/vpsfreecz/vpsadminos/actions/runs/47744728293/job/146394764427), runner1 | 114 / 321 | 2:07:29 | 0:31:37.813 | 1:33:20.63 | 91.1 GiB / 72; 11 |
| [47781030976 / 146511556879](https://github.com/vpsfreecz/vpsadminos/actions/runs/47781030976/job/146511556879), runner5 | 114 / 321 | 3:43:02 | 0:26:30.508 | 3:13:17.51 | 38.8 GiB / 45; 4 |
| [47829589381 / 146680035275](https://github.com/vpsfreecz/vpsadminos/actions/runs/47829589381/job/146680035275), runner3 | 114 / 321 | 2:23:32 | 0:30:27.915 | 1:50:38.46 | 90.8 GiB / 72; 11 |

November 18 preparation is explicitly 02:23:20.457Z → 02:52:07.601Z. Discovery before preparation accounts for about another minute; step/job setup and teardown are small. December 7 runner1 logs the preparation-capacity line at 04:19:58.493Z but prints its `Preparing 114 selected tests` line only at completion (04:51:36.307Z); the 31:37.813 interval therefore uses the capacity line, not that late announcement. The other preparation intervals use `Preparing …` through `Preparation complete` timestamps.

Runner5 is a meaningful capacity outlier: assigned RAM 48 GiB rather than 100 GiB, with an 8 GiB reserve and only 4 preparation jobs. Its runtime pool is 38.8 GiB versus about 91 GiB elsewhere. A typical one-VM test reserves 8 GiB; logs show resource waits. `--jobs auto` prints the selected-test-count ceiling, not actual concurrency. Three December heads differ and order/contention may vary, so these observations support a capacity contribution but do not measure an isolated runner speed ratio.

### Longest cases and critical tail

These test durations overlap other tests; **do not sum them as workflow wall time**. Start times below are resource reservation/launch timestamps; end times are test completion lines. The reported duration closely matches that interval.

| Run | Runtime starts UTC | NFS start → end UTC / duration | Persistence-upgrade start → end UTC / duration | Last finisher |
| --- | --- | --- | --- | --- |
| 44221856155 | 02:52:07.610 | 02:52:07.665 → 03:58:54.129 / 1:06:46.46 | 03:25:31.325 → 04:23:46.100 / 0:58:14.77 | persistence |
| 47744728293 | 04:51:36.315 | 05:21:42.313 → 06:24:56.946 / 1:03:14.63 | 04:52:27.528 → 05:54:03.600 / 1:01:36.07 | NFS |
| 47781030976 | 09:23:35.948 | 09:25:09.672 → 10:44:10.731 / 1:19:01.06 | 11:07:33.875 → 12:23:32.716 / 1:15:58.84 | other test(s), runtime ends 12:36:53.461 |
| 47829589381 | 14:19:31.200 | 14:19:31.233 → 15:41:19.634 / 1:21:48.39 | 15:00:52.610 → 16:10:09.656 / 1:09:17.03 | persistence |

`osctl/nfs-cancellation` and `dist-config/nixos-persistence-upgrade` dominate recent case durations. On November 18 persistence starts **33:23.715 after runtime begins** and finishes last. Runtime minus the longest observed case is **24:52.03**; this is idealized scheduling headroom above the observed case-duration floor, not a predicted saving. Moving work changes contention/durations. On the latest run persistence starts **41:21.410 late** and also finishes last.

For shared older cases, October 5 → November 18 observed test durations are: `dist-config/netif-routed` 1356.57 → 1514.02 seconds; `dist-config/start-stop` 1293.05 → 1334.54 seconds; `system/install` 1104.22 → 983.48 seconds; `kernel/vpsadminos` 1314.66 → 1940.72 seconds. Old October evidence is a failed suite and input changes remain, so this is not a controlled per-case regression benchmark.

## Build and queue contributions beyond the matched pair

Latest December 7 build job **146664662105** takes 24:21. Its slowest steps are NixOS persistent activation **11:59**, guest compatibility/generated-flake checks **8:52**, disk-image checks **1:12 + 0:41**, while `Build toplevel closure` itself is only **0:56**. The first two checks consume **20:51 (86%)** of build-job time. November 18's mostly warm build takes 3:29, dominated by guest-compatibility checking **3:07**, with the toplevel step **0:00** at API resolution. The August 25 build takes 4:03, with toplevel **1:34** and disk-image checks **1:08 + 0:45**. These timings do not prove global cache-hit rates.

Queue-heavy examples must not be interpreted as slow test execution:

| Successful push / attempt 1 | Head | Initial scheduling | Build→test gap | Build | Test | Whole |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| [47408792341](https://github.com/vpsfreecz/vpsadminos/actions/runs/47408792341), Dec4 | `86360baac0531dc262c59108b6838f942e2b7b4f` | 0:19:27 | 1:39:41 | 0:18:49 | 2:47:42 | 5:05:39 |
| [47224508810](https://github.com/vpsfreecz/vpsadminos/actions/runs/47224508810), Dec3 | `0b63ba353659632a98efa9b8e1e6722cd8718c81` | 1:55:59 | 4:05:31 | 0:21:09 | 2:49:12 | 9:11:51 |

## Bounded onset evidence, kept separate from successes

All following are ordinary staging push, attempt 1, **failed** suite runs. They establish observed workload/timing changes, not successful baseline equivalence or a causal regression commit.

| Run / head | Selected tests / scripts | Test-job time | Reported runtime | Evidence |
| --- | --- | ---: | ---: | --- |
| [34688125397](https://github.com/vpsfreecz/vpsadminos/actions/runs/34688125397), Sep12, `15802517e2d92dda4ddc07ebac3d1d7ea087b430` | 80 / 270 | 0:47:16 | 0:46:10.67 | 78 tests successful; RAM91.2GiB/72CPU |
| [37291940666](https://github.com/vpsfreecz/vpsadminos/actions/runs/37291940666), Oct5, `f85e7ae1f9599c0f4600df2b95e8873d7aca16e5` | 80 / 270 | 0:47:53 | 0:46:37.40 | 78 tests successful; RAM90.9GiB/72CPU |
| [38221354272](https://github.com/vpsfreecz/vpsadminos/actions/runs/38221354272), Oct12, `1b889c62ff3ab727c58670e3604989c785c82f43` | 125 / 322 | 3:21:29 | 3:19:50.46 | 99 tests successful; repeated ~120s loadavg assertion failures; many upgrade/from-6.18 cases; RAM90.0GiB/72CPU |
| [40296454457](https://github.com/vpsfreecz/vpsadminos/actions/runs/40296454457), Oct26, `d9be8c4bada590c0405df85444600d40e6f3caa6` | 109 / 317 | 2:18:41 | 1:43:14.12 | 108 tests successful; preparation34:02.193; NFS68:40.02, persistence60:49.90 |

Thus the sampled test-job increase appears **between October 5 and October 12**, before the source owner's October 17 prebuild introduction. Prebuild adds a visible serial phase now, but cannot alone explain the earlier onset. Failed October timeouts/assertion failures prevent direct attribution of their excess to useful successful execution.

## Collection method and limits

Used `gh api repos/vpsfreecz/vpsadminos`, workflow metadata, successful staging run pages (109 results; first100 plus remaining9), bounded September/October staging listings, `/actions/runs/{id}/jobs?per_page=100`, and `/actions/jobs/{job_id}/logs`. No sampled run exceeds the100-job page size. Timing calculations use each job's actual start/end; rerun attempt2 samples and manually filtered runs are excluded from comparison tables.

**Do not use workflow `updated_at` as completion**: older runs have values months after execution. Whole spans above use latest actual job completion. All comparison runs are attempt1, so workflow creation and attempt start agree; mixed-attempt job timestamps are not combined.

August25 test-job log **97805587114** and September2 test-job log **100384468813** return **HTTP410** on December7. Job/step metadata survives, but those successful historical per-test timings, selection lists, preparation internals and cache details cannot be recovered from these log endpoints. September12 and October5 failed logs remain downloadable and supply qualified older workload evidence. Current logs are intact. No expired artifact recovery or remote runner inspection was attempted.

Raw JSON/logs are untracked disposable files in `/tmp/2026-12-07-test-suite-performance-timings/`; the durable evidence is this note and its source links. `gh api --allow-escape-sequences` was needed to save recent logs containing ANSI escapes. No product documentation change is useful for this investigation-only package.

Session portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-07-test-suite-performance/
