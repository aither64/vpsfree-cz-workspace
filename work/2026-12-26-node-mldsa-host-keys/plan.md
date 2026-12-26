# Persistent SSH host keys for netbooted nodes

Provide a separate ML-DSA-44/Ed25519 host key for each vpsAdminOS node
on build.vpsfree.cz. Only vpsfree-cz-configuration needs edits. The user
authorizes tracking and implementation and says the build machine and nodes
are inaccessible. No production access or deployment.

## Scope and compatibility

- Extend the provisioner and add repeatable, targeted backfill and upload
  for existing nodes. Preserve RSA, Ed25519, template contents and ordinary
  upload behavior. Never import runtime keys from the nodes.
- Use the existing system.secretsDir, SquashFS and boot.postBootCommands
  path. Leave initrd keys alone. Both node channels and the build machine
  pin nixpkgs a70507a5 (26.11), with OpenSSH 10.6p2. No API or schema changes.
- Keep the build source readable to the Nix builders. Restrict key access
  on the node. Provide live activation with daemon validation and safe retries.
- Document for operators how to backfill, build fresh images, verify live
  and boot identities, handle older generations and recover from failure.
  Roll out on staging first, then production, including secondary PXE servers.
  Previously learned ephemeral fingerprints may change once.

## Verification and delivery

Use the repository development shell and hooks, disposable keys and local
fixtures, then independent change review. Publish the feature branch only.
Defer deployment and real boot verification to the operator. Record
implementation contracts and acceptance criteria in [design.md](design.md).
