# Final review packet for Linux 6.12.122 with NLM compatibility repair

## Source ownership correction after the staging lock refresh

See the [refresh brief](design.md#staging-lock-refresh-before-publication),
[status](state.md), [implementation evidence](linux-replay.md) and
[verification record](verification.md). The user authorized replacing the
unused 6.12.122 build in its existing slot and merging the verified
replacement into vpsAdminOS staging. Keep one selectable build, preserve
the NLM fix and STACKLEAK, use the Nixpkgs revision that vpsAdminOS itself
locks, and preserve the original published history and other build entries.

The base for the worktree
`worktrees/2026-12-14-vpsadminos-kernel-update/vpsadminos-lock-refresh` is
`a3ddc6dd5cbebc868c5b5947a42d3067076c3a8c`. Its only difference from the
original reviewed base `038600925` is the inherited `flake.lock` advance.
The selected root revision is `58ac2f0e900fb9d4929b18f4e4c5864aeabeb978`,
with NAR hash `sha256-cYyke1a3amlesLdu33moyhg7741pkxk5mSHfta6kYyo=`.
The kernel catalog's literal native Nixpkgs pin must match that root pair.
The companion case uses OS packaging recipe v2 and the locked ZFS pair.

Linux `d55bde4653692400e0cbb40c5400b295da34bf82..94fd94e70368d92109f5191be0ca9c37cbf208fd`
retains the independent source review. The head tree is
`fa2dab181a30c149c8f7a5961edaa55241e54a23`. The exact archive flat SRI is
`sha256-u1n5xcc6x5IHmK2mqRtAPSVRdgVVSeX9NSUJExBm+r0=`. The new head is
the original reviewed NLM stack plus one generic GCC 16 STACKLEAK backport.
The old archive with bridge, GCC and seed patches and the new archive with
bridge and seed patches produce the same contents and modes at all 86,747
paths. The original Linux version ref remains at `94dbb72c`; publish
`vpsadminos-6.12.122-2` after signed product verification.

The final OS range is
`a3ddc6dd5cbebc868c5b5947a42d3067076c3a8c..076f9fd81b54a5b5c9106c84ac09d8ee8f36d4ae`,
base tree `c2a79a63841db37913f6f003b0d3e2af62055c17`, head tree
`aeb985873e0716aaa88c303ac9ec21861ae46166`. Its two commits are:

1. `8e8664f84a225901fed2570720fa068d9670b4ee` reproduces the original
   reviewed documentation patch.
2. `076f9fd81b54a5b5c9106c84ac09d8ee8f36d4ae` updates the catalog atomically
   with the private patch deletion, exact one-way checker rule and negative
   tests. The checked transition goes from catalog blob
   `06dc8a7176ce32f190fe3d46e326a54494b8b7fd` to
   `fa137250d3ecb18ccb84669f8399dce478623977` in the user-confirmed unused
   slot. Its pin and tests change with the staging lock. The old topic's
   destination is no longer accepted by this checker.

The new tip differs from `3ed15b67` in only `flake.lock`, the 6.12.122
catalog, the exact checker rule and its tests. The lock has no diff from
`a3ddc6dd5`. There are no persisted-state migrations, multiple pins for
this update, deployment or cross-project consumer changes. The published
`3ed15b67` topic is a superseded, unmerged build with an earlier Nixpkgs
root, retained for audit. Its full CI and native receipts keep their
original provenance. The final signed outputs must match the new topic.

The maintainers' kernel runbook `docs/os/kernel-updates.md` owns the native
lock procedure, the boundary between upstream source fixes and legitimate
OS build patches, and the later immutable source publication procedure.
`skills/update-kernel/SKILL.md` routes authoring to it, and repository
`AGENTS.md` points to the exact source publication rule. Preserve their
documentation checks and rerun affected examples with the refreshed lock.

The [quick evaluation receipt](artifacts/package-o-lock-refresh/final-evaluation.json)
has SHA-256 `1b13601ae8a7c4922d5a4945e6c6f755884c5c5cbfb7b209f6683f1396d56d95`.
The staged and committed checker passed against the new staging base and
actual docs parent. The historical destination fails the new checker.
Overcommit, Nixfmt, 12 checker tests, 35 offline retention tests, 23 docs
links and anchors, root-source lookup and NAR equality, the focused build
plan, both locked role evaluations and the ZFS parity sentinel passed.
The native compiler, archive, kernel, config, module and ZFS build
derivations match the old receipts, while the OS toplevels and retained
Nixpkgs source path change. No kernel compilation or guest run was part
of these quick checks. The verification owner confirmed both normal mode
graphs and four fixture evaluations with builders and IFD disabled. The
17 retained kernel, module, config, ZFS and tool roles have a 155-path
local recursive graph matching the tested basis by path, NAR hash, size
and references. All seven evaluated guest kernel and initrd paths and
the fixture scripts match. Their systems and squashfs are new, and the
pinned runner now starts with `1kqjr58h`. The expected first-push livepatch
plan has three retained sets, 44 rows, zero affected rows and the same nine
producer and target identities as current staging. Signed payloads, the
actual discovery plan and guest boot identities still need verification.
The [verification comparison](artifacts/package-v-076f9fd8/final-evaluation.json)
has SHA-256 `2f7402df169fb811872c3c51191511942c706f354c45967303aea34e85017bdc`.

This is high risk because the product is the OS host kernel and its ZFS ABI.
Require the general, architecture and repetition, scope and proportionality,
and risk and compatibility lanes from retained reviewer0 using the saved
settings. The full committed range and quick verification must be available
before assigning review and before new long verification begins.

## Review packet for the 26.11 Nixpkgs correction

See the [correction design](design.md#correction-after-integration--sole-612122-build-on-os-nixpkgs),
[plan](plan.md), [status and quick results](state.md), and
[verification plan](verification.md). The user wants the vpsAdminOS root
system Nixpkgs pin for newly authored builds, and directed replacement of the
original undeployed 6.12.122 construction. The final current catalog must
enumerate 6.12.122 once, with built-in and external ZFS matrix rows.

The vpsAdminOS worktree is `worktrees/2026-12-14-vpsadminos-kernel-update/vpsadminos`.
The independently reviewed range was
`a8d9592a713ed5a23a6330a79cf4991d75a76a43..f81916cf03a5316962d0d1f32b15446610378f4d`,
base tree `0af696da1a6ae8e9ba60f6ca1eac42fc8e468708`, final tree
`0e628d8dd2a681410d8e83680c155eaea596deff`. It contains:

1. `4727cca7fe0a5cc0b61709c176c3ab9556477632`, the sole catalog replacement,
   v2 recipe environment and policy, exact forward checker rule and tests, and
   the nested recipe path in the existing advisory workflow.
2. `f81916cf03a5316962d0d1f32b15446610378f4d`, the repeatable lock-pin procedure
   in `docs/os/kernel-updates.md` and the routing/check in `skills/update-kernel/SKILL.md`.

The first commit keeps the matched catalog, recipe and checker in one atomic
transition. The second is independently meaningful authoring guidance. There
are no obsolete intermediate pins, repeated update streams, or persisted-state
migrations. The whole old Linux range remains the reviewed
`d55bde4653692400e0cbb40c5400b295da34bf82..94dbb72c4b3a0c0dff5062e710206b688087d0ad`,
tree `55cbc2f6b84b872a82545a48f85d1d76489bddfe`, published on the dated ref and
`vpsadminos-6.12.122`. Kernel version, source archive and NLM fix, paired ZFS,
OS lock and other build definitions retain their approved identities. The
sole new recipe uses root Nixpkgs `ff8c1669a92f2e940794464130164ea73ed8c9a6`
and the locked unpacked hash. The documented workflow keeps already-authored
and restored builds immutable. The earlier signed and runtime results describe
the previous, undeployed 6.12.122 construction. Only current-head build and
runtime evidence can qualify this replacement.

Quick gates passed: C1 Nixfmt, signed Overcommit and messages, exact staged
and committed catalog checks, 12 checker cases, ZFS parity sentinel, offline
evaluations for both modes and selected inputs, override and binding checks,
build-1 alias and inventory checks, and a one-path workflow comparison.
Authoring checks passed for the lock expression and rejection cases, prefetch
and NAR equality, QEMU metadata, 11 shell examples, links, skill validation,
MkDocs and hooks. The runbook owns the maintainer procedure in the existing
kernel developer navigation and the skill links to it; this session owns the
replacement rationale and run evidence. No rollout is in scope. Review risk
is high because the native build toolchain, kernel/module ABI, and ZFS
provider change; apply all four lanes with retained independent reviewer0.

Reviewer0 found no Blocking or Important issues. The one Advisory was to reuse
an existing compatible immutable recipe before adding a new one. The lead
accepted the one-hunk clarification in the amended documentation commit
`18d845fab51c746aa24f446d234ab29aca1e22bd`, tree
`35eb3210542a1adc4d342030c9494f73d43aff6e`. This is the published candidate for
exact-head builds and guest verification. Both commits remain in order, and C1
is byte-identical to the reviewed commit.

## Original kernel update review packet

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
