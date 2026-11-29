# API DNS mutation and serial investigation

Investigation A, implementer0. Source: canonical bare `repos/vpsadmin.git`,
fresh lead-pinned master **426c87cabd524bb37f37d9f2aa80b1eb35fcd601**.
The preceding incident revision `e1ec33c7090c4d1cb94c0955f945c41a62604e87`
differs only in WebUI dependency metadata. Repository guidance is unchanged.
All source links below pin the fresh revision.

Session/env identity and same-session roster verified. Saved team/provider
settings preserved. This package used bounded `git show`, `git grep` and history
inspection; no production access, application edits, tests/builds, index/commit,
deployment or lifecycle actions. This file is its sole authored artifact.

## Conclusions

- All five record/PTR mutation chains allocate serials while constructing a
  chain, before node execution. Their serial is a request-time allocation, not
  an observed applied revision. Independent long chains can execute these
  captured allocations in reverse order.
- Record commands carry deltas keyed by record ID. Discarding an old-serial
  command discards a requested content change. Advancing its execution serial
  can preserve the delta, but cannot establish request-order semantics for
  conflicting edits to the same record or full-snapshot replacement.
- Multiple generated writable primaries are supported and tested. A local
  advancing counter alone does not give them a common serial/content history.
- Settings and nameserver topology changes can rewrite SOA/NS content without
  allocating a new API serial. Rollback also reuses the original allocation.
  A fix limited to the incident's PTR-delete call site misses these paths.
- Old pending commands are already signed with their serial and content.
  A node can retain and verify that input, then choose an execution serial
  locally. An API-side rewrite of pending input would require resigning it.

## Stored values and consumers

| Value | Meaning and consumers |
| --- | --- |
| `dns_zones.serial` | Unsigned integer, default 1 ([schema:380–399][schema-zone]); `DnsZone#increment_serial` executes `increment!` then rereads the database ([model:88–93][zone-model]). Five chain builders use it. Create and destroy transaction preparation capture it in full-zone inputs. Construction failure rolls back the DB transaction; asynchronous failure/rollback has no serial confirmation that restores or advances it. Gaps in the counter are therefore expected. |
| Public `DnsZone.serial` | Output in index/show/create/update responses ([resource:20–25][zone-resource]). Not an input in create or update; the Update chain explicitly permits only label/TTL/email/DNSSEC/enabled/original_enabled ([update:13–16][zone-update]). No supported manual serial setter was found. Console/SQL edits are outside the declared API. |
| `dns_server_zones.serial` | Separate nullable unsigned integer ([schema:316–338][schema-server-zone]). Supervisor writes it from node-reported BIND status, alongside check/load/expiry/refresh times ([status:33–46][status]). It is exposed as server-zone output ([resource:12–28][server-zone-resource]); the API does not copy it back to `DnsZone.serial`. It is an asynchronous observation, unsuitable as an allocation lock or fresh execution fence. |
| `last_transfer_serial` / transfer-log `serial` | Transfer event observations, independent of desired serial allocation ([schema:297–338][schema-server-zone], [transfer ingestion:40–76][transfer-status]). |
| Prometheus serial | Both member metrics and cluster task export `server_zone.serial`, not `dns_zone.serial` ([metrics:269–286][metrics], [task:504–518][prometheus]). The mismatch metric reflects reported served serials. Record counts come from API record rows and do not establish served content equality. |

No declared API contract changed in this proposal-only package; no export or
client regeneration was applicable. A future behavioral fix that keeps current
declarations can retain this distinction without a generated-client change.

## Mutation path map

All paths apply to internal generated zones regardless of forward/reverse role,
except the explicit managed PTR paths. External-source zones must be secondary
([model:72–77][server-zone-model]); their SOA is owned by their external primary.
DNS resolver configuration for VPSes is not an authoritative-zone mutation.

