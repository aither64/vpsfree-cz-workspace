# Update Adminer on int.utils

Update the custom English standalone script in vpsfree-cz-configuration,
cluster/cz.vpsfree/containers/int.utils/config.nix. The user also asked
whether the source is nixpkgs. The current pin is a GitHub release fetched
with pkgs.fetchurl. No channel update or change to pkgs.adminer is needed.

## Bounded implementation and verification brief

The lead owns this two-value edit. Keep the GitHub URL template, English
multi-database build, both paths, nginx, PHP-FPM, user and firewall unchanged.
Use the latest stable upstream version and the SHA-256 of those exact bytes.
Check upstream metadata, the actual artifact, PHP syntax and an unauthenticated
login page, Nix syntax and formatting, and the final one-commit diff and hooks.
Obtain a whole-branch history review before the targeted confctl build of
cz.vpsfree/containers/int.utils. Check publication and any branch CI.

## Compatibility and deployment

This only replaces the PHP client. No site schema, persistent data format,
API, service protocol, module option, generated client, or deployment ordering
change is planned. Check upstream PHP requirements across the major upgrade.
No other service needs a coordinated rollout. Existing sessions may need a
fresh login. Restore the previous system generation or the old pin for rollback.
No production deployment or master integration was requested.

The pin is maintained in the host config. Keep verification and release
evidence for maintainers in state.md. The README and operations index describe
the same workflow and contain no Adminer-specific version instructions.
