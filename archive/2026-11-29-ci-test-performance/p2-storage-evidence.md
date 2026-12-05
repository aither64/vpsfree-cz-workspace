# P2 storage browser port evidence

Status: source and quick checks accepted by the lead. Commit explicitly parked
on complete P2 shared harness/final metadata/registration and the lead assembly
window (owners implementer2 + lead). Both owned source files remain stable.
Browser/VM parity remains pending after whole-change commits and independent
final review.
Owner: implementer0. Session: [2026-11-29-ci-test-performance](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-ci-test-performance/).

Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-ci-test-performance/vpsadmin`;
branch `2026-11-29-ci-test-performance`. Assigned original base:
`8df386afd5c32d8c03589fa4bd60f77509780a90`. P2 port started after accepted P3
commit `201db6d4b664a9a58f0e082abce5018ef7e9a3b4`; current shared branch HEAD at
final quick-check capture is `ca1d37e1419451582e1df80afe489d1dcf5789b0`
(peer P4 commit). No P2 index, commit, hook installation or push performed here.

## Exact owned source

- `tests/playwright/webui/specs/storage-backup-export.spec.cjs`
- `tests/playwright/webui/lib/mock/scenarios/storage.cjs` (new)

No other application/source files edited by this package. Registry, shared
session/controller/HTTP serializer/metadata and VM remain implementer2-owned.
The factory exports `storage()`, registered by that owner under `storage`;
`mockJourney(test, 'storage')` retains the original serial journey. Fixture lookup
now happens at runtime after beforeAll. Selection mapping communicated to P1:
this spec and its private scenario select only `webui#storage-backup-export`.

## Assertion and backend disposition

Static comparison against the original spec at P3 HEAD finds **3 original test
names unchanged; 61 original expect statement sites retained verbatim; 70 current
sites; zero original expect statements removed or changed**. These are source
sites, not a runtime assertion count (helpers/locale loops repeat them).

| Original surface | New browser contract | Real guarantee / disposition |
| --- | --- | --- |
| VPS detail child dataset and Mounts; VPS/NAS backup labels, user filter absence; download row/link | Same navigation, headings, fixture labels and links; actual PHP receives finite associated rows. | Rendering stays browser-owned. No fabricated VPS/node execution proof. |
| Snapshot create, selected restore confirmation, archive download, snapshot/download deletion | Original forms, selected IDs/options, confirmation, notifications and return redirects retained; exact named mutation increments once. Added explicit 422 rejection, invalid-CSRF zero call, and leave/reopen deletion confirmation with zero call. | Real `dataset_snapshot_spec.rb` and `snapshot_download_spec.rb` cover authority/validation/transaction requests; storage rollback/download/remove parents retain physical effects. P3 G1 negatives passed in the accepted 114-example API run; four G3/G4 real-node additions still await post-review execution. |
| User dataset editor controls/help and unavailable admin cleanup | Original capability/member controls and help retained; forbidden cleanup page additionally sends zero mutations. | API ownership comes from P3 `dataset_write_spec.rb` and `dataset_snapshot_spec.rb`, not metadata visibility. |
| Mount edit/toggle/remove/create via the actual VPS-detail link | Original controls and notifications retained; exact mount IDs, typed enabled=false, child dataset, mountpoint, mode and on_start_fail; finite refetch rows. | Existing `vps/mount-lifecycle` proves guest write/host child read, hide/reveal and deletion. `on_start_fail` remains field/request proof; injected startup failure was never this browser's guarantee. |
| Current/snapshot export create, flags, start/stop/delete and host CRUD | Original selector, defaults, forms, notifications and edit redirect retained; exact boolean flags, resource IDs and once-only calls; declared changed rows on refetch. | P3 `export_spec.rb` covers ownership/request/chain behavior. Existing `network/export-lifecycle` and `network/export-enable-disable-hosts` retain real runtime/DB/host-list effects. G2 real NFS payload/rw/root_squash enforcement remains a disclosed preexisting limit, not claimed by fixtures or made a new gate. |
| Admin EN/CS cleanup layout, help, POST/CSRF/defaults, independent checkboxes and recursive URL hint | All original checks retained; total mutation counts remain unchanged. Fixture cleanup mutation has max=0. | The original browser deliberately never submitted cleanup. Real cleanup/task contracts remain their existing API/PHP/node tests; this port does not invent a lost destructive browser guarantee. |
| Backend transaction wait helpers | Removed all visibleTransactionChainIds/waitForTransactionChainsSettled/vpsadminctl references from this spec. Replaced with persistent control journal and exact operation-specific count +1. | This removes browser-owned backend settling, not its UI assertions. Real authorization, transaction completion, storage bytes and cleanup remain API/node obligations above and in [storage-coverage.md](storage-coverage.md), [p3-evidence.md](p3-evidence.md). Fake receipts are never execution evidence. |

