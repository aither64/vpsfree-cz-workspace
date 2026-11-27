# Configuration channel update evidence

## Revisions and scope

- Configuration branch: `2026-11-26-compressed-zfs-send`.
- Prepared base: `41af431cd1d6816a736f187da810aa16f43992f6`.
- Initial refreshed base: `75ce6e3cf198f0c1651c13666e0b6e298a1596ee`.
  The intervening two commits updated only `vpsadminWebui` in `flake.lock`;
  channel ownership and the three selected pins were unchanged. The clean branch
  was advanced with hook-enabled `git merge --ff-only origin/master`.
- Final refreshed base: `3ddf5487d02398c90a5c2e462b380050ac24710e`.
  Remote master consolidated the same WebUI lock tree into one generated commit.
  The old and new base trees are identical; no path or lock-node delta exists
  between them. The two unpushed local commits rebased without conflict.
- Final head: `9b0e2f2112520ec608baf0040f26a30ba7627f2d`.
- Final generated series:

  1. `4e9b0c3b15224dd813e6df5527249d22806fb4c0` —
     `inputs: update vpsadminosOsStaging, vpsadminosStaging to 39d2ebda`
  2. `9b0e2f2112520ec608baf0040f26a30ba7627f2d` —
     `inputs: update vpsadminStaging to 6c45b87a`

The only tracked path in the final refreshed-base-to-head range is `flake.lock`
(9 insertions, 9 deletions). No source, channel definition, migration, schema,
deployment or generated metadata file changed. There are exactly two logical
pin streams and no superseded or repeated channel updates. The old local commits
`305f5ce4de6f14925cc9a1f7e67912aa17328846` and
`b5a1054a9457321ba9788ad1badfac6123fe9003` were never published or consumed;
they remain provenance only and are not in final branch history. Stable patch
IDs and complete generated-message hashes match before and after the rebase, and
`git range-diff` reports both commits as equivalent (`=`).

## Pins and lock graph

| Channel/role | Root input | Old revision | New revision |
| --- | --- | --- | --- |
| `staging/vpsadminos` | `vpsadminosStaging` | `ff3450aad138e00d3be0e8a6b875b396d54d9e66` | `39d2ebdacdf0a72cbaf552e26ae97cdc74de4d39` |
| `os-staging/vpsadminos` | `vpsadminosOsStaging` | `ff3450aad138e00d3be0e8a6b875b396d54d9e66` | `39d2ebdacdf0a72cbaf552e26ae97cdc74de4d39` |
| `staging/vpsadmin` | `vpsadminStaging` | `4062a8da3314aa7b48170b0d6f441446bad9b207` | `6c45b87ab4f1934f90f0575f58e1149e72c8f0b6` |

Only those three physical root nodes changed locked `lastModified`, `narHash`
and `rev` fields. The two vpsAdminOS roots share final NAR hash
`sha256-kGK/WhkKUTeGptMm29MNsKS0UP0huBDH0Biks97FFWQ=`; vpsAdmin staging has
`sha256-SptvcQrRJ5Ai+uMY8feqbDwIdLy7lclgcZqRIkV+nyI=`. No descendant node was
added, removed or changed. Follows remain:

- `vpsadminosStaging/nixpkgs -> nixpkgsStaging`;
- `vpsadminosOsStaging/nixpkgs -> nixpkgsStable`;
- both OS roots' `nixpkgsUnstable -> nixpkgsUnstable`;
- `vpsadminStaging/nixpkgs -> nixpkgsStaging`;
- `vpsadminStaging/vpsadminos -> vpsadminosStaging`.

`confctl inputs check-update` reports seven affected logical paths because four
other inputs follow `vpsadminosStaging`; they resolve to the same changed root,
not additional pin streams. Baseline lock:
`/tmp/compressed-zfs-send-configuration-shell.4kh15C/baseline-3ddf5487.lock`,
SHA256 `4a639f6740cd3e13f7d414149ed7856f8a48c12620e79d84c69320549aa4d5d1`.
Final lock:
`/tmp/compressed-zfs-send-configuration-shell.4kh15C/final-9b0e2f21.lock`,
SHA256 `9b20b76a4d66060f245044745a6229a43a7287410501960790d26229255a95d6`.

## Commands and results

The task-specific profile is
`/tmp/compressed-zfs-send-configuration-shell.4kh15C/profile`. Repository hooks
were installed and the pre-commit configuration signed in that pinned shell.
Both generated commits ran mandatory Nixfmt and commit-message hooks without a
bypass. Nixfmt passed; commit-message width emitted advisory warnings for the
unaltered generated changelogs. After the tree-identical base refresh, the
affected pre-commit hook was rerun against the final base-to-head diff and passed.

The two update commands ran in this order:

```sh
confctl inputs channel update --forward-only --commit \
  '{staging,os-staging}' vpsadminos
confctl inputs channel update --forward-only --commit staging vpsadmin
```

Results:

- Fresh SSH defaults exactly matched the requested revisions before updating.
- Both old pins are ancestors of their replacements.
- `confctl inputs channel ls '{staging,os-staging}'` shows staging vpsAdminOS
  `39d2ebda`, os-staging vpsAdminOS `39d2ebda`, staging vpsAdmin `6c45b87a`
  and unchanged staging nixpkgs `0dc498bf`.
