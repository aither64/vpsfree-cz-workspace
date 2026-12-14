# node21 incident log evidence, 2026-11-28

Package B/L, implementer0. Read-only central log investigation; only this evidence
file is edited. No commits, production changes, metrics queries, code inspection,
or fault injection. Scope: 17:20–17:46 CET, including restart and subsequent work.

## Findings and limits

The logs prove network reachability failures followed by an AMQP recovery loop
that survives renewed broker authentication. The decisive broker error is
`operation channel.open caused a connection exception channel_error: "second
'channel.open' seen"`, normally on channel 1. nodectld repeatedly reports that
same connection-close cause and continues waiting/dropping publishes until its
wrapper kills the daemon at 17:38:57.866882. A fresh connection authenticates at
17:38:59.622623 and new daemon PID 1531749 logs subsequent application work.

This identifies the observed failure mechanism. Which client thread/state caused
the duplicate open is the source package's question; these logs alone do not
prove that internal race or a minimal fix.

Connectivity was partial or intermittent: rabbitmq3 authenticates this node's
account at 17:29:44.130858 while attempts to rabbitmq1/2 still report no route.
Do not describe the entire interval through 17:34 as total broker unreachability.
No exact rtnl holder/waiter stack or physical link transition was found in the
bounded captures. The runit rtnl-watchdog independently records a 54.439449970s probe completed
at 17:25:36.594758 and another 5.310181272s probe completed at 17:25:42.905808.
This corroborates high probe latency before the network symptoms, while the
central kernel log also shows an RCU stall. Neither identifies the holder or
proves the precise chain that interrupted networking.

## Sources, clocks and collection

Read through `ssh -o BatchMode=yes -o ConnectTimeout=10 root@log.int.prg.vpsfree.cz`:

- H: `/var/log/remote/cz.vpsfree/nodes/prg/node21/log` (nodectld, host kernel).
- R: `/var/log/remote/localhost/log` (runit/svlogd, node FQDN inside message).
- B1/B2/B3: `/var/log/remote/cz.vpsfree/vpsadmin/int.rabbitmq{1,2,3}/log`.

Collector `date --iso-8601=seconds` returned `2026-11-28T17:46:39+01:00`;
`readlink -f /etc/localtime` ended in `zoneinfo/Europe/Amsterdam`. Prague and
Amsterdam are both CET (UTC+01:00) on this date. All selected outer syslog
records explicitly carry `2026-11-28…+01:00`; RabbitMQ also embeds its own
application timestamp with `+01:00`. The runit inner timestamp is UTC, e.g.
outer `2026-11-28T17:46:39.823944+01:00` accompanies
`localhost 2026-11-28_16 46:39.82387 …`.

H contains out-of-order timestamps (17:29 records physically follow some 17:35
records); selected H records were sorted by their explicit timestamp. No inner
nodectld event timestamp is present, so its envelope time cannot be separated
from emission/forwarding/buffering delay. This pass did not establish whether
the outer envelope was stamped at original syslog emission or collection. B
excerpts preserve both envelope and embedded broker times; their decisive
matching errors are within milliseconds. No independent clock-drift measurement
was made. R did not yield nodectld-tagged messages in the selected range; H is
the primary nodectld source.

## Timestamped sequence (all 2026-11-28, CET)

