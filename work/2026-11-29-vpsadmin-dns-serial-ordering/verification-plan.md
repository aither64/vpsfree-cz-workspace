# DNS serial ordering: proposed verification

Owner: implementer2, investigation C. Proposal only; no application edits,
checks, builds, production reads, commits or lifecycle actions were performed.
All source references below are to vpsAdmin
`426c87cabd524bb37f37d9f2aa80b1eb35fcd601` in the canonical bare repository.
The lead fetched this revision. The sole intervening commit from the incident's
`e1ec33c7090c4d1cb94c0955f945c41a62604e87` is `426c87cab` (`webui: update
dependencies`), changing only `webui/composer.lock` and
`webui/php-packages.nix`; it does not change this investigation's source or guides.

This plan supports the architect's emerging node-time allocation proposal:
retain the signed serial as a candidate, apply stale record deltas, choose an
RFC 1982 advancing serial at execution, and serialize the full
read/mutate/persist operation across forward execution and rollback using
the chosen shared lock. It does
not select persistence or recovery mechanisms on the architect's behalf.

## Suitable existing test homes and their limits

| Home at the pinned revision | What it already provides | Required extension / limit |
| --- | --- | --- |
| `libnodectld/spec/nodectld/dns_server_zone_spec.rb:12-39,68-80` | Temporary JSON/zone paths, real `DnsServerZone`, and `named-checkzone` validation. | Add serial arithmetic, disk-state, restart and publication-failure cases. Current examples cover record rendering, not serial ordering. |
| `libnodectld/spec/nodectld/commands/dns_server_zone/delete_records_spec.rb:22-35` and neighboring create/update/server/destroy specs | Command selection and inverse operation assertions. | They replace `get_dns_server_zone` with a spy. Add real file-backed command cases; passing the current spies cannot establish serial or record persistence. |
| `libnodectld/spec/nodectld/command_spec.rb:10-18` and `spec/support/signing_helpers.rb:26-36` | Execute/save real transaction rows; signed immutable payloads with chain, dependency, handle, node and reversibility. | Exercise actual DNS handlers with temporary files to verify pending messages, transaction results and confirmations, rather than only calling a helper. |
| `api/spec/models/transaction_chains/dns_zone/destroy_record_spec.rb:38-61` and neighboring DNS chain specs | Command sequence and confirmation inventory against MariaDB. | Check retained incoming serials and complete delta payloads for both chains. These are construction tests, not daemon/BIND execution. |
| `tests/suite/dns/server-zone-lifecycle.nix:34-44,62-96,102-173,198-237` | Real nodectld, BIND, signing, runtime files, answers, create/update/delete/destroy. | Reuse for the execution/publication boundary and add explicit SOA assertions. It currently has one DNS node. |
| `tests/suite/dns/zone-transfer-config.nix:79-127` | Adding/removing an allowed peer and inspecting named.conf. | Peer `203.0.113.250` is a configured address, not a running secondary. This is not AXFR/IXFR convergence evidence. |
| `tests/suite/dns/secondary-transfer-errors.nix:34-36,114-175` | Ingesting normalized BIND log messages and exposing transfer status. | It injects journal messages. It does not prove actual transfer or content convergence. |
| `tests/machines/dns-server-node.nix:9-57` | Services VM and one DNS VM on socket/user networks. | A faithful replication test needs an additional BIND secondary fixture, reusing these configurations where appropriate. A second vpsAdmin primary is needed only if multiple primaries remain supported. |
| `tests/suite/network/common.nix:1029-1069` | Existing zone-path, config, file-polling and `named-checkzone` helpers. | Use existing helpers and bounded condition polling; add a compact SOA/content assertion rather than a new runner. |

`libnodectld/spec/spec_helper.rb:17-23,59-82` loads the core schema and wraps
examples in one shared DB transaction. File-only thread interleaving cases can
share that fixture, but tests using multiple DB connections or child processes
must not assume that uncommitted fixture rows are visible there. Use committed,
disposable runtime fixtures or independent connections with deliberate setup
for those cases. Pure arithmetic tests do not substitute for this boundary.

