# Runner2 image-copy evidence read: retention stop

The explicitly authorized root SSH route succeeded, but the exact failed
input/log retention gap remains. The read phase stopped immediately after
establishing that both derivation bodies are absent and the two retained
per-derivation log files are empty. No runtime fixture is released or executed.

Started 2026-11-30T06:42:04Z; packet retained 2026-11-30T06:44:53.178755+00:00, within the
ten-minute bound. Prior read package was accepted as stopped; capacity,
`dev-session current`, thread identity and retained implementer1 workspace-write
roster were verified before this resumption. Root owns acceptance/next decisions.

## Authority and verified route

User's access wording, relayed in root's current assignment:
**“you have root access to gh-runner2”**. Root explicitly released read-only
`root@gh-runner2.int.vpsadminos.org` for the two exact failed image derivations,
their retained logs/inputs/build context and consumer mapping. This is the
current package's access authority; it grants no build, mutation, fixture or
unrelated-workload operation.

Scope remains `design.md:12272–12373`, verified section SHA256
`f376dacd6e7c321c6d8bfbaea38ecd043486c3b974ffeeb2ac843e3858ed4789`.
Run `46271303644`, attempt 1, head
`36f2e581d38ecff760b6319e88159bbae91ba3fc`; pinned root nixpkgs_2 commit
`2ced669bc364aaadc953d5891c0d3edb6f521a00`.

SSH used BatchMode, ten-second connect budget, one connection attempt and
StrictHostKeyChecking=yes. No host-key/authentication bypass or retry occurred.
The first command returned exact FQDN `gh-runner2.int.vpsadminos.org` and UID 0.
Only after those assertions passed was the exact-path retention probe run.

## Exact commands and retained result

Both SSH calls exited 0, with no stderr. Full argv, durations and stdout are in
`identity.json` and `retention.json` in `/home/aither/workspace/ai/vpsfree.cz/work/2026-11-18-livepatch-backport-process/.image-copy-runner2-read.agaoj_nu`. The identity remote argv was
`hostname -f; id -u`. The second command tested only the two exact store files
and their standard plain/bz2/zst Nix log paths, using `test -f` and `stat`.
No runner directory listing, workload/process scan, service operation, store
query/build, log alteration or broad search ran.

| Exact failed derivation | Body on runner2 | Named retained log |
| --- | --- | --- |
| `/nix/store/plwlwza2k1qsjxvgxkxz7lvwrxjcz3by-nixos-test-disk-image.drv` | absent | `/nix/var/log/nix/drvs/pl/wlwza2k1qsjxvgxkxz7lvwrxjcz3by-nixos-test-disk-image.drv.bz2`, 0 bytes, mtime `2026-11-29 23:17:25.504073066 +0100` |
| `/nix/store/w2dfa70m6yi63s87pvzjj5ih5f92hv0h-nixos-test-disk-image.drv` | absent | `/nix/var/log/nix/drvs/w2/dfa70m6yi63s87pvzjj5ih5f92hv0h-nixos-test-disk-image.drv.bz2`, 0 bytes, mtime `2026-11-29 23:17:25.788075435 +0100` |

Plain and zst alternatives at those same exact Nix log identities are absent.
The zero file lengths establish empty-payload SHA256
`e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`;
no nonempty compressed log content exists in these files. No GC event/cause or
removal timeline is inferred from absence. The retention stop means no broader
build-directory or unrelated historical-workload search followed.

## What remains unavailable

The successful SSH route changes access certainty, not the missing original
evidence. Exact LKL/cptofs output/binary/version and linked libc, actual
mkfs.ext4/e2fsprogs identity, resolved builder input closure and original
build-directory filesystem/sandbox context remain unproved. Without derivation
edges, neither failed derivation can be assigned to a particular one of
`driver/nixos`, `driver/disk-preservation` and `driver/named-shells`.

The earlier public-cache refusal/empty payloads and accepted artifact hashes
remain in `image-copy-read-evidence.md`. The combined preparation log still
establishes only two interleaved image starts (3107–3108), LKL mount (6075),
first directory-read EINVAL (6076), 5,659 such errors and preparation exit 1
(13255); no per-derivation cptofs terminal result is recovered. Zero selectors
executed in the CI run. No runtime-test recurrence or new causal diagnosis follows.

The small mkfs.ext4/cptofs fixture remains a reasonable interface-level question,
but same-tool/same-filesystem/same-sandbox fidelity is **not established**.
It is **not separately releasable under the current design prerequisites**.
No build, evaluation, closure copy, fixture, VM, suite, CI rerun or retry occurred.
No source/pin/concurrency/prebuild change, runner file/store/GC-root/log/service
mutation, job control, merge/deployment or lifecycle action occurred.

## Integrity and terminal commands

Raw local receipts were written only to a verified Git-ignored, untracked
session directory. SHA256 values:

| Receipt | SHA256 |
| --- | --- |
| identity.json | `da75a61fa643b029931bdce8ec95d3ea6df72be01dbf546203a3133a14be9572` |
| identity.stdout.log | `5f183ad7a14ce8381b83161009e18d8e3e5449520e3bb13d97feb495ecf503d1` |
| retention.json | `2bf6b915118f60feab10c9703f8521f851b01f5db41fca5ee5318bbe5730ff1d` |
| retention.stdout.log | `bcfec72741671a26406d4f91a5d8d28a53ed421a61f9a0a26555f845c6e54999` |

`evidence-hashes.json` records all raw receipt identities. SSH source calls
`2f4b6e` and `4ff04e` completed exit 0; subprocesses were synchronously joined.
No ongoing tool session, watcher or long operation remains owned by this package.
This is evidence/findings only, with no substantive source change requiring
another mandatory change review. Root owns the next evidence/design decision.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-18-livepatch-backport-process/
