# Storage coverage for affected integration and mock-only WebUI

Owner: implementer0. GitHub `commits/master` refreshed read-only in this package:
**`8df386afd5c32d8c03589fa4bd60f77509780a90`**. All source references below use
that exact head. No application changes, builds, test execution, new CI samples,
services or commits. This is coverage-source evidence, **not a fresh passing run**.
Retained run/artifact provenance remains in [run-findings.md](run-findings.md).

**Conclusion: substantial backend coverage exists, but blanket underlying-storage
coverage is partial.** The storage browser can move entirely to mocks once its UI
assertions are preserved and the named backend gaps below are closed or existing
equivalent assertions are located. Real node tests remain in affected integration
and weekly extended lanes; retiring cluster browsers does not retire those tests.

## Complete accounting and evidence scope

[tests/all-tests.nix](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/all-tests.nix)
declares **42 `storage/` parents, one script each; 41 have `ci`**.
`storage/dataset-migrate-with-exports` is declared but lacks `ci`; current
`tag=ci` therefore does not cover it. This is an execution-selection gap, not an
observed failing or passing result. Two history examples explicitly use `pending`:
complex rotation unconditionally, repeated rollback conditionally on deletion
failure. They remain known contracts, not evidence of successful safe ordering.

Complete family counts: backup/preservation **6**, rollback/restore **6**,
download **6**, dataset migration **6**, group snapshot **1**, topology **3**,
advanced history/retention **9**, destruction **5** = **42**. The index below
accounts for each parent once, with concrete assertion references. Additional
storage consumers outside this prefix include `client/snapshot-download`,
`download-mounter`, network export parents, VPS mounts/migrate/clone/replace/
reinstall and user lifetime parents; those remain in the whole-suite crosswalk.
Implementer3 supplied the physical export/mount limits cited here.

## Browser action → underlying guarantee crosswalk

