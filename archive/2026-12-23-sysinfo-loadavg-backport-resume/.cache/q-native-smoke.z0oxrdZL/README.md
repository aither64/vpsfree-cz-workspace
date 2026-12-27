# Deferred disposable native 6.12.123 smoke (Q)

The lead staged Q release at IRC :344 for reviewed clean vpsadminos `8ecc1f99fac4244b232b46e25ecac79f23668690` (tree `9310c679423bd71dbed6d69eed470b6527547bc1`, `flake.lock` blob `e939e9512030e289d76153bc5ab8e992b6eaad06`). `eval.8ecc1f99.json` is byte-identical to `eval.json` taken on `0af418297`; only the new exact head may be used. Do not realize or boot Q until native and all module jobs settle and a fresh recursive dry plan, capacity and isolation check pass; no additional kernel, kpatch or bootstrap realization. Export this directory's absolute `native-6.12.123.nix` as `VPSADMINOS_CONFIG`. This file forces the sole slot 1, builtin ZFS and livepatches off **only** in the disposable guest. Do not select through `testsMetaOne`/normal discovery: its `kernel/loadavg` wrapper forces 6.18.49. Direct `testJson` selects the stock suite file. Keep a fresh private `$SMOKE` (stable registered out-links, unique disposable state).

After release only, use the normal dev daemon and its existing signed caches; keep no lock change, flake config rejected, no IFD/remote builders/fallback and bounded `-j1 --cores 12` flags. First dry-plan both exact commands (`--dry-run`, no out-link); never trigger an unrelated kernel build. Root the two admitted outputs before launch:

```sh
export NIX_REMOTE=daemon GIT_NO_LAZY_FETCH=1
export VPSADMINOS_CONFIG=/absolute/path/to/this/private/native-6.12.123.nix
nix-build ./test-runner/nix/evaluate-tests.nix --arg repoRoot "$PWD" \
  --argstr system x86_64-linux --argstr mode testJson \
  --argstr testPath kernel/loadavg --out-link "$SMOKE/loadavg.json" \
  --option accept-flake-config false --option allow-import-from-derivation false \
  --option builders '' --option fallback false -j1 --cores 12
nix build --no-update-lock-file --no-write-lock-file \
  --option accept-flake-config false --option allow-import-from-derivation false \
  --option builders '' --option fallback false -j1 --cores 12 \
  --out-link "$SMOKE/runner" .#packages.x86_64-linux.test-runner
```

Compare actual JSON to `eval.json` (projected by evaluation only on the exact head; no realization). Require one `loadavg` case, machine `cgv2`, and exact `/nix/store/bhmxbx78wpg94pawya1sb2k83a5gx2rv-linux-6.12.123/bzImage` (kernel drv `xvjfybw4999b4p786r60vwr5a82gxdw2`, dev output `iv6syfvrhnyqapsly319rgjxdd67l58a`). The evaluated test initrd is `/nix/store/asgn559j1yl6phx921zj32cd7zvlm49f-initrd/initrd`; the test toplevel is `/nix/store/jb5xa5qjr1bnq5d43fidp1jhq9ngw9kn-vpsadminos-system-vpsadminos-26.11pre-git`. `json.drv-requisites` is an evaluated build graph (4,562 paths, exact kernel drv present, no livepatch producer or 6.18.49 Linux drv), not a boot or runtime closure receipt. Keep the original kernel and suite toplevel receipts distinct; a dated historical toplevel is not the final OS generation. `nix-store --store daemon --query --roots` must list each exact private out-link before being used.

Only after separately released: `TEST_PATH=kernel/loadavg TEST_JOBS=1 "$SMOKE/runner/bin/test-json-runner" "$SMOKE/loadavg.json" "$SMOKE/state"`. No private harness. Save actual osvm direct launch `KERNEL:`/`INITRD:`/system evidence, require it to match the evaluated JSON and boot success; a version string alone is not proof. In the loaded CT, require stable own `/proc/loadavg` equality for all three native and compat syscall load values, versus low idle sibling while host global load rises. Check host native and compat syscalls against host `/proc/loadavg`, not equality to the CT. A passing result is a focused native smoke, not old-boot, deployment or full qualification. No predecessor or C/E/D module is loaded by this native guest.
