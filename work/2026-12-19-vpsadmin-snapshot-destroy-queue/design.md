# Isolate synchronous ZFS destruction in nodectld

**Design and verification brief — sufficient for A–D, subject to lead release.**
Source: vpsAdmin `13a56ac5269139bdf66dce406d48d9e23a5d5b02`.
Paths below are relative to that project. This is a plan, not execution evidence.

## Decision

Give each upgraded daemon a `zfs_destroy` execution queue and an independent
window of forward candidates. Do not change the stored transaction or its
producer. A full, paused or backlogged destroy queue must not by itself prevent
an otherwise eligible receive check or other storage command on a different
chain from starting. This bounds workers per daemon, not pool I/O, ZFS space
reclamation, command duration or end-to-end backup time.

### Which work moves

In `api/models`, `dataset_action.rb` schedules backup work. The
`transaction_chains/dataset/backup.rb` chain locks source and destination,
requests a reserved transfer and invokes `Dataset::Rotate` on source and backup.
Rotation selects old snapshots under the existing retention, backup and
shared-reference checks. `transaction_chains/snapshot_in_pool/destroy.rb` can
emit a real snapshot destroy and, when emptied, branch/tree destroys. Explicit
`Snapshot::Destroy`, `Dataset::RemoveSnapshots`, backup removal and dataset-in-pool
teardown also reach these operations. There is no reliable prune-only distinction
on the node. Apply the same rule to the matching steps of all chains, not an
entire chain or every operation involving a snapshot.

| Forward transaction with persisted `storage` | Effective queue | Reason |
| --- | --- | --- |
| `DestroyBranch` 5207, `DestroySnapshot` 5212, `DestroyTree` 5214 | `zfs_destroy` | Direct ZFS destruction, including both snapshot destruction paths and manual deletion. |
| `DestroyDataset` 5203 | `storage` | `commands/dataset/destroy.rb` calls `Dataset#destroy` with `recursive: false, trash: true`; checks children and hands off to osctl trash. Eventual reclamation is outside this daemon's bound. |
| `RecvCheck` 5222 and other storage commands | `storage` | Verification reads ZFS state. Do not move clone cleanup (`RemoveClone` 5218), incidental cleanup in unrelated handlers, NoOps or bookkeeping. |

`api/models/transactions/storage/destroy_*.rb` already request `storage`.
`api/models/transaction.rb` persists the explicit queue override, class queue or
`general`, in that order. Match the exact stored name, not provenance. Preserve
non-storage overrides. Keep the API queue allowlist, schema, payloads, signatures,
priorities (including low-priority backup work), confirmations, reference counts
and no-op choices unchanged. No migration, backfill, protocol or client change.

## Runtime contracts

Paths here are under `libnodectld/lib/nodectld/`.

1. Register `:zfs_destroy` in `Queues::QUEUES`. Define one frozen
   `Queues::ZFS_DESTROY_HANDLES = [5207, 5212, 5214].freeze` for Ruby and SQL.
   `Queues#queue_for` returns `:rollback` first for rollback, then `:zfs_destroy`
   for `cmd.queue == :storage` and a matching numeric `cmd.type`, otherwise the
   original queue. Use it for `execute` and `free_slot?`; do not mutate `Command`.
2. `Daemon#select_commands` currently limits a shared forward window *before*
   checking active workers, blockers or slots. Routing alone cannot fix starvation.
   Opt in to the split from `do_commands` only (e.g. a keyword defaulting off).
   Retain `select_commands(db, limit = nil)` diagnostic behavior even when
   `RemoteCommands::Get` omits the limit. No widened explicit diagnostic result.
3. Keep the two forward SQL arms: unfinished local rows of running chains
   (`done=0`, state 1), with either no predecessor or a joined predecessor with
   `done=1` (not a new status test). Keep the existing outer grouping by chain
   and priority **before** partitioning; don't elect another step from the same
   group. Let `W = @queues.total_limit` (all configured normal and urgent slots,
   including the new queue). Return at most `W` grouped destroy candidates and
   `W` grouped others per worker poll. Preserve `priority DESC, id ASC` within
   each class and across the combined forward result. Use the same handle list
   and a byte-exact SQL storage comparison: the column collation is insensitive
   but Ruby symbols are not. Prefer one forward statement with `ROW_NUMBER()`
   over the grouped result partitioned by this predicate, filtering rank before
   the final order. Keep the diagnostic query free of ranking fields. Verify on
   the project's MariaDB fixture. No unbounded fetch, per-row SQL, cursor state,
   larger fixed shared LIMIT or partitioning after truncation.
