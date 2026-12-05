# VPS, namespace, networking and DNS mock port evidence

Owner: implementer3. **Source/quick package accepted by the lead; commit parked**
on implementer2's final P2 union/shared harness/public registration and the lead's coherent commit window. **Browser/VM and real-node execution remain pending**. All 8 assigned specs and 7 scenario modules
are authored. No application, API declaration, schema, migration, dependency pin,
workflow, registry or shared-helper edits belong to this package. No index,
commit, push, listener, service or VM operation was performed for this port.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-ci-test-performance/>

The original source is exact default head
`8df386afd5c32d8c03589fa4bd60f77509780a90`. The shared feature HEAD at this
checkpoint is `ca1d37e1419451582e1df80afe489d1dcf5789b0` (the accepted P4 commit);
the port is uncommitted working-tree source, identified by the hash receipt
below. The existing vpsAdminOS input remains
`e9d55bada43c888ae91139d549d156a0831817de`; no input was updated. P2's actual
HaveAPI 0.32.2 user/admin EN/CS captures derive from the same exact API base.

## Owned files and old-to-new assertion disposition

Spec paths below are under `tests/playwright/webui/specs/` with `.spec.cjs`.
Scenario paths are under `tests/playwright/webui/lib/mock/scenarios/` with `.cjs`.
The only support code shared by these five VPS factories is the private fixed
render/topology and exact-call constructors in `vps-lifecycle.cjs`. Each factory
owns its finite operations. No resource, permission, shell or queue simulator
was introduced.

| Spec → factory | Retained UI/request guarantees | Real operation boundary |
| --- | --- | --- |
| `userns` → `userns()` | User/admin tables, hidden/admin filters and fields; map rename/restore/create/delete; UID/GID entries add/edit/delete and readback. Namespace101, maps111–114, entries1001–1008. | Fixture state proves PHP rendering and exact submitted calls. Actual namespace/osctl creation/release stays in `user/user-namespace-lifecycle`; real API ownership/validation remains API specs. Complete UID/GID physical isolation was already a residual, not a new retirement condition. |
| `vps-lifecycle` → `vpsLifecycle()` | Complete four-step user creation; start/stop/restart, password/public-key, resolver/hostname, reinstall; admin versus user controls. VPS401. | Guest lifecycle and preservation remain in existing VPS parents. P4 extends `vps/start-stop-restart-boot` for exact force-completion input/state proof; its real-node run is still pending. |
| `vps-user-core` → `vpsUserCore()` | Saved/custom creation, list/detail power and force controls, resolver/hostname/network interface, route/host-address cycle, resources/features/start menu/cgroup/map/admin-modification/window forms, console iframe, reinstall preview/cancel/custom/distribution/update/boot. VPS401–403. | Finite changed rows and receipts do not prove node execution or dataset preservation. Existing operation parents and API contracts remain authoritative. Exact mutation cardinalities catch an extra canceled-reinstall submit. |
| `vps-user-ops` → `vpsUserOps()` | Clone/swap/delete preview/confirmation and role gating; real console template/assets, iframe/token shape, login prompts/42 rendering and sidebar password/rescue/power feedback. VPS401/402/403/405. | P2 owns actual console ERB/assets/feed; authored output is frontend transport proof. `console-router` retains real guest login/command execution. API console-token ownership/expiry/revocation already has real Rack/DB tests; no invented endpoint gap. |
| `vps-admin-core` → `vpsAdminCore()` | Saved/custom admin creation, boot option, list/detail/force powers, CPU reason/override/lock, shaper, disable/enable network, autostart/map/lifetime. VPS401/402. | Submitted options and UI readback stay here; actual backend completion is covered/limited as documented in the accepted operation crosswalk, including P4's pending node force check. |
| `vps-admin-ops` → `vpsAdminOps()` | Change-owner confirmation, migration preferences/options, clone owner/location/options, swap preview/options, replacement/expiration/options, lazy/hard deletion. Slots401–410. | Existing payload/IP/source-cleanup migration, swap and evacuation proofs stay real. A fixture's completed row is not a replacement for those proofs. The preexisting pending clone keep-snapshot case remains disclosed. |
| `networking` → `networkingDns('networking')` | General-purpose export interfaces without VPS actions, export-purpose exclusion, role-specific lists/filters/forms, assignment/traffic/monitor views; full IP-release preview/invalid-input/incomplete-selection, exemption error/escaping, notice/login-return, owner scoping, keep/assign, policy/reminder, release/closed/history journey. | Original CLI readbacks become explicit private fixture receipts and exact request counts, not backend assertions. Real IP ownership/mail/release behavior remains in API/node layers and the accepted crosswalk. No actual CLI/API client runs in the mock lane. |
| `dns` → `networkingDns('dns')` | User/admin zones, record forms/toggle/delete hrefs, DNSSEC, transfers/server zones, logs, TSIG, PTR and resolver views; network purpose filters and export interface display. | The original tests inspect forms/links rather than submit DNS mutations. This factory requires reads and rejects writes. Actual BIND answers/config/record execution stay in the DNS parents. |

