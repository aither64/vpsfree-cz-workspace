# nodectld RabbitMQ recovery: source evidence

Package S, implementer1, 2026-11-28. Read-only source diagnosis correlated with
implementer0's [incident log evidence](log-evidence.md). No source changes,
commits, builds, reproduction, direct node access or production mutations.

## Conclusion and confidence

The established failure after the network interruption is repeated AMQP
connection closure for a duplicate `channel.open` on channel 1, followed by
unsustained channel/topology recovery and blocked/dropped nodectld publications.
This is stronger than a hypothesis that TCP simply never reconnected. Broker
authentication and the protocol error prove that some connections reached AMQP.
Network reachability was partial/intermittent: broker3 authenticated the node
account from 17:29:44 while other endpoints still returned no-route errors.

Bunny 2.24.0 restores registered channels after reopening the connection and
only then calls nodectld's recovery-completed callback. nodectld's publisher
gate therefore explains the continuing `publish_wait`/`publish_drop` symptoms.
The source permits overlapping recovery/channel-state activity, which is a
plausible cause of duplicate opens. The logs do **not** identify the two exact
callers or prove a particular thread interleaving. They also do not prove that
every attempt failed before the completion callback: intermittent `connection
currently closed` publisher messages are compatible with transient gate
reopening. There was no sustained recovery before the operator restart.

## Source identities and applicability

- Canonical bare repository: `repos/vpsadmin.git`, inspected read-only at
  `refs/remotes/origin/master` =
  `07b9fca3a5d6e54d38aae96b5db6a520840c8e80` (commit timestamp
  2026-11-28T15:31:37Z, `packages: update gem dependencies`). No fetch or checkout
  was performed; this is the locally retained canonical revision.
- `packages/nodectld/Gemfile.lock:4,7,26` pins amq-protocol 2.10.0 and Bunny
  2.24.0, with libnodectld's `~> 2.24.0` constraint.
  `packages/nodectld/gemset.nix:32-44` pins the Bunny gem hash
  `10hnkm1ky0ivihxbfw3hka5bl2vi9wh6dlg42xdckagak2pf8bq7`.
- Incident logs identify the exact deployed Bunny artifact:
  `/nix/store/0cl1vkf0afvq63nc1fyr7jmrkysxiic8-ruby3.4-bunny-2.24.0`.
  That artifact exists locally and its source was inspected directly. All
  Bunny references below are under
  `lib/ruby/gems/3.4.0/gems/bunny-2.24.0/lib/bunny/` in that store path.
- Logs also identify deployed
  `/nix/store/71ihawwac9kh8hrbq56k11a2x4k0xv66-ruby3.4-libnodectld-4.2.1`
  and `/nix/store/gwf0a88s0h4jnb91h5mviyb1nxvi1431-ruby-3.4.12`.
  The libnodectld artifact is absent locally. Its exact Git revision is
  **not established**. Canonical vpsadmin line references below describe the
  inspected revision, with matching distinctive recovery log messages in the
  deployed daemon; they are not a claim of byte-for-byte deployed identity.
- Relevant canonical recovery code last changed in
  `0ad049f8851acbed66c96c5db1234398a3ca770a` (2026-08-24,
  publisher recovery gate) and `b9daf599d242d4d7ca5b2c034c5cd95f8f678538`
  (2026-07-19, fresh RPC channel setup recovery).

