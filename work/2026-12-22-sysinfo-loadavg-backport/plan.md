# 2026-12-22-sysinfo-loadavg-backport

## Goal

Make vpsAdminOS containers see container load averages, not host load averages,
through `sysinfo()`. Reassess the 6.18 implementation and correct the stable
backport as needed. Do not change 6.18; a vpsAdminOS issue is optional if a
specific defect is confirmed.

## Affected repositories

Linux for the stable source and vpsAdminOS for kernel build metadata, livepatch
packages, and applicable tests. Production inventory is a read-only input;
production configuration and rollout are out of scope.

## Approach

Identify exact source and build ancestry; trace container and host syscall paths.
Build a new 6.12.123 revision. Build livepatches only against exact older releases
verified in the `vpsadmin.vpsfree.cz` cluster, excluding 6.12.48. Establish any
existing patch prerequisites from the package/runtime contract before building.

## Decisions

Do not substitute a configured package list for actual running releases. Do not
force-push a released ref or apply patches to production.

## Compatibility and deployment

Preserve host behavior and the `sysinfo` ABI. Identify native and compat callers,
the fallback when container data is unavailable, and the behavior of overlapping
livepatches. A rolling deployment must support exact per-kernel artifact selection;
turning a livepatch off or booting an earlier build restores prior behavior.

## Documentation

Use the session design and build/verification evidence for one-off decisions;
update owning product documentation only if it has a lasting contract gap.

## Testing plan

Run quick source, metadata, and exact-patch applicability checks before independent
review. Then build the 6.12.123 kernel and confirmed livepatch targets and verify
host/container behavior, livepatch enable/disable, and relevant ABI paths on
isolated test systems. Record precise artifact identity, checks, and any gaps.
