# VPS list action return context

Status: sufficient brief, ready for lead allocation to implementer0. Design owner:
architect0. Inspected base: `3a83e224a214eb30f7c74c2b0a27c8d931276c6a` in
`worktrees/2026-12-05-vps-list-action-redirects/vpsadmin`. Lead accepted the
other-row-action scope on 2026-12-05. No application edits made by architect.

## Root cause and evidence

- `webui/forms/vps.forms.php:vps_list_form` emits start/stop/restart URLs with
  `page`, `run`, `veid`, `t`, but no source filters or explicit return target.
- `webui/lib/vps.lib.php:vps_run_redirect_path` recovers the source solely from
  `HTTP_REFERER`. Commit `03a3a627bfb104afcd19e98a9762184f242278f9` introduced
  validated same-host referrer handling in May. Commit
  `7219ab22a` introduced `strict-origin` in October, so browser referrers no
  longer carry the routing query. Commit `942c6eaed41331f823d8e0f670ed239e2b308440`
  fixed origin-only redirects in November by falling back to an unfiltered
  `?page=adminvps&action=list`; it did not retain the missing source context.
- On `ActionFailed`, `page_adminvps.php` renders the perex without redirecting.
  The action URL lacks `action=list`; `vps_list_form` only fetches/displays
  administrator rows with that action. Thus errors leave an empty admin list.
- The existing browser helper `runFilteredListAction` in
  `tests/playwright/webui/specs/vps-admin-core.spec.cjs` reapplies the filters
  after checking the redirect. This masks lost context and must be corrected.
- Existing conventions: explicit encoded `return`/`return_url` in nearby forms,
  `local_redirect_target`, escaped hidden fields/sidebar links, and
  `notify_user(title, format_errors(response))` followed by redirect (for example
  `page_userns.php:map_entry_del/map_del`). These preserve the ordinary perex.

## Row-action inventory and intended behavior

| Entry in VPS list | Existing destination / issue | Package behavior |
| --- | --- | --- |
| Restart, shutdown, start | Immediate `run` action; loses filters; rejected admin action renders no rows | Carry source list; redirect there with normal success/error perex |
| Maintenance unlock (admin) | Immediate cluster action; returns Cluster | Carry source list; return there on success/API rejection |
| Maintenance lock (admin) | Reason form, then Cluster | Carry source through form; completion and Back return to source; retain inline rejection/draft |
| Delete | Confirmation form, then bare VPS page | Carry source through confirmation; completion and Back return to source; retain inline rejection/confirmation |
| Migrate (admin) | Three-step wizard, then VPS details | Carry source through all forward/back steps and final POST; completion and a normal source Back link return to list; keep rejected draft |
| VPS ID/hostname, owner, node; console (member) | Open details/member/node/interactive console | Keep their intentional navigation destinations; no completion redirect to fix |
| Disabled restart/delete, master maintenance indicator | Non-action icons | Preserve eligibility and presentation |

The power handler also serves detail start/stop/restart, force-stop and
force-restart. Preserve detail returns and force parameters. Forced actions are
not additional list buttons. Preserve non-VPS maintenance callers and workflows
entered without an explicit source; their current fallbacks remain.

## Mechanism and invariants

Use one optional `return_url` carried in row links, form actions/hidden fields,
and wizard Back links. Capture the source before leaving the list. Preserve the
query context, including `limit`, `from_id`, `curpage`, `pagination`, `user`,
`node`, `location`, `environment`, `object_state`, `user_namespace_map`,
`incident_policy` and `incident_status`; avoid a duplicated filter whitelist.

Keep the implementation small: a VPS-local source/target helper in `vps.lib.php`
and an optional argument on `maintenance_lock_icon` are sufficient. Reuse
`local_redirect_target` before trusting a target, URL-encode it in query strings,
and use established HTML escaping/hidden-field helpers. The new explicit target
is a VPS list read URL (`page=adminvps`, `action=list` or the member list's absent
action), never an action endpoint. Reject malformed/non-string/external targets
and mutation targets; do not carry `run`, CSRF `t`, or nested `return_url` into a
return page. Normalize to a read-only list if capturing polluted source context.
Do not introduce a general routing framework or change global redirect policy.

For power actions, valid explicit source wins over the referrer; with no source,
retain useful validated same-host referrer/detail behavior and existing fallback.
No redirect may replay a mutation URL, including a stale referrer carrying `run`.
Invalid explicit context falls back safely, without suppressing a legitimate
action or making an external redirect. Refreshing the destination must make no
second mutation call.

