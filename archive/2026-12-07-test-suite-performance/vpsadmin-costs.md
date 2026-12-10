# vpsAdmin initial scheduling costs

Planning calibration by implementer2, 2026-12-07. Only this file was edited;
no source changes, commits, builds, tests, dispatches or waits. This supersedes
this package's former lack of vpsAdmin calibration. Scheduling is now static
cost descending, uniformly random within exact cost groups: **no jitter**.
The architect owns the final interface and maintenance instructions.

## Proposed common scale

| Cost | Full-parent elapsed guidance | Meaning |
| --- | --- | --- |
| 1 | At most 2 minutes | Very short; no vpsAdmin annotation justified by these samples |
| 5 | Over 2 through 5 minutes | Short |
| 10 | Over 5 through 15 minutes, or unknown | Middle/default |
| 20 | Over 15 through 30 minutes | Long |
| 50 | Over 30 minutes | Very long |

These positive integer values are rank groups, not runtime weights, deadlines,
resource requests or qualification gates. Keep many tests at the same rank.
Do not assign unique minute-valued costs. A focused subset keeps its parent's
coarse cost; scripts/examples/protocols do not multiply that cost.

## Completed evidence

All three `ci.yml` runs/jobs completed successfully on attempt **1**.
Parent values below come directly from native `Test '<path>' successful in N
seconds` messages. They include the admitted parent's setup/VM execution and
cleanup, excluding GitHub queue delay, suite resource waiting and the earlier
prebuild stage. Do not sum `Script`/`Example` durations or workflow step times.