| Entry/path | Construction and runtime payload |
| --- | --- |
| Record create | `CreateRecord`: disabled record is DB-only; otherwise allocate once, send `CreateRecords` plus zone reload to each primary ([chain:34–58][record-create]). Payload is record ID/name/type/content/TTL/priority plus captured serial ([transaction:7–25][tx-create-records]). |
| Record update; enable/disable; DDNS | `UpdateRecord`: allocate once; enable sends CreateRecords, disable DeleteRecords, enabled edit UpdateRecords; each primary then reloads ([chain:30–72][record-update]). Update payload contains both new/original record data with one serial ([transaction:7–35][tx-update-records]). Ordinary operation skips comment/user/original_enabled-only edits; DDNS calls the same chain ([operation:35–47][op-update-record], [DDNS:33–43][op-ddns]). Disabled-only edits can advance the DB counter without emitting a record command. |
| Record delete | `DestroyRecord`: allocate then DeleteRecords/reload on every primary, with record removal confirmed at chain completion ([chain:33–64][record-destroy]). Captured deleted content supports rollback ([transaction:7–25][tx-delete-records]). |
| Managed PTR set | Host/IP lock, create or edit managed PTR, allocate once, send CreateRecords or UpdateRecords/reload to each primary ([chain:9–103][ptr-set]). No zone lock is acquired. |
| Managed PTR unset | Host/IP lock, detach PTR in prepared DB state, allocate once, DeleteRecords/reload to each primary, deferred row destruction ([chain:8–69][ptr-unset]). No zone lock is acquired. This is the incident path. |
| Zone create / first server install / full snapshot | System zone creation initially saves DB metadata and reverse-zone IP associations only ([operation:8–30][system-create]); adding a server uses `DnsServerZone::Create`. User zone creation saves/locks the zone, seeds optional A/AAAA rows, creates configured server zones, then sends Create/reload ([chain:9–57][user-create]). Create captures current DB serial, settings, nameservers, peers and **all enabled record rows**, with no `existing` confirmation-state filter ([transaction:17–35][tx-create]). Node Create replaces all records ([command:6–10][node-create]). |
| Zone settings update | Locks zone; supports TTL/email/DNSSEC/enabled and DB-only labels. Sends changed/new and original attrs to every server zone, followed by reload; **no serial allocation** ([chain:9–67][zone-update], [transaction:7–16][tx-update]). TTL/email affect rendered SOA/zone data. |
| Server-zone add/remove | Create/Destroy full-zone inputs, reload, then AddServers/RemoveServers and reload on affected sibling server zones ([create:7–57][server-create], [destroy:6–50][server-destroy]). No zone resource lock or new serial allocation here. Sibling nameserver changes affect rendered NS/SOA data. |
| Zone transfer add/remove | Locks host/IP and zone. Adds/removes nameservers on internal primaries and transfer peers on affected server zones, then reloads ([create:14–43][transfer-create], [destroy:13–41][transfer-destroy]). AddServers/RemoveServers inputs have no serial ([transactions:7–17][tx-add-servers], [transactions:7–17][tx-remove-servers]). |
| Whole zone delete | User-zone deletion locks zone, captures Destroy payloads for each server, then marks zone/records/transfers for deferred DB destruction ([chain:7–55][user-destroy]). System-zone destroy refuses while it has server zones. Forward execution removes runtime state; rollback can reintroduce captured full-zone content and captured serial. |
| Regeneration/rebuild boundary | No separate API regenerate endpoint/task was found. Every node record save regenerates a full primary file from its local JSON state ([writer:72–104][writer]); fresh server install and destroy rollback supply API snapshots as above. Neither DB serial nor an old prepared Create payload proves it exceeds serials already served by surviving secondaries. |

Additional callers make the DNS tail part of long parent chains: explicit
host-IP update uses PTR set/unset; host deletion and network-interface cleanup
nest PTR unset ([host update:7–15][host-update], [host destroy:18–19][host-destroy],
[cleanup:13–18][host-cleanup]). IP free/disown and route deletion call that cleanup.
User suspend/soft-delete/resume nest zone settings and record enable/disable;
hard-delete nests record/zone destruction after VPS/dataset/backup work
([suspend:25–36][suspend], [soft-delete:30–38][soft-delete],
[resume:20–27][resume], [hard-delete:18–66][hard-delete]).

## Ordering, rollback and signed commands

`TransactionChain.fire2` constructs inside one DB transaction, then marks it
queued ([82–110][chain]); nested chains share parent dependency/lock state
([138–162][chain-nesting]). Appending a transaction depends on the previous step
of **that chain** ([340–342,496–511][chain-append]). `concerns(:affect, zone)` only
records display metadata; it is not a lock ([421–442][chain-concerns]). Generic
record chains use concerns without `lock(dns_zone)`; PTR chains lock individual
host/IP objects. Existing zone locks are chain-lifetime admission locks,
normally raising `ResourceLocked` rather than queuing ([Lockable:16–49][locks]).

