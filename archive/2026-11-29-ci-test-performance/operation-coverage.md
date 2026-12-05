# Non-storage operation coverage and browser retirement

The underlying operation families largely have dedicated non-browser coverage,
including real VPS data preservation and source cleanup. Removing the browser
cluster does not require replacing those operations with mocks. It does require
preserving the PHP/browser-to-real-API contract that the browser currently joins
to them. Matching test names alone do not establish parity.

This is source evidence, not a new execution result or exhaustive behavioral audit.
The bounded inspection inventories every family, then reads concrete assertions
most relevant to browser overlap. Existing weaknesses below are distinguished
from guarantees actually lost by retiring the real browser cluster.

## Source and accounting

- Remote default freshly identified with
  `git ls-remote --symref git@github.com:vpsfreecz/vpsadmin.git HEAD`:
  `refs/heads/master`, **`8df386afd5c32d8c03589fa4bd60f77509780a90`**.
  All repository paths and line references below refer to that exact commit,
  read with `git show <SHA>:<path>`, never implicit checkout HEAD.
- Its `flake.lock` pins vpsAdminOS/test framework to
  `e9d55bada43c888ae91139d549d156a0831817de`. No independent claim about the
  current vpsAdminOS default is needed for this vpsAdmin suite audit.
- `tests/all-tests.nix` declares 123 parents. This report accounts for **77**:
  VPS 32, cluster 5, admin 9, alerts 4, tasks 4, supervisor 1, node 1,
  network 5, DNS 3, user 5, transactions 6, console 1, services 1.
  The 42 `storage/*` parents plus `pool/create`, `download-mounter` and
  `client/snapshot-download` are implementer0's storage package; `webui` is
  implementer2's browser package. Thus 77 + 42 + 3 + 1 = 123; none is omitted
  from family ownership. This is declared-source accounting, not Nix evaluation.
- Implementer1 owns the definitive complete parent/script and CI eligibility
  inventory in [selection-plan-evidence.md](selection-plan-evidence.md).
  Implementer2 owns the complete browser/API/permission crosswalk in
  [webui-coverage.md](webui-coverage.md). Storage evidence belongs in
  [storage-coverage.md](storage-coverage.md); its final filename is owner/lead
  controlled.
- No source edits, builds, tests, CI collection/reruns, services, commits,
  deployments or lifecycle actions were performed for this package. No API
  declaration changes or client generation are involved.

## What the assertions prove

The common helper named `wait_for_vps_on_node` only polls `vps show` for node ID
and `is_running` (`tests/suite/storage/remote-common.nix:3285–3304`). Treat that
as API-observed runtime status. Guest execution, osctl listings, ZFS reads and
payload checks below are the stronger physical assertions. Numerous helpers set
`User.current` and create a basic session, then call operations/chains inside the
services VM (`remote-common.nix:80–90`); those calls do not prove endpoint
authorization, PHP serialization or OAuth behavior.

### VPS families: all 32 parents

All names in this table are under `tests/suite/vps/` with suffix `.nix`.

