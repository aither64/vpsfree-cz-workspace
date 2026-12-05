# What 6.12.48.1 revision 2 actually changes (package D)

At OS anchor `0b63ba353659632a98efa9b8e1e6722cd8718c81`, this is one additive
livepatch module with **two product fixes**: container affinity and NFS SEQUENCE
reply bounds. The affinity change is carried forward from the retired payload;
it is not documented as an artificial qualification perturbation. The lead's
statement that the payload also patches `sched_setaffinity` is correct, but
needs that context. This is neither an NFS-only patch nor an upgrade carrying
all intervening Linux stable fixes.

## The two semantic replacements

The exact [batch declaration](https://github.com/vpsfreecz/vpsadminos/blob/0b63ba353659632a98efa9b8e1e6722cd8718c81/os/livepatches/batches/6.12.48/1/default.nix#L4)
declares release `6.12.48.1`, payload revision 2, native 6.12.48 predecessor,
`mode="additive"`. Its complete semantic function list is:

| Function replaced | Actual change | Rationale and provenance |
| --- | --- | --- |
| `vmlinux:sched_setaffinity@0` | In the existing container cgroup-namespace path, replace the requirement that the requested mask be a subset of the fake visible mask with their intersection. Reject an empty intersection with `EINVAL`; otherwise store the intersected fake affinity mask. Ownership/capability checks and the host/init-cgroup path remain unchanged. | Container applications can request broad masks containing both visible and host-only CPU numbers. Preserve the allowed portion instead of rejecting the whole request. Downstream correction, no CVE; only the scheduler hunk from `vpsfreecz/linux@06feea8560f4b313760167389be811b4092bcf99`. |
| `nfsd:nfsd4_sequence@0` | Check authentication slack and space for the fixed SEQUENCE result, plus a following operation's error when needed, before restricting the reply buffer or accepting a session slot. Return the existing too-small-reply error through `out_put_session` when it does not fit. | Prevent the undersized NFSv4 SEQUENCE reply from being treated as success and overrunning the slot reply cache (`CVE-2026-99362`). Stable `1a5a227bca6a8a9f9d31230697aeb84c62a21da6`, mainline `35ff1a7a7e3835c3e974bc5c45d335897564ceae`. |

For example, with container-visible CPUs `{0,1}`, a request for `{0,1,2,3}`
previously returned `EINVAL`; the fix records `{0,1}`. A request for `{2,3}`
still returns `EINVAL`. It does not grant access to host-only CPUs or alter
the underlying CPU-virtualization implementation outside this function.

Exact sources and metadata:

- [Affinity patch](https://github.com/vpsfreecz/vpsadminos/blob/0b63ba353659632a98efa9b8e1e6722cd8718c81/os/livepatches/batches/6.12.48/1/patches/container-affinity-visible-mask-intersection.patch)
  and [fix record](https://github.com/vpsfreecz/vpsadminos/blob/0b63ba353659632a98efa9b8e1e6722cd8718c81/os/livepatches/batches/6.12.48/1/fixes/container-affinity-visible-mask-intersection.nix).
- [NFS patch and failure explanation](https://github.com/vpsfreecz/vpsadminos/blob/0b63ba353659632a98efa9b8e1e6722cd8718c81/os/livepatches/batches/6.12.48/1/patches/nfsd-sequence-reply-preflight.patch)
  and [fix record](https://github.com/vpsfreecz/vpsadminos/blob/0b63ba353659632a98efa9b8e1e6722cd8718c81/os/livepatches/batches/6.12.48/1/fixes/nfsd-sequence-reply-preflight.nix).

## Why affinity was included

The introducing OS [commit `41a4da88a7ca837a1e2d1bcc0692585331990c5c`](https://github.com/vpsfreecz/vpsadminos/commit/41a4da88a7ca837a1e2d1bcc0692585331990c5c)
explicitly says:

> Add numbered release 6.12.48.1 for CVE-2026-99362 and carry forward
> the container-visible CPU affinity correction from the retired payload.

The exact [release documentation](https://github.com/vpsfreecz/vpsadminos/blob/0b63ba353659632a98efa9b8e1e6722cd8718c81/docs/os/livepatches/6.12.48.md#L58)
identifies that correction as intended container behavior and says only the
`sched_setaffinity()` intersection change is imported. The downstream
[source-owner commit](https://github.com/vpsfreecz/linux/commit/06feea8560f4b313760167389be811b4092bcf99)
likewise describes intersecting broad requests with the fake mask while
rejecting an empty result. That larger owner contains CPU-view, cgroup and
other changes; those are not silently included in this livepatch.

The retired `bp-6.12.48-6.12.89-cumulative` patch immediately before the
introducing OS commit contained the same scheduler intersection hunk, plus
its old uname callbacks. The numbered release replaces that packaging with the
two selected fixes and the current shared framework. The historical payload's
name is not evidence that the new module includes every 6.12.49–6.12.89 fix.

**Established intent:** preserve a real downstream container behavior correction
while adding the independent NFS security fix. Both fix records declare no
prerequisites. There is no source dependency requiring affinity to implement
the NFS correction. The source does not establish a prior production deployment
or a specific incident that originally motivated the affinity fix; do not infer
either from its inclusion. The release page says rollout is unavailable/pending
at the anchor. Its ordinary container-runtime tests are expected to cover broad
affinity requests; that is regression coverage of the product fix, not evidence
that the patch was introduced merely to make a transition harder.

## One module, with shared release plumbing

[series.nix](https://github.com/vpsfreecz/vpsadminos/blob/0b63ba353659632a98efa9b8e1e6722cd8718c81/os/livepatches/batches/6.12.48/1/series.nix)
selects exactly those two semantic patches. The
[producer](https://github.com/vpsfreecz/vpsadminos/blob/0b63ba353659632a98efa9b8e1e6722cd8718c81/os/packages/livepatch-module/default.nix#L262)
passes both, followed by the shared release-framework patch, to one
`kpatch-build --non-replace -n <module>` invocation. Thus the user loads one
`.ko` combining the affinity and NFS replacements; they are not separately
enabled members in this set.

The [shared framework](https://github.com/vpsfreecz/vpsadminos/blob/0b63ba353659632a98efa9b8e1e6722cd8718c81/os/livepatches/framework/release-level.patch)
adds release-state helpers in `kernel/bpf/core.c`, without replacing a BPF
function. For this release its pre-patch callback requires native `6.12.48`
and the expected predecessor state, refusing a mismatch with `-ESTALE`.
Post-patch publishes `6.12.48.1`; post-unpatch restores `6.12.48`, under
`uts_sem` and with release-change notification. It adds three callbacks
(`vpsadminos_uname_level_p1_pre_patch`, `_post_patch`, `_post_unpatch`), helper
functions with suffixes `_release_matches`, `_predecessor_matches` and `_publish`,
and one framework state (`0x48573a1786d6fe85`, version 1).

These are livepatch/release-label infrastructure, not additional independent
kernel bug fixes. The batch's empty semantic `callbacks`/`states` lists do not
mean the assembled module has no shared framework callbacks/state. Likewise,
targets `vmlinux`, `nfsd.ko` and `auth_rpcgss.ko` do not mean three replaced
functions: `auth_rpcgss` is needed as a symbol provider and has no replacement.
The older standalone `os/livepatches/uname.patch` is not selected by this
numbered producer; its legacy callbacks must not be added to this inventory.

The existing module from A's exact capture is locally available at
`/nix/store/bk01k14p6nhk4s26nrh9bl2cnvciivwv-lp_61248_1_087083a347eb-2`.
Read-only SHA-256 comparison matched the capture's module bytes
(`cd6d64c774e8f0b122d0ed157ab949d716122cd301e921be35c5cf7c3db4f27f`),
`inspection.json`, `manifest.json` and `closure.json`. The existing inspection
lists exactly the two replacements above, three framework callbacks, one
framework state, 20 imports and two relocation sections. Existing changed-object
evidence lists `kernel/sched/build_policy.o`, `fs/nfsd/nfs4state.o` and framework
carrier `kernel/bpf/core.o`; closure reports `matches:true`, `mismatches:{}`.
This verifies the selected existing inspection's identity, without rebuilding,
rerunning inspection or independently reverse-engineering the binary.

## What this says about the older base kernel

The payload is narrowly selected; it cannot be assumed to fix every defect in
the older 6.12.48 base. The release documentation specifically identifies the
NFS correction as native in 6.12.117 and separately lists missing old-target
kernel/ZFS test prerequisites. These facts do not form an inventory of all
old-kernel defects. Unrelated bugs corrected later remain plausible, but neither
kernel age nor these two patch hunks identifies the current RSS-warning cause
or establishes that a newer kernel fixes it. [Package C](shutdown-accounting.md)
retains that diagnosis and its unknown attribution; D adds no new kernel claim.

Investigation only. Identity and retained roster were verified again; unchanged
guidance was reused. No builds, evaluation, tests, reruns, product edits or Git
mutations. Only this note was written. Inventory and recorded rationale satisfy
the package stopping condition; no further history or kernel investigation is
needed.