## Deterministic incident regression

Use a synthetic zone such as `12.0.192.in-addr.arpa.` with baseline serial 73,
two enabled PTR records A and B, and a third retained sentinel C. Two separate
chains are prepared in order: older A carries candidate 74 and deletes A;
newer B carries candidate 75 and deletes B. Do not discard chain A because its
candidate is stale.

1. In a real file-backed command spec, construct both command instances with
   the legacy payload shape. Execute B completely, then A. The selected policy
   should produce 75 then 76; read the JSON and generated SOA after each command.
   Final records must contain C and neither A nor B, with IDs and unrelated
   record fields preserved. Reconstruct objects between commands so a cached
   object cannot hide failure to load persisted state. This must fail on the
   pinned old implementation because its final SOA is 74.
2. At the signed transaction boundary, retain both original input byte strings
   and signatures. Execute/save B's mutation and reload, then A's mutation and
   reload. Verify normal success/confirmations, both deltas applied, and no
   payload rewriting or re-signing. This distinguishes the fix from stale
   transaction rejection.
3. In the disposable VM test, prepare both chains while the DNS daemon is
   controlled by the fixture. Hold A in `staged` state before starting polling;
   let B finish and verify primary and real secondary both serve serial 75 with
   only B removed. Then set A to `queued` and let it finish. Chain state is not
   part of the signed payload (`api/models/transaction.rb:165-173`), and polling
   only selects queued chains (`libnodectld/lib/nodectld/daemon.rb:213-244`).
   This gives a deterministic eligibility gate without production access,
   backup jobs, guessed timing, signature mutation or a new runtime wait command.
   It simulates late arrival at DNS; it does not retest backup scheduling.
4. After A, assert primary JSON and zone SOA are 76, both authoritative servers
   answer SOA 76, A and B are absent on both, and C remains on both. Use direct
   authoritative queries plus a normalized AXFR record comparison where the
   fixture permits transfer. Do not accept a successful reload or equal serials
   alone as proof of equal contents. Record the two mutation/reload order from
   transaction IDs/status and runtime logs. Restart nodectld and BIND and repeat
   the content/SOA assertions without another mutation.

A gate at chain state is a test arrangement, not a proposed application change.
The cheap command regression owns the literal 75-before-74 case even if the VM
fixture must arrange its initial serial through its existing creation path.
The VM acceptance remains the same exact candidate order and intermediate
secondary convergence, not merely any two concurrent requests.

## Regression matrix

All assertions inspect records as well as serials. Compare serials using
`0 < ((new - old) % 2**32) < 2**31`; ordinary numeric `>` is incorrect at wrap.
The helper's expected boundary values should be explicit constants so its tests
do not derive their answer by calling the production helper.