| Time | Evidence and interpretation |
| --- | --- |
| 17:25:36.594758 / 17:25:42.905808 | R: completed rtnl probes took 54.439449970s / 5.310181272s; the second entered `distressed` at 17:25:38.596443. This proves high probe latency, not the lock holder. |
| 17:26:48.710237 | H: existing PID 2104880 RPC `list_pools` already waiting 20s; waiting reaches 60s at 17:27:28.713334. Earliest selected symptom, not exact outage onset. |
| 17:27:55.579734 | H: SQL connection failure errno 101; retries every 30s. |
| 17:29:18.611137 | H: channel creation times out and NodeBunny starts recovering RabbitMQ. |
| 17:29:39.123650–.124344 | H: closed-stream reader exception/backtrace, then unlimited network recovery. |
| 17:29:44.130858 | B3 embedded time: account `node21.prg` successfully authenticates. This proves at least this path is reachable, not restored consumers. |
| 17:30:04.153306–17:33:49.467399 | H: explicit `Network is unreachable` errors to .175/.176, alongside successful B3 authentications. Last such selected row is 17:33:49.467399 to .175. |
| 17:31:37.469553 | H kernel: expedited RCU stall on task P921832, 21072 jiffies; no rtnl holder attribution in captured stack material. |
| 17:34:22.643774 | B2: duplicate `channel.open`, channel 1, connection 0.153223499.0. H logs matching connection-close recovery at 17:34:22.645016. |
| 17:34:25.612932 | H: SQL reconnect succeeds. No later `Could not establish TCP connection` row in selected H. This bounds observed route-error recovery, not all connectivity. |
| 17:34:37.690631 through 17:38:43.446944 | B3/B2: repeated duplicate opens; H keeps publishing in recovery/wait state. |
| 17:35:52.822902 | H: another channel-creation timeout; RPC setup times out at .826293 and 17:35:57.869976. |
| 17:38:11.144822 | H: IO read timeout, not evidence that the unlimited recovery limit was exhausted. |
| 17:38:56.396197 | H: still dropping publish while recovery is in progress. |
| 17:38:57.866882 | H wrapper PID 2103830: `Killing daemon`. B1/B2 log TCP closures at ~17:38:57.869. Operator initiation is reported context, not proven command text. |
| 17:38:57.873798 | H wrapper shutdown reports `can't alloc thread (ThreadError)` while closing an RPC queue. Do not automatically make this the original incident cause. |
| 17:38:59.608929–.648402 | H: wrapper and new daemon PID 1531749 start. B2 authenticates new connection at embedded 17:38:59.622623. |
| 17:39:01.688401 / 17:39:04.653003 | H: pool ready, then regular update; startup work alone does not prove RabbitMQ consumers. |
| 17:41:59.383881 | H: earliest explicit post-restart transaction execution selected: VPS restart command. |
| 17:42:39.562759–.574101 | H: chain 13083756 / transaction 75053376 saved, confirmations run, chain closed. This establishes renewed application processing; it does not prove no work happened earlier. |

Existing PID also executes/saves transactions at 17:35–17:36 while publishing
remains blocked; this was impaired operation rather than a completely stopped
daemon. These may be queued or already running jobs; source/message tracing
would be needed to identify their ingress.

## Exact representative excerpts

H, initial symptoms and failed recovery:

```text
2026-11-28T17:26:48.710237+01:00 cz.vpsfree/nodes/prg/node21 nodectld[2104880] [rpc] request waiting secs=20 id=f030ec8b command=list_pools
2026-11-28T17:27:55.579734+01:00 cz.vpsfree/nodes/prg/node21 nodectld[2104880] [sql] MySQL error #2002: Can't connect to server on '172.16.9.127' (101)
2026-11-28T17:29:18.611137+01:00 cz.vpsfree/nodes/prg/node21 nodectld[2104880] [node-bunny] Channel creation timed out, recovering RabbitMQ connection
2026-11-28T17:29:39.123650+01:00 cz.vpsfree/nodes/prg/node21 nodectld[2104880] Got an exception when receiving data: closed stream (IOError)
2026-11-28T17:29:39.124061+01:00 cz.vpsfree/nodes/prg/node21 nodectld[2104880] Exception in the reader loop: IOError: closed stream
2026-11-28T17:29:39.124115+01:00 cz.vpsfree/nodes/prg/node21 nodectld[2104880] /nix/store/0cl1vkf0afvq63nc1fyr7jmrkysxiic8-ruby3.4-bunny-2.24.0/lib/ruby/gems/3.4.0/gems/bunny-2.24.0/lib/bunny/cruby/socket.rb:67:in 'IO.select'
2026-11-28T17:29:39.124173+01:00 cz.vpsfree/nodes/prg/node21 nodectld[2104880] /nix/store/0cl1vkf0afvq63nc1fyr7jmrkysxiic8-ruby3.4-bunny-2.24.0/lib/ruby/gems/3.4.0/gems/bunny-2.24.0/lib/bunny/transport.rb:240:in 'Bunny::Transport#read_fully'
2026-11-28T17:29:39.124211+01:00 cz.vpsfree/nodes/prg/node21 nodectld[2104880] /nix/store/0cl1vkf0afvq63nc1fyr7jmrkysxiic8-ruby3.4-bunny-2.24.0/lib/ruby/gems/3.4.0/gems/bunny-2.24.0/lib/bunny/reader_loop.rb:76:in 'Bunny::ReaderLoop#run_once'
2026-11-28T17:29:39.124344+01:00 cz.vpsfree/nodes/prg/node21 nodectld[2104880] Will recover from a network failure (no retry limit)...
2026-11-28T17:30:04.153306+01:00 cz.vpsfree/nodes/prg/node21 nodectld[2104880] Could not establish TCP connection to 172.16.9.176:5672: Network is unreachable - connect(2) for 172.16.9.176:5672
2026-11-28T17:33:49.467399+01:00 cz.vpsfree/nodes/prg/node21 nodectld[2104880] Could not establish TCP connection to 172.16.9.175:5672: Network is unreachable - connect(2) for 172.16.9.175:5672
2026-11-28T17:34:22.645016+01:00 cz.vpsfree/nodes/prg/node21 nodectld[2104880] Recovering from connection.close (CHANNEL_ERROR - second 'channel.open' seen)
2026-11-28T17:34:25.612932+01:00 cz.vpsfree/nodes/prg/node21 nodectld[2104880] [sql] Connected to 172.16.9.127
2026-11-28T17:35:52.822902+01:00 cz.vpsfree/nodes/prg/node21 nodectld[2104880] [node-bunny] Channel creation timed out, recovering RabbitMQ connection
2026-11-28T17:35:57.869976+01:00 cz.vpsfree/nodes/prg/node21 nodectld[2104880] [rpc] [2/10] Timeout while setting up RPC channel
2026-11-28T17:38:11.144822+01:00 cz.vpsfree/nodes/prg/node21 nodectld[2104880] Got an exception when receiving data: IO timeout when reading 7 bytes (Timeout::Error)
2026-11-28T17:38:43.455098+01:00 cz.vpsfree/nodes/prg/node21 nodectld[2104880] Recovering from connection.close (CHANNEL_ERROR - second 'channel.open' seen)
2026-11-28T17:38:56.396197+01:00 cz.vpsfree/nodes/prg/node21 nodectld[2104880] [node-bunny] publish_drop: connection recovery in progress, message dropped
```

