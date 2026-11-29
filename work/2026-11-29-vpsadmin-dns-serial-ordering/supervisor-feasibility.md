# Supervisor DNS serial RPC feasibility

A3, implementer0. Source fixed at **426c87cabd524bb37f37d9f2aa80b1eb35fcd601**
in canonical bare `repos/vpsadmin.git`. Session/env identity and retained roster
verified; no settings changed. Bounded source inspection only; no application
edits, checks/tests/builds, production access, index/commits or lifecycle actions.

**Feasible using existing RPC and database facilities, but not a counter-only
endpoint.** Transport already exists. A serial-free signed logical-change ID,
durable same-change allocation, node membership validation, and execution/publication
ordering must be added. Multiple chains can remain queued against the zone;
no chain-lifetime resource/admission lock is required by this alternative.

## Existing reusable paths

| Concern | Existing source and implications |
| --- | --- |
| Node request/reply | [`NodeCtld::RpcClient`][client], lines 14–19,147–167,206–251: `run` creates a client/channel, sends JSON command/args/kwargs on the node direct exchange with routing key `rpc`, and waits on an exclusive anonymous reply queue. Responses match the current correlation ID. Add explicit DNS methods here; no separate generic RPC framework is needed. |
| Supervisor dispatch | [`Node::Rpc`][rpc], lines 7–20,32–62,100–113: durable quorum request queue, manual acknowledgment, allowlisted `Handler::COMMANDS`, typed Ruby handler invocation. Add bounded allocation/readiness/ack methods to this handler, delegating DB logic to an owning model/service. |
| Node identity | [`Node::Base`][base], lines 11–24: handler receives the configured node object; exchange/queue names derive from its domain name. [`NodeBunny`][bunny], lines 31–35,139–146: authenticates with configured RabbitMQ credentials and targets its configured node exchange. [`rabbitmqcfg`][acl], lines 125–134, generates node-specific broker permissions and supervisor-wide access. RPC has no independent per-request signature verification today: trust comes from broker isolation plus server-side node checks. No deployed ACL was inspected. |
| Existing write/dedup precedent | [`Handler#create_incident_report`][rpc], lines 119–155: input validation, lookup scoped to `@node`, retained request token, facts checked on duplicate, DB serialization and persisted result. [`IncidentEscalation.serialized`][db-lock], lines 37–42, demonstrates an ActiveRecord transaction and row lock; [`schema`][dedup-index], line 556, has a unique source-key index. Reuse the pattern, **not** its node-scoped key: one DNS change needs one key shared by all primary members. |
| Supervisor concurrency | [`NodeManager`][manager], lines 14–36,39–52, creates one channel per handler class with `prefetch(1)` and shares it among node consumers; DNS nodes already get `Node::Rpc`. [`Supervisor::Cli`][cli], lines 16–45, can launch several server processes. Short DB transactions/row locks and a unique logical-change key must work across consumers/processes; a Ruby mutex or per-node RPC order cannot establish zone-wide allocation. |
| Background RPC caller | [`Daemon`][daemon-background], lines 324–384, already has managed background threads; RPC is also called outside transaction workers, e.g. [`NetAccounting`][background-rpc], lines 194–219. `RpcClient` owns its channel and mutable call state, so use a separate client per independently active requester. No existing nonblocking DNS-grant API was found. |

## Delivery, duplicate and restart semantics

Requests and responses are published with `persistent: true`; request queues
are durable/quorum. This does **not** make a request exactly once. The exclusive
reply queue and in-memory response/correlation state disappear with the client.
Each `send_and_receive` generates a fresh correlation ID ([client:206–226][client]);
that ID cannot be a durable change/dedup key. No publisher-confirm or mandatory
delivery mechanism is used in this inspected RPC path.

The supervisor acknowledges the request **before publishing its reply**
([RPC:77–92][rpc]). A committed DB grant can therefore outlive a lost reply,
an acknowledged request, or client/supervisor restart. A crash before request
acknowledgment can instead cause redelivery. The caller must repeat the exact
logical-change identity and receive the same persisted grant; conflicting facts
under that identity must fail. Existing incident RPC tests demonstrate exact
token reuse and conflict rejection ([spec:21–32,45–54][dedup-spec]).

Write requests default to one timeout attempt; read requests default to 30.
`retry: true` responses loop indefinitely with five-second sleeps, independently
of the timeout attempt limit ([client:170–203][client]). Default soft/hard reply
timeouts are 15/60 seconds ([config:270–273][rpc-config]). These reply timeouts
do not bound initial channel setup or publish recovery: [`NodeBunny`][bunny],
lines 62–112, waits/retries through outages, and `RpcClient` setup also retries.
Return a normal successful response containing a **pending** state for a busy
zone; do not hold the consumer open or use indefinite retry responses as the
DNS scheduling mechanism. Broker/supervisor unavailability must defer DNS work
without changing files under a guessed serial.

## Exact logical identity and database seam

The API signs all command parameters together with chain/dependency/handle/node
bindings ([`Transaction`:159–176][signed-input]). Add a serial-free **logical DNS
change/group ID** once per logical record/PTR/settings/topology change and share
it across its primary-member transactions before signing. Chain ID alone is
insufficient: one parent chain can contain several changes to the same zone.
Each primary has a different transaction ID, so that ID alone also cannot group
the change. Node ID and candidate serial are not logical-change identities.

