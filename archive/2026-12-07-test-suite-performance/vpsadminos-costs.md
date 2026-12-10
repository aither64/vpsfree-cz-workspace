# Initial vpsAdminOS scheduling cost calibration

Planning evidence only, implementer0, 2026-12-07. Extracted from already retained successful full CI logs; no new API downloads, source edits, builds, tests, Nix evaluation, dispatches or commits. The current planning head last inspected by the NFS package was `f2b3b9820d7b4d59a28d2b11a506b3ab098bba70`; timing receipts below belong to their exact older heads. Repository/source instruction edits belong to a future implementation package.

## Contract and recommended bands

Use **static descending exact-cost groups**, with uniform random ordering **within each equal-cost group**. Keep the existing resource-fit/backfill rules. There is no affected-change selection or multiplicative jitter in this plan. Costs are positive **ordering ranks**, not runtime estimates, resource weights, probabilities, deadlines or guaranteed start times.

Architect0 settled these common authoring bands for both projects:

| Parent execution wall time, as a calibration guide | Rank |
| --- | ---: |
| ≤2 minutes | 1 |
| >2–5 minutes | 5 |
| >5–15 minutes | 10 |
| >15–30 minutes | 20 |
| >30 minutes | 50 |
| Unknown / new / materially changed workload | **10 default** |

Five groups are adequate: the observations contain clear sub-minute cases and two hour-class cases. Boundary variation does not justify many unique values. Numeric distances do not matter to the ordering: 50 is not five times the allocation or probability of 10.

## Evidence and parent semantics