B3 authentication during route errors, B2 first duplicate open, B3 last duplicate
open and B2 fresh connection after restart (source path prepended by grep):

```text
/var/log/remote/cz.vpsfree/vpsadmin/int.rabbitmq2/log:2026-11-28T17:34:22.644870+01:00 cz.vpsfree/vpsadmin/int.rabbitmq2 rabbitmq-server[234059] 2026-11-28 17:34:22.643774+01:00 [error] <0.153223499.0> Error on AMQP connection <0.153223499.0> (172.16.252.22:59614 -> 172.16.9.176:5672, vhost: 'vpsadmin_prod', user: 'node21.prg', state: running), channel 1:
/var/log/remote/cz.vpsfree/vpsadmin/int.rabbitmq2/log:2026-11-28T17:34:22.645093+01:00 cz.vpsfree/vpsadmin/int.rabbitmq2 rabbitmq-server[234059] 2026-11-28 17:34:22.643774+01:00 [error] <0.153223499.0>  operation channel.open caused a connection exception channel_error: "second 'channel.open' seen"
/var/log/remote/cz.vpsfree/vpsadmin/int.rabbitmq2/log:2026-11-28T17:38:59.622767+01:00 cz.vpsfree/vpsadmin/int.rabbitmq2 rabbitmq-server[234059] 2026-11-28 17:38:59.622623+01:00 [info] <0.153258982.0> connection 172.16.252.22:40770 -> 172.16.9.176:5672: user 'node21.prg' authenticated and granted access to vhost 'vpsadmin_prod'
/var/log/remote/cz.vpsfree/vpsadmin/int.rabbitmq3/log:2026-11-28T17:29:44.131250+01:00 cz.vpsfree/vpsadmin/int.rabbitmq3 rabbitmq-server[234397] 2026-11-28 17:29:44.130858+01:00 [info] <0.164002235.0> connection 172.16.253.22:42220 -> 172.16.9.177:5672: user 'node21.prg' authenticated and granted access to vhost 'vpsadmin_prod'
/var/log/remote/cz.vpsfree/vpsadmin/int.rabbitmq3/log:2026-11-28T17:38:43.450167+01:00 cz.vpsfree/vpsadmin/int.rabbitmq3 rabbitmq-server[234397] 2026-11-28 17:38:43.446944+01:00 [error] <0.164068297.0> Error on AMQP connection <0.164068297.0> (172.16.253.22:40472 -> 172.16.9.177:5672, vhost: 'vpsadmin_prod', user: 'node21.prg', state: running), channel 1:
/var/log/remote/cz.vpsfree/vpsadmin/int.rabbitmq3/log:2026-11-28T17:38:43.451064+01:00 cz.vpsfree/vpsadmin/int.rabbitmq3 rabbitmq-server[234397] 2026-11-28 17:38:43.446944+01:00 [error] <0.164068297.0>  operation channel.open caused a connection exception channel_error: "second 'channel.open' seen"
```

