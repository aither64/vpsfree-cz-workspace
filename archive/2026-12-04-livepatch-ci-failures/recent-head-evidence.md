# Recent staging failure evidence — package E

Snapshot: 2026-12-04 09:34–09:36 UTC. Repository: `vpsfreecz/vpsadminos`.
Read-only inventory for current staging and its recent predecessors; no CI wait, rerun, cancellation, build, source edit, index operation or commit. This note replaces the historical inventory as the active evidence for corrective planning.

## Current remote staging head

GitHub branch API returned **`7d55f313f9cfbc84105a6d9a7fccb8aa6f592803`**, committed 2026-12-04 03:29:44 UTC: `flake: nixpkgs 8c5f4a7ee -> 02c2b5b48`. Its only changed file is `flake.lock`; its direct parent is `0b63ba353659632a98efa9b8e1e6722cd8718c81`. That parent's direct parent is `473c7383108d3218a68dc86f0953eee1848359e1`.

| Current-head run, attempt 1 | Completed results | Unfinished snapshot |
| --- | --- | --- |
| [47259724806 — Build all kernel versions](https://github.com/vpsfreecz/vpsadminos/actions/runs/47259724806) | 7 success, 0 failure: discovery plus kernels 6.12.48, 6.12.113, 6.12.117, 6.12.118, 6.12.119 and 6.18.49 | Kernel 6.12.120, job144796037366, queued |
| [47264056958 — Build all kernel versions](https://github.com/vpsfreecz/vpsadminos/actions/runs/47264056958) | Discovery success, 0 failure | Seven kernel rows queued: 6.12.119/job144810451305; 6.12.117/144810451337; 6.12.48/144810451340; 6.12.118/144810451348; 6.12.120/144810451369; 6.18.49/144810451407; 6.12.113/144810451486 |

**No completed failed check on the current head. Ordinary CI and livepatch qualification have no run on this exact head in the returned run/check inventory: coverage is unknown, not passed.** The API returned 16 check-runs across the two runs above. Queued work has not been awaited or interpreted as a failure.

Saved metadata: [exact-head runs](ci-raw/exact-head-runs-7d55f313.json), [current-head check-runs](ci-raw/head-checks-7d55f313.json), and `recent-jobs-47259724806.json` / `recent-jobs-47264056958.json` under `ci-raw/`.

## Completed recent failure matrix

| Revision / run / job | First meaningful error and evidence | Applicability now |
| --- | --- | --- |
| Parent **`0b63ba353659632a98efa9b8e1e6722cd8718c81`**, [qualification run47224508561](https://github.com/vpsfreecz/vpsadminos/actions/runs/47224508561), [job144760149850](https://github.com/vpsfreecz/vpsadminos/actions/runs/47224508561/job/144760149850), Intel `6.12.48.1--set-vendor-busy-transition` | Step9 `Verify and run the selected stable row`. Semantic example passes in23.27s, emits `cleanupComplete:true` and `kernelHealth.clean:true`. During shutdown console then emits `reboot: Power down`, followed by **`BUG: Bad rss-counter state ... type:MM_FILEPAGES val:11`**. `OsVm::KernelFailure` at VM stop makes the row fail. Retained artifact15822996465 and job log provide complete evidence. | Sole completed recent qualification failure observed. Still a current investigation target because staging inherits this source, but it has not been reproduced or qualified on7d55. A lock-only successor does not establish equivalent runtime behavior or resolve the warning. No cause or harmlessness inferred. |
| Earlier **`473c7383108d3218a68dc86f0953eee1848359e1`**, [ordinary CI run47213128571](https://github.com/vpsfreecz/vpsadminos/actions/runs/47213128571), [job144721173545](https://github.com/vpsfreecz/vpsadminos/actions/runs/47213128571/job/144721173545) | `Run tests` begins preparing112 selected `ci` tests at05:08:19Z; at06:04:30Z the testBatch `nix-build ... --max-jobs 10` exits1. Artifact15814975544 contains the complete build log, whose final line3873 is **`Preparation build failed (1)`** after successful ISO creation; no lower-level failed derivation/error diagnostic is exposed. VM examples never begin. Later `No completed test results` is downstream. | **Followed by the same suite passing at0b:** ordinary CI run47224508810/job144739576611 uses the identical ordered319-script selection over112 tests, completes preparation and reports112 successful tests. The earlier preparation failure's root cause remains unknown; available evidence does not justify a product fix or show recurrence on current staging. |

Parent qualification was refreshed once for package E: **31 success, 1 failure, 1 skipped, 3 queued**, unchanged from package A. Pending rows are Intel `6.12.113.5` busy-transition/job144760149775, Intel `6.12.113.5` aged-transition/job144760149831 and Intel `6.12.48.1` lifecycle/job144760149983. These are unfinished, not additional failures. The same-target AMD busy-transition/job144760149955 passed.

Parent ordinary CI [47224508810](https://github.com/vpsfreecz/vpsadminos/actions/runs/47224508810) and documentation [47224508547](https://github.com/vpsfreecz/vpsadminos/actions/runs/47224508547) passed. The recent canceled qualification runs at473c andfa897cd are not failure evidence and were not investigated further.

## Exact retained evidence and limits

- Parent kernel warning: [artifact-15822996465.zip](ci-raw/artifact-15822996465.zip), extracted [console](ci-raw/artifact-15822996465-machine-console.log) and [test-runner log](ci-raw/artifact-15822996465-test-runner.log); [job log](ci-raw/job-144760149850.log):249–257. Reused accepted package A evidence; no duplicate download.
- Recent preparation incident: [artifact-15814975544.zip](ci-raw/artifact-15814975544.zip), [build log](ci-raw/artifact-15814975544-build.log):3873, [job log](ci-raw/job-144721173545.log):605–608 and734. The artifact has only build.log andtest.log; it supplies no VM logs because runtime was not reached. ZIP integrity passes. Missing information is the underlying Nix process/builder exit diagnostic, not another known failed test assertion.
- Later passing ordinary suite: [job-144739576611.log](ci-raw/job-144739576611.log):244–246 confirms `ci` suite/tag,606–608 confirms112 configurations /319 scripts and preparation completion,4139 reports `112 tests successful`. A local comparison of the selected-script lists from both job logs confirms all319 entries identical and in the same order. No individual VM test failed in the earlier run because no test began.
- No exact-head ordinary CI or qualification result exists in the inspected returned inventory. No claim is made that current-head qualification passed or that the post-shutdown warning recurred on it. New queued results after this snapshot are unknown.
- Raw downloads remain ignored and untracked in this session's `ci-raw/`: `.gitignore:7:/work/*/**` verified with `git check-ignore -v`, and destination absent from `git ls-files` before download. No peer-session contents retained. Only this routine evidence note and disposable raw files were written; lead owns state/packet links.

Next dependency: architect/causal owners use the parent Intel48.1 shutdown signature for the proposed corrective path. The current snapshot exposes no second reproducible recent product failure; do not broaden into old-history diagnosis or remote reruns from this inventory alone.

Session portal: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-04-livepatch-ci-failures/>
