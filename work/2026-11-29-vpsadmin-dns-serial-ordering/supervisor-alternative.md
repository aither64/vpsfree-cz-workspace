# Supervisor grant alternative

D5 assessment, architect0. Proposal only, fixed vpsAdmin
`426c87cabd524bb37f37d9f2aa80b1eb35fcd601`. [D4](design-construction-order.md) remains unchanged.
Evidence: [A3 RPC feasibility](supervisor-feasibility.md) and accepted B3/D4.
No application edits, tests/builds, production access, commits or lifecycle actions.

## Answer and recommendation

**Yes. nodectld can ask supervisor over the existing RabbitMQ RPC path, and the
transactions need not contain a serial.** They still need a shared signed
logical-change identity and target roster. Supervisor must grant that change
exclusive publication permission for the zone, not merely return the next number.
Every primary uses the same durable grant; the zone admits another change only
after all members have committed and verified the granted version.

I recommend this as the next implementation direction if avoiding D4's wait behind
an older chain's slow prerequisites matters. It can remove D4's construction-order
singleton, reserved predecessor/tail list and whole-parent inverse reservation.
It adds readiness-time RPC coordination and makes new publication grants depend
on supervisor/RabbitMQ availability. It does not remove durable identity, replay
receipts, all-primary completion or partial-failure handling.

## Identity and concrete messages

API preparation generates one UUID per logical DNS change, shared by its primary
members. Each new signed Publish payload contains `change_id`, canonical zone,
member ordinal, complete primary roster, forward/inverse operations and the policy
`supervisor-publication-v1`. **No candidate/effective serial is included.**
A parent can contain many changes, so parent ID is insufficient; individual
transaction IDs differ between primaries. Signature verification and relational
binding must also run in preflight, before any grant request.

Use the existing RPC envelope with these proposed allowlisted methods:

```json
{"command":"dns_publication_acquire","kwargs":{
  "change_id":"6d00d2f8-d1ae-47d4-9285-9f9b74f6117e",
  "direction":"forward","transaction_id":74874258,
  "zone":"12.0.192.in-addr.arpa."}}
```

```json
{"state":"granted","publication_id":201,"serial":74,
 "base_publication_id":200,"base_digest":"<sha256>","direction":"forward"}
```

A busy zone returns `{"state":"pending","retry_after_ms":1000}` promptly.
A duplicate completed request returns its retained completed result. Reusing the
identity with different zone, operations or roster is an error. The authenticated
requesting node comes from supervisor's `@node`, not a body field; supervisor
loads the authoritative prepared member metadata and validates membership,
direction and actual chain prerequisite. A node cannot allocate for an arbitrary
zone by sending its name.

The first eligible member asks. **Do not wait for every member to be eligible:**
existing primary-member dependencies are sequential, so P2 is not ready until
P1 succeeds. Later members consult/re-request the same grant; they do not ask
for a new serial or alter another transaction's signed bytes.

## Grant transaction and unavoidable state

Keep two durable concepts, naturally two small tables: per-zone current state and
per-publication result. Existing transaction rows remain member/ACK records.

| State | Minimum retained facts |
| --- | --- |
| Zone | canonical identity surviving deletion, last allocated serial, last converged publication/content digest, active publication or null |
| Publication | unique `(change_id, direction)`, parent/zone, authorized roster/operation identity, assigned serial/base, active/complete/blocked outcome, common content digest and blocked-member cursor |
| Transaction / node JSON | directional publication ACK bound to successful result; local publication/serial/content receipt committed with canonical zone JSON |

In a short MariaDB transaction, lock parent then zone and look up the unique
change/direction key. Return an existing matching result on retry. Otherwise,
if the zone or that parent already has another active publication, return pending.
If eligible and free, assign `(last_serial + 1) mod 2^32`, persist publication and
active ownership, update the serial, commit, then reply. Seed a genuinely new
zone explicitly. Use valid unsigned wrap including zero; retain RFC 1982's
half-space bound and baseline-reconciliation rules. Never reset from a lost
in-memory map. API request-time increments stop for these serial-free commands;
the existing API serial output should mirror the shared allocator in the same
DB transaction, with its changed meaning documented.

Multiple supervisor processes require DB exclusion and unique keys. RabbitMQ's
per-consumer delivery order is not a global apply-order guarantee. Even a single
consumer can reply A=74, B=75 while P2 applies B before delayed A. Memoizing the
same number for each group still leaves that error unless A retains the zone
until its complete fan-out finishes. A counter-only endpoint therefore fails.

First-primary allocate/reuse propagation is viable **as the trigger for this
shared grant**. It does not need a separate forwarding mechanism: later primaries
read the durable allocation by the signed change identity. Rewriting their signed
parameters, relying on the first node's memory or reusing an RPC correlation ID
would not provide the required durable association.

## Application, acknowledgment and order

Reuse D4's combined per-primary Publish: validate expected base, batch the delta,
commit JSON plus receipt, render/reload, then verify authoritative SOA and affected
RRsets before success. Each target uses the granted serial unchanged. Establish
or compare the common result digest before publishing; incompatible local state
blocks rather than independently bumping. A receipt match on retry regenerates
and verifies the same version without reapplying its delta.

`Command#save` commits its normal result and directional publication ACK together
in MariaDB. Afterward the node background coordinator may send:

```json
{"command":"dns_publication_ack","kwargs":{
  "publication_id":201,"transaction_id":74874258,
  "serial":74,"content_digest":"<sha256>"}}
```

Supervisor validates that member's already committed DB result/ACK; the message
alone is not proof of application. Under the zone lock, complete/release only
when every required target has a successful ACK for this publication and digest.
A failed/skipped transaction is not success. Retain completion independently of
later inverse updates to original rows.

