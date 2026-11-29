# 2026-11-29-backup-perex-removal

## Goal

when i look at vps backups in vpsadmin webui, it shows "Disable backups and remove local snapshots" in the perex. not sure if it isn't also in the react ui. i don't want it there. I'd say the whole perex is new there, remove it.

## Affected repositories

- vpsadmin (PHP WebUI); inspect the React UI repository for an equivalent block.

## Approach

- Architect identifies the perex and records the smallest removal brief.
- One implementer removes the complete unwanted introductory block in affected UIs,
  preserving ordinary backup controls and action feedback.
- Run appropriate quick checks, commit, publish feature branches and obtain
  independent final review. Integration and deployment need separate approval.

## Decisions

- Remove the whole perex containing the quoted action, as requested, rather than
  merely changing its wording. Do not alter backend backup operations.

## Compatibility and deployment

- Presentation-only change; no intended API, schema, persisted-state or protocol
  changes. Existing backend operations and recovery remain supported.
- No deployment or default-branch integration authorized by this request.

## Documentation

- Follow the visible-WebUI KB workflow and record its impact assessment. Update
  product documentation only where this removal makes it inaccurate.

## Testing plan

- Architect selects repository-native quick checks and any required KB checks.
- Review the committed complete branch series and final diff independently.
- Avoid adding tests that only mirror a low-impact deletion.