Every DNS transaction selects queue `dns`. A queue worker limit only serializes
eligible commands at one node; it cannot make an older chain's DNS step eligible
before its long predecessor finishes. Higher priorities and cross-node
dependencies further separate request order from execution order
([transactions documentation:19–39][transactions-doc]).

Rollback is a new content change, not restoration of an old valid SOA revision.
The record inverse handlers reuse the same signed input: create→delete,
delete→create, update→original ([create command:16–23][node-create-records],
[delete:16–23][node-delete-records], [update:16–23][node-update-records]).
Destroy rollback replaces the whole record snapshot ([14–19][node-destroy]).
Settings rollback similarly saves original attrs. `Reload.rollback` is only
`ok`, so the existing chain does not publish restored files through a compensating
reload ([14–16][node-reload]). The node package/design owns the supported
rollback/retry/crash publication contract; serial selection alone cannot prove it.

The API serializes and signs chain ID, dependency, handle, node, reversibility
and command input before saving waiting transactions ([159–176][transaction]).
Updating pending `input` or its dependencies/serial requires a matching signature;
there is no execution-time API signing hook in the inspected construction path.
A compatible node-time serial selector can keep old signed record changes intact,
but must handle legacy Create/Destroy full snapshots and original rollback input
as well as ordinary record commands. New API behavior alone cannot repair
already signed queued commands. Mixed-version nodes remain vulnerable wherever
an old writer can still apply stale serials.

## Multiple primaries: required design boundary

The topology permits multiple generated primaries: each server independently
selects its user-zone type, CreateUser copies it, and admin server-zone creation
accepts primary type. The unique key is server+zone; there is no single-primary
constraint ([model:6][server-model], [user creation:17–35][user-create],
[server-zone input:6–10,128–147][server-zone-resource], [schema:335][schema-server-zone]).
An existing API spec deliberately uses two primaries and requires
mutation/reload/mutation/reload within a chain ([12–56][multi-primary-spec]).

Secondaries receive all generated primaries plus configured primary transfers
([model:45–67][server-zone-model]). Separate chains have no shared fence across
those primary nodes, nor an explicit order on the primary association. Different
nodes can therefore apply different prefixes/orders. A local successor/clamp
can stop each node's serial regression while equal serials still describe
different contents, or final serials differ after clamping different histories.
Even a shared DB counter allocated per node execution does not alone establish
one content revision replicated consistently to every primary.

There is no small existing DNS-specific cross-chain execution fence to reuse.
The existing `DnsZone` resource lock can serialize **admission for the complete
parent chain** if added consistently to all paths, at the cost of blocking the
zone during backups/other slow work; it does not cover already queued legacy
chains or allocate a fresh serial for rollback. It is not equivalent to a short
DNS execution lock. API-only extra atomic allocation, ID sorting, or one DNS
worker leaves the incident's readiness inversion intact. The architect owns the
choice between a bounded single-writer guarantee and stronger ordered revision
replication; this inventory makes no topology change recommendation.

## Relevant history and remaining gaps

- [36e3c2dad8f1b8b7a286b844d6c46b9d5414f014][serial-history], 2025-05-22:
  fixed duplicate locally calculated serials by introducing DB reread in
  `increment_serial` and passing the captured result explicitly to all five
  chains. It fixes allocation concurrency, not asynchronous application order.
- [cbaa55be02e02dd2d01b645948a3a8dec48dbd48][records-history], 2024-07-30:
  introduced user-configurable primary records and shared generic/PTR machinery.
- [0e710010f53919035373e93dff8dd3c842105c6c][snapshot-history], 2026-03-27:
  explicitly describes Create/Destroy inputs as full-zone synchronization and
  preserves priority there. Full-snapshot content must remain part of recovery.
- Unsigned DB fields have no wrapping allocation or serial-arithmetic helper in
  the inspected model. RFC-style modulo comparison, half-range ambiguity and
  wrap policy belong in the proposal; numeric `max` is insufficient at wrap.
