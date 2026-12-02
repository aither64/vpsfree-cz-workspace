# Image-copy evidence read: retained-input gap

Read phase stopped at the precise authorized-route evidence gap; no runtime
fixture is released. Started 2026-11-29T22:32:49Z; stopped and retained this packet
at 2026-11-29T22:36:50.332960+00:00, within the ten-minute bound. Owner implementer1;
root owns acceptance and any new release. Session/current and retained
workspace-write roster were verified; no prior package remained executing.

Authority: `design.md:12272–12373`, verified section SHA256
`f376dacd6e7c321c6d8bfbaea38ecd043486c3b974ffeeb2ac843e3858ed4789`.
Root clarified that no verified runner2 SSH/login route exists in current
records. Only public cache `https://cache.vpsadminos.org`, the already downloaded
CI artifact/job log and local no-realization reads are authorized. No SSH login,
private cache credential, endpoint guessing or unrelated workload access occurred.
An offline `ssh -G` config read made no connection and established no login route.

## Exact failure and available identities

- CI run `46271303644`, attempt 1, job `141453976128`, runner name
  `gh-runner2.int.vpsadminos.org`, source
  `36f2e581d38ecff760b6319e88159bbae91ba3fc`.
- Root flake Nixpkgs node `nixpkgs_2`, commit
  `2ced669bc364aaadc953d5891c0d3edb6f521a00`.
- Two exact image derivations:
  `/nix/store/plwlwza2k1qsjxvgxkxz7lvwrxjcz3by-nixos-test-disk-image.drv`
  and `/nix/store/w2dfa70m6yi63s87pvzjj5ih5f92hv0h-nixos-test-disk-image.drv`.
  Both are absent in the local store.
- Pinned `make-disk-image.nix` retained source SHA256:
  `6272872ca91b571fabf43bc17e37c92710da6e95373070ea2b9e8c2dacc7a487`.
  It statically places `pkgs.lkl` and `pkgs.e2fsprogs` on the builder path and
  invokes the `mkfs.ext4` / `cptofs` image-copy boundary. Symbolic package names
  are not exact resolved tool/binary/libc identities.

No selector executed in this run. Shared preparation selected 112 definitions /
319 scripts and failed before runtime. The two runtime diagnostic tests did
not recur. Build-log lines 3107–3108 start the two image derivations; line 6075
records LKL mounting and line 6076 first reports directory-read EINVAL at
`/build/root/etc`. The combined log contains 5659 directory-read errors
and ends with preparation exit 1 at line 13255. Its interleaving prevents
assigning every error to either derivation. No per-derivation cptofs terminal
status or exact syscall failure is obtained.

## Public-cache read results

Only supported Nix reader commands were used, each bounded to 30 seconds. No
build, realization, fixture, VM, suite, retry or pin/source modification ran.

| Exact drv | Reader | Exit | Payload bytes |
| --- | --- | ---: | ---: |
| `plwlwza2k1qsjxvgxkxz7lvwrxjcz3by-nixos-test-disk-image.drv` | `nix log` | 0 | 0 |
| `w2dfa70m6yi63s87pvzjj5ih5f92hv0h-nixos-test-disk-image.drv` | `nix log` | 0 | 0 |
| `plwlwza2k1qsjxvgxkxz7lvwrxjcz3by-nixos-test-disk-image.drv` | `derivation show` | 1 | 0 |
| `plwlwza2k1qsjxvgxkxz7lvwrxjcz3by-nixos-test-disk-image.drv` | `path-info` | 0 | 79 |
| `w2dfa70m6yi63s87pvzjj5ih5f92hv0h-nixos-test-disk-image.drv` | `derivation show` | 1 | 0 |
| `w2dfa70m6yi63s87pvzjj5ih5f92hv0h-nixos-test-disk-image.drv` | `path-info` | 0 | 79 |

For each `nix log --store https://cache.vpsadminos.org <exact-drv>`, Nix reported
`got build log` but delivered zero stdout bytes. Empty payload SHA256 is
`e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`.
This is no per-derivation causal log content, rather than evidence of success.
For each `nix derivation show --store ...`, exit 1 reports the exact path
`is not valid`. Each `nix path-info --store ... --json` returns a path-to-null
entry despite exit 0 and prints `don't know how to build these paths`; that
query did not run a build. Raw stdout/stderr and exact argv/status/durations
are retained in `/home/aither/workspace/ai/vpsfree.cz/work/2026-11-18-livepatch-backport-process/.image-copy-read.t5mgsgsj`.

## Precise unresolved boundary and fixture disposition

Unavailable through the authorized routes:

1. Actual failed derivation bodies/input edges and retained per-derivation logs.
2. Exact LKL/cptofs output path/version/binary identity, its linked libc, actual
   e2fsprogs/mkfs.ext4 identity, and resolved builder PATH/input closure.
3. The original `/build` backing filesystem, mount options and sandbox context.
4. Exact mapping from these two derivations to the candidate image consumers
   `driver/nixos`, `driver/disk-preservation` and `driver/named-shells`.

The combined log mentions e2fsprogs 1.47.4 and glibc 2.42-103 store paths among
interleaved closure contents. They cannot be promoted to identities of the
failed cptofs process without the missing derivation/runtime evidence. `/build/root`
is a path, not proof of its filesystem type; no sandbox mode is established.
No tool, libc, filesystem, quota, OOM or concurrency cause is selected.

The proposed small native copy fixture is conceptually scoped to the observed
interface, but **same-tool/same-filesystem/same-sandbox fidelity is not established**.
It is therefore **not separately releasable under the current design prerequisites**.
An arbitrary local tool/image check would answer a different question. Root
must first resolve the missing identity/context evidence or explicitly revise
the next bounded design. No fixture or original-runner operation was attempted.

## Integrity and terminal state

Retained originals remain under `.ordinary-ci-46271303644/`; their hashes were
rechecked:

| Original evidence | SHA256 |
| --- | --- |
| job.log | `6bc1b9afecc8b5c09fe61fbf8762ceb458cb45267cb9245c35ad55b4c2756cad` |
| artifact.zip | `814fa3cec08994bfa770e11a6ee270e89b819fe4cc3e06816b3119a0d364d814` |
| artifact/test.log | `db7bb82a63d7e33d5ebaa8ff3bfc6d9ca5feb5125a5414ec99f50a65d1b96b80` |
| artifact/prebuild-20261129-3302539-p7adu4/build.log | `f5567c10db34e346e3abc7f823b6941c1a3d993637a7989bbd2f36e6e61fd6c8` |

The raw read packet is Git-ignored/untracked and contains query receipts,
empty payloads/refusals, `bounded-build-boundary.log`, source hashes and
`evidence-hashes.json`. No source, pins, concurrency/prebuild policy, remote
job, runner workload, session lifecycle, merge or deployment was changed.
All calls and subprocesses are terminal; no watcher or running operation remains.
No substantive deliverable changed, so these findings/evidence add no automatic
change-review requirement. Root owns tracking and the next decision.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-18-livepatch-backport-process/
