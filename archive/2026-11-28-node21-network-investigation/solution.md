# Recommended next step for nodectld RabbitMQ recovery

Implementation is now activated by the user's explicit “implement it”, under
the unchanged accepted plan. The earlier recommendation itself made no project
or production changes. This builds on the accepted
[incident findings](investigation.md) and [source assessment](source-evidence.md).

The user's subsequent implementation-plan request settles the watchdog scope:
fresh successful SQL work must authorize an AMQP-triggered restart, and **no new
backoff** is wanted. The [implementation plan](implementation-plan.md) and
[current design](design.md#implementation-contract-for-the-follow-up-plan)
supersede the earlier optional fallback/backoff suggestion. Existing transaction
watchdog decisions remain unchanged; the fresh-DB gate is specific to the new
AMQP reason. I1 and disjoint I2 work are released; merge, deployment and lifecycle
actions are not authorized by the implementation instruction.

## Recommendation

Prefer a tested upgrade from **Bunny 2.24.0 to 3.6.0**, with only the
necessary NodeBunny adapter changes. Upstream has addressed overlapping recovery
attempts, a failure class directly relevant to this incident. Do not promise
that the upgrade fixes the exact duplicate-channel-open sequence without a
focused test: that interleaving was not captured in the incident.

The planned nodectld watchdog bounds unproductive AMQP recovery and escalates
to its existing process supervisor only with fresh successful SQL evidence.
This is an availability safeguard, not proof that the channel-state bug is
fixed. Custom channel/recovery locking is a later option if the supported
upstream client still fails the focused test.

## Version and compatibility evidence

As checked on 2026-11-28, **[3.6.0 is the latest stable
release](https://github.com/ruby-amqp/bunny/releases/tag/3.6.0)**, published
2026-11-09; 2.24.0 remains the newest 2.x gem. The most relevant upstream fix
is in [3.2.0](https://github.com/ruby-amqp/bunny/releases/tag/3.2.0):
“Overlapping (concurrent) connection recovery attempts could leave a client
permanently disconnected.” It adds recovery ownership through a mutex and
fixes negotiation/retry behavior. The inspected 3.6.0 source retains that owner
through channel/topology restoration and the completion callback, unlike the
incident's 2.24.0 path. Version 3.6.0 also fixes a consumer work-pool thread leak
on reopen and stale delivery-tag handling. Neither release explicitly names
this incident's duplicate-open signature; the shutdown-only ThreadError does
not establish that the thread-leak fix explains this outage.

The [bounded upstream assessment](bunny-upstream.md) includes official metadata,
tagged source and the adapter compatibility inventory. This is a major upgrade:

- Ruby 3.4.12 satisfies the new Ruby >=3.2 minimum. The current `~> 2.24.0`
  dependency constraint blocks 3.x; lock/Nix package updates must also resolve
  the logger and openssl requirements. No dependency build was tested here.
- NodeBunny's connection options, recovery callbacks and channel-creation API
  remain, as do the private `@channels`/`@channel_mutex`, unregister-channel and
  continuation-reset machinery it uses. Their presence is not a compatibility
  contract: timed-out registration cleanup, channel-ID release and callback
  reentrancy/lock ordering still need a focused adapter test.
- Version 3.0 moved topology tracking into Session and changed delivery-tag
  behavior. Validate exclusive RPC reply-queue restoration/cleanup, correlation
  IDs and acknowledgment behavior. Preserve the existing request retry policy;
  newer client recovery does not authorize replay of uncertain writes.

## Accepted implementation scope

1. Update libnodectld's Bunny dependency constraint and
   `packages/nodectld/{Gemfile.lock,gemset.nix}` for 3.6.0. Inspect the existing
   `libnodectld/lib/nodectld/{node_bunny,rpc_client}.rb` adapter and
   RPC channel setup/cleanup against the selected release; change only what
   the supported upgrade needs. Other applications' Bunny pins are outside
   this patch unless a shared dependency contract requires them.
2. Keep one client responsible for transport and topology recovery. Preserve
   publisher gating until channels/consumers are usable and preserve existing
   transaction acknowledgment, redelivery and uncertain-write reconciliation.
   Do not add automatic replay of an operation merely because its reply was
   lost, or replace the Bunny Session in place while components retain its
   channels, exchanges, queues and consumers.
3. Implement the DB-gated nodectld recovery deadline under the current plan.
   Track a monotonic recovery episode or the oldest required AMQP operation
   blocked by recovery. Repeated retry callbacks must not reset its deadline;
   transient recovery-completed callbacks are progress, not sufficient proof
   of durable health. The current design defines actual RPC progress or bounded
   stable idle restoration, without clearing a blocked required operation.
   Preserve AMQP age across SQL outages; the bound applies to AMQP setup/recovery,
   not legitimate long-running VPS operations.
4. On exhaustion, emit concise reason/generation/timing evidence and signal
   the supervising wrapper to replace the entire daemon through its bounded
   TERM/KILL path. Use existing 600/810/900s watchdog escalation and supervision,
   with no new backoff. An independent fresh SQL read authorizes only the AMQP
   restart; DB failure/unknown suppresses it. Do not rely on a worker exception, unbounded graceful joins,
   or asynchronous exceptions injected into recovery threads.

Simple `create_channel` gating is insufficient. The current creator holds its
creation mutex while awaiting the recovery-generation callback; acquiring that
mutex inside the callback can deadlock. Bunny can also enter recovery
synchronously from a write on the application thread, so waiting for that same
operation to finish can self-deadlock. RPC cleanup deletes queues/closes channels
outside the publish gate. Any adapter change must account for those paths and
lock ordering; a check of `connection.open?` does not serialize them.

## Focused acceptance checks

- Normal startup, channel creation, RPC request/reply, cleanup and required/
  optional publishing work with the new pinned client and supported Ruby.
- An unanswered channel open followed by partial broker reachability and
  restored connectivity converges to working consumers and a successful
  application RPC. Exercise channel creation and cleanup during recovery;
  assert no repeated duplicate opens, permanent gate or callback/creator
  deadlock. Use a bounded disposable-broker test, not production fault injection.
- In-flight work across disconnect/recovery follows existing acknowledgment,
  redelivery and uncertain-result handling. Check no newly introduced premature
  acknowledgment, silent loss, or unconditional replay of uncertain writes.
- For the planned watchdog, repeated failed/transient recoveries
  cannot defer escalation indefinitely; whole-daemon replacement occurs within
  its bound only with fresh SQL success; dual outages suppress that AMQP reason
  without resetting age. Short successful recovery and healthy idle nodes do not
  restart. Test a blocked required publish as well as channel setup.

No fix is proven by the incident logs alone. Successful manual restart supports
the availability fallback; upstream changes and source inspection support
prioritizing the upgrade. Implementation is authorized; verification remains
required before claiming the fix works.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-28-node21-network-investigation/)