| Family / complete parent membership | Inspected evidence and its boundary |
| --- | --- |
| Create/power/autostart (3): `create`, `start-stop-restart-boot`, `autostart-monitoring` | `create:78–105` creates through CLI/API and waits for reported running state. `start-stop-restart-boot:90–144` verifies action chain handles and reported states, then executes inside the rescue guest and checks MOTD plus `/mnt/rootfs`. `autostart-monitoring:115–187` installs a failing pre-start hook, physically reboots the node, waits for healthy osctl container, checks unsatisfied metrics for the blocked VPS only, removes the hook and checks recovery. The ordinary power parent does not exercise force flags. |
| Credentials/user data (2): `passwd`, `deploy-public-key-and-user-data` | `passwd:106–108` checks changed guest root-password hash and removal of plaintext from saved transaction input. Deployment checks one authorized-key occurrence and installed script/wrapper contents (`deploy-public-key-and-user-data:91–138`); installed script content alone does not prove script execution. The reinstall variant below does check execution. |
| Resources/features (1): `update-resources-and-features` | `:111–172` verifies resource/feature handles, DB CPU/memory/swap/feature fields, real `osctl ct show` memory/swap/CPU limits, and reported running state. Feature rows are not a physical probe of every feature. |
| Reinstall (2): `reinstall`, `reinstall-with-user-data-and-keys` | `reinstall:91–148` writes two old-root sentinels, creates snapshots, reinstalls through CLI/API, checks chain handles, empty snapshots/new history, and absence of both old files inside the guest. Root replacement is intentional destruction, not preservation. `reinstall-with-user-data-and-keys:105–148` checks reinstall/key/user-data/start handles, start reversibility, actual authorized keys and script-produced guest file. Storage owner covers recovery from old backups/descendants. |
| Hard delete (1): `hard-delete-basic` | `:111–119` verifies root/child ZFS absence, empty mounts/netifs, hard-delete state and cleared dataset/namespace references, zero VPS locks and no reserved chain ports. |
| Mount (1): `mount-lifecycle` | `:81–217` creates a child mount, writes in the guest and reads the same payload on the host child dataset; disable hides the file; enable restores it; destroy removes guest visibility and DB row. `on_start_fail=fail_start` is persisted, without injecting a start failure. This is an internal admin-chain test, not a role-scoped request test. |
| Expansion (1): `expand-and-shrink-dataset` | `:118–207` checks first/repeated expansion and shrink against DB refquota, physical ZFS refquota, expansion/history rows and resolved state. Storage-adjacent, retained here for complete VPS accounting. |
| Swap (1): `swap-across-locations` | `:175–236` checks chain send/stop handles, opposite destination nodes, opposite IP assignments, destination pool placement, and both VPSes' original guest payloads on opposite nodes. It uses `resources: false`, `hostname: false`, `expirations: false`; do not extrapolate those options. |
| Clone (6): `clone-same-node`, `clone-remote`, `clone-remote-consistent`, `clone-remote-consistent-keep-snapshots`, `clone-different-owner`, `clone-with-descendants-and-mounts` | Same-node/remote variants verify sentinel plus payload checksum, target placement and expected local/remote handles (`clone-same-node:117–161`, `clone-remote:108–149`). Consistent clone verifies source restarted and source snapshot set restored (`clone-remote-consistent:109–152`). Different-owner checks destination user/map and payload (`:170–203`), not host file ownership bits. Descendants variant checks child data and mount remapping (`:155–168`). **Keep-snapshots is explicitly pending** after successful clone/data assertions: expected omitted send-cleanup and preserved transfer snapshots are known unmet contract (`clone-remote-consistent-keep-snapshots:125–138`). A green suite is not proof of this pending behavior. |
| Migrate (8): `migrate`, `migrate-with-open-maintenance-window`, `migrate-no-start`, `migrate-skip-start`, `migrate-with-data-check`, `migrate-with-subdataset-mounts`, `migrate-with-descendants`, `migrate-interrupted-rsync` | `migrate:139–165` writes/reads a guest proof and checks source container absent with osctl. `migrate-with-data-check:118–149` checks chain handles, destination sentinel/checksum, retained IP IDs/disabled state and source ZFS removal. `no-start` checks absent start handle/stopped report plus data/checksum/source removal. `skip-start` injects invalid start input, requires overall done with failed start detail/stopped destination, retained data/checksum and source removal. Maintenance-window variant checks window handles and destination sentinel. Subdataset/descendant variants check root guest proof, child data and mount mapping. Interrupted-rsync requires failure detail, released ports, original payload/checksum, successful retry, destination payload and source removal. Last two parents are declared but lack `ci`; explicit eligibility/disposition is needed, not assumed weekly execution. |
| Replace (6): `replace-same-node`, `replace-remote`, `replace-no-start`, `replace-with-backups`, `replace-with-backups-remote`, `replace-with-descendants-and-mounts` | Same/remote replace check old VPS soft deletion/autostart off, new netif/IP association and sentinel/checksum (`replace-same-node:177–199`, `replace-remote:180–202`). No-start checks missing start handle, old soft-delete and destination data/checksum. Backup variants inspect snapshot/history continuity and a later incremental backup; descendant variant checks copied child payload, remapped child mount and omitted external mount (`:243–266`). Coordinate these with storage tests when common transfer/history code changes. |

