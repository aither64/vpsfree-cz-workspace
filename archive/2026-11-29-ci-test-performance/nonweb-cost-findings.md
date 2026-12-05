# Non-WebUI cost and qualification evidence

Implementer0; bounded follow-up using only the previously retained logs/sample
and downloaded artifact. No new run queries/downloads, builds, check reruns,
application edits or commits. Prior run-evidence package accepted; this package
owns this report only. Selector policy belongs to implementer1, UI mocks to
implementer2, synthesis to architect0.

## What remains slow without WebUI

In [run 46230309922, job 141244418354](https://github.com/vpsfreecz/vpsadmin/actions/runs/46230309922/job/141244418354),
head `cd5f2c65c3b548f5f920495ef2c3dc5805c27558`, attempt 1, push:

- Dispatcher starts **2026-11-29 05:58:00.621 UTC**. Last non-WebUI parent,
  `storage/backup-multiple-destinations-remote`, finishes **13:18:34.522 UTC**:
  **7h20m34s observed non-WebUI dispatch span**. Removing WebUI would not make
  the recorded non-WebUI work short. This is not a measured rerun without
  WebUI: changed contention/order could change its elapsed time.
- The 119 non-WebUI parents sum to **25.27 child-hours**: 41 storage parents
  contribute 11.61h, 30 VPS parents 6.45h, five cluster parents 1.33h. Storage
  plus VPS account for **71.4% of cumulative child duration**. These overlap;
  none of these sums is whole-job elapsed time, runner-hours or CPU-hours.
- Nominal admission resources for non-WebUI parents: **50 three-VM parents**
  reserve 24GiB/16 vCPUs each; 62 two-VM parents reserve 16GiB/12 vCPUs;
  five two-VM parents reserve 10GiB/10 vCPUs; one single-VM parent reserves
  8GiB/8 vCPUs; one fixture-replay parent has no VMs. The two-node cluster
  includes the services VM, hence three VMs. Actual CPU/IO pressure is unknown.
- Recurrence in the retained full-run logs: non-WebUI dispatch-to-last-finish
  spans are **5h33m** (45903067333), **5h16m** (46021440707), and **4h40m**
  in successful 46193471520. The selected 100-parent run 46068555665 has
  **3h36m** of observed non-WebUI span; the selected 22-parent run 46005898765
  has **1h04m**. These different inputs/runners are not a speedup experiment.

Thus earlier WebUI dispatch or more shards addresses feedback latency only.
**Reducing work per ordinary feature push requires qualifying out irrelevant
real-cluster operation families**, while preserving explicit deferred coverage.

## Representative expensive non-WebUI cases

Times below are from that same worst-run artifact and outer log. Parent includes
build/preparation, VM setup, examples and finalization. “Example flow” includes
fixture creation, operations and waits inside examples; it is not assertion CPU
time. Every listed real-cluster case reserves three VMs/24GiB/16 vCPUs.

| Parent | Parent minutes | Before first script / script minutes / example-flow minutes | Directly established purpose |
| --- | --- | --- | --- |
| `storage/vps-hard-delete-complex-history-with-descendants` | 38.32 | 1.18 / 36.33 / 29.67 | Remove primary descendant subtree; preserve detached backups; later destroy backup-only subtree |
| `cluster/node-evacuate-concurrency` | 36.75 | 1.03 / 34.57 / 31.76 | Three real VPS migrations run one at a time, in plan order; destination data proof and source-container absence |
| `storage/vps-hard-delete-after-complex-history` | 34.11 | 0.95 / 32.08 / 27.81 | Complex rollback/tree history, primary deletion, detached backup preservation and final metadata cleanup |
| `storage/backup-multiple-destinations-remote` | 31.71 | 1.33 / 29.64 / 23.48 | Lagging destinations, shared snapshots, irreversible cleanup failure/retry, preserved data, full then incremental reenable |
| `storage/topology-fixture-roundtrip` | 25.60 | 1.11 / 23.53 / 18.36 | Build live complex history, capture normalized fixture, compare replay diagnostic contract |
| `vps/clone-remote-consistent` | 24.95 | 1.21 / 22.32 / 13.74 | Real remote clone operation; retained timing only, assertion intent not source-audited here |
| `vps/migrate-with-data-check` | 9.54 | 0.78 / 8.20 / 5.70 | Actual rootfs/config/state transfer, destination contents/checksum, IP retention and source removal |

Other expensive parent examples: history divergence 26.87m; branching destroy
26.61m; source rotation after backup prune 25.59m; branching rotation 25.25m;
restore after reinstall with descendants 24.48m; interrupted backup send 24.41m;
rollback-dependent branch rotation 24.28m. These are distinct parent scenarios,
not multiple executions of the same test in this run.

The non-WebUI preparation-to-first-script intervals sum to 128.28 minutes
across 119 parallel children; the overall maximum remains 188.56 seconds.
For the top two cases above, **29.67 and 31.76 minutes occur within operation
examples**, compared with about one minute before the first script. Another
6.67 and 2.80 minutes respectively occur inside the script before its example
begins, including suite/VM initialization. Untimestamped Nix output prevents
exact build accounting, but multi-hour heavy compilation is not supported as
the dominant cause. The previous report's 356 unique derivation builds/no
kernel observation remains applicable; cache-hit rates remain unknown.

## What the source permits us to qualify

All source reads below use the exact run head above in the existing bare clone.
They are references, not an implementation or proof of replacement-test parity.

1. **Storage history is expensive repeated setup, with different safety claims.**
   [Shared helpers, lines 2687–2835](https://github.com/vpsfreecz/vpsadmin/blob/cd5f2c65c3b548f5f920495ef2c3dc5805c27558/tests/suite/storage/remote-common.nix#L2687)
   show repeated-rollback topology performs eight create-and-backup snapshots
   and two rollbacks. Complex multi-tree topology performs ten snapshots/backups,
   two rollbacks and a reinstall/reset, waiting for the real chains. The
   [cluster setup at line 3578](https://github.com/vpsfreecz/vpsadmin/blob/cd5f2c65c3b548f5f920495ef2c3dc5805c27558/tests/suite/storage/remote-common.nix#L3578)
   starts services plus both nodes for each parent. Both hard-delete cases and
   live fixture roundtrip rebuild complex history; branching destroy/rotation
   rebuild repeated-rollback history. This is a concrete qualification target
   for unrelated auth, UI, or isolated API helpers. It does **not** prove the
   different destroy/rotation/descendant guarantees redundant.
2. **Keep real storage/transaction coverage for changes that affect execution.**
   [Descendant hard delete, lines 35–174](https://github.com/vpsfreecz/vpsadmin/blob/cd5f2c65c3b548f5f920495ef2c3dc5805c27558/tests/suite/storage/vps-hard-delete-complex-history-with-descendants.nix#L35)
   checks node1 ZFS datasets absent, node2 backup still present, then backup
   removal after a later destroy, together with chain/DB consistency. The
   [non-descendant case](https://github.com/vpsfreecz/vpsadmin/blob/cd5f2c65c3b548f5f920495ef2c3dc5805c27558/tests/suite/storage/vps-hard-delete-after-complex-history.nix#L34)
   separately checks expiration and complete record cleanup. A mock response
   cannot establish these physical outcomes. Likewise,
   [multi-destination backup, lines 176–324](https://github.com/vpsfreecz/vpsadmin/blob/cd5f2c65c3b548f5f920495ef2c3dc5805c27558/tests/suite/storage/backup-multiple-destinations-remote.nix#L176)
   deliberately holds a real ZFS snapshot to fail irreversible cleanup, retries,
   verifies live checksum/retained backup entries, then re-enables full and
   incremental transfers. Preserve that coverage for backup/cleanup changes;
   do not select it merely because an unrelated change shares a broad domain.
3. **Separate migration planning assertions from physical transfer guarantees.**
   [Evacuation concurrency, lines 43–129](https://github.com/vpsfreecz/vpsadmin/blob/cd5f2c65c3b548f5f920495ef2c3dc5805c27558/tests/suite/cluster/node-evacuate-concurrency.nix#L43)
   creates/starts three VPSes, pauses real node queues, asserts running/queued
   state transitions, completes each migration serially, checks destination data
   and source absence. Queue order/plan-state logic is a candidate for cheaper
   API/DB tests when only planning changes, but those cannot replace its
   node/transaction integration guarantee. The
   [9.54m migration case, lines 75–149](https://github.com/vpsfreecz/vpsadmin/blob/cd5f2c65c3b548f5f920495ef2c3dc5805c27558/tests/suite/vps/migrate-with-data-check.nix#L75)
   demonstrates a narrower real transfer smoke with content/checksum and source
   cleanup. It is a possible qualification building block, not proven coverage
   for interrupted transfer, descendants, maintenance windows or evacuation.
4. **A cheap planning/diagnostic boundary already exists.**
   [Live fixture roundtrip, lines 48–85](https://github.com/vpsfreecz/vpsadmin/blob/cd5f2c65c3b548f5f920495ef2c3dc5805c27558/tests/suite/storage/topology-fixture-roundtrip.nix#L48)
   builds live history then compares normalized JSON, delete-order leaf sets and
   replay. [Offline replay](https://github.com/vpsfreecz/vpsadmin/blob/cd5f2c65c3b548f5f920495ef2c3dc5805c27558/tests/suite/storage/topology-fixture-replay.nix#L27)
   declares `machines = {}` and tests fixture diagnostics/contracts. In this
   artifact its script takes **0.04s**, although the whole parent takes 149.36s;
   the remaining parent overhead is not attributed here. Normalization and
   pure ordering logic changes can preferentially use/extend offline fixtures;
   live roundtrip remains needed to verify capture against real DB/ZFS history.
   This is stronger evidence for cheaper qualification than a speculative mock.
5. **Auth contains separable checks, but current lifecycle coverage is mixed.**
   [Soft-delete/revive auth, lines 37–78](https://github.com/vpsfreecz/vpsadmin/blob/cd5f2c65c3b548f5f920495ef2c3dc5805c27558/tests/suite/user/soft-delete-revive-auth.nix#L37)
   verifies password auth/session closure alongside VPS/export/DNS disable/revive
   and waits for chains. It costs 13.48m with two VMs, including 8.49m script and
   4.84m example flow. API authentication/session assertions can plausibly be
   covered in cheaper API tests; the combined node/lifecycle side effects still
   need relevant integration. Existing API-spec parity was not audited here.
   UI rendering, controls and request construction have no reason to rerun the
   above history/evacuation families solely for presentation changes; exact
   mock/API boundaries remain with implementer2/implementer1.

## Proposal for the fast default lane

Prioritize **less real work per ordinary push**, not moving identical work to
more runners. Qualification should select exact affected API/unit/fixture
checks, relevant UI contracts/mocks, and the smallest justified real operation
smoke; choose extended history/failure/migration families only when their
execution guarantees are affected. A migration data-smoke does not subsume
all migration variants, and a descendant delete test is not proven to subsume
the base case. Preserve an explicit full/extended lane for those residual
contracts and conservative handling of unknown/shared inputs; architect0 and
the lead own whether/when that lane runs. No cadence or time budget is a user
requirement inferred by this report, and no saving has been measured.

A useful first qualification decision is the repeated storage-history matrix:
which changed paths truly require snapshot/rollback/reinstall/delete/remote
failure execution, and which require only API planning or offline diagnostic
checks. Implementer1 owns its concrete map and selected inventory; this report
supplies cost and safety evidence. Shared mutable clusters would change test
isolation and are outside this bounded proposal. No speedup is claimed from
summing parent costs or hypothetical simultaneous execution.

## Provenance, reproduction and remaining uncertainty

Timing inputs: `raw/logs-46230309922.txt`, the same five comparison job logs
named above, and previously downloaded
[artifact 15317202478](https://github.com/vpsfreecz/vpsadmin/actions/runs/46230309922/artifacts/15317202478).
Representative members are `os-test-storage__vps-hard-delete-complex-history-with-descendants-d3eb829a/test-runner.log`,
`os-test-cluster__node-evacuate-concurrency-1922dfba/test-runner.log`,
`os-test-storage__backup-multiple-destinations-remote-37f643c1/test-runner.log`,
and `os-test-storage__topology-fixture-roundtrip-b9c1e38f/test-runner.log`.
Parse outer `Running test`/`Test … successful in` timestamps, resource reservations,
and inner `Running script`/`Script … finished`/example-duration records. Inner
+0100 timestamps were converted to UTC. Exact source reads used:

```sh
git --git-dir=repos/vpsadmin.git show cd5f2c65c3b548f5f920495ef2c3dc5805c27558:tests/suite/<path>.nix
```

No source files were changed. Raw evidence remains ignored/untracked; no raw
logs or guest values are copied here. See [run-findings.md](run-findings.md)
for run sample boundaries and original commands. This is a source/log sample,
not a full overlap audit: exact time inside individual API/DB/node commands,
real host contention, cache telemetry, replacement-test parity and the safe
minimum coverage for every runtime path remain unknown. Operation waits are
observed by scenario timing and source, not separately timed as CPU versus IO.
No blanket deletion, full-suite waiver or test-budget promise follows.