Those connections are associated with nodectld by the host-specific authenticated
account and matching errors/times. Client logs lack a local port, so an exact
client socket ↔ broker connection map is not independently proven. B2 first
failure uses `172.16.252.22:59614 -> 172.16.9.176:5672`, channel 1; B3 last uses
`172.16.253.22:40472 -> 172.16.9.177:5672`, channel 1.

H, restart and renewed application processing:

```text
2026-11-28T17:38:57.866882+01:00 cz.vpsfree/nodes/prg/node21 nodectld[2103830] [general] Killing daemon
2026-11-28T17:38:57.873798+01:00 cz.vpsfree/nodes/prg/node21 nodectld[2103830] [#<NodeCtld::Cli:0x0000792d52769708>] /nix/store/7b6p08dv754sdmqlw1j44ll7p0w2p661-ruby3.4-timeout-0.6.1/lib/ruby/gems/3.4.0/gems/timeout-0.6.1/lib/timeout.rb:87:in 'Thread.new': can't alloc thread (ThreadError)
2026-11-28T17:38:57.874080+01:00 cz.vpsfree/nodes/prg/node21 nodectld[2103830] [#<NodeCtld::Cli:0x0000792d52769708>] #011from /nix/store/71ihawwac9kh8hrbq56k11a2x4k0xv66-ruby3.4-libnodectld-4.2.1/lib/ruby/gems/3.4.0/gems/libnodectld-4.2.1/lib/nodectld/rpc_client.rb:30:in 'NodeCtld::RpcClient#close'
2026-11-28T17:38:59.608929+01:00 cz.vpsfree/nodes/prg/node21 nodectld[1531065] [general] nodectld wrapper starting
2026-11-28T17:38:59.648402+01:00 cz.vpsfree/nodes/prg/node21 nodectld[1531749] [init] nodectld starting
2026-11-28T17:39:01.688401+01:00 cz.vpsfree/nodes/prg/node21 nodectld[1531749] [node] Pool tank/ct is ready
2026-11-28T17:39:04.653003+01:00 cz.vpsfree/nodes/prg/node21 nodectld[1531749] [regular] Update status
2026-11-28T17:41:59.383881+01:00 cz.vpsfree/nodes/prg/node21 nodectld[1531749] [vps=26828] osctl -j ct restart --wait "infinity" 26828
2026-11-28T17:42:39.562759+01:00 cz.vpsfree/nodes/prg/node21 nodectld[1531749] [chain=13083756,trans=75053376,type=execute] Saving transaction
2026-11-28T17:42:39.565058+01:00 cz.vpsfree/nodes/prg/node21 nodectld[1531749] [chain=13083756] Running transaction confirmations
2026-11-28T17:42:39.574101+01:00 cz.vpsfree/nodes/prg/node21 nodectld[1531749] [chain=13083756,trans=75053376,type=execute] Close chain
```

H, bounded kernel corroboration:

```text
2026-11-28T17:31:37.469553+01:00 cz.vpsfree/nodes/prg/node21 kernel rcu: INFO: rcu_preempt detected expedited stalls on CPUs/tasks: { P921832 } 21072 jiffies s: 788542973 root: 0x4/.
2026-11-28T17:31:37.469558+01:00 cz.vpsfree/nodes/prg/node21 kernel rcu: blocking rcu_node structures (internal RCU debug): l=1:32-47:0x0/T
```

Selected hung-task stacks were filesystem/path lookup waits, not proof of an
rtnl owner. An already-started R read completed during handoff and supplied this exact row:

```text
2026-11-28T17:25:36.594758+01:00 localhost 2026-11-28_16 25:36.59444 node21.prg.vpsfree.cz rtnl-watchdog {"boot_id":"bdcbe8bb-dc44-4ee1-b136-1f07a59c21d6","completed_ns":3513082689850317,"coverage_started_ns":3184399389785040,"coverage_valid":true,"dispatch_ns":3513028250242570,"duration_ns":54439449970,"epoch":"2423607-2423614-3184399390264593","error_code":0,"event":"completed","event_sequence":946497,"evidence_schema":1,"helper_pid":2423614,"observer_pid":2423607,"paused":false,"probe":314560,"process_epoch":"2423607-0-3184399389615360","reason":"none","received_monotonic_ns":3513082689929697,"started_ns":3513028250400347,"state":"healthy","type":"probe_evidence"}
```

