# Independent forward candidates for nodectld

**A1 · architect0 · design for lead acceptance.** This is a release brief,
not an implementation, test result or authorization to change refs, publish,
dispatch CI, integrate, deploy or operate a node. Only the manifest's active
`vpsadmin` checkout is in scope. All paths below are relative to that project.

## Decision and contract

On a worker poll, a deep queue must not displace another queue's eligible
representatives. Today `Daemon#select_commands` separates `zfs_destroy` from
*everything else*. A full or paused `general` backlog can still hide `storage`,
including `RecvCheck`, and the converse. Replace that split, not dispatch.
This isolates **candidate visibility**, not pool I/O, completion time, fairness
within a queue or capacity for work that still runs on `storage`.

1. Keep `Daemon#work` and `#do_commands` as the worker entry points. Reap and
   save finished workers first; preserve the full/stopping/paused paths, the
   metadata and forced checks, connection recovery and watchdog progress. Only
   the worker opts into per-queue selection. Rename the internal
   `split_forward:` switch accordingly; keep `select_commands(db, limit = nil)`
   without that opt-in compatible.
2. Keep the existing forward SQL inputs, columns and grouping: local node,
   queued chain (state 1), unfinished transaction (`done = 0`), root or follower
   with `d.done = 1` (no new success test). Preserve `UNION ALL`, predecessor
   status, chain metadata and the existing ordering/grouping, in particular
   **one representative per `(transaction_chain_id, priority)` before ranking**.
   Do not group by queue, split roots from followers into different windows,
   limit the input or promise a new deterministic sibling choice. Different
   priorities in a chain can still yield several candidates; admission is
   responsible for excluding concurrent work in that chain.
3. Use `Queues::QUEUES` minus `:rollback` as the sole forward registry (11
   names today, including `queue` and `zfs_destroy`). No second hand-maintained
   list, YAML discovery, handle or payload classification. Match persisted
   bytes exactly as dispatch does, including case and trailing spaces:
   `transactions.queue` is a non-null `varchar(30)` with `utf8mb3_czech_ci`.
   Derive a small integer partition key from the frozen registry, e.g.
   `CASE BINARY queue WHEN X'…' THEN 1 … ELSE IF(queue IS NULL,-1,0) END`.
   Generate hex literals only from trusted registry strings; never interpolate
   row values. Distinct positive keys are valid queues, 0 unsupported, -1
   defensive NULL. Keys are local to the query, not persisted or sent to clients.
4. Take **L = `@queues.total_limit` once per worker selection**, the existing
   sum of ordinary and urgent sizes including rollback, not free slots. Recompute
   on the next poll so resizing still works. Use one `ROW_NUMBER()` over the
   grouped result, partition by that key, order by `priority DESC, id ASC`.
   In the outer query keep `rank <= L AND (key > 0 OR rank = 1)`; order the
   **whole surviving forward set** again by `priority DESC, id ASC`. No final
   global cut, no concatenation in registry order. For L = 0 return no rows.
   This gives each queue its previous maximum look-ahead even when only one
   queue is hot. Capping at its own worker count or free slots could strand
   an urgent command or a reservation holder behind busy, blocked or
   non-admissible rows that used to fit. Rows beyond L in the *same* queue
   can still wait indefinitely; this is not a new bypass or fairness policy.
5. Keep `Db#union`'s second, independent rollback query and append its results
   **after** forward work. Preserve state 3, child `done = 2`, local predecessor
   `done = 1` and status in `(1,2)`, grouping, urgent rollback metadata,
   `priority DESC, id DESC`, and its own `LIMIT L`. The chain direction selects
   `:rollback` irrespective of the predecessor's non-nil stored forward name;
   never apply the forward allowlist to rollback. The literal `rollback` is
   not an API forward queue: admitting it on a forward row would consume the
   recovery lane. It cannot change the direction of a transaction.
6. Preserve **batch validation before any dispatch**: a missing/nil `queue`
   anywhere in either result still raises `TransactionCheckError`, aborting the
   poll and retaining the existing reconnect/backoff. Do not convert nil to a
   string, filter it out, or let a higher-priority unknown consume its sample.
   The separate NULL key handles defensive SQL input; validate the actual Ruby
   rows even though the schema forbids SQL NULL. No warning in lieu of failure.