| Key | Exact run / native job | Source head | Scope / runner |
| --- | --- | --- | --- |
| A | [47162634658 / 144460066158](https://github.com/vpsfreecz/vpsadmin/actions/runs/47162634658/job/144460066158) | `89d6bd6d95bd5d3e0c5154087af186619512823d` | Dec 3 manual `mode=full`; 145 scripts / 125 parents; gh-runner2 |
| B | [46962113943 / 143752771752](https://github.com/vpsfreecz/vpsadmin/actions/runs/46962113943/job/143752771752) | `ddfc1510b31c5023205f36deb52b47813c86d28a` | Dec 2 push `mode=full`; 141 scripts / 121 parents; gh-runner1 |
| C | [47563655644 / 145811070726](https://github.com/vpsfreecz/vpsadmin/actions/runs/47563655644/job/145811070726) | `f2192db212dedd32bf4deec631154c3055c757f4` | Dec 5 selected run; 24 scripts / 6 complete parents; gh-runner1 |

Read-only remote check still found master at
`c45b205fc75ce7705d78454f7af90209bb8b7cf3`. Its declared
[`tests/ci-inventory.json`](https://github.com/vpsfreecz/vpsadmin/blob/c45b205fc75ce7705d78454f7af90209bb8b7cf3/tests/ci-inventory.json)
and A both contain exactly 125 parent paths / 145 script IDs: no current parent
lacks A evidence. Only `webui` (19 scripts) and `vps/user-data` (3 scripts) are
multi-script parents. A includes all of them. C also includes all 19 WebUI
scripts, so its WebUI parent duration is not a cheap focused subset.

A had 96 GiB assigned memory, 87.3 GiB runtime limit and 63 CPUs;
B had 100 GiB, 91.1 GiB and 72 CPUs; C had 100 GiB, 91.0 GiB and 72 CPUs.
Different hosts, concurrent workloads, random admission and source revisions
confound direct pooling. A is the complete, current-fixture calibration baseline;
B and C are cross-checks, not samples blindly averaged into a runtime estimate.
No pooled median across incompatible fixtures or hosts is used. A future median
must use complete parents with comparable runtime/source and runner conditions.

WebUI's 9264.40 s in B belongs to the old **three-VM physical backend** fixture
(24 GiB / 16 CPUs). Between B and A, `tests/suite/webui.nix` and its browser
fixtures were replaced with the **one-VM mock** (2 GiB / 4 CPUs). Do not carry
its old cost 50 forward. Current A/C WebUI times are 1300.80 / 874.12 s;
keep default 10 provisionally because they cross the 15-minute boundary.
C-to-current changes do not touch the inspected test/fixture/inventory/lock
paths; A-to-current does include browser scenario edits.

Raw read-only job logs are disposable local evidence:
`/tmp/2026-12-07-test-suite-performance-vpsadmin-{47162634658,46962113943,47563655644}.log`.
Stable recovery uses the run/job/attempt links above; the complete extracted
parent values are retained in the table below.

## Annotation groups

Firm cross-run examples: `vps/user-data` is cost 50 (49.8 / 42.8 minutes),
`cluster/node-evacuate-concurrency` is cost 20 (24.4 / 22.3), and
`storage/complex-destroy-order` is cost 20 (19.4 / 16.8). The eleven cost-5
parents below are under five minutes in both full runs. No parent reaches the
cost-1 band: the smallest observed value is 169.72 seconds.

The full proposal follows A's complete current-fixture bands, with conservative
middle/default 10 for `webui` and `admin/cluster-resource-package-assignment`,
both of which straddle a short/long boundary. Thirteen proposed cost-20 parents
also straddle 15 minutes across older B and A; treat those annotations as
**provisional**, not independently stable measurements. `vps/start-stop-restart-boot`
has additional current confirmation in C (988.53 s), while B was 565.06 s.
A minimal initial annotation set can use just the firm groups and leave
provisional cases at default 10; the table supplies the evidence for choosing.

Cost **1** (0 parents): none supported by these observations.

Cost **5** (11 parents): `admin/environment-defaults-propagation`, `admin/location-network-primary-switch`, `admin/nodectl-refresh-and-runtime-state`, `cluster/1-node`, `cluster/2-node`, `dns/zone-transfer-config`, `pool/create`, `tx/keep-going-final-state`, `tx/manual-confirmations`, `tx/release-retry-resolve`, `tx/rollback-state-machine`.

Cost **20** (15 parents): `admin/nodectld-minimal-watchdog`, `cluster/node-evacuate-basic`, `cluster/node-evacuate-concurrency`, `storage/backup-multiple-destinations-remote`, `storage/branching-rotation`, `storage/complex-destroy-order`, `storage/complex-rotation-order-pending`, `storage/repeated-rollback-branching`, `storage/rollback-dependent-branch-rotation`, `storage/topology-fixture-roundtrip`, `storage/vps-hard-delete-after-complex-history`, `storage/vps-hard-delete-complex-history-with-descendants`, `vps/migrate-with-open-maintenance-window`, `vps/start-stop-restart-boot`, `vps/swap-across-locations`.

Cost **50** (1 parents): `vps/user-data`.

Cost **10**: the remaining 98 parents in the table; omit the attribute when the final default is 10.

## Complete current-parent table

Seconds, rounded to one decimal for readability. `—` means the run did not
execute that parent. `same band` means available compatible-fixture samples
fall in one band; it is not proof of hardware equivalence. `boundary` flags
cross-band variation. `A only` has one complete current full-run observation.
B's obsolete WebUI value is shown for provenance, excluded from its status/cost.

| Parent path | A seconds | B seconds | C seconds | Proposed cost | Evidence |
| --- | ---: | ---: | ---: | ---: | --- |
| `admin/cluster-resource-package-assignment` | 280.1 | 364.7 | — | 10 | boundary; keep default |
| `admin/dataset-plan-lifecycle` | 312.3 | 408.3 | — | 10 | same band |
| `admin/environment-defaults-propagation` | 237.0 | 194.9 | — | 5 | same band |
| `admin/location-network-primary-switch` | 249.4 | 201.5 | — | 5 | same band |
| `admin/nodectl-read-and-queue-control` | 577.1 | 412.6 | — | 10 | same band |
| `admin/nodectl-refresh-and-runtime-state` | 235.6 | 184.7 | — | 5 | same band |
| `admin/nodectld-minimal-watchdog` | 1025.1 | 706.8 | — | 20 | boundary; provisional 20 |
| `admin/remote-mount-state` | 498.1 | 313.1 | — | 10 | same band |
| `admin/scheduler-socket-control` | 319.2 | 260.7 | — | 10 | boundary |
| `alerts/incident-escalation` | 883.3 | 748.0 | — | 10 | same band |
| `alerts/incident-report-process` | 579.2 | 532.0 | — | 10 | same band |
| `alerts/lifetime-and-daily-report` | 442.5 | 296.9 | — | 10 | boundary |
| `alerts/oom-report-notify-and-prune` | 443.1 | 294.1 | — | 10 | boundary |
| `client/snapshot-download` | 355.6 | 279.1 | — | 10 | boundary |
| `cluster/1-node` | 209.8 | 169.7 | — | 5 | same band |
| `cluster/2-node` | 241.2 | 185.6 | — | 5 | same band |
| `cluster/generate-migration-keys` | 397.5 | 265.8 | — | 10 | boundary |
| `cluster/node-evacuate-basic` | 1088.7 | 783.6 | — | 20 | boundary; provisional 20 |
| `cluster/node-evacuate-concurrency` | 1463.9 | 1337.0 | — | 20 | same band |
| `console-router` | 491.0 | 304.5 | — | 10 | same band |
| `dns/secondary-transfer-errors` | 318.1 | 238.7 | — | 10 | boundary |
| `dns/server-zone-lifecycle` | 668.4 | 388.3 | — | 10 | same band |
| `dns/zone-transfer-config` | 253.1 | 220.2 | — | 5 | same band |
| `download-mounter` | 487.5 | 348.1 | — | 10 | same band |
| `network/export-enable-disable-hosts` | 371.4 | 319.5 | — | 10 | same band |
| `network/export-lifecycle` | 654.4 | 267.2 | — | 10 | boundary |
| `network/network-interface-lifecycle` | 697.9 | 524.6 | — | 10 | same band |
| `network/network-interface-routes-and-host-ips` | 548.7 | 523.1 | — | 10 | same band |
| `network/network-interface-shaper-and-rename` | 495.7 | 452.2 | — | 10 | same band |
| `node/register` | 634.0 | 469.5 | — | 10 | same band |
| `pool/create` | 271.4 | 245.4 | — | 5 | same band |
| `services-up` | 363.5 | 347.8 | 390.3 | 10 | same band |
| `storage/backup-full-incremental` | 443.7 | 399.7 | — | 10 | same band |
| `storage/backup-full-incremental-remote` | 556.6 | 376.8 | — | 10 | same band |
| `storage/backup-multiple-destinations-diverged-remote` | 733.4 | 619.3 | — | 10 | same band |
| `storage/backup-multiple-destinations-remote` | 1143.5 | 833.2 | — | 20 | boundary; provisional 20 |
| `storage/backup-remote-interrupted-recv` | 627.4 | 383.3 | — | 10 | same band |
| `storage/backup-remote-interrupted-send` | 683.0 | 665.9 | — | 10 | same band |
| `storage/branching-destroy` | 856.3 | 613.1 | — | 10 | same band |
| `storage/branching-rotation` | 1248.9 | 686.3 | — | 20 | boundary; provisional 20 |
| `storage/branching-shared-snapshot-prune` | 500.5 | 360.9 | — | 10 | same band |
| `storage/complex-destroy-order` | 1165.3 | 1007.2 | — | 20 | same band |
| `storage/complex-rotation-order-pending` | 1176.2 | 774.8 | — | 20 | boundary; provisional 20 |
| `storage/dataset-destroy-after-rollback-history` | 715.0 | 514.2 | — | 10 | same band |
| `storage/dataset-destroy-complex-history` | 816.7 | 584.2 | — | 10 | same band |
| `storage/dataset-migrate-remote` | 497.4 | 355.0 | — | 10 | same band |
| `storage/dataset-migrate-retain-source` | 483.3 | 366.0 | — | 10 | same band |
| `storage/dataset-migrate-rsync-remote` | 477.6 | 371.0 | — | 10 | same band |
| `storage/dataset-migrate-same-node` | 379.2 | 438.4 | — | 10 | same band |
| `storage/dataset-migrate-same-node-with-exports` | 753.8 | 311.5 | — | 10 | same band |
| `storage/dataset-migrate-with-exports` | 533.7 | — | — | 10 | A only |
| `storage/group-snapshot` | 301.4 | 258.7 | — | 10 | boundary |
| `storage/history-divergence-new-tree` | 689.5 | 473.5 | — | 10 | same band |
| `storage/repeated-rollback-branching` | 1027.8 | 667.1 | — | 20 | boundary; provisional 20 |
| `storage/restore-after-reinstall-remote` | 766.5 | 568.8 | — | 10 | same band |
| `storage/restore-after-reinstall-with-descendants-remote` | 805.0 | 508.4 | — | 10 | same band |
| `storage/restore-remote-interrupted-recv` | 675.8 | 488.1 | — | 10 | same band |
| `storage/rollback-across-trees` | 741.8 | 626.4 | — | 10 | same band |
| `storage/rollback-dependent-branch-rotation` | 939.8 | 658.7 | — | 20 | boundary; provisional 20 |
| `storage/rollback-from-backup` | 530.1 | 441.3 | — | 10 | same band |
| `storage/rollback-from-remote-backup` | 652.3 | 457.1 | — | 10 | same band |
| `storage/rollback-with-descendants` | 749.9 | 527.7 | — | 10 | same band |
| `storage/snapshot-download-full-archive` | 334.6 | 257.1 | — | 10 | boundary |
| `storage/snapshot-download-full-stream` | 322.4 | 250.1 | — | 10 | boundary |
| `storage/snapshot-download-incremental-branch-mismatch` | 630.1 | 450.2 | — | 10 | same band |
| `storage/snapshot-download-incremental-stream` | 354.3 | 275.4 | — | 10 | boundary |
| `storage/snapshot-download-incremental-transfer` | 483.2 | 369.7 | — | 10 | same band |
| `storage/snapshot-download-remove` | 349.3 | 281.3 | — | 10 | boundary |
| `storage/source-rotation-after-backup-prune` | 711.0 | 493.2 | — | 10 | same band |
| `storage/topology-fixture-replay` | 391.3 | 172.3 | — | 10 | boundary |
| `storage/topology-fixture-roundtrip` | 1035.6 | 733.1 | — | 20 | boundary; provisional 20 |
| `storage/topology-reconciliation` | 768.6 | 477.6 | — | 10 | same band |
| `storage/vps-hard-delete-after-complex-history` | 1010.3 | 878.8 | — | 20 | boundary; provisional 20 |
| `storage/vps-hard-delete-complex-history-with-descendants` | 1130.6 | 870.5 | — | 20 | boundary; provisional 20 |
| `supervisor/runtime-ingestion` | 451.6 | 343.4 | — | 10 | same band |
| `tasks/auth-session-housekeeping` | 310.4 | 242.0 | — | 10 | boundary |
| `tasks/dataset-expansion-enforce-and-resolve` | 598.0 | 430.8 | — | 10 | same band |
| `tasks/dns-reverse-record-check` | 315.5 | 387.2 | — | 10 | same band |
| `tasks/prometheus-export` | 331.5 | 280.2 | — | 10 | boundary |
| `tx/chain-lifecycle` | 463.0 | 408.6 | — | 10 | same band |
| `tx/invalid-signature` | 585.4 | 430.8 | 562.8 | 10 | same band |
| `tx/keep-going-final-state` | 276.4 | 229.1 | — | 5 | same band |
| `tx/manual-confirmations` | 239.8 | 176.0 | — | 5 | same band |
| `tx/release-retry-resolve` | 213.7 | 170.5 | — | 5 | same band |
| `tx/rollback-state-machine` | 277.2 | 241.0 | — | 5 | same band |
| `user/create-with-initial-vps` | 524.5 | 462.3 | — | 10 | same band |
| `user/hard-delete-cascade` | 596.6 | 501.2 | — | 10 | same band |
| `user/soft-delete-revive-auth` | 603.5 | 510.7 | — | 10 | same band |
| `user/suspend-resume-cascade` | 701.9 | 654.2 | — | 10 | same band |
| `user/user-namespace-lifecycle` | 515.0 | 442.4 | — | 10 | same band |
| `vps/autostart-monitoring` | 550.0 | 429.8 | — | 10 | same band |
| `vps/clone-different-owner` | 591.3 | 421.5 | — | 10 | same band |
| `vps/clone-remote` | 754.9 | 559.2 | — | 10 | same band |
| `vps/clone-remote-consistent` | 732.4 | 538.5 | — | 10 | same band |
| `vps/clone-remote-consistent-keep-snapshots` | 734.3 | 548.6 | — | 10 | same band |
| `vps/clone-same-node` | 593.2 | 546.5 | — | 10 | same band |
| `vps/clone-with-descendants-and-mounts` | 732.6 | 535.9 | — | 10 | same band |
| `vps/create` | 338.7 | 304.3 | — | 10 | same band |
| `vps/expand-and-shrink-dataset` | 402.0 | 330.5 | — | 10 | same band |
| `vps/hard-delete-basic` | 500.8 | 319.3 | — | 10 | same band |
| `vps/migrate` | 729.4 | 511.8 | — | 10 | same band |
| `vps/migrate-interrupted-rsync` | 519.8 | — | — | 10 | A only |
| `vps/migrate-no-start` | 605.1 | 544.8 | — | 10 | same band |
| `vps/migrate-skip-start` | 625.4 | 430.5 | — | 10 | same band |
| `vps/migrate-with-data-check` | 662.8 | 530.8 | 730.8 | 10 | same band |
| `vps/migrate-with-descendants` | 660.4 | — | — | 10 | A only |
| `vps/migrate-with-open-maintenance-window` | 976.6 | 691.4 | — | 20 | boundary; provisional 20 |
| `vps/migrate-with-subdataset-mounts` | 666.1 | 543.6 | — | 10 | same band |
| `vps/mount-lifecycle` | 563.8 | 347.5 | — | 10 | same band |
| `vps/passwd` | 539.2 | 322.3 | — | 10 | same band |
| `vps/public-key` | 578.8 | 400.8 | — | 10 | same band |
| `vps/reinstall` | 579.8 | 369.5 | — | 10 | same band |
| `vps/reinstall-with-user-data-and-keys` | 604.2 | 394.0 | — | 10 | same band |
| `vps/replace-no-start` | 731.2 | 667.6 | — | 10 | same band |
| `vps/replace-remote` | 733.3 | 541.2 | — | 10 | same band |
| `vps/replace-same-node` | 704.4 | 542.9 | — | 10 | same band |
| `vps/replace-with-backups` | 545.0 | 451.4 | — | 10 | same band |
| `vps/replace-with-backups-remote` | 705.9 | 477.6 | — | 10 | same band |
| `vps/replace-with-descendants-and-mounts` | 850.7 | 671.4 | — | 10 | same band |
| `vps/start-stop-restart-boot` | 945.8 | 565.1 | 988.5 | 20 | boundary; provisional 20 |
| `vps/swap-across-locations` | 983.8 | 679.8 | — | 20 | boundary; provisional 20 |
| `vps/update-resources-and-features` | 843.4 | 330.1 | — | 10 | same band |
| `vps/user-data` | 2986.1 | 2566.8 | — | 50 | same band |
| `webui` | 1300.8 | 9264.4 | 874.1 | 10 | current boundary; B obsolete; keep default |
| `webui-protocol` | 379.4 | — | 399.9 | 10 | same band |

## Proposed maintenance rules

1. Review cost when adding a test or materially changing its runtime, fixture,
   repetitions or selected script set. Use the existing successful CI native
   parent result; record run/job/attempt/head and the complete selected script
   set in ordinary review evidence. Unknown/new parents start at default 10.
2. Compare two or three recent successful full-parent samples when readily
   available. Prefer the median only within the same supported fixture/runtime
   and comparable runner conditions; keep raw per-run values when conditions
   differ. Never sum script times for parallel scripts or add prebuild/queue.
3. Choose one common rank, not a bespoke duration. Boundary variability normally
   keeps the middle/default until existing subsequent coverage clarifies it.
   Do not launch extra CI solely to calibrate a cost or add a runtime database.
4. A changed fixture invalidates its old timing baseline. In particular, current
   mock WebUI must not inherit the former physical cluster's rank 50. A short
   focused script selection is insufficient evidence to lower the whole parent.
5. Keep static descending groups with uniform random ties, existing resource-fit
   backfill and oversized-alone handling, fixed runners/resources and OOM-safe
   prebuild unchanged. Rank values do not change coverage, retries, expected
   failures, timeouts or the user's full-nightly coverage requirement.

The durable authoring guidance belongs beside the OS shared framework's runtime
scheduling contract, with a short vpsAdmin test-authoring reference. This session
file owns the dated calibration and exact evidence, not the product rulebook.

Package complete for lead/architect acceptance. No implementation authorized.
Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-07-test-suite-performance/>
