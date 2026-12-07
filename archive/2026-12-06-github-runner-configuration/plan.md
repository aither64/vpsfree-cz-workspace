# 2026-12-06-github-runner-configuration

## Goal

Current continuation (2026-12-07): add AMD-specific `gh-runner6`, VPS `31023`,
IPv4 `172.16.4.42`, hosted on user-confirmed `node23.prg`. Follow runner4's AMD
labels, use fresh-install stateVersion `26.05`, and add internal DNS and existing
unmanaged monitoring inventory. Preserve the completed runner5 changes below.

add gh-runner5 to vpsadminos-org-configuration. vps id 31016, ipv4 172.16.4.41. add it also to dns. use config liek for other runners. I will deploy it myself. tell me what secrets to upload/where.

## Affected repositories

- `vpsadminos-org-configuration`: runner inventory and host configuration.
- `vpsfree-cz-configuration`: `configs/internal-dns/zone.vpsadminos.org.`
  owns runner A records; add `gh-runner5.int` and increment the SOA serial.
  Add the runner's monitoring/VPS inventory using existing unmanaged host
  conventions, following the user's monitoring clarification. Add only its
  hosting-node data entry for existing Alertmanager inhibition logic.

## Approach

Follow existing runners for `gh-runner5`, VPS ID `31016`, IPv4
`172.16.4.41`. Architect owns bounded investigation and the implementation
brief; one implementer owns the additive changes, checks, commits and evidence.
Run independent final review after intended commits and quick checks.

## Decisions

- Runner6 continues the same two-repository runner-addition task and prior
  instruction to merge when done with quick verification. Keep the existing
  master integration scope. Later user instruction "dns deployed. you can deploy
  the runner yourself" authorizes runner6 deployment and focused verification;
  monitoring/alerter activation remains outside scope.
- Architect0 owns the runner6 brief; implementer0 owns the complete additive
  two-repository package. User supplied `node23.prg` for VPS 31023.
- User deploys personally. No deployment or secret upload is authorized.
- User later directed "merge it when done, just quick verification": integrate
  both affected configuration repositories into master after quick checks and
  mandatory independent review. No full builds or long integration tests.
- Reuse existing runner conventions without changing shared runner behavior.
- Follow generic `gh-runner3`; `gh-runner4` is specialized for AMD/livepatch.
- User corrected the inherited `system.stateVersion = "24.11"` after deployment:
  new runner must use `26.05`. Apply that narrow correction in org config;
  original copied stateVersion requirement in design.md is superseded by this
  explicit user requirement. No remote activation authorized.
- Org configuration has no supported container-ID field. User subsequently
  clarified monitoring ownership in vpsfree configuration: add VPS 31016 to
  its existing inventory schema there, with no unrelated fleet changes.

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
runner metadata, DNS and actual Prometheus/Alertmanager consumer configuration
evaluation with established commands. Authoritative VPS placement is required
for the Alertmanager node mapping. Avoid full system builds unless evidence
requires them; no deployment verification is claimed.
