# P3 draft: stopping osctld on INT or TERM

**New proposal for decision. Not accepted, implemented or verified.** L0 here
means an isolated process with injected dependencies, not a running host. This
brief concerns daemon termination, not a request to shut down the machine.

## Boundary and observed problem

The vpsAdminOS checkout is at `3d58f8ff02b334350ab910142fd29af1014e1bba`
**plus local changes**. The CLI and its spec match HEAD; the daemon and its spec
do not. The hold coordinator is a local addition. Recheck these inputs before
implementation; HEAD alone does not identify this source.

One P3 implementer, to be assigned by the lead, would own exactly these files
under `osctld/` for the duration of this change. Keep the two sides of the
handoff together. Sequence any overlapping work and index operations separately;
do not fold unrelated local changes into this package.

| File | Responsibility |
| --- | --- |
| `lib/osctld/cli/daemon.rb` | Per-run signal handoff, stop worker, result and process exit |
| `lib/osctld/daemon.rb` | Startup admission, listener ownership, wait and teardown |
| `spec/osctld/cli/daemon_spec.rb` | Real signal delivery to isolated children and CLI cleanup |
| `spec/osctld/daemon_spec.rb` | Step, publication, failure and ordering assertions |

`Cli::Daemon.run` currently joins a new stop thread **inside** the trap. If
the signal interrupts main inside an injected startup step, `Daemon#stop`
can wait on that step's mutex while main waits for `stop`. The CLI spec calls
captured traps after setup with synchronous thread doubles. The daemon specs
exercise concurrent stop separately. Neither exercises this dependency cycle.

Simply deleting `join` would let main exit before teardown completes. With no
coordinator, the listener is built in a detached thread: stop can miss the
listener, then join a server nobody closed. Conversely, if fencing fails before
`@server.stop`, a main thread waiting only for the server may never see failure.

## Proposed handoff

Keep setup on main. Use one private per-run handoff in the CLI, not a service,
polling loop or new protocol. Give `setup` an optional internal handoff; preserve
the existing no-argument entry points. Use two ordinary Ruby `Thread::Queue`s:
one request to the worker and completion notifications to main.

1. After daemon creation, before installing handlers or entering setup, create
   the queues and one waiting worker. Save previous handlers as installed. Both
   traps share local `armed` and `requested` flags. While armed, the first trap
   sets `requested`, pushes `:stop` and returns; all later INT/TERM are no-ops.
   Use only variable access and native unbounded queue push in the trap, never
   a mutex, logging, teardown, thread creation, join or the libosctl queue.
   The worker consumes **one** request; even duplicate delivery cannot run two
   stops. The latch is visible to setup before the worker gets scheduled.
2. The worker runs the existing stop sequence once, with process exit deferred
   to main (e.g. internal `stop(exit_on_success: false)`; direct `stop` retains
   its exit). Mark stopping; if injected, cancel coordinator startup and acquire
   the existing shutdown ticket. Wait for any admitted step to leave, then
   quiesce injected expiry/watchdog workers before component teardown.
   Preserve pre-stop hooks, listener close/join, management drain before user
   control and other dependencies, then finish the acquired ticket once, also
   on exceptional unwind. Never retry a failed finish in `ensure`.
3. Keep `Thread.abort_on_exception` unchanged. Contain exceptions at the stop
   and listener thread boundaries, retain the original errors and **always**
   notify main in `ensure`. Mark failures before notifying so they also block
   later startup steps. Missing normal completion is not success. At the
   server wait, main waits for **either** completion, not a blind server join.
   A notification is only a wakeup; collect both actual outcomes. On an earlier
   setup error or cancellation, go directly to the same settlement path.
4. On main, outside every step, disarm before closing the request queue. Close
   wakes an idle worker without stopping the daemon and preserves an already
   queued stop. Join the worker even if setup returned or the listener finished
   first. Keep duplicates inert during settlement. Restore installed handlers
   on return/error, including partial installation; do not leave a worker on
   setup failure. Do not join the stop worker from anything it must drain.
   No queue wait, join or component teardown under the startup, registry or
   shutdown locks. A stop request never interrupts a lock owner with `raise`.

