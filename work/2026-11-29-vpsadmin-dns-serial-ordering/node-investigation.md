# Node DNS execution and recovery investigation

Status: investigation B delivered for architect/lead acceptance. Proposal only;
no application edits, tests, builds, production access, index operations,
commits, or lifecycle actions performed. Owner: `implementer1`.

## Source and scope

All vpsAdmin references below are repository-relative paths and line numbers at
**426c87cabd524bb37f37d9f2aa80b1eb35fcd601**, inspected with `git show`/`git grep`
against `/home/aither/workspace/ai/vpsfree.cz/repos/vpsadmin.git`. The lead
reported this as the freshly fetched `origin/master`. Compared with the incident
brief's `e1ec33c7090c4d1cb94c0955f945c41a62604e87`, the only intervening commit
is `426c87cab webui: update dependencies`; scoped diff of AGENTS, docs,
libnodectld, and DNS transaction definitions is empty. Guidance and node
conclusions therefore carry forward unchanged. No peer worktrees were used.

Read workspace AGENTS, team roles, projects/sessions/documentation/git/verification
procedures and the dev-session-documentation skill; read vpsAdmin AGENTS,
documentation index, overview, transactions, operating nodectld, testing procedure,
and API-contract assessment. Verified `dev-session current` and both environment
identity values match the bound session. Live roster retains implementer1 at
`gpt-6.1-sol`/`xhigh`, `workspace_write`; no settings were changed.

## Main conclusions

1. A node-local advancing serial is feasible without dropping stale commands:
   load current records, apply the intended record-ID delta, then allocate a new
   serial from the last persisted local publication state. The incoming serial
   must cease being an unconditional assignment. This alone is insufficient
   without locking and recovery rules below.
2. The single-worker forward DNS queue is **not** a zone lock. Rollbacks run in a
   different, concurrent queue. Protect load, mutation, serial allocation and
   publication together, across forward and rollback paths.
3. Existing JSON is a persisted current serial, **not** a retained serial
   watermark: old commands overwrite it, undo can overwrite it, and destroy
   deletes it. Restart loads this state but does not reconcile it with BIND.
4. Record undo uses current JSON plus targeted inverse changes. It does not
   restore a complete prior JSON snapshot. Whole-record replacement occurs in
   Create execution and Destroy rollback. Concurrent zone objects can still
   overwrite each other's complete JSON because every save rewrites all records.
5. JSON replacement, zone replacement, BIND reload and database acknowledgment
   are separate boundaries. Existing code promises neither atomic publication
   across them nor exactly-once effects. A proposed fix must state its supported
   crash and rollback behavior explicitly.

## Source-backed execution and recovery constraints

