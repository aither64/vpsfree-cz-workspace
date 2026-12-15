# Final review packet for Linux 6.12.122 with NLM compatibility repair

The request was “update vpsadminos stable kernel to 6.12.122. merge when
verified.” The revised candidate selects 6.12.122 build 1, retains the
6.12.121 rollback entry and every earlier catalog definition, and leaves
the unstable default at 6.18.49 build 1.

The first candidate failed the NFSv3 remote lock reacquisition case.
The approved repair restores the 6.12.121 polling behavior for generic
server-side NLM exports. The lead accepted the Linux polling delay and
the predecessor limitation for clients that rely exclusively on a grant
callback. Source publication and integration require independent review
of these heads, both exact-head ZFS-mode product builds, and the focused
runtime checks in the brief, including healthy NLM lock transfer and the
unmodified complete NFS cancellation suite. Future deployment and its
older-boot qualification are outside this source delivery.

[Plan](plan.md) · [Design](design.md) · [Current state](state.md) ·
[Verification brief and receipts](verification.md) ·
[First candidate packet](review-packet-first-candidate.md)

## Exact revisions and history

The slug and registered topic branch are
`2026-12-14-vpsadminos-kernel-update`. Paths below are relative to the
workspace root.

| Worktree | Exact base | Final head | Final tree |
| --- | --- | --- | --- |
| `worktrees/2026-12-14-vpsadminos-kernel-update/linux` | `d55bde4653692400e0cbb40c5400b295da34bf82` | `94dbb72c4b3a0c0dff5062e710206b688087d0ad` | `55cbc2f6b84b872a82545a48f85d1d76489bddfe` |
| `worktrees/2026-12-14-vpsadminos-kernel-update/vpsadminos` | `4150aa5a9d529d190cbd6780fd080666b4f35110` | `78f9de38f373ee729a2f54e35d753974e79d98f1` | `ef84f92018dcf966693763a020b800eb6ae595d7` |

### Linux series

