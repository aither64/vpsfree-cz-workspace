# P1: current upstream nixpkgs port surface

Accepted read-only investigation, retained on 2026-12-01 from the report sent to
the lead as message `beaa22a4-6be2-42de-84b0-5ef15625bb52`. This record adds no new
investigation. Source comparisons identify adaptation candidates and risks;
they do not establish successful evaluation, builds or runtime behavior.

P1 ran no tests or builds and changed no application source, branches or refs.
P3 owns guest release routing and fixtures; P4 owns host upgrade/recovery check
selection. Architect0 owns design and compatibility decisions. Implementation
requires a sufficient released brief and assignment.

## Exact observed inputs

Fresh `git ls-remote` observations during P1:

| Repository / ref | Revision |
| --- | --- |
| vpsadminos `HEAD` → `refs/heads/staging` | `dbd38e95490e319f0042302c1baac101c5b490b8` |
| vpsadminos historical `refs/heads/master` | `4658d40f8ca459194b578aa30b0f9bb344cd7ee2` |
| nixpkgs `refs/heads/release-26.11` | `3fdd4fc17f987c7eff63ee7f0bc376e8eb90e495` |
| nixpkgs `refs/heads/nixos-26.11` | `8ffbc60b79e394393670d18a3c9a6b3d72aac6eb` |
| nixpkgs default `refs/heads/master` | `debd9143ccb1aac4dba89a933131e35190c542fe` |

The host branch choice belongs to the design owner. `release-26.11` and
`nixos-26.11` were distinct heads.

At the inspected vpsAdminOS staging revision:

| Semantic root input | Lock identity |
| --- | --- |
| `nixpkgs`, URL `github:NixOS/nixpkgs/nixos-26.05` | Node `nixpkgs_2`, revision `9aa1957a97793db1ac0df0b9f6a9d1da286a24f9`, hash `sha256-n1a5xx+EsopmJXtW7iCKm/ZdWxndx4FJT8ZFpGbvkXo=` |
| `nixpkgsUnstable` | Revision `e713fda5ec9fad59317d86214b1ee646a11896ea`, hash `sha256-OKvZpNQnLc24N/vuklyiHDYmFT4ZQRb5b3Rovh1/Hkg=` |
| `ruby-lxc`, nonflake | Revision `004bf35eb90d41ba60b347b5b1e73d868a4f95d9` |
| `netlinkrb`, nonflake | Revision `d9de53d843d2586ffa5b7b404887fa801c697ddf` |

The lock node literally named `nixpkgs` is impermanence's separate dependency,
revision `e4bae1bd10c9c57b2cf517953ab70060a828ee6f`. Do not mistake its node name
for the semantic host input. Preserve nonprimary inputs and guest roles when
changing the host pin.

## Concrete host adaptation boundaries

The comparison used the exact current 26.05 host pin and the observed
`release-26.11` revision above. Every explicit upstream module path in
`os/modules/nixos-modules.nix` still exists.