| Area | Evidence at the fixed SHA | Consequence |
| --- | --- | --- |
| Input precedence | `libnodectld/lib/nodectld/utils/dns.rb:6-22` forwards command attributes including serial; `dns_server_zone.rb:35-49,52-69` loads JSON but keeps a non-nil supplied serial at line 63. | A stale signed command can load the newest records and then save its older serial. Changing `||=` alone cannot provide an advancing-serial contract. |
| Record mutations | `dns_server_zone.rb:77-98`: update/create finds records by ID, updates or appends; delete removes by ID. Each operation calls save. | Independent record changes can be preserved in execution order; stale serial does not mean stale/unneeded content. Replaying create/update/delete is content-idempotent for the same payload and state, but this is not an exactly-once transaction guarantee. |
| Record rollback | `commands/dns_server_zone/create_records.rb:16-23` deletes specified IDs; `delete_records.rb:16-23` recreates their supplied values; `update_records.rb:16-23` restores supplied original values. Each first constructs a new zone through the normal loader. | Undo starts from live saved records. Unrelated IDs survive sequential undo. Same-ID conflicts still depend on API/resource locking; no node version precondition exists. |
| Whole-set writes | `commands/dns_server_zone/create.rb:6-10` replaces all records; `destroy.rb:14-19` restores `@records`. API Create/Destroy params include the prepared full enabled-record set (`api/models/transactions/dns_server_zone/{create,destroy}.rb:17-35`). | These are actual full-record snapshots. Do not generalize record-delta preservation to create/recreate/undo-destroy. Serial metadata must survive or be restored safely across these paths. |
| Attribute rollback | `commands/dns_server_zone/update.rb:6-17,22-36` loads current records while overriding attributes from `new`/`original`; `serial` is explicitly supported in that override list. | A monotonic serial allocator must take precedence over original serial during undo. Changes to TTL/email/nameservers also change generated zone content. |
| Server membership | `utils/dns.rb:25-41,44-66` loads saved zone, modifies nameservers/primary/secondary arrays, saves, then updates DnsConfig. | These paths do not use `get_dns_server_zone` and therefore bypass a fix confined to that helper. Nameserver changes affect the generated NS/SOA content but currently retain saved serial. |
| Save order | `dns_server_zone.rb:101-104,113-147`: JSON first, zone file second; serial appears both in JSON and SOA. Generation skips external-source/secondary-type files at line 142. | Allocate only where vpsAdmin owns internal primary SOA content. Do not rewrite transferred external/secondary zone serials. |
| Multi-record command | `commands/dns_server_zone/{create_records,delete_records,update_records}.rb:6-23` loops and calls an immediately saving method for each record. | One command can publish several intermediate files with the same requested serial. A constructor-only bump leaves this hole if a partial file is loaded between saves. Either advance every persisted content version or batch the command into one save. |
| Destroy | `dns_server_zone.rb:106-109` unlinks zone then JSON; `commands/dns_server_zone/destroy.rb:6-19` removes config and optionally renames DNSSEC keys, reversing those steps during undo. | Destroy loses local serial continuity; a small allocator using only live JSON needs an explicit retained watermark/tombstone or a supported recovery rule. Removed files and DNSSEC material are not one atomic transaction. |
| Forward queue | All DNS transaction definitions specify `queue :dns`; `config.rb:82-85` defaults to one worker/no urgent extra. `transaction_queue.rb:146-158` starts a Worker. | Ordinary forward commands are sequential under defaults, but ordering is eligibility/priority/ID, not chain-construction serial order. Configuration can change capacity. |
| Rollback concurrency | `queues.rb:41-45,116-122` excludes duplicate active chain IDs only; `queues.rb:150-155` routes all rollback to `:rollback`; `config.rb:97-100` defaults rollback to six workers plus six urgent; `worker.rb:14-16` executes in a thread. | Different chains can write the same zone concurrently through forward and rollback queues. Atomic file rename does not prevent lost record updates or duplicate serial allocation. |
| Local locks | DnsServerZone contains no mutex or file lock. `dns_config.rb:24-49` locks only its map/config saves, which callers reach after zone save. | A per-instance lock or locking only save is too late. Use one shared lock before load and retain it through mutation/serial/file publication; include reload/config operations in a consistent lock order. A single global DNS-operation mutex is a smaller possible starting boundary than a new per-zone locking framework. |
| Reload boundary | `commands/dns_server/reload.rb:6-15` executes `rndc reload [zone]`; rollback merely returns `ok`. API reload definition is a separate transaction (`api/models/transactions/dns_server/reload.rb:1-12`). | It neither allocates serial nor validates authoritative served content/secondary transfer. Reload failure can initiate inverse writes, but inverse writes are not themselves followed by a reload by this handler. |
| Command failure | `command.rb:505-575` invokes command rollback after an exec exception unless keep-going/irreversible. `command.rb:93-130` reverses earlier chain steps; rollback failure closes fatal. | Partial per-record writes may be followed by command inverse operations. Undo must allocate a forward serial too. Do not promise that record/state restoration is atomic or that fatal work repairs itself. |
| Acknowledgment/replay | `daemon.rb:128-134` saves worker result after execution; eligibility selects `done=0` work (`daemon.rb:213-249`). `command.rb:137-164` records transaction result in MariaDB after effects. | A process crash after file publication or rndc and before DB result can re-execute the signed command. A fresh attempt must retain or advance the persisted serial, not reset to the input serial. No receipt deduplication is present in the DNS handlers. |
| Startup | `DnsConfig#initialize`, `dns_config.rb:9-21`, loads zone objects from its saved zone map; `DnsStatus` uses this lazily (`dns_status.rb:36-50`). There is no generate/reload in this loader; `daemon.rb:70-73,103-105` starts status/transfer reporting. | Restart is not startup reconciliation. Corrupt JSON raises; only ENOENT is rescued by zone/config loaders. Missing JSON can leave attributes/records absent. Do not silently treat missing/corrupt old state as a new zone. |
| Reporting | `dns_status.rb:73-101` reports BIND's observed serial; `DnsConfig` saves only source/type entries (`dns_config.rb:83-89`). | DnsConfig's map is not a durable serial ledger; asynchronous reporting does not constrain writer serials. DNSSEC inline-signing is enabled in `dns_config.rb:134-137`; generated unsigned and served/signed serials need a defined boundary. |

