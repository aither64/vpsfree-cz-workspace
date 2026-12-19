# vpsAdminOS stable kernel 6.12.123

## Goal and scope

Update the vpsAdminOS stable selector to exactly Linux 6.12.123 and merge into
its default branch `staging` only after verification. User request received
2026-12-19: “update vpsadminos stable kernel to 6.12.123. merge it when verified.”
No deployment, downstream fleet configuration changes, or unstable selector changes.

## Approach

Use the vpsAdminOS `update-kernel` workflow. Establish the exact upstream tag,
current stable pin, and downstream patch inventory. If a source port is needed,
prepare it in `vpsfreecz/linux` and publish only to the prescribed version ref
after review and qualification; do not merge Linux into any base branch. Add
the immutable vpsAdminOS catalog entry and move only the stable selector. Architect
owns the design and verification brief in [design.md](design.md).

## Compatibility and recovery

Retain existing catalog versions and builds. Verify the selected kernel and
paired ZFS in both required modes; keep old boot/livepatch generations available.
No on-disk, API, or coordinated fleet change is planned. Production boot and
rolling upgrade actions are outside this request.

## Verification and delivery

Record exact source and OS revisions and archive hashes, patch accounting,
quick checks, independent final review, and recipe/CI/build/boot qualification
required by the project runbook. Merge only after fresh baseline, final head,
and publication checks. Keep release-specific evidence here rather than adding
product documentation for a routine selector bump.
