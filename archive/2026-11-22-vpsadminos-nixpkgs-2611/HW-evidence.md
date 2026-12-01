# Host hardware database generation

Candidate baseline `003431a401ec887e197cd4a6e8e022ab659bb668` on nixpkgs `fe08e4f8a90a7db0eeaa0916247187cf09ea4c71`. CI host build (`ci-45073127631-attempt1.log`, lines 868–880) reports `Failed to chase` for input files beneath `/build/etc/udev/hwdb.d`, then no database. The eudev 3.3.0 `src/shared/conf-files.c` resolves these symlinks within the alternate root. Absolute store links become references below an empty `/build/nix/store` rather than to the real source data.

`os/modules/services/hardware/eudev.nix` copies the complete installed input directory contents with `cp -L`, then requires a nonempty generated file. The existing `/etc` source, early-boot link and runit services stay unchanged. The database is a generated store object; no persisted-state migration or synchronized rollout is needed.

| Focused evaluation | Result |
| --- | --- |
| Exact baseline flake, `lib.vpsadminosSystem` with QEMU config, `config.environment.etc."udev/hwdb.bin".source` | `/nix/store/ixsymcqvwiw6smis2v3idgqv3n1fzsnn-hwdb.bin.drv` and eudev `/nix/store/kav1v2inzdkdx7rn5a0dbshidrpmfaj5-eudev-3.3.0.drv`, matching CI |
| Same exact objects and QEMU config, replacing only the eudev module via `disabledModules` plus local import | `/nix/store/v76bp94cnwyfxpxw1zfp5mvqsiv758kk-hwdb.bin.drv`; exact eudev input unchanged |
| `nix build --dry-run --no-link /nix/store/v76bp94cnwyfxpxw1zfp5mvqsiv758kk-hwdb.bin.drv^out` | Cold exact eudev/toolchain: 144 derivations and 238 fetches (2.5 GiB unpacked at time of check). No exact build attempted. |

Inspect `HW-{baseline-eval,fixed-eval,fixed-dry-run}.log`. For the bounded behavior check, a cache-only fetch (`--max-jobs 0`) supplied `/nix/store/x2vpml6sg1q1p2bhr76d53wzm2w4bqdw-eudev-3.3.0`. Its package recipe is byte-identical to the pinned recipe, but the toolchain differs from the exact CI input. `nix derivation show` supplied both exact derivations' `env.buildCommand`; each was run as `bash -e -o pipefail` in a separate disposable root, with only the eudev store reference substituted. All 36 `.hwdb` inputs were nonempty. The old recipe exited 1 with the same rooted chase error and no database; the fixed one exited 0 and produced 11,783,375 bytes. `udevadm hwdb --root=<fixed-root> --test=pci:v00008086d00002922sv00000000sd00000000bc01sc06i01` returned `ID_PCI_INTERFACE_FROM_DATABASE=AHCI 1.0`, along with SATA and Intel vendor/model properties. See `HW-eudev33-ab.log` and `HW-alternate-eudev-fetch.log`. Temporary roots were removed.

Committed as `faa083a4fa6826f4b69795aae58b5987264c20c6`, parent `4d309477a7e88eaeb6a66bc2f5230aa09e47ded1`. Nixfmt and all commit-message hooks passed in the signed Overcommit tool environment; the commit changed only `os/modules/services/hardware/eudev.nix`. The index was clear afterward and the other owner's untracked kernel patch retained the same content hash. See `HW-commit.log`.

Remaining gate: build the exact producer with the CI toolchain/cache, then check the resulting database on that same input. The bounded A/B is not an exact-toolchain sandbox build or a host-boot result.
