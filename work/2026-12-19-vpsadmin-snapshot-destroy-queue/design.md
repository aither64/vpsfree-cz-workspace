# API-assigned ZFS destruction queue — decision and verification brief

**December 19, 2026: API-first design settled. Sufficient for packages A–D.**
The previous daemon handle classifier, its package releases and remediation work
are **parked**. Preserve vpsAdmin `67825771e810073e0d76edf50f9d24d943b0e137`
and both unstaged project drafts. The prior brief is in workspace `b10d118ae`.
Its checks do not qualify this proposal. Source references below use vpsAdmin
`13a56ac5269139bdf66dce406d48d9e23a5d5b02` unless otherwise noted.

## Operator decision: new transactions only, daemons first

Make the API transaction classes assign `zfs_destroy`. Nodectld must schedule
by the persisted queue, not infer API policy from transaction handles. Upgrade
all eligible consumers **before** activating any new writer. Reverse that order
and drain for downgrade. This is ordered compatibility, not arbitrary version skew.

**No migration, backfill, runtime classifier or edits to existing rows.**
Only newly assigned work is isolated. Previously
queued or running `storage` destroys keep consuming storage capacity and its
candidate window. During overlap they can run alongside `zfs_destroy` workers;
the new limit does not cap that combined total. Stop producing legacy work at
cutover and let it finish normally. Check remaining old work and progress.
This prevents recurrence from new backlog but **does not immediately relieve
an existing storage backlog**. No bounded time to drain is promised.

The operator accepted this transition gap. If consumer coverage is uncertain,
hold the producers back. No flag, version heuristic or generic queue-validation
framework. Do not select or route queues using numeric handles in nodectld.

## Verified assignment and scope

In `api/models/transactions/storage/`, each class below directly subclasses
`::Transaction` and explicitly calls `queue` on line 5. `Transactions::Storage`
is a namespace, not a queue-setting base class. The inherited class method
`Transaction.queue` reads/writes `@queue` on the receiving class, not a shared
inheritable value (`api/models/transaction.rb:20–49`).

| File / class | Handle | Base → target class declaration |
| --- | ---: | --- |
| `destroy_branch.rb` / `DestroyBranch` | 5207 | `queue :storage` → `queue :zfs_destroy` |
| `destroy_snapshot.rb` / `DestroySnapshot` | 5212 | `queue :storage` → `queue :zfs_destroy` |
| `destroy_tree.rb` / `DestroyTree` | 5214 | `queue :storage` → `queue :zfs_destroy` |
| `destroy_dataset.rb` / `DestroyDataset` | 5203 | Keep `queue :storage`: checks children, then hands off to osctl trash; eventual reclamation is outside nodectld. |
| `recv_check.rb` / `RecvCheck`, `remove_clone.rb` / `RemoveClone` | 5222, 5218 | Keep `queue :storage`; no transfer, clone, incidental cleanup or NoOp changes. |

`DatasetAction` → `Dataset::Backup` locks source and destination, requests a
reserved transfer, then `Dataset::Rotate` on both sides. Retention and shared
history checks lead to `SnapshotInPool::Destroy` (`api/models/transaction_chains/`),
which appends 5212 with or without a branch and can append 5207 and 5214 when
emptied. Explicit snapshot removal, `Dataset::RemoveSnapshots`, branch/tree
teardown and dataset-in-pool removal also use these real direct ZFS operations.
No target append site overrides `queue`. `append_or_noop_t` can substitute
`Transactions::Utils::NoOp` before queue assignment. Preserve all those choices,
reference counts, priorities, irreversibility, dependencies and confirmations.

`TransactionChain#do_append` passes `opts[:queue]` to `klass.fire_chained`
(`transaction_chain.rb:359–368,496–508`). `Transaction.fire_chained`
(`transaction.rb:132–176`) sets `(opts[:queue] || t.class.queue || 'general').to_s`
before the optional staged save and confirmation block, then constructs signed
input, marks the transaction waiting and saves. Add `zfs_destroy` to **the
existing ActiveRecord inclusion list** (`transaction.rb:20–22`) so both saves
succeed. Retain override precedence. `transactions.queue` is already a non-null
30-character string (`api/db/schema.rb:1924–1934`); queue is not in the signed
JSON. No schema, payload, signer, handler or authorization change.

Declared API assessment: base above through parked head above touched only
libnodectld and docs. `api/lib/vpsadmin/api/resources/transaction.rb` declares
no queue input, output or choice; the model allowlist and class defaults
are internal, not exported declarations. No schema export or generated clients
indicated. Reassess the complete actual base/head diff before final review.

## Why activation order is mandatory

Source paths here are under `libnodectld/lib/nodectld/` unless qualified.

- **YAML is not registration.** `config.rb:314–325,386–392,434–456` merges
  settings and notifies listeners. `queues.rb:5–26` builds `TransactionQueue`
  instances only from `Queues::QUEUES`. Old binaries lack `zfs_destroy`. A new
  YAML key, patch, reload or resize cannot create one; `remote_commands/queue.rb`
  looks up an existing queue and returns `queue not found` if absent.