- No production topology or current serials were inspected. Local durable
  watermark survival through destroy/recreate, BIND DNSSEC serial behavior,
  crash boundaries and exact retry semantics belong to the accepted node
  investigation. A fresh empty primary cannot infer every surviving secondary's
  serial from `dns_zones.serial` or an old signed snapshot.
- Noncommuting stale record edits and stale full snapshots remain separate
  content-ordering concerns. They must not be described as solved merely
  because every file write receives an advancing serial.

Package complete for lead acceptance. Next dependency: architect integrates
this map with node/verification evidence into the proposal; no implementation
is authorized. [Stable session portal][portal].

## A2 addendum: the earlier serial fix

The remembered fix is visible in Git:
[`36e3c2dad8f1b8b7a286b844d6c46b9d5414f014`][serial-history],
**`api: fix race when incrementing DNS zone serial`**, authored and committed
**2025-05-22 21:04:58 +0200**. Its message describes two concurrent requests
whose database counter increments correctly twice, while stale Ruby model
instances can each calculate the same local serial. This is an allocation race.

The diff introduces `DnsZone#increment_serial`: increment the database counter,
then read the database value back. All five record/PTR chain builders capture
that result explicitly. `CreateRecords`, `UpdateRecords` and `DeleteRecords`
change from reading `dns_server_zone.dns_zone.serial` themselves to accepting
the captured `serial:` keyword. A small `TransactionChain#do_append` change
also allows absent positional arguments for these keyword-only calls. There
are no node writer, scheduler or resource-lock changes in this commit.
The immediate predecessor demonstrates the former PTR allocation and payload
read ([chain:35–38][old-ptr-unset], [payload:7–14][old-delete-payload]).

At fixed source `426c87cabd524bb37f37d9f2aa80b1eb35fcd601`, the helper and
construction-time capture remain ([model:90–93][zone-model],
[PTR chain:35–43][ptr-unset]). Thus the earlier fix can correctly allocate
different serials **74 and 75** and still permit the shorter chain carrying 75
to reach DNS before the longer chain carrying 74. The node gives a supplied
serial precedence over saved JSON (`@serial ||= json['serial']`)
([writer:59–69][writer-serial-load]). Correct allocation does not prevent the
later application of 74. This explains the reported incident without claiming
the earlier fix was ineffective against its original duplicate-allocation race.

The required follow-up preserves **multiple queued chains against the same
zone**. The earlier admission-lock discussion is a rejected alternative under
the user's clarified requirement; A2 imposes no chain-lifetime zone lock.
Queued-chain concurrency and the number of generated primaries are separate
design constraints. This bounded inspection stopped at the identified commit,
its relevant parent snippets and the fixed-source continuation; no broader
history rediscovery, production investigation or application checks were run.

