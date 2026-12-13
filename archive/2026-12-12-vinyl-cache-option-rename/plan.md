# Vinyl Cache option rename

Rename the vpsAdmin NixOS module and public options to match the Vinyl Cache
name in Nixpkgs 26.11. Update the development integration and production
configuration that consume them.

## Repositories and approach

- vpsAdmin owns the public module and options. Start from master, which includes
  the earlier 26.11 compatibility changes.
- The vpsFree.cz development-cluster extension owns the cache override. It
  supports vpsAdmin sources selected by a session as well as its packaged pin.
- Update the cache-facing vpsAdmin deployment configuration in
  vpsfree-cz-configuration. The separate 26.11 upgrade has now merged at
  `c13c4d0345efc887df7c59ddab43343b1ca10c33`, the tested configuration base.
  Pin the reviewed vpsAdmin head and use the new option in this initiative's
  feature branch.

## Compatibility and delivery

The vpsAdmin module already requires NixOS 26.11. It will keep the old
`vpsadmin.varnish` option as an alias so existing source keeps evaluating on
that NixOS release. The development-cluster module uses the option declared
by its selected vpsAdmin input and keeps its default pin. The production
configuration uses the new option with an exact vpsAdmin service pin and
preserves the daemon and socket ownership settings from the separate 26.11
upgrade. Publish reviewed feature branches and record their verification and
integration order.

## Documentation and verification

The architect owns the [design and verification brief](design.md). Keep any
persistent module compatibility guidance with its owner and individual pin,
verification and rollout evidence with [session state](state.md). Check the
actual NixOS option namespaces and both development and deployment consumers at
their applicable pins. Use focused quick checks before independent review and
run any longer acceptance checks justified by the service transition.
