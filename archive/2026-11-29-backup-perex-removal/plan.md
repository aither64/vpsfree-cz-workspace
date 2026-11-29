# 2026-11-29-backup-perex-removal

## Goal

when i look at vps backups in vpsadmin webui, it shows "Disable backups and remove local snapshots" in the perex. not sure if it isn't also in the react ui. i don't want it there. I'd say the whole perex is new there, remove it.

## Affected repositories

- vpsadmin: PHP WebUI perex, documentation, existing browser scenario and
  hook-required generated POT source references.
- vpsfree-kb-contracts: required exact-feature pin and documentation-contract check.
- React vpsadmin-webui was inspected; no equivalent snapshot-list perex exists,
  so it needs no change. Dedicated/Backup Center Plans cleanup remains.

## Approach

- Architect identifies the perex and records the smallest removal brief.
- One implementer removes the complete unwanted introductory block in affected UIs,
  preserving ordinary backup controls and action feedback.
- Run appropriate quick checks, commit, publish feature branches and obtain
  independent final review. Integration and deployment need separate approval.

## Decisions

- Remove the whole perex containing the quoted action, as requested, rather than
  merely changing its wording. Do not alter backend backup operations.
- After original review/browser success, remote master advanced by one disjoint
  development-parser update. Refresh preparation targets the fixed snapshot
  `426c87cabd524bb37f37d9f2aa80b1eb35fcd601`, preserving original receipts and
  proving equivalent feature history; do not chase subsequent moving targets.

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

## Prepared result

- All scoped source/KB checks, independent original/refreshed reviews and the
  final-head focused storage browser check passed. See [state](state.md) and
  [evidence](evidence.md) for exact final ranges and retained receipts.
- User approved both master integrations; both exact final heads were merged,
  pushed and remotely verified with separate short claims, then released.
- Broader hosted integration follow-up remains runtime-observed. No deployment
  or session lifecycle action is included in the approval or performed.