The 7 logical runner identities remain `userns`, the five `vps-*` names, and
`networking-dns`. The latter still executes both networking and DNS specs. P2
registered explicit aliases `networking-dns-networking` and
`networking-dns-dns`, each beginning/verifying/resetting its own serial file
journey. Neither variant requires the other file's calls. Networking mutations
have required exact cardinalities; DNS writes have zero allowances or no route.

All original test declaration text/order is unchanged against the exact base.
The six namespace/VPS specs only gain the mock import and explicit serial
journey. DNS also makes its nested fixture alias late-bound. Networking makes
that alias late-bound and replaces CLI reads with `MockController.state()`
`apiReadback` snapshots, preserving every existing expectation and adding four
exact mutation-count expectations. Textual test/expect accounting (not runtime
results):

| Spec | Original/current test declarations | Original/current expect calls |
| --- | --- | --- |
| userns | 3/3 | 39/39 |
| vps-lifecycle | 3/3 | 22/22 |
| vps-user-core | 4/4 | 26/26 |
| vps-user-ops | 2/2 | 1/1 |
| vps-admin-core | 3/3 | 34/34 |
| vps-admin-ops | 6/6 | 15/15 |
| networking | 5/5 | 163/167 |
| dns | 3/3 | 109/109 |

Role loops produce additional runtime examples; helpers contain further
unchanged assertions. These counts do not claim a browser pass. Existing
roles/locales, options, preview/cancel/error paths, helper calls and timeouts
were retained; no example filter or duration gate was added.

## Typed wire and completion contracts

Each factory's `session.actionsByRole` is its explicit consumed-action closure.
P2 received the final closure for all 8 variants for the final common projection.
All entries resolve in actual captured user/admin EN/CS descriptions. Synthetic
accounts remain admin1/level99 and user2/level1, with explicit secondary user3.
Role presentation uses actual captured declarations, including admin-only
`vps.state_log`; it does not infer permissions from fixture rows.

Every embedded Resource/list row has resolved metadata and actual path arguments.
Object envelopes also carry root path arguments. Namespace-map entries bind
`[map_id, entry_id]`; features bind `[vps_id, feature_id]`. Actual accessed
association targets explicitly retain captured `show` declarations, including
VPS node/location/environment, pool, distribution/family, namespace/map and DNS
server/zone. User `dns_server.index` was not added for an uninvoked operation.

API response copies omit duplicate `*_id` attributes when a resolved Resource
association supplies the actual generated ID accessor. Private state retains
its IDs. This avoids PHP treating an undeclared `user_id`/`node_id` field as a
scalar output parameter. Role-only namespace fields remain tested only under
the actual role that declares them.

Console API actions retain their exact password/boot/power payloads. Seven
finite action-state IDs5001–5007 add an original response receipt, one unfinished
`show`, then one completed `poll`. Actual HaveAPI JS drives `onReply` → HTTP
receipt handling → `onDone` and retains the original password reply. This is a
fixed response sequence, not node scheduling. P2 owns actual ERB/static assets,
finite console input/feed strictness and CORS.

## Checks and exact inputs

Known quick checks were run inline. No database preparation, dependency install,
API rerun, listener or VM was needed. Final source checks used the retained
repository-selected Node24.21.0 binary:

```text
/nix/store/frlyjd2wya3rk8xmdc98yq3x0rhpkh9n-nodejs-24.21.0/bin/node
```

- Syntax passed for all 15 owned files. Tracked diff and new-file whitespace
  checks passed. The new-file `git diff --no-index --check` exit1 means differences
  from `/dev/null`; the corrected check accepts0/1 only with empty diagnostics.
- `.gems/p2-vps-source-check.cjs` passed: all8 variants construct unique strict
  routes; all32 user/admin EN/CS action projections resolve; networking satisfies
  its own required teardown in30 calls and DNS in16; exact original-error
  response leaves counts unchanged; unknown paths/queries, DNS writes, missing
  requirements, wrong create payload and duplicate create are rejected/journaled
  without extra mutation. Actual HaveAPI JS `waitForCompletion` passed all7
  console show/poll sequences and retained the original password response.
  Final run took approximately1.7s, not a suite runtime estimate.
- Network-free actual packaged PHP8.4.28/HaveAPI client check passed20 typed row
  cases across user/admin EN/CS, with warnings converted to exceptions. It checks
  VPS association chains and derived IDs, namespace/map binding including nested
  entry arguments `[111]`, export-interface absence of VPS, DNS owner and
  server-zone associations. Inputs are generated by
  `.gems/p2-vps-php-input.cjs`, consumed by `.gems/p2-vps-php-rows.php`.
  No HTTP request is made. Packaged autoload:
  `/nix/store/4g3ibpq7ydg13ri2gs2i5lrhfdmsy3l2-vpsadmin-webui/vendor/autoload.php`;
  PHP binary:
  `/nix/store/cc1v0h3rik5qjx5nbjkkqrjxyzd3qznn-php-with-extensions-8.4.28/bin/php`.