Immediate actions use the existing session notification on both success and
`ActionFailed`, then the same resolved destination. Keep the existing titles and
`format_errors` output. Multi-step/confirmation forms keep ordinary inline error
handling and entered options, with source context available for Back and retry.
Do not convert form validation failures into silent loss of drafts.

CSRF checks, confirmation dialogs, admin/member gates, maintenance restrictions,
delete eligibility, migration confirmation/options and API authorization stay
intact. The return parameter is navigation context, never API input or authority.
API payloads and transaction semantics are unchanged. Existing transport/global
error handling remains; do not add retries or claim an uncertain mutation failed.

## One implementation package

Owner: implementer0 after lead allocation; same-session technical peer:
architect0. Dependency: hook preparation/registered own worktree (lead and
implementer0); no unresolved product/design dependency. Lead owns acceptance,
commit-window coordination, final review invocation and external approvals.

Deliverables/files: `webui/lib/vps.lib.php`, narrow optional argument in
`webui/lib/functions.lib.php`, affected list/delete/migration functions in
`webui/forms/vps.forms.php`, power/delete/migration handlers in
`webui/pages/page_adminvps.php`, VPS-source maintenance handling in
`webui/pages/page_cluster.php`; existing PHPUnit and relevant mock browser
spec/scenario files under `webui/tests/Regression` and
`tests/playwright/webui/{specs,lib}`. Adjust CI consumer mapping only if actual
test/helper changes require it. No API, schema, Nix or generated-client changes.
Keep implementation, checks, technical rationale and review fixes with this owner.

Acceptance: every mutable row action above preserves its source filters/page;
immediate failure shows perex plus the normally fetched list; form failure keeps
draft/confirmation and source Back; actions execute once; unsafe returns cannot
redirect externally or replay; existing detail/non-VPS fallback and confirmation
behavior continue. Rows may legitimately disappear when an operation changes a
filter match; do not relax filters to keep the changed VPS visible.

## Verification and evidence

Quick checks, before final review: PHP syntax/declared hooks; existing WebUI
PHPUnit via `nix develop .#webui --command bash -lc 'composer install && composer test'`.
Extend the redirect helper regressions for explicit context without/full/origin-only
referrer, pagination/history and incident filters, absent/unsafe context, detail
fallback and mutation-target rejection. Cover action handling/CSRF with an
existing lightweight controller fixture where that is cheaper than browser setup.
Use applicable selector/inventory checks if test consumer declarations change.

Browser assertions must inspect the immediate returned URL, filter controls and
rows before any helper reapplies filters or navigates for status polling. Cover
all three list power actions, at least one API rejection, refresh with exactly
one mutation, confirmation cancellation/invalid CSRF with zero mutations, plus
maintenance lock/unlock, deletion and migration source propagation (including
form rejection/Back and legacy detail entry). Use the existing finite HTTP
fixtures and real PHP sessions; add no general simulator or product test seam.

After all intended commits, quick checks and independent final review: run the
affected packaged mock browser scripts, starting with `webui#vps-admin-core`
and `webui#vps-user-core`, plus existing ops/cluster consumers actually changed.
Use the monitor skill for uncertain/long runs. Stop broadening once the changed
navigation and required CI-selected consumers are covered; node execution/data
integrity is unchanged and does not justify a new physical VPS campaign here.
Record exact commands, revision, selected/completed IDs, results and remaining
limits. Supply final base/head, changed-file list, whole-branch history and
explicit no-migrations conclusion for review; do not claim readiness from design.

## Compatibility, documentation and recovery

Only optional PHP navigation parameters and ordinary notification strings change.
Old links retain safe fallbacks; no database, persisted format, API/client or
daemon contract changes; no coordinated upgrade needed. Deploy only the reviewed
WebUI through the ordinary authorized release process; rollback the WebUI package
to restore prior behavior. Rollback cannot undo already accepted VPS operations.
This package does not authorize deployment, integration or session lifecycle work.

KB impact assessed against `vpsfree-kb-contracts` navigation bindings and
`getting-started/vps-list`/recovery-list captures: normal list appearance,
documented destinations/labels and screenshots do not change; the fix retains
context after actions. No contracts pin, screenshot or KB publication needed for
this scope. Preserve existing labels; any new source Back link uses normal
sidebar style and existing translated wording, checked by the lead's writing
workflow. Keep one short nearby comment explaining explicit context versus
strict-origin; this design and session evidence hold the historical diagnosis.

