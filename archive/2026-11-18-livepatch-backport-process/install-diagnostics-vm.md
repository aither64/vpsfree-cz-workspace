# Installer diagnostics: focused VM verification

Passed, exit 0: the single local `system/install-zfs` run completed all nine
examples. This establishes non-reproduction only. It does not identify or fix
the original CI timeout, and that exact-head whole-CI failure remains failed.
Root's review passed with no findings before this run. No source edit, retry,
parallel selector, push, merge or remote CI run occurred.

## Identity and command

- Session: `2026-11-18-livepatch-backport-process`; current/roster verified.
- Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-18-livepatch-backport-process/vpsadminos-install-diagnostics`.
- Base: `a54f3d6722243d122bca65e2b69a0408392860ec`.
- Reviewed and tested head: `223ac7df3176108b82faf93fa047428bd9797944`.
- Tree: `15fc5b68edbc51cf7d62e5d238295762fc1b0d77`; clean before and after execution.
- One existing commit: `tests/system: retain installer output before teardown`.
  Only `tests/suite/system/install.nix`, +51/-6. No history or migration change.
- Execution authority: root's release after bridge terminal/teardown;
  `design.md:11476–11565`, section SHA256
  `0b914ff40f282697091aa0c62dafe2144b09dabdc4f41491e502bb20a1c9fbe0`.
- Fresh watcher: `/root/implementer1/installer_vm_watcher`, GPT-6 Luna/low,
  danger-full-access/approval never; installed package
  `/nix/store/fk7yl24hc06qs5rh82x81nmbdqh4i25c-dev-workspace-0.2.0`,
  catalog `4ae58b06cf34c345d952f2ce0288a78d739c5ee06584292062220a217e7f7922`.

Exact source command (only released resource flags added to preparation):

```sh
env -u VPSADMINOS_CONFIG -u VPSADMINOS_ENABLE_GENERIC_LIVEPATCH_QUALIFICATION -u VPSADMINOS_LIVEPATCH_CAPTURE -u VPSADMINOS_LIVEPATCH_GENERIC_RESULT -u VPSADMINOS_LIVEPATCH_JSON_END -u VPSADMINOS_LIVEPATCH_ORACLE_RESULT -u VPSADMINOS_LIVEPATCH_PLAN -u VPSADMINOS_LIVEPATCH_ROW_ID -u VPSADMINOS_LIVEPATCH_SET_ID -u VPSADMINOS_ONLY_GENERIC_LIVEPATCH_QUALIFICATION ./test-runner.sh test --test-config tests/test-configs/ci.nix --state-dir /tmp/lpiz.idwgrjq_/s --jobs 1 --prebuild --stop-on-failure --fresh -t ci --max-memory-mib 24576 --memory-reserve-mib 16384 --max-shm-mib 16384 --shm-reserve-mib 8192 --max-cpus 8 --memory-overcommit 1 --shm-overcommit 1 --cpu-overcommit 1 -- system/install-zfs
```

`VPSADMINOS_CONFIG` and all livepatch/config override keys were unset; no inherited
`VPSADMINOS_`, `TEST_RUNNER_` or `OSVM_` keys were present at admission.
The full argv, cwd, status and duration are retained in
`.install-diagnostics-vm/test.result.json`. `listing.stdout` contains only
`system/install-zfs`; listing exit 0 in 11.78s. Normal-CI metadata exit 0 in
4.88s. Both commands used the same explicit environment unsets.

## Admission and actual configuration

The sole valid pre-launch capacity sample passed: 54.3 GiB effective available
memory, 34.5 GiB free shm, 153.2 GiB free disk and 41.4 million free inodes on
the shared state/store/temp filesystem, 64 effective CPUs, five-minute load
6.03, PSI avg60 CPU some 0%, memory full 0%, IO full 0.02%, and at least
384586 process slots. No finite ancestor memory/CPU quota reduced those values.
The initial read-only collector failed on the intentionally absent future state
path before producing a valid sample; using its existing parent corrected that
programming error. It caused no failed-floor wait, threshold override or source
attempt. Its error receipt and the valid admission are retained separately.

Fresh state `/tmp/lpiz.idwgrjq_/s` was absent before launch and isolated from
foreign state. Expected longest socket path was 63 bytes, below 108. Native
user networking and native port locks were preserved. Existing foreign VM and
virtiofsd processes were admitted and untouched.

Native prepared config and runtime config agree: installer/installed each
4096 MiB and 4 CPUs, firmware boot, ordinary user networks and 12 GiB + 4 GiB
disks shared only within this test. Resource sum: two machines, 8192 MiB memory,
8192 MiB shm, 8 CPUs. Native resource logs confirm an 8192 MiB memory/shm pool,
8 CPUs and prebuild max-jobs 1. No actual core kernel derivation build was
observed; modules/module-shrunk and ordinary GRUB/system derivations appeared.

- Native config: `/nix/store/90xy71ark4ygrhi1w0vrpfqk022nizy7-os-test-system-install-zfs.json`.
- Prebuild manifest: `/nix/store/6wygsqx76v3js8njnprpf9gpd1nd6wxg-os-test-prebuild.json`.
- Exact source lock and both immutable JSON files are retained with the evidence.

## Result and preserved output

Source interval: 2026-11-29T11:49:21.375411+00:00 to 2026-11-29T12:38:16.886142+00:00.
Wrapper duration: 2935.5107s. RSpec script duration: 2304.68s; TestRunner total
runtime including teardown: 2317.39s. Source exit 0, `1 tests successful`.

| Example | Result: passed | Seconds |
| --- | --- | ---: |
| 1 | boots the ISO installer with vpsAdminOS tools | 377.14 |
| 2 | prepares target disks and generates config | 5.11 |
| 3 | installs vpsAdminOS to disk | 1288.49 |
| 4 | boots the installed system from disk | 143.09 |
| 5 | initializes osctl pool storage | 40.25 |
| 6 | executes original ZFS rootpool bodies on the mounted installed root | 2.97 |
| 7 | creates an autostart container with persistent data | 15.41 |
| 8 | rebuilds the installed system | 243.62 |
| 9 | boots the selected generation and imports/autostarts persistent state again | 188.59 |

The installation retains its 2400s budget; rebuild retains 1800s. The ensured
host-side `installer-install.log` survived native shared-directory teardown,
137280 bytes, ending `Installation finished. No error reported.` and
`installation finished!`. No failure occurred, so the bounded failure-tail and
refusal paths retain their earlier induced-fixture evidence rather than a new
VM-failure claim. The pass covers actual installation, boot, original ZFS bodies,
pool initialization, persistent data, rebuild and selected-generation reboot.

## Teardown and evidence

Owned QEMU PIDs 1282690, 1479036 and 1514346 exited zero and are absent. Installer
shutdown completed before installed guest launch; installed's final stop at
13:38:04 +0100 completed at 13:38:16, with no kill signal. All owned source
sessions completed: listing 88748, metadata 3793, test 24300. The watcher finished
its report with no outstanding cell/session or operation effects.

No process command line, cwd or open FD references the unique state root; no
owned virtiofsd process, actual socket or held lock remains. Two stale native
`.sock.pid` files remain with absent PIDs; the empty `.lock` file is unlocked.
The original two foreign QEMU PID/starttick pairs still match; 16 foreign
virtiofsd processes remain. No foreign action or manual cancellation occurred.

Raw native state is retained at `/tmp/lpiz.idwgrjq_/s`; compact copies of relevant
commands, output, config, logs, admission and closure receipts are in
`.install-diagnostics-vm/` beside this report. The destination was verified
Git-ignored and untracked before raw evidence writes. `artifact-hashes.json`
contains complete retained-file hashes and original paths; private process
baseline details stay in ignored JSON.

| Retained file | SHA256 |
| --- | --- |
| test.command.json | 506cbdd57a21c5c4c549facb1490d472edd8b3807fc80209bea413d6527f7eec |
| test.stdout | 3e89cce6f5aa989bc772b210a61995361c7c9d5ad68a01ce57a6cb0924d807b4 |
| test.stderr | ed9da4b4a57da689ce82e790066565b0422a095229b7183541fae0962fc72176 |
| test-runner.log | 1c4da9f45381651461239eee037aa7fdb27e88e773c47df144b6d8822af645b8 |
| config.json | e3bacb38bbe4505e5d307566a47faadc88023e28a997b1765f028b6f9bb40248 |
| installer-install.log | 74eb18e80298e955059dc27d10825c4cde6065e38d2cf366feae26eba907a3a8 |
| prebuild-build.log | 9c0ad38a6dc8cb1e3b5fc99c64ada995fb182fbc394e6350cba3fb6213669072 |

Implementation and independent review remain valid at the unchanged exact head.
This focused run is complete and ready for lead publication preparation; it
supplies no integration approval. No project documentation update was needed
for this execution-only evidence. Root owns acceptance and session tracking.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-18-livepatch-backport-process/