| Case | Deterministic setup and acceptance | Layer |
| --- | --- | --- |
| In-order baseline | 73 → incoming 74 → incoming 75; both independent edits survive and selected policy retains these normal values. | Real command/files |
| Incident order | 73 → incoming 75 → incoming 74; effective 75 → 76, both deletions retained, sentinel present. | Real command/files; signed rows; VM transfer |
| Equal, repeated and stale candidates | Apply equal candidate, replay the same create/update/delete, then a distinct edit with the same or lower candidate. Each publication has an advancing serial; records remain unique by ID and all intended independent effects survive. If no-op replays are deliberately optimized, assert unchanged data/serial only under the documented no-publication policy. | Real command/files |
| Batch records | Multi-record create/update/delete with a stale candidate; assert every record effect and the selected per-command/per-save allocation contract. Do not require exactly one increment if the chosen implementation persists each record separately. | Real command/files |
| Zone metadata and server changes | TTL/email/NS updates and rollback, add/remove nameserver, enable/disable and re-enable; real JSON and generated zone preserve records and each changed published SOA advances. Transfer-only config with unchanged zone contents follows the documented policy. | Commands/files; existing lifecycle/config VM tests |
| Shared forward/rollback exclusion | Pause forward A after lock entry and before load; start rollback B for the same zone, observe B cannot enter load; release A and assert B loads A's committed state. Reverse roles and repeat. Also pause after load before persistence to detect locks covering only allocation. Use queues/barriers and bounded joins, not sleeps. Final records reflect the selected serial execution order with no lost unrelated edits. | Real commands with thread barriers |
| Different-zone behavior under the chosen lock | If per-zone parallelism is promised, hold zone X's lock and require Y to complete; then release X and verify both files and records. A smaller global DNS-operation mutex is acceptable: document that Y waits and assert both operations complete after release. Preserve any required named.conf serialization. | Real commands with barriers |
| Lock failure/retry | Raise during read, JSON write or zone generation; waiters are released by ensure, retry loads committed state, and no second publication reuses an already published serial for changed content. | Failure-injected files/commands |
| Rollback after intervening edit | Execute deletion A; execute independent B; roll back A. A is restored, B remains effective, and rollback gets a serial newer than the latest state instead of restoring candidate/original serial. Repeat for create/update and metadata. Same-record conflicting update semantics must be documented, not inferred as fixed by serial allocation. | Real commands; signed rows |
| Restart with normal persisted state | Destroy Ruby objects/process-local lock state; reopen from existing legacy JSON and issue a stale candidate. Advance from persisted effective serial and preserve records. | Files; VM restart |
| Crash before JSON commit | Kill child/fail before atomic rename. Restart sees complete prior JSON; retry applies delta and publishes newer data. Partial writes must not be treated as committed state. | Child process/file fault injection |
| Crash after JSON before zone file | Persist new JSON, stop before zone publication, start a fresh process with the old zone file. Under the chosen recovery contract, replay/reconciliation must preserve the persisted delta and publish a valid advancing SOA before reload; then secondary converges. A daemon restart alone is not assumed to regenerate files. | Process/file fault injection; one VM recovery scenario |
| Crash after zone file or reload, before transaction save | Simulate node-side success before DB acknowledgement; replay uses persisted effective state, content is idempotent for record IDs, serial does not go backwards, final confirmation is correct. Include duplicate rollback recovery. | Signed rows; VM recovery |
| Unsigned serial wrap | Exercise 4294967294 → 4294967295 → 0 (or documented zero-skipping successor 1), then stale pre-wrap candidate. Every step must be valid RFC 1982 advancement; BIND accepts/replicates wrapped serial and DB/status preserves it as unsigned. | Arithmetic; files; focused VM transfer |
| Half-range ambiguity and invalid candidate | Distance exactly 2147483648, candidate just across half range, negative, >4294967295 and missing/nil. Assert the architect's explicit reject/fallback policy, no malformed SOA and no silently accepted backwards publication. Missing serial may be normal for some config paths. | Arithmetic/commands |
| Multiple supported primaries | If retained, force different order/replay counts per primary, then compare complete records and secondary transfer authority. Equal serials must not certify equal contents. If rollout support is single-writer only, document/exercise the gate rather than claim this passes. | Multi-primary integration only if supported |
| Initialization/transfer/recreate | First create without JSON uses valid seed. Internal secondaries/external-source zones do not synthesize local SOAs. Destroy rollback/recreate with a retained secondary must use a surviving/reseeded serial witness or stop with the documented operator recovery action. Missing/corrupt JSON with a surviving zone file/secondary is not equivalent to first creation. | Create/destroy commands/files; transfer VM |
| API allocation wrap | Seed API `DnsZone.serial` at unsigned maximum and prepare the next chain. Require a modulo-safe atomic API allocation policy, or explicitly constrain support: node wrap tests alone cannot establish end-to-end wrap. Include concurrent allocators if API allocation changes. | API model/chain specs |
| Monitoring reconciliation | Feed BIND effective serial 76 when API allocation remains 75; `DnsServerZone.serial` and Prometheus export show 76 while `DnsZone.serial` remains the allocation counter unless the design explicitly changes ownership. Include serial 0, maximum and nil status. Do not silently copy status back as a new allocation authority. | Existing status/export specs; runtime ingestion |