7. All other unsupported forward names together return **one** sample (highest
   priority, lowest ID on ties) for L > 0, outside valid budgets. Skip before
   `Command.new`/enqueue; no fallback queue, worker, save, confirmation, state
   or lock change. Continue valid work and rollback. Warn first occurrence,
   then at most once per 60 monotonic seconds per daemon across *all* names,
   on a poll that still sees a sample. One timestamp, no per-name cache. Say
   unsupported forward queue, transaction and chain IDs, bounded escaped or
   hex-encoded queue name and that work was left pending; no raw control text,
   input, output or signature. This is a signal, not an inventory. Operators
   should fence the offending writer, identify affected rows by node/chain,
   and restore compatible consumers or investigate bad data; never silently
   rewrite it. This handling does not make an older binary safe.
8. Retain `run?` between candidates, `do_command`'s subprocess block and
   rollback exception, `Queues#execute`'s synchronized cross-queue busy check,
   `queue_for` and `TransactionQueue#execute`. No changes to pause, startup
   delay, ordinary/urgent admission, resize, semaphore or reservations. Do not
   stop the poll when one queue refuses work. Keep signature/option checking,
   worker lifecycle, `Command#save` transaction, confirmations, dependency
   progression, failure/rollback, retry semantics and lock retention intact.
9. **Diagnostics are not a worker poll.** `RemoteCommands::Get` continues to
   call `select_commands(db, @limit)`: one global forward limit (default L or
   explicit), then a separately limited rollback list, current ordering and
   output fields, active IDs skipped *after* limiting without refill. No
   partitioning, unsupported-name filtering or extra metadata in this path.

## Cost and evidence to collect

Keep the polling cadence and one metadata read when due. A skipped check does
not select work. A selecting poll still issues **one forward and one rollback
statement**; `Db#union` collects their results in Ruby. No discovery query,
per-queue query loop, second pass over the database or unbounded client-side
grouping. Preserve one grouped forward input and one ranking window. Keep
the registry expression static; avoid extra wide materializations.

For eligible grouped counts `g[q]`, valid forward rows are
`sum(min(g[q], L)) <= N*L`, plus at most one unsupported sample, and at most
L rollback. With `Config` defaults N = 11 and L = 449: at most **4,939 valid
forward + 1 sample + 449 rollback = 5,389** rows on the supported schema,
versus up to 898 forward + 449 rollback at intake. A hypothetical SQL NULL
adds at most one error sentinel and aborts dispatch. Empty and small valid
polls return the same rows as today. One hot valid queue alone returns at most
L. Validation and command attempts scale with returned rows, not free slots;
busy checks may visit all queues per attempt, and workers still enforce all
limits. This is **not** a bound on MariaDB scans, grouping, filesorts, temporary
tables, bytes (`input` can be long text), CPU, or elapsed time. The larger
multi-backlog ceiling and delaying the appended rollback pass are real risks.

Use a bounded local comparison, not a new benchmark framework or timing spec:

- Against the same disposable MariaDB, defaults, indexes and fixed synthetic
  inputs, compare the actual intake `5352db68` worker SQL/loop to the new one.
  Use the active Git objects for the reference, not an old checkout or run.
  Keep connections warm and data fixed. Force selection, leave real queues
  paused to exercise rejection without running workers. Measure selection
  separately and through `do_commands` including iteration; do not time fixture
  creation. Check actual metadata-skip counts separately. Record version,
  payload size, counts, statement counts, `EXPLAIN`, warm median and tail
  (e.g. 20 alternating samples after warm-up) and any extra disk temp work.
- Normal: empty and 32 eligible distinct chains across `general`, `storage`,
  `network` and `queue` (mix roots and ready followers, ties, ~1 KiB inputs),
  plus a few rollback rows. Skew: `10*L` higher-priority `general` chains,
  `2*L` destroys, eight lower `storage` rows and rollback. Check the extra
  eight are visible. Also compare a dense valid case with `L+1` per registered
  forward queue and rollback; capture returned rows and worst loop cost, not
  just SQL time. Add many invalid names to the candidate-only bound check;
  the intake daemon cannot safely dispatch them. Use a smaller L for exhaustive
  assertion specs.
