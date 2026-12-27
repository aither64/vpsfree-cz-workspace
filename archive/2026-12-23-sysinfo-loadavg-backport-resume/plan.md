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
   comparisons. Require 6.12.113 or newer, inclusive because .113 has the
   sysinfo livepatch. No backport for the .48 backup host. Verify ordinary
   and captured discovery, boot inputs and runner
   selection on committed changes; leave historical qualification unchanged.
5. Close the exact published head's verification gaps. Keep the successful
   kernel builds and exact runtime receipts; do not rebuild or rerun those
   merely because aggregate jobs failed. Diagnose the failed native and
   ordinary jobs from the retained evidence, and separate controlled checks
   from the older livepatch campaign's required receipt closure. Resolve the
   remaining failures without masking them. Do not equate dedicated
   loadavg evidence with ordinary suite success or integration readiness.
6. Deliver the requested split (generic `whenKernel`, then loadavg adoption),
   and the ordinary matrix change (`fail-fast: false`, no parallelism cap,
   isolated retained diagnostics). Use one complete comparison against staging
   for CI, not an incremental push that would omit affected ordinary targets.
   Reconcile existing failure evidence, pass final quick checks and full review
   first. Keep both dedicated qualification and ordinary regression meaningful;
   unrelated transient failures may be distinguished only on evidence.

7. Per the December 26 user direction, use the test runner's bounded command
   default rather than ad hoc per-command timeouts for the four RTNL fixture
   invocations. Preserve actual performance, capture and accounting checks.
   Verify the separate fix with real native CI alongside the refreshed series.

8. Add shared guidance for writing and reviewing test timeouts to the
   always-applied general lane in `vpsfreecz/dev-workspace` (local
   `vpsfree-dev-workspace`). This is a separate documentation deliverable,
   not a generic runtime change or a new numerical time limit. No pin,
   installation, or default-branch integration of that extension authorized.

## Compatibility boundaries

Preserve host behavior, native/compat ABI and `/proc/loadavg` policy, both ZFS modes, the shipped kernel and rollback identities, and livepatch eligibility restrictions. Matching configured livepatches load at boot by default; switch behavior is unchanged. The unused original 6.12.123 registration is the only superseded build. Do not change the 6.18 or 6.12.48 kernels, production or published kernel version refs. The user authorized the OS feature branch push to test workflows; the one signed candidate source publication is complete. Merge permission is conditional on verification (December 25, 21:46 UTC, input 16197). This is not permission to move existing Linux refs, publish a version ref, deploy, or integrate other repositories. Preserve the existing version branch and confirm the exact later version ref before any OS integration. Test candidate removal only in isolation. No persistent data migration is intended.

## Documentation and checks

The architect owns the successor design brief. Give future kernel maintainers a command-first procedure in the existing update guide and skill. Keep private source receipts, local staging evidence and unpublished recovery artifacts off Git. Check the sole 6.12.123 selection, prove both ZFS modes consume the verified flat source path, and compare retained producer identities. Bind runtime assertions to the artifact that actually booted, and distinguish candidate behavior from old-stack compatibility.
