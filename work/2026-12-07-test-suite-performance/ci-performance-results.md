# CI performance: frozen baseline and pending comparison

Baseline preparation by implementer3, 2026-12-07. This package is complete and
parked pending final reviewed implementation heads and completed after-run
inputs. No CI launch, monitoring, build, test, source edit or commit was performed.
Only this file and disposable untracked `ci-performance-raw/` were written.
Architect0 owns the measurement design; the lead owns dispatch and acceptance.

## Source and comparison boundary

Fresh read-only SSH remote queries still found OS default `staging` at
`f2b3b9820d7b4d59a28d2b11a506b3ab098bba70` and vpsAdmin default `master` at
`c45b205fc75ce7705d78454f7af90209bb8b7cf3`. These are the inspected implementation
bases, not future final heads. vpsAdmin's existing provider pin is
`e9d55bada43c888ae91139d549d156a0831817de`.

Current scope is descending static scheduling-cost groups with randomness
within each group, calibrated costs and maintenance instructions in both
repositories, and removal of eight duplicate kernel script executions through
four OS wrappers. No affected-path selection, NFS profile reduction or resource
change is part of this comparison. Full NFS and all persistence variants remain.

## Existing completed baseline receipts

Both runs below completed successfully on **attempt 1**. Logs and attempt-scoped
job metadata were retained; this is a bounded two-run collection, not a new
historical survey. Existing [timing evidence](run-timings.md),
[OS calibration](vpsadminos-costs.md) and [vpsAdmin calibration](vpsadmin-costs.md)
remain applicable within their recorded limits.

