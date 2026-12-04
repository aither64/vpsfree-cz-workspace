# Livepatch CI source trace — package B

Investigation only, 2026-12-04, implementer1. Source was read from the canonical
bare repository with explicit revisions. No product edits, Git mutations,
builds, Nix evaluations, tests, reruns or deployments were performed. This file
is the only write owned by B. CI signatures and run/head mappings come from
[package A](ci-evidence.md); shutdown detector/accounting source comes from
[package C](shutdown-accounting.md). B did not repeat CI extraction.

## Findings and confidence

- **Established:** the current completed failure occurs during VM shutdown after
  the generic example passed. Its clean-health marker samples dmesg before
  shutdown. The kernel failure correctly remains a failed row.
- **Established source exclusion:** the failing generic row directly inserts,
  disables and removes payload modules. It does not invoke manager blocker
  assistance. The anchor changes manager code, focused tests and documentation;
  no workflow, VM fixture or payload source changes occur in its parent diff.
  This excludes an exercised batching path in this row, not all manager defects
  or every possible indirect relationship.
- **Established historical mechanisms:** the older sample includes several
  fixture/runner contracts fixed by commits already ancestral to the anchor.
  Those old red runs do not establish that these defects persist at the anchor.
- **Open:** the path that corrupted kernel RSS accounting, the earliest silent
  exit, why an older run left conflicting guest processes, and the actor that
  removed a Git pack sidecar during a path-input snapshot. Recommendations below
  preserve these limits.

## Revisions and source notation

Anchor **H** is `0b63ba353659632a98efa9b8e1e6722cd8718c81`,
`os: batch livepatch blocker assistance`. Parent **P** is
`473c7383108d3218a68dc86f0953eee1848359e1`.
Paths and line numbers below refer to H unless another full revision is named.
For compact historical entries, each run's exact full failing SHA is in A's
chronology; abbreviated commit names below are unique prefixes of the full
correction revisions listed in the correction inventory.

## Workflow → test → mechanism

