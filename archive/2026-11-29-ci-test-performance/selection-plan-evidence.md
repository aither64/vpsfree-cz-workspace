# Whole-suite selection planning evidence

Owner: implementer1. Final evidence, accepted by lead, for architect0's
implementation plan. Runtime savings from the proposed qualification remain
unmeasured.
Investigation only: no source edits, builds, Nix evaluations, CI mutations,
commits or lifecycle actions. Previous qualification package was accepted.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-ci-test-performance/>

## Scope and decision

Replace blanket full-suite fallback on ordinary pushes with an explicit,
reviewed selection policy: affected operation probes plus a small critical core
for known shared changes; weekly/manual full inventories retain backend coverage.
Reduce work, rather than just dispatching or sharding the same work sooner.

User goal: verify the needed changes as fast as possible with minimal runner
work. Earlier 1–2–3-hour guidance is historical, neither a duration goal/floor
nor a hard gate. Mandatory affected physical checks remain required, and a
complete passing run remains green regardless of duration. Unknown runtime
paths fail qualification quickly and actionably; they do not silently skip or
start an automatic full run.

This supersedes the previous report's conservative full-on-every-shared-input
proposal. Known shared seed/lock/config changes can pass a **declared ordinary
scope** after critical core plus appropriate cheap/affected checks; their named
extended residual runs weekly. A manual full run is explicit risk escalation,
not an exact-head gate for every feature.

## Exact source and completeness accounting

Fresh session/environment identity and same-session roster matched the assigned
session. Fresh GitHub default query returned vpsAdmin master
`8df386afd5c32d8c03589fa4bd60f77509780a90`.
Pinned runner: vpsAdminOS
`e9d55bada43c888ae91139d549d156a0831817de`.
Prior required guidance remains applicable and unchanged in this context.

Source inventory is `tests/all-tests.nix:24–148`, read from the canonical bare
clone by explicit SHA. A bounded Python source scan read every declared scenario,
its literal name/tags/script form and the shared cluster template. It found:

| Inventory at inspected head | Parents | Scripts |
| --- | ---: | ---: |
| All declared | 123 | 141 |
| Current `tag=ci` | 120 | 138 |
| All declared backend (excluding real-cluster WebUI parent) | 122 | 122 |
| Current ci backend | 119 | 119 |
| Real-cluster WebUI | 1 | 19 |

**All counts are source-predicted**, not a fresh Nix metadata evaluation or
passing execution. There are 122 single-script parents and one 19-script
WebUI parent. Cluster 1-node/2-node inherit `ci` and their names through
`tests/suite/cluster/common.nix:12–23`; direct literal-only scans miss them.

Three registered backend scenarios currently lack `ci`:

- `storage/dataset-migrate-with-exports` (`tags:24–27`);
- `vps/migrate-with-descendants` (`tags:23–27`);
- `vps/migrate-interrupted-rsync` (`tags:24–28`).

Their reason for exclusion, supported status and fresh outcomes are unknown.
Assess ownership, enablement and known failures before claiming weekly
exhaustiveness. Do not silently add them and call them proven, or silently omit
them because `tag=ci` omitted them. An active supported operation must receive
weekly and directly affected coverage; an intentional retirement needs an
explicit reviewed disposition.

All nonregistered Nix files under `tests/suite` were the eight common helpers:
admin, alerts, cluster, network, storage/remote-common, supervisor, tasks, user.
Alerts/cluster common files generate names; they are templates, not unregistered
standalone scenarios. No standalone scenario family was left unaccounted.

Reproduction used `git show <SHA>:tests/all-tests.nix`, a regex of the declared
quoted paths, then `git show <SHA>:tests/suite/<path>.nix` for each path and
the shared template exceptions. No inferred machine realization or runtime cost
was used to derive these counts.

## Minimal explicit selector contract

Use the existing YAML path rules, Ruby selector, Nix metadata and filter runner.
Do not introduce dependency discovery, a cost database or adaptive scheduling.

Keep one central classification in `tests/ci-tags.nix` (or a single explicit
manifest consumed there): each registered parent/script has a stable exact case
identity, backend/browser disposition, operation group and lane eligibility.
Use namespaced tags such as `ci-case-*`, `ci-op-*`, `ci-core` and
`ci-suite-backend`; names are a proposal for the architect, not a new protocol.

An exact case identifier must not be a domain alias. Current `[name]` tags
(`ci-tags.nix:120–124`) can collide with derived domains: parent
`vps-migrate` shares its tag with the whole migration family
(`130–134`). Existing runner filters support tag/label comparison,
AND/OR and inequality (`cli/filter_expression.rb:25–58,99–113`), not path
comparison. Namespaced exact tags avoid new runner selection APIs.