Supervisor requests can identify a member transaction and the shared signed
group ID. The handler should resolve canonical DB transaction/group metadata,
validate that the requesting `@node` owns that member, and bind zone, operation,
content identity, direction and expected members to the prepared signed change.
Do not let an arbitrary node-provided zone/key/serial define authority. Existing
node verification compares signed chain/dependency/handle/node/reversibility
against relational fields ([`Command`:41–68,491–496][signed-check]). Canonical
group metadata must be available server-side; today no DNS group field exists.

An atomic DB transaction can lock the zone allocation row, find an existing
group grant, validate facts/membership, or allocate and persist the group serial
and update the zone counter together. A unique group key and row lock make
retries/process concurrency resolve to the same result. This is a short DB lock,
not a resource lock held for a parent chain. A new persisted mapping/status is
needed; current `DnsZone.serial` alone cannot remember every prior group grant.
RFC serial arithmetic/wrap and baseline reconciliation remain design obligations.

**One shared serial per change is necessary but insufficient for multiple
primaries.** Group A can get 74, group B 75, and a delayed A member can still apply
after B. Readiness/grant/ack state must prevent later groups overtaking unfinished
ones at the physical publication boundary, or supply an equivalent content-order
guarantee. A per-node serialized request stream cannot prove that global order.
Do not wait for *all* primary members to become eligible before granting the
first: existing chain dependencies are mutation(P1) → reload(P1) → mutation(P2),
so P2 cannot become eligible until P1 finishes (see A's source-linked inventory).
Granting on the first ready member and retaining that group/serial for subsequent
members is compatible in principle; completion must distinguish allocation from
applied/reloaded content and must account for rollback as a separate publication.
No ready/grant/ack DNS protocol exists in the current handler.

## Nonblocking node and supervisor integration seam

[`Daemon#do_commands/do_command`][dispatch], lines 285–319, obtains eligible
transactions and then calls `@queues.execute`. [`TransactionQueue#execute`][queue],
lines 146–158, consumes the slot before creating [`Worker`][worker], lines 14–16,
which invokes `Command#execute`. Calling synchronous RPC inside a DNS command
holds that scarce worker during broker outage or while another group owns the
zone; enough waiting commands can prevent the active group's next member/reload
from running. Calling it directly in the main dispatch loop instead blocks all
transaction dispatch and progress reporting.

The concrete seam is bounded background readiness/grant lookup before worker
reservation, retaining pending state and allowing subsequent polls to skip it;
the existing `run_thread_unless_runs` machinery is a possible owner. This needs a
small explicit integration change, not just an RPC call pasted into a command.
Preflight must reuse signature/binding validation: today it happens only after
the worker starts. Pending decisions need their own polling wake-up/backoff,
because the current transaction poll can skip unchanged transaction tables
([daemon:175–208][poll-gate]); an external grant does not inherently update that
table. Readiness must still respect dependency eligibility, rollback direction,
local slot ownership and restart reconciliation.

Supervisor RPC handlers must return promptly after short DB transactions. A
long-held consumer, Ruby lock or DB row lock awaiting node completion blocks
shared RPC capacity and can obstruct another member's readiness/ack request.
The node must likewise release the execution slot on a pending grant. Physical
acknowledgment and retry-after-uncertain-apply rules remain the architect's
protocol decision; transport correlation alone supplies neither.

## Scope and compatibility conclusion

This is a realistic extension of existing transport and DB patterns, with new
DNS-specific durable grouping/ordering state and node admission integration.
It is more than replacing `increment_serial` with `rpc.next_serial(zone)`.
Old queued signed inputs lack the shared group ID; new serial-free inputs are
not supported by old node writers. Supervisor support, signed command shape,
node versions and pending legacy chains need an explicit transition. No public
HaveAPI declaration change is inherently needed for an internal RPC, but a
future implementation must reassess its actual API diff under the contract
procedure. These are proposal constraints, not verified implementation behavior.

[client]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/libnodectld/lib/nodectld/rpc_client.rb
[rpc]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/lib/vpsadmin/supervisor/node/rpc.rb
[base]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/lib/vpsadmin/supervisor/node/base.rb
[bunny]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/libnodectld/lib/nodectld/node_bunny.rb
[acl]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/tools/rabbitmqcfg.rb#L125-L134
[db-lock]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/incident_escalation.rb#L37-L42
[dedup-index]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/db/schema.rb#L556
[manager]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/lib/vpsadmin/supervisor/node_manager.rb#L14-L52
[cli]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/lib/vpsadmin/supervisor/cli.rb#L16-L45
[daemon-background]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/libnodectld/lib/nodectld/daemon.rb#L324-L384
[background-rpc]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/libnodectld/lib/nodectld/net_accounting.rb#L194-L219
[dedup-spec]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/spec/supervisor/node/incident_report_rpc_spec.rb#L21-L54
[rpc-config]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/libnodectld/lib/nodectld/config.rb#L270-L273
[signed-input]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transaction.rb#L159-L176
[signed-check]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/libnodectld/lib/nodectld/command.rb#L41-L68
[dispatch]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/libnodectld/lib/nodectld/daemon.rb#L285-L319
[queue]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/libnodectld/lib/nodectld/transaction_queue.rb#L146-L158
[worker]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/libnodectld/lib/nodectld/worker.rb#L14-L16
[poll-gate]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/libnodectld/lib/nodectld/daemon.rb#L175-L208
