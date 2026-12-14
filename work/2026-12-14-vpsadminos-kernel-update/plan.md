# vpsAdminOS stable kernel 6.12.122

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