- Exact full-revision and follows assertions passed with `jq`.
- Complete `3ddf5487..9b0e2f21` history/diff inspection shows two generated
  commits and only `flake.lock`; `git diff --check` passed.
- `confctl inputs check-update --old-lock ... --new-lock ...` exited 0 and
  accounted for all seven logical affected paths.
- `confctl ls` exited 0 and evaluated the complete machine inventory; its
  refreshed receipt is
  `/tmp/compressed-zfs-send-configuration-shell.4kh15C/confctl-ls-9b0e2f21.log`.
- Final committed lock bytes equal the worktree lock and the final saved lock.
- Worktree and index are clean at the final head.

No build, push, repository claim, default-branch merge, deploy, dry activation
or lifecycle operation was performed.

## Post-review build plan

Mandatory configuration final review precedes these builds. After review, run
the two bounded batches through the monitoring workflow:

```sh
confctl build -y 'cz.vpsfree/nodes/stg/*'
confctl build -y \
  '{cz.vpsfree/containers/*,cz.vpsfree/vpsadmin/*,cz.vpsfree/machines/build,org.vpsadminos/int.gh-runner1,org.vpsadminos/int.gh-runner2,org.vpsadminos/int.images}'
```

The first covers two staging vpsAdminOS nodes consuming both updated roles. The
second covers all 45 exact os-staging consumers: 29 containers, 12 vpsAdmin
services, the build machine and three vpsadminos.org systems. Stop and diagnose
an unexpected local kernel build or source/cache mismatch; do not deploy.

## Two-node build environment failure

The reviewed two-node command at unchanged head
`9b0e2f2112520ec608baf0040f26a30ba7627f2d` exited 1:

```sh
confctl build -y 'cz.vpsfree/nodes/stg/*'
```

Outer records are `verification/config-build-staging-9b0e2f21.log` and
`verification/config-build-staging-9b0e2f21.exit-status`; the native log is
`configuration/.confctl/logs/2026-11-27--22-31-44-confctl-build.log`. Confctl
selected node1 and node2 in one group. Its settings, machine inventory and full
build-plan evaluations completed, then the exact four-output `nix build` failed
while evaluating the node1 system derivation because
`/secrets/nodes/initrd/ssh_host_ed25519_key` does not exist. No kernel or machine
system build started.

Both staging nodes import `cluster/cz.vpsfree/nodes/common/netboot.nix`. That
module enables initrd SSH and declares the RSA and Ed25519 host keys as absolute
Nix source paths under `/secrets/nodes/initrd`; omitting them would change the
tested initrd and is not faithful consumer coverage. Pinned confctl offers build
filters, tracing and job/core limits, but no mode that substitutes or excludes
these source paths while retaining the same system derivation.

Path metadata was inspected without reading key contents. `/secrets` is an
ordinary root-owned directory on the root filesystem, not a separate mount;
`/secrets/nodes` and both required key paths are absent. The existing authorized
checkout source
`/home/aither/workspace/vpsadmin/vpsadminos/os/secrets/nodes/initrd` exists and
both required key files are regular mode-0600 files. The repository's aitherdev
configuration declares the intended Nix sandbox mapping
`/secrets=/home/aither/workspace/vpsadmin/vpsadminos/os/secrets?`, but the current
host reports an empty active `extra-sandbox-paths` setting. There is no repository
checkout/path override for the two node configurations.

Resolution therefore requires external root/operator setup to expose the
existing authorized source tree at `/secrets` through the normal host/Nix
configuration. Do not fabricate, copy or record the key material. Once an
operator has verified both exact paths exist, the smallest faithful next check
is the same two-node command above in the existing pinned development shell.
The 45-consumer os-staging batch can be run independently, but it does not prove
the staging-node vpsAdminOS/vpsAdmin systems. No retry, build/evaluation, source
edit, credential mutation, push, claim, merge or deployment was performed by
this diagnosis package.

## Publication receipt

The later operator-supported build completed successfully for both staging
nodes at unchanged reviewed head
`9b0e2f2112520ec608baf0040f26a30ba7627f2d`. The broad os-staging consumer
batch was stopped at the user's direction as unrelated oververification and is
not a publication or integration gate.

Immediately before publication, a fresh SSH fetch confirmed remote `master` at
`3ddf5487d02398c90a5c2e462b380050ac24710e`, the clean local head at
`9b0e2f2112520ec608baf0040f26a30ba7627f2d`, the exact base-to-head ancestry,
and no existing remote feature ref. A normal hook-enabled SSH push created
`refs/heads/2026-11-26-compressed-zfs-send` at the reviewed head.

A fresh fetch and `ls-remote` then confirmed:

- remote feature: `9b0e2f2112520ec608baf0040f26a30ba7627f2d`;
- remote `master`: unchanged at
  `3ddf5487d02398c90a5c2e462b380050ac24710e`;
- comparison: `0 2` for `master...feature`, containing exactly generated
  commits `4e9b0c3b15224dd813e6df5527249d22806fb4c0` and
  `9b0e2f2112520ec608baf0040f26a30ba7627f2d`;
- changed tracked scope: `flake.lock` only;
- local worktree and index: clean.

No CI wait or rerun, repository claim, default-branch merge, deployment,
activation, build/evaluation, source edit or lifecycle action accompanied
publication.