## Admission, resources and failure

- Use one short startup gate in both paths. Under its mutex, check the signal
  latch, `stopping?` and recorded errors; reserve the step if admitted. Run the
  step **unlocked**. In `ensure` clear the active flag and signal a condition
  variable under the mutex. Stop closes admission under the same mutex before
  fencing and waits in a predicate loop (wait releases the mutex). This lets an
  admitted step unwind, including `HoldCoordinator.start!`'s own quiesce on
  failure, without joining under the gate. No later step may start. Check again
  at listener publication and before committing initialization. Do not consume
  the one-time start config on cancellation before its final step. Keep the
  injected proof, restriction and supervision order; never fall back to nil.
- Bind, apply mode `0600` and construct the server synchronously within `serve`.
  Own the socket locally from successful bind. If cancellation wins the final
  admission check, do not launch the accept loop. Otherwise publish the server
  and thread as one step relative to teardown; a stop arriving just after that
  check must see both. No detached bind or later import after cancellation.
  On partial construction or spawn failure, close the local descriptor and
  clear partial state. Only unlink the path this run bound, if still its socket;
  never remove an occupied path after a failed bind or a replacement socket.
  Retain the bound path's device/inode and compare with `lstat` before unlink
  in the daemon-owned directory. Replace the unconditional `rm_f` here only.
  Split the existing daemon spec that expects publication after a paused build:
  require local rollback before admission and both handles after admission.
- After worker settlement, main closes any residual owned listener **before**
  joining it, clears references and quiesces remaining injected workers. Give
  cleanup one owner at a time: do not race the setup `ensure` against `stop`.
  Keep ordinary no-signal return and direct setup cleanup. Clear the handoff
  reference once settled. A failed fence is fatal: allow an entered step to
  unwind, clean up local resources, but do not
  run normal component teardown, claim a fence, alter restart markers or retry.
- Distinguish cancellation at admission from genuine setup, bind, server,
  worker or cleanup failure. Ignore only the specific expected cancellation
  after a completed stop. Retain the primary error and report secondary errors;
  fail visibly and nonzero, even if the server returned normally. On successful
  signal stop use the existing `exit!` convention once, only after settlement.
  Do not infer success from process status alone.

## Proposed L0 acceptance (not run)

Use the real CLI and daemon coordination in disposable Ruby children. Inject
fake host components and a temporary journal, marker and UNIX socket under a
private directory. Never use host paths, real pools, clients, links or services.
Use parent/child pipes and explicit barriers, not sleeps. After a phase-ready
event send the signal to that child PID only. Have the paused main thread
acknowledge from ordinary code after the handler returns (e.g. waiter on a
test queue pushed at the end of the wrapped trap) **before** releasing the
step. A worker wake alone does not prove main resumed. Record ordered milestones
outside the trap; inspect exit and reap the child.

| Case | Required observations |
| --- | --- |
| INT and TERM separately, during an entered setup callback | Trap returns while paused. Cancellation begins; no teardown until release. No later serve/import/initialization. Include a delayed stop worker to prove latch admission independently. |
| Each signal during bind and just after publication | Pause after bind before publication, then separately after publishing both handles. No late accept thread in the first case; close before join in the second. No leftover owned socket, no removal of a foreign path. Exercise nil as well as injected startup. |
| Each signal at server wait; repeat and mix signals while stop is gated | One stop, one injected ticket and finish, workers quiesced, listener closed, management drained in order. Server return cannot end the CLI while teardown is paused. No signal-induced machine shutdown or marker change. |
| Failure | Inject bind conflict, failure after bind, failed thread creation, server exception and stop/fence error while the server is still waiting. Main sees the original error without a hang or false success. No ordinary teardown after failed fencing. Also check partial trap install and setup failure without a signal. |
| Normal completion | With no signal, normal server return retires the idle helper and restores handlers without calling stop. Direct stop and ordinary nil startup retain existing behavior. No hold lookup, storage or hold workers on nil. Check both marker modes and existing command shutdown/join/abort regressions. |