| Boundary | Observed change and required consideration |
| --- | --- |
| Nix daemon option | Local `os/modules/services/misc/nix-daemon.nix` declares `nix.daemon.enable` with `mkEnableOption`'s false default. Imported upstream `services/system/nix-daemon.nix` now also declares it, defaulting to `config.nix.enable`. Reconcile competing defaults while preserving existing vpsAdminOS enable behavior. Upstream moved Nix enable/package/build-user configuration into the already imported `config/nix.nix`; no wholesale module replacement is indicated. |
| PAM compatibility | Upstream `security/pam.nix` now defaults each service's `fprintAuth` from `services.fprintd.enablePam`. Local `os/modules/nixos-compat.nix` supplies only `services.fprintd.enable = false`. Supply the disabled compatibility leaf. |
| Nix channel advisory and generic checks | Upstream `config/nix-channel.nix` moved its channel-disabled advisory from `system.activationScripts.no-nix-channel` into `system.preSwitchChecks.no-nix-channel`. Its script explicitly ends in `true` and must never block a switch. This corrects P1's original refusal wording after exact-script inspection by architect0. vpsAdminOS must preserve the warning and execute generic pre-switch checks, whose failures must stop later mutations. Import upstream `system/activation/pre-switch-check.nix` and invoke its generated script once with candidate/action arguments. |
| Device-tree package interface | Upstream `hardware/device-tree.nix` now defaults `hardware.deviceTree.enable` to `config.boot.kernelPackages.kernel.buildDTBs`. The custom `os/packages/linux/{generic,manual-config}.nix` do not expose that attribute. Satisfy the package interface or deliberately default device tree off for supported x86 hosts; no kernel catalog/feature change is required to resolve the accessor. |
| Scripted initrd SSH | Upstream `system/boot/initrd-ssh.nix` removed scripted `extraUtilsCommands`, `postCommands` and `postMountCommands`; it now configures systemd. vpsAdminOS still hard-disables initrd systemd and owns scripted stage1/network. Preserve public `boot.initrd.network.ssh.*` behavior through a local scripted compatibility module/import replacement. |
| Scripted initrd console | Upstream `config/console.nix` removed scripted early keymap/font setup. Preserve enabled `console.earlySetup` behavior if supported. Upstream `users-groups.nix` also now emits initrd systemd contents under `boot.initrd.enable`; inspect whether existing compatibility stubs suffice. |
| nftables runtime directory | Upstream `services/networking/nftables.nix` moved deletion state from `/var/lib/nftables/deletions.nft` with `StateDirectory` to `/run/nftables/deletions.nft` with `RuntimeDirectory = nftables` and `RuntimeDirectoryPreserve = true`. Local `os/modules/services/networking/nftables.nix` extracts ExecStart/Reload/Stop for runit without implementing systemd directory creation. Prepare the new directory in the runit adapter and preserve reload/stop behavior. |

## Behavior and package risks

- **Firewall policy decision:** upstream `networking.firewall.checkReversePath`
  default changed from `true` to `"loose"`. Its release notes require explicit
  `"strict"` to retain strict policy. Choose the compatible host default or record
  the intentional security/forwarding change; inspect the local iptables adapter
  and default configuration.
- **Wrapper and UID mapping behavior:** upstream wrappers now validate ELF
  sources and capability strings at build time. `newuidmap`/`newgidmap` changed
  from setuid to `cap_setuid+ep`/`cap_setgid+ep`. Local activation reuses upstream
  wrapper setup. Explicitly supported mappings to host UID 0 additionally need
  `cap_setfcap`; do not broaden privilege speculatively.
- **SSH startup:** upstream adds a default `mldsa44-ed25519` host key and renames
  `moduliFile` into `settings.ModuliFile`, with an upstream rename module. Local
  key generation already loops over `cfg.hostKeys`; no algorithm-specific edit
  was identified. Check ordinary startup and key generation.
- **Toolchain:** default GCC changes from 15 to 16, Python from 3.13 to 3.14,
  and pahole from 1.31 to 1.32. Ruby remains explicitly `ruby_3_4`, changing
  3.4.12 to 3.4.13; no Ruby 4 migration is required.
- **Overlays:** runit's package expression is byte-identical across the two
  nixpkgs refs. libcap 2.77 → 2.78 retains the static-library removal string
  removed by the local LXC override. `util-linux.systemdSupport` and
  `dhcpcd.withUdev` override arguments remain present. BIRD 2.19.3 → 2.20.1 adds
  strict dependencies/structured attributes; libfastjson changes from 1.2304.0
  to 1.2609.0. Exercise the local BIRD patch and libfastjson text replacement by
  package builds before declaring them compatible or obsolete.
- No newly throwing nixpkgs aliases matched explicit
  `pkgs`/`super`/`self`/`buildPackages` accesses in inspected host Nix sources.

## Current catalog and unresolved prior failures

No kernel/ZFS feature work or selector change is recommended for this port.

| Current staging role | Source identity |
| --- | --- |
| Stable kernel 6.12.120 | Linux `51d3bf4c5324ac7d915770e82bba230dcd67959d` |
| Unstable kernel 6.18.49 | Linux `a770f5086fc500ca258852aea1cb3e209a342d2b` |
| Stable paired ZFS | `481845fca6ae3f61ca2262c1a5693a58ae364650`, with existing `zfs235-free-account.patch` |

The prior livepatch failure is **not proven superseded** by the newer stable
kernel. P0's actual producer log shows GCC 16.2 and a
`scripts/gcc-plugins/stackleak_plugin.so` failure because `CONST_CAST` was
undeclared. Existing Linux blob reads for retained 6.12.113 and current
6.12.120 showed the same `gcc-common.h` line 341 definition,
`CONST_CAST_GIMPLE(X) CONST_CAST(gimple, (X))`, and line 460 use. An isolated
plugin pass does not validate the actual livepatch producer. Route the exact
retained-kernel/compiler compatibility decision through architect0. The
6.18.49 comparison was stopped without a conclusion; no build was run.