The reusable guest migration proof executes `cat` inside the destination guest
and compares exact contents (`remote-common.nix:532–564`); source absence executes
`osctl ct show` and requires failure (`:579–582`). This is why migration and
evacuation coverage is more than a success-state check.

### Other non-storage families: all 45 parents

Names below are under `tests/suite/` with suffix `.nix`. Assertions for the
browser-overlap families were read in depth; remaining control/task families
are classified from their concrete assertion blocks without claiming exhaustive
behavioral proof.

| Family / complete parent membership | Concrete evidence and limit |
| --- | --- |
| Cluster (5): `cluster/1-node`, `cluster/2-node`, `cluster/generate-migration-keys`, `cluster/node-evacuate-basic`, `cluster/node-evacuate-concurrency` | Common cluster smoke checks API/nodectld. Key generation compares persisted public key with actual eligible-pool node key. Basic evacuation (`:99–156`) starts 2 real VPSes, writes guest proofs/sentinels, runs the migration task, requires plan/rows done, zero plan locks, destination guest data and source-container absence. Concurrency (`:63–129`) uses 3 VPSes and paused send queues to prove ordered `running/queued` transitions at concurrency 1, task advancement, locks released, guest data and source absence. No browser replacement may drop these scheduler/node guarantees. |
| Node (1): `node/register` | `:219–254` registers through CLI/API, restarts supervisor/nodectld, waits for completed registration, checks live daemon state, DB identity/role/hypervisor fields, exactly 10,000 reservations and zero chain locks. Includes a fixed 120-second wait; no new timing claim. |
| Networking (3): `network/network-interface-lifecycle`, `network/network-interface-routes-and-host-ips`, `network/network-interface-shaper-and-rename` | Lifecycle checks DB/handles and real interface appearance/deletion; enable toggles have DB/handle assertions. Routes/host IPs (`:91–217`) check real osctl route/host-IP presence/absence, assignment/order/accounting, existing access after network disabled, rejected new allocation with no assignment, and restored allocation after enable. Rename checks real old/new interface listing; shaper values are DB fields plus chain handle, not measured bandwidth. No packet-connectivity assertion was established here. |
| Export runtime (2): `network/export-lifecycle`, `network/export-enable-disable-hosts` | Lifecycle checks create/enable/destroy handles, server running/absent, runtime row/netif cleanup and detached IP. Host test checks enabled state/handles, host DB rows, host address in export listing after add and absent after re-enable. **`network/common.nix:409–420` ignores `expected_path`; presence means server ID/state only.** No NFS client data, access mode or root-squash proof. This is a pre-existing limit, not a guarantee currently proved by the inspected browser forms. |
| DNS (3): `dns/server-zone-lifecycle`, `dns/secondary-transfer-errors`, `dns/zone-transfer-config` | Server/zone lifecycle checks generated config/zone state, record update/delete, all supported primary record types through real action execution and actual BIND answers; invalid content returns failure/no chain and BIND remains healthy (`:240–365`). Transfer config checks peer add/remove in named config, not actual AXFR. Transfer-errors injects named log events and checks normalized failure/recovery DB state and pruning; it is not a failed remote DNS transfer. |
| User lifecycle (5): `user/create-with-initial-vps`, `user/suspend-resume-cascade`, `user/soft-delete-revive-auth`, `user/hard-delete-cascade`, `user/user-namespace-lifecycle` | Create checks active/suspended user with reported running/stopped initial VPS and default resource/package rows. Suspend/resume checks VPS status and restored original DNS-enabled DB state. Soft-delete/revive checks closed sessions/token removal, password-auth rejection and restored VPS/export state. Hard-delete checks credentials/identity, DNS/session/namespace cleanup and zero artifact counts. Namespace lifecycle (`:44–81`) checks VPS map, actual `osctl user show` creation/disuse, then DB map/block release; it does not compare complete uid/gid map contents or guest isolation. Helpers often invoke internal user chains/auth operations, so this does not replace endpoint role tests. |
| Admin configuration (4): `admin/environment-defaults-propagation`, `admin/cluster-resource-package-assignment`, `admin/dataset-plan-lifecycle`, `admin/location-network-primary-switch` | Respectively: changes only default user configurations, resource totals/personal-package subtraction plus allocation failure, snapshot-plan/task/action registration/removal, unique primary location then deletion clearing it. These are mainly business/DB assertions running in the cluster fixture, not node effects. Candidate relocation to API/component scope must retain these exact assertions. |
| Admin runtime/control (5): `admin/scheduler-socket-control`, `admin/nodectl-read-and-queue-control`, `admin/nodectl-refresh-and-runtime-state`, `admin/nodectld-minimal-watchdog`, `admin/remote-mount-state` | Scheduler reloads/registers/runs/removes a snapshot task and observes new snapshot count. Queue control checks ping/status/config/veth map, paused stop chain in queue, then completion/stopped status. Refresh checks live RPC run state/accounting response. Watchdog injects stale polling/unresponsive child/crash/stop and checks process replacement, logs, recovered transactions and intentional pause semantics across minimal roles. Mount-state sends nodectl RPC and observes supervisor DB state; it is not a physical mount failure. |
| Alerts (4): `alerts/incident-escalation`, `alerts/incident-report-process`, `alerts/oom-report-notify-and-prune`, `alerts/lifetime-and-daily-report` | Incident escalation (`:60–167`) publishes duplicate daemon events, observes stop/autostart state, deliberately fails mail delivery, retries mail without a duplicate stop, restarts VPS and reads preserved guest data, transfers owner and checks accounting/history visibility plus retained data. Other parents check incident task stopping/report mail, OOM notify/prune, expiration/daily-report mails. Trigger publication is synthetic; physical stop/data/mail path is exercised. Browser policy forms do not replace this. |
| Tasks (4): `tasks/auth-session-housekeeping`, `tasks/dataset-expansion-enforce-and-resolve`, `tasks/dns-reverse-record-check`, `tasks/prometheus-export` | Housekeeping checks expired token/challenge deletion, closed vs refreshable sessions and failed-login reporting. Expansion task checks enforced stop, usage-dependent shrink/resolved state (coordinate storage). DNS task uses live PTR success then DB-only drift failure; its IP release case checks live PTR removed and ownership/quota final state (`:175–204`). Prometheus parent checks representative metrics written to an output file, not production scraping or every metric. |
| Supervisor (1): `supervisor/runtime-ingestion` | Checks synthetic RabbitMQ payloads ingested into node/VPS/storage/network/accounting/mount/incident state; includes legacy status and security-evidence confirmation persistence across restarts. Proves consumer/protocol persistence and compatibility, not physical collection accuracy for every field. |
| Transactions (6): `tx/chain-lifecycle`, `tx/invalid-signature`, `tx/manual-confirmations`, `tx/rollback-state-machine`, `tx/keep-going-final-state`, `tx/release-retry-resolve` | Lifecycle checks queue pause/resume, progress, DB transaction outcomes, drained confirmations/locks/ports. Signature test tampers signed payload while queued and requires failed state/invalid-signature output/no running report/lock release. Synthetic chains cover rollback and confirmation types, keep-going final success after failed middle step, release locks/ports, resolve and retry. These do not prove every operation-specific rollback; they are essential common-engine tests. |
| Console (1): `console-router` | `:229–335` uses a real started VPS, resets guest password, creates a model token, fetches real console page/feed, logs in as root and runs a command yielding `42`. This is a real router/broker/node/guest success probe, independent of browser rendering. Token creation here bypasses the API endpoint. |
| Services (1): `services-up` | Checks real service startup/migrations/ports, API version/docs/generated-client examples, console/WebUI proxy/direct responses, public assets, private-file 404s and mailer/mailpit health. It needs no hypervisor VPS and remains useful for services-only browser contract checks. |