- **Old daemon, new forward row:** `daemon.rb:218–280,313–347` does not filter
  unknown names; only a nil queue fails its row check. Once eligible, unblocked
  and not busy, `Command#queue` symbolizes the name (`command.rb:308–310`).
  `Queues#queue_for` returns it for forward work (`queues.rb:150–156`), so
  `@queues[queue_for(cmd)].execute(cmd)` at line 45 calls `execute` on nil.
  `NoMethodError` escapes `Daemon#work` (rescues only `TransactionCheckError`,
  lines 170–177) and the main loop. The default wrapper reports a crashed child
  and exits unsuccessfully (`nodectld/lib/nodectld/cli.rb:28,94–186`). Service
  restart can encounter the same unsaved row again; this can interrupt unrelated
  work. There is no skip, fallback, handler invocation or automatic completion
  for that row. Rollback uses `:rollback` first; this does not protect forward work.
- **Old row, either supported daemon:** `storage` is registered. It runs on
  storage regardless of handle. Neither startup nor polling changes assignment.
  **New row, new daemon:** dispatch `zfs_destroy` directly. Old API binaries
  may read historic rows but their validation rejects saving the new name.
- **No safe automatic capability inference found.** `node_status.rb:33` sends
  `NodeCtld::VERSION`; `api/lib/vpsadmin/supervisor/node/status.rb:91` and
  `api/models/node.rb:268–277` expose last-reported status, not queue support
  or a promise about a future consumer. Both source revisions report 4.2.1.
  Use actual registry status plus deployment inventory and a downgrade fence.

## Consumer contract

Register `:zfs_destroy` and supply `config.rb` implicit defaults `threads: 1`,
`urgent: 0`, `start_delay: 0`. Keep storage 2+2, transfer queues 3+0 with existing
90-minute delays. No handle list or remapping in `Queues`, `Command` or SQL.
Keep rollback-first dispatch and ordinary `TransactionQueue` admission. With
no destroy reservations, `free_slot?` admits ordinary work below `threads` used
and urgent work below `threads + urgent`; the default therefore admits **one
combined active destroy per daemon**, including urgent work. This is not a
per-pool, cluster or historical-row cap. Shrinking does not preempt workers.

A full or paused queue can monopolize the existing shared SQL LIMIT before
admission. For worker polls only, keep local unfinished roots and followers of
`done=1` predecessors in state-1 chains, with the same grouping by chain and
priority. **After grouping, before truncating**, give each side of the exact
predicate `BINARY queue = 'zfs_destroy'` up to `W = @queues.total_limit` rows.
The column collation is case-insensitive; command lookup is exact. Use one
ranked forward query as in the parked polling structure, replacing the predicate,
with priority descending then ID ascending within and across both windows.
Keep the independent rollback window (state 3, reverse ID order), existing
explicit and omitted-limit diagnostics, stop checks and eligibility rules.
At most `3W` rows reach a poll; SQL scan cost is not bounded by that number.
No guarantee against unrelated backlog, blocked chains, exhausted storage slots,
shared-pool contention or backup duration.

Keep subprocess blockers, registry-wide same-chain exclusion, pause/start delay,
urgent and semaphore behavior, reap/save, resource locks, failure/rollback and
fatal intervention unchanged. `Dataset::Send` reserves source `zfs_send` then
destination `zfs_recv` (101 on `queue`), receives 5220, sends 5221 and verifies
5222 on destination storage before releasing destination then source (102 on
`general`, target in payload). Preserve local send, explicit release, reservation
rollback and terminal pruning. Never bypass these steps for progress.

## Rollout and recovery contract — future authorization only

1. Keep **all** producers on old declarations while rolling out capable daemons.
   Verify the active queue registry, configured capacity and healthy progress
   on every possible target, including storage and hypervisor nodes. Fence
   offline, returning, standby and replacement nodes from old binaries before
   allowing assignments. If coverage is uncertain, hold producers back.
2. Only then activate the new API model code in every producer (API instances,
   scheduler, background tasks and other processes constructing chains). Account
   for old processes and in-flight commits. Check new persisted queue names,
   legacy `storage` drain, worker occupancy, verification and transfer releases,
   failures, locks and pool load. Mixed producers can write both names only with
   capable consumers. Do not equate no active workers with no queued work.
3. **Downgrade:** first stop new-name emissions everywhere, including delayed
   writers, imports and retries. Quiesce in-flight writes; restore storage-writing
   producers before rolling back consumers. Keep capable daemons running until
   all chains containing `zfs_destroy` that are staged, queued or rolling back
   have drained and outstanding failures are accounted for. Inventory persisted
   rows by node and chain state, including dependency-blocked rows, not just
   current workers or a limited queue listing. Never downgrade on uncertainty.
   Drain workers and blockers before restoring old daemon and matching settings.