| Successful full staging push, attempt 1 | Head SHA | Test job / retained source |
| --- | --- | --- |
| 44221856155, Nov18 | `ccd51ed38ebffa2e744f7f8847668bc2e3413378` | [134526873660](https://github.com/vpsfreecz/vpsadminos/actions/runs/44221856155/job/134526873660) |
| 47744728293, Dec7 | `5464ed3bc5265d48bf3879ec674e34c150c66f13` | [146394764427](https://github.com/vpsfreecz/vpsadminos/actions/runs/47744728293/job/146394764427) |
| 47781030976, Dec7 | `ed4f459dc967f0f40bbab1b869bc88f831c4ab9b` | [146511556879](https://github.com/vpsfreecz/vpsadminos/actions/runs/47781030976/job/146511556879) |
| 47829589381, Dec7 | `e5c0b2c82c4da0de069ba481c630f1f88f1a492b` | [146680035275](https://github.com/vpsfreecz/vpsadminos/actions/runs/47829589381/job/146680035275) |

Each value comes from the native runner's `Test '<parent-id>' successful in <seconds> seconds` completion line. It is **one parent test's execution wall time**, including its fixture/script lifecycle, excluding GitHub queue/build/prebuild and time waiting for the parent resource reservation. Do not sum simultaneously executing scripts, example durations or other parents to infer this value. Do not copy the full parent rank to every script and then sum it: that would multiply the cost by script count. This table supplies one parent scheduling annotation per identity; a parent remains one resource-admission item even if it has several scripts.

All 114 December parent identities appear in all three retained December successes (110 in November). The proposed ranks below use the **median of those three December parent times**. November is a historical comparison only, not a fourth sample blindly averaged into a changed workload. The December jobs ran on different fixed capacity pools: runner1/3 about 91 GiB RAM /72 CPU versus runner5 38.8 GiB /45 CPU. Concurrency/contention, randomized order and different source heads confound raw timing. Median bands are an initial coarse annotation, not a controlled benchmark.

## Initial annotations

The complete measured December list is readily available, so the table below can seed all **114 observed parents** without inventing costs for unobserved tests. There are **41 rank-1**, **43 rank-5**, **20 rank-10**, **8 rank-20** and **2 rank-50** candidates. Rank 10 entries may simply inherit the default. Thus the useful explicit annotation set is **94 nondefault parents**, including short tests rather than leaving all short work at the middle default. Confirm current registration/selection identity before applying a historic row, especially release-specific parents.

The clearest first batch is rank 50 for `osctl/nfs-cancellation` and `dist-config/nixos-persistence-upgrade`; rank 20 for consistently long `kernel/loadavg`, `dist-config/start-stop`, `docker/almalinux`, `system/install-zfs`; and explicit rank 1 for the stable small parents such as `driver/rspec`, `driver/nixos`, `secrets`, `prometheus/exporters`, `system/boot/runit`, `system/switch-to-configuration`, `defaults`, `cgroups/system-v1`, `cgroups/system-v2` and `osctl/ct-cat`. The full table avoids requiring another calibration package to annotate the remaining clear short parents.

Seconds below are reported parent wall times. **†** marks a parent whose three December samples cross a proposed duration boundary; retain a coarse median rank and revisit only after a material change or repeated evidence, not on every fluctuation. No unobserved parent should be assigned a short rank merely because its name sounds small.

| Parent ID | Rank | Nov18 seconds | Dec7 min–max seconds | Dec7 median seconds |
| --- | ---: | ---: | ---: | ---: |
| `dist-config/nixos-persistence-upgrade` | 50 | 3494.77 | 3696.07–4558.84 | 4157.03 |
| `osctl/nfs-cancellation` | 50 | 4006.46 | 3794.63–4908.39 | 4741.06 |
| `dist-config/netif-routed` † | 20 | 1514.02 | 1578.62–1940.13 | 1712.46 |
| `dist-config/start-stop` | 20 | 1334.54 | 1301.56–1394.94 | 1350.03 |
| `docker/almalinux` | 20 | 1221.09 | 1102.99–1316.44 | 1314.11 |
| `docker/ubuntu` † | 20 | 897.77 | 840.47–1346.80 | 1027.55 |
| `kernel/loadavg` | 20 | 1431.35 | 1447.93–1730.33 | 1598.25 |
| `osctld/resilience` † | 20 | 1369.21 | 1237.57–1930.48 | 1443.68 |
| `system/install` † | 20 | 983.48 | 840.61–1066.28 | 1016.68 |
| `system/install-zfs` | 20 | 1050.96 | 910.50–1432.62 | 1149.49 |
| `cgroups/mount-v2` | 10 | 411.23 | 421.93–505.51 | 468.34 |
| `dist-config/systemd-rundir` | 10 | 363.35 | 391.87–446.24 | 417.53 |
| `docker/debian` † | 10 | 398.49 | 295.32–354.08 | 320.05 |
| `docker/fedora` | 10 | 401.83 | 317.60–391.48 | 365.00 |
| `driver/vpsadminos` | 10 | 351.00 | 357.83–378.01 | 364.74 |
| `kernel/cpu-view/cgroups-v1` | 10 | 631.05 | 524.02–752.41 | 673.84 |
| `kernel/cpu-view/cgroups-v2` | 10 | 476.64 | 558.30–721.10 | 684.84 |
| `kernel/memory-view/cgroups-v1` | 10 | 409.24 | 419.57–505.05 | 420.82 |
| `kernel/memory-view/cgroups-v2` | 10 | 465.02 | 411.17–556.18 | 516.63 |
| `kernel/tmpfs/cgroups-v1` | 10 | 469.10 | 493.16–811.66 | 614.96 |
| `kernel/tmpfs/cgroups-v2` | 10 | 499.11 | 492.01–638.35 | 497.77 |
| `kernel/vpsadminos` | 10 | 1940.72 | 499.91–763.04 | 678.80 |
| `osctl/ct-local-transfer` | 10 | 619.09 | 538.08–782.36 | 640.55 |
| `osctl/ct-runscript-v1` † | 10 | 320.35 | 296.69–371.79 | 312.15 |
| `osctl/ct-runscript-v2` | 10 | 321.81 | 309.71–400.99 | 313.48 |
| `osctl/ct-send-recv` | 10 | 593.45 | 587.18–684.23 | 635.87 |
| `osctl/ct-transient-failures-v1` | 10 | 435.00 | 363.77–431.28 | 366.96 |
| `osctl/ct-transient-failures-v2` | 10 | 427.46 | 372.04–418.99 | 375.61 |
| `snap/fedora` | 10 | 308.76 | 302.67–342.15 | 309.70 |
| `systemd/device-units` | 10 | 416.35 | 372.90–456.04 | 429.36 |
| `cgroups/devices-v2` | 5 | 168.48 | 125.86–194.93 | 151.91 |
| `cgroups/mount-v1` † | 5 | 277.05 | 294.75–429.97 | 299.07 |
| `cgroups/mount-v2-on-v1` † | 5 | 277.84 | 238.09–354.01 | 294.78 |
| `crashdump/inspect` | 5 | 148.85 | 149.15–236.52 | 175.93 |
| `crashdump/nfs-inspect` | 5 | 237.22 | 197.18–234.38 | 227.74 |
| `dist-config/netif-bridge` | 5 | 184.45 | 149.93–178.62 | 156.89 |
| `dist-config/nixos-resolvers` † | 5 | 201.02 | 202.02–308.30 | 214.53 |
| `dist-config/nonsystemd-rundir` | 5 | 160.75 | 151.55–203.41 | 163.31 |
| `dist-config/systemd-rundir-limits` | 5 | 212.22 | 200.13–234.22 | 217.94 |
| `docker/alpine` | 5 | 345.67 | 223.10–299.93 | 278.44 |
| `docker/arch` † | 5 | 378.25 | 248.24–331.17 | 269.33 |
| `driver/disk-preservation` | 5 | 186.19 | 169.28–210.92 | 178.66 |
| `firewall/conntrack` | 5 | 130.99 | 124.95–140.72 | 130.01 |
| `incus/arch` | 5 | 221.16 | 141.56–159.36 | 147.23 |
| `incus/debian` | 5 | 183.63 | 175.20–182.72 | 177.29 |
| `incus/fedora` | 5 | 158.37 | 176.54–200.05 | 177.67 |
| `kernel/livepatch-set@production-manager-private-stack` | 5 | 187.74 | 164.87–167.22 | 166.68 |
| `kernel/misc` | 5 | 162.27 | 147.15–185.24 | 165.71 |
| `kernel/module-autoload` | 5 | 203.86 | 209.82–252.43 | 230.53 |
| `kernel/tracing-tools` | 5 | 240.67 | 213.12–264.92 | 218.20 |
| `kernel/uptime` † | 5 | 245.35 | 226.38–301.76 | 268.69 |
| `osctl-exportfs/mount` | 5 | 130.49 | 122.63–139.15 | 122.77 |
| `osctl/ct-chown-filecaps` | 5 | 321.43 | 193.73–298.03 | 218.73 |
| `osctl/ct-chown-filecaps-zfs-6.18.49` | 5 | — | 202.39–233.74 | 224.50 |
| `osctl/ct-exec-v1` | 5 | 169.29 | 133.83–213.88 | 175.28 |
| `osctl/ct-exec-v2` | 5 | 153.78 | 161.74–190.45 | 168.99 |
| `osctl/ct-image-fetch` | 5 | 164.51 | 132.41–164.08 | 132.87 |
| `osctl/ct-map-mode` † | 5 | 116.49 | 117.34–129.38 | 122.43 |
| `osctld/direct-start` | 5 | 163.76 | 142.98–211.10 | 145.60 |
| `osctld/restart` | 5 | 161.91 | 148.27–173.91 | 159.96 |
| `podman/almalinux` | 5 | 276.83 | 228.77–289.98 | 245.61 |
| `podman/arch` | 5 | 169.44 | 144.65–184.27 | 166.71 |
| `podman/debian` | 5 | 192.00 | 141.11–168.23 | 148.52 |
| `podman/fedora` † | 5 | 195.92 | 183.91–301.12 | 212.63 |
| `podman/ubuntu` | 5 | 157.55 | 149.31–183.94 | 159.08 |
| `rtnl-watchdog` | 5 | 192.18 | 214.68–229.87 | 218.31 |
| `snap/ubuntu` † | 5 | 309.09 | 283.05–326.83 | 299.22 |
| `systemd/ebpf` † | 5 | 290.17 | 270.18–329.72 | 276.96 |
| `upgrade/impermanence-from-2abbe3cc1c10@v1` | 5 | 145.63 | 141.47–159.77 | 152.18 |
| `upgrade/impermanence-from-2abbe3cc1c10@v2` | 5 | 131.05 | 131.60–163.64 | 141.80 |
| `zfs/mmap-nosync` | 5 | 148.02 | 135.13–147.07 | 137.57 |
| `zfs/overlayfs-deadlock` | 5 | 178.21 | 162.15–185.38 | 183.82 |
| `zfs/send-recv` | 5 | — | 141.83–163.90 | 149.30 |
| `cgroups/devices-v1` † | 1 | 117.54 | 92.27–127.93 | 98.84 |
| `cgroups/system-v1` | 1 | 53.53 | 51.16–55.17 | 53.80 |
| `cgroups/system-v2` | 1 | 45.22 | 45.45–51.03 | 48.64 |
| `crashdump/default` | 1 | 75.46 | 83.43–117.33 | 93.98 |
| `ctstartmenu/setup` | 1 | 84.16 | 80.51–89.90 | 85.05 |
| `declarative-containers` † | 1 | 106.32 | 107.69–120.87 | 118.69 |
| `defaults` | 1 | 44.24 | 45.13–53.35 | 46.83 |
| `driver/named-shells` | 1 | 73.25 | 64.13–71.24 | 67.03 |
| `driver/nixos` | 1 | 29.79 | 30.31–34.03 | 30.55 |
| `driver/parallel-test-scripts` | 1 | 18.06 | 0.04–1.31 | 0.20 |
| `driver/rspec` | 1 | 0.04 | 0.04–0.04 | 0.04 |
| `ebpf-livepatch` | 1 | 18.38 | 2.23–12.37 | 3.72 |
| `ebpf-livepatch-lifecycle` | 1 | 38.20 | 37.68–53.87 | 43.73 |
| `kernel/cpu-view/short-affinity` † | 1 | — | 82.26–126.93 | 85.76 |
| `kernel/cpu-view/short-affinity@6.12.120` | 1 | — | 81.02–92.10 | 83.88 |
| `kernel/namespaces` † | 1 | 107.75 | 82.04–122.83 | 92.31 |
| `kernel/syslogns` | 1 | 88.01 | 92.24–102.11 | 94.86 |
| `kernel/vpsadminos-selftests` | 1 | 54.66 | 48.02–56.43 | 49.75 |
| `osctl/ct-cat` | 1 | 65.31 | 58.35–78.71 | 66.81 |
| `osctl/ct-console` | 1 | 83.06 | 86.40–111.61 | 99.05 |
| `osctl/ct-mounts` | 1 | 82.09 | 76.12–91.81 | 78.07 |
| `osctl/ct-mounts-races` | 1 | 83.42 | 79.39–93.69 | 86.95 |
| `osctl/ct-passwd` | 1 | 78.68 | 71.68–83.48 | 79.21 |
| `osctl/ct-uid-gid` | 1 | 59.25 | 59.28–67.54 | 61.49 |
| `osctl/image-repository-build-service` | 1 | 50.18 | 44.68–51.52 | 45.93 |
| `osctl/pool/export-cleanup` | 1 | 58.56 | 59.13–80.05 | 78.97 |
| `osctld/switch-user-prlimits` | 1 | 88.11 | 96.89–113.81 | 111.28 |
| `prometheus/exporters` | 1 | 43.88 | 43.17–47.57 | 44.18 |
| `secrets` | 1 | 38.77 | 39.49–41.77 | 40.26 |
| `system/boot/runit` | 1 | 39.39 | 39.81–47.80 | 43.00 |
| `system/boot/stage-2` | 1 | 42.46 | 41.98–45.17 | 44.71 |
| `system/livepatch-activation` | 1 | 66.04 | 68.00–80.78 | 68.83 |
| `system/switch-to-configuration` | 1 | 43.50 | 42.12–45.32 | 43.53 |
| `system/sysctl` | 1 | 90.72 | 90.09–112.10 | 92.31 |
| `systemd/credentials` | 1 | 78.11 | 71.78–89.69 | 75.83 |
| `zfs/block-cloning-corruption` | 1 | 48.18 | 46.70–61.35 | 53.92 |
| `zfs/boot-modes` | 1 | 86.14 | 87.10–98.88 | 93.14 |
| `zfs/fallocate-deadlock` | 1 | 65.93 | 63.03–82.75 | 67.47 |
| `zfs/large-folios` | 1 | 44.36 | 41.79–52.68 | 46.21 |
| `zfs/mmap-write-truncate` | 1 | 41.74 | 43.25–47.74 | 47.39 |
| `zfs/ugidmap` | 1 | 79.95 | 80.04–89.15 | 81.91 |

## Identity and interpretation limits

- `kernel/vpsadminos` took **1940.72 seconds** in November but **499.91 /678.80 /763.04** in December. Prior source investigation showed removal of overlapping umbrella scripts between those dates. Its current complete-parent shape should use the recent **rank 10**, not the stale November rank 50. Individual wrappers such as `kernel/loadavg` remain separate parents; do not combine their ranks with the umbrella.
- Four IDs appear only in the December sample: `kernel/cpu-view/short-affinity`, `kernel/cpu-view/short-affinity@6.12.120`, `osctl/ct-chown-filecaps-zfs-6.18.49`, and `zfs/send-recv`. Those timings justify the listed bands only for the measured fixture/version; verify the current owning registration before using them on future kernel releases. Do not use a prefix-wide score that invents calibration for future version-specific instances.
- `osctl/nfs-cancellation` has **full 25 cycles per each of four protocols** in these receipts. If a later quick profile changes repetition depth, its cost is unmeasured; leave the new workload at the middle default or use a clearly documented provisional long rank until a representative success calibrates it. A proportional speedup is not measured. `dist-config/nixos-persistence-upgrade` is the complete multi-script parent, not the cost of each persistence variant.
- Cases such as `system/install`, `docker/ubuntu`, `dist-config/netif-routed` and `osctld/resilience` cross 15/30-minute boundaries in these small samples. The coarse median group is sufficient initially; changing the group does not alter test assertions or timeouts. Other passing work can still finish last because resource fit/order changes.
- These are full-success receipts. Older August/September successful job logs returned HTTP410 in the original investigation, and failed October logs are deliberately excluded from calibration. Logs are the available sample, not a complete historical performance distribution. No throughput or workflow speedup has been tested here.

## Maintenance instructions for the future source patch

Put a concise contract beside the cost metadata definition and in each repository's existing test-authoring guidance/AGENTS entry point; do not require this workspace evidence note to understand ordinary authoring. Explain common ranks, default 10, parent ownership, descending exact groups/random ties, and how to revise a cost. Reuse existing test definitions/registrations and normal CI completion logs; no generated runtime database, collector or new benchmark framework is needed.

When adding a test, start at 10 unless comparable measured **same-parent** evidence supports a different band. After a meaningful workload change (script set, protocols/cycles, guest topology, fixture setup, input distribution) or several representative successful full runs showing a sustained different band, compare the parent completion time across comparable fixed runners and revise to a common band. Record the short rationale near an unusual annotation or in the normal change description. Avoid retuning from one cold build, queue delay, failure timeout, filtered subset or slow host sample. Explicitly annotate known short tests with 1 or 5; do not treat default 10 as a synonym for short.

For parent/script metadata interfaces, keep the parent value authoritative and aggregate at most once per parent under the architect's chosen schema. If partial-script invocation is supported later, its scheduling estimate must not claim complete-parent timing equivalence; leave its uncertain value at the documented default until the interface defines it. This package introduces no partial selection feature.

Before merging future annotations, normal quick checks should prove: explicit lower/default/higher ordering; uniform random ties within exact groups; no numeric weighting; each selected parent admitted once; default/invalid cost handling follows the design; unchanged resource scan/backfill/oversized-alone behavior; and compatibility for old definitions without a cost. Use ordinary existing focused runner tests. A full integration run is then evidence for correctness and observed completion, not a demand to tune every row or promise a minimum speedup.

Raw parsed timing data is disposable/untracked at `/tmp/2026-12-07-test-suite-performance-timings/parent-costs.json`; original downloaded logs remain there. Detailed run/step provenance is in [run-timings.md](run-timings.md), source-composition history in [source-history.md](source-history.md), and NFS coverage tradeoffs in [nfs-plan.md](nfs-plan.md).

Session portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-07-test-suite-performance/