`tests/ci-selection.yml` should map production/test paths to those explicit
operation/case sets, with a clear distinction between:

- changed test/spec/private helper -> exact case or all actual helper consumers;
- changed leaf runtime operation -> operation default plus mandatory directly
  affected recovery/mode cases;
- known shared runtime/build input -> declared core plus affected cheap checks,
  selected operation probes where known, and named weekly residual;
- unknown runtime or unresolved deletion/rename classification -> non-successful
  qualification, actionable unmapped-path list and optional core diagnostics;
- docs/spec-only skip only when their declared independent checks cover them.

Union all applicable known groups for multi-file changes. Split or remove the
old broad overlapping patterns: adding a specific rule cannot subtract the
current `vps/storage/node/network` union. Do not globally switch to first-match
rules, which would under-select genuine multi-component changes.

Selected manifest outputs should contain exact source/base/policy version,
changed paths, matched rules, required ordinary case IDs, selected browser/API
checks, weekly-only residual by family, unknown paths and escalation reason.
This is an ordinary compact artifact/summary, not a durable scheduling service.

## Critical core and complete family lane map

Candidate core sets (not all mandatory for UI/docs/test-only changes):

- **Service core:** `services-up`.
- **Node/protocol core:** `vps/start-stop-restart-boot` and
  `tx/invalid-signature`.
- **Transfer core:** `vps/migrate-with-data-check`.

For known broad backend seed/dependency/config changes, the proposed four-case
core is the union of these sets plus the relevant existing migration/API/
component checks. Services-up is a services-only VM
(`services-up.nix:26–40`); lifecycle exercises real guest behavior; migration
checks payload/source cleanup; signature exercises the node protocol. Four
parent identities do not establish a duration guarantee or complete backend
coverage. Each operation's ordinary default below is chosen **when affected**,
not appended for every push.

Every row's full declared inventory belongs to weekly/manual backend full.
Rare/error/recovery cases in weekly are promoted into ordinary **immediately
when the changed path affects their behavior**. Weekly is residual coverage,
not permission to ignore directly affected physical guarantees.