Future quick batch from `osctld/` in its Nix/Bundler environment:

```sh
bundle exec rspec spec/osctld/cli/daemon_spec.rb spec/osctld/daemon_spec.rb \
  spec/osctld/cli/supervisor_spec.rb spec/osctld/net_interface/hold_coordinator_spec.rb
```

Use the existing Ruby style and hook checks when released. Estimate seconds
to under a minute warm for the focused examples, not shell
preparation or builds. Bound each child by a 5 s monotonic parent deadline;
on expiry kill and reap only that child, close pipes, report the last milestone
and stop the batch. Reassess at 60 s or on unexpected build/setup work. Record
exact tested source including local files/fixtures, environment, commands,
seed, results, elapsed time and gaps. No timing bound on real providers follows.
Budget one focused implementation and spec pass (xhigh), then one quick batch.
Stop and return the design question if this needs a new service, modifications
outside the four files, a changed provider contract or unbounded test retries.

## Decision and limits

Lead decision needed before release: accept the shared startup gate, synchronous
nil-path bind, pre-publication cancellation and one CLI helper, and confirm the
failure/exit policy and file owner. These change timing, not flags, supervisor
forwarding, management API, stored formats or shutdown-marker semantics.
No new provider, configuration,
cross-node rollout or migration. A code rollback restores the old signal risk.

L0 cannot prove real supervisor/service restart, stuck-provider recovery or
host behavior. A later isolated VM check could exercise forwarding, shutdown,
restart and socket reuse with holds disabled. That needs separate authorization
after intended commits, quick checks and independent review. Pool/CT lifecycle
fencing, durable protected capacity (including real pressure and power loss), registration,
issuance, consumption and activation are separate, unreleased decisions. No
deployment, operational intervention or production wiring is proposed here.

## Addendum: qualifying the P3 parent for L0

**Draft for decision.** This is a sequence for qualifying branch commits, not
permission to edit, test, stage or commit. Even an exact A + B + C gives P2
**fixtures, not a joined daemon**. The four L0 files alone would leave missing
requires and fixtures on the P1 base named above. Taking all local files would
also change ordinary configuration loading and pull in unrelated providers.

Proposed owner: `implementer2` for P3 safety fixes, candidates, checks and
follow-up; `implementer1` for the separate P2 consumer checks. `architect0`
handles design questions. The lead decides scope, accepts evidence and grants
exclusive index windows in P1 → P3 → P2 order. Keep P1 sources unchanged.
The earlier 67 examples describe one overlay and the old CLI harness only;
they neither qualify the support code nor cover the corrected harness.

### Safety before qualification

First address B's journal spec alone, then C's CLI spec alone in a separate
window. Neither old harness may run, even through a broad selector. The journal
cleanup can signal a PID after reaping; the CLI timeout can interrupt between
reaping and clearing the PID. Inspect both journal callers and the CLI helper;
prove safe control flow and syntax before each corrected target runs.

Use a sole waiter per forked child, one monotonic deadline for barriers, pipe
reads and status (journal at most 10 s, CLI 5 s). Before cleanup signals, check
that exact PID with `waitpid2(pid, Process::WNOHANG)`. Status or `ECHILD` ends
ownership without a signal. Only nil for the still-owned child permits cleanup
KILL, followed by bounded reaping. Close pipes even on failure. Preserve the
first diagnostic and last milestone. Cover completed, already reaped/non-child
and outstanding paths without sending a signal to any unrelated process.

### Whole-file allowlists and required quick checks

Paths below are relative to `osctld/`; each block lists only the new delta
against its predecessor. Run `bundle exec rspec` from there on the exact spec
paths in each block plus the named unchanged regressions. Checks are not extra
commit paths. Apply the common conditions below to each checkpoint.