The shared lock case must exercise the same actual lock entry points used by
forward and rollback handlers. `libnodectld/lib/nodectld/queues.rb:151-152`
routes rollback through a separate queue; a single forward DNS worker does not
prove mutual exclusion. A global DNS-operation mutex is sufficient if its
serialization is documented; per-zone parallelism is not an acceptance requirement
unless the final design chooses it. Thread barriers are sufficient for an in-process mutex
contract. If the design supports multiple concurrent daemon processes writing
the same paths, add process exclusion tests for its actual file lock contract;
do not imply an in-memory mutex provides it.

## Compatibility and recovery evidence

The API signs the whole JSON input in `api/models/transaction.rb:165-173`.
`NodeCtld::Command#execute` verifies those bytes before parsing/dispatch
(`libnodectld/lib/nodectld/command.rb:32-68`) and checks chain/dependency/handle/
node/reversibility (`:491-496`). Numeric handle registration (`:321-323,365-367`)
and arbitrary parameter loading (`commands/base.rb:13-19`) do not negotiate a
serial policy or runtime version. Therefore preserving the payload shape permits
old pending signed messages to reach a new handler without re-signing; changing
stored serial bytes would invalidate their signature.

| Combination | Required evidence / boundary |
| --- | --- |
| Old API / new daemon | Signed old create/update/delete/config messages, including already queued 74/75 and rollback, execute unchanged under new policy; legacy JSON loads. |
| New API / old daemon | If payload remains identical, decoding is compatible but the old daemon still permits backwards serials. The fixed guarantee cannot cover those executors. If any required field/handle changes, test explicit rejection/deployment ordering instead. |
| New API / new daemon | Normal, stale and wrapped candidate paths satisfy matrix; API counter and node effective serial may diverge. |
| Software rollback to old daemon | New JSON must remain readable if this is promised. Readability alone does not preserve monotonicity: legacy execution can lower serial again. State the operator restriction/recovery before claiming safe downgrade. |
| Pending rollback after upgrade | Preserve historic signed params, allocate a new effective serial, retain unrelated intervening edits. No transaction input rewrite. |
| Destroy/recreate or backup restoration | `DnsServerZone#destroy` deletes zone and JSON (`dns_server_zone.rb:106-109`); destroy rollback reconstructs the signed record snapshot (`commands/dns_server_zone/destroy.rb:14-18`, `api/models/transactions/dns_server_zone/destroy.rb:20-35`). Without a surviving serial witness, current source cannot infer a retained secondary's newer serial. Require the selected recovery policy and a test for it. |

The observed serial already has a separate consumer path: nodectld reads BIND's
statistics (`libnodectld/lib/nodectld/dns_status.rb:73-81`), supervisor stores it
on `DnsServerZone` (`api/lib/vpsadmin/supervisor/node/dns_status.rb:33-46`), and
the Prometheus task exports that field (`api/lib/vpsadmin/api/tasks/prometheus.rb:506-518`).
That path does not update `DnsZone.serial`. `api/models/dns_zone.rb:88-92`
uses `increment!` without wrap handling, while `api/db/schema.rb:392` is an
unsigned integer. Treat this as an explicit feasibility boundary, not a solved
issue because Ruby integers can represent larger values.

`check_reverse_records` selects only host IPs with a configured reverse record
(`api/lib/vpsadmin/api/tasks/dns.rb:15-19`). It can verify existing expected PTRs,
but cannot prove deletion of the now-unlinked A/B PTRs from secondaries. The
incident regression must directly assert their absence.

## Proposed execution sequence and actual commands

These are future commands, not executed evidence. Use a new authorized feature
worktree, never the bare repo or a peer worktree. Repository guides are
`docs/agent-instructions/development.md` and `testing.md`; reread if changed.
The component shells enter the component directory. Nix provides the pinned
vpsAdminOS input, MariaDB and BIND tools; do not point tests at a real database.
The auto DB runner is used when neither `DATABASE_URL` nor local API database
configuration is supplied. The libnodectld suite appends `_libnodectld`.

