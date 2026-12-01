# H — host pin and compatibility

- Base: `e9d55bada43c888ae91139d549d156a0831817de`
- H commit / tested head: `3f3745af82c678ab6fb608df369fda1e1afee3f1` (`os: port host evaluation to the 26.11 nixpkgs snapshot`)
- Worktree: `worktrees/2026-11-22-vpsadminos-nixpkgs-2611/vpsadminos`
- [Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-22-vpsadminos-nixpkgs-2611/)

## Changes and review boundaries

`flake.nix`, `flake.lock`: `nix flake update nixpkgs` changed only the primary node resolved through the root inputs (`nixpkgs_2`). Original and locked revision are `2786a2a72088ecf32aea5b3ec52099e6a7cff78f`; locked narHash is `sha256-f/VVvxf5RsQgWVhUtefoca5ktVg0DA2bnkMOcmSnozo=`. `lib.trivial.release` is `26.11`. JSON-comparing the rest of the lock to base confirmed all other nodes and mappings are identical. `nixpkgsUnstable` remains separate with its branch URL.

- `os/lib/nixos-container/template-flake.nix`, `tests/nixos-container-templates-eval.nix`: preserve rev/ref/bare GitHub originals. The regression parses actual emitted URLs and compares originals and locked nodes; the independent `inputLocks` selector checks all four template variants without requiring guest-module evaluation.
- `os/modules/nixos-compat.nix`: declare only upstream `system.preSwitchChecks.no-nix-channel` for the runit host. The exact upstream fragment checks for stale channel paths under root/Nix/user homes, reads `getent passwd`, prints warnings/hints, performs no writes, and ends in `true`. It is defined only for disabled channels. The unrelated `switchInhibitors` member belongs to an upstream systemd switch module not imported here; other members stay undeclared. Also supply the upstream reserved journal GID to the *inactive systemd initrd* user/group uniqueness check (not to the running host), and keep unsupported fprintd PAM disabled.
- `os/modules/services/misc/nix-daemon.nix`: remove the duplicate declaration; the upstream option and existing host default control the same runit service. Explicit `nix.daemon.enable = false` still evaluates without that service. The candidate upstream assertion rejects enabling its daemon interface while `nix.enable = false`; no check was suppressed.
- `os/packages/linux/{generic,manual-config}.nix`, `os/modules/system/activation/top-level.nix`, `os/modules/services/livepatches/tests/default.nix`: adapt to removed platform kernel metadata. Preserve the old PC config defaults/legacy override behavior and provide kernel `target`/`buildDTBs` metadata; keep the livepatch override fixture effective. No kernel source pin, catalog, Kconfig or livepatch payload changes.

One logical pin update, no intermediate/fixup commits and no migrations. Existing activation implementation, installation/guest state versions, downstream source pins, and Ruby 3.4 line are unchanged by H. The compatibility rationale lives beside the host options/builders; broader port-documentation corrections are V's scope.

## Checks

The promised exact-head outputs below used `nix eval --no-write-lock-file --option eval-cache false --option allow-import-from-derivation false --raw "$H_FLAKE#$attribute.drvPath"` with `H_FLAKE=git+file://<worktree>?rev=3f3745af82c678ab6fb608df369fda1e1afee3f1`. Each `H-final-*.log` records the full invocation and result.

| Attribute (all x86_64-linux) | drvPath |
| --- | --- |
| checks.os-eval | `/nix/store/mdn4mjzv922ayaw43jkjv376xgjkbb8m-vpsadminos-system-vpsadminos-26.05.git.3f3745a.drv` |
| packages.toplevel | `/nix/store/gmghfp0k6j88swbpzqch3q8lx2czixrq-vpsadminos-system-vpsadminos-26.05.git.3f3745a.drv` |
| packages.template-stable | `/nix/store/pgzn547y67w01mbf2vz2zz5985k7by42-tarball.drv` |
| packages.template-impermanence-stable | `/nix/store/d64485r4avlpr79vsk69qs013yppb9mr-tarball.drv` |
| checks.livepatch-qualification | `/nix/store/sgskmf09yplhf9q21nyc6i30irkj0jnm-livepatch-qualification-check.drv` |

- `H-host-fixtures.nix` with `H_FLAKE` above: `nix eval --impure --no-write-lock-file --option allow-import-from-derivation false --json --file H-host-fixtures.nix` passed. It proves channel-enabled/disabled and daemon-disabled closure evaluation, conditional advisory definition, channel option/command behavior, inactive systemd initrd and no host journal group, and unchanged kernel metadata (`6.12.118`, `defconfig`, `autoModules=true`, `bzImage`, `buildDTBs=false`). See `H-final-host-fixtures.log`.
- `nix eval --impure --no-write-lock-file --option allow-import-from-derivation false --json --file tests/nixos-container-templates-eval.nix inputLocks`: all four true with final H files, before commit (`H-template-urls.log`). The full test on H alone encountered the stable selector's unknown 26.11; G owns adding 26.11 and preserving exact historical guest closures. A passing tarball drvPath does not prove guest first boot, evaluation of its generated configuration, substitution, or a successful build.
- `git diff --check <base> <H>` and root-resolved lock equality test passed (`H-final-pin.log`). Active Overcommit Nixfmt and commit-message hooks passed at actual commit (`H-commit.log`); only the ten H files were staged. Candidate `nix develop` was stopped at its 42s bound while realizing broad tool dependencies, not a product or hook failure. The successful hook shell used candidate nixfmt plus cached Nix Ruby 3.4.11 and Overcommit 0.76.0 installed under session `.h-hook-gems` (shared with G/V for hooks only; remove after their use).

Remaining: G compatibility/routing and V release/gem package acceptance; branch-level independent review and lead-coordinated closure/template builds and boot/integration evidence are not part of H. No local kernel build, push, deployment or source publication was started. No state or protocol migration and no prerequisite for synchronized node activation identified in H.