## Browser overlap and retirement gates

The answer is **largely yes for operation execution; not yet a proof of complete
browser retirement parity**. The dedicated operations above can continue to
prove the real effects while browser tests move to controlled API responses.
They already cover data and cleanup that the inspected browser status/form
checks generally do not verify. They cannot detect a PHP client sending the
wrong field, losing an OAuth/session context or interpreting actual API metadata
incorrectly. Preserve those browser guarantees in the cheaper layer, rather than
claiming backend tests cover them.

| Currently joined by real browser tests | Replacement required before removing that guarantee |
| --- | --- |
| User/admin VPS creation, power/force actions, boot/reinstall, credential deployment, clone/migrate/swap/replace/owner-change forms connect PHP actions and actual API parameters to completed work. The same screens expose/hide role-specific controls. | Preserve all UI/form/payload/preview/cancel/render assertions in mock-backed browser coverage; retain actual API role/validation specs and backend operation parents above. Add a small PHP-to-real-API component lane covering real OAuth/session/metadata and representative read/write/error/action receipt behavior, with actual PHP calls, so a matching fake cannot hide client/server drift. Implementer2 owns the exact route-level acceptance list. Do not repeat every operation on a browser cluster. |
| Browser-only option combinations or completed actions without an equivalent dedicated parent, e.g. force stop/restart and swap `resources`/`hostname`/`expirations` options, plus hostname/DNS management, map changes and admin network controls. | Crosswalk exact asserted outcomes, not merely submitted options. Existing API specs already check many permissions/inputs; chain specs check generated command inputs; libnodectld command specs stub osctl and check arguments/rollback. Preserve those first. If a browser currently requires an otherwise-uncovered real completed option combination, move that **specific completion assertion** into a bounded CLI/API real-node scenario before its browser run is removed. Do not invent new guest/packet guarantees that the old browser never asserted as a retirement requirement. |
| Real console iframe/JS sidebar calls and visible login, including power/rescue controls. | Keep mock browser JS/sidebar/iframe assertions and the existing real `console-router` success probe. Existing `vps_console_token_spec.rb:99–338` covers actual Rack/API+DB authentication, owner isolation, maintenance, expiry, renew/show/delete/revoke and per-request-user tokens. `api/spec/lib/vpsadmin/supervisor/console/rpc_spec.rb` covers real DB valid/expired/missing session lookup; console-router specs cover invalid-session refusal/cache/protocol with fakes. Thus API token permission coverage is **not missing**. A combined live invalid/expired/revoked-token transport test is a bounded optional improvement unless the browser's current assertions prove that exact rejection; do not make it a blanket retirement gate. |
| Network/DNS/user/admin/support/monitoring screens reflect actual API objects, permissions and errors. | Move screen coverage intact to mocks and preserve actual Rack/API specs. Keep physical network/DNS/user/incident parents when their domain is affected. In particular do not equate a support/read-only page, a role-hidden action or a submitted DNS form with proof of packet traffic, real transfer failure or production monitoring. Implementer2 owns plugin/support/auth/session crosswalks, not this non-storage node audit. |
| Transaction pages poll and display actual action/chain outcomes. | Mock pending/success/failure/rollback rendering and preserve the real API transaction resources plus six transaction-engine parents. The PHP component contract should exercise the actual receipt/error shape it consumes. No need to run every real chain through browser polling. |

