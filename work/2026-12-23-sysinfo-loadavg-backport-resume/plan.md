# Stable container `sysinfo()` load averages and kernel-update tooling

## Goal and scope

Finish the 6.12 stable `sysinfo()` correction and the vpsAdminOS source tooling for opt-in 6.12.123 build 2. Carry forward the three existing livepatch candidates (6.12.122.1, 6.12.113.8, 6.12.120.2) without changing their predecessor stacks or claiming production compatibility without evidence. Linux source and vpsAdminOS are the only project repositories in scope. The cache access rollout and org configuration integration are complete and will not be repeated.

## Approach

1. Reconcile the saved Linux source and archive with the saved OS chain and current locally available staging. Keep the saved work and private handoffs untouched; use new local branches and owned worktrees from exact revisions.
2. Transfer the livepatch chain linearly and compare payloads, configurations and qualification matrices before proceeding. Reuse the saved wrapper and consumer docs; implement the v3 fixed-output source recipe and the exact opt-in catalog pin.
3. Run focused quick checks on committed heads, then independent final review. Qualify explicit build-2 boots and the eligible livepatch targets in isolation as capacity and exact evidence allow.

## Compatibility boundaries

Preserve host behavior, native/compat ABI and `/proc/loadavg` policy, old source/build identities and defaults, both ZFS modes, and livepatch eligibility restrictions. No changes to 6.18, 6.12.48, production kernels, version refs, publication, uploads, defaults, deployment or integration in this work window. Existing releases are rollback paths; test candidate removal only in isolation. No persistent data migration is intended.

## Documentation and checks

The architect owns the successor design brief. Kernel update, binary-cache and maintainer skill docs should describe only their durable supported procedures. Keep private source receipts, local staging evidence and unpublished recovery artifacts off Git. Compare build 1/default/effective producer identities and prove both build-2 modes consume the same verified flat source path. Bind runtime assertions to the artifact that actually booted, and distinguish candidate behavior from old-stack compatibility.