4. **Retry/restore fence persists after drain.** Terminal history need not be
   rewritten, but `remote_commands/chain.rb:147–190` can reset `done/status` and
   reopen a chain without changing its queue. Do not retry, reopen, replay or
   restore new-name work onto old daemons. Restore capable consumers first.
   If a new row reaches an old node, stop further emissions, keep the old
   consumer out, restore a capable daemon and reconcile interrupted work before
   resuming. No blind retries, forced unlocks, manual queue edits or fake success.

`nixos/modules/vpsadmin/nodectld/options.nix` passes freeform settings under
`vpsadmin.nodectld.settings.vpsadmin.queues.zfs_destroy`. Status, controls and
`exporter.rb` enumerate the registry. Used slots and aggregate `queue_size` are
not per-queue backlog counts. Old daemons lack the label. Pause both queues to
pause both classes; resize does not cancel workers, extra urgent slots raise
the cap, and runtime settings are not persistent. No module or live config edit.

## Released design packages and acceptance

All four packages can be edited in parallel on a **lead-confirmed fresh target**
from the base, never on the parked branch. Lead confirms worktree and release,
coordinates index, commits, shared hooks, DB/service setup and long checks.
Only named owners edit these paths; flag expansion before editing. Paths are
relative to the project.

| Owner | File boundary and required evidence |
| --- | --- |
| A: implementer0 — producer | `api/models/transaction.rb` and the three target class files above. Existing `api/spec/models/transaction_spec.rb`, `transaction_chains/{dataset/rotate,snapshot_in_pool/destroy,dataset/send}_spec.rb` under the same spec directory as needed. Prove reloaded queues on real prune, direct and branch/tree chains, staged saves, overrides, NoOps and unchanged transfer routes. |
| B: implementer1 — consumer | `libnodectld/lib/nodectld/{queues,daemon}.rb`, `libnodectld/spec/nodectld/{queues,daemon}_spec.rb`. Registry and queue-only polling. Exercise same handle on legacy/new queues, independent deep windows in both directions, grouped eligibility, ties, rollback, diagnostics, cap, pause and chain exclusion. Inspect SQL plan on fixture. |
| C: implementer2 — regression | `libnodectld/spec/nodectld/destroy_queue_spec.rb`. Real disposable DB poll and worker admission/drain; use actual producer queue names including 102 on `general`. Demonstrate the progress and reservation proof below. |
| D: implementer3 — settings and docs | `libnodectld/lib/nodectld/config.rb`, `libnodectld/spec/{support/cfg_helpers,nodectld/config_spec}.rb`, `docs/transactions.md`, `docs/operations/nodectld.md`. Verify defaults/partial overrides; cover assignment, transition limits, controls and both deployment fences. Reassess CI selection with lead before any change to `tests/ci-selection.yml`; preserve parked drafts. |

**Integration and commit order D → B → C → A.** D supplies implicit and
fixture defaults before B instantiates queues. C can construct persisted fixture
rows independently but runs against D+B. A tests the real independent producer
and lands last. B does not need the parked remote-command helper change. No
schema migration. Recheck all together. Runtime activation is separately gated
on every target consumer, not merely commit order. Each owner reports exact
revision, files, commands, results, limitations and handoff to the lead.

- **Compatibility:** contrast legacy and new queue names on the same operation,
  verify rollback-first dispatch, and review the unsupported old-daemon case,
  forward/reverse order, pending-row inventory and historical retry fence above.
  Confirm no migration, persisted-row edits or handle-based routing/selection
  anywhere in final branch history. Verify actual stopped/started worker counts
  for ordinary, urgent, paused, resized and drained queues, not just config.
- **Decisive test:** hold a destroy worker, queue more than W earlier high-priority
  `zfs_destroy` rows on distinct chains. Prove a blocked 5222 waits; once eligible,
  one poll starts it and ordinary storage with free slots while destroy stays full.
  Retain transfer reservations until verification and release them normally. Vary
  configured cap, resume and drain each ID exactly once, reclaim slots and check
  failure/rollback. Separately prove legacy 5212 still uses storage. Use bounded
  handshakes, not sleeps; no real ZFS or worker-shared raw DB connection.
- **Quick first:** use `nix develop .#api` (both `VPSADMIN_PLUGINS=all` and
  `none`) and `nix develop .#libnodectld` for focused `bundle exec rspec` above
  and scoped RuboCop. Disposable MariaDB only. Check selectors and topic coverage,
  node source-gem isolation evaluation and dry-runs per project testing guidance,
  hooks and diff hygiene. Stop on unintended kernel/livepatch or unrelated builds.
- **Then** independent review of the exact committed branch. Only afterward run
  monitored longer checks: full libnodectld, prepared source isolation,
  `admin/nodectld-minimal-watchdog`, `admin/nodectl-read-and-queue-control`,
  `storage/backup-full-incremental-remote`, `storage/source-rotation-after-backup-prune`,
  `storage/dataset-snapshot-removal`, `storage/branching-destroy` and applicable
  interrupted-transfer/complex teardown coverage. Preserve data assertions; port
  cleanup is not proof of queue release. Record blockers rather than claiming runs.

No publication, live queries, deployment or merge are authorized by this brief.