There is no established backend execution guarantee uniquely dependent on the
browser that warrants keeping the entire 19-script real-cluster parent forever.
The exact uncovered joined contracts and option completions still need the
route-level crosswalk and qualification before blanket deletion. This report
does not certify that work complete.

The following are **pre-existing limits**, not automatic new work or browser
retirement blockers: pending clone keep-snapshots, lack of export NFS client
payload/root-squash checks, shaper throughput/packet-connectivity checks, complete
namespace-map isolation, actual DNS AXFR failures, all operation-specific rollback
paths and live console token-negative transport. Improve them when the affected
behavior is changed or independently requested; preserve their honest limits in
coverage claims. The browser also needs to be checked before claiming it provides
any of these guarantees.

## Core, affected and weekly execution policy

The user's target is selected feedback in **1–2 hours, with a 3-hour ceiling**,
plus weekly exhaustive regression. These are acceptance targets, not measured
results of the proposal. Choose cases by preserved guarantees, then qualify cost
using existing evidence first. A cheaper name/count is not evidence of speed.

For runtime changes, a small critical-probe candidate is `services-up`,
`vps/start-stop-restart-boot`, `vps/migrate-with-data-check` and
`tx/invalid-signature`: service/client packaging, ordinary create/power/rescue,
remote payload+cleanup, and signed execution refusal. It is a risk-based seed,
not a measured or final always-run list. Documentation-only and purely mocked UI
changes should not automatically require all four. The architect/inventory owner
must define qualifying paths and keep affected additions separate from the seed.