| Family / registered parents (source all-tests lines) | Ordinary affected/default scope | Mandatory promotion triggers / weekly residual |
| --- | --- | --- |
| Cluster 5 (25–29) | 1-node/2-node smoke for topology/node changes; key generation for migration-key changes; evacuation basic for evacuation planner/task | Concurrency/capacity/task changes include evacuation concurrency; migration chain changes include its swap/evacuation consumers. Both full cluster topologies remain weekly. |
| Admin 9 (30–38) | Exact environment/resource/dataset-plan/scheduler/nodectl/mount/network-primary/watchdog parent matching changed component | Shared nodectl/daemon control fans out read+queue+refresh/watchdog; mount/network/resource consumers add their physical cases. All nine weekly. |
| Alerts 4 (39–42) | Matching escalation/report/OOM/lifetime parent and matching API tests | Shared event/report/lifecycle hooks combine consumers; no blanket VPS/storage tests for a mail-only template. All four weekly. |
| Tasks 4 (43–46) | Matching auth-housekeeping, expansion, reverse-DNS or Prometheus parent | Dataset expansion includes refquota/error recovery; reverse DNS includes real DNS consumers; shared task framework adds protocol/core. All four weekly. |
| Supervisor 1 (47) | Runtime ingestion for changed ingest/ct monitor/reporters | It touches VPS/storage/network/node state; retain relevant producer probes when changed. Weekly includes full ingestion case. |
| Download-mounter 1 (48) | Its exact daemon/mount scenario plus API/download tests | Shared snapshot/stream/remove handling includes related storage download cases. Weekly retains it. |
| Client 1 (49) | Client snapshot-download flow plus changed client specs | Packaging/protocol changes add service/real contract; no blanket storage history for formatter-only code. Weekly retains it. |
| Node 1 (50) | Registration + node/protocol core for registration/auth/config | Shared node runtime/protocol adds affected operations, not only registration smoke. Weekly retains it. |
| Pool 1 (51) | Pool create + affected pool transaction tests | Send-key/transfer role changes add local/remote transfer/migrate; shared allocator adds VPS/storage consumers. Weekly retains it. |
| Storage 42 (52–93) | Operation-specific probes in the next table | Error/interrupt/descendant/export/rsync/local/retain/multitarget paths promote corresponding cases; do not attach all 42 to every storage edit. All 42 assessed/dispositioned weekly. |
| Network 5 (94–98) | Matching interface lifecycle/routes/shaper or export lifecycle/enable-hosts | Shared IP allocator/routing/exports add swap, migration IP retention, mount/export and user-cascade consumers as applicable. All five weekly. |
| DNS 3 (99–101) | Real server-zone lifecycle for record runtime; transfer config/errors for matching feature; reverse-record task when affected | Shared DNS/state changes include suspension/deletion cascade consumers. Browser DNS UI qualification separate. All three weekly. |
| User 5 (102–106) | Matching create/suspend/soft-delete/hard-delete/namespace parent + API auth/role tests | Namespace/ownership adds clone-different-owner; state lifecycle includes DNS/export/VPS cascades; auth cleanup adds housekeeping. All five weekly. |
| Transaction 6 (107–112) | Exact lifecycle/signature/confirmation/rollback/keep-going/retry parent; signature core for shared envelope | Shared engine/confirmation/rollback/signature paths require all relevant six + representative lifecycle/transfer; cannot replace recovery with happy path. All six weekly. |
| VPS 32 (113–145, console-router separately at 116) | Operation-specific create/lifecycle/config/password/resource/mount/clone/migrate/replace/delete checks | Changed options/descendants/recovery/maintenance/backup/swap promote exact physical variant. All 32 assessed/dispositioned weekly, including two nonci scenarios. |
| Console-router 1 (116) | Exact console router + component protocol tests | Console transport/auth changes retain real console/session contract; UI mocked embedding is separate. Weekly retains it. |
| Services/API 1 (146) | Services-up for changed API packages/metadata/service modules/migrations | Existing API full/core/migration checks retain exact-once accounting; field/auth/metadata changes add nonbrowser PHP↔API contract + consuming mocks. Backend operation changes still use their family. Weekly services smoke retained. |
| Real WebUI 1 / 19 scripts (147) | During transition, relevant existing scripts only; target is mock-browser qualification of all existing assertions | Retire physical browser parent only after assertion/real-backend coverage migration gates. Weekly target has full mock-browser, all backend operations and nonbrowser real protocol contracts; does not retain deprecated physical browser as duplicate. |

## Storage/VPS subfamily selection, not blanket domain expansion

Storage owner's exact index: [storage-coverage.md](storage-coverage.md).
The 42 storage parents partition as 6 backup/preservation, 6 rollback/restore,
6 download, 6 dataset migration, 1 group snapshot, 3 topology, 9 advanced
history/retention and 5 destroy. Counts include the one nonci scenario.
Operation owner's accepted map: [operation-coverage.md](operation-coverage.md).
Its 77 parents are all 32 VPS plus 45 other operation parents; together with
42 storage, the three pool/download-mounter/client parents and one WebUI parent,
this reconciles to all 123 declarations. These are coverage proposals, not
passing evidence.

| Operation family | Candidate ordinary default on affected production path | Promote in ordinary when directly affected; remaining combinations weekly |
| --- | --- | --- |
| Backup/preservation | `storage/backup-full-incremental-remote` | Local-send -> same-node full/incremental; send/receive failure -> interrupted sender/receiver; retention of lagging targets -> both multiple-destination variants. |
| Rollback/restore | `storage/rollback-from-remote-backup` | Reinstall restore, descendant preservation, receiver rollback/cleanup and local rollback paths each require their corresponding scenario. |
| Snapshot download | Archive generation plus remove; full/incremental stream by changed format/plan | Incremental transfer/base-branch mismatch and download-mounter/client handling promote exact cases; no need all history deletion cases. |
| Dataset migrate | `storage/dataset-migrate-remote` | Local-send/rsync/retain-source/export relocation -> matching named variants, including assessed nonci exported-remote case. |
| Group snapshot | `storage/group-snapshot` | Shared snapshot creation adds backup/download/rollback consumers. |
| Pure topology diagnostic/fixture | `storage/topology-fixture-replay` | Live DB/ZFS capture or normalization schema -> reconciliation/roundtrip; offline replay cannot prove physical graph capture. |
| Advanced history/rotation/prune | Matching source-rotation/shared-snapshot/branch case + replay | Tree/branch/refcount/delete-order change promotes affected dependent branches/multitarget/complex history, even expensive. Pending contracts stay visible. |
| Dataset/VPS destroy | Matching basic/after-rollback destroy | Complex history/descendants/backups/detach paths promote their exact five storage destroy variants plus VPS hard-delete-basic. |
| VPS create/lifecycle/config | Matching create/lifecycle/password/key-data/resource/autostart/mount scenario | Reboot/autostart, namespace, mount, expiry/confirmations and real guest side effects are distinct; no generic create-only proof. |
| VPS migrate | `vps/migrate-with-data-check` | Chain/caller changes add migration options, mounts/descendants, swap and evacuation; rsync cleanup -> interruption; task capacity -> evacuation concurrency. Broad migration implementation may legitimately select many of these; it must not be capped silently. |
| VPS clone | Same-node or remote according to path | Consistency/stop/snapshot-retain/ownership/descendants/mounts -> exact branch scenario; data checksum and source-preservation guarantees retained. |
| VPS replace/reinstall | Same-node/remote or reinstall according to path | No-start/backups/history/descendants/mounts/key-data -> exact physical variant. Reinstall is intentionally destructive to old rootfs; preserve its expected guarantees. |

