# vpsAdminOS staging refresh

On 2026-12-15 the dated OS branch was refreshed locally onto exact remote
`staging`. The branch is clean at `a8d9592a713ed5a23a6330a79cf4991d75a76a43`.
The reviewed head is retained at
`refs/dev-session/2026-12-14-vpsadminos-kernel-update/vpsadminos/pre-staging-refresh`.
The final SSH check observed `staging` at `fb66b3bf7168d8cfacfd72f2e67922fa5f8c7aea`
and the published dated topic at `78f9de38f373ee729a2f54e35d753974e79d98f1`.
Publication and integration are lead-owned.

## Exact history

| vpsAdminOS range | Base commit and tree | Head commit and tree |
| --- | --- | --- |
| Independently reviewed | `4150aa5a9d529d190cbd6780fd080666b4f35110` / `e3a8b6a67906531838263ca89490124b1ea4cc55` | `78f9de38f373ee729a2f54e35d753974e79d98f1` / `ef84f92018dcf966693763a020b800eb6ae595d7` |
| Refreshed locally | `fb66b3bf7168d8cfacfd72f2e67922fa5f8c7aea` / `8702624fbc348d976d475c003a2d09cc69ba32c5` | `a8d9592a713ed5a23a6330a79cf4991d75a76a43` / `0af696da1a6ae8e9ba60f6ca1eac42fc8e468708` |

```text
1:  78f9de38f = 1:  a8d9592a7 os: update stable kernel to 6.12.122
```

The sole feature commit has exact fresh staging as its direct parent. The old
and refreshed `git diff --binary` feature patches and commit messages compare
byte for byte. The author and author date were preserved. The binary diff from
reviewed head to refreshed head also equals the binary diff from old staging to
fresh staging byte for byte. The full feature history is one stable update
stream, modifying `os/packages/linux/available-kernels.nix` and adding
`os/packages/linux/catalog/6.12.122.nix` with `dateAdded = "2026-12-14"`.
No persisted-state, schema, on-disk format, or fleet migration is required.
The existing kernel-update documentation and workflow inventory still apply.
[Reviewed OS history and workflow inventory](review-packet.md)

Linux remains `d55bde4653692400e0cbb40c5400b295da34bf82..94dbb72c4b3a0c0dff5062e710206b688087d0ad`,
head tree `55cbc2f6b84b872a82545a48f85d1d76489bddfe`. The dated candidate and
final version refs were confirmed over SSH at that head. The range is the
reviewed 50 transplants plus one lockd compatibility commit. The selected
GitHub archive is rooted at
`/nix/store/sbl9495aqikxk43x44mbzybvy718h0ad-94dbb72c4b3a0c0dff5062e710206b688087d0ad.tar.gz`
and its flat byte hash is `sha256-oeFLtGS3Ay70IpatDNymgS4g7tetk6X8oEgx8oW7EXo=`.
[Linux correspondence and archive receipt](linux-replay.md#nfsv3-compatibility-follow-up)

## Staging changes and selected inputs

- `2d722392fea9bb164ca444303ab6a93c73b1639e` removes only the `6.12.117`
  catalog file. The refreshed `lib.kernelBuilds` adds only `6.12.122` build 1
  to the fresh staging inventory. Stable selects `6.12.122` build 1 in both
  ZFS modes. Explicit `6.12.121` build 1 remains available in both modes and
  unstable selects `6.18.49` build 1.
- `fb66b3bf7168d8cfacfd72f2e67922fa5f8c7aea` drops the `incus/arch#latest`
  expected-failure override. The rendered `latest` case now expects success.
  The test script, kernel image and initrd compare equal across the refresh.
- The `flake.lock` blob is `259a3b8caed4aa78eea904d1df3c920fc0694869` at both
  feature heads. Exact QEMU metadata preserves the recipe `v1`, native nixpkgs
  `3c1b4aef12b6d7161428c0a4caf721a9ebc69277`, GCC `15.3.0`, binutils `2.46`,
  kernel configuration and module release, and ZFS
  `481845fca6ae3f61ca2262c1a5693a58ae364650`. Patch paths carry the new source
  snapshot prefix and the referenced patch blobs match. The effective kernel
  and ZFS derivations, CI kernel-input roles and selected kernel build plan
  match the reviewed head. [Pin and package compatibility](review-packet.md#pin-and-package-compatibility)

The two CI toplevels now embed the refreshed OS identity. Their direct input
derivation differences are confined to `etc`, `stage-2-init.sh` and `system-path`.
Each evaluated kernel and ZFS build input matches the prior head.

| Mode | Evaluated toplevel derivation | Evaluated output |
| --- | --- | --- |
| Built-in ZFS | `/nix/store/hpprjbq2krh8klpv46zdqgbid24742y6-vpsadminos-system-vpsadminos-26.11.git.a8d9592.drv` | `/nix/store/jhvipjniq9pald299xyd2vzl2qs35ivx-vpsadminos-system-vpsadminos-26.11.git.a8d9592` |
| External ZFS | `/nix/store/nm3gbjhx4kqfwy1vjcq5cjmwfivxas7c-vpsadminos-system-vpsadminos-26.11.git.a8d9592.drv` | `/nix/store/98hcwacakyb70v8zw9h672sycpwh5xlr-vpsadminos-system-vpsadminos-26.11.git.a8d9592` |

Exact-revision paired CI evaluations compared `osctl/nfs-cancellation`,
`kernel/cpu-view/cgroups-v2`, `kernel/module-autoload`, `zfs/boot-modes` and
`incus/arch`. The seven focused machine configurations matched the retained
old-run payload receipts. The focused scripts, machine options, kernel images,
initrds and other rendered inputs compare equal apart from the OS toplevel and
squashfs store paths. The Incus Arch case has the additional expectation change
described above. The prior independent review, signed closure and runtime
receipts apply to `78f9de38f373ee729a2f54e35d753974e79d98f1`. The refreshed
toplevel and squashfs identities have evaluation evidence. Decisions on review
and runtime evidence reuse belong to the lead. [Prior verification receipts](verification.md)

## Quick checks

- Nixfmt, `git diff --cached --check`, complete-range `git diff --check`, staged
  and exact-head catalog entry checks against fresh staging, normal Overcommit
  commit and checkout hooks, and an empty-input pre-push hook smoke check
  passed. The repository's declared `nix develop .#rspec` provided the hook
  environment after the default shell was blocked by a missing Bundix
  dependency. Overcommit config signature verification remained enabled.
- The fixed-output archive was realized with all builders disabled, and the
  flat hash matched the OS pin. Exact-head kernel inventory, QEMU selections,
  selected repository build plan and both CI kernel-input role assertions
  passed. The `zfs-package-parity` dry-run selected only
  `/nix/store/pbm6b6bw81x15008ls0n49x90dxns0sz-zfs-package-parity.drv`.
  With import-from-derivation disabled it realized
  `/nix/store/jq4ib55j450xyxyixzpp5q2f7qxi4kr7-zfs-package-parity`.
  No kernel compile or guest run was launched for the refresh.
- The broader build-plan `.checks` aggregate has the known Nix 2.35.6
  missing-`kernelBuild` failure in its intentionally incompatible
  `osPkgs.hello` fixture. The fixture and kernel module blobs match the
  reviewed head. The focused positive probes above passed.
  [Baseline evaluator finding](review-packet.md#quick-checks)

[Development session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-14-vpsadminos-kernel-update/)
