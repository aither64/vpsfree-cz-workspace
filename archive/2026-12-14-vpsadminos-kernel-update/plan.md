# vpsAdminOS stable kernel 6.12.122

## Linux source ownership correction

After the 26.11 correction merged, the user directed us to move the GCC 16
plugin fix into `vpsfreecz/linux` and replace the 6.12.122 package again.
Carry the reviewed upstream backport in a later published Linux revision.
Pin its full commit and archive-byte hash in vpsAdminOS, and remove the
redundant private OS patch. Retain the NFSv3 compatibility fix, STACKLEAK,
the paired ZFS build and the system Nixpkgs requirement.
Update the kernel runbook and update skill to put future source fixes and
toolchain backports in Linux history, including after an initial source
release. Preserve the package patch mechanism for package construction.

Keep the existing published refs, OS history and prior build evidence.
Keep the corrected 6.12.122 build as the sole current selectable build
and preserve other kernel versions. Establish the compatibility boundary
of replacing the currently published build before making the catalog
transition. Independently review the complete new Linux and OS ranges,
verify the effective source and rebuilt product, and integrate the exact
verified result under the normal staging approval rules.

## Nixpkgs correction

After the original update merged, the user directed that the stable kernel use
the Nixpkgs revision already used by vpsAdminOS and that the kernel-update process
be corrected. Select a new immutable build of the published 6.12.122 source that
uses the default branch's locked root system Nixpkgs revision and tree hash.
Retire the original 6.12.122 build from the current catalog and kernel matrix.
The user confirmed that build was never deployed, so the change requires no
transition from it and keeps only the 26.11-backed build selectable for 6.12.122.
Keep the published Linux source and NFSv3 compatibility fix. Keep the stable
and unstable kernel version choices and the userspace flake lock as inputs.
Document the source of the pin for future new builds. The architect's
[design](design.md) defines the selection, compatibility and rollout boundaries.
Verify both ZFS modes and relevant guest behavior with the new kernel build
inputs before integration under the normal approval rules.

## Original update

Update the stable selection from 6.12.121 to 6.12.122. The request
“update vpsadminos stable kernel to 6.12.122. merge when verified.”
authorizes fast-forward integration into the vpsadminos default branch,
`staging`, after verification. Linux delivery uses its exact version branch.

## Approach

Use the repository's kernel update process. Start from the packaged
6.12.121 downstream head and authoritative upstream tags. Account for the
whole downstream stack and package patches. Add an immutable 6.12.122 build
entry with its exact Linux archive-byte hash and update the stable selector.
Retain existing catalog versions and keep the unstable selection at 6.18.49.

## Compatibility and recovery

Check Linux/ZFS pairing and module build and runtime compatibility in both
ZFS modes. Keep the prior kernel and OS generations available for rollback.
The scope covers the Linux source and vpsAdminOS catalog. Production
configuration, deployment and numbered livepatch releases are outside scope.

## Verification

Record the source correspondence, catalog and exact package identities,
companion package checks and hooks. Obtain independent review of the
complete final history before long verification. Build the target closures
and select focused VM coverage to prove the new stable kernel actually boots.
Record exact revisions and results in this session. The existing kernel
update runbook owns the durable process.