[zone-model]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/dns_zone.rb#L88-L93
[zone-resource]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/lib/vpsadmin/api/resources/dns_zone.rb#L20-L25
[schema-zone]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/db/schema.rb#L380-L399
[schema-server-zone]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/db/schema.rb#L297-L338
[status]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/lib/vpsadmin/supervisor/node/dns_status.rb#L33-L46
[transfer-status]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/lib/vpsadmin/supervisor/node/dns_transfer_log.rb#L40-L76
[metrics]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/lib/vpsadmin/api/metrics.rb#L269-L286
[prometheus]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/lib/vpsadmin/api/tasks/prometheus.rb#L504-L518
[record-create]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transaction_chains/dns_zone/create_record.rb#L34-L58
[record-update]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transaction_chains/dns_zone/update_record.rb#L30-L72
[record-destroy]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transaction_chains/dns_zone/destroy_record.rb#L33-L64
[ptr-set]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transaction_chains/dns_zone/set_reverse_record.rb#L9-L103
[ptr-unset]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transaction_chains/dns_zone/unset_reverse_record.rb#L8-L69
[zone-update]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transaction_chains/dns_zone/update.rb#L9-L67
[tx-create-records]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transactions/dns_server_zone/create_records.rb#L7-L25
[tx-update-records]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transactions/dns_server_zone/update_records.rb#L7-L35
[tx-delete-records]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transactions/dns_server_zone/delete_records.rb#L7-L25
[tx-create]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transactions/dns_server_zone/create.rb#L17-L35
[tx-update]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transactions/dns_server_zone/update.rb#L7-L16
[tx-add-servers]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transactions/dns_server_zone/add_servers.rb#L7-L17
[tx-remove-servers]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transactions/dns_server_zone/remove_servers.rb#L7-L17
[op-update-record]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/lib/vpsadmin/api/operations/dns_zone/update_record.rb#L35-L47
[op-ddns]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/lib/vpsadmin/api/operations/dns_zone/dynamic_update.rb#L33-L43
[system-create]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/lib/vpsadmin/api/operations/dns_zone/create_system.rb#L8-L30
[user-create]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transaction_chains/dns_zone/create_user.rb#L9-L57
[user-destroy]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transaction_chains/dns_zone/destroy_user.rb#L7-L55
[server-create]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transaction_chains/dns_server_zone/create.rb#L7-L57
[server-destroy]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transaction_chains/dns_server_zone/destroy.rb#L6-L50
[transfer-create]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transaction_chains/dns_zone_transfer/create.rb#L14-L43
[transfer-destroy]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transaction_chains/dns_zone_transfer/destroy.rb#L13-L41
[server-zone-model]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/dns_server_zone.rb#L45-L85
[server-model]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/dns_server.rb#L6
[server-zone-resource]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/lib/vpsadmin/api/resources/dns_server_zone.rb#L6-L147
[writer]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/libnodectld/lib/nodectld/dns_server_zone.rb#L72-L104
[node-create]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/libnodectld/lib/nodectld/commands/dns_server_zone/create.rb#L6-L10
[node-destroy]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/libnodectld/lib/nodectld/commands/dns_server_zone/destroy.rb#L14-L19
[node-create-records]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/libnodectld/lib/nodectld/commands/dns_server_zone/create_records.rb#L16-L23
[node-delete-records]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/libnodectld/lib/nodectld/commands/dns_server_zone/delete_records.rb#L16-L23
[node-update-records]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/libnodectld/lib/nodectld/commands/dns_server_zone/update_records.rb#L16-L23
[node-reload]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/libnodectld/lib/nodectld/commands/dns_server/reload.rb#L14-L16
[chain]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transaction_chain.rb#L82-L110
[chain-nesting]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transaction_chain.rb#L138-L162
[chain-append]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transaction_chain.rb#L496-L511
[chain-concerns]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transaction_chain.rb#L421-L442
[locks]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/lockable.rb#L16-L49
[transaction]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transaction.rb#L159-L176
[transactions-doc]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/docs/transactions.md#L19-L39
[multi-primary-spec]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/spec/models/transaction_chains/dns_zone/create_record_spec.rb#L12-L56
[host-update]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/lib/vpsadmin/api/operations/host_ip_address/update.rb#L7-L15
[host-destroy]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transaction_chains/host_ip_address/destroy.rb#L18-L19
[host-cleanup]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transaction_chains/network_interface/cleanup_host_ip_addresses.rb#L13-L18
[suspend]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transaction_chains/user/suspend.rb#L25-L36
[soft-delete]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transaction_chains/user/soft_delete.rb#L30-L38
[resume]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transaction_chains/user/resume.rb#L20-L27
[hard-delete]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/api/models/transaction_chains/user/hard_delete.rb#L18-L66
[serial-history]: https://github.com/vpsfreecz/vpsadmin/commit/36e3c2dad8f1b8b7a286b844d6c46b9d5414f014
[records-history]: https://github.com/vpsfreecz/vpsadmin/commit/cbaa55be02e02dd2d01b645948a3a8dec48dbd48
[snapshot-history]: https://github.com/vpsfreecz/vpsadmin/commit/0e710010f53919035373e93dff8dd3c842105c6c
[old-ptr-unset]: https://github.com/vpsfreecz/vpsadmin/blob/3996eb2bc2fc212fb2b30861b014c4836143a41a/api/models/transaction_chains/dns_zone/unset_reverse_record.rb#L35-L38
[old-delete-payload]: https://github.com/vpsfreecz/vpsadmin/blob/3996eb2bc2fc212fb2b30861b014c4836143a41a/api/models/transactions/dns_server_zone/delete_records.rb#L7-L14
[writer-serial-load]: https://github.com/vpsfreecz/vpsadmin/blob/426c87cabd524bb37f37d9f2aa80b1eb35fcd601/libnodectld/lib/nodectld/dns_server_zone.rb#L59-L69
[portal]: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-vpsadmin-dns-serial-ordering/