The next probe 314561 entered `distressed` at 17:25:38.596443 and completed at
17:25:42.905808 with `duration_ns:5310181272`. Its final healthy state does not
negate that duration or the earlier distress. An initial search requiring
`stall|late|blocked|unhealthy|transition|timeout` yielded no rows because it omitted
`distressed`; that was a filter limitation, not absent watchdog logging. No
additional kernel investigation was performed.

## Runtime version clues

Backtraces prove these package store paths were executing; they do not identify
a source Git commit:

- `/nix/store/71ihawwac9kh8hrbq56k11a2x4k0xv66-ruby3.4-libnodectld-4.2.1`
- `/nix/store/0cl1vkf0afvq63nc1fyr7jmrkysxiic8-ruby3.4-bunny-2.24.0`
- `/nix/store/gwf0a88s0h4jnb91h5mviyb1nxvi1431-ruby-3.4.12`
- `/nix/store/7b6p08dv754sdmqlw1j44ll7p0w2p661-ruby3.4-timeout-0.6.1`

The shutdown ThreadError stack is `Timeout::State#create_timeout_thread` →
`Bunny::Channel#with_continuation_timeout` / `queue_delete` →
`Bunny::Queue#delete` → `NodeCtld::RpcClient#close` (rpc_client.rb:30) →
`RpcClient.run` → `VpsStatus#fetch_vpses` / `safe_update` / `update` →
`Daemon#run_threads` / `CtTop`. It appears during the wrapper's termination;
no earlier ThreadError was found in selected H. `IOError: closed stream` is
frequent, ECONNRESET/empty-frame warnings also occur, and a read Timeout::Error
appears at 17:38:11. None alone proves why topology recovery failed.

## Reproduction of reads and local evidence checks

Representative commands executed locally (all remote commands only read files):

```sh
ssh -o BatchMode=yes -o ConnectTimeout=10 root@log.int.prg.vpsfree.cz 'date --iso-8601=seconds; readlink -f /etc/localtime'
ssh -o BatchMode=yes -o ConnectTimeout=10 root@log.int.prg.vpsfree.cz "grep -E '^2026-11-28T17:(2[0-9]|3[0-9]|4[0-6]):.*nodectld' /var/log/remote/cz.vpsfree/nodes/prg/node21/log" > /tmp/node21-package-b-nodectld.log
ssh -o BatchMode=yes -o ConnectTimeout=10 root@log.int.prg.vpsfree.cz "grep -E '^2026-11-28T17:(2[0-9]|3[0-9]|4[0-6]):.*rabbitmq-server' /var/log/remote/cz.vpsfree/vpsadmin/int.rabbitmq1/log /var/log/remote/cz.vpsfree/vpsadmin/int.rabbitmq2/log /var/log/remote/cz.vpsfree/vpsadmin/int.rabbitmq3/log | grep -A 1 -E '172.16.25[23].22|node21.prg'" > /tmp/node21-package-b-broker-context.log
ssh -o BatchMode=yes -o ConnectTimeout=10 root@log.int.prg.vpsfree.cz "grep -E '^2026-11-28T17:(2[0-9]|3[0-9]):.*kernel ' /var/log/remote/cz.vpsfree/nodes/prg/node21/log | grep -v 'kernel \['" > /tmp/node21-package-b-kernel.log
```

The R latency sample came from this previously started read (no repeat scan):

```sh
ssh -o BatchMode=yes -o ConnectTimeout=10 root@log.int.prg.vpsfree.cz "grep -E '^2026-11-28T17:(2[5-9]|3[0-9]):.*node21.prg.vpsfree.cz rtnl-watchdog ' /var/log/remote/localhost/log | head -n 5"
```

H raw capture: 1332 rows. Sort complete lines locally before chronological
selection (`sorted(Path(path).read_text().splitlines())`). Broker context uses
`grep -A 1` to retain continuation error reasons that do not repeat the username;
never treat every adjacent line as the same connection without checking the
broker process identifier. Raw captures live only under `/tmp`, outside Git;
this Markdown retains the concise relevant excerpts. No secrets were selected.

Checks: exact host/broker duplicate-open messages agree; earliest and last
selected failures/restart/work distinguished; store versions sent to source
owner; no tests/builds apply to this read-only evidence package. Remaining
unknowns: exact network/rtnl cause and onset/recovery, client internal race,
source commit, complete topology/consumer restoration time, exact initiating
operator command. No expansion is required for the current acceptance boundary.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-28-node21-network-investigation/).