Known pending cases `storage/repeated-rollback-branching`,
`storage/complex-rotation-order-pending` and
`vps/clone-remote-consistent-keep-snapshots` remain classified with their
existing expected/pending semantics. Do not convert pending into proved success,
drop them for speed, or treat an unexpected pass/failure differently from the
runner's existing semantics.

## Concrete production-path mapping proposals

This table names positive dependencies. It does not assert a complete
transitive graph. Exact case lists should be hand-maintained in the central
groups and reviewed with operation owners, not dynamically discovered in CI.

| Changed path class | Required ordinary mapping | Explicit residual / caveat |
| --- | --- | --- |
| API `operations/vps/migrate*`, `transaction_chains/vps/migrate/**`, node send-state/rootfs/sync/cleanup | Transfer core + migration cases for the changed branch; swap and evacuation consumers for shared migration implementation | Matrix modes unaffected by the change weekly; shared root-path logic can require broader affected variants. Direct callers: swap.rb133/293, task vps_migration.rb126. |
| API backup wrapper/scheduling; storage send/recv/check/rollback/snapshot/rotate/tree/branch helpers | Backup/restore/download/dataset-migrate and VPS consumers **according to changed primitive**, plus targeted failure/retention cases | Wrapper-only change need not select every history fixture; shared refcount/receive/rollback cannot select only generic backup smoke. Source links in storage-coverage. |
| `libnodectld/commands/dns_server_zone/**`, DNS zone/runtime code | DNS lifecycle + relevant transfer/config/errors; reverse-record/user cascade consumers when shared DNS state changes | No unrelated storage/VPS tests solely due `libnodectld/**` catch-all; browser DNS mocks when API/UI fields changed. |
| `libnodectld/commands/network_interface/**`, export/mount helpers, shared allocator | Interface/export scenarios; migration IP retention, swap, mount and user lifecycle consumers when their behavior is affected | Direct shaper/rename leaf can be narrower than shared IP allocation. |
| `libnodectld/commands/base.rb`, daemon queues/signature/confirmations, shared transaction envelope | Protocol/node core + transaction recovery cases + representative physical consumers selected by shared contract | Known shared policy lists weekly residual; no blanket all-node-domain union. Signature/recovery assertions cannot move to weekly when directly changed. |
| API user state/namespace/ownership/auth resources | Matching five-user family subsets, namespace clone consumer, auth housekeeping, API role-negative tests; nonbrowser OAuth/metadata contract if wire contract changed | Auth API tests that use Basic are not OAuth parity. Broader lifecycle/ownership affects actual physical cascades. |
| API scheduler/alerts/tasks/supervisor | Matching runtime parent, API/resource/topic checks and producer/consumer scenario where affected | Ingestion/report-only leaf does not require every expensive storage family. |
| `webui/pages/forms/*.php`, frontend helpers/assets | Consuming mock-browser specs and existing PHPUnit; shared helpers select all consumers | Target implementation is mock-only browser with PHP-side HTTP fixture too; do not retain physical cluster browser as weekly fallback after migration. |
| API fields/schema/metadata/auth or HaveAPI client/dependency | Affected resource/topic checks + nonbrowser real metadata/OAuth/session wire contract + consuming browser mocks | Existing API exact-once full/core topic contract preserved; new gap tests must fit explicit patterns, including incident-policy read and role-negative/search joins. |
| Seed/config/module/package lock/migration common inputs | Service+node/protocol+transfer critical core, existing migration/package checks, affected cheap API/metadata/browser full where input is global | Declared weekly all-backend/mock-browser residual. Core success means ordinary policy passed, not every historic combination verified at head. |
| Unknown runtime, unmatched moved/deleted path | Fail qualification with paths and required mapping/disposition; optional core diagnostics only | No silent all-suite fallback; no green core-only result disguised as qualifying unknown change. |