## Verification addendum: generated PHP package mapping

Sufficient bounded brief for implementer0; lead authorized the minimum metadata
correction needed for truthful cumulative qualification. Product scope is unchanged.
At head `12c7e882ef79c2c3a5144cd7b1f72583afae192f`, the compatible policy-2 baseline
is `89d6bd6d95bd5d3e0c5154087af186619512823d` (run `47162634658`, attempt 1).
Implementer evidence identifies exactly one unmapped cumulative path:
`webui/php-packages.nix`, inherited from master dependency update `3a83e224a`.
The paired Composer lock is already mapped. Feature-only selection does not
replace this cumulative baseline; do not skip the path or start a full bootstrap.

Source consumers: `webui/default.nix` imports `php-packages.nix`, which builds the
application with its runtime PHP dependencies (including HaveAPI/OAuth/HTTP clients).
`packages/webui/default.nix` imports this application with `noDev = true`; the
WebUI NixOS module supplies it to the real services and mock fixtures.
`tests/webui-prepared-suite.nix` also imports that application and invokes its
Composer autoload for the PHP metadata parser. Consequently all mock scripts
consume the package, `webui-protocol` verifies its real API/session/client join,
and `services-up` verifies its deployed frontend/package serving boundary.

Change only `tests/ci-selection.yml` and `tests/ci-selection-test.rb`: add one
exact-path rule for `webui/php-packages.nix` beside `ui-shared`, selecting the
`mock` and `wire` layers plus case `services-up`. No `core: true` is needed for
this PHP-only input. Adding it only to `ui-shared` would omit the real wire
consumer; adding it to broad `shared-environment` would unnecessarily select VPS
node operations on future isolated PHP dependency updates. A short exact-path
rule is existing selector metadata, not a new selector mechanism. Do not extend
this correction to other paths, modify dependency versions, bump policy epoch 2,
change inventory, or alter baseline selection. The generated marker is not a
runtime-test exemption. Existing browser preparation already runs the PHP parser;
this runtime dependency change alone needs no new `mock-component` prerequisite.

Acceptance/tests: selecting the exact path succeeds with no unknown paths and
exactly all inventory mock IDs, `webui-protocol`, and `services-up`; no unrelated
backend cases. A mixed selection with a private browser spec preserves that union.
An undeclared sibling path still fails qualification. Keep policy version 2 and
assert expected matching-rule identity rather than letting an unrelated rule mask
this path. Because the mapping/test files themselves trigger `qualification-policy`,
the actual final cumulative selection must retain all 19 mocks and the existing
five additional scripts (`services-up`, `tx/invalid-signature`,
`vps/migrate-with-data-check`, `vps/start-stop-restart-boot`, `webui-protocol`),
with local `selector`, `inventory`, and `workflow` prerequisites. Record the
actual final selector result, not these expected counts as execution evidence.

Quick checks in the repository's declared Nix environments: run
`ruby tests/ci-selection-test.rb`, `ruby tests/ci-qualification-test.rb`, and
`ruby tools/select_ci_tests.rb --check-inventory` through
`nix shell --inputs-from . nixpkgs#ruby_3_4 -c`; run the workflow's existing
`nix shell --inputs-from . nixpkgs#actionlint nixpkgs#shellcheck -c actionlint`.
Run the selector against the isolated path and the exact baseline-to-final-head
changed-file set, preserving its JSON/base/head identities in the existing packet.
Resolve its final filter with `./test-runner.sh ls --filter <exact-filter>` and
compare exact IDs before execution. These are preparation checks, not a new
native/full run. Commit with ordinary hooks; supply the small commit and evidence
to lead for reviewer0's affected-lane followup before long verification. There
are no schema, migration, deployment, or user-facing changes in this addendum.

## Channel update addendum

Sufficient brief for implementer0; lead accepted the named-channel boundary.
Configuration base and fresh remote master inspected:
`802448f0c29b28721e0bc2141d62170f9534b067`. Owner edits/commits only generated
`vpsfree-cz-configuration/flake.lock` in the session's configuration worktree.
Lead owns merge approval interpretation, claims and default-branch integration.
No deployment or lifecycle work is included.