4. Append the existing independently limited rollback query unchanged (state 3,
   failed successor `done=2`, local predecessor `done=1`, status 1 or 2,
   priority descending, ID descending). Thus at most `3W` rows reach the worker
   poll, not `3W` workers. `Db#union` concatenates query results. Preserve invalid
   row checks, stop checks and the rollback exception to subprocess blocking.
   This is not a fairness guarantee within a class or a bound on DB rows examined.
5. Continue using the registry mutex and global same-chain `busy?` guard,
   `TransactionQueue` open/start-delay checks, priority semaphore and normal/
   urgent admission. No new thread pool, queue reservation policy or lock path.
   The existing worker lifecycle reaps and saves before slot reuse; drain waits
   for workers and child blockers. Preserve signature/option verification,
   dependency order, failure/keep-going/reversibility semantics, chain progress,
   rollback and fatal intervention paths. Keep chain resource locks and deferred
   confirmations under normal chain management; never synthesize success, skip
   cleanup, retry a destructive step or release a lock to improve throughput.

### Transfers

`Dataset::Backup` passes `send_reservation: true`. For a reserved remote
`Dataset::Send`, reserve 101 on source `zfs_send` then destination `zfs_recv`;
receive 5220 at destination, send 5221 at source, then verify 5222 on destination
**storage**. Release 102 at destination then source, not at stream completion.
Local send 5223 is unchanged. Keep queue-control commands and targets where they
are. `utils/queue.rb` looks up the target queue and reserves there, not through
a new registry-wide wait. Preserve reservation rollback and terminal-chain
pruning (`Queues#prune_reservations`, state 2 or >=4). No destroy reservation,
borrowing a transfer token, bypassing a dependency or moving verification onto
a reserved transfer queue.

## Independent edit packages

Owners may develop against these settled contracts once released. Only the
listed files are in each package. Source and spec paths below are relative to
`libnodectld/` except project-root `docs/`. Ask the design owner about contract
changes and the lead before expanding ownership.

| Package / owner | Deliverable, acceptance and focused checks |
| --- | --- |
| D / implementer3 | `lib/nodectld/config.rb`, `spec/support/cfg_helpers.rb`, `spec/nodectld/config_spec.rb`, `docs/transactions.md`, `docs/operations/nodectld.md`. Prove missing and partial YAML settings inherit defaults without altering other queues. Document persisted vs effective behavior, scope, tuning, controls and upgrade/recovery below. Run config spec, check docs against handlers and controls. |
| A / implementer0 | `lib/nodectld/queues.rb`, `spec/nodectld/queues_spec.rb`, `spec/support/remote_command_helpers.rb` as needed. Register and route, including consistent slot probes. Test all three handles, plain legacy storage rows, negative 5203/5222/unrelated work, non-storage override and rollback precedence, cap/urgent and global same-chain exclusion. Run queues and transaction queue specs. |
| B / implementer1 | `lib/nodectld/daemon.rb`, `spec/nodectld/daemon_spec.rb`. Implement the worker window. Real SQL tests for grouped eligibility, both dependency arms, exact classifier agreement, wrong node/state, cross-class order/ties, both windows deep including reverse pressure, rollback budget/order and unchanged diagnostics. Run daemon spec. |
| C / implementer2 | New `spec/nodectld/destroy_queue_spec.rb` only. Real DB poll through admission, drain and transfer reservations as below; use existing helpers and local test setup. Run this spec with A/B specs. |

D defaults and A registry must ship together; B consumes A's constant; C tests
all three. File edits can proceed independently. Coordinate integration/checks
and serialized index, hooks and commits through the lead, preferably D → A → B
→ C. Do not race shell preparation, shared fixtures, generated files or commits.
The lead owns tracking except this brief and accepts packages. No contract blocker
remains; SQL cost and behavior on the fixture are checks, not permission to change
DB support or broaden scope. Report incompatible SQL or unexpected build inputs.

### C: decisive regression

Use the isolated MariaDB fixture, real `do_commands`, queues and worker admission;
stub external effects, not selection or capacity decisions. Use bounded handshakes
and cleanup, not timing sleeps or sharing a raw DB connection across threads.