The original packaged predecessor range was
`9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4..06c6191d104083b0d667f12bc3b7e9df20f2c397`.
Its 50 logical patches replayed onto the peeled 6.12.122 tag
`d55bde4653692400e0cbb40c5400b295da34bf82` and remain the first 50 commits
of the final range with the same exact SHAs and order. The archived packet
and the replay record account for every old and new SHA, unchanged patch
text, authorship, history, and the one BPF context difference.
[Complete 50-row correspondence](linux-replay.md#final-correspondence-and-checks)

The first candidate ended at `36e5266936bce294612791d92b1b0c56ea85a8fe`
(tree `5590a856e68fd173958628880cc5e89cd03cf529`). Its direct child and
the sole additional commit is
`94dbb72c4b3a0c0dff5062e710206b688087d0ad [vpsAdminOS] lockd: keep generic NLM waiters on client polling`.
Its entire delta is `fs/lockd/svclock.c`, eight insertions and three
deletions within `nlmsvc_lock`. This server policy follows the upstream
6.12.122 change and is a distinct logical owner from earlier client
cancellation. No transplant adapted, empty, dropped or superseded.
There are 51 commits and zero merges in the final downstream range.
[Revised Linux history and publication](linux-replay.md#nfsv3-compatibility-follow-up)

Read the full Linux range with `GIT_NO_LAZY_FETCH=1`, using
`git log --reverse <base>..<head>` and `git diff <base>..<head>`.
The old candidate is retained at
`refs/dev-session/2026-12-14-vpsadminos-kernel-update/linux/first-reviewed-candidate`.
The GitHub dated ref at `git@github.com:vpsfreecz/linux.git` advanced
fast-forward and fresh SSH advertised the exact final head. The final
`refs/heads/vpsadminos-6.12.122` was absent at the final branch check.

### OS series

The complete OS series is the one commit
`78f9de38f373ee729a2f54e35d753974e79d98f1 os: update stable kernel to 6.12.122`.
Its final diff adds the 19-line
`os/packages/linux/catalog/6.12.122.nix` and changes the stable literal in
`os/packages/linux/available-kernels.nix`. The catalog entry and default
move together because the selector requires the entry.

The first published OS candidate `e45fff3c7085e992a370f3afac89a5315f411485`
(tree `ccec7f3120a4bc5b3b5c3db20a82de4f56650742`) is retained locally at
`refs/dev-session/2026-12-14-vpsadminos-kernel-update/vpsadminos/first-reviewed-candidate`.
Fresh SSH reported the previous candidate on the dated OS ref and the
original base on `staging` after the local replacement. The 6.12.122 entry
has never been in staging. Reconstructed the replacement from that verified
base with the normal catalog check and Git hooks, which compare the staged
candidate to HEAD. This leaves one OS commit and lets the genuine staging
baseline enforce immutable retained builds. The old-to-new OS range-diff
changes the message and two catalog values only, the Linux revision and
archive hash. The introduction date remains December 14, 2026 UTC.

The only update stream is the stable kernel source pin plus selector.
The former pin was superseded and is absent from the final OS history.
The reviewed first candidate and its results remain available for provenance.
No repeated dependency or generated updates and no migrations exist in
either final range. Both worktrees are clean. The lead owns OS publication,
independent review and integration.

## Causal evidence and scope

The first candidate's candidate-only diagnostic reused the original boot
payload and fixture. On server tmpfs `00:18:1583`, nfs1's blocking write
request deferred. Its CANCEL ended with EIO and no matching server dispatch
occurred in the intact interval. After nfs2 UNLOCK succeeded, the same
deferred request pointer, owner and range obtained the lock with no new
nfs1 LOCK. The nfs2 holder was gone and nfs1 was stopped. The server still
held a POSIX write lock and attempted the GRANTED_MSG callback to nfs1.
The surviving peer still failed to reacquire. The exact 6.12.121 staging
case passed under run `49343406268`, attempt 1, job `151997754071`.
[Trace chronology and exact input receipts](verification.md#candidate-diagnostic-confirms-the-retained-nlm-waiter)

The stable release includes `d8da1e421dd48486d0ef639ffc4045da893e39e6`,
whose broadened NLM async predicate causes generic POSIX requests to queue
on the server. Both repaired decisions use the same explicit flag value.
A generic contended waiter gets NLM blocked and polls, while nonblocking
contention gets denied. Custom lock handlers without the flag keep the same
fallback. GFS2 and OCFS2 still set the explicit flag. NFSDv4, shared locking
helpers, and the downstream client shutdown and RPC lifecycle paths have
identical blobs to the first candidate. The repair avoids broad revocation
of legitimate locks, changing client shutdown behavior, and a tmpfs-only
exception that would leave ordinary ZFS exports affected.
[Accepted scope and compatibility trade-off](design.md#repair-sequence-and-acceptance)

## Pin and package compatibility

- Linux `94dbb72c4b3a0c0dff5062e710206b688087d0ad`, flat archive SHA-256
  `sha256-oeFLtGS3Ay70IpatDNymgS4g7tetk6X8oEgx8oW7EXo=`. The canonical
  archive hash independently matches the downloaded bytes. Its Makefile and
  modified source blob match the published Git commit.
  [Archive receipt](linux-replay.md#nfsv3-compatibility-follow-up)
- Build 1 keeps recipe `v1` and native nixpkgs
  `3c1b4aef12b6d7161428c0a4caf721a9ebc69277`, tree hash
  `sha256-OLXAYm7X3o5DT6GcQrD/RzZ5EzR1gPrAja/KVTvVoYI=`.
  Current OS userspace keeps nixpkgs
  `ff8c1669a92f2e940794464130164ea73ed8c9a6`.
- Kernel patches and config keep the pinned bridge STP helper and randstruct
  5.19 seed patch. Both applied under GNU patch dry-runs to the repaired
  tree. The existing bridge patch uses fuzz 2 and offset 14 on a target
  file the repair does not touch. Per-version patches remain empty.
- ZFS continues to pin `481845fca6ae3f61ca2262c1a5693a58ae364650` and
  `sha256-/zeZH5EJYa0zaNcbMUoeHp6UnHNAMUrjgok/VgWI88A=`.
  The same `zfs235-free-account.patch` applies to both kernel-side providers
  and passed its dry-run against the pinned source. ZFS userspace uses the
  same source on the OS package set without the kernel patch. The built-in
  mode retains its native util-linux helper.
- The catalog is the source of version selection for the Linux kernel module,
  standard QEMU system, CI kernel matrix, stable guest fixtures and both ZFS
  provider paths. Modules must rebuild for the selected kernel ABI. Retain the
  predecessor for rollback while persisted state and pool features permit.
  The repair introduces no schema, on-disk format or coordinated fleet change.

## Documentation and workflow inventory

| Topic | Intended reader and class | Source | Evidence |
| --- | --- | --- | --- |
| Kernel catalog, archive pins and rollback | Kernel maintainer, reusable operations | vpsAdminOS README and `docs/os/kernel-updates.md` | Existing versioning and immutable-build workflow covers this update. |
| Downstream history and repair ownership | Kernel maintainer, reference | `docs/os/patch-series-policy.md` and the lockd policy comment | The 50 original owners carry forward. The new server policy has its own commit with stable and mainline provenance. |
| Container termination contract | Operator, supported operations | `docs/containers/administration.md#nfs-during-container-shutdown` | The repair preserves client-side terminal cancellation and scoped teardown. |
| CI selection and livepatch boundaries | Maintainer, reusable operations | `docs/os/testing.md`, `docs/os/livepatches/process.md`, `.github/workflows/{kernels,ci,kernel-entry-check,livepatch-qualification}.yml` | Existing path filters and generated modes cover the two files. No workflow, test or numbered batch changed. |
| Exact failure, repair and qualification | Reviewer, individual execution | [Replay](linux-replay.md), [design](design.md), [verification](verification.md) | Revisions and receipts are kept with the execution. The original build and runtime evidence remains attached to the original heads. |

Existing product docs remain accurate. The changed lockd behavior is explained
beside its capability decision and in its commit. No further durable product
documentation change is needed for this port.

## Quick checks

- Linux passed complete-range and incremental `git diff --check`,
  conflict-marker check, direct-parent and exact 50-prefix comparison,
  head/tree and Makefile checks, and commit-format `scripts/checkpatch.pl`
  with zero warnings and errors. The exact source diff and quick inspection
  verified one flag decision, both use sites, original status behavior,
  and unchanged opt-in, NFSDv4 and client paths. Archive content and remote
  head proof are recorded in the replay receipt.
- OS passed Nixfmt, the staged and exact-head offline catalog checker,
  commit-message hooks, post-checkout, and empty-input pre-push in the
  repository Nix shell. An initial offline dev-shell entry attempted a local
  toolchain bootstrap before any Git action and was interrupted. The normal
  substituters restored the unavailable shell dependencies, and the retry
  built only its small environment-recording derivation.
- The existing aggregate `tools/test-kernel-builds.nix` `.checks` probe
  remains a known baseline failure under Nix 2.35.6. Its intentionally
  incompatible `osPkgs.hello` fixture raises an uncaught missing
  `kernelBuild` attribute in the unchanged kernel module. The first review
  independently reproduced it on exact staging and the first OS candidate.
  This repair leaves both the module and test fixture unchanged. The focused
  normal QEMU, selected build plan, ZFS parity and CI-input assertions cover
  the changed paths.

- Exact-head `lib.kernelBuilds` matches the first candidate and still
  adds only 6.12.122 build 1 to staging's inventory. The actual QEMU
  default evaluates to 6.12.122 in both ZFS modes. Explicit 6.12.121
  still evaluates in both modes and unstable still selects 6.18.49.
  Metadata comparisons against the first candidate passed for the
  selected compiler and native package set, module release and lists,
  ZFS source, patch order, userspace package and helper. The kernel
  source resolves to the new revision and the fixed flat hash in both
  modes. Its output was realized with all builders disabled.
- The targeted repository build plan and both CI kernel-input role
  assertions passed on the final head with IFD and all builders disabled.
  Both mode role sets resolve the same source below. Kernel and ZFS
  provider identities match the actual QEMU selections.
- The selected Linux fixed-output derivation is
  `/nix/store/f2vakh8gwrqakq5xffanharsc0afgjrx-94dbb72c4b3a0c0dff5062e710206b688087d0ad.tar.gz.drv`.
  The realized source is `/nix/store/sbl9495aqikxk43x44mbzybvy718h0ad-94dbb72c4b3a0c0dff5062e710206b688087d0ad.tar.gz`. The actual derivation
  declares the canonical commit archive URL and flat output hash.

| Exact-head CI output | Evaluated derivation | Expected toplevel path |
| --- | --- | --- |
| `ci-toplevel-kernel-6_12_122-r1` | `/nix/store/hfwjlmyxkiyzh0z26y4fwn7f9c7q53nw-vpsadminos-system-vpsadminos-26.11.git.78f9de3.drv` | `/nix/store/9ays4s9albd51rlaj5ggm5mms96rswzb-vpsadminos-system-vpsadminos-26.11.git.78f9de3` |
| `ci-toplevel-kernel-6_12_122-r1-external-zfs` | `/nix/store/rqhv9y0gcz0agqan7wpyan7x3qah9pfn-vpsadminos-system-vpsadminos-26.11.git.78f9de3.drv` | `/nix/store/zxn6s0ya7j51d8k502ncg48xh6m34f76-vpsadminos-system-vpsadminos-26.11.git.78f9de3` |

The exact-head `zfs-package-parity` check passed. The native dry-run
listed only its metadata sentinel
`/nix/store/pbm6b6bw81x15008ls0n49x90dxns0sz-zfs-package-parity.drv`.
It built with IFD disabled and realized
`/nix/store/jq4ib55j450xyxyixzpp5q2f7qxi4kr7-zfs-package-parity`.

These are evaluation and source-only results. Kernel builds and guest
checks on the repaired heads follow the independent review.

## Review focus

Risk is high because this changes the stable host kernel and its lockd
server behavior, with container isolation, module ABI, ZFS and rollback
implications. The general, architecture and repetition, scope and
proportionality, and risk and compatibility lanes apply. Retained reviewer0
uses saved `gpt-6.2-sol` with `xhigh`. Review the complete two-repository
ranges and the added behavioral delta before repaired-head product checks.

[Development session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-14-vpsadminos-kernel-update/)
