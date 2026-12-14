# AMQP watchdog plan feasibility evidence

Package F, implementer1, 2026-11-28. Read-only canonical source inspection at
`refs/remotes/origin/master` = `07b9fca3a5d6e54d38aae96b5db6a520840c8e80`.
Ref unchanged from S; no fetch, code edits, tests, production access or
reproduction. Only this assigned record changed. Session/environment identity
and same-session roster verified; workspace guidance and vpsadmin AGENTS,
development/testing procedures and nodectld operations docs read.

## Existing watchdog and exact integration points

| Source at the revision above | Established behavior / plan use |
| --- | --- |
| `libnodectld/lib/nodectld/transaction_watchdog.rb:3-6,23-48` | Monotonic age, warn at 600s, debug once at 810s, restart at 900s; warnings every 90s. Reuse this policy/threshold behavior, without adding a general watchdog framework. |
| `nodectld/lib/nodectld/cli.rb:14-15,194-233` | Wrapper checks every 30s; calls `watchdog_status` with a 10s control deadline; evaluates transaction state and escalates through `stop_daemon`. Add an AMQP-specific decision alongside this existing decision, with explicit DB eligibility. |
| `cli.rb:183-192,226-231,142-167` | Existing escalation sets wrapper `@stop = true`, sends child TERM, waits at most 60s then KILL. Wrapper returns after reaping rather than starting its own delayed retry loop. Reuse this path, not a thread-only exception or new backoff. |
| `nixos/modules/vpsadmin/nodectld/nixos.nix:55-65` | systemd `Restart=always`, existing `RestartSec=5`, `KillMode=mixed`, stop timeout 90s. Preserve these; no additional backoff. Existing runit service supervision is documented in `docs/operations/nodectld.md`. |
| `libnodectld/lib/nodectld/remote_commands/watchdog_status.rb:5-12` | Returns scalar monotonic timestamps only. Extend with bounded, nonblocking snapshots; do not run SQL or acquire AMQP I/O locks here. |
| `remote_commands/watchdog_debug.rb:5-17`; `cli.rb:275-289` | Existing bounded debug request/backtrace logging can include AMQP thread/episode metadata before escalation. Failure to collect diagnostics must not block the wrapper. |
| `cli.rb:172-180` | Daemon sets `Thread.abort_on_exception = true`. An unhandled worker exception normally aborts the process, but a caught exception/cleanup can still fail or block. Use the deterministic wrapper escalation path, rather than relying on an exception remaining unhandled. |

Coverage remains disabled with no wrapper/watchdog. Startup or an unresponsive
control socket supplies unknown AMQP/DB evidence, not permission for an
AMQP-specific restart. The existing transaction watchdog independently handles
stale or unresponsive polling and stays unchanged, including its existing
ability to restart while DB is down. The resolved scope applies the DB-health
gate only to the new AMQP watchdog restart reason.

## DB evidence: usable signal and missing guarantee

`daemon.rb:175-189` executes a read-only prepared `SELECT update_time FROM
information_schema.tables WHERE table_schema = ? AND table_name = ?`, validates
a nonnil result, then updates `last_transaction_check_monotonic`. It runs when
checking the transactions table even if no jobs are pending. It is a genuine
successful DB read timestamp, but has no explicit latest-failure/in-flight state.

Do **not** use `last_transaction_progress_monotonic` as DB health:
`daemon.rb:128-155,279-283` advances it when queues are full, paused or draining
without a query. The wrapper currently prefers that progress timestamp over
the actual check (`cli.rb:204-207`). Paused/full queues stop regular checks.
A transaction thread blocked in other work cannot refresh its DB check even
when DB is healthy; no guaranteed independent DB-health read was identified.
Other workers' occasional DB work does not provide a dependable cadence, so a
passive timestamp alone cannot fully implement the requested protection.

`libnodectld/lib/nodectld/db.rb:14-30,122-175` is unsuitable as the watchdog
probe: `Db.new` loops indefinitely over hosts and sleeps/retries; ordinary
`query`/`prepared` also reconnect and retry after errors. Native connect/read/
write defaults are each 15s (`config.rb:11-20`), longer than the 10s control
request deadline even individually. A successful `Connected` log is not a
current health snapshot. Never share the transaction thread's `@cmd_db`
Mysql2 connection with a monitoring thread.

Smallest complete plan if independent current DB evidence is required:

- Add one single-flight asynchronous probe associated with the daemon's
  watchdog health reporting. It owns a separate native `Mysql2::Client` and a
  read-only query, and uses the existing configured hosts, DB name, credentials
  and explicit no-TLS policy (`db.rb:131-146`). It must not call `Db.new` or its
  reconnect wrapper. A bounded authenticated `SELECT 1` establishes basic DB
  operation; the existing read-only transactions-table check establishes a
  closer application permission/schema contract if that is the chosen meaning
  of “DB operations work.” Architect owns this explicit choice.
- Use native connect/read/write timeouts and a finite host pass/total budget;
  do not multiply the defaults by all hosts and call that a 10s check. Do not
  depend on Ruby `Timeout.timeout` interrupting a blocked native call. The
  wrapper polls a snapshot and remains responsive even if the probe overruns.
  One still-running probe means unknown; do not spawn overlapping replacements.