The PTR chain evidence agrees with the incident diagnosis:
`api/models/transaction_chains/dns_zone/unset_reverse_record.rb:35-53` allocates
serial at construction, then appends record deletion and reload. Node scheduling
selects only satisfied dependencies and orders eligible commands
(`daemon.rb:213-249`), so an older long chain can arrive later even with one DNS
worker. `docs/transactions.md` documents these independent dependency chains.

## Atomic replacement and crash windows

The vpsAdmin flake pins vpsAdminOS
`e9d55bada43c888ae91139d549d156a0831817de` (`flake.lock:143-147`). A bounded
read of that bare repository's `libosctl/lib/libosctl/utils/file.rb:5-19`
shows `regenerate_file`: write a random sibling file, close it, then rename it.
There is no file or directory fsync and no writer lock. This establishes atomic
replacement of each target file on the ordinary filesystem boundary, **not**
power-loss durability or a multi-file atomic commit. This dependency source was
read directly from its bare repository, not a peer checkout; no OS change is
proposed.

| Interruption point | Existing possible state / limitation |
| --- | --- |
| Before replacement rename | Previous target remains; an abandoned `.new-*` file can remain. No cleanup/recovery path is present in the helper. |
| JSON rename completed, zone rename pending/fails | JSON has newer records/serial, zone and served BIND may still be older. Next command loads JSON; daemon startup does not regenerate. |
| Zone renamed, reload not yet executed | Both files can contain new content while BIND still serves old data. A BIND restart or unrelated reload may expose the new file before this chain's reload transaction. |
| Reload completed, DB result not committed | BIND may already serve the effect, but the queued transaction can replay after restart. |
| Several records saved, command incomplete | JSON and zone can contain a proper subset of the command's changes. Existing inverse operations work on current JSON but do not provide a single publication boundary. |
| Reload succeeded, later chain failure undoes data | Reload rollback is a no-op; inverse record writes can leave BIND serving the pre-undo state until another reload/restart. A future unrelated reload may expose the restored file with a regressed/same serial today. |
| Host power loss | Source contains no sync contract guaranteeing that JSON and zone reach storage in program order. A design must either add ordering/durability or explicitly bound recovery claims to daemon/process restart and require operator reconciliation after state loss. |

## Small local allocator: feasibility and required invariants

These are design inputs, not an accepted final implementation. Architect owns
the choice of persistence/recovery contract.

For an existing internal primary with trustworthy persisted last serial `L`,
the simplest unambiguous next value is `(L + 1) mod 2^32`. This is newer than
`L` under RFC 1982, including `4294967295 -> 0`. An optional compatible use of
the incoming candidate `C` is: compute `d = (C - L) mod 2^32`; take `C` only
when `0 < d < 2^31`, otherwise take `L + 1 mod 2^32`. Equality, stale candidates
and exactly-half-range candidates must not skip the requested content change.
Do not use ordinary `max(L, C) + 1`; it mishandles wraparound. Validate serials
as 32-bit values; deciding how existing API increments wrap is a cross-owner
design question, not a reason to emit invalid SOA values or silently coerce bad
input. Following a node-owned counter exclusively also avoids candidate jumps;
API/database serial then has a distinct meaning which must be documented.