Browser source:
[storage-backup-export.spec.cjs](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/playwright/webui/specs/storage-backup-export.spec.cjs#L242).
Its three tests cover backup/download screens and mutations; mounts/exports;
and localized administrator cleanup confirmation. Waiting for a sidebar task is
not a payload-integrity assertion. API specs below run real request/DB logic but
do not execute node commands unless a separate real integration parent says so.

| Browser action/assertions | Backend evidence present | Status / boundary to preserve |
| --- | --- | --- |
| VPS/NAS backup lists, snapshot labels, download list/link (249–269) | `dataset_read_spec.rb:90–281`, `dataset_snapshot_spec.rb:88–158`, `snapshot_download_spec.rb:168–290`: user-filtered reads, other-owner rejection, pagination/filters, admin views. Download URL metadata tested. | Backend read isolation covered. Mock rows, labels, link destination and empty/error states; link visibility alone never proves downloadable bytes. |
| Create snapshot (271–280), delete snapshot (helper116–123) | `dataset_snapshot_spec.rb:159–267`: request acceptance/receipt, snapshot limit, in-use/backed-up rejection. Real `group-snapshot` proves physical snapshots; backups exercise creation and bytes. | Positive/planning and physical coverage present; explicit cross-tenant mutation matrix G1 needed. Preserve label/payload, confirm and notification under mocks. |
| Restore selected dataset snapshot (helper80–91) | API rollback receipts/confirmation metadata and in-use failure (`dataset_snapshot_spec.rb:270–319`); local/remote rollback, reinstall restore, descendant payload and interrupted-receive retry parents below. | Real restore behavior covered by variants; base post-reinstall payload strengthening G4. Mock selected dataset/snapshot, confirmation, return URL and accepted/failed task presentation. |
| Archive download create/delete (helper93–113,286–289) | API `snapshot_download_spec.rb:300–618,621–680`: own success, another owner denial, invalid format/history/base, no source409, pending destruction423. Real archive/file removal; full/incremental stream receive; client resume/hash; HTTP mounter. | Strong negative/API coverage; archive byte extraction and transferred-incremental readback G3. Mock exact format/defaults/receipt/link handling. |
| Dataset editor property/inheritance controls and plan/help text (299–312) | `dataset_write_spec.rb:125–377`: create/property validation, editable/override/inherit rules and queued receipt; plan owner/environment gates in `dataset_plan_actions_spec.rb:103–338`; property-chain unit specs. | UI test mainly checks controls, not physical property change. Preserve controls/defaults and mapping under mocks. Explicit other-owner update/inherit/delete cases G1. Do not infer ZFS property confirmation from a queued receipt. |
| VPS mount create/edit/toggle/remove (314–317) | `vps/mount-lifecycle.nix:81–217` physically writes through guest mount and reads host child payload; disable hides, reenable restores, destroy removes DB row/guest path. | Physical lifecycle covered. `on_start_fail` is a DB-field assertion, not injected startup failure. Role/request matrix belongs implementer3/API crosswalk; mock all form options and correct VPS/dataset IDs. |
| Current/snapshot NFS export create, rw/root_squash, enabled/disabled, destroy, host CRUD (319–366) | `export_spec.rb:495–778,781–1235` covers owned dataset/snapshot selection, transfer-before-clone/create chain ordering, tenant denial, permitted host IPs and admin exceptions. Network parents prove server running/absent, DB cleanup and host-list updates. | **Partial physical coverage: G2.** Existing network helper checks serverID/state, not actual client bytes or NFS rw/root_squash enforcement. Mock controls/requests, not substitute fake node proof. |
| Administrator cleanup capability/member exclusion, scoped POST/CSRF, recursive/backup-first/confirm defaults, EN/CS copy (371–418) | API `dataset_disable_backups_spec.rb:24–68` explicitly rejects unauthenticated/user/support, proves ordinary receipt/default backup-first/opt-out. Operations spec covers recursive all-or-nothing/lock/ordering/construction rollback. Real interrupted-send and multitarget parents prove preserved data, failure/retry, irreversible suffix and reenabling. | Backend preservation has strong real coverage. Browser deliberately **does not submit cleanup**, leaving fixtures intact (413–414). Preserve real-client PHP regressions and move all browser rendering assertions to mocks. |

Important existing PHP regression:
[DatasetDisableBackupsTest.php](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/webui/tests/Regression/DatasetDisableBackupsTest.php#L25)
tests capability/admin gates, POST+scoped CSRF, unchecked confirmation/recursion,
backup-first default, one ordinary call, error/transport/response paths, duplicate
submission and no automatic replay. Keep it; replacing real backend operation
with a mock does not establish the PHP action's client-call contract.

## Smallest named gap closures before declaring backend parity

These are source-backed gaps in the examined assertions, not claims that removing
the old browser loses an assertion it already had. No added tests were run here.

- **G1 — request-boundary ownership:** extend existing API specs with another
  user's dataset/snapshot for snapshot create/delete/rollback, dataset update/
  inherit/delete, and snapshot-export create. Assert refusal plus no new chain,
  no row mutation/reference-count change. Existing suites explicitly cover read
  isolation and many successful/unauthenticated paths, but these exact mutation
  cases were not found. Download owner/base rejection already exists; avoid
  duplicating it. API/mount role parity remains coordinated with implementer2/3.
- **G2 — real NFS content/options:** extend one existing export backend parent
  with a real authorized client. Write distinct live/snapshot sentinel versions;
  mount each export and assert correct bytes; verify read-only rejects writes,
  `root_squash` mapping/denial and host removal prevents fresh access. Network
  helper `common.nix:409–420` ignores its `expected_path` argument and only
  checks server ID/state. A small actual-client probe closes that hole without
  a browser. Include failure/disabled behavior relevant to export controls.
- **G3 — download readback:** archive test writes random payload but only checks
  tar member names/hash shape (`snapshot-download-full-archive:91–116`). Extract
  it and compare sentinel and payload checksum. The transferred-incremental case
  checks from/to GUIDs and file existence (`…incremental-transfer:116–133`),
  whereas local full/incremental cases actually receive streams and compare
  bytes (`…full-stream:100–108`, `…incremental-stream:124–143`). Reuse that
  receive/readback pattern for the transfer case. Client HTTP resume already
  verifies completed-file SHA256 (`client/snapshot-download:256–354`).
- **G4 — variants without explicit payload:** base restore after reinstall
  checks transactions/history/snapshot names, not restored bytes; add a before/
  after payload comparison there. Cross-node `dataset-migrate-with-exports`
  checks export destination/state/path but no dataset contents; add payload
  checksum and reuse G2 client read after migration. Explicitly execute this
  currently non-`ci` parent under affected and extended selection. Other migrate
  and descendant restore cases already assert content/checksums; preserve them.
- **G5 — UI migration equivalence:** all current list/form/confirmation/locale/
  capability/notification/redirect assertions must exist in mock-backed tests,
  including malformed/backend rejection and no mutation for forbidden/invalid
  form submissions. This is implementer2's parity acceptance, not permission to
  delete tests because backend cases have similar names.

Pending history behavior is separate known product debt. Preserve expected-result
semantics, failure diagnostics and relevant affected selection; do not claim G1–G5
makes aggressive complex rotation a passing guarantee.

## Affected core and weekly extended policy

These are proposed qualification sets for architect0/implementer1, not implemented
selection rules or numerical timing promises. Each ordinary push should run cheap
exact affected API/operation/chain tests and mock UI tests. A UI-only form/render
change does not require rebuilding storage history. When execution changes,
select the relevant real family and its edge contracts immediately; “weekly”
never means suppress an affected regression until the weekend.

- Snapshot/backup transfer core: `backup-full-incremental-remote` for remote
  send/recv+bytes; `backup-full-incremental` specifically for LocalSend. Changes
  to preserve/disable/check/failure handling promote interrupted-send/recv and
  multitarget/divergence parents. Scheduler/group changes promote `group-snapshot`
  and plan/task/membership tests, not just a generic backup smoke.
- Rollback/restore core: `rollback-from-remote-backup`; local path changes also
  select `rollback-from-backup`. Descendant, reinstall, receive cleanup, branch/
  tree selection changes immediately promote the corresponding variants.
- Downloads: choose the affected archive/full/incremental format parent plus
  `snapshot-download-remove` for cleanup changes. Source transfer changes promote
  incremental-transfer and branch-mismatch; serving/mounter/client changes select
  `download-mounter`/`client/snapshot-download` outside this 42-parent set.
- Dataset migration: `dataset-migrate-remote` for transfer core; rsync, same-node,
  retain-source and export changes select their exact variants. Never cover
  `dataset-migrate-with-exports` only through the 41 `ci` parents.
- Pure normalization/delete-order diagnostics: prefer `topology-fixture-replay`
  (zero VMs) and unit tests. Capture or real DB/ZFS relationship changes require
  live roundtrip/reconciliation; actual deletion/rotation requires the applicable
  history/destruction family, not just fixture equality.
- The weekly extended backend lane explicitly enumerates **all 42 storage parents**,
  including non-`ci` and pending contracts, plus related cross-prefix parents in
  the whole-suite inventory. Unknown/shared low-level inputs use a conservative
  expanded selection rather than a narrow default smoke with unsupported parity.

Shared implementation fanout matters: dataset snapshot/send/recv/transfer/check,
rollback/tree/branch/source selection, clone/reference-count and destruction logic
is consumed by backup, restore, snapshot exports, downloads and VPS operations.
`remote-common.nix` changes affect its consuming scenarios; production chain/
node-command changes need their actual consumers. vpsAdminOS/osctl stream behavior
also reaches VPS migration/clone/replace separately from nodectld stream settings.
Changing a shared seed/dependency/framework cannot silently become only one
storage core test. Implementer1 owns explicit dependency mapping and conservative
fallback; no parent is declared redundant here.

## Source index: every storage parent

All entries are source assertions, not a newly verified pass. Links go to the
relevant example/operation in the exact refreshed head. `A` means proposed
immediate affected-family selection; all entries also remain in weekly extended.

### Backup/preservation (6)

| Parent suffix (`storage/`) | Source-established contract / limits |
| --- | --- |
| [backup-full-incremental](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/backup-full-incremental.nix#L263) | Local full/incremental snapshot bytes, same branch, source rotation |
| [backup-full-incremental-remote](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/backup-full-incremental-remote.nix#L57) | Remote send/recv/check, port release, three versions of snapshot contents |
| [backup-remote-interrupted-send](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/backup-remote-interrupted-send.nix#L92) | Preservation fails; source/plans/payload retained; deliberate retry copies bytes |
| [backup-remote-interrupted-recv](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/backup-remote-interrupted-recv.nix#L86) | Interrupted receive/check fails; later retry succeeds and payload checksum matches |
| [backup-multiple-destinations-remote](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/backup-multiple-destinations-remote.nix#L176) | Lagging target, irreversible partial cleanup/hold, retry, retained bytes, full+incremental reenable |
| [backup-multiple-destinations-diverged-remote](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/backup-multiple-destinations-diverged-remote.nix#L51) | Different remote histories/targets retain correct per-target branches |

### Rollback/restore (6)

| Parent suffix (`storage/`) | Source-established contract / limits |
| --- | --- |
| [rollback-from-backup](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/rollback-from-backup.nix#L270) | Local rollback, new head/restore metadata, continued incremental history |
| [rollback-from-remote-backup](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/rollback-from-remote-backup.nix#L50) | Remote rollback bytes/history; later incremental contents |
| [restore-after-reinstall-remote](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/restore-after-reinstall-remote.nix#L84) | Backup-only restore after history change; continued incremental chain; payload gap G4 |
| [rollback-with-descendants](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/rollback-with-descendants.nix#L34) | Root version changes; current child/grandchild bytes/checksum and mounts preserved |
| [restore-after-reinstall-with-descendants-remote](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/restore-after-reinstall-with-descendants-remote.nix#L33) | Backup restore root bytes while preserving present descendants/checksum/mounts |
| [restore-remote-interrupted-recv](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/restore-remote-interrupted-recv.nix#L33) | Interrupted rollback receive cleans temporary state; retry succeeds with expected contents |

### Downloads (6)

| Parent suffix (`storage/`) | Source-established contract / limits |
| --- | --- |
| [snapshot-download-full-archive](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/snapshot-download-full-archive.nix#L43) | Ready archive metadata/file/listing; extraction-byte gap G3 |
| [snapshot-download-full-stream](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/snapshot-download-full-stream.nix#L100) | Receive full gzip ZFS stream; live and snapshot sentinel equality |
| [snapshot-download-incremental-stream](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/snapshot-download-incremental-stream.nix#L124) | Receive base+incremental; changed live and both snapshot contents |
| [snapshot-download-incremental-transfer](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/snapshot-download-incremental-transfer.nix#L116) | Missing target transferred; send/recv/check handles, GUIDs/file; readback gap G3 |
| [snapshot-download-remove](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/snapshot-download-remove.nix#L93) | DB download/reference and physical file/secret directory removed |
| [snapshot-download-incremental-branch-mismatch](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/snapshot-download-incremental-branch-mismatch.nix#L127) | Planning fails with no_common_source rather than sending wrong branch |

### Dataset migration (6)

| Parent suffix (`storage/`) | Source-established contract / limits |
| --- | --- |
| [dataset-migrate-remote](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/dataset-migrate-remote.nix#L86) | Cross-node destination sentinel/checksum retained |
| [dataset-migrate-rsync-remote](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/dataset-migrate-rsync-remote.nix#L91) | Rsync transaction choice and destination sentinel/checksum |
| [dataset-migrate-same-node](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/dataset-migrate-same-node.nix#L106) | Destination bytes/checksum and source dataset absence |
| [dataset-migrate-same-node-with-exports](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/dataset-migrate-same-node-with-exports.nix#L144) | Export stop/destroy/recreate plus destination bytes/checksum |
| [dataset-migrate-retain-source](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/dataset-migrate-retain-source.nix#L88) | cleanup_data=false preserves source and destination contents/checksums |
| [dataset-migrate-with-exports](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/dataset-migrate-with-exports.nix#L100) | Cross-node export attachment/node/state/path; NON-CI, payload/client gap G4 |

### Group snapshots (1)

| Parent suffix (`storage/`) | Source-established contract / limits |
| --- | --- |
| [group-snapshot](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/group-snapshot.nix#L84) | One grouped transaction, identical names, physical snapshots on both datasets |

### Topology (3)

| Parent suffix (`storage/`) | Source-established contract / limits |
| --- | --- |
| [topology-reconciliation](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/topology-reconciliation.nix#L94) | DB reference/dependency metadata compared with actual ZFS origin/clones |
| [topology-fixture-roundtrip](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/topology-fixture-roundtrip.nix#L48) | Live complex topology capture normalized/replayed, equivalent diagnostic contract |
| [topology-fixture-replay](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/topology-fixture-replay.nix#L27) | ZERO VMs; committed fixture normalization/delete-order diagnostics |

### Advanced history/retention (9)

| Parent suffix (`storage/`) | Source-established contract / limits |
| --- | --- |
| [history-divergence-new-tree](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/history-divergence-new-tree.nix#L48) | Reinstall divergence creates new tree/branch rather than silent no-op |
| [rollback-across-trees](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/rollback-across-trees.nix#L48) | Switch backup head tree; future backup remains incremental |
| [rollback-dependent-branch-rotation](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/rollback-dependent-branch-rotation.nix#L243) | Dependent clone-origin ordering, correct restored contents, later safe rotation |
| [repeated-rollback-branching](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/repeated-rollback-branching.nix#L189) | CONDITIONAL PENDING if real deletion fails; dependency metadata/ZFS alignment contract |
| [branching-rotation](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/branching-rotation.nix#L66) | Unreferenced branch snapshots pruned without deleting live parents |
| [branching-shared-snapshot-prune](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/branching-shared-snapshot-prune.nix#L33) | Shared SnapshotInPool remains and future transfer stays incremental |
| [source-rotation-after-backup-prune](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/source-rotation-after-backup-prune.nix#L48) | Source prune only with appropriate newer live-head backup coverage |
| [branching-destroy](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/branching-destroy.nix#L48) | Dependency-safe branched snapshot removal, dataset/DB gone |
| [complex-rotation-order-pending](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/complex-rotation-order-pending.nix#L205) | UNCONDITIONAL PENDING complex tree-switch rotation safety contract |

### Destruction (5)

| Parent suffix (`storage/`) | Source-established contract / limits |
| --- | --- |
| [dataset-destroy-after-rollback-history](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/dataset-destroy-after-rollback-history.nix#L48) | Repeated history deletion removes primary+backup and dataset records |
| [dataset-destroy-complex-history](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/dataset-destroy-complex-history.nix#L47) | Cross-tree dependency-safe removal of both copies/metadata |
| [complex-destroy-order](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/complex-destroy-order.nix#L129) | Backup multi-tree removal completes without dependency errors; metadata all gone |
| [vps-hard-delete-after-complex-history](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/vps-hard-delete-after-complex-history.nix#L77) | Primary absent, detached backup retained; later deletion clears all records |
| [vps-hard-delete-complex-history-with-descendants](https://github.com/vpsfreecz/vpsadmin/blob/8df386afd5c32d8c03589fa4bd60f77509780a90/tests/suite/storage/vps-hard-delete-complex-history-with-descendants.nix#L116) | Primary subtree absent, backup preserved then destroyed; dataset subtree records cleared |

## Method and limits

Read current repository AGENTS, testing/development/API assessment and relevant
storage/download/cleanup documentation; reused unchanged workspace procedures and
documentation skill. Inventory uses literal declarations in all-tests.nix,
per-parent example/assertion source, resource API specs and three browser tests.
Validated that the above static index has 42 unique names and exactly matches all
42 declared storage parents; this is an accounting assertion, not a test run.
Source reads use `git --git-dir=repos/vpsadmin.git show HEAD:path` with HEAD
replaced by the exact recorded SHA. GitHub read was only the requested current
master SHA refresh. No new raw data was downloaded; prior artifact is reference
only. Implementation/render parity, fresh pass evidence, API/node gap-closure
results and whole-suite selection semantics are still acceptance work for the
implementation plan. No API declarations changed, so no schema/client work.