Test-only/private-helper qualification from [qualification-findings.md](qualification-findings.md)
remains part of the whole policy: exact changed scenario, actual helper consumers,
and mixed-rule union. It is not the whole overhaul.

## Complete source inventory

The following inventory is generated from the 123 declarations, grouped by source
family. Each listed non-WebUI path has one source script; the WebUI list expands
its 19 scripts. IDs are relative to `tests/suite/` and correspond to runner
path identities, not necessarily the display name. **W** means weekly/manual
full; **A** means promote/select when affected by the operation mapping above;
**K** identifies a proposed critical-core probe. Every backend item is W+A,
with K where shown. This is an accounting/classification, not a claim every
case must run for every change in its directory. Missing-ci items are marked
`assessment`; known pending items are marked `pending`.

### cluster (5 parents)

- `cluster/1-node` — W+A; all-tests:25.
- `cluster/2-node` — W+A; all-tests:26.
- `cluster/generate-migration-keys` — W+A; all-tests:27.
- `cluster/node-evacuate-basic` — W+A; all-tests:28.
- `cluster/node-evacuate-concurrency` — W+A; all-tests:29.

### admin (9 parents)

- `admin/environment-defaults-propagation` — W+A; all-tests:30.
- `admin/cluster-resource-package-assignment` — W+A; all-tests:31.
- `admin/dataset-plan-lifecycle` — W+A; all-tests:32.
- `admin/scheduler-socket-control` — W+A; all-tests:33.
- `admin/nodectl-read-and-queue-control` — W+A; all-tests:34.
- `admin/nodectl-refresh-and-runtime-state` — W+A; all-tests:35.
- `admin/nodectld-minimal-watchdog` — W+A; all-tests:36.
- `admin/remote-mount-state` — W+A; all-tests:37.
- `admin/location-network-primary-switch` — W+A; all-tests:38.

### alerts (4 parents)

- `alerts/incident-escalation` — W+A; all-tests:39.
- `alerts/incident-report-process` — W+A; all-tests:40.
- `alerts/oom-report-notify-and-prune` — W+A; all-tests:41.
- `alerts/lifetime-and-daily-report` — W+A; all-tests:42.

### tasks (4 parents)

- `tasks/auth-session-housekeeping` — W+A; all-tests:43.
- `tasks/dataset-expansion-enforce-and-resolve` — W+A; all-tests:44.
- `tasks/dns-reverse-record-check` — W+A; all-tests:45.
- `tasks/prometheus-export` — W+A; all-tests:46.

### supervisor (1 parent)

- `supervisor/runtime-ingestion` — W+A; all-tests:47.

### download-mounter (1 parent)

- `download-mounter` — W+A; all-tests:48.

### client (1 parent)

- `client/snapshot-download` — W+A; all-tests:49.

### node (1 parent)

- `node/register` — W+A; all-tests:50.

### pool (1 parent)

- `pool/create` — W+A; all-tests:51.

### storage (42 parents)

