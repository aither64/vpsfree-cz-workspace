# P4: Host upgrade and recovery acceptance evidence

Status: lead accepted the source-derived coverage assessment, protected baseline
and explicit runtime/rollout gaps. This retains the delivered investigation;
it does not authorize implementation, production pins, deployment or a broader
backup/netboot/recovery framework. Architect0 selects the minimum acceptance
claims in the design brief. Existing interfaces and state paths remain protected;
deployment claims need their actual proof later.

## Inspection boundary

- Identity verified with `dev-session current` for this session; both environment
  markers were absent and the trusted thread binding matched.
- Own vpsAdminOS source: `dbd38e95490e319f0042302c1baac101c5b490b8`.
  The source worktree was clean when reported.
- Read-only source inspection only: no builds, Nix evaluations, tests, application
  edits, commits, merge, deployment or lifecycle actions.
- Original report sent to lead as message
  `383e452c-4bd0-40be-9c93-2eb207310e47` and architect0 as message
  `6d85bde7-1c49-414b-bba0-dca510cdfc9f`.

## Existing coverage and limits

| Existing check | Establishes when run successfully against the candidate | Does not establish |
| --- | --- | --- |
| `upgrade/impermanence-from-2abbe3cc1c10@v1` and `@v2` | Real old-writer to candidate userspace transition in both cgroup modes; saved-selection repair; live run/root/namespace/ZFS identity and payload continuity; daemon reload stability; immediate new-writer persistence; ordinary cleanup | Candidate kernel/initrd boot, host reboot, actual rollback to old software, backup restoration or generic persistent-container upgrade |
| `system/boot/stage-2` | Fresh candidate direct boot; utmp boot record and uptime handling, wtmp/last, absence of modprobe console errors | Old-to-new host transition |
| `system/boot/runit` | Candidate run/check/control/finish scripts receive PATH and environment | Old-to-new service transition |
| `system/switch-to-configuration` | Candidate-to-candidate restart triggers, firewall/module reload ordering and module load/unload policy | Cross-release upgrade or reboot |
| `system/install` and `system/install-zfs` | Firmware ISO installation on ext4/ZFS root, generated config/tools, GRUB, pool initialization, persistent autostart container data, rebuild switch and selected-generation reboot | Existing 26.05 installation upgrade, old-generation recovery, restored backup, UEFI, HTTP/netboot or kexec transition |
| `zfs/boot-modes` | Stable default boot with builtin/external ZFS packaging; configured module resolution; snapshot/clone/rollback/send-receive payload integrity and cleanup | Loaded-module byte identity or old-host upgrade/recovery |

The immutable production baseline
`2abbe3cc1c102a4b39022d3f73ef4a432ad4d616` selects `nixos-26.05`, nixpkgs
`26f4107e47e3ad0ffd0db220469ba83b6f6d96e8`. Its upgrade test uses the production
framework and locked inputs, retains stable/default kernel `6.12.113`, host boot
ID and `/run/booted-system`, and changes `/run/current-system` to the candidate.
It therefore covers a real 26.05-to-26.11 **userspace** transition once the
candidate selects 26.11. The baseline is not an inventory of live fleet kernels.

The installer cases are entirely candidate-to-candidate. Their final reboot
asserts changed host boot ID, the selected system path, root filesystem type,
container payload, autostart and pool health (`tests/suite/system/install.nix`,
examples at lines 408–456). `zfs-package-parity` is metadata-only;
`qemu-disk-lifecycle` and `vpsadminos-disk-image-reuse` protect fixture behavior.
Building `checks.os-eval` builds a toplevel; it is not runtime upgrade proof.

## Protected compatibility invariants

- Preserve the full immutable impermanence baseline and both registrations.
  `docs/os/testing.md`'s lifecycle policy forbids silent repinning. Retirement
  evidence is not established; age, failures, missing caches and fixed-userspace
  deployment do not end support for equivalent old state, rollback or restoration.
- Preserve natural old-writer stale-state coverage, unique GC ownership,
  authenticated live root/run/payload continuity, stable reloads, immediate
  new-writer persistence and ordinary cleanup. Do not synthesize metadata or retry
  away missing coverage. Keep focused writer/import/refusal/race/GC units; they
  do not replace the real transition.
- Preserve existing `system.stateVersion = "26.05"` compatibility choices.
  A nixpkgs update alone is not a reason to change persisted-state defaults.
