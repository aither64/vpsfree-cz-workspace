# node21 RabbitMQ recovery failure, 2026-11-28

## Conclusion

After partial/intermittent network failure, nodectld reached and authenticated
to RabbitMQ again, but repeatedly tried to open an already-open AMQP channel.
RabbitMQ rejected channel 1 with `CHANNEL_ERROR - second 'channel.open' seen`
and closed the connection. nodectld kept recovering without restoring sustained
messaging service until the reported operator restart at 17:38:57–17:38:59 CET.
This protocol recovery loop is established by matching client and broker logs.
The exact internal interleaving that produced the duplicate open is not proven.

The network interruption is independently visible as SQL and RabbitMQ route
errors. The rtnl watchdog also records a **54.44-second probe** before the
selected network symptoms, corroborating the reported high latency. The logs
do not identify an rtnl holder or prove the precise kernel chain causing the
outage. This investigation made no production or application changes.

## Timeline

All times below are **2026-11-28 CET (UTC+01:00)**. The collector reports
Europe/Amsterdam, which agrees with Prague on this date. Broker times are its
embedded application timestamps; nodectld times are outer syslog timestamps.
Host entries arrived out of order, and forwarding delay/clock drift is not
independently measured. [Log evidence](log-evidence.md) preserves original
timestamps, locations, excerpts and selection commands.

| CET | Observed event |
| --- | --- |
| 17:25:36.595 / 17:25:42.906 | rtnl-watchdog probes finish after 54.439449970s / 5.310181272s. The second probe entered `distressed` at 17:25:38.596. |
| 17:26:48.710 | An existing nodectld RPC has already waited 20 seconds. Earliest selected daemon symptom, not proven outage onset. |
| 17:27:55.580 | SQL connect fails with errno 101 (network unreachable). |
| 17:29:18.611 | NodeBunny logs `Channel creation timed out, recovering RabbitMQ connection`. |
| 17:29:39.124 | Bunny's reader reports `IOError: closed stream`, then `Will recover from a network failure (no retry limit)...`. |
| 17:29:44.131 | rabbitmq3 authenticates `node21.prg`; attempts to other brokers still report unreachable network through 17:33:49.467. Reachability was partial/intermittent. |
| 17:31:37.470 | Kernel reports an expedited RCU stall involving task P921832, 21072 jiffies. No rtnl attribution is established. |
| 17:34:22.644 | rabbitmq2 rejects channel 1's second `channel.open`; nodectld reports the same connection-close reason at 17:34:22.645. |
| 17:34:25.613 | SQL reconnects. This is not a universal network recovery timestamp. |
| 17:34:37.691–17:38:43.447 | Broker channel-1 duplicate-open errors recur. nodectld continues channel setup timeouts and publish wait/drop messages. |
| 17:38:57.867 | Wrapper logs `Killing daemon`; old daemon PID is 2104880. A shutdown `ThreadError: can't alloc thread` follows, not an established original cause. |
| 17:38:59.623–.648 | New broker connection authenticates and daemon PID 1531749 starts. |
| 17:41:59.384 / 17:42:39.563–.574 | Selected logs show post-restart transaction execution, then a transaction saved/confirmed and its chain closed. Earlier restored work is possible. |

## Decisive evidence and causal limits

On rabbitmq2, connection `<0.153223499.0>` from
`172.16.252.22:59614`, user `node21.prg`, logged at 17:34:22.643774:

```text
state: running), channel 1:
operation channel.open caused a connection exception channel_error: "second 'channel.open' seen"
```

The matching nodectld PID 2104880 entry at 17:34:22.645016 is:

```text
Recovering from connection.close (CHANNEL_ERROR - second 'channel.open' seen)
```

The same broker rejection recurs on rabbitmq3 through 17:38:43.446944.
At 17:38:56.396197 nodectld still logs
`publish_drop: connection recovery in progress, message dropped`.
Successful authentication and this channel-level rejection rule out credentials
or continuous TCP unreachability as the explanation for the later sustained
failure. The host-specific account and matching errors/times strongly associate
the broker connections with nodectld; client logs lack the local ports needed
for a complete independent socket-to-process map.

Some transactions continued in the old process at 17:35–17:36, potentially
queued or already running. Recovery gates may also have reopened transiently.
The evidence establishes impaired messaging and repeated invalid channel state,
not total application inactivity or that every recovery callback failed to run.
Restart discarded that process state and was followed by renewed application
processing; the exact time every consumer was restored is not logged here.

## Source diagnosis and recommendation

[Source evidence](source-evidence.md) maps the exact incident Bunny 2.24.0
artifact, `/nix/store/0cl1vkf0afvq63nc1fyr7jmrkysxiic8-ruby3.4-bunny-2.24.0`.
In its `lib/bunny/session.rb:790–802`, transport/AMQP startup precedes
`recover_channels` and the recovery-completed callback; its recovery flag is
cleared before channel restoration. `session.rb:638–655` handles the broker's
connection-close response and produces the observed recovery message.
`session.rb:852–858` reopens registered channels and restores their topology.
Thus a connection can authenticate successfully yet fail while restoring its
channel state and enter recovery again.

The inspected vpsadmin revision is
`07b9fca3a5d6e54d38aae96b5db6a520840c8e80`.
[NodeBunny](https://github.com/vpsfreecz/vpsadmin/blob/07b9fca3a5d6e54d38aae96b5db6a520840c8e80/libnodectld/lib/nodectld/node_bunny.rb#L100)
gates publishers until recovery completes, matching the observed wait/drop
messages. Its channel-creation mutex and timeout cleanup are separate from
Bunny's recovery lifecycle. Overlapping channel creation/cleanup and recovery,
or inconsistent registered-channel state left by an earlier attempt, are
plausible explanations for the duplicate open. The initial timed-out creation
holds its mutex while waiting, so its own retry is not proof of the race.
Backtraces identify deployed libnodectld 4.2.1, but its exact source revision
was not established; the canonical code mapping retains that limitation.

The smallest corrective scope to pursue is **one owner for connection/channel
reconciliation through completed consumer recovery**, with application channel
creation and closure serialized against it. A failed recovery generation must
not reopen an already-open channel on the same connection. Preserve the
publisher gate and transaction acknowledgment/replay behavior. This is a
recommended invariant, not a verified patch for a proven interleaving. A bounded
recovery deadline and supervisor restart would be an availability mitigation,
not a substitute for correcting channel state.

Confidence is high in the protocol-level reason for sustained non-recovery;
the exact software interleaving and kernel lock holder remain unknown. A
read-only comparison of deployed `node_bunny.rb` and `rpc_client.rb` could
confirm source applicability, but would not reconstruct the lost interleaving.
No further investigation was needed to report the supported causal chain.
Any future fix should test timeout/partial connectivity together with channel
creation during recovery against the pinned client. No fix or reproduction
was performed here.

[Investigation brief](design.md) · [Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-28-node21-network-investigation/)
