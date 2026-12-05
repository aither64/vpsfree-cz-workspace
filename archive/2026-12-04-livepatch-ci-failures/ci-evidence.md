# CI evidence inventory — package A

Read on 2026-12-04 by implementer0. Repository: `vpsfreecz/vpsadminos`.
This is a bounded inventory of retained GitHub Actions evidence, not source causality or a proposed fix. No job was rerun, canceled or awaited; no product edits, builds, pushes, index operations or commits were made.

## Exact requested SHA

Anchor: `0b63ba353659632a98efa9b8e1e6722cd8718c81`, `os: batch livepatch blocker assistance`.
Workflow ID `418457006`; run attempt `1` verified for the staging anchor and green baseline.

| Workflow / branch | Run | Snapshot |
| --- | --- | --- |
| Livepatch qualification / staging | [47224508561](https://github.com/vpsfreecz/vpsadminos/actions/runs/47224508561) | Queued overall; 36 visible jobs: 31 passed, 1 failed, 1 skipped, 3 queued |
| Livepatch qualification / feature branch | [47223825416](https://github.com/vpsfreecz/vpsadminos/actions/runs/47223825416) | Queued overall; 37 visible jobs: 27 passed, 10 unfinished; no completed failure at read |
| Ordinary CI / staging | [47224508810](https://github.com/vpsfreecz/vpsadminos/actions/runs/47224508810) | Success |
| Livepatch documentation / staging | [47224508547](https://github.com/vpsfreecz/vpsadminos/actions/runs/47224508547) | Success |
| Ordinary CI / feature branch | [47223825349](https://github.com/vpsfreecz/vpsadminos/actions/runs/47223825349) | Success |
| Livepatch documentation / feature branch | [47223825263](https://github.com/vpsfreecz/vpsadminos/actions/runs/47223825263) | Success |

Failed staging job: [144760149850](https://github.com/vpsfreecz/vpsadminos/actions/runs/47224508561/job/144760149850), `qualify / Livepatch 6.12.48.1--set-vendor-busy-transition--intel`, 2026-12-04 08:20:34–08:22:59 UTC. Failed step 9: `Verify and run the selected stable row`.

The job-level log reports `Test ... stopped after 74.04 seconds due to a guest kernel failure`. Retained [artifact 15822996465](https://github.com/vpsfreecz/vpsadminos/actions/runs/47224508561/artifacts/15822996465) supplies the actual sequence:

1. `generic catalog-selected livepatch set executes the selected semantic profile` succeeds in 23.27 seconds; the generic result says `cleanupComplete:true` and `kernelHealth:{clean:true,fatalNoiseCount:0}`.
2. The VM shuts down and logs `[64.753754] reboot: Power down`.
3. The next console line is `[64.760302] BUG: Bad rss-counter state mm:000000000f8d3b89 type:MM_FILEPAGES val:11`.
4. `OsVm::KernelFailure` from `OsVm::Machine#raise_if_kernel_failed!` causes the overall row to fail, including a stack through `wait_for_reaper`, `stop`, and the test evaluator's shutdown boundary.

This establishes a shutdown-time kernel-health failure after the semantic example passed. It does not establish that the manager change caused it or that the kernel message is harmless.

Raw log: [job-144760149850.log](ci-raw/job-144760149850.log), especially lines 249–257. Complete artifact: [artifact-15822996465.zip](ci-raw/artifact-15822996465.zip); extracted console and runner logs are beside it with `artifact-15822996465-` prefixes. No truncation or missing retained VM log for this failure.

## Older distinct signatures

The table follows the first meaningful failure, separating downstream aggregation errors. Except where noted, Nov 14–15 primary jobs are `qualify / Livepatch 6.12.113.1--set-vendor-busy-transition--amd`, failed at `Verify and run the selected stable row`. Each linked job belongs to the exact run/head mapping in the chronology below.

| Earliest representative inspected | Primary signature / supporting evidence | Classification and repeats |
| --- | --- | --- |
| Nov 14 [43621834236 / job 132533851584](https://github.com/vpsfreecz/vpsadminos/actions/runs/43621834236/job/132533851584) | Row command exits 1 after successful Nix substitutions without exposing a meaningful diagnostic. Artifact upload then says `No files were found ...livepatch-profile-6.12.113.1--set-vendor-busy-transition--amd`. `job-132533851584.log:174–198`. | Unresolved first cause; do not infer a kernel failure. Collector job 132548916908 subsequently says `results directory must be a non-symlink directory` (`:150`). |
| Nov 14 [43635440712 / job 132589426550](https://github.com/vpsfreecz/vpsadminos/actions/runs/43635440712/job/132589426550) | Artifact 14131729095, `test-runner.log:3`: `undefined local variable or method 'null' ... (NameError)`, generated test eval line 5. | Test-script rendering/runtime contract; VM semantic profile not reached. |
| Nov 14 [43654873825 / job 132632847665](https://github.com/vpsfreecz/vpsadminos/actions/runs/43654873825/job/132632847665) | `refusing pre-existing state directory: ...livepatch-profile-6.12.113.1--set-vendor-busy-transition--amd`. Raw job log `:166`. | Runner state isolation, not a livepatch assertion. |
| Nov 15 [43657861004 / job 132646396611](https://github.com/vpsfreecz/vpsadminos/actions/runs/43657861004/job/132646396611) | Artifact 14139283084, `test-runner.log:4`: `too long unix socket path (141bytes given but 108bytes max) (ArgumentError)` from `UNIXServer.new`. | VM launch/state-path contract; semantic profile not reached. |
| Nov 15 [43665056212 / job 132668220493](https://github.com/vpsfreecz/vpsadminos/actions/runs/43665056212/job/132668220493) | Artifact 14141654412, `machine-console.log:1`: `Invalid CPU topology ... sockets (1) * dies (1) * modules (1) * cores (4) * threads (1) != maxcpus (8)`. Runner surfaces `stream closed in another thread`. | QEMU setup failure, repeated exactly in run 43675904038/job132696055911, artifact14146725375. The Ruby IOError is secondary. |
| Nov 15 [43677946275 / job 132706870087](https://github.com/vpsfreecz/vpsadminos/actions/runs/43677946275/job/132706870087) | Artifact 14147887550, `test-runner.log:8`: `key not found: "kernelVersion"`. | Fixture/context schema failure. |
| Nov 15 [43684722967 / job 132728213825](https://github.com/vpsfreecz/vpsadminos/actions/runs/43684722967/job/132728213825) | Artifact 14150947314, `test-runner.log:8–9`: workload start exits 1 with `[Errno 2] No such file or directory: '/var/tmp/livepatch-generic-workload'`. | Workload startup path failure. |
| Nov 15 [43689820876 / job 132738068959](https://github.com/vpsfreecz/vpsadminos/actions/runs/43689820876/job/132738068959) | Artifact 14151703641, `test-runner.log:8–10`: workload start exits 1, prints `livepatch-generic-workload: 0`, then valid workload progress JSON. | Distinct workload exit-status signature; no kernel failure shown. |
| Nov 15 [43692440775 / job 132745914418](https://github.com/vpsfreecz/vpsadminos/actions/runs/43692440775/job/132745914418) | Artifact 14152644744, `test-runner.log:8`: timeout waiting for livepatch `enabled=0 && transition=0 && replace=0`. `machine-shell.log:894–899` shows status 1 because the `enabled` file no longer exists; kernel log reports `unpatching complete`. | Disable/unload-state expectation mismatch evidence; do not label it a stuck kernel transition merely from the timeout. |
| Nov 16 [43967391617 / job 133650600380](https://github.com/vpsfreecz/vpsadminos/actions/runs/43967391617/job/133650600380) | `Build and capture the selected livepatch set`, capture step: `refusing pre-existing evidence directory: ...livepatch-capture/evidence`. Raw job log `:147`. | Runner capture-state isolation. Collector job133652692983 later reports `receipt count does not match the plan` (`:143`), a downstream failure. |
| Nov 22 [45038152266 / job 137420445583](https://github.com/vpsfreecz/vpsadminos/actions/runs/45038152266/job/137420445583) | Intel lifecycle row fails in `Prepare livepatch profile state`: `Refusing to prepare test state while conflicting test processes remain`. Prior-run45022776552 QEMU/virtiofs processes listed first. Raw job log `:134–143`. | Runner process conflict before test execution; unrelated to the anchor's shutdown signature. Same run's collector job137506649230 independently fails tool preparation: missing `.git/objects/pack/pack-f02f0cdcfea3b8ff58966032eb8cb76ddfacb6ca.rev` (`:107`). |

For the Nov 14–15 runs, job metadata consistently shows 2 successes, the primary row failure, a collector failure, and 7 canceled rows. Those canceled rows are not seven additional root causes. The earliest row also fails artifact upload as a consequence of absent state. Collector/cancellation consequences have not been treated as independent product regressions.

## Chronology and green baseline

| Run | Created (UTC) | Full head SHA | Conclusion at read |
| --- | --- | --- | --- |
| [47224508561](https://github.com/vpsfreecz/vpsadminos/actions/runs/47224508561) | 2026-12-03T23:08:31Z | `0b63ba353659632a98efa9b8e1e6722cd8718c81` | queued |
| [47213128566](https://github.com/vpsfreecz/vpsadminos/actions/runs/47213128566) | 2026-12-03T22:02:34Z | `473c7383108d3218a68dc86f0953eee1848359e1` | cancelled |
| [47200945139](https://github.com/vpsfreecz/vpsadminos/actions/runs/47200945139) | 2026-12-03T20:54:34Z | `fa897cdcff9928601b1ecc242c9f0f1b207bc663` | cancelled |
| [46961918745](https://github.com/vpsfreecz/vpsadminos/actions/runs/46961918745) | 2026-12-02T20:18:55Z | `7019f933390d65284f5a1b0fc4ce51a35de6f55f` | success |
| [45038152266](https://github.com/vpsfreecz/vpsadminos/actions/runs/45038152266) | 2026-11-22T15:24:36Z | `e9d55bada43c888ae91139d549d156a0831817de` | failure |
| [43967391617](https://github.com/vpsfreecz/vpsadminos/actions/runs/43967391617) | 2026-11-16T22:10:13Z | `e643cbef6c94fc8e7d7331f5e91b9d5dc6812a79` | failure |
| [43692440775](https://github.com/vpsfreecz/vpsadminos/actions/runs/43692440775) | 2026-11-15T08:00:11Z | `78b4c02480fad346ccccbdde9f219c4f2929c608` | failure |
| [43689820876](https://github.com/vpsfreecz/vpsadminos/actions/runs/43689820876) | 2026-11-15T07:24:37Z | `548be6233b170a5656239dfb8af2950883cf9d1f` | failure |
| [43684722967](https://github.com/vpsfreecz/vpsadminos/actions/runs/43684722967) | 2026-11-15T06:17:02Z | `d547a50fec58ae1194b27d1ed30821a11cddfdb1` | failure |
| [43677946275](https://github.com/vpsfreecz/vpsadminos/actions/runs/43677946275) | 2026-11-15T04:42:39Z | `a7d93754b34eff9b9db9c5cc438d707431949ed9` | failure |
| [43675904038](https://github.com/vpsfreecz/vpsadminos/actions/runs/43675904038) | 2026-11-15T04:14:47Z | `af17483d37ae30ed78e79f621b7da59fdb0169bd` | failure |
| [43665056212](https://github.com/vpsfreecz/vpsadminos/actions/runs/43665056212) | 2026-11-15T01:51:47Z | `a3dcbf369a291b767d116246b853705e07106950` | failure |
| [43657861004](https://github.com/vpsfreecz/vpsadminos/actions/runs/43657861004) | 2026-11-15T00:22:37Z | `69eb0f00e76930d2b0d10cf465dcf092480ddae7` | failure |
| [43654873825](https://github.com/vpsfreecz/vpsadminos/actions/runs/43654873825) | 2026-11-14T23:46:09Z | `42122b99b93becf6b84d109e53cb48d2b36538a5` | failure |
| [43635440712](https://github.com/vpsfreecz/vpsadminos/actions/runs/43635440712) | 2026-11-14T20:03:41Z | `ce37609ee625e6a65a9d73ac59e080f7571216b3` | failure |
| [43621834236](https://github.com/vpsfreecz/vpsadminos/actions/runs/43621834236) | 2026-11-14T17:34:23Z | `9bfb86038f853de0f2c719ce1117c7411554b7a8` | failure |

Latest completed green staging qualification: [46961918745](https://github.com/vpsfreecz/vpsadminos/actions/runs/46961918745), full SHA `7019f933390d65284f5a1b0fc4ce51a35de6f55f`; 28/28 jobs successful, completed 2026-12-03 06:44:01 UTC. It includes Intel busy-transition [job 143963162805](https://github.com/vpsfreecz/vpsadminos/actions/runs/46961918745/job/143963162805), but for `6.12.113.5`, not the failing anchor's `6.12.48.1`. Its result artifact ID is 15685724486, downloaded as [artifact-15685724486.zip](ci-raw/artifact-15685724486.zip).

The two Dec 3 predecessors in the chronology have five canceled jobs each, no completed failed job and no test steps; they supply no first-cause failure evidence. They were not investigated beyond this metadata distinction.

No matching green `6.12.48.1--set-vendor-busy-transition--intel` row was found in the sampled green runs 46961918745, 46618606325, 46600752959, 46552581875, 46193041112 and 45572993229. This is a baseline gap, not proof that no matching green exists anywhere. The current anchor's AMD row for that same target passed (job144760149955).

## Bounds, gaps and retention

- Queried up to 35 staging qualification runs; API returned 28 retained runs spanning Nov 14–Dec 3. Read failed-job metadata for the distinct failures above and downloaded their first-cause logs; selected retained busy-transition result artifacts expose inner test errors. This is not an exhaustive Git history or artifact audit.
- The first retained run's first cause remains unexposed. Its missing upload means no VM evidence can be recovered from that row through the inspected artifact path.
- Exact-SHA qualification workflows remain unfinished. These are one-time snapshots; later queued results, reruns and future changes are outside this inventory. No runtime watcher was registered and no CI wait was performed.
- Downloaded selected result artifacts are complete and unexpired. Large successful capture artifacts were not needed and were not downloaded. Generic progress JSON alone does not prove post-shutdown kernel health.
- Raw files stay under ignored, untracked `ci-raw/`. Before downloading, `git check-ignore -v` matched `.gitignore:7:/work/*/**` and `git ls-files --error-unmatch` confirmed the destination was untracked. No peer-session contents were retained. Markdown evidence is authorized routine tracking, with no index/commit operations.
- One bounded GitHub jobs read returned HTTP502; an unchanged read retry succeeded. This API transport incident is not a CI failure.
- `report_to_lead` rejected this tool caller as not an active member; the verified same-session `dev-session team assign --from implementer0` transport successfully delivered reports. No runtime repair was attempted.

Session portal: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-04-livepatch-ci-failures/>