1. Implement the smallest file-backed and signed-command regressions and run
   focused checks in `nix develop .#libnodectld`:

   ```sh
   bundle exec rspec spec/nodectld/dns_server_zone_spec.rb \
     spec/nodectld/commands/dns_server_zone spec/nodectld/command_spec.rb
   bundle exec rubocop
   ```

   Existing CI uses this same shell and full `bundle exec rspec`
   (`.github/workflows/libnodectld-specs.yml:83-107`); its CI-only setup builds the
   libosctl extension in a temporary copy. The local shell already prepares its
   normal dependency path. Add a named spec path if implementation introduces a
   focused serial helper or command persistence spec.
2. If API allocation or runtime status semantics change, enter
   `VPSADMIN_PLUGINS=all nix develop .#api`, then repeat affected specs in core
   mode using `VPSADMIN_PLUGINS=none nix develop .#api`:

   ```sh
   bundle exec rspec spec/models/transaction_chains/dns_zone \
     spec/models/transaction_chains/dns_server_zone \
     spec/models/dns_server_zone_spec.rb \
     spec/supervisor/node/dns_status_spec.rb
   bundle exec rubocop
   ```

   Add the new DnsZone counter spec if required. Model/supervisor specs belong
   to the existing `foundation` API topic; API DNS resource specs belong to
   `dns`. Use the testing guide's authoritative topic reproduction for complete
   selected topics, rather than assuming a new model spec goes in `dns`.
   No schema export/client regeneration is justified by a node-only internal
   behavior change; reassess actual declarations if the later API diff changes
   the exported contract.
3. Finish intended commits and quick checks, then obtain required independent
   final review. Only after review run longer VM validation under the monitor
   skill and repository test-runner. Existing commands from the repository root:

   ```sh
   ./test-runner.sh ls
   ./test-runner.sh test dns-server-zone-lifecycle
   ./test-runner.sh test dns-zone-transfer-config
   ./test-runner.sh test dns-secondary-transfer-errors
   ```

   Add the proposed true two-server regression to `tests/suite/dns/` and
   `tests/all-tests.nix`, using existing RSpec-style examples, and enumerate its
   actual new name before executing it. Existing three commands remain
   complementary regressions; none proves the new transfer case by itself.
   If selection rules change, run `ruby tests/ci-selection-test.rb` and the
   guide's representative `./test-runner.sh ls --filter 'tag=ci && (...)'`
   selection checks. Refresh gem metadata only if the final change requires it,
   with the guide's `rake vpsadmin:gems`/component task; do not build IDs or upload
   gems. No local kernel build is expected.

For the future result record, retain exact base/head, effective dependency/input
identity, commands/results and remaining limits. Do not broaden into a full VM
suite unless failures or changed scope justify it. The critical stopping
condition is passing literal 75-then-74 content preservation, shared rollback
exclusion, supported crash recovery, and real secondary convergence. Equal
serials, successful chain status, log injection or helper arithmetic alone do
not meet it.

## Open design decisions and limits

- The architect must settle half-range/invalid candidate handling, whether 0 is
  used at wrap, replay/no-op publication policy, and the granularity of serial
  allocation within batched commands before tests can assert exact values there.
- Recovery after JSON publication but before zone publication needs a concrete
  mechanism and operator-visible failure path. Current write ordering is JSON
  then zone (`dns_server_zone.rb:101-104`); process restart is not itself proof
  of automatic reconciliation.
- Destroy/recreate, missing/corrupt local state, downgrade and restoration from
  older backups need an explicit supported boundary. Do not expand this fix into
  a general DNS repair subsystem merely to make all scenarios automatic.
- Multiple independent primaries can publish different contents under equal
  serials when order differs. The design must state the supported writer model
  and test its chosen restriction or coordination; monotonicity on one node is
  insufficient to establish multi-primary equivalence.
- This is source-based feasibility and a proposed plan. No checks have run and
  no current production assertions are made. Initial test durations and the new
  secondary fixture's exact machine configuration remain to be established by
  the authorized implementation package.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-vpsadmin-dns-serial-ordering/>