The prior host CI failure is also **not shown obsolete**. Current
`release-26.11` still uses Python 3.14/filelock 4.2.4. Its disabled test paths
are `test_virtualenv.py`, `test_filelock.py` and `test_read_write.py`; they do
not cover P0's failures in `test_async_filelock_transition_admission.py` and
`test_process_identity.py`. Inspect the candidate derivation/cache and obtain
fresh evidence before choosing a workaround; do not suppress checks broadly.

Existing local evidence supplied by P0:

- [Host CI 45278465467](P0-ci-45278465467.log): filelock derivation
  `/nix/store/rvgjsm5yax4w4ndwxhk3438lm6j6b4i8-python3.14-filelock-4.2.4.drv`;
  12 failed, 2270 passed, 74 skipped. Runtime tests were skipped. Guest eval,
  persistence and both disk-reuse steps passed on that prior head only.
- [Livepatch CI 45278465579](P0-ci-45278465579.log): actual producer
  `/nix/store/h18xma2g3idxm9d8rkwlyan2s7aqp0zy-lp_612113_1_85513dcd7db3-1.drv`.

## Recommended bounded packages and existing checks

Recommendations only; P1 executed none of these checks.

1. **Core pin/evaluation:** primary input/lock, daemon/PAM compatibility,
   channel advisory/generic pre-switch checks and device-tree interface. Preserve the full
   nonprimary graph and coordinate guest role names with P3. Start with
   changed-file Nix syntax/hooks and bounded evaluation of
   `packages.x86_64-linux.toplevel.drvPath` and
   `checks.x86_64-linux.os-eval.drvPath`. Include explicit daemon true/false
   and channel-disabled configurations, beyond the default QEMU profile.
2. **Scripted initrd and runtime adapters:** SSH/console compatibility,
   nftables directory lifecycle and the explicit firewall default decision.
   Select existing boot/installer and nftables-enabled smoke checks with P4;
   avoid a new test subsystem.
3. **Package/toolchain compatibility:** affected BIRD/libfastjson/LXC/Ruby
   packages, the actual retained livepatch producer, and current stable
   toplevel through existing CI cache builders. Stop unexpected local kernel
   builds under workspace policy.

Existing entry points:

- `nix/flake/checks/default.nix`: `os-eval`, `qemu-disk-lifecycle`,
  `nixos-disk-image-reuse`, `vpsadminos-disk-image-reuse`,
  `nixos-container-persistence`, `zfs-package-parity`.
- `.github/workflows/ci.yml`: squashfs evaluation, guest evaluation/persistence,
  disk reuse and ZFS parity, then `make OUTPUT=ci-toplevel toplevel` and native
  CI tests.
- `.github/workflows/rspec.yml`:
  `nix develop .#vpsadminos -c bash .github/workflows/scripts/run-rspec-all.sh`.
- Existing VM cases include `defaults`, `driver/vpsadminos`,
  `system/boot/{runit,stage-2}`, `system/{install,install-zfs,switch-to-configuration}`,
  `firewall/conntrack`, `osctld/{restart,resilience}` and retained upgrade cases.
  P4 owns exact upgrade/recovery selection.
- Native selection: `./test-runner.sh test -t ci -- <glob>`.
  After local runner changes, use the repository's
  `nix develop .#test-runner --command bundle exec ./test-runner/bin/test-runner`.

Mandatory final review precedes long integration checks. No review, deployment
or integration was performed in P1.

## Cross-package caveats and handoff

P4 identified, and source inspection confirmed, that `nix/flake/outputs.nix`
drops an explicit `configuration = null`, allowing `os/default.nix` to read
`VPSADMINOS_CONFIG` again during impure evaluation. Use
`env -u VPSADMINOS_CONFIG` for bounded checks until architect0 decides the
helper's semantics. This is not a new upstream 26.11 API change.

P3 requested names/identities for separate guest input roles. P1 made no design
choice; architect0 owns that contract. Preserve semantic input roles rather
than relying on generated lock node names.

No project documentation was edited because P1 is investigation evidence only.
This file is the retained source for design/state and review packet assembly.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/)