- Revisit before acceptance on any extra selection round trip, cardinality
  violation, repeated eligibility scan per queue, new disproportionate temp
  work, or reproducible normal/skew median regression exceeding **both 25%
  and 5 ms** in selection or loop. Escalate a sustained tail approaching the
  default one-second polling interval (use 500 ms p95 as a review trigger),
  including dense multi-queue pressure. These are engineering investigation
  triggers, not service guarantees or flaky CI gates. Separate host noise and
  query shape from extra dispatch attempts. Bring evidence to lead/architect
  before shrinking L or changing semantics; do not mask cost with a global cap.

## Persistence, compatibility and reversal

- Retain `api/models/transaction.rb` validation and precedence: explicit queue,
  class declaration, then `general`. Only new `DestroySnapshot` (5212),
  `DestroyBranch` (5207) and `DestroyTree` (5214) default to `zfs_destroy`.
  `DestroyDataset`, `RemoveClone` and `RecvCheck` (5222) stay on `storage`.
  No migration, backfill, re-signing, classifier, new flag or activation system.
  Legacy destroys can still overlap new ones and block their own storage lane.
  Preserve the per-daemon default of one ordinary destroy slot, zero extra
  urgent slots and zero delay; not a per-pool or fleet bound.
- Source assessment, `13a56ac5269139bdf66dce406d48d9e23a5d5b02` →
  `5352db68a8cefb61d8522dfa932ae0d49deb72ab`: the API runtime diff is model
  validation and the three storage class defaults. The transaction resource
  (`api/lib/vpsadmin/api/resources/transaction.rb`) does not export the queue
  or derive choices from it. No declared API, plugin metadata, protocol,
  CLI output, Terraform, schema/seed, disk format, Nix option, OS, WebUI or KB
  contract change. Stop client sync before export. Reassess the complete final
  range and declarations after cleanup; do not infer global client freshness.
- Keep `docs/operations/nodectld.md`'s pre-stop sequence on either transition:
  quiesce producers including retries and in-flight writes, let needed chains,
  verification, releases and rollback finish, pause *every queue* indefinitely
  including rollback, verify pauses and no workers, subprocesses or reservations
  before service-manager stop. Do not use global pause as a drain. TERM is not
  a drain. Keep the fences through stop; if uncertain, keep capable service and
  reconcile. Respect existing settings, restart and timeout guidance.
- **Consumers first.** Keep producers on storage until every eligible node
  (including returning, standby and replacement nodes) is verified running
  compatible code, registration, effective capacity and healthy progress or
  prevented from consuming. Old daemon + new name can crash repeatedly; YAML
  cannot register it. New daemon + old producers is safe but not isolated.
  Then switch all API, scheduler and background writers, account for pending
  writes and verify assignments, legacy progress and transfer release. A
  daemon knowing the name but using the old split lacks generic isolation.
- **Reverse producers first.** Fence creation, import, delayed writes, retries,
  replay and reopen; settle writes and restore storage-only producers. Drain
  with capable daemons, inventory all affected chains by node and state
  including staged, dependency-blocked, queued, rollback and unresolved failures.
  Empty workers or `get` do not prove a drain. Only after verified drain and
  pre-stop restore older binary and settings together. Keep the retry/reopen
  fence after downgrade: finished rows retain the name. Restore capable
  consumers first if work could reappear. On mismatch isolate the older daemon,
  stop emissions, restore compatible code and reconcile interrupted work;
  no queue edits, lock forcing or blind retry. This is guidance, not a rollout.

## Implementation packages and acceptance

The decisions above are settled for allocation **after lead acceptance**.
Owner labels below are single implementer responsibilities, not assignments;
the lead names available peers, confirms access and sequences every index,
commit and history window. Only disjoint edits may overlap. Serialize shared
RSpec DB/fixtures, mutable bundles and generated outputs unless truly isolated.
Each owner retains diagnosis, fixes and checks through review; report changed
paths, exact source, commands, results, log locations, assumptions and gaps.

**S — scheduler owner.** `libnodectld/lib/nodectld/daemon.rb`,
`libnodectld/spec/nodectld/daemon_spec.rb`; `queues.rb` in the same library
only if exposing a derived forward registry. No admission edits. Own selection,
unsupported handling, diagnostics regression and cost comparison. Exercise real
MariaDB through `do_commands` with `check_commands?` true and capture ordered
`do_command` IDs, not merely generated SQL:

- At L = 2, give `general` at least three higher-priority representatives on
  distinct chains and `storage` lower-priority work, then reverse roles. Assert
  the exact two leaders and the other queue's rows in one call. Add interleaved
  ties and >L on both sides to reject registry ordering, a global cut and
  unbounded fetching. Keep both destroy/storage directions. Check every forward
  queue including `queue`, combined bounds, and a changed L on a later poll.
- Cover mixed-queue siblings at one priority (one representative, not a chosen
  ID), different priorities, ready vs unfinished predecessors, wrong node,
  finished chains and rows. Assert independent bounded reverse-ID rollback,
  including stored unsupported/`rollback` names, direction and urgency. Keep
  default and explicit global diagnostic limits, fields and active filtering.
- Many distinct unknowns, uppercase, trailing space, empty name and literal
  `rollback`: inspect the raw worker sample and tie break; no dispatch or
  mutation, normal windows and rollback intact. Verify warning throttle with a
  controlled clock. Replace the old uppercase dispatch-stub expectation.
  Inject a nil result **alongside** unknown and valid rows, including late in
  rollback; require failure before any dispatch. Preserve mid-batch pause,
  intentional skips and watchdog checks. Report comparative cost evidence.

**W — worker regression owner.** `libnodectld/spec/nodectld/destroy_queue_spec.rb`
only; independent of S internally, final checks require S. Reuse its real
`#work`/MariaDB/worker fixture. For `general` vs `storage`, **both directions**,
pause the hot queue, insert `queues.total_limit + 1` higher-priority independent
steps there and one lower-priority admissible step on the other. Use the same
benign test handle. One forced selecting `work` must admit the latter while
the backlog stays pending. Reap it and verify persisted completion before
resuming and draining the hot queue. Assert capacity and cleanup; use bounded
joins/gates, not sleeps or eventual admission after thaw. Both cases fail with
the two-bucket scheduler. Do not stub selection or admission.

Keep the held destroy plus >L backlog and real reserve-send, reserve-receive,
receive, held send, `RecvCheck`, release-receive, release-send sequence. No
early check; on the poll saving send, both ordinary storage and verification
enter while destroy remains saturated. Rivals stay excluded while reserved,
then run after releases. Preserve failure/rollback release, eventual drain,
legacy routing and resized two-slot coverage. Keep the polling thread as sole
fixture DB user. Report worker IDs, persisted outcomes and failure cleanup.

**D — documentation owner.** `docs/transactions.md` for developer-facing
selection vs admission and `docs/operations/nodectld.md` for operators' queue
visibility, unknown signal, limits and mixed-version safety. Independent text
edits after acceptance; compare to final S/W behavior before commit. Remove
two-bucket implications without duplicating internals or dropping existing
pre-stop, upgrade and recovery instructions/anchors. Check links and command
semantics; leave test receipts in session tracking. No rollout actions.

**H — single history and qualification owner.** No new product edits by
default. Own the complete range inventory, retained producer and CI coverage,
clean reconstruction below and exact-head verification packet. Intake
inspection can overlap S/W/D; history mutation waits for all changes committed,
clean index/tree, lead freshness and exclusive local authorization. Final
checks wait for the final range; assign any new source gap through the lead.

### Local history plan

The manifest intake SHA is **not** the review base. The seven-commit topic
starts after `13a56ac52`; cached `origin/master` was already `bd8893d4d` at
inspection, not proof of freshness. Verify target, old published ref and that
the active replacement branch is unpublished, unmerged and exclusively owned
before rewriting it. Stop on mismatch or if the target already contains the
obsolete commit. Initial plan/state tracking must precede project commits.

1. Retain the old published ref unchanged and record a recoverable local
   pre-cleanup tip containing all accepted edits. No parked files, broad reset,
   clean, stash, default-branch operation or force push. Work only on the
   local replacement feature branch. Inspect the complete series and diff.
2. Interactive rebase from `13a56ac52` **including** the intake series. Use
   `--no-update-refs` throughout to avoid moving any other local refs. Fold
   `4a8a44404` defaults, the useful registry/admission specs from `da979fc0a`,
   S's replacement and the reconciled docs (`771a407d3` + D) into a coherent
   consumer change. Fold W into `d5fc40e8a` worker coverage. Preserve producer
   `0365bb16b` after consumer support. Combine `731ad57bf` selection and
   `5352db68a` payload assertions as backup qualification. Use logical final
   messages with rationale and required hooks/commit procedure. No exposed
   intermediate two-bucket implementation or superseded test expectation.