| Production source / dependency | Ordinary directly affected real families | Extended coverage when these invariants are unchanged |
| --- | --- | --- |
| `api/lib/vpsadmin/api/operations/vps/{create,reinstall,passwd,set_features}.rb`; corresponding `api/models/transaction_chains/vps/` and `libnodectld/lib/nodectld/commands/vps/` | Matching create/power/reinstall/keys/password/resources parent; create/clone/replace when shared provisioning/config changes. Keep exact resource/feature or password-redaction assertions, not just starts. | Alternate setup, repeated reinstall/user-data combinations and node reboot/autostart scenarios. Direct changes to autostart/monitoring select its reboot/failure case immediately. |
| `operations/vps/migrate.rb`, `transaction_chains/vps/migrate{,/**}.rb`, send/receive/cleanup/queue primitives | Migration success/data/no-start/skip-start and relevant descendant/interruption cases; **swap and both evacuation parents** for shared migration semantics. `swap.rb:132–133,292–293` nests Migrate; `tasks/vps_migration.rb:126` calls Migrate via `fire2`. Storage transfer counterparts are co-selected with storage owner. | Maintenance windows, backup/descendant/alternate start modes and injected failure/retry combinations may be weekly for unrelated changes. A changed rare mode is directly affected, not deferrable merely because rare. |
| `transaction_chains/vps/{clone/**,replace/**,swap}.rb` and shared transfer/config/IP/namespace logic | The relevant local+remote clone/replace/swap proof; ownership/map change selects different-owner clone and user/namespace lifecycle; mounts/backups add matching variants. Shared Migrate changes still propagate to swap/evacuation. | All cloning/replacement combinations, backups, descendants, no-start and explicit pending contract disposition. |
| VPS mount chains/commands, `libnodectld/.../{mounter,mount_reporter,vps_config}.rb` | `vps/mount-lifecycle`, `migrate-with-subdataset-mounts`, clone/replace descendants-and-mounts, `admin/remote-mount-state` and supervisor mount ingestion where shared. Storage owner supplies export/backup dependencies. | Additional external mounts, transfer/rollback histories; no invented parity from DB mount rows. |
| `resources/network_interface.rb`, network-interface chains/commands, IP allocation/admission/accounting, export operations | All three network-interface parents for shared paths; export parents when allocator/network state is shared; swap and migration IP-retention proof for shared assignment. `admin/location-network-primary-switch` for location-network logic. | Rename/shaper/routing permutations and export host lifecycle when unrelated code changes; affected semantics stay selected. |
| DNS resources/operations/chains, `libnodectld` DNS config/status/transfer parser, `tasks/dns.rb` | `dns/*`, `tasks/dns-reverse-record-check`; user suspend/delete cascades when DNS-enable/ownership behavior changes. Transfer-parser-only changes need the normalized-error consumer checks, not unrelated VPS creates. | All record type/update/delete combinations, transfer-config/log-prune variants; never claim simulated log input equals failed AXFR. |
| User/state/namespace chains/models and commands; auth/session housekeeping | All five `user/*` for shared lifecycle; different-owner clone, VPS hard delete and incident owner-transfer paths when shared ownership/accounting changes; actual auth/API specs and housekeeping task when session closure changes. | Alternate initial state/credential/DNS/export cascades for unrelated code; targeted lifecycle changes retain affected cascades immediately. |
| `api/lib/vpsadmin/api/tasks/`, scheduler, supervisor, alerts, nodectl/watchdog | Matching `tasks/*`, `admin/*`, `alerts/*`, `supervisor/runtime-ingestion` cases; migration task adds both evacuation cases; event/stop/owner reconciliation adds incident escalation; shared task registry adds scheduler socket control. | Daily/expiration/OOM/mail retry/pruning and minimal-role watchdog combinations when their path is not affected. Synthetic ingestion remains distinct from physical collection. |
| Transaction signing/construction/confirmation/locks, `libnodectld/.../{command,transaction_queue,transaction_verifier,confirmations}.rb` | All six `tx/*` plus representative power and remote migration for shared protocol changes. Signature verification is not covered by a mock API success response. | Other operation-specific failure/rollback/data histories; changed engine invariants may force a broad suite, even at higher cost. |
| Node registration/resources; console router/RPC; service/Nix/package/HaveAPI inputs | `node/register` for registration, `console-router` plus console API/supervisor/router specs for console, `services-up` for services/packaging. Known shared service/base/module inputs select the qualified bounded core and explicit affected additions; record the remaining guarantees as named weekly residual coverage. | Both cluster topology smokes/key generation, alternate roles and console flows, unless directly affected; name residual coverage for each shared-input mapping. |