- `storage/backup-full-incremental` — W+A; all-tests:52.
- `storage/backup-full-incremental-remote` — W+A; all-tests:53.
- `storage/rollback-from-backup` — W+A; all-tests:54.
- `storage/rollback-from-remote-backup` — W+A; all-tests:55.
- `storage/restore-after-reinstall-remote` — W+A; all-tests:56.
- `storage/rollback-with-descendants` — W+A; all-tests:57.
- `storage/restore-after-reinstall-with-descendants-remote` — W+A; all-tests:58.
- `storage/backup-remote-interrupted-send` — W+A; all-tests:59.
- `storage/backup-remote-interrupted-recv` — W+A; all-tests:60.
- `storage/restore-remote-interrupted-recv` — W+A; all-tests:61.
- `storage/snapshot-download-full-archive` — W+A; all-tests:62.
- `storage/snapshot-download-full-stream` — W+A; all-tests:63.
- `storage/snapshot-download-incremental-stream` — W+A; all-tests:64.
- `storage/snapshot-download-incremental-transfer` — W+A; all-tests:65.
- `storage/snapshot-download-remove` — W+A; all-tests:66.
- `storage/dataset-migrate-remote` — W+A; all-tests:67.
- `storage/dataset-migrate-rsync-remote` — W+A; all-tests:68.
- `storage/dataset-migrate-same-node` — W+A; all-tests:69.
- `storage/dataset-migrate-same-node-with-exports` — W+A; all-tests:70.
- `storage/dataset-migrate-retain-source` — W+A; all-tests:71.
- `storage/dataset-migrate-with-exports` — W+A; assessment: no ci; all-tests:72.
- `storage/group-snapshot` — W+A; all-tests:73.
- `storage/topology-reconciliation` — W+A; all-tests:74.
- `storage/topology-fixture-roundtrip` — W+A; all-tests:75.
- `storage/topology-fixture-replay` — W+A; all-tests:76.
- `storage/history-divergence-new-tree` — W+A; all-tests:77.
- `storage/rollback-across-trees` — W+A; all-tests:78.
- `storage/rollback-dependent-branch-rotation` — W+A; all-tests:79.
- `storage/backup-multiple-destinations-remote` — W+A; all-tests:80.
- `storage/backup-multiple-destinations-diverged-remote` — W+A; all-tests:81.
- `storage/repeated-rollback-branching` — W+A; pending; all-tests:82.
- `storage/branching-rotation` — W+A; all-tests:83.
- `storage/branching-shared-snapshot-prune` — W+A; all-tests:84.
- `storage/source-rotation-after-backup-prune` — W+A; all-tests:85.
- `storage/branching-destroy` — W+A; all-tests:86.
- `storage/snapshot-download-incremental-branch-mismatch` — W+A; all-tests:87.
- `storage/dataset-destroy-after-rollback-history` — W+A; all-tests:88.
- `storage/dataset-destroy-complex-history` — W+A; all-tests:89.
- `storage/complex-destroy-order` — W+A; all-tests:90.
- `storage/complex-rotation-order-pending` — W+A; pending; all-tests:91.
- `storage/vps-hard-delete-after-complex-history` — W+A; all-tests:92.
- `storage/vps-hard-delete-complex-history-with-descendants` — W+A; all-tests:93.

### network (5 parents)

- `network/network-interface-lifecycle` — W+A; all-tests:94.
- `network/network-interface-routes-and-host-ips` — W+A; all-tests:95.
- `network/network-interface-shaper-and-rename` — W+A; all-tests:96.
- `network/export-lifecycle` — W+A; all-tests:97.
- `network/export-enable-disable-hosts` — W+A; all-tests:98.

### dns (3 parents)

- `dns/server-zone-lifecycle` — W+A; all-tests:99.
- `dns/secondary-transfer-errors` — W+A; all-tests:100.
- `dns/zone-transfer-config` — W+A; all-tests:101.

### user (5 parents)

- `user/create-with-initial-vps` — W+A; all-tests:102.
- `user/suspend-resume-cascade` — W+A; all-tests:103.
- `user/soft-delete-revive-auth` — W+A; all-tests:104.
- `user/hard-delete-cascade` — W+A; all-tests:105.
- `user/user-namespace-lifecycle` — W+A; all-tests:106.

### tx (6 parents)

- `tx/chain-lifecycle` — W+A; all-tests:107.
- `tx/invalid-signature` — W+A+K; all-tests:108.
- `tx/manual-confirmations` — W+A; all-tests:109.
- `tx/rollback-state-machine` — W+A; all-tests:110.
- `tx/keep-going-final-state` — W+A; all-tests:111.
- `tx/release-retry-resolve` — W+A; all-tests:112.

### vps (32 parents)

