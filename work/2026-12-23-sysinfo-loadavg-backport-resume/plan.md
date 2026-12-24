# Stable container `sysinfo()` load averages and kernel-update tooling

## Goal and scope

Finish the 6.12 stable `sysinfo()` correction and the vpsAdminOS source tooling. Replace the unused original 6.12.123 build with the patched build. Carry forward the three existing livepatch candidates (6.12.122.1, 6.12.113.8, 6.12.120.2) without changing their predecessor stacks or claiming production compatibility without evidence. Linux source and vpsAdminOS are the only project repositories in scope. The cache access rollout and org configuration integration are complete and will not be repeated.

## Approach

1. Reconcile the saved Linux source and archive with the saved OS chain and current locally available staging. Keep the saved work and private handoffs untouched; use new local branches and owned worktrees from exact revisions.
2. Transfer the livepatch chain linearly and compare payloads, configurations and qualification matrices. Register only the patched 6.12.123 build. Do not rely on GitHub's generated archive for initial source preparation. The chosen §T replacement uses stock `fetchgit` with the exact reviewed local Git objects and one deterministic normal tar derivation, retaining existing archive consumers and unchanged older recipes. Prepare and independently verify the cached output before CI; retain the Git objects for recovery. Public Git remains a normal fallback on a double miss. Separate publication approval is still needed. Drop the unpublished cache-only v3 experiment. Document the ordinary update path.
3. Run the affected quick checks on committed heads and get independent final review. Produce the exact kernel and three module artifacts, then run a focused isolated runtime smoke. Record smoke separately from full qualification.
4. Put the existing `kernel/loadavg` VM regression in ordinary CI, with normal
   guest livepatch configuration. Stable .123 and explicit unstable .49 have
   the native fix; older supported container kernels need their matching
   livepatch stacks. Add the optional per-script `whenKernel` predicate to
   select tests using configured guest kernel versions and Nix version
   comparisons. Exclude only 6.12.48 (non-container backup host); no .48
   backport. Verify ordinary and captured discovery, boot inputs and runner
   selection on committed changes; leave historical qualification unchanged.

## Compatibility boundaries

Preserve host behavior, native/compat ABI and `/proc/loadavg` policy, both ZFS modes, the shipped kernel and rollback identities, and livepatch eligibility restrictions. Matching configured livepatches load at boot by default; switch behavior is unchanged. The unused original 6.12.123 registration is the only superseded build. Do not change the 6.18 or 6.12.48 kernels, production or published kernel version refs. User authorized the OS feature branch push to test workflows; exact candidate source cache publication requires separate approval. No Linux ref publication, deployment or integration. Test candidate removal only in isolation. No persistent data migration is intended.

## Documentation and checks

The architect owns the successor design brief. Give future kernel maintainers a command-first procedure in the existing update guide and skill. Keep private source receipts, local staging evidence and unpublished recovery artifacts off Git. Check the sole 6.12.123 selection, prove both ZFS modes consume the verified flat source path, and compare retained producer identities. Bind runtime assertions to the artifact that actually booted, and distinguish candidate behavior from old-stack compatibility.
