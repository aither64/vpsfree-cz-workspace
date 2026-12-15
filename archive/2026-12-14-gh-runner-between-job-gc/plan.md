# Collect unused Nix paths between GitHub Actions jobs

The user requested threshold-based GC on all six runners at 60% used space.
Replace the periodic timer. Preserve reuse below 60%, avoid interrupting jobs,
deploy gracefully and merge into master only after deployment and verification.

Only vpsfreecz/vpsadminos-org-configuration changes. All six hosts import
configs/gh-runner.nix. See [design](design.md) for ordering, recovery and
tests. The shared runner README will document operation for administrators.
No workflow changes, registration changes, new labels, deletion of retained
test data, changes to other machines or unrelated input updates.

1. Implement and test the startup check, cleanup and documentation together.
2. Publish the feature branch, review the entire change independently and
   build the six systems. Retain the previous generations for rollback.
3. Deploy one host at a time after a safe drain, starting on gh-runner1.
   Check the live units, journal, disk decisions and listener health.
4. After all six are verified, fast-forward master, verify remote ancestry
   and release reservations. Leave the session and feature ref available.
