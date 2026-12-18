# Forced stop with NFS clients

Prevent forced restarts from leaving a running container with terminally cancelled NFS after a freezer timeout. Keep LXC in charge of termination, cancel first and preserve normal shutdown behavior. Prioritize fast oomd action without increasing timeouts.

Only vpsadminos is affected. Use the existing kernel shutdown_tree contract, preserve older controls and avoid new persisted state. Roll out and revert with ordinary osctld userland updates. No deployment or integration is requested. Keep records free of customer and host details.

Update the container administration and oomd references for operators. Verify with focused Ruby specs, checks, independent review and the existing VM cancellation coverage where available. Include blocked NFS, isolation, failed termination and successful restart.

## Legacy integration coverage

The stable VM requires both namespace controls, so exercise a retained kernel with only per-filesystem cancellation. Add a focused CI case under its existing release registration and a short pointer in docs/os/testing.md. Keep the stable suite intact. No daemon or kernel change for this follow-up.

The user also wants integration coverage for the original timeout. Extend the stable NFS cancellation VM with a task that remains unfrozen until termination. Exercise the real forced stop, then remount and verify I/O. Preserve existing suite coverage and protocol order.
