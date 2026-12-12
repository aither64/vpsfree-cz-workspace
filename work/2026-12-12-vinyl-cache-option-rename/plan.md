# Vinyl Cache option rename

Rename the vpsAdmin NixOS module and public options to match the Vinyl Cache
name in Nixpkgs 26.11. Update the development integration and production
configuration that consume them.

## Repositories and approach

- vpsAdmin owns the public module and options. Start from master, which includes
  the earlier 26.11 compatibility changes.
- Identify whether the vpsFree.cz development-cluster extension, generic
  dev-workspace, or workspace composition owns each affected development input.
- Update the cache-facing vpsAdmin deployment configuration in
  vpsfree-cz-configuration. The 26.11 configuration upgrade is still in
  progress in `2026-12-01-vpsadminos-nixpkgs-2611`. Use its branch as reference
  and keep the cache change in this initiative's branch.

## Compatibility and delivery

Determine the exact pins and whether the same module needs to support both
Nixpkgs generations. Preserve cache behavior, deployed configuration,
service ordering and upgrade/rollback expectations across affected consumers.
This change is scoped to NixOS configuration. Assess any unexpected effects
on stored data, programs, or protocols before proceeding. Publish reviewed
feature branches and document their integration order and rollout boundaries.

## Documentation and verification

The architect owns the [design and verification brief](design.md). Keep any
persistent module compatibility guidance with its owner and individual pin,
verification and rollout evidence with [session state](state.md). Check the
actual NixOS option namespaces and both development and deployment consumers at
their applicable pins. Use focused quick checks before independent review and
run any longer acceptance checks justified by the service transition.
