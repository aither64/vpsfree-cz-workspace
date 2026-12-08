# 2026-12-08-runner-livepatch-repurpose

## Goal

gh-runner5 is too slow. i've shut it down now. i'd like to repurpose it so that it would be used only for livepatch qualifications, like the amd runner. those jobs are shorter. do we need to recreate it with the right tags, or what needs to be done?

## Affected repositories

- `vpsadminos-org-configuration`: gh-runner5 NixOS runner service settings.
- `vpsadminos`: existing livepatch qualification selectors, reference only.
- `vpsfree-cz-configuration`: container inventory, reference only; container
  recreation is unnecessary.

## Approach

- Compare gh-runner5 with the existing AMD qualification runner using configuration,
  workflow selectors and read-only GitHub registration evidence.
- Answer whether the machine must be recreated and identify the minimum safe
  relabel/reconfiguration sequence. Keep the user-stopped machine offline during
  investigation; do not activate or mutate runner registration in this phase.

## Decisions

- Proposed minimum change: gh-runner5 uses `noDefaultLabels = true` and
  `extraLabels = [ "intel-kvm" ]`. Keep its existing name/group/shared settings.
- AMD runners use `amd-livepatch`; Intel qualification already selects
  `intel-kvm`. Adding a label without removing default labels leaves general
  `self-hosted` jobs eligible.
- Rebuild/activate the NixOS service configuration and replace its GitHub runner
  registration. Do not recreate the VPS/container.

## Compatibility and deployment

## Documentation

- Intended reader: operator repurposing the runner. Keep investigation evidence
  and proposed steps in this session's design and state records.

## Testing plan

- Read-only comparison of runner labels and workflow routing; no build, workload
  dispatch or deployment is needed to answer the initial question.
