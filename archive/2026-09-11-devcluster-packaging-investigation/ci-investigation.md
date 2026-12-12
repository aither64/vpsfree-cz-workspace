# Broader vpsAdminOS CI investigation

September 12 update: the root-cause investigation is now in
[nfs-livepatch-handoff.md](nfs-livepatch-handoff.md). The identity and NFS tests
inherited default 6.12.109 although their original integration was validated on
6.12.95. The default has no livepatch and still forces soft NFS mounts. The
earlier cleanup crash is a separate real kernel fault; its precise lifetime
race is not established. Matching staging symptoms were sufficient to separate
these failures from the devcluster change, but not to close their investigation.
The user assigned their repair to another session. The historical evidence
below remains valid, with scope and causality clarified by the handoff.

Feature run: [34630335805](https://github.com/vpsfreecz/vpsadminos/actions/runs/34630335805),
commit e6c4c5cfa27ce3b139bba6475be80cfead4b8df4.
The suite job103366606722 completed after49m15s:76 of79 tests passed, with three
unexpectedly failing test scripts among269 scripts. Artifact
`os-test-logs-34630335805` was downloaded and inspected before making any rerun
or causality decision. No rerun was used as validation.

Comparison run: [34398676068](https://github.com/vpsfreecz/vpsadminos/actions/runs/34398676068),
staging commit c3f219a385e605ac00f2864c9c311902620271cd. Downloaded its full
`os-test-logs-34398676068` artifact as well.

| Test | Observed failure | Assessment |
| --- | --- | --- |
| kernel/livepatch-kernel-identity | `cat /etc/vpsadminos/livepatch-monitor.json` returns1 because the file is absent | Same command and missing-file failure in the previous staging artifact. |
| osctl/nfs-cancellation | Fixture expects mount option `hard`, but sees `soft` | Same mismatch in staging (NFSv3 there, NFSv4.2 here). Current cleanup additionally faults in `rpc_cancel_tasks+0x4f/0xb0`, NULL address0x28, via shutdown_store. The kernel fault is recorded separately; the prior artifact did not show that stack. |
| kernel/vpsadminos#memory-view-cgroups-v2 | Installing Python3 with apk fails: index refresh reports transient DNS error, then xz-libs5.8.3-r0 returns HTTP404 | External package/index setup failure before the remaining memory-view assertions. Do not attribute it to a memory-virtualization assertion. |

These failing fixtures instantiate the vpsAdminOS machine class. The feature
changes only `OsVm::NixosMachine` plus its unit-test support and documentation;
no kernel, container daemon, networking, test fixture or vpsAdminOS machine code
changed. The NixOS driver integration test passed with the default fresh-root
policy, as did the vpsAdminOS driver test. Both final packaged development
clusters passed live lifecycle/data-retention acceptance independently.

This is evidence that the suite failures are outside the devcluster repair. It
is not a claim that upstream OS CI is green or that the kernel teardown fault is
harmless. Keep the feature branches unmerged as requested and retain these
results for the separate OS test/kernel work.

Follow-up directions: reconcile the livepatch fixture with when the module
provides monitor configuration; reconcile the NFS fixture's hard-mount contract
and investigate the rpc_cancel_tasks teardown fault; make the memory-view test's
Python dependency independent of stale container indexes or failed index refresh.
Do not broaden this packaging initiative into kernel or NFS behavior changes.

OSVM RSpec and RuboCop workflows passed. The build/cache job and both AMD and
Intel livepatch jobs passed. All jobs have finished; the workflow is failed
solely because of the three suite cases above. Direct read-only SSH access to
the runner accounts was unavailable. GitHub exposed the completed suite artifact
while Intel testing was still running. No current-head workflow was cancelled.

## Final per-disk implementation (September 12)

Run [34648101590](https://github.com/vpsfreecz/vpsadminos/actions/runs/34648101590)
at exact head `1b65662190532308e1d2135b7fb52cdd127a1385` has finished. The OS
build/cache job and both AMD and Intel livepatch lifecycle jobs passed. The main
suite passed 78 of 80 tests, running 270 scripts in 2288.01 seconds. Downloaded
the failed job log and artifact `os-test-logs-34648101590` (10284335390), then
inspected both failures before deciding against a rerun.

- `kernel/livepatch-kernel-identity`: the same command cannot read the absent
  `/etc/vpsadminos/livepatch-monitor.json`, matching the staging comparison above.
- `osctl/nfs-cancellation`: the fixture again expects `hard`, while the actual
  NFSv4.0 mount reports `soft,timeo=10,retrans=2`. This matches the earlier
  contract mismatch. The current artifact contains no `rpc_cancel_tasks`,
  `NULL pointer` or `Call Trace:` match; the earlier teardown fault remains a
  separate unresolved observation.

Both VM drivers, the new disk-preservation fixture, all distribution start/stop
variants, module-autoload and the complete installer test passed. In particular,
the installer passed all six examples in one CI run (804.72 seconds), confirming
the local first-boot timeout was not reproduced there. The prior memory-view
package-fetch failure also did not recur.

Unlike the original root-only repair described above, the per-disk follow-up
does change shared OSVM/test-runner disk lifecycle code. The two failures still
match failures already present on staging before this initiative; their logged
causes concern generated monitor configuration and mount options. Neither
configuration nor kernel/NFS behavior was changed by this follow-up. This
supports treating them as existing failures, while reporting the workflow as
failed. No blind rerun or unrelated kernel/NFS fix was used to make it green.

Curated results and exact failure excerpts are in `disk-ci-result.json` and
`disk-ci-evidence.txt`. The superseded fixture run 34645415490 is cancelled;
the current-head run was allowed to finish.