- `vps/create` — W+A; all-tests:113.
- `vps/deploy-public-key-and-user-data` — W+A; all-tests:114.
- `vps/passwd` — W+A; all-tests:115.
- `vps/hard-delete-basic` — W+A; all-tests:117.
- `vps/mount-lifecycle` — W+A; all-tests:118.
- `vps/expand-and-shrink-dataset` — W+A; all-tests:119.
- `vps/reinstall` — W+A; all-tests:120.
- `vps/reinstall-with-user-data-and-keys` — W+A; all-tests:121.
- `vps/start-stop-restart-boot` — W+A+K; all-tests:122.
- `vps/autostart-monitoring` — W+A; all-tests:123.
- `vps/update-resources-and-features` — W+A; all-tests:124.
- `vps/swap-across-locations` — W+A; all-tests:125.
- `vps/clone-same-node` — W+A; all-tests:126.
- `vps/clone-remote` — W+A; all-tests:127.
- `vps/clone-remote-consistent` — W+A; all-tests:128.
- `vps/clone-remote-consistent-keep-snapshots` — W+A; pending; all-tests:129.
- `vps/clone-different-owner` — W+A; all-tests:130.
- `vps/clone-with-descendants-and-mounts` — W+A; all-tests:131.
- `vps/migrate` — W+A; all-tests:132.
- `vps/migrate-with-open-maintenance-window` — W+A; all-tests:133.
- `vps/migrate-no-start` — W+A; all-tests:134.
- `vps/migrate-skip-start` — W+A; all-tests:135.
- `vps/migrate-with-data-check` — W+A+K; all-tests:136.
- `vps/migrate-with-subdataset-mounts` — W+A; all-tests:137.
- `vps/migrate-with-descendants` — W+A; assessment: no ci; all-tests:138.
- `vps/migrate-interrupted-rsync` — W+A; assessment: no ci; all-tests:139.
- `vps/replace-same-node` — W+A; all-tests:140.
- `vps/replace-remote` — W+A; all-tests:141.
- `vps/replace-no-start` — W+A; all-tests:142.
- `vps/replace-with-backups` — W+A; all-tests:143.
- `vps/replace-with-backups-remote` — W+A; all-tests:144.
- `vps/replace-with-descendants-and-mounts` — W+A; all-tests:145.

### console-router (1 parent)

- `console-router` — W+A; all-tests:116.

### services-up (1 parent)

- `services-up` — W+A+K; all-tests:146.

### webui (1 parent)

- `webui#incident-escalation` — transition affected; weekly until retirement gate; webui.nix:4960.
- `webui#auth` — transition affected; weekly until retirement gate; webui.nix:4970.
- `webui#userns` — transition affected; weekly until retirement gate; webui.nix:4983.
- `webui#vps-lifecycle` — transition affected; weekly until retirement gate; webui.nix:4996.
- `webui#vps-user-core` — transition affected; weekly until retirement gate; webui.nix:5009.
- `webui#vps-user-ops` — transition affected; weekly until retirement gate; webui.nix:5022.
- `webui#vps-admin-core` — transition affected; weekly until retirement gate; webui.nix:5039.
- `webui#vps-admin-ops` — transition affected; weekly until retirement gate; webui.nix:5052.
- `webui#users-self-service` — transition affected; weekly until retirement gate; webui.nix:5069.
- `webui#users-admin` — transition affected; weekly until retirement gate; webui.nix:5082.
- `webui#storage-backup-export` — transition affected; weekly until retirement gate; webui.nix:5095.
- `webui#networking-dns` — transition affected; weekly until retirement gate; webui.nix:5112.
- `webui#support-pages` — transition affected; weekly until retirement gate; webui.nix:5185.
- `webui#security-advisories` — transition affected; weekly until retirement gate; webui.nix:5198.
- `webui#misc-pages` — transition affected; weekly until retirement gate; webui.nix:5211.
- `webui#admin-cluster` — transition affected; weekly until retirement gate; webui.nix:5224.
- `webui#navigation-readonly` — transition affected; weekly until retirement gate; webui.nix:5237.
- `webui#jumpto` — transition affected; weekly until retirement gate; webui.nix:5250.
- `webui#transactions` — transition affected; weekly until retirement gate; webui.nix:5263.


## Browser/API/auth migration boundaries

All browser assertions move to mock-browser/actual rendered-template component
tests; no real API/browser lane is retained as the long-term design. Browser
routing alone cannot fake legacy PHP outbound HaveAPI, so the fixture must
cover both PHP's HTTP client and browser OAuth/API legs. Keep the real boundary
in **nonbrowser** metadata discovery/OAuth token exchange-refresh-revoke/context
contract checks plus existing Rack/API/database and physical backend operations.
Implementer2 owns the 20-file assertion/coverage matrix and gap tests.

Retirement gate: every old script/assertion has a target or a named addressed
gap, API role-negative and cross-tenant joins remain real tests, OAuth-rendered
template/JS assertions run actual components rather than fake copied HTML,
and backend physical effects remain in the operation inventory. Full mock-browser
must run weekly; affected mocks ordinarily. Existing Ruby/API specifications
remain outside this Nix parent count. API exact-once topic coverage must also
include newly added tests explicitly; file existence alone is insufficient.

## Cumulative baseline and cancellation

Use the newest successful **qualifying ordinary-policy** ancestor for the
branch, not merely `event.before`. Scoped known-shared core success qualifies
under the new declared policy; failed/cancelled/partial/unknown-path runs do not.
Persist the small source/base/policy/selection artifact already produced by CI;
query existing GitHub run/check evidence rather than create a coordinator DB.