| Entry or job | Source contract and assertion | Consequence for diagnosis |
| --- | --- | --- |
| Qualification trigger | [livepatch-qualification.yml:3–47](https://github.com/vpsfreecz/vpsadminos/blob/0b63ba353659632a98efa9b8e1e6722cd8718c81/.github/workflows/livepatch-qualification.yml#L3-L47) watches manager, kernel, payload, fixture and runner paths; :59–68 gives branch concurrency and calls `livepatch.yml`. | A manager-only edit can trigger qualification of real payloads without the generic row calling the manager. Trigger coverage is not execution evidence. |
| Discover | `livepatch.yml:54–188` binds checked-out source to event SHA, discovers a canonical plan and derives selected/affected matrices. | Distinguish selected generic rows from affected-target ordinary CI. |
| Capture | `livepatch.yml:257–277` captures producer identities and verifies evidence; :279–369 publishes/proves closures; :371–417 decides ordinary workload coverage. | A capture failure precedes VM semantics. Missing receipts later are consequences, not separate kernel failures. |
| Qualify | [livepatch.yml:443–518](https://github.com/vpsfreecz/vpsadminos/blob/0b63ba353659632a98efa9b8e1e6722cd8718c81/.github/workflows/livepatch.yml#L443-L518) selects `matrix.runnerClass`, checks out the discovered revision, prepares state, checks its 63-byte budget, and runs exactly `matrix.rowId`. :520–538 retains the row state and evidence. | Current job144760149850 is one Intel row, not a result for the whole matrix. `fail-fast:false` at :455 means unfinished jobs remain unknown in A's snapshot. |
| Dispatch | [run-profile.sh:73–114](https://github.com/vpsfreecz/vpsadminos/blob/0b63ba353659632a98efa9b8e1e6722cd8718c81/tools/livepatch/run-profile.sh#L73-L114) verifies context, exports generic-only discovery and selects `template@rowId` with one runner job. `tests/all-tests.nix:61–81` maps plan rows to the three generic templates. | This is the source-backed bridge from workflow row to fixture; these additional reads followed the selected-row signature. |
| Generic set | [livepatch-set.nix:12–34](https://github.com/vpsfreecz/vpsadminos/blob/0b63ba353659632a98efa9b8e1e6722cd8718c81/tests/suite/kernel/livepatch-set.nix#L12-L34) selects `manager.nix` only for `row.managerFixture`; otherwise asserts scope/set/oracle/validator identity. `livepatch-batch.nix:1` is an alias of this fixture. | `set/vendor-busy-transition` executes the generic safety branch, matching A's example name and marker. |
| Private manager | `tests/all-tests.nix:191–201` separately registers `managerFixture=true`, row `production-manager-private-stack`. `livepatch-set/manager.nix:17–21,111–130` creates a stable-kernel private target and three synthetic descriptors; :623–834 exercises production `live-patches` loading, ordering, rollback and activation policies. | The private manager tests and generic payload rows are distinct contracts. A passing ordinary CI report does not prove that every assistance case is sound. |
| Fix-local oracle | `livepatch-fix.nix:12–17,27–52,87–92` requires exactly selected oracle IDs, admits batch-owned adapter paths/roles, then runs the selected scripts. | The observed generic example is not a fix-specific oracle failure. |
| Affected ordinary CI | `livepatch.yml:562–577,617–777` consumes affected sets and captured stacks. The separate `ci.yml:165–173,187–287` runs the configured ordinary suite/tag. | A reports ordinary CI green at H; this is separate evidence, not proof of matching target/CPU shutdown coverage. |
| Count closure | `livepatch.yml:843–895` runs results even after prerequisite failures and requires one accepted receipt for each planned row. | Earlier missing/count-mismatched receipts follow primary capture/row failures. A collector can also have its own independent preparation failure. |

## Current signature: successful example, failed shutdown

Evidence: A's exact-SHA section, run47224508561/job144760149850,
artifact15822996465. The example succeeded and emitted
`kernelHealth:{clean:true,fatalNoiseCount:0}`, then console power-down was
followed by `BUG: Bad rss-counter state ... MM_FILEPAGES val:11`.

The generic fixture starts six workload dimensions, loads each captured module
with `insmod`, waits for enabled/converged state, disables and removes modules
in reverse order, and checks release changes. Exact anchors:

- [livepatch-set.nix:258–291](https://github.com/vpsfreecz/vpsadminos/blob/0b63ba353659632a98efa9b8e1e6722cd8718c81/tests/suite/kernel/livepatch-set.nix#L258-L291): workload start, forward/reverse operations, `ensure` cleanup, exact `cleanupComplete:true` assertion.
- `livepatch-set.nix:295–319,323–357`: direct `insmod`, `enabled=0`, completed-disable wait, `rmmod`, removal and release assertions. :399–407 selects this path for `busy-transition`.
- `tests/configs/vpsadminos/livepatch.nix:29–37`: exact plan-selected kernel; automatic manager loading on boot/switch disabled, because qualification owns activation order.
- [workload.nix:344–396](https://github.com/vpsfreecz/vpsadminos/blob/0b63ba353659632a98efa9b8e1e6722cd8718c81/tests/suite/kernel/livepatch-set/workload.nix#L344-L396): writes stop sentinel, waits for original worker identities to disappear, optionally SIGTERMs owned groups, removes cgroups and owned paths, then reports cleanup. Worker identity checks are :50–93. This is a workload/process cleanup assertion, not a proof of all kernel accounting invariants.
- [livepatch-set.nix:445–473](https://github.com/vpsfreecz/vpsadminos/blob/0b63ba353659632a98efa9b8e1e6722cd8718c81/tests/suite/kernel/livepatch-set.nix#L445-L473): checks modules absent and dmesg since the baseline, asserts no matching noise, then emits the marker. It does not shut down the VM or observe later console output.

C supplied the independent teardown source boundary: `test-runner/lib/test-runner/test_evaluator.rb:764–784`
yields the script, stops the VM, finalizes/cleans up and checks persistent kernel
failure; `osvm/lib/osvm/machine.rb:347–371,1173–1184` powers off and waits for
the reaper with failure checks. The console detector at :1225–1257 latches
unexpected output, including the RSS signature explicitly listed at :9–16.
C's artifact anchors are shell:3111–3124 (clean sample), :3127–3138 (poweroff),
console:146–147 (power-down then BUG). See C for accounting semantics; B did
not repeat that source investigation.

There is a second acceptance boundary after the marker: `run-profile.sh:108–114`
retains runner exit status; :172–179 requires `test-result.txt` to contain
`expected_success` before semantic validation. :189–198 also supplies runner
status to the generic validator. A successful marker therefore does not promise
an accepted uniform result after teardown failure.

**Smallest justified recommendation:** retain the failure and the complete
shutdown logs. Do not ignore RSS warnings or accept a marker in place of runner
success. No manager source correction follows from this signature. The kernel
or payload correction is still unknown; C/architect synthesis owns that gap.
Any later validation must use the exact 6.12.48.1 payload/base and Intel context,
run the same busy row through VM shutdown, and compare the smallest controlled
baseline named by C. Generic unit checks cannot prove this accounting issue
fixed. No such validation was run here.

## Anchor versus parent: touched-contract map

`git show --stat H` / `git diff P H` changes exactly five files:
`live_patches.py`, `tests/test_manager.py`, `tests/test_tasks.py` under
`os/modules/services/livepatches/`, plus `live-patches.8.adoc` and
`docs/os/livepatches/process.md`. No payload, kernel pin, generic fixture,
test-runner or workflow is in that diff.

| Changed manager contract | H anchors and focused source assertions | Relation to current failure |
| --- | --- | --- |
| Incremental process batches, default64; one retained blocking-thread witness per process | `live_patches.py:32–33,758–911,2492–2570`; `test_tasks.py:1576–1601` expects batches `[64,64,22]`, process-counted custom sizes and traversal independent of preview caps. | Not executed by the generic direct-module row. |
| Persistence/replacement recheck, serial action and continued traversal | `live_patches.py:890–911,2361–2368,2521–2559`; `test_tasks.py:1603–1623` gives replacement witness its own 15-second interval. | No source-backed connection to current shutdown warning. |
| Resource and execution-identity boundaries, guardian cleanup | `live_patches.py:2306–2331,2370–2489`; `test_tasks.py:1670–1777` covers protected actors/helpers, descriptor closure, local deferral, helper reaping and cancellation. | Focused tests describe intended coverage; they were not run in B and do not establish universal manager health. |
| Invocation-local batch-size option | `live_patches.py:2580–2655`; `test_manager.py:258–283` asserts defaults, accepted placements and invalid values before runtime metadata creation. | Generic fixture does not pass this option or call assistance. |

## Historical signatures, minimal corrections and remaining gaps

Run/job/artifact/log anchors in [A's signature table](ci-evidence.md#older-distinct-signatures)
are authoritative. All source matches below were checked against the exact
failing revision from A's chronology, then against the correction diff. This is
source/ancestry confidence, not fresh runtime validation.

| Representative run / signature | Revision-specific mechanism | Smallest correction and proposed validation |
| --- | --- | --- |
| 43621834236: silent exit1 after substitutions; no uploaded state | At failing `9bfb86038f853de0f2c719ce1117c7411554b7a8`, A has no exposed first-cause diagnostic. Successful substitutions do not identify which subsequent command failed. | **Explicit gap.** Preserve pre-state preparation stderr/exit and the failing command on a future authorized reproduction. No kernel/cache attribution, no blind rerun as proof. |
| 43635440712: Ruby `null` NameError | `ce37609ee625e6a65a9d73ac59e080f7571216b3:tests/suite/kernel/livepatch-set.nix:58–60` embeds `builtins.toJSON` directly as Ruby expressions. JSON `null` is not Ruby `nil`. | Already corrected by `42122b99`: render a quoted JSON heredoc and call `JSON.parse`; helper at H `livepatch-ruby-json.nix:1–12`, set:81–84, fix:77–79. Validate generated Ruby with null/boolean/nested data through the existing rendering check. This happens before semantic payload checks. |
| 43654873825: reused profile-state directory | `42122b99b93becf6b84d109e53cb48d2b36538a5:.github/workflows/livepatch.yml:153,160` keys state only by row, reusing an existing runner path across runs. | `69eb0f00` adds run/attempt; `a3dcbf36` then shortens paths; `ccd51ed3` adopts prepared state. H workflow:486–518 uses the existing preparation action and `/profile`. Validate two run identities and same-run recovery/retained-evidence behavior using existing CI-tool/state fixtures. Do not weaken pre-existing-path refusal. |
| 43657861004: Unix socket141bytes, max108 | `69eb0f00e76930d2b0d10cf465dcf092480ddae7:livepatch.yml:153,160` includes full row/run identity in the path used for VM sockets. | `a3dcbf36` introduces a short path and byte budget; H workflow:504–511 retains the 63-byte state-prefix guard. Validate longest real socket suffix at/beyond budget using existing path-contract check. No payload execution occurred. |
| 43665056212 / 43675904038: QEMU8 CPUs versus topology4 | `a3dcbf369a291b767d116246b853705e07106950:livepatch-set.nix:46–47` overrides vCPU count/memory without updating inherited topology. A's console gives the actual4-versus8 conflict. | Already corrected by `a7d93754`: explicit8 cores ×1 thread ×1 socket, plus render/config validation. H set:60–67. Validate mismatched rendered config rejection and valid guest launch; Ruby stream-closed error is secondary. |
| 43677946275: missing `kernelVersion` | `a7d93754b34eff9b9db9c5cc438d707431949ed9:livepatch-set.nix:127` fetches the field from a captured member, while target authority is the plan member/set. | `d547a50f` checks the planned target and release/count joins without inventing capture fields; H uses validated context at set:18–34,130–137. Existing `tools/livepatch/tests/generic-safety.sh:160` asserts captured members lack that field, :287 tests wrong planned target refusal. Validate these schema/negative cases, not a new optional field. |
| 43684722967: missing `/var/tmp/livepatch-generic-workload` | `d547a50fec58ae1194b27d1ed30821a11cddfdb1:workload.nix:24,224` creates a child under an unavailable parent with nonrecursive `mkdir`. | `548be623` uses `/tmp` and validates all parents before creation. H workload:23–25,234–259. Existing generic-safety path fixtures test unavailable parents and admitted creation. Startup failed before transition; no payload blame follows. |
| 43689820876: prints `livepatch-generic-workload: 0`, exits1 despite valid JSON | `548be6233b170a5656239dfb8af2950883cf9d1f:workload.nix:401–406` calls `sys.exit(main())` inside `except BaseException`; normal `SystemExit(0)` is caught and changed to failure. | `78b4c024` catches ordinary `Exception` inside a returning entrypoint, then exits outside the handler. H workload:420–429. Validate successful commands exit0 and emit clean JSON; true failures exit1. This was an exit-status defect, not stalled workload proof. |
| 43692440775: disable polling times out after sysfs files disappear | `78b4c02480fad346ccccbdde9f219c4f2929c608:livepatch-set.nix:94–100,241` waits for readable0-valued enabled/transition/replace files. A's shell shows the enabled file gone and console says unpatching complete. | `6e7ef9e9` waits for absent livepatch directory while module remains, then rmmod and absent module. H set:109–127,323–357. Validate completed disable and delayed completion separately with existing reverse fixture; preserve native/predecessor release and removal assertions. This signature does not establish a stuck kernel transition. |
| 43967391617: pre-existing capture evidence directory | `e643cbef6c94fc8e7d7331f5e91b9d5dc6812a79:livepatch.yml:83–92` reuses `$RUNNER_TEMP/livepatch-capture`; `capture.sh:43–47` correctly refuses an existing evidence directory. | `ccd51ed3` introduces fresh run/attempt/job workspace; H `ci-workspace.sh:67–75` uses `mktemp`, workflow:236–269 directs capture there. Validate independent invocation/retry namespaces with existing CI workspace tests. Collector receipt-count failure follows missing capture/rows. |
| 45038152266: old QEMU/virtiofs processes block prepare | At `e9d55bada43c888ae91139d549d156a0831817de`, preparation action:27–29 invokes process-conflict guard; same at H. `.github/actions/test-state-processes.bash:202–280` classifies QEMU/virtiofs ownership and rejects conflicts. A identifies a prior run in the output. | The refusal is intentional. **Gap:** why prior-run cleanup left processes, and whether their work was still live. Future operational remedy must reconcile exact process ownership/run state and use owned termination/reaping before retry. Validate cancellation/timeout reaping with existing lifecycle fixtures. Do not remove the guard or kill unrelated jobs. |
| Same Nov22 run, collector missing `.git/objects/pack/*.rev` | Failing workflow:302–307 checks out source without the `maintenance.auto=false` environment used by its other checkout steps. `prepare-ci-tools.sh:95–97` builds `path:.#livepatch-ci-tools`; A's log:105–107 explicitly fails while snapshotting that path at the missing Git sidecar. H results checkout:853–858 still lacks that environment. | **Established:** runner source snapshot failure before semantic validation. **Hypothesis:** asynchronous Git maintenance changed pack files during the snapshot. Smallest plausible mitigation: use the same `maintenance.auto=false` checkout environment for results. Validate the existing CI-tool check with that checkout context; a future bounded runner observation must establish no competing pack writer and successful snapshot. This is not a proven cure or a reason for a broad runner redesign. |

### Correction inventory and ancestry

These exact correction heads all pass the read-only
`git merge-base --is-ancestor <correction> H` check (exit0):

- JSON/Ruby: `42122b99b93becf6b84d109e53cb48d2b36538a5`.
- Row isolation: `69eb0f00e76930d2b0d10cf465dcf092480ddae7`.
- Socket budget: `a3dcbf369a291b767d116246b853705e07106950`.
- Topology: `a7d93754b34eff9b9db9c5cc438d707431949ed9`.
- Plan/capture target join: `d547a50fec58ae1194b27d1ed30821a11cddfdb1`.
- Workload parents: `548be6233b170a5656239dfb8af2950883cf9d1f`.
- Workload exit status: `78b4c02480fad346ccccbdde9f219c4f2929c608`.
- Reverse convergence: `6e7ef9e959a10209b5b2e6543605560c084ee9e1`.
- Capture/profile workspaces: `ccd51ed38ebffa2e744f7f8847668bc2e3413378`.

The H source anchors above also establish that the relevant corrected behavior
is still present. No fresh historical or current check was executed. Old runs
show a sequence of different defects exposed as preceding blockers were fixed;
they are not one persistent manager regression. Current successful ordinary CI
and AMD qualification are bounded counterevidence, not a substitute for the
missing matching Intel6.12.48.1 green baseline documented by A.

## Classification, compatibility and stopping point

The sampled historical failures primarily cover rendering/schema, fixture
expectations and runner setup. No observed B signature establishes a cache miss
as the primary cause, or a batching regression. The current kernel BUG is real,
but attribution to payload versus base kernel versus another corrupting path
remains open; a clean pre-shutdown sample cannot decide that question.

Proposed fixture corrections already in H do not change production receipts,
manager JSON, persistent state or kernel ABI. Any later kernel/payload correction
must keep exact-target compatibility and teardown health coverage. A results
checkout-environment mitigation concerns runner Git maintenance only. No
deployment or recovery operation was performed or is required by this report.

Acceptance is met: each observed signature has a source-backed mechanism and
smallest correction/validation proposal, or a specific evidence gap. B is ready
for acceptance; C and architect synthesis own the unresolved current kernel
attribution. No further source archaeology, rerun or wait is needed for B.

Session portal: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-04-livepatch-ci-failures/>.