- Hold one admitted destroy at the default cap. Queue **more than W** earlier,
  higher-priority eligible destroys on distinct chains with persisted `storage`.
  Include a lower-priority ordinary storage row and a real-handle 5222 follower.
  Prove the follower cannot run before its predecessor completes; with both
  eligible and storage slots free, one poll admits both while destruction is
  still held, and no extra destroy. Registration without the SQL fix must fail.
- Hold the transfer reservations through verification; demonstrate unrelated
  work does not steal them and normal release restores capacity. Exercise the
  destroy limit at default and configured concurrency across the suite; pause
  and resume independently. Release workers, repoll/reap and account for all
  expected IDs exactly once, no overlap above the limit, no stranded slots.
  Check failure/rollback routing and reserved-slot cleanup with targeted existing
  specs where applicable. Distinguish testing admission from real ZFS execution.

## Defaults, observability and recovery

Use `config.rb`'s merged `vpsadmin.queues.zfs_destroy` defaults: `threads: 1`,
`urgent: 0`, `start_delay: 0`. One worker allows progress and caps even urgent
work at one by default. Extra urgent slots raise the ceiling; increasing threads
adds concurrent I/O. Keep `storage` at 2+2 and `zfs_send`/`zfs_recv` at 3+0 with
their 90-minute start delays. Do not change transfer, retention or ZFS settings.
`nixos/modules/vpsadmin/nodectld/options.nix` passes freeform YAML from
`vpsadmin.nodectld.settings`; optional overrides go under its
`vpsadmin.queues.zfs_destroy`. No module or deployed config edits.

`nodectl status`, queue controls and `exporter.rb` enumerate live queues. Check
effective workers, reservations, slot gauges and command durations for the new
label. Used slots are not backlog; aggregate `queue_size` and the limited
`nodectl get queue` transaction listing are not per-lane eligibility counts.
Old daemons lack this label. Check downstream filters separately on rollout.
Pausing storage no longer pauses these destroys; control both when necessary.
Pausing or shrinking does not cancel active work. Runtime resize/config changes
are not persistent overrides; reload/restart reapplies file settings/defaults.

Future authorized rollout only: drain active work through normal daemon shutdown,
upgrade one node with defaults, check status, queue progress, failures, locks,
reservation release and pool load before widening or tuning. Upgrade consumers
individually; old and new producers both write `storage`. Old consumers process
pending/new rows without isolation; upgraded ones split both locally. Never emit
`zfs_destroy` to the DB: older consumers do not register it. No coordinated API
cutover or pending-row rewrite. If stalled, check pause/start delay, capacity,
dependencies, blockers and chain failure before resuming the appropriate queue.
On regression drain, restore previous daemon and config together and verify
progress back on storage. No manual transaction edits, forced unlocks or replay.

## Verification gates

1. **Quick, before final review.** From project root use the declared shells,
   e.g. `nix develop .#libnodectld -c bundle exec rspec` with the focused
   `spec/nodectld/` paths above and relevant worker, command and queue-control
   coverage. Use only disposable test databases; do not point at live services.
   Run scoped RuboCop, hook checks and `git diff --check`. Check test selection,
   source-gem isolation evaluation and dry-runs per `docs/agent-instructions/testing.md`
   for the actual diff; verify new tests are picked up. Stop on unintended kernel,
   livepatch or unrelated builds. Missing dependencies are not passing results.
2. **Exact committed branch.** Owners supply paths, base/head, commands, results,
   gaps and history/migration provenance (expect no migrations). Reconcile both
   doc paths with final behavior. After quick checks and all intended commits,
   independent read-only review of the entire exact branch, including SQL work,
   failure and compatibility, before long integration. Recheck changes from fixes.
3. **Longer, monitored after review.** Full libnodectld suite, applicable prepared
   source-gem checks and packaged tests via `./test-runner.sh test <name>`.
   Prioritize `admin/nodectl-read-and-queue-control`,
   `storage/backup-full-incremental-remote`,
   `storage/source-rotation-after-backup-prune`, `storage/dataset-snapshot-removal`
   and `storage/branching-destroy`. Include `storage/backup-remote-interrupted-recv`
   and `storage/dataset-destroy-complex-history` for failure/teardown coverage as
   applicable. Check existing assertions before claiming coverage: transfer port
   cleanup alone does not prove token release. Record skipped or blocked checks.

No live queries, incident details, production changes, default-branch merge or
deployment are part of this design assignment.