**A — v1 contracts on P1 (11 paths).** Identity supplies UUID validation to
wire; policy and reconcile depend on wire, not on the store or configuration.

```text
lib/osctld/net_interface/protection_identity.rb
lib/osctld/net_interface/hold_wire.rb
lib/osctld/net_interface/hold_policy.rb
lib/osctld/net_interface/hold_reconcile_wire.rb
spec/osctld/net_interface/protection_identity_spec.rb
spec/osctld/net_interface/hold_wire_spec.rb
spec/osctld/net_interface/hold_policy_spec.rb
spec/fixtures/netif_hold/policy_v1.json
spec/fixtures/netif_hold/qualified_policy_v1.json
spec/fixtures/netif_hold/reconcile_v1.json
spec/fixtures/netif_hold/wire_v1.json
```

Pin the four fixture Git blobs in listed order:

```text
355b4f765e25fcde4740a4303a92c47c03c75703
24cf3f9da207fca662cfa0748ec3bf1e7b189d2e
6e101ddecd06387c5182f40b31570b711989f160
5b94488161430db90f2a78b8a9ecf5d461d616bf
```

Require both policy revisions asserted by the spec, no wildcard authority from
empty qualified selectors, strict identity, shape, version, phase and size
checks. In isolation call `HoldReconcileWire.validate_response!` on every
reconcile entry. Reject extra keys, contradictory clean sequence, next ID while
held, unverified or missing expected facts and reuse of the recorded action ID.
Accept only the v1 request without extra fields. Do not import B's store spec
to do this. Only the first three fixtures are direct inputs to P2's isolated
suite; pin the actual A commit and P2 overlay for that separate check.

**B — injected support on A (16 paths).** Keep the tested registry glue whole:
`net_interface.rb` requires the snapshot, which needs identity and lock
ownership. Coordinator uses the registry and lifecycle; lifecycle uses the
intent store, journal, event and capacity code and A's contracts. The
coordinator spec also needs the engine and both reconcile and wire fixtures.

```text
lib/osctld/manipulable.rb
lib/osctld/net_interface.rb
lib/osctld/net_interface/network_snapshot.rb
lib/osctld/net_interface/hold_capacity.rb
lib/osctld/net_interface/hold_events.rb
lib/osctld/net_interface/hold_journal.rb
lib/osctld/net_interface/hold_intent_store.rb
lib/osctld/net_interface/hold_lifecycle.rb
lib/osctld/net_interface/hold_engine.rb
lib/osctld/net_interface/hold_coordinator.rb
spec/osctld/net_interface/network_snapshot_spec.rb
spec/osctld/net_interface/hold_events_spec.rb
spec/osctld/net_interface/hold_journal_spec.rb
spec/osctld/net_interface/hold_intent_store_spec.rb
spec/osctld/net_interface/hold_engine_spec.rb
spec/osctld/net_interface/hold_coordinator_spec.rb
```

Include unchanged `spec/osctld/manipulable_spec.rb`, `spec/osctld/net_interface_spec.rb`
and `spec/osctld/commands/net_interface_spec.rb`. Ordinary list shape stays
unchanged. Explicit detail must yield nil without `network_link_evidence`,
a trusted epoch, matching live membership or both locks; no waiting on a busy
registry. Check leased identity changes and cleanup. With temporary storage
and injected guards/effects only, check atomic event/state publication, fault
and crash reopen, exact replay, rejection of conflicting or revoked IDs,
byte limits and retained completion space. No new admission on stale generation,
worker loss, incomplete inventory, missing backing or unconfirmed sync. No
second apply on recovery. Encoded byte accounting does not reserve disk space;
fixture ACK and issuance operations do not enable daemon commands.

**C — signal shutdown on A + B (4 paths).** Keep the CLI and daemon together.
Both specs require B's coordinator; the daemon spec reads A's reconcile data.

