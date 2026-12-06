# 2026-12-06-github-runner-configuration

## Goal

add gh-runner5 to vpsadminos-org-configuration. vps id 31016, ipv4 172.16.4.41. add it also to dns. use config liek for other runners. I will deploy it myself. tell me what secrets to upload/where.

## Affected repositories

- `vpsadminos-org-configuration`: runner inventory, host configuration and DNS
  if owned here; architect will confirm DNS ownership before implementation.

## Approach

Follow existing runners for `gh-runner5`, VPS ID `31016`, IPv4
`172.16.4.41`. Architect owns bounded investigation and the implementation
brief; one implementer owns the additive changes, checks, commits and evidence.
Run independent final review after intended commits and quick checks.

## Decisions

- User deploys personally. No deployment, secret upload or default-branch
  integration is authorized.
- Publish feature branches; keep the session active pending integration approval.
- Reuse existing runner conventions without changing shared runner behavior.

## Compatibility and deployment

Additive host/DNS configuration; no intended API or persisted-state migration.
Confirm network and secret conventions against neighboring runners. Record
precise secret destinations and any bootstrap prerequisites for the operator.

## Documentation

Readers: the operator deploying the new runner and future maintainers. Existing
configuration is the reference; session handoff records individual bootstrap
steps and secret paths, never credential values.

## Testing plan

Use repository Nix environment and mandatory hooks. Check formatting/syntax,
runner metadata and DNS evaluation with established commands. Avoid full system
builds unless evidence requires them; no deployment verification is claimed.
