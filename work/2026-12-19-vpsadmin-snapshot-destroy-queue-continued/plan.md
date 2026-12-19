# 2026-12-19-vpsadmin-snapshot-destroy-queue-continued

## Goal

Keep eligible receive verification and other storage work progressing during
slow ZFS destruction. Isolate scheduling capacity without promising reduced
pool I/O contention or shorter backups.

## Affected repositories

vpsAdmin: nodectld forward scheduling, its regression coverage, applicable CI
selection and operator documentation. Keep the existing API producer contract.
Only the active `vpsadmin` checkout is in scope for edits; the classifier
checkout is parked and its local changes must be preserved.

## Approach

Apply a bounded candidate window per registered forward queue after existing
eligibility filtering and chain grouping. Preserve priority ordering, admission,
confirmation, independent rollback and diagnostics. The architect will settle
the budget, unknown-queue behavior and ordinary-poll cost in `design.md`, and
propose how to exclude the superseded scheduler commit from candidate history.

## Decisions

No destruction-specific fetch split or runtime classifier. Retain backup
pruning and transfer-reservation coverage. Do not change existing rows, add a
migration or backfill, or introduce a new activation framework.

## Compatibility and deployment

The API assigns the separate queue at creation for new destruction
transactions. Daemons consume the persisted queue name. Upgrade consumers
before enabling the new producer; reverse with a drain and retry/reopen fence.
Existing rows keep their queue. No default-branch integration, deployment, live
queue actions or production changes are authorized.

## Documentation

Reconcile the scheduler explanation and mixed-version guidance in the existing
nodectld operator documentation; put exact verification evidence in session
tracking rather than product docs.

## Testing plan

Demonstrate independent progress in both backlog directions using two ordinary
queues. Retain receive verification, transfer-reservation and backup
prune/rotation coverage. Run focused quick checks, independent exact-head
review of the complete cleaned series, then applicable integration checks.