Lost ACK messages cannot strand the zone permanently: the background coordinator
resends for locally acknowledged but nonterminal publications, reconstructed from
DB after restart. Every acquire request also reconciles the active publication
against durable member ACKs before returning pending or granting a successor.
No new outbox is necessary when these existing committed ACK rows supply the
rescan source. Already granted members can continue during an RPC outage if DB
and node state are available; new grants/release confirmation wait for supervisor.

The order proof is small: one active publication per zone, one per parent, and
all target commands for that logical group contiguous. A group releases before
its parent requests another zone/group. An active group therefore never waits
for a future group or holds one zone while claiming a second. Forward and inverse
member traversal have the same property, including nested chains flattened into
the parent. Unready groups own nothing. There is no pre-reserved cross-zone graph
or need for D4's global reservation singleton; enforce contiguous membership and
no cross-group `append_to` branches. Target outage can still halt the active zone.

## Failure, inverse and restart

RPC correlation IDs change on each send and are not deduplication keys. The current
supervisor ACKs a request before publishing its reply; transient reply queues can
vanish. Commit-before-reply plus the stable change/direction key makes a lost reply
safe: repeat the same request and obtain the same grant, never another increment.
Requests, replies and cached grants may be delayed; recheck durable active identity
before effects. Do not expire/reassign an active grant merely because a timeout
elapsed: a primary may already have published it.

Forward replay reuses its grant/receipt. Rollback requests `(change_id, inverse)`
as a separate publication, with the same roster and signed inverse intent; it
gets the next common serial when DNS-ready. It does not reuse the forward serial.
There is no up-front inverse batch: unstarted forward groups have no reservations,
and parent direction prevents them requesting grants. Inverse receipt/retry is
handled identically. Keep the original signatures and completed forward facts.

Partial/unknown fan-out blocks the active publication and parent, retaining its
serial/cursor/ACKs. Suppress generic immediate local rollback, as in D4. No other
change can overtake it. The group-aware resume path retries exactly the failed
member in its original direction, with successful members preserved. It first
converges that version; any subsequent inverse gets another grant. Missing/corrupt
state or incompatible receipt needs explicit reconciliation. Ordinary retry/resolve
must not release ownership or silently force forward execution.

Daemon/supervisor restart reconstructs from DB grants, ACKs and JSON receipts.
Keep tombstone serial history across deletion/recreation. Do not claim automatic
power-loss durability or independent DNSSEC-signer convergence: D4's filesystem
and served-state limits still apply. Equal serial/content is guaranteed at
converged boundaries; temporary primary lag during fan-out remains visible.

## Existing integration and worker safety

A3 identifies reusable `libnodectld/.../rpc_client.rb:147-251` and
`api/lib/vpsadmin/supervisor/node/rpc.rb:7-113`; add the two allowlisted methods
and an owning DB service. Its incident-report RPC already demonstrates persisted
request-token validation and duplicate-facts rejection (`:119-155`). Reuse node
exchange identity/broker isolation and server-side member checks, not a new signer.

Add a small managed background grant coordinator beside nodectld's existing
background-thread machinery (`daemon.rb:324-384`), with its own RpcClient. It
examines ordinary eligible Publish members, verifies signed identity, and requests
permission **before** `@queues.execute` consumes a worker (`daemon.rb:285-319`).
Fairly repoll pending ready changes; wake independently of the existing
transaction-table-change shortcut (`:175-208`). Recheck the DB grant at dispatch.
Never call synchronous RPC in the main daemon loop or occupy a DNS worker waiting
for a busy zone. Connection recovery can outlast reply timeouts; confine it to
this coordinator, without holding DB/local zone locks or execution slots.

Supervisor returns pending immediately rather than waiting for node application.
Do not use RPC `retry:true`: the current client loops indefinitely with sleeps.
Supervisor channels are shared across node consumers and processes can multiply;
a waiting handler would obstruct unrelated RPC traffic. This is a DNS-specific
preflight extension, not a new generic message framework.

## Example, comparison and transition

Start at common73. Older chain A is still doing backups; newer B reaches DNS.
B obtains74, P1/P2 apply B and acknowledge; then the zone becomes free. A later
obtains75 and applies A on both. Both changes survive; a secondary can switch
primaries safely after convergence. Because transactions carry no candidate,
request creation order no longer dictates the numbers. A later undo of B obtains76
and restores only B's affected records. A lost reply/retry for B still returns74.

| Compared with D4 | Supervisor readiness grant |
| --- | --- |
| Construction predecessor/tail and global reservation batch | Removed; active owner chosen only at DNS readiness |
| Waiting for an older unready backup chain | Removed; waiting is only for an active/blocked publication |
| Signed group/member identity and all-primary ACKs | Still necessary; serial itself leaves transaction input |
| Replay receipt, inverse identity and blocked resume | Still necessary; transport does not solve external effects |
| Runtime availability | New grants depend on broker and supervisor as well as DB; one failed primary blocks its zone in either approach |

Upgrade supervisor support and all nodectld writers, gate the new signed
serial-free handle, and use D4's one-time DNS admission freeze/drain/baseline
reconciliation before activation. Old pending payloads lack group identity;
do not rewrite signatures or silently fall back to old executors. No adoption
service is proposed. Keep D4 as the construction-order alternative until the
user selects implementation; this assessment does not authorize it.

The decisive future checks are duplicate/commit-before-lost-reply allocation,
concurrent supervisors, pending without worker starvation, exact two-primary
out-of-order readiness, all-target ACK release, late replies, partial fan-out,
inverse/restart replay and broker outage. None was run for this assessment.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-vpsadmin-dns-serial-ordering/>
