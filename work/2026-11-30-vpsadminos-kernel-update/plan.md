# 2026-11-30-vpsadminos-kernel-update

## Goal

update vpsadminos stable kernel to 6.12.120

## Affected repositories

- vpsadminos: stable kernel catalog and related release metadata required by its
  kernel update procedure.
- linux: downstream 6.12.120 kernel source, if required by that procedure.

## Approach

Architect0 owns the bounded process/lineage investigation and design brief.
Implementer0 will own the complete update, source publication, quick checks,
commits and review evidence after the brief is accepted. Use the retained
reviewer for any required independent final review, then required longer checks.
Publish feature branches; do not integrate defaults or deploy without approval.

## Decisions

- Scope is the stable kernel update to 6.12.120, preserving downstream patches.
- One implementer is sufficient; other implementers remain unassigned.

## Compatibility and deployment

Remain on the stable 6.12 series. Preserve existing kernel options and downstream
interfaces. Architect verifies patch compatibility and recovery requirements.
No production deployment or configuration pin update is requested.

## Documentation

Maintainers use the existing vpsAdminOS kernel update guide. Keep exact revisions,
validation and publication receipts in this session. Change project docs only
if the update changes a lasting contract or reveals an incorrect procedure.

## Testing plan

Follow repository kernel-update instructions. Establish quick source/catalog
checks first; review complete committed history before required long checks.
Use the monitor skill for long or uncertain verification. Record limits clearly.