- Publish atomic short metadata snapshots with generation, attempted/completed
  monotonic times and healthy/failed/in-flight/unknown state, under a dedicated
  small lock with no I/O inside it. A newer pending/failed attempt invalidates
  older success for restart eligibility. Expire success conservatively, e.g.
  within one existing 30s check interval; require fresh eligible evidence at
  the restart decision, not a cached success from before a DB outage.
- Close native connections in ensure on success/failure. Keep credentials and
  raw SQL/customer data out of snapshots/logs. Do not block watchdog_status,
  wrapper shutdown or escalation joining a stuck probe. Lifecycle follows the
  daemon; supervisor kill is already bounded. Probe cadence can reuse the 30s
  watchdog rhythm, especially while AMQP is suspect; no added retry backoff.

This adds a narrowly scoped health probe, not a generic health framework or
changes to every business DB caller. Exact timeout budget/freshness and probe
placement need the architect's brief; no probe has been implemented or tested.

## AMQP observation and timing

Existing `node_bunny.rb:68-96,100-136,159-192` supplies channel-create waits,
required publish waits/retries, optional publication drops, recovery-start and
recovery-complete callbacks, and a recovery generation. There are no monotonic
AMQP progress timestamps or watchdog snapshots yet. `RpcClient` reply wait is
after required publish (`rpc_client.rb:215-245`), so its response timeout does
not bound a gate-blocked publication.

Suggested small additions: record first unresolved recovery episode and oldest
required AMQP operation start, completion/useful progress and affected thread
identity; expose those through the existing status/debug command. Use a
dedicated metadata lock. Snapshot reads must never wait for NodeBunny's
publisher Monitor, channel-creation mutex, Bunny channel/transport locks, or a
SQL query. Recovery can be entered synchronously from a write, and a timed-out
creator holds its creation mutex while waiting for recovery generation; the
callbacks must not acquire that mutex. See [S evidence](source-evidence.md).

An idle healthy connection is not blocked merely because no application message
was sent. Optional dropped metrics alone do not establish a stuck required
operation. Session-open or an individual recovery callback is not sufficient
useful progress if required work remains blocked; transient completion happened
during the incident's reconnect loop. Clear the episode only on the architect's
explicit useful-progress condition, not every retry-start callback.

Reuse the 30s/600s/810s/900s/90s existing timing. Preserve unresolved AMQP age
across DB failure/unknown, suppress the new AMQP restart then, and reevaluate
the already aged deadline on fresh DB success. Do not grant a new 900s grace,
reset AMQP health on DB recovery, or add backoff. At restart require both a
currently unresolved aged AMQP block and fresh successful DB evidence, with no
newer invalidating DB attempt/failure. Warning/debug output should distinguish
suppressed DB health from recovered AMQP. Keep transaction acknowledgment,
uncertain-write retry and replay behavior unchanged.

## Focused verification homes and commands for the future change

- `libnodectld/spec/nodectld/transaction_watchdog_spec.rb`: existing boundary,
  warning interval, debug-once and recovered/reset policy tests.
- `libnodectld/spec/nodectld/cli_watchdog_spec.rb`: wrapper timestamp selection,
  one shared RPC deadline, responsive/nonresponsive local socket cases. Add
  DB healthy/failed/unknown/stale/in-flight suppression, retained AMQP age,
  no idle false positive, recovery reset and existing stop-path selection.
- `libnodectld/spec/nodectld/daemon_spec.rb:219-290`: distinguishes actual
  successful DB poll from paused/full/skipped progress and failed poll.
  `db_spec.rb` covers connection options. Extend these or a narrowly scoped
  probe spec for timeout/single-flight/cleanup behavior with native client
  doubles. `node_bunny_spec.rb` and `rpc_client_spec.rb` cover the actual AMQP
  gate/generation and RPC setup behavior; retain them for the Bunny upgrade.
- From the component shell `nix develop .#libnodectld`, run focused
  `bundle exec rspec spec/nodectld/transaction_watchdog_spec.rb
  spec/nodectld/cli_watchdog_spec.rb spec/nodectld/daemon_spec.rb
  spec/nodectld/db_spec.rb spec/nodectld/node_bunny_spec.rb
  spec/nodectld/rpc_client_spec.rb` as one command, plus any new probe spec.
  The shell selects the component; follow its documented vpsAdminOS dependency
  and automatic disposable MariaDB setup. Lint touched Ruby with the declared
  component RuboCop. None of these commands was executed for package F.
- Existing VM home `tests/suite/admin/nodectld-minimal-watchdog.nix`, registered
  in `tests/all-tests.nix:36`; command
  `./test-runner.sh test admin/nodectld-minimal-watchdog`. Fixture lines 22-49
  accelerate watchdog thresholds and stall the real transaction loop; examples
  185-225 verify pause preservation, responsive-status stall, TERM/KILL,
  service replacement and completed work. Extend this home for AMQP-blocked +
  DB healthy versus simultaneous DB outage, with restored work after recovery.
  It is a longer VM test, not executed here; future owner must use the normal
  monitor/review ordering and CI selection procedure.

No new test framework, production fault injection or broad integration campaign
is necessary to prepare the plan. Main gaps: architect settles DB probe contract
and budget and AMQP useful progress. DB health gates only the new AMQP watchdog;
existing transaction-stall recovery stays unchanged. Bunny 3.6 compatibility
facts remain package U's ownership.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-28-node21-network-investigation/