| Repository / linked run | Exact source | Scope and native job | Baseline strength |
| --- | --- | --- | --- |
| OS [47858054301](https://github.com/vpsfreecz/vpsadminos/actions/runs/47858054301) | `f2b3b9820d7b4d59a28d2b11a506b3ab098bba70` | Unfiltered ordinary `ci` push; [146777776817](https://github.com/vpsfreecz/vpsadminos/actions/runs/47858054301/job/146777776817); 114 parents / 321 scripts | Exact implementation base. Source-matched before observation; no new OS baseline needed |
| vpsAdmin [47162634658](https://github.com/vpsfreecz/vpsadmin/actions/runs/47162634658) | `89d6bd6d95bd5d3e0c5154087af186619512823d` | Manual `mode=full`; [144460066158](https://github.com/vpsfreecz/vpsadmin/actions/runs/47162634658/job/144460066158); 125 parents / 145 scripts | Full current inventory, older source. Historical comparison, not an isolated current-base benchmark |

The OS run's branch was `2026-12-05-gc-affinity-regression-120-delivery`; its SHA
equals current staging exactly. Branch name does not weaken source equality.
The latest completed default-branch OS full success in the bounded listing was
[47829589381](https://github.com/vpsfreecz/vpsadminos/actions/runs/47829589381),
head `e5c0b2c82c4da0de069ba481c630f1f88f1a492b`; reuse its existing timing record
as context rather than replacing the stronger exact-base run.

For both chosen runs, the contiguous native printed script selection equals
the admitted script set and completed-message set: **321/321 OS** and
**145/145 vpsAdmin**, with no duplicate IDs. All parents have final completion
messages and native summaries report 114 and 125 successful tests. The OS
driver/rspec fixture's intentional failure is covered by native expected-result
accounting; it is not an ordinary failed baseline. Full exact ID lists and
parent start/end timestamps are in the raw inventory JSON files below.

A bounded exact-head API query returned no `ci.yml` runs for vpsAdmin base
`c45b205...`. The most recent completed full schedule,
[47639416353](https://github.com/vpsfreecz/vpsadmin/actions/runs/47639416353)
at `f2192db212dedd32bf4deec631154c3055c757f4`, failed and is not a successful
timing baseline. The later successful push run 47563655644 selected only six
parents and cannot substitute for full. Between chosen full run 47162634658 and
current base, 28 files changed, including browser scenarios, PHP behavior and
packaged dependencies; inventory equality alone does not remove that confounder.

## Capacity and phase measurements

| Native capacity | OS exact-base run | vpsAdmin older full run |
| --- | --- | --- |
| Runner | gh-runner3.int.vpsadminos.org (ID 10916) | gh-runner2.int.vpsadminos.org (ID 4793) |
| Assigned RAM / runtime limit | 100.0 / 91.3 GiB | 96.0 / 87.3 GiB |
| Runtime CPU limit | 72 | 63 |
| Assigned / runtime shared-memory limit | 375.1 / 367.1 GiB | 123.7 / 115.7 GiB |
| Prebuild | Enabled; 3 slices, maximum 11 build jobs per slice, inherited Nix max-jobs 48 | Disabled; provider CLI defaults false and workflow does not pass `--prebuild` |

Job/API durations below have second resolution. Native phase boundaries use log
timestamps. Queue means job-created to job-started; runtime is the admitted
native interval and must not be relabeled as guest-only CPU or VM boot time.

| Phase | OS 47858054301 | vpsAdmin 47162634658 |
| --- | ---: | ---: |
| Workflow created → last job complete (critical span) | **3:35:05** | **6:23:05** |
| Initial build queue | 0:03:51 | Not a separate OS build job |
| Build job | 0:14:47 | Not separately reported |
| Native job queue | 0:05:55 | 0:35:44 |
| Native job elapsed | 3:10:32 | 5:38:03 |
| Native runner setup step | 0:08:49 | 0:00:01 |
| Run-tests step | 3:01:31 | 5:32:00 |
| Discovery before OS prebuild | 0:04:26.979 | Not a distinct prebuild boundary |
| Separate prebuild interval | **1:00:55.878** | **None enabled** |
| Native execution interval | **1:56:08.587** | **5:29:28.764** |
| Final single-parent tail | 0:02:15.118 (NFS) | 0:05:08.968 (storage/vps-hard-delete-after-complex-history) |

OS build job [146764285788](https://github.com/vpsfreecz/vpsadminos/actions/runs/47858054301/job/146764285788)
ran on runner1 from 15:49:45 to 16:04:32Z; native job ran from 16:10:27 to
19:20:59Z. The toplevel build itself took 47 seconds; the full build job includes
standalone checks and cache publication. OS prebuild ran 16:23:47.979 to
17:24:43.858Z; native runtime began 17:24:43.864Z and final parent ended
19:20:52.451Z. The run-tests step includes discovery and prebuild, so its entire
three hours cannot be counted as VM runtime.

vpsAdmin also has hosted selection job 144454538262 (2:06 execution, 5:56 queue)
and final qualification job 144697595399 (0:31 execution, 0:02 queue). Initial
workflow-to-selector creation adds 43 seconds. Native selection/evidence
validation takes 5:18; run-tests begins 18:17:51Z and native execution begins
18:20:23.030Z. The latter ends 23:49:51.793Z. **There is no isolated prebuild
phase to subtract:** the admitted interval/parent duration includes any
per-parent evaluation, image build, fixture setup, VM/script execution and
cleanup. The logs do not establish pure guest execution time. Provider adoption
must be compared with its actual prebuild flag, not an assumption that both
projects use OS CI's enabled prebuild mode.

## Long-parent admission and tail

Offsets are relative to native runtime start. Durations overlap other parents
and are never summed to obtain workflow savings.

| Baseline parent | Start offset | Parent execution | Finish before runtime end |
| --- | ---: | ---: | ---: |
| OS osctl/nfs-cancellation | **0:52:45.827** | 1:03:22.76 | 0:00:00 |
| OS dist-config/nixos-persistence-upgrade | **0:52:01.676** | 1:01:51.79 | 0:02:15.118 |
| vpsAdmin vps/user-data | 1:52:56.017 | 0:49:46.13 | 2:46:46.617 |
| vpsAdmin cluster/node-evacuate-concurrency | 1:10:58.112 | 0:24:23.91 | 3:54:06.737 |
| vpsAdmin storage/complex-destroy-order | 4:21:05.161 | 0:19:25.32 | 0:48:58.276 |

In OS, only persistence and NFS remain after 18:31:05.307Z, about 49m47 before
the final completion. This makes late admission visible, but moving them changes
contention: the approximately 52-minute offsets are not guaranteed savings.
In vpsAdmin, the largest parent did not finish last; a faster largest-parent
start alone cannot prove a shorter full suite.

## OS runner5 comparison clarification

Bounded static update from retained evidence, 2026-12-07. Lead reports after
run [47932611520](https://github.com/vpsfreecz/vpsadminos/actions/runs/47932611520),
native job [147042440285](https://github.com/vpsfreecz/vpsadminos/actions/runs/47932611520/job/147042440285),
started22:52:14 on gh-runner5. No terminal results or current log/capacity reads
were collected for this update. Runner5 historically offers38.8GiB runtime
RAM/45CPU, versus exact-base runner3's91.3GiB/72CPU. Keep runners as they are:
the exact-base observation remains primary for source identity, but its raw
before/after elapsed difference is **capacity-confounded**.

Use the already retained successful runner5 run below as a **secondary reference**,
with a closer capacity class and older source. It is not a new baseline run or
a controlled identical-input comparison. Receipt is from [run-timings.md](run-timings.md)
and [OS cost evidence](vpsadminos-costs.md); no log re-download/extraction was needed.

| Secondary reference | Retained observation |
| --- | --- |
| Full successful staging push / attempt | [47781030976](https://github.com/vpsfreecz/vpsadminos/actions/runs/47781030976), attempt1 |
| Exact head / native job | `ed4f459dc967f0f40bbab1b869bc88f831c4ab9b` / [146511556879](https://github.com/vpsfreecz/vpsadminos/actions/runs/47781030976/job/146511556879) |
| Scope / runner | Full ordinary CI,114parents/321scripts; gh-runner5 |
| Capacity |48GiB assigned RAM,8GiB reserve,38.8GiB runtime limit/45CPU;4preparation jobs |
| Whole / build / native job |4:06:16 /0:22:58 /3:43:15 |
| Run-tests / preparation / native runtime |3:43:02 /0:26:30.508 /3:13:17.51 |
| NFS admission / duration |1:33.724 after runtime start /1:19:01.06 |
| Persistence admission / duration |1:43:57.927 after runtime start /1:15:58.84 |
| Final tail |Persistence finished13:20.745 before runtime end; other parents finished last. Single-parent tail identity/duration not extracted in this package |

The bounded bare source range ed4f459…→f2b3b982… contains five commits/28files.
Material comparison limits are:

- `0ba59ba926bb06646c85169e5339118de87d62ea` advances provider stable Nixpkgs
  `64ac961a07ffd23b52f06ae9f6e6fc84dad7906e`→
  `3c1b4aef12b6d7161428c0a4caf721a9ebc69277`, changing transitive VM/build inputs.
- `e5c0b2c82c4da0de069ba481c630f1f88f1a492b` and
  `e26e741c34e051c56f742cc1f2eed4c65ff5f3d5` change stable livepatch
  affinity-buffer fixes and qualification inputs for6.12.113/6.12.120.
- `220d51c98492ffe70604140dd17593e95c1ad1c9` adds shared stable-kernel/livepatch
  inventory assertions to `rtnl-watchdog`, `system/install` and `zfs/boot-modes`;
  `f2b3b982…` changes livepatch-regression admission for native machines without
  module sets and its evaluation assertions. Their fixtures/assertions differ;
  ordinary/livepatch configuration relevance must not be inferred from equal
  test counts alone.

The range does not change test-runner/prebuild source, `tests/all-tests.nix`,
or the NFS/persistence source bodies directly. That narrows the source difference
but does not hold their transitive Nix inputs, cache state, contention or random
admission constant. Equal114/321 counts are not an equivalence certificate.

Later completed-results assembly should show **both** comparisons: exact-source
runner3 before versus runner5 after, and older same-runner-class runner5 before
versus runner5 after. For each, record actual after assigned/runtime RAM/CPU/shm,
preparation admission/jobs, final head/profile/selected/completed IDs, queue,
build/setup/discovery/prebuild/native intervals, long-parent admission offsets
and final tail. Report observed seconds/percent differences separately by phase
and reference, with n=1 source/capacity/cache/randomness limits. Do not divide
runtime by CPU/RAM ratios to invent normalized savings or pool incompatible
before runs into a median. Keep eight duplicate script copies and two separately
authorized retired host scripts distinct when explaining the actual108/311
after inventory.

No additional CI run or resource change is automatic. An A/B contingency belongs
to the lead only if completed after evidence cannot answer the user's question.
This clarification package is parked pending terminal after-run inputs; runtime
observers remain lead-owned.

## Cheapest credible after comparison

Use the already successful exact-base OS observation plus **one** reviewed
after full OS CI run. Preserve existing runner capacities and prebuild/profile
settings; apply the runner5 clarification above when the assigned class differs.
Record the intentional inventory change from114/321
to the implementation's actual inventory: removal of four wrappers/eight
duplicate scripts is expected, while unique assertions, full NFS and persistence
remain. Do not silently call fewer IDs identical coverage; attach the kernel
assertion-equivalence inventory from the owning package.

For vpsAdmin, retain the older full result as context. If exact-base savings are
needed, the smallest additional before evidence is **one manual `mode=full` run
at c45b205...**, followed by the reviewed candidate's full run on a comparable
resource class. No baseline is dispatched by this package. If the lead chooses
not to obtain that missing baseline, report the observed historical difference
with source/resource/pin confounders; do not claim isolated optimization savings.

The vpsAdmin provider update includes more than scheduling. A random-order run
on the same new provider could optionally isolate ordering from that pin delta,
but it cannot isolate kernel deduplication or measure the old-provider effect.
Neither current workflow exposes `test_order`/extra CLI arguments as a dispatch
input. The planned native `--test-order random` is a CLI opt-out, not an existing
CI A/B transport. Do not add a workflow subsystem or two default extra runs for
this optional experiment. One randomized before/after pair establishes an
observation, not a guaranteed effect or confidence interval.

| Comparison field | Frozen before | After (pending) |
| --- | --- | --- |
| Exact head, run/job/attempt, provider/lock identity | Receipts above | — |
| Selection and completed IDs; expected-failure results | Raw native inventories; success | — |
| Assigned/runtime CPU, RAM, shm; prebuild settings | Capacity table | — |
| Queue, workflow/build/qualification/setup intervals | Phase table | — |
| Discovery, prebuild, native execution interval | Phase table and semantic caveat | — |
| Long-parent start offsets, final single-parent tail | Parent table | — |
| Observed absolute/percentage change and confounders | No savings claim yet | — |

Future assembly needs exact completed after-run/attempt/job IDs, final reviewed
heads and provider pin, full-mode inputs/profiles, kernel equivalence evidence,
and any new vpsAdmin base run selected by the lead. It is a new bounded package
after explicit capacity confirmation, not a background monitoring promise.

## Retained raw evidence and limits

Under untracked `ci-performance-raw/`:

- `vpsadminos-47858054301-attempt1-{run,jobs}.json` and
  `vpsadminos-47858054301-attempt1-job146777776817.log`.
- `vpsadmin-47162634658-attempt1-{run,jobs}.json` and
  `vpsadmin-47162634658-attempt1-job144460066158.log` (reused previously downloaded
  native log; job metadata refreshed read-only).
- `<repo>-<run>-attempt1-native-inventory.json`: complete declared/admitted/
  completed IDs and parent timing messages; `baseline-summary.json`: extracted
  phase/offset values. These are disposable extraction evidence, not a new
  qualification format or runtime registry.

No cache-hit ratio, controlled causal speedup, resource equality across historical
runs or pure-VM timing is inferred. Raw sums of concurrent script/parent
durations do not measure critical-path savings. The GitHub CLI required
`gh api --allow-escape-sequences` when retaining the OS log; raw escapes remain
in the local log and were stripped for list extraction.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-07-test-suite-performance/