## Finite routes and source provenance

119 domain routes: **99 read contracts, 19 required once-only mutations**
(including the intentional 422), and **1 forbidden cleanup mutation** (max=0).
IDs/topology are finite synthetic fixtures, with no generic CRUD/auth/queue
engine. Declared method, path, exact query/body, identity header, prerequisites
and cardinality are checked by the shared engine. Unknown/malformed/duplicate
requests remain failures even when PHP catches an API error. Refetch responses
reflect only the declared steps. Calendar-derived accounting year/month are
validated explicitly; optional userns reads are bounded.

Sources at the original source head (these PHP readers are unchanged by this
package): `webui/pages/page_backup.php:79`, `:99`, `:167`, `:218`, `:279`;
`webui/forms/backup.forms.php:25`, `:132`, `:142`, `:185`;
`webui/forms/dataset.forms.php:40`, `:270`, `:477`, `:529`, `:549`, `:618`, `:713`;
`webui/pages/page_dataset.php:299`, `:333`, `:370`, `:393`;
`webui/pages/page_export.php:21`, `:57`, `:101`, `:127`, `:154`, `:185`, `:215`;
`webui/forms/export.forms.php:3`, `:96`, `:177`, `:386`;
`webui/pages/page_adminvps.php:1164` through its details forms;
`webui/forms/vps.forms.php:647`, `:693`.

The authoritative consumed action closure is the factory's
`session.actionsByRole`; implementer2 consumes it for the final metadata union:

| Resources | Actions |
| --- | --- |
| dataset | index/show/update; admin additionally disable_backups; absent for user |
| dataset.snapshot | index/show/create/delete/rollback |
| snapshot_download | index/show/create/delete |
| export; export.host; vps.mount | index/show/create/update/delete |
| vps | index/show/update/reinstall (latter two supply actual details form metadata) |
| dataset.plan; environment.dataset_plan | index; index/show respectively |
| environment, cluster_resource, language, node, location, pool, user, user_namespace | show (embedded association descriptions) |
| host_ip_address, ip_address, os_template, user_namespace_map | index/show |
| user.public_key, user.cluster_resource, user.environment_config, network_interface, network_interface_accounting, dns_resolver, vps_user_data, vps.ssh_host_key, vps.feature, vps.maintenance_window, user_namespace_map.entry | index |

Shared session adds metadata/configuration, current/touch, cluster and sidebar.
Descriptions derive from implementer2's actual isolated API captures at
`8df386afd5c32d8c03589fa4bd60f77509780a90`, HaveAPI 0.32.2;
`lib/mock/metadata/provenance.json` owns capture hashes. Actual packaged PHP
Composer lock SHA256 is `5ccb87f343bb9ccb00badb2ef94455beaebde476c4fa0687890da2c1c70496f9`.
Final projected-union parsing belongs to P2 and is not certified by this report.