The initial structural check found duplicate network row IDs caused by spreading
an existing row over a new ID; corrected explicit IDs passed. The first PHP
probe read admin-only namespace fields under user metadata and correctly failed;
that probe now respects the existing role boundary. The expanded probe found a
missing admin DNS target `show` in an overridden closure; the source closure was
fixed and the complete20-case batch passed. None was counted as a browser pass.

Raw scripts/inputs are verified ignored local evidence in this worktree's
`.gems/`. The final 15-file SHA256 receipt is `.gems/p2-vps-owned-hashes.json`.
Frozen source/check receipts:

- `.gems/p2-vps-owned-hashes.json`: `71334a5e6c8025ac223551c0a3f8a744605729b9adb76e4578ce7c50d35ceb9f`
- `.gems/p2-vps-source-check.cjs`: `77207e7eaf5b31ee91b6ae2a373405277be455b634fe9343e83710df897c87e2`
- `.gems/p2-vps-php-rows.php`: `4c999666a80806e66eb78147ad8160aaadeb8011ae9be4c35b7f8d6898039b47`
- `.gems/p2-vps-php-input.cjs`: `46aad9d73618f994595b53949450396508c9e9ce238ac67b946f0b36e133d5df`

## Remaining acceptance dependencies

1. P2 must derive/check the final common metadata projection and shared
   session/auth/CORS/console source, finish C1 real PHP/API action/OAuth receipt
   contracts and deliver its helper boundaries. This package's source checks do
   not waive those requirements.
2. The lead coordinates the coherent P2 commit window and mandatory independent
   whole-change review after all intended source is committed and quick checks
   pass. This port has made no index/commit changes and adds no migrations or
   dependency/pin history to consolidate. Its API declaration-neutral scope
   requires no schema export/client regeneration.
3. After review, run the seven whole mock scripts (both networking/DNS files in
   their single script), the real C1 wire parent and the affected backend matrix.
   P4's real `vps/start-stop-restart-boot` force check is still pending. No real
   backend/guest/transport result is claimed from these fixtures.

The accepted [operation crosswalk](operation-coverage.md) and
[browser crosswalk](webui-coverage.md) remain authoritative for real guarantees,
preexisting weaknesses/pending cases and retirement gaps. Their limits do not
become a new whole-backend hardening requirement. This accepted source package does not
claim runtime parity or authorize browser retirement/integration. Lead owns the
session state summary; this record supplies its package pointer.

Lead acceptance retains all 15 frozen owned paths and their hash receipt. No
accepted check is repeated, and no new package is assigned. Implementer3 retains
follow-up fix ownership; implementer0 receives this accepted/commit-parked status
for the review packet. No Git index or commit operation is authorized yet.

## Independent review I2 remediation

Released by the lead after independent review of exact HEAD
`763c83e7399295e7029a53d16ef22f79dc4f9d72`. The review identified three
identical recursive `wire()` implementations. The narrow fix moves their exact
function and explanatory comment into existing `mock/http.cjs`, exports it, and
imports it from `scenarios/{vps-lifecycle,userns,networking-dns}.cjs`. These four
source paths are the entire remediation: +12/-28 lines, no route, state,
metadata, permission, API declaration, migration or dependency/pin change.
The lifecycle module's existing re-export remains compatible with its private
VPS consumers. No generalized serializer or additional cleanup was added.

Parity proof: all three original function blocks were byte-identical, SHA256
`d8001874161ad6c40dacf149325b865129d200e662085080f1a16932abe63893`.
The shared function's `toString()` equals the saved original exactly. Reversing
the import delta and removing the extracted block reconstructs every scenario
file byte-for-byte; all other source is unchanged. Seven mixed inputs cover
primitive/null/array recursion, resolved/null associations, unresolved/plain
objects, standalone/falsy IDs and preserved Resource metadata. Shared/original
outputs match and input state remains unchanged. Four authored responses from
namespace, VPS and both network/DNS variants preserve their typed associations
and private state IDs.

Quick checks at this remediation source passed: syntax on all4 files,
`git diff --check`, and the existing `mock-api.test.cjs` plus
`mock-session.test.cjs` (12 tests,0 failures/skips,305ms) using retained pinned
Node24.21.0. No separate JavaScript lint command is declared; the JavaScript
syntax and diff checks apply. The prior20 actual packaged-PHP typed-row cases
remain valid for this exact behavior-preserving extraction; no PHP, listener,
API environment, DB, VM, native runner or integration campaign was repeated.
The extraction/input/output hashes and checks are saved in ignored
`.gems/i2-wire-extraction-receipt.json`; the original accepted15-file receipt is
retained as historical evidence rather than overwritten.

Source/quick remediation ready, awaiting the lead's exclusive index/commit
window for folding into owning P2 history. No index/commit/rebase/push operation
was performed. Implementer3 retains follow-up fix ownership. The lead explicitly
requires no independent review rerun for this exact reviewed extraction.