`flake.nix` maps channel `vpsadmin`, role `vpsadmin`, to `vpsadminServices`.
Current locked revision is `991c455b1d515886642e680939fc2a5db8d39e87`; intended
new source is `f2192db212dedd32bf4deec631154c3055c757f4`. Wait for lead's fresh
remote proof that this exact source is merged into vpsAdmin master, then run in
the repository's `nix develop` environment, with declared hooks installed/active:

```sh
confctl inputs channel ls vpsadmin
confctl inputs channel update --commit --no-editor vpsadmin vpsadmin
confctl inputs ls --json vpsadminServices
```

Keep the generated commit message and enabled changelog unchanged. Verify the
resolved revision after the command as well as before it: if upstream master
advances beyond the intended source, report to lead before accepting extra
commits or publishing the generated update. Do not silently adopt a later head,
manually edit the lock, update raw inputs outside the channel, or change
`flake.nix`. Preserve the original baseline lock for semantic comparison.

Expected lock change is only `nodes.vpsadminServices.locked` revision, content
hash and source timestamp. Its existing `nixpkgs -> nixpkgsStable` and
`vpsadminos -> vpsadminosStaging` follows edges remain. The upstream old/new
`flake.lock` and input declarations are byte-identical. The whole `flake.nix`
does change: it adds the `packages.webui-prepared-suite` and
`checks.ruby-source-gem-isolation` outputs, without new input declarations.
Thus a combined `flake.nix`/`flake.lock` comparison reports a change; it is not
evidence of a changed input graph. Exact old/new lock SHA-256 is
`217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858`;
the `flake.nix` prefix before `outputs =` is identical at SHA-256
`0cc148d4322ecfce751ac5a8c35a91c9bcd4238903f2ba05f6142b2111aee16d`.
No transitive revisions are expected; actual final composed-lock comparison
remains the acceptance authority. Preserve every other node and root input,
including `vpsadminStaging`, `vpsadminProduction`, `vpsadminWebui`, notification
templates, OS and nixpkgs pins. Investigate/report any extra generated graph
change rather than accepting it incidentally.

Consumers of the named channel: `cz.vpsfree/vpsadmin/int.{api1,api2,db,rabbitmq1,
rabbitmq2,rabbitmq3,redis1,vpsadmin1,webui-dev,webui1,webui2}`, containers `ns0`
through `ns4`, and `cz.vpsfree/containers/prg/proxy`. The PHP fix is consumed by
`int.webui-dev`, `int.webui1` and `int.webui2`. Separately pinned
`vpsadminWebui` and `vpsfreeNotificationTemplates` follow `vpsadminServices`:
their effective dependency changes without changing their own revisions;
this includes the newer UI consumer `int.vpsadmin-webui1`. Nodes using the
separate staging/production roles keep their selected vpsAdmin revisions.

The update includes the expected 28 published commits since the old service pin,
not only this fix. The generated changelog retains that range. Relevant changes
include dependency updates, earlier PHP fixes, compressed ZFS send defaults,
cloud-init package-index refresh and node-source isolation. No core/plugin
database migration or API resource-contract file changed in this range. The
source-isolation adoption can change daemon paths and cause an ordinary restart
on affected service deployments; the existing nodectld operations guide documents
that boundary and generation rollback. Do not reopen upstream review for this
routine pin bump. The redirect fix has no API rollout ordering requirement;
upstream merge precedes pin update, and the user performs any later deployment.
Retain the previous configuration revision/generation for software rollback;
rolling software back does not undo VPS operations already accepted by the API.

Acceptance/quick checks: actual channel/role resolution matches the brief; exact
new source and remote ancestry are recorded; parsed baseline/final lock comparison
proves only the expected locked identity changed and all follows edges/other
inputs remain equal; `git diff --check` and ordinary commit hooks pass; generated
history is one update commit with no superseded pin commits or migrations. Use
`confctl inputs channel ls vpsadmin` and `inputs ls --json vpsadminServices` to
evaluate the selected channel and full revision. No node/module changes are
planned, so a full system build or dry activation is not a prerequisite for
preparing this mechanical channel update. Report it as prepared, not deployed or
runtime-qualified. A lock-only generated update has the mandatory-review skill's
mechanical-content exemption; lead retains final history/readiness assessment.
If actual work needs substantive config edits or an unexpected graph change,
return that deviation to lead for a new brief/review/check decision. Keep results
in existing session evidence; no configuration docs or test-report commit.