The actual packaged PHP client established two details before browser testing:
Client.php:375–398 coerces namespaced input; :496–535 emits GET booleans as
true/false strings; :802 onward converts booleans/resource IDs to typed JSON.
ResourceInstance.php:40–50 and :90–130 needs root envelope path_params and
embedded/list-row resolved/path_params. Storage uses P2's shared resourceRow
serializer, root envelope metadata and real namespaces, rather than relying on
unplanned lazy network fetches. This finding was sent directly to P2.

## Actual quick checks

All known quick checks completed inline; no listener, VM, API environment mode
change, dependency installation or long verification was launched.

- PASS `nix shell --inputs-from . nixpkgs#nodejs -c node --check` for both owned
  CJS files, Node 24.22.3.
- PASS the four user/admin × EN/CS action projections against captured metadata;
  user cleanup action absent and admin present; unique finite route IDs.
- PASS `nix shell --inputs-from . nixpkgs#nodejs -c node .gems/p2-storage-contract-check.cjs`:
  all 19 exact mutation requests, accepted/422 state preservation, affected
  snapshot/download/mount/export/host refetches, duplicate/wrong field/wrong
  synthetic token/unknown/order/forbidden cleanup rejection, missing required
  mutation detection and fresh-factory state isolation. This exercises the
  fixture contract, not production authorization. Disposable script is ignored
  and untracked; SHA256 `0de5c6ee1a635804f67f5dc0d4cf4f92f8a15a85ed634d66440a22eb34bab449`.
- PASS actual packaged PHP **without HTTP**: PHP 8.3.37 CLI loaded
  `/nix/store/4g3ibpq7ydg13ri2gs2i5lrhfdmsy3l2-vpsadmin-webui/vendor/autoload.php`;
  a narrow sendRequest override captured calls and refused network. Strict
  PHP warnings became exceptions. Parsed authored dataset/snapshot/user/mount/
  export/host/download associations and nested paths, rollback, typed mount
  enabled=false and integer host IP. The probe used `.gems/p2-storage-parser-input.json`
  (ignored/untracked; SHA256 `fc67adcdb19e5f89eb6306ca4f435e3cabd8de0fee8e9614de8113ddf70091e8`).
- PASS source assertion multiset/test-name comparison against
  `git show 201db6d4b664a9a58f0e082abce5018ef7e9a3b4:tests/playwright/webui/specs/storage-backup-export.spec.cjs`;
  61→70 sites, zero original removals/changes, three names retained.
- PASS owned `git diff --check`; no backend polling references remain.

Final source SHA256:

| Path | SHA256 |
| --- | --- |
| storage-backup-export.spec.cjs | aafac6a64db5bba1f8e468e2bcec6ad90c1aa8f2da3efd544dbbf8e5163b1835 |
| lib/mock/scenarios/storage.cjs | e495ab040c5c5d68f94a51bc49002eafcdc1d8b23001f67a70c63117abf449cf |

## Remaining verification and history

Still required: normal hooks in an assigned commit window; whole-change final
independent review; then packaged-PHP mock `webui#storage-backup-export` browser
parity and the final mock suite, separate real-wire contract and P3's four node
cases. Shared login/session/browser integration is not established by these
network-free checks. No timing promise, elapsed pass gate or fresh node pass claim.

This package is test-only, changes no product behavior, schemas, migrations,
API declarations, persisted formats or generated clients. No migrations and no
obsolete transitional commits in this uncommitted package. Commit is parked for coordinated P2 assembly; the lead may include these two
files in one whole-browser logical commit once every port and shared dependency
is complete. No separate domain commit is currently assigned. P3 accepted
commit/pass provenance remains unchanged by later core-mode preparation.

Authoring/layer/selection documentation is owned centrally by P1/P2/P5/P6; this
record and nearby fixture comments explain the storage-specific contracts.
No separate product documentation change is needed. Lead owns plan/state and
review packet; source/quick package is accepted. Implementer0 retains storage fixes and later
verification diagnosis; no new work or optional cases are assigned. P3 node
checks remain prepared for final verification without unneeded reruns.
