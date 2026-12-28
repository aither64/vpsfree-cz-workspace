# Stage SSH keys ahead of the node upgrade

Allow the build operator to run the existing installer against a mixed fleet.
The earlier work is on master. Scope this follow-up to the installer, its
sandbox test and docs/operations/node-ssh-host-keys.md in vpsfree-cz-configuration.
No node or build machine access, deployment or new merge request.

Continue installing all locally validated pairs into both locations. A node
can lack the new HostKey entry or even the parser for that key. Report unused
keys and check live identities only where configured. Keep trust pinning,
conflict handling, permissions, atomic copies, reload checks and explicit
pruning. The new system can reuse the files at service start. Publish images
for persistence across boot. An older daemon can ignore the extra files.
No new flags, schemas, API, pins or coordination between node upgrades.

Check a pre-upgrade install, retry, conflict and later activation in the
existing node-secrets test. Run shell checks, review the complete change
independently and publish the feature branch.