Canonical source links use the inspected revision:
[NodeBunny](https://github.com/vpsfreecz/vpsadmin/blob/07b9fca3a5d6e54d38aae96b5db6a520840c8e80/libnodectld/lib/nodectld/node_bunny.rb),
[RpcClient](https://github.com/vpsfreecz/vpsadmin/blob/07b9fca3a5d6e54d38aae96b5db6a520840c8e80/libnodectld/lib/nodectld/rpc_client.rb),
[daemon](https://github.com/vpsfreecz/vpsadmin/blob/07b9fca3a5d6e54d38aae96b5db6a520840c8e80/libnodectld/lib/nodectld/daemon.rb).

## Normal recovery and failure paths

| Layer | Exact source reference | Behavior and implication |
| --- | --- | --- |
| Initial connection | `node_bunny.rb:23-59` | Creates one Bunny session using configured hosts/credentials; installs before/after recovery callbacks; retries initial TCP failure after 15 seconds. No explicit retry cap is configured. |
| Transport read failure | Bunny `transport.rb:238-249,261-262`; `reader_loop.rb:37-52` | Read errors close the affected transport and reach `handle_network_failure`; closed-stream IOError is handled, rather than inherently terminating the reader without recovery. |
| Recovery owner and retries | Bunny `session.rb:732-757,780-824` | Marks disconnected, stops reader/heartbeat and consumer pools, sleeps 5 seconds by default, replaces transport and calls `start`; recoverable failures retry indefinitely by default. `DEFAULT_RECOVERABLE_EXCEPTIONS` includes StandardError (`session.rb:72`). |
| Connection versus topology | Bunny `session.rb:314-336,790-802,1302` | AMQP connection becomes open and a new reader starts before channel recovery. The internal `recovering_from_network_failure` flag is set false at line 792, before `recover_channels` at 801 and callback at 802. Connection-open status alone does not prove application recovery. |
| Channel restoration | Bunny `session.rb:852-858`; `channel.rb:235-247,1626-1638,1696-1705` | Under the session's channel monitor, opens each registered channel, restores QoS/confirms/transactions, exchanges, queues/bindings and consumers/work pools. A failed channel prevents normal completion of that pass. |
| Broker protocol rejection | Bunny `session.rb:638-655,917-928` | `connection.close` logs the broker reply, cleans up consumers/readers/transport and starts network recovery again. The exact observed `Recovering from connection.close (CHANNEL_ERROR - second 'channel.open' seen)` message is emitted here. |
| Publisher gate | `node_bunny.rb:100-136,176-192` | Before recovery sets `@connection_recovering`; required publishes wait without a deadline, optional publishes drop. Only after recovery clears the flag, increments generation and broadcasts. The gate covers publishing, not every channel lifecycle operation. |
| Timed-out new channel | `node_bunny.rb:68-96,155-203` | Serializes application channel creation. On open timeout, records newly registered channels, closes transport and waits for a completed recovery generation. Before recovery unregisters those timed-out channels to avoid stale opens/continuations. This wait holds the application channel-creation mutex. |
| RPC lifecycle | `rpc_client.rb:128-166,215-245,14-31` | Creates channel/exclusive reply queue/consumer; retries setup timeouts. Required publish precedes the response wait, so the RPC response hard timeout does not bound a blocked publisher gate. Ensure cleanup deletes reply queue and closes channel directly. |
| Local management | `remote_control.rb:30-57,66-111`; `daemon.rb:82` | nodectl uses a separate local UNIX socket and threads. A responsive control path does not establish working AMQP channels or publications. |
| SQL transaction work | `db.rb:122-158`; `daemon.rb:111-121,159-163,299-321` | SQL reconnection/polling is separate from Bunny. A SQL `Connected` line is network/application evidence but not proof of RabbitMQ recovery. |

`docs/operations/nodectld.md` independently documents the separation between
responsive local control and transaction-loop progress, and the need to verify
actual work after restart. This investigation adds incident evidence only; it
does not change the maintained runbook.

## Incident correlation and discriminating signatures

Times below retain the host/broker +01:00 offset on 2026-11-28. implementer0 owns
the full timestamp ordering, delayed-delivery caveats and source log locations.
This package reads their existing extracts, rather than extracting logs again.

1. At 17:29:18.611137, `Channel creation timed out, recovering RabbitMQ
   connection` maps to `NodeBunny#recover_connection`, line 165. The application
   was already attempting connection-wide recovery after an unanswered open.
2. Repeated no-route failures to individual 172.16.9.175/.176/.177 endpoints
   establish the network trigger. Broker3 authentication at 17:29:44.130858
   shows partial reachability during the same period. The last selected
   `Could not establish TCP connection ... Network is unreachable` line is
   17:33:49.467399; do not call this a total broker outage until that time.
3. `closed stream (IOError)` backtraces match the deployed artifact exactly:
   `cruby/socket.rb:67` (`IO.select`) -> `read_fully` ->
   `transport.rb:240/262` -> `reader_loop.rb:76/41/38`. They describe a reader
   on a closed socket. They do not, by themselves, identify why that socket was
   closed or prove the initiating software bug.
4. At 17:34:22.645016 host time, Bunny logs the broker's
   `CHANNEL_ERROR - second 'channel.open' seen`. Broker2's corresponding event
   at 17:34:22.643774 identifies node account `node21.prg`, connection
   `0.153223499.0`, channel 1. Broker3 repeats channel 1 errors at
   17:34:37.690631 and 17:38:43.446944. These establish duplicate-open protocol
   failure across distinct reconnects. Account/time correlation is strong;
   client logs do not expose the local ports to prove each socket mapping.
5. `publish_wait: waiting for connection and channel recovery` and
   `publish_drop: connection recovery in progress, message dropped` match the
   gate above and explain unavailable publications. Some intervening
   `connection currently closed` messages mean transient completion/gate
   reopening must remain possible. Repeated protocol closures show it did not
   settle into a usable recovered connection.
6. SQL reconnects at 17:34:25.612932. This independently shows the broader
   network/SQL path recovering while RabbitMQ protocol failures continue.
7. Wrapper `Killing daemon` is at 17:38:57.866882; replacement daemon starts
   around 17:38:59.648402, with broker authentication at 17:38:59.622623.
   Subsequent explicit transaction execution at 17:41:59 and save/confirm/close
   at 17:42:39 are the supplied application-work evidence.
8. `ThreadError: can't alloc thread` appears in shutdown at 17:38:57.873798:
   timeout-0.6.1 `Timeout::State#create_timeout_thread` -> Bunny queue deletion
   -> `RpcClient#close` -> `VpsStatus#fetch_vpses` -> daemon worker.
   `RpcClient.run` ensure cleanup (`rpc_client.rb:14-31`) explains this path.
   Its late occurrence does not establish thread exhaustion as the original
   recovery cause; no earlier matching ThreadError was supplied.

Useful distinctions: persistent no-route logs indicate transport reachability;
broker authentication indicates a session reached authentication; duplicate
channel-open errors indicate protocol/channel-state failure; gate logs indicate
publisher suppression; completed application work is stronger recovery evidence
than any of the preceding messages alone.

## Likely mechanism, limits and recommendation

The likely software failure class is recovery and channel-state operations
overlapping or becoming inconsistent after the initial channel-open timeout.
Bunny's `open_channel` (`session.rb:570-581`) registers a channel, sends its
open and waits on a connection-wide continuation queue. Open-ok replies enter
that shared queue without retaining the channel number (`session.rb:647-648`).
`recover_channels` later calls open on every registered channel. Reopening a
channel already opened on that same connection yields the observed broker error.

There are concrete opportunities for such inconsistency, but no uniquely proven
one in these logs:

- A new application channel can be created in the window after session-open
  but before `recover_channels` acquires its channel monitor; it can then be
  opened again by recovery. NodeBunny's creation mutex does not gate this window
  on `@connection_recovering`. However, the initial timed-out creation holds
  that mutex while awaiting generation completion, so its own retry cannot
  explain duplicate creation during that particular wait.
- A channel open/cleanup write can synchronously enter recovery through
  `Transport#send_frame`/`write` (`transport.rb:158-217`), while reader-driven
  recovery also exists. The session clears its recovery flag before topology
  restoration; neither that flag nor NodeBunny's publisher gate makes the
  complete channel lifecycle a single atomic recovery operation. Retries use
  shared session transport/channel state. This supports overlapping recovery
  as an alternative; the precise entrants and order remain unknown.
- An earlier stale/misdirected open continuation or already inconsistent
  registered-channel state could participate. The existing NodeBunny timeout
  handling is specifically intended to remove timed-out registrations and reset
  the shared queue, so the timeout log alone is not proof that this protection
  failed in one particular way.

Recommended follow-up behavior: make one owner reconcile the connection and its
channel registry through completed topology/consumer recovery; application
channel creation/closure must not race that process, and a failed generation
must not reopen already-open channels on the same live connection. Preserve the
publisher gate and existing transaction acknowledgment/replay semantics. Do not
claim that simply removing the gate or retrying application work fixes this
protocol failure. A bounded recovery deadline/supervisor fallback can restore
availability, but is mitigation rather than proof of the exact race or its fix.
No fix is implemented or verified here.

The smallest optional discriminator is a read-only comparison of the deployed
libnodectld artifact's `node_bunny.rb` and `rpc_client.rb` against the inspected
revision, using an already authorized access path. That would establish source
applicability, not reconstruct the lost thread interleaving. It is not required
to report the established failure and was not run. A future code fix needs a
focused recovery test against the pinned client, including timeout plus
partial broker reachability and channel creation during restoration; that is
outside this investigation package.

## Checks and handoff

Verified session identity and live roster; read workspace/repository guidance,
project map, design brief, relevant docs, exact Git objects and exact incident
Bunny artifact. Correlated implementer0's reports and existing local filtered
extract. No tests were warranted for a read-only evidence package. No branch,
migration or deployment changed; no mandatory change review is triggered by
routine investigation/evidence alone. Remaining limits are deployed libnodectld
Git identity and the exact duplicate-open interleaving; neither weakens the
established protocol failure layer.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-28-node21-network-investigation/
