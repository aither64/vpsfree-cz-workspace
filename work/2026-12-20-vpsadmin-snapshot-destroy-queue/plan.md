# Snapshot destroy queue — replacement session

## Goal and scope

Keep ordinary vpsAdmin storage work, including eligible receive verification,
visible to nodectld when a destroy queue or another forward queue is backed up.
This changes candidate visibility, not worker capacity, pool I/O contention or
backup duration. Only the replacement `vpsadmin` checkout is an edit target;
the daemon-classifier checkout is parked and its local edits stay separate.

## Accepted approach

Follow the [retained design](../2026-12-19-vpsadmin-snapshot-destroy-queue-continued/design.md)
as read-only context. Bound the candidate window per registered forward queue
after the existing eligibility and chain/priority grouping. Match stored queue
names exactly; globally order the surviving forward candidates. Preserve the
independent rollback window, the diagnostic global limit, nil batch validation
before dispatch and the bounded warning for unsupported names left pending.
Leave admission, worker limits, reservations and confirmations unchanged.

## Compatibility and documentation

Preserve existing new-row routing; no migration, backfill, runtime classifier
or changes to existing rows. Upgrade consumers before enabling the producer;
reversal first fences producers, retries and reopen, then drains before any
older consumer returns. Retain the developer explanation in
`docs/transactions.md` and the operator procedure in
`docs/operations/nodectld.md`. This plan does not authorize integration,
deployment, production queue actions or session lifecycle changes.

## Delivery sequence

1. Reconcile retained fixture and documentation evidence without rerunning
   identical passing work. Verify teardown before reusing local dependencies.
2. Verify the retained same-MariaDB polling-cost comparison and decide how to
   address the dense paused-loop review trigger without rerunning settled work.
   Cover both backlog directions, receive verification, reservations, rollback
   and backup/prune; do not broaden the feature to fix pool contention.
3. Resolve hooks and prerequisites. After acceptance and an exclusive release,
   build the clean logical series on the verified target with same-base tree
   proof, preserving the historical published ref and excluding obsolete
   scheduler ancestry. No publication is released.
4. Obtain exact-head quick checks, selector inventory and independent final
   review. Longer integration qualification is a separate release after review.
