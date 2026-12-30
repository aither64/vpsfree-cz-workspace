# Restore NFS hard mounts in containers

The user approved implementation and tracking on 30 December after a read-only investigation. Keep 6.12.48, 6.12.121 and 6.18.49 unchanged. No integration, cache write, deployment or activation was requested.

1. In linux, remove the forced-soft override from the current packaged 6.12.123 revision. Retain the load-average fix and cancellation. In vpsadminos, replace the unused stable build 1 with the same construction, updated source pin and an exact checker exception. Preserve rollback inputs.
2. Restore NFS outage recovery and integrity coverage, test explicit retry modes, and preserve the legacy native fallback.
3. Build additive 6.12.120.3 and 6.12.122.2 livepatches using the reviewed source change. Preserve loaded predecessor identities.
4. On 6.12.113, implement cancellation before changing retry policy. Require safe transition and removal of the stateful infrastructure for existing users. Keep forced soft if safety cannot be established.
5. Update the container administration and test references and livepatch target pages. Verify static checks and artifacts, independent review, VM and livepatch qualification. Publish development branches under the normal source/cache rules. Separate operator approval is needed for rollout.

No persistent format, API, ZFS feature or network protocol changes. Nodes may transition incrementally with cancellation-capable osctld. Existing mounts retain their options. Reversing the policy affects only future mounts. Cancellation can lose pending writes.
