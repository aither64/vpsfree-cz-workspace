# 2026-12-19-vpsadmin-snapshot-destroy-queue

## Goal

Keep eligible receive verification and other storage work progressing while
slow ZFS destruction is running. Bound destruction separately without promising
less shared-pool I/O contention or shorter backups.

## Affected repositories

vpsAdmin (nodectld, transaction routing as required, tests and operator docs).
No production configuration, retention, transfer-limit or ZFS tuning changes.

## Approach

Use the existing queue conventions. The architect owns [the design and
verification brief](design.md); release disjoint implementation and test
packages when their contracts are settled. Keep `RecvCheck` on storage and
preserve dependencies, locks, confirmations, error handling and rollback.

## Decisions

Include snapshot destruction from backup pruning. Check explicit dataset,
tree and branch destruction and document what belongs in the separate queue.
Do not route unrelated cleanup into it.

## Compatibility and deployment

Account for pending legacy transactions, old/new producers and consumers,
rollout order and downgrade safety. Avoid a queue value that unsupported
daemons could leave pending without a viable delivery or recovery path. No
merge, deployment, production changes or live queue manipulation is authorized.

## Documentation

Describe tuning and supported upgrade/rollback behavior in vpsAdmin operator
documentation. Record branch and verification evidence here without incident
details.

## Testing plan

Prove progress of eligible `RecvCheck` and ordinary storage work behind a deep
destroy backlog, enforce and exercise the destroy limit through draining, and
check routing, compatibility, dependencies and transfer reservation semantics.
Run project quick checks, independent exact-head review and applicable longer
integration checks.