3. Compare trees against the saved tip on that same base (empty diff), inspect
   range-diff, series and every final patch. Rebase the cleaned series onto
   the freshly verified target if needed, assess intervening changes and
   repeat complete-range checks. Require target ancestry and **exit 1** from
   `git merge-base --is-ancestor da979fc0abc78c961af0e74681a5001f320e746b HEAD`
   (not a command error). A revert or appending a fix leaves that parent
   reachable; squashing from before it creates new descendants without it.
   Verify old published ref unchanged and no migration, pin drift or unrelated
   edits. No publication or default integration is part of this procedure.

## Verification gates for the revised series

1. **Focused, then repeat applicable quick checks on the final committed
   head.** Use repository Nix shells, disposable MariaDB only, record actual
   isolation, version and seeds. In `.#libnodectld` run `bundle exec rspec`
   on `spec/nodectld/` specs for `daemon`, `destroy_queue`, `queues`,
   `transaction_queue`, `config`, `command`, `confirmations`,
   `remote_commands/{get,queue}`, `commands/queue/{reserve,release}` and
   `commands/dataset/recv_check` (each `_spec.rb`). In `.#api` with
   `VPSADMIN_PLUGINS=all` and `none` check `spec/models/transaction_spec.rb`
   and `spec/models/transaction_chains/{dataset/{rotate,send},snapshot_in_pool/destroy}_spec.rb`.
   Check validation, override, declaration defaults, transfer order and locks.
   Run touched-component RuboCop, applicable hooks and range `git diff --check`.
2. **Qualification preparation.** Use `tests/README.md`'s pinned Ruby commands
   for `tests/ci-selection-test.rb`, `tests/ci-qualification-test.rb`,
   `tools/select_ci_tests.rb --check-inventory` and actual cumulative paths
   through the selector. Check daemon-only and full mapping union against
   `./test-runner.sh ls` and exact tags. Preserve `storage-zfs-destroy-queue`,
   node-control/core and policy-file obligations (including mock/wire and local
   prerequisites); no new lane, API topic or mapping needed unless a real gap
   appears. For changed node gem inputs follow `docs/agent-instructions/testing.md`
   source-isolation evaluation, fresh variants and dry graph before review.
   Retain inputs; stop on unexpected kernel, livepatch or unrelated builds.
3. **Independent review before long integration.** Lead requests mandatory
   read-only final review only after committed quick-green exact base/head,
   complete cleaned history, final diff, changed paths, migration conclusion
   (none expected), API assessment, cost/functional evidence, risk and docs
   placement inventory. Require explicit history, migration and compatibility
   conclusions. Return findings to owners and refresh affected checks/review
   after changes. Earlier reviews/tests do not certify this implementation.
4. **Later, authorized checks only.** Use the monitor procedure for uncertain
   or long checks. Realize the prepared source-isolation check and run required
   component and cumulative integration coverage. Include at minimum both
   `admin/nodectld-minimal-watchdog` scripts (`#recovery`, `#watchdog`),
   `admin/nodectl-read-and-queue-control`, `storage/backup-full-incremental-remote`,
   `storage/backup-remote-interrupted-recv` and the whole
   `storage/source-rotation-after-backup-prune`. Require successful prune and
   rotation, retained shared head, next incremental without creating another
   tree, remote retained and updated payloads, and non-head protection. Component
   scheduling fixtures do not prove remote data preservation. Reconcile all
   required IDs and local prerequisites with actual completed results. Use the
   newest compatible qualifying ancestor; absence needs a separately coordinated
   full bootstrap, not a self-diff or a repeated historical operation. Record
   inputs, run/attempt, logs, resources and timings; review whole-parent cost
   from comparable successful evidence only (unknown defaults to 10).

**Open gates, not product choices:** lead acceptance and owner windows;
freshness/unpublished-branch proof before cleanup; observed costs, exact-head
quick results and selector obligations; independent review and subsequent
authorized integration evidence. Stop on a failing guarantee, scope conflict or
uncertain operation; report evidence and the smallest needed next action.