Necessary invariants for a sound narrow fix:

- Every persistable content version obtains an advancing serial, including
  inverse/undo, server NS changes, and attribute updates. Merely comparing input
  serial at object construction is insufficient for repeated saves.
- One shared critical section starts before reading current records/serial and
  covers changes, allocation and file replacement. It spans forward and rollback
  execution. Reload reads a coherent committed file; config generation and
  destruction use compatible ordering. One-daemon process ownership is the
  boundary for a Ruby mutex; independent writers require an interprocess rule.
- Retain serial continuity across daemon restart, destroy/undo and restore. The
  saved value is a modulo-32-bit last-publication watermark, not ordinary numeric
  maximum. Never restore an old content snapshot's serial as the current serial.
- Commit the serial watermark before making a zone file with that serial
  available to BIND. If host-crash durability is promised, fsync of the written
  state and relevant directory must precede publication; current helper does not
  provide this. Stage/render errors should be found before publication where
  practical. Recovery must reconcile JSON-ahead-of-zone without decrementing.
- A replay may either preserve a safely identified identical already-committed
  version or allocate another newer serial. Do not claim exactly-once execution
  merely because replaying one record delta is idempotent.
- A fresh create can seed from its supplied serial only when there is no retained
  served-zone history. Destroy/recreate with existing secondary or signed state,
  restored backups, missing/corrupt state and externally/manual advanced BIND are
  recovery cases, not ordinary empty initialization. Reconcile or refuse unsafe
  publication rather than guess a serial from stale API state.
- A bound of less than half the serial space between participating copies is
  inherent in RFC 1982. No local integer algorithm alone repairs arbitrarily
  divergent replicas, DNSSEC-managed served serials or multiple independent
  primaries. Those boundaries need explicit ownership/recovery decisions.

Using the incident ordering, persisted 73 followed by requested 75 can publish
75; the later request 74 still applies its record deletion and publishes 76.
A subsequent undo/retry publishes 77 or later as appropriate. Discarding 74
would preserve the unwanted PTR and is not a fix.

## Verification inputs and remaining gaps

No checks were run under the proposal-only assignment. Existing real-file zone
specs (`libnodectld/spec/nodectld/dns_server_zone_spec.rb:12-39`) already provide
temporary JSON/zone paths but test rendering, not serial monotonicity. The
UpdateRecords command spec uses a zone spy (`commands/dns_server_zone/update_records_spec.rb:10,33-43`)
and cannot establish persistence or undo serial behavior.

The smallest meaningful future cases for this node boundary are:

- Two distinct record deltas requested in serial order 74/75, executed 75/74;
  assert both final content changes and strictly advancing published SOAs.
- Equal/stale candidate, `2^32-1 -> 0`, exactly-half-distance comparison, invalid
  serial, same-object repeated saves and fresh-object restart.
- Barrier-controlled forward/rollback writers on the same zone, proving both
  updates survive and serial allocation is exclusive; include configured extra
  forward capacity if supported.
- Multiple records interrupted between writes (or one command batch commit if
  design chooses batching), replay after file publication, JSON-ahead-of-zone,
  and failure before DB result; assert the stated recovery contract.
- Successful reload followed by inverse mutation: assert restored content is
  eventually loaded with an advancing serial, rather than only checking files.
- Destroy/undo and recreate retain watermark; startup with missing/corrupt state
  follows an explicit refusal/reconciliation path. External-source and secondary
  files remain owned by BIND transfer behavior.

Open design dependencies for architect/peers: API/database meaning and rollover;
pending signed-transaction compatibility; full-record snapshot lifecycle locks;
mixed old/new writer operation; DNSSEC unsigned/served serial relationship;
multiple primaries/failover; whether to support host power loss automatically or
document a bounded reconciliation procedure. The investigated source does not
establish these guarantees. No production state was re-examined.

Session tracking and acceptance remain lead-owned; this package writes only this
investigation file. [Stable session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-vpsadmin-dns-serial-ordering/).
