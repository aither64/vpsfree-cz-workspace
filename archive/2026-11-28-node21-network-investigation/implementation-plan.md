# Bunny upgrade and DB-gated AMQP watchdog implementation plan

> Historical plan. The [December policy](design.md#unified-watchdog-restart-decision)
> supersedes the independent transaction restart, the AMQP-only database gate
> and the earlier outage test. See [state](state.md) for current work.

The user requested Bunny 3.6.0 plus a watchdog which restarts for blocked AMQP
only when database operations work, using existing transaction-watchdog restart
mechanics with **no new backoff**. This supersedes the optional-backoff suggestion
in the earlier recommendation. The [design](design.md) records the settled
contract; [upstream](bunny-upstream.md) and [feasibility](watchdog-plan-evidence.md)
records supply source references at vpsadmin
`07b9fca3a5d6e54d38aae96b5db6a520840c8e80`.

## Behavior to implement

Upgrade nodectld from Bunny 2.24.0 to **3.6.0**, including necessary existing
adapter changes. Its recovery-ownership fixes make it the best candidate;
the exact incident race remains unproven. Do not add a custom recovery mutex
around Bunny or replace its Session in place.

Add one AMQP decision alongside the existing wrapper watchdog. Its restart
condition is: **a currently unresolved AMQP block aged at least 900 seconds,
and a fresh successful independent database read**. Preserve the old transaction
watchdog unchanged. It can still independently restart for stalled transaction
polling during a DB outage; the new DB gate applies only to the AMQP reason.

Reuse the existing monotonic timing: ordinary checks every 30s, warn at 600s (repeat every
90s), debug once at 810s, restart at 900s. Reuse the shared 10s control-request
deadline and `stop_daemon`: wrapper sets its stop flag, TERM, KILL after 60s if
needed, then normal service supervision restarts it. Do not add sleeps, restart
backoff, service settings or a second supervisor. Existing systemd RestartSec=5
and runit behavior remain unchanged.

### AMQP episode and restored state

- Record a recovery episode on the first recovery-start callback, or when a
  required AMQP operation begins and remains unresolved. Track actual required
  publish/channel/RPC-setup work through lock acquisition, gate waits and the
  underlying call. Do not time the VPS transaction's business execution.
  Store operation token/start/thread and recovery generation using short,
  dedicated metadata synchronization; no new RPC health traffic is needed.
- Without a latched failure/recovery, operation-only age follows the oldest
  still-outstanding required operation. Successful completion advances that
  start to the next oldest operation, or clears it when none remain; non-oldest
  completion leaves it unchanged. Continuous healthy overlap cannot age a
  finished operation toward restart. A latched failure/recovery retains its
  original age until the restored-state condition. The pre-stop snapshot must
  use the revised oldest start even if a DB result was obtained before it moved.
  Initialize successful
  normal startup as a ready generation. Application/business errors do not
  establish transport failure, and idle time does not start an episode.
- Retry starts, failed attempts, optional publication drops and transient
  completion callbacks do not reset the episode. Removing a failed operation
  from the active set is not proof of recovery; a failed/retried setup retains
  its episode until the restored-state condition below is met.
- Keep readiness generation-scoped. A local setup timeout alone does not undo
  an already completed connection pass, but it invalidates stable-idle/useful-
  progress eligibility. Retry exhaustion and the final failed token exiting
  do not restore that eligibility: require a later successful required AMQP/
  setup operation or RPC in the current completed generation, or a later
  completed recovery pass. Each distinct retry timeout invalidates intervening
  progress even under the same outer token; distinguish actual failure events
  from idempotent terminal bookkeeping. Preserve the latched episode age.
  Mark a forced-recovery timeout before
  invoking recovery; its delayed re-raise is terminal bookkeeping, not a new
  failure that can overwrite a newer completed pass. A successful setup retry
  plus RPC response in the current completed generation can restore without a
  new callback; setup alone may begin the idle stability interval there. Neither
  can override active recovery or an incomplete new generation.
- A currently blocked state is an unresolved recovery/gate, an outstanding
  required operation, or a failed episode which has not met the restored-state
  condition. Mere absence of application traffic on a healthy idle connection
  is not a block. A completed recovery pass alone cannot clear a still-
  outstanding operation.
- Clear the episode after a completed recovery pass, no active recovery or outstanding required
  operations, and either an existing successful RPC round trip in that recovery
  generation **or 30 continuous seconds in that restored, quiescent state**.
  Any new failure/recovery or unresolved required work interrupts that stability
  interval. The idle path requires no ordinary application traffic. When a
  completion callback occurs near the restart threshold, allow at most one
  30s settling window per episode to establish stable recovery. A new failure
  cancels that window; later callbacks cannot renew it or create a fresh 900s
  allowance. A blocked operation gets no such deferral.
- Bunny 3.6 rescues individual topology redeclaration errors and can still run
  the completion callback. “Restored idle” is therefore the observable state
  above, not proof that every exchange/queue/consumer was restored. An inactive
  missing entity can escape idle detection until required work exposes it.
  Actual RPC success is stronger progress evidence. Do not add a new health RPC
  or all-entity predicate framework; a partial-declaration failure followed by
  completion must never erase an outstanding required operation.
- Preserve the original AMQP start time through DB failure, missing/stale health
  and DB recovery. Suppress the AMQP restart while DB health is ineligible.
  When fresh DB success arrives, reevaluate the already-aged episode immediately
  on the next eligible status read, with no new grace period. Only restored AMQP clears
  its episode; DB outage is never reported as AMQP health.

### Database authorization for an overdue AMQP restart

Do not use a connected flag or `last_transaction_progress_monotonic`: the latter
advances while paused/full without querying SQL. Even the genuine transaction
check timestamp can stop when AMQP blocks that thread. No dependable independent
periodic DB read exists, so add one narrowly scoped probe only when needed to
authorize an overdue AMQP decision.

- Schedule a **single-flight asynchronous** native `Mysql2::Client` read using
  the existing host list, database, credentials and connection security options,
  on its own connection. Execute `SELECT 1 FROM transactions LIMIT 1`; successful
  execution with zero rows also counts. This tests authentication/schema/table
  read access, not every possible write or lock. Do not use `Db.new` or `Db#query`,
  whose reconnect loops are unbounded, or share `@cmd_db` across threads.
- Use the existing **10s request budget** as the probe's total eligibility
  deadline. Bound native connect/read/write phases by the remaining budget;
  make at most one finite host pass, with no retry sleep. Rotate the starting
  host between attempts so an unreachable first host cannot always consume the
  budget. The implementation must account for integer native timeout granularity
  and decline another phase/host when insufficient time remains.
- A native operation can overrun despite timeouts. After 10s its result is
  unknown/ineligible; discard a late success. Keep at most that one in-flight
  probe until it finishes, never spawn replacement threads over it, and do not
  inject asynchronous exceptions. Close its connection in ensure. Control
  requests and shutdown must not join or wait for it; existing bounded child
  termination remains available for other watchdog reasons.
- Return only attempt ID, state, monotonic start/completion and sanitized error
  category through `watchdog_status`. A successful attempt is usable for at
  most **30s after completion**, only for the same daemon/AMQP episode and with
  no newer pending/failed/overrun attempt. Failure, missing result, startup,
  stale result and unavailable control response all suppress the AMQP restart.
- The existing status request may schedule the asynchronous probe when the
  wrapper requests verification; it must return immediately from metadata.
  Consume an eligible success before scheduling another probe. Otherwise the
  next ordinary 30s tick may retry after a finished failure, without new backoff.
- A strict 30s success lifetime and a 30s ordinary poll can otherwise discard
  every fast result after control-call latency. For each **new** overdue-AMQP
  probe, allow at most **one** early existing `watchdog_status` read around
  probe-start +10s, using the normal 10s control deadline and **probe scheduling
  disabled**. Retain only the daemon/episode/attempt identity and this optional
  deadline; mark it consumed before calling. Consume a terminal eligible result
  immediately if the initiating ordinary response already supplies one.
- The early read must match that exact attempt and current overdue AMQP episode,
  with success still <=30s old at the decision. Failure, pending, overrun,
  unavailable/late/mismatched evidence suppresses the AMQP action; never rearm
  early polling or create a new probe from it. Cancel it when AMQP restores,
  the episode/daemon changes or shutdown begins. Normal 30s checks remain the
  only opportunity to start another probe, with the same single-flight rule.
- Keep the ordinary transaction-watchdog deadline and decision path untouched;
  the early read neither evaluates its policy nor resets its next tick. The
  existing interruptible wait can wake for the earlier of two deadlines. Give
  an already-due ordinary check priority; its consumption/supersession of the
  old attempt removes the early obligation. After a delayed early read, process
  an ordinary check that is now due instead of postponing it by another 30s.
  This is one local-control follow-up, not a new scheduler/health framework,
  SQL retry cadence, backoff or freshness relaxation.
  Recheck the AMQP snapshot after probe completion before deciding to stop.

## Packages, file ownership and sequence

The lead has released I1 and I2's disjoint policy/probe/spec work. I1 owns the
first hooks/index window; I2 shared integration follows I1 acceptance. Keep
overlapping source and Git mutation windows explicitly sequenced.

| Package / owner | Files and deliverable | Dependencies and acceptance |
| --- | --- | --- |
| I1: upgrade / implementer0 | `libnodectld/libnodectld.gemspec`, `packages/{libnodectld,nodectld,nodectl}/{Gemfile.lock,gemset.nix}`, necessary `node_bunny.rb`/`rpc_client.rb` adapter changes and their specs | U evidence; select 3.6.0 with resolved logger/openssl requirements, normal RPC and timeout cleanup pass. Record final dependency identity and private-API compatibility. Keep all actual libnodectld consumers consistent; no unrelated applications' dependency upgrades. |
| I2: watchdog / implementer1 | New narrow `libnodectld/lib/nodectld/{amqp_watchdog,watchdog_db_probe}.rb` and specs; NodeBunny/RPC metadata hooks after I1 handoff; `daemon.rb`, `remote_commands/{watchdog_status,watchdog_debug}.rb`, `nodectld/lib/nodectld/cli.rb`; focused existing specs | Disjoint policy/probe work is released; shared integration requires I1 acceptance. Implement the behavior above, leave `transaction_watchdog.rb` policy unchanged, prove DB suppression/age retention/idle reset and bounded existing stop path. |
| I2: verification/docs, same owner | `docs/operations/nodectld.md`; extend `tests/suite/admin/nodectld-minimal-watchdog.nix`; CI selection only as required for added runtime paths | Describe fresh-read meaning, thresholds, suppression, existing-watchdog caveat and recovery. Supply complete quick/VM evidence, dependency heads and branch-history inventory to lead. |

The lead approved the three generated package pairs after I1 established the
declared libnodectld prerequisite and nodectl's libnodectld dependency closure.
They remain in I1's generator/index window, with unrelated version churn
minimized. I1 owns the actual generator evidence and source fixes.

I2 prepares disjoint policy/probe/spec files while I1 works; NodeBunny/RPC edits
and shared specs follow I1 acceptance. Prefer
two small watchdog classes beside the existing transaction policy, not a generic
health framework. All source references above are under `libnodectld/lib/nodectld`
unless the table gives another prefix.

## Verification and delivery

Quick checks in `nix develop .#libnodectld`: focused RSpec for new watchdog/probe
specs plus existing `transaction_watchdog_spec`, `cli_watchdog_spec`, `daemon_spec`,
`db_spec`, `node_bunny_spec`, `rpc_client_spec`; component RuboCop for touched
Ruby. Use deterministic clocks/native-client doubles for 600/810/900 boundaries,
single-flight/late-result/cleanup, DB failure/staleness/newer-pending suppression,
dual outage then immediate eligibility, idle stability, blocked-operation
survival across callbacks, and unchanged transaction-watchdog decisions.
Include a partial-declaration-failure/completion callback while required work
remains pending. Precise channel-open-timeout/interleaving contracts belong in
these focused native/double specs; they are not an exact incident reproduction.
Cover near-immediate DB completion with nonzero control latency, at most one
early read with probe scheduling disabled, exact result binding, latency-based
suppression, and an unchanged ordinary transaction-watchdog schedule.
Run the declared gem metadata tasks identified by I1 for nodectld, its
libnodectld prerequisite and nodectl consumer, preserving generated lock/Nix
consistency across the three approved pairs. Check CI
selection for new runtime files and run `ruby tests/ci-selection-test.rb` if its
rules change. Do not run unrelated API/client suites for this internal change.

After intended changes are committed and quick checks pass, lead invokes the
retained independent reviewer for full final change/history review. Then run
the existing fixture's native `#recovery` and `#watchdog` scripts under the
normal long-check monitor, as specified below. Cover real Bunny 3.6.0 single-broker TCP interruption
and recovery, concurrent existing RPC cleanup and actual post-recovery work.
The existing host-list fixture supports an unavailable alternate endpoint
(`127.0.0.2`) alongside the real broker; I2 owns that small configuration addition.
No broker cluster or new fixture framework is needed. Also cover a deterministic
required-AMQP stall causing replacement
with fresh DB read, dual outage suppressing the AMQP reason, DB restoration
without a reset allowance, and healthy idle/paused operation. Isolate the old
transaction watchdog in the dual-outage assertion so its unchanged behavior
does not masquerade as a new AMQP restart. Verify actual RPC/transaction work
after recovery and unchanged uncertain-write/ack/replay semantics. Retain the
existing TERM/KILL coverage. This layered coverage does not reproduce the exact
multi-broker incident or establish its lost thread interleaving; report that
limit explicitly. I2 owns fixture verification and receipts.

### Settled fixture correction: native script selection

The lead approved the native `#script` route after `--test-config` failed during
pre-VM evaluation: this flake does not export the required test-framework
provider interface. Do not add flake `lib.testFramework` exports or another
provider/runner interface. I2 owns one correction/Git window in the existing
`tests/suite/admin/nodectld-minimal-watchdog.nix` fixture, using the same pinned
framework, consumer nixpkgs, machines and a shared Nix script function. Production
source, dependencies and product documentation remain unchanged.

Partition the complete **22-case coverage union**, preferably 6 startup/real-
recovery/fast-readiness cases in `#recovery` and 16 intentional watchdog cases
in `#watchdog`. Necessary shared readiness preconditions must run in each fresh
script; do not duplicate whole scenarios or depend on the other script's state.
I2's concrete metadata/case inventory is authoritative; routine regrouping to
retain every existing assertion needs no new user approval.

Both scripts remain CI-tagged. Before any VM, I2 must prove exact focused
`admin/nodectld-minimal-watchdog#recovery` and `#watchdog` names through existing
`ls`/`testsMeta`, and prove grouped/default full selection explicitly as
`./test-runner.sh test 'admin/nodectld-minimal-watchdog#*'`. Remove the unsupported
test-config Boolean route from intended source; keep its failed preflight only
as an evidence receipt. No duplicate selection checks by other owners.

Next run is the focused recovery set, estimated **5–10 minutes for 6 cases**,
then the remaining watchdog set once on the prepared candidate. Do not repeat
unchanged passing recovery for confidence; all required coverage must pass.
Keep normal thresholds for startup/real recovery and arm accelerated timing only
for deliberate watchdog cases after readiness. Preserve the original `b503001`
review/failed-VM receipts; fold the final fixture correction into I2's logical
commit, with ordinary review/check/monitor sequencing and exact final receipts.

### Runtime compatibility correction after the recovery run

I2's bounded source/runtime evidence identifies a concrete daemon crash under
normal 900s policy: optional `NodeStatus#update` called `publish_drop`, and
`Bunny::ChannelAlreadyClosed` escaped the regular worker before the recovery-
start callback. This was process exit 1, not watchdog escalation. Both Bunny
2.24 and 3.6 define this exception as a sibling of `ConnectionClosedError` and
check channel-open state before `basic_publish`. Version 3.6 additionally marks
registered channels closed before recovery cleanup/sleep/attempt notification,
exposing the existing optional-publish rescue gap. This does not prove the
original duplicate-open incident's exact cause.

The lead released this exact I2 correction batch in message
`e9e9e647-9b4a-487a-ac3b-f4385d03cfed`, with an exclusive source/index/hooks/
consolidation window. In
`libnodectld/lib/nodectld/node_bunny.rb`, add **only**
`Bunny::ChannelAlreadyClosed` to `publish_drop`'s existing typed rescue alongside
`ConnectionClosedError`. Preserve existing drop logging/false return, true on
success and publisher-gate ensure release. Do not condition this rescue on an
already-fired recovery callback. Do not retry/replay, change `publish_wait` or
RPC acknowledgment/uncertain-write semantics, broaden the rescue, or create a
watchdog episode solely from this optional drop. Add a focused real-Bunny-3.6
closed-channel/pre-callback spec proving one attempt, false/drop, gate release
and unrelated exception propagation. NodeStatus must not mark the dropped
report as published.

In the existing recovery fixture, retain a journal cursor and original wrapper/
inner-child identity before REJECT. A fresh same-child real TCP/reader loss
(`ECONNRESET`/network-recovery log) or existing recovery-start marker establishes
the interruption; the marker alone is no longer mandatory. Remove REJECT
promptly after that evidence and always in ensure. Keep recovery acceptance
unchanged: **new completed generation, actual RPC/application success and the
same daemon identity**. Fail immediately on child exit/change with an exception
the RSpec wait helper does not swallow, and capture complete journals/backtrace.
No private Bunny Session shim, longer timeout, replacement success or new
fixture/framework is allowed. The 6+16 coverage partition remains intact.

I2 owns this source/spec/fixture batch's checks, normal hooks and final-head
evidence; the current fixture-only release below governs the next mutation
window. The lead retains affected-review and verification release ownership.
Original failed-run/input/cleanup receipts remain retained. No additional source
investigation or separate check by the architect is required.

### Current released fixture-ordering follow-up

Lead message `18c5bca3-d181-4c74-9360-d675f09e54e3` released exactly one fixture
change: in shared `before_suite`, start services, await the existing actual API,
Rabbit setup/principal provisioning, supervisor and SQL prerequisites, then
start DNS and await bind/daemon readiness. No DNS-dependent readiness or
TCP-only substitute. I2 owns the exclusive source/index/hooks/amend and
conditional C7-lease feature-publication window. Production code, dependencies,
units, credentials, retry/start-limit policy and selectors/framework remain
unchanged; historical frozen/failed-run receipts are preserved.

Lead's final VM release remains pending the packet. The next existing 6-case
recovery run covers changed shared setup, followed by the unrun 16 watchdog
cases. Do not rerun unchanged product specs or add another selector/framework.
The design decision is settled; no further architecture work is requested.

Publish the feature branch with its exact evidence; integration into vpsadmin
master still requires explicit approval. No schema/wire-format/service-policy
migration is intended. Cluster nodes may retain older client versions; no fleet
cutover is required. Wrapper/daemon ship together; missing new fields in an old
or startup status response mean unknown and suppress only the new AMQP reason.
Any configuration pin and canary deployment are a later
authorized phase: use the configuration repository's channel workflow, prepare
builds/recovery receipt first, reserve the selected machine, and use the selected
package coordination guide. Verify package identity, fresh DB eligibility,
real messaging and restart behavior; retain exact old/new package paths for
rollback. Rollback restores the previous package and its old recovery limits;
it requires no DB migration, and cannot undo already executed external effects.
Release machine ownership after verified deployment and approved integrated
lineage, following the normal evidence rules. No merge/deploy/lifecycle action
is authorized by this plan.

No unresolved product choice blocks the plan. Probe timing/private-client
compatibility and concurrency behavior are targeted implementation acceptance
checks, not claims already verified by this planning work.