Weekly exhaustive must use an explicit declared-parent/script manifest rather
than equating `tag=ci` with all coverage. In this scope,
`vps/migrate-with-descendants` and `vps/migrate-interrupted-rsync` lack `ci`;
storage owner covers the third excluded parent `storage/dataset-migrate-with-exports`.
Assign a documented supported/blocked/retired disposition and qualification for
each before claiming exhaustive weekly operation coverage. Pending cases remain
visible as pending rather than passed guarantees. Preserve the full legacy
browser regression until its replacement gates are satisfied, then weekly runs
the replacement browser/API contracts and all retained real operation parents.

The proposed whole-suite policy replaces the current conservative full-suite
fallback: **known shared inputs select a qualified bounded core plus explicit
affected additions and named weekly residual coverage; an unknown production
mapping fails selection with an actionable missing-mapping error.** Unknown paths
must not silently skip or trigger a full run. Core/affected qualification must
include actual selected manifest, preserved assertion list, relevant base/head/input
identity, missing coverage and observed wall/runner cost. If required affected work
exceeds three hours, revise the packaging/execution with explicit coverage
accounting; do not silently skip a changed invariant or claim the budget is already
met.

## Handoff

Deliverable: this file only. All recommendations are proposals; the lead and
architect own acceptance, whole-suite design and any later implementation.
No compatibility, persisted-state or deployment changes were made. The next
dependency is merging this evidence with the browser/API and storage crosswalks,
then defining the exact cheaper browser contract lane and reviewed selectors.

Stable session:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-ci-test-performance/