```text
lib/osctld/cli/daemon.rb
lib/osctld/daemon.rb
spec/osctld/cli/daemon_spec.rb
spec/osctld/daemon_spec.rb
```

Use the four-spec command and full L0 matrix above on this isolated candidate
with the corrected CLI harness, including unchanged supervisor and B's
coordinator specs. Require ordered milestones for both signals, duplicate
suppression, listener ownership, ticket settlement, teardown and normal return.
Preserve no-argument `exit!` (status 1) only after successful signal settlement;
only typed admission cancellation can be expected then. An entered callback,
provider, fence or cleanup error remains diagnostic and nonzero even when it
races cancellation. Never infer success from status alone.

### Conditions for each index decision

- Use an isolated copy of the exact tracked parent plus only that checkpoint's
  whole files, including untracked candidates. No implicit peer files, other
  checkout load paths or installed copies of candidate code. Pin source blobs,
  fixtures, lockfiles, native inputs and the matched prebuilt patched Ruby
  3.4.13 / frozen Bundler 4.1.2 environment. No shared install or build.
- `osctld.rb` loads the net-interface directory. Compare default loading with
  P1 under the same isolated conditions, without starting services. Resolve
  every new require locally. Existing registrations remain; require no **new**
  command registration, provider lookup, workers, journal access or host
  changes from loading. In C the normal coordinator factory stays nil. The CLI
  stop helper is not a hold worker. No new flag, marker, wire or storage
  requirement for a normal node, and no coordinated node upgrade.
- Use private disposable paths, fake host dependencies and owned children
  only. Expect seconds per warm batch; stop and reassess at 60 s, on failure,
  cleanup uncertainty, unexpected setup or a missing prerequisite. Record
  exact commands, seed, counts, time, diagnostics and cleanup. Require passing
  assertions without skips or pending cases, scoped syntax, diff and Ruby
  style checks, and available mandatory hooks. Reuse an exact corrected safety
  result only for matching inputs and coverage; do not rerun an unchanged
  passing batch just for staging.
- If separately released, commit A, then B, then C, each against its checked
  parent. Verify the exclusive index, paths, modes and blobs before commit,
  run mandatory hooks and compare the resulting tree with the candidate.
  Stop on drift, hidden dependency, new authority, hook failure or overlap;
  preserve unrelated edits and report to the lead rather than widening scope.
  Keep the last good parent. If reversal is authorized, withdraw dependent
  changes first, then revert in reverse dependency order as needed. Reverting
  C restores the signal risk. No live data repair, reset or deployment here.

### Held outside A–C

Keep these ten paths separate. `lib/osctld/config.rb` affects ordinary startup:
require separate Config checks for absent, valid and invalid `network_pressure`
without disrupting ordinary service. Under `lib/osctld/net_interface/` hold
`hold_qualification_record.rb`, `managed_binding.rb`, `managed_binding_store.rb`,
`protection_config.rb` and `veth_peer.rb`. Hold their counterparts under
`spec/osctld/net_interface/`: `hold_qualification_record_spec.rb`,
`managed_binding_store_spec.rb`, `protection_config_spec.rb` and
`veth_peer_spec.rb`. These belong with separate evidence, binding, identity
and peer work, not the L0 dependency chain.

A joined parent still needs real policy validation and digest agreement,
qualification and authority, live identity and CT/pool lifecycle fencing,
protected durable capacity and recovery. Separately gate registration of
`netif_hold_status` (aggregate v1 and v1 with target and action ID), guarded
`netif_hold` and `netif_hold_reconcile` (v1), issuance and consumption. A wire
validator cannot serve status; recorded history is not current authority.
P3 and P2 owners must join the actual peer and consumer on pinned sources,
count one mutation on a qualifying replay, none on stale, missing, malformed
or conflicting authority, and no duplicate on retry or restart. Preserve OOM
handling independently. No joined credit, ACK, activation or rollout follows
from these checkpoints. Independent review of intended commits and quick
results precedes separately authorized longer VM, outage and durability tests.
