# A main CI: cancelled native attempt first incident

Read-only diagnosis of [48910806642/1](https://github.com/vpsfreecz/vpsadminos/actions/runs/48910806642/attempts/1), workflow `.github/workflows/ci.yml` (162100852), product `ddc4aad92e9817a64b4f83096e58e26554c34ec7`. Main CI remains **CANCELLED / incomplete**. Its native children show actual test failures and runner-side storage-quota/result-pipe faults; a green native-suite result cannot be claimed. Final published `454e37c4` changes only the two lint configuration files and retains this runtime gap.

## Authenticated provider outcome

Build/cache job **150425379542 succeeded**, 01:08:47–01:27:43 UTC, including guest/module checks, ZFS package parity, toplevel and cache/profile publication. Native test job **150432678836** ran 01:30:54–07:35:54 UTC on runner10650, `gh-runner1.int.vpsadminos.org`. Its authenticated annotation says **“The job has exceeded the maximum execution time of 6h0m0s”**. Run-tests has no recorded terminal step result; upload/evaluate/cleanup stayed pending. Existing workflow bounds are job360m/step350m, without concurrency cancellation. No evidence establishes manual cancellation or runner loss.

GitHub had zero result artifacts. Test-job log retrieval returned404; the exact-attempt archive contains only completed build-job members. Those unrelated log contents were not read. No other main run was found at ddc; no main run was found at454e. Other successful current checks and historical21f suite evidence do not supply a current complete native result.

## Recovered attempt evidence and failures

Strict-host SSH recovered only this attempt through identity-verified `/proc/2955618/root/ci/os-test-runner-109335108-48910806642-1`. QEMU anchor2955618 had starttime468632771 and mount namespace `mnt:[4026586025]`; its argv binds the exact attempt and ddc guest. PID identity held across reads. Parent `test.log` (160524 bytes) and all17 owning `test-runner.log` files are retained locally. No result file was found in the bounded exact-state depth3 result metadata query.

The parent log records the complete **107-test/299-script** selection and runtime start02:09:49 UTC. Its final progress is02:19:49 UTC: **5 tests succeeded,12 running,90 remaining**,17 started. Confirmed successes: ebpf-livepatch, rtnl-watchdog, driver/parallel-test-scripts, driver/nixos and kernel/vpsadminos. There is no final aggregate success. Children continued after parent progress stopped.

- Earliest timestamped failed assertion found: **osctld/resilience example9/9**,02:20:54 UTC, “bounded pooled cleanup with live I/O isolates paired identities and reclaims processes and quota failures”,180.04s. `osctl --pool dozer ct stop pooled-01-d6f0` exits1: **“Container stop cleanup has not finished”**. Exact log line20, command/output below it.
- **system/install example3/8** fails at02:35:30 UTC after1360s; `vpsadminos-install --root /mnt --flake /mnt/etc/vpsadminos#vpsadminos-installed --no-root-password` exits1 with guest Nix **Input/output error**. Five dependent examples then fail immediately.
- **system/install-zfs example3/9** times out at02:52:42 UTC after2393.01s; six dependent examples fail. Gentoo start-stop command/pool activation timeouts also remain recorded.
- Multiple owning logs contain host **Errno::EDQUOT** writing `/ci/<exact-attempt>/.../machine-console.log` or `installer-console.log`; this is distinct from intentional guest quota tests. Docker worker result writes show **Errno::EPIPE** at executor.rb:665. Partial script completion cannot be upgraded to parent-confirmed test success.

This proves a runner-side storage-quota fault and lost result pipes as well as real failed assertions. It does **not** establish the quota property/cap, receiver-loss cause, or an independent product regression. Later EDQUOT log placement does not prove it preceded the earliest assertion. Main-CI failure must not be reduced to mere saturation or timeout.

## Retained resources and cleanup boundary

At **07:47:55 UTC**, the attempt namespace still contained **5 QEMU +10 virtiofsd** processes. QEMU PIDs:2955618,2955664,2956271,2956382,2956393. virtiofsd PIDs:2955489,2955499,2955579,2955591,2956267,2956269,2956367,2956372,2956374,2956377. Scope covers NFS cancellation, loadavg, netif-routed and both transient-failure cases. Several parents are PID1. These are historical snapshot identities, requiring fresh identity verification before any later action. Remote quiescence and cleanup are **unproved**; no remote signal or cleanup was attempted.

`/ci` is a private mount of `/private/var/cache/github-runner-test-state` on ZFS `tank/ct/27535`. Snapshot filesystem totals:311814651904 bytes, used171724111872, available140090540032 (56%). These are recovery-time df/statfs values, **not failure-time quota headroom**; user/group/project/dataset quota limits were not read. Free global space cannot disprove EDQUOT.

Preparation’s three slices completed realization/manifest validation before runtime. Existing log reports assigned102400MiB/reserve8192MiB, usable about93GB, preparation max-jobs11 versus inherited48. Final scheduler reservation was memory88/91.3GiB, shm88/367.1GiB, CPUs60/72,12 running. These figures do not independently establish a memory failure.

## Inventory, receipts and next owner

Raw evidence is in ignored `.gems/a-refresh-20261210/main-ddc-48910806642-1/` under the final OS checkout. All18 saved API/SSH channel status hashes and all17 per-test log hashes were verified locally; no external read was repeated during finalization.

| Receipt | Bytes | SHA256 |
| --- | ---: | --- |
| first-incident.json | 32469 | 92ef93d8d69b289b40d19756a98ac41e66b3eb17fb96ad86b373c20c87f758fd |
| selected-inventory.json | 27354 | 139b7944b7f8adee8dc898b9d55a2669b075a4bb0214eaed7b0562cc9ead3014 |
| runner-test.log | 160524 | 88e882134195d73b90c3838d15c5bffaa4a4433e831326baa9c57e2818eeadc0 |
| evidence-hashes.json | see file | 6a83e200e1c9b91f7c93ec9fd3b917b7c7cb89ff78ab4f379bdc0e27111cb54c |

The inventory preserves all299 selected script identifiers and107 parent names, plus resource reservations for17 started tests. **Full107 resource/scheduling costs were not captured.** Remote preparation `prebuild-20261212-2465243-nelq8/selection.json` is listed33258 bytes but its contents/hash were not read; do not treat it as admitted evidence. No additional read was made solely for architect clarification. The held immutable selection permits checking disjoint pattern coverage; resource-safe partitioning needs the missing cost evidence or owning-source analysis.

Lead/architect owns bounded quota/recovery and native-gate disposition first, preserving surviving state and reidentifying processes. The normal workflow supports `test_suite=ci`, `test_tag=ci`, `prebuild=true` and a quoted `test_pattern`; empty pattern selects the whole suite. A small focused pattern cannot fill90 unstarted tests. No rerun or selector has been executed or released. Product refs/source/roots remain untouched; final454e held published state is reused, not freshly queried. The local-only parser interruption is separately preserved in parser-failure.json; its remote read had already succeeded and was not repeated.

This is session incident evidence; no product documentation change is appropriate. Main CI readiness remains blocked on a sufficient authenticated native terminal result and disposition of the observed failures. No merge/default/deployment or runtime qualification beyond recorded evidence is claimed.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/)