- Preserve pool GUID/import and dataset/property semantics. Keep `doCreate`
  false for existing-pool qualification; recreation after import failure can
  destroy data. Do not enable new pool features during rollback qualification.

## Bounded candidate check plan

These commands are proposed and **were not run by P4**. Run from the own
vpsAdminOS worktree against the final candidate and bind evidence to its exact
source/input graph.

```sh
env -u VPSADMINOS_CONFIG nix eval --raw .#packages.x86_64-linux.toplevel.drvPath
env -u VPSADMINOS_CONFIG nix eval --raw .#packages.x86_64-linux.iso.drvPath
env -u VPSADMINOS_CONFIG nix eval --json .#checks.x86_64-linux.zfs-package-parity.evaluation --option allow-import-from-derivation false
nix develop .#test-runner --command bundle exec rspec -I test-runner/spec os/modules/system/activation/switch_to_configuration_spec.rb
```

After completed commits, quick checks and independent final review, the scoped
native batch is:

```sh
env -u VPSADMINOS_CONFIG ./test-runner.sh test --fresh --prebuild --jobs 1 \
  'upgrade/impermanence-from-2abbe3cc1c10@*' 'system/boot/*' \
  system/switch-to-configuration system/install system/install-zfs zfs/boot-modes
```

This selects eight test instances. The ZFS mode test has two guests; each
installer fixture declares two 4096 MiB guests. Use the existing monitoring
workflow for uncertain duration. Installer builds/rebuilds inside guests are
outside the runner prebuild guarantee. Retain derivation/input receipts and logs;
stop unexpected local kernel compilation and diagnose substitution first. This
bounded question does not require full CI, ZTS, livepatch or new packaging/CI work.

## Consumer interfaces and remaining claims

Read-only consumer references were vpsfree-cz-configuration
`86e19685313270d88e4db30038c056ce4b807abd` and
vpsadminos-org-configuration `c1d70e170ec10a5e53f46163f1dec2cbeaaecd5d`.
Confctl passes the machine channel's external `pkgs` to
`lib.vpsadminosSystem`: changing the OS default nixpkgs input does not establish
consumer 26.11 evaluation. vpsFree staging/production separately own their OS and
nixpkgs roles. The inspected vpsadminos.org configuration has NixOS machine spins.

Preserve helper arguments `system`, `pkgs`, `modules`, `specialArgs`,
`configuration`, `platform` and exports `.eval`, `.config`, `.options`, `.pkgs`,
`.toplevel`, legacy `.test1`. Consumers also use the kernel package selector,
`boot.kernelVersion/kernelPackages`, initrd networking and hooks, ZFS pools and
module parameters, osctl pools/settings, both cgroup modes, custom networking,
OpenSSH/BIRD/udev/rsyslog, runit halt hooks and `system.distBuilderCommands`.
Preserve `system.build.dist`'s `root.squashfs`, `bzImage`, `initrd`, `kernel-params`
and the consumer's `machine.json` extension. Runtime and PXE-selected boot kernels
may differ.

Future configuration-owned checks, after approved task scope and normal feature
channel preparation bind both exact candidate OS and 26.11 nixpkgs, can use
`confctl build 'cz.vpsfree/nodes/stg/node1'` and
`confctl build 'cz.vpsfree/nodes/prg/node19'` for representative cgroup v2/v1
consumers. Capture effective inputs, selected kernel and actual netboot build
attribute. These commands were not run and do not authorize pins or deployment.

No inspected existing check proves an installed 26.05-to-26.11 boot followed by
old-generation recovery on the same persistent pool/root. A claim covering that
path would require a real old-to-candidate-to-old cycle with preexisting
autostart container data, exact system/kernel identities, boot IDs, pool GUID and
payload checks. Backup restoration requires a real restore; site HTTP-root,
initrd recovery SSH and kexec need their actual path exercised. These are explicit
proof gaps, not assigned implementation or approval to build a broader framework.

Source-level caveat reported to P1/architect: `nix/flake/outputs.nix:212` omits
`configuration` when null, while `os/default.nix:2` defaults a missing argument
from `VPSADMINOS_CONFIG`. The upgrade candidate's explicit null may therefore
inherit diagnostic settings during impure evaluation despite its comment.
The planned commands unset the variable. P4 did not reproduce or change this.
Guest fixture/input continuity remains P3's package.

Next owner: architect0 selects acceptance claims; lead releases further work.
P4 is accepted and capacity is available. The session remains open.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/)
