# 2026-12-05-update-vpsfree-ipv6-config

## Goal

i'd like to replace ipv6 on mx2.vpsfree.cz.

remove: 2a03:3b40:100::1:95
add: 2a03:3b40:101:a9::1

the system already has the new IPv6. i want you to update it in vpsfree-cz-configuration, like DNS, etc. I'll deploy it and then we'll remove the old IPv6.

## Affected repositories

- `vpsfree-cz-configuration`, feature branch `2026-12-05-update-vpsfree-ipv6-config`.

## Approach

1. Architect inventories mx2 IPv6 references and records a bounded brief.
2. One implementer updates applicable DNS and related configuration, runs quick
   checks, commits, and supplies complete history and verification evidence.
3. Independent reviewer checks the committed change; publish the feature branch.
4. User deploys, verifies mail/DNS, and later removes the old host IPv6.

## Decisions

- Replace configuration references to `2a03:3b40:100::1:95` with
  `2a03:3b40:101:a9::1` where they identify mx2.
- User corrected the new IPv6 metadata prefix to `/64` in `module.nix` before
  integration; preserve the IPv4 prefix.
- Deployment remains user-owned. User later explicitly approved integrating this
  configuration branch into `master` with "merge it"; follow the short claimed
  fast-forward merge procedure.
- Preserve the host's old IPv6 until the user completes deployment and transition.

## Compatibility and deployment

- New address is already assigned, per the user. DNS caches and mail peers may
  continue using the old address during the transition; retain it operationally.
- Check forward/reverse DNS and any explicit mail/service references together.
- No schema or API changes intended. Rollback restores previous configuration
  while the old address remains present.

## Documentation

- Individual rollout and verification evidence belongs in these session records.
- Architect determines whether reusable repository documentation needs changes;
  a simple address replacement normally does not require new project prose.

## Testing plan

- Repository hooks, focused Nix/data validation, and stale-reference search.
- Independent final review after intended commits and quick checks.
- Avoid full system builds unless needed by changed modules or repository rules.
- Production deployment, live mail checks, and later address removal are user-owned.