Diff base..head cumulatively with deletion/rename awareness. A simple
`git diff --no-renames --name-only -z` exposes both names of a rename as
delete+add; rule lookup must account for old and new paths and any explicitly
retired/replaced tests. Deletion cannot silently remove a required case from
the final manifest; its replacement/disposition is reviewable.

For first branch run, use a known qualifying default ancestor/fork base when
available. For force-push/nonancestor/missing history or expired evidence, use a
documented qualifying default ancestor; if none is available, fail selection
with an actionable baseline requirement and permit diagnostics. Do not guess
`base=HEAD` and skip. A scheduled full success can seed a baseline only when
its source and policy identity support the intended ordinary check.

Only after cumulative-baseline logic and tests work may superseded push runs
be cancelled. Example: A changes X, B changes Y, A cancelled => B must select
X+Y from the last qualifying head. Weekly/manual runs have separate concurrency
identity and are not casually cancelled by feature pushes. Policy-version
changes invalidate or explicitly migrate old baseline evidence.

## Fast faithful verification and honest outcomes

Minimize irrelevant checks and repeated runner work while completing the
faithful affected inventory. Do not stop or fail otherwise passing tests for
exceeding an earlier duration estimate, impose a minimum runtime, or require
manual escalation solely because a run takes longer. A complete passing
required inventory remains green regardless of duration.

Required affected recovery/physical cases remain required. Actual unexpected
failures and missing required-case results prevent successful qualification,
with normal expected-failure/pending accounting. Do not omit cases based on
elapsed time, pass a completed prefix, or hide required failures behind weekly.
Risk or coverage needs may justify an explicit extended/manual run; duration
alone does not.

Keep generous, evidence-based hang/runaway timeouts separate from the
performance goal; this plan chooses no new numeric timeout. On genuine hangs,
timeouts or cancellation, preserve completed per-case results, source/input
receipts, logs and artifacts. Reuse valid unchanged evidence within its proven
scope and required receipt contracts, and run only the remaining or invalidated
checks. Elapsed time alone does not discard results or justify rerunning passes.

Known shared-input ordinary success explicitly lists weekly residual; it
does not falsely claim full-suite proof. Weekly failures need triage, ownership
and qualification-rule/test correction, without rerunning full unchanged
history for every parallel feature. Waiting for a runner and assigned execution
remain separately reported.

## Planned checks and acceptance

1. **Inventory equality:** unique declared parent/script IDs exactly equal
   backend+browser/deferred disposition manifests. Missing, extra, duplicate,
   unclassified and stale IDs fail. Verify the three nonci dispositions and
   pending contracts; post-browser retirement backend expected set is 122
   source-predicted singles at this head, subject to deliberate source changes.
2. **Selection cases:** representative leaf/shared/test-only/private-helper,
   mixed domains, known shared core+residual, unknown fail-fast, rename/delete,
   no-change and all schedule/manual modes. Rules must select strong directly
   affected error/recovery cases and must not reintroduce the blanket 42-storage
   group for every storage path.
3. **Baseline cases:** cancelled A followed by B includes A+B; force-push/
   missing/nonancestor/evidence expiry and policy changes are explicit;
   failed/incomplete/unknown checks never advance qualifying baseline. Elapsed
   duration alone does not invalidate completed passing evidence.
4. **Result accounting:** selected inventory equals complete unique results;
   intentional weekly residual is distinct from unexecuted required cases.
   Preserve and reuse valid completed results after interruption rather than
   rerun them because of elapsed time. Zero-match selection is a qualification
   error, not automatic full fallback.
5. **Existing cheap checks:** extend existing selector tests, metadata/list
   checks and workflow/shell lint; do not add a separate selection framework.
   Event path trigger list includes runtime entrypoints (download_mounter,
   wrapper/version) and changed rule files.
6. **Coverage gates:** operation owners review explicit mappings; API owners
   reconcile topic patterns including new auth/CRUD/role/search gaps; browser
   owners prove the assertion migration before removing real-cluster browser.
7. **Runtime qualification later:** exact new head, selected inventories,
   ordinary duration/runner occupancy and full weekly outcome are measured in
   the implementation verification package. Present source arithmetic and old
   timings do not establish runtime savings; performance observations do not
   turn into a hard duration gate.

Evidence-only package accepted by lead. Architecture/implementation
contracts belong to architect0; storage, nonstorage operation and browser/API
coverage assessments remain with their assigned owners. No implementation is
performed here.

