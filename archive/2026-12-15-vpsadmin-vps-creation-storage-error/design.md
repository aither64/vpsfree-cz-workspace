# VPS creation and storage refusal

The scope is the vpsAdmin `vps#create` action at
`d1c0441950b5e8eca20a3d8f29689af4a83d88da` (worktree HEAD and origin/master).
Use only synthetic requests and fixtures. The lead has released the API,
request-test and browser packages and supplied final English and Czech wording.
The [session record](state.md) tracks execution, environment readiness and
the evidence required for acceptance.

## What distinguishes a storage refusal

- An API admin selects a node. `api/lib/vpsadmin/api/resources/vps.rb`,
  `Resources::VPS::Create#exec`, calls `Operations::Vps::Create.run`, which validates the VPS,
  prepares user data and calls `TransactionChains::Vps::Create.fire`.
  The final choice in `api/models/transaction_chains/vps/create.rb:31` is
  `::Pool.take_by_node!(vps.node, role: :hypervisor, required_diskspace:)`.
  Today an empty selection raises a plain runtime error in
  `api/models/pool.rb:81`. It bypasses the action's handled errors.
- Other callers give an environment or location. Before creation,
  `Operations::Node::Pick.run` selects from the existing ordered, compatible
  node list by looking for the first node with a matching
  `Pool.pick_by_node(...).any?`. With zero candidate nodes, retain the
  existing `no free node is available in selected environment/location`
  outcome. With candidates but no eligible pool, report storage refusal.
  A successful pick still goes through the final pool selection, which can
  independently fail. Keep the same non-admin guidance in both refusals.
- Preserve `Operations::Utils::PoolSpace` calculations, including defaults
  and template dataset quotas. The actual requirement can differ from the
  entered disk size. Leave all queries, ranking, early success, fallback when
  no metrics are fresh, state, free-space and strict projected fill checks
  unchanged. Pool ineligibility alone proves neither raw-space exhaustion
  nor a specific threshold, user quota, transient failure or global outage.

## API package, implementer0

Own `api/models/pool.rb`, `api/lib/vpsadmin/api/operations/node/pick.rb`,
`api/lib/vpsadmin/api/resources/vps.rb` and the API `locales/{en,cs}.yml`.
Use a distinct `Pool::NoSuitablePool < RuntimeError` on the existing
required-diskspace empty result in `take_by_node!`. Preserve its internal
diagnostic and the existing no-size behavior. Make the same failure
distinguishable in `Node::Pick` only for an opting-in caller
(`raise_on_no_pool: false` by default), only with required diskspace,
nonempty candidates and no successful match. Iterate once. Opt in only
from `Resources::VPS::Create`. Leave `User::Create` (including its nested VPS chain),
clone, migration, replacement and every other caller's public behavior intact.

Rescue only the new type in the VPS create action, outside chain construction.
Use `error!(VpsAdmin::API::I18n.message('errors.…'))` with literal keys
`errors.vps_storage_unavailable_on_node` for `current_user.role == :admin`
and `errors.vps_storage_unavailable` otherwise. Keep all existing error,
permission and count checks in place. The automatic picker runs before
environment create permission is checked. Preserve the existing generic
no-node response for an early refusal if the caller lacks that permission.
Never infer permission from the submitted node, selected owner or UI label.
Do not match text, rescue broad errors or return exception diagnostics.

Use the ordinary HaveAPI action failure (HTTP 200, `status: false`, localized
top-level `message`, empty `errors`, null `response`, no chain receipt).
This follows HaveAPI v0.33.0 `Action#error!`, the default status in
`server.rb` and localization in `OutputFormatter#header`. Explain that
the requested VPS disk space could not be allocated. Admins can try another
node or a smaller disk. Members can try a smaller disk or another available
location. Support is an option if alternatives are unavailable. Use static
text, with no infrastructure names, metrics, pool details or interpolated
exception. No PHP or gettext change. The catalog scans literal I18n calls in
resources and excludes transaction chains.

`TransactionChain.fire2` wraps staging, saving the VPS, locks and CPU, memory
and swap reservations in a `requires_new` database transaction. Let the
exception unwind it before converting to an action error. No early return
inside the transaction, new preflight, reselection, partial queue or cleanup.
The successful path continues to create datasets and queue work as before.

## Request coverage, implementer1

Own `api/spec/api/resources/vps_write_spec.rb` and, for the opt-in/default
distinction, `api/spec/models/operations/node/pick_spec.rb`.
Use a real signed create chain and real selection, overriding the enclosing
Create and non-admin stubs or placing cases outside them. Provide sufficient
account resources and a simple root template. A fresh online hypervisor
pool with 1000 GiB total, 650 used and 350 available can fit 320 GiB
(327680 MiB) in raw space but would reach 97%, above the strict 95% limit.
Isolate the candidates. Verify the following.

1. Admin explicit node and permitted member automatic location both get the
   expected localized action failure. Check exact final English and Czech
   with `Accept-Language`, resetting headers. No raw diagnostics, node or
   pool identifiers, misleading cause or admin-only advice to members.
2. No matching node keeps the old no-node response. Cover a member whose
   initial pick succeeds but whose final selection declines storage, e.g.
   by forcing just the first node decision. Verify the permission guard
   and preserve the default picker result for other callers.
3. Check unchanged counts across refused requests for VPS, Dataset,
   DatasetInPool, TransactionChain, Transaction, ClusterResourceUse and
   resource locks as applicable. A synthetic unrelated RuntimeError at
   selection remains an opaque HTTP 500, even with similar diagnostic text.
4. With eligible storage, verify real successful creation, chosen pool,
   dataset and queued chain/work. Retain the existing skip-to-next-node
   and allocation-policy tests.

## Browser package, implementer2

Own `tests/playwright/webui/specs/vps-user-core.spec.cjs` and
`tests/playwright/webui/lib/mock/scenarios/vps-user-core.cjs`. Use the
existing level 1 member journey, which already covers successful creation
and persists a Czech language choice. Submit the real final form with CSRF,
a distinct synthetic hostname, a location, template, namespace map and
327680 MiB. Declare one required `POST /v7.0/vpses` through `f.write` after
the Czech language update, checking the authenticated member, Czech
`Accept-Language`, empty query and exact member body (no node or owner).
Return `failure(...)` with the final Czech member text and no VPS creation.
Preserve the existing success checks, locale restoration, finite request
expectations and teardown. No shared helper or production PHP changes.

Assert the Czech `#perex` title and exact message, the final form with
hostname restored and no node control, and no success redirect. Go back
to parameters, verify the disk choice, lower it and confirm the revised
value reaches the final form without a second create. The mock proves PHP
rendering and editable retry controls. The real API specs prove the message
for both roles, rejection, rollback and successful creation. Compare the
fixture text with the actual Czech API message.

Run `node --check` for both files in the declared Node environment, verify
the existing CI selector mappings and use the prepared mock checks from
`tests/README.md`. After review run or verify CI for the exact existing
`webui#vps-user-core` script. Record actual script/run, revision, result,
coverage limits and whole-parent scheduling assessment. This adds a single
submission within the current VM and journey. No fixture topology or
parent scheduling change is expected.

## What callers can change

In `webui/forms/vps.forms.php`, step 1 selects a location, step 3 sets
diskspace within resource limits, and step 4 lets admins select a node
for that location with no blank option. Members cannot choose a node.
Neither form offers a storage pool. In `webui/pages/page_adminvps.php`,
`new-submit` sends node and user for admins or location for members.
On `ActionFailed`, `perex_format_errors` uses `format_errors` to present
the API message under the existing localized failure heading, then PHP
renders step 4 again. A smaller disk requires returning to parameters.
Another location may be available earlier in the wizard. Both suggestions
are conditional on available choices. The API also supports an environment
for automatic placement. PHP's `PRIV_ADMIN` begins at level 21 in the
packaged config. API `User.role_for_level` requires 90 for `:admin` and
treats 21–89 as `:support`, subject to the same create input whitelist as
members. Do not change these existing thresholds. PHP passes language to
HaveAPI, which supports the request header, account language and English
fallback via the existing `VpsAdmin::API::I18n` setup.

## Checks, dependencies and recovery

Source and test edits are independent. Coordinate the shared API bundle
and hook preparation with implementer3. Implementer0 owns catalog generation
and the combined commit window designated by the lead. Implementer1 owns
request fixtures and targeted RSpec evidence, implementer2 browser evidence.
In `nix develop .#api`, use the disposable MariaDB setup. Check touched Ruby
with `bundle exec rubocop`, API catalogs with `bundle exec rake vpsadmin:i18n:update`
then `bundle exec rake vpsadmin:i18n:health`, and targeted `bundle exec rspec`
for `spec/api/resources/vps_write_spec.rb`, `spec/models/pool_spec.rb`,
`spec/models/operations/node/pick_spec.rb` and
`spec/models/transaction_chains/vps/create_spec.rb`. Check the scoped diff
and hooks. Each owner reports files, base and head, commands, results, gaps
and remaining dependencies. Failures or incomplete setup leave checks open.
Both existing API spec paths already belong to exactly one topic (`vps`
or `foundation`) in full and core modes. The two browser paths already
select the existing `webui#vps-user-core` script in `tests/ci-selection.yml`.
No test IDs or selection rules change.

After quick passes and independent review of the complete committed range,
verify the selected integration cases on the feature branch, including
`./test-runner.sh test 'webui#vps-user-core'` or its exact CI equivalent.
The script runs the prepared Node component checks, packaged PHP parser
and browser. Check the CI selector's cumulative obligations for the runtime
paths, wire and backend cases as well as independent checks for both
plugin modes, locale health and lint. Record revision, run/attempt, case
coverage and any gaps. Use the workspace monitor procedure for uncertain
or long runs. No new cluster or real node test is required to induce the
refusal. It occurs before a node command can be queued.

## Compatibility, consumers and documentation

The planned change is limited to a runtime exception, an internal picker
option, action execution, error catalogs and tests. The `Resources::VPS::Create`
declarations including `use :common`, `use :vps_user_data`, dynamic cluster
resource parameters, output and authorization remain as at the base.
No resource, route, requiredness, choice, type, default, plugin declaration,
protocol or schema metadata change is needed. Implementer0 should record
the complete source diff assessment with exact base and final head in the
review evidence. If confirmed, stop before schema export or Go, Rust or
TypeScript regeneration per `docs/api-schema-export.md`. The Ruby CLI,
PHP and Terraform clients keep the normal action failure contract. Consumers
must honor `status` even when HTTP is 200. Scripts that depend on a 500 or
match old prose can observe the deliberate change.

At `vpsfree-kb-contracts` origin/master
`80dcb9796fe94d11136646cc951420aba860178b`, `contract/navigation.yml`
binds `vps.create.open` to an unchanged control. The Czech and English
`vps-management/create-vps-form` and `playground/create-vps-form` captures in
`captures.json` show steps 3 and 4 before submission. `fixtures/prepare.cjs`
expects successful creation and a VPS ID. No checked binding, page example
or capture depends on this failure text. Existing forms, success and
documented choices are unchanged. Leave contracts, pins and KB untouched.
The project storage and transaction references already explain pool roles
and chain rollback. The narrow error belongs in the API catalogs and tests.
There is no new product procedure or operational recovery step to document.

No persisted format, migration, daemon, node or configuration changes.
Code and catalogs travel together. Mixed API versions
can return different refusal text, with the old generic failure on old
instances. Reverting the application and catalogs restores prior behavior
without data repair. No deployment or production access.

## Follow-up configuration package, implementer3

The [follow-up authorization](state.md) covers both default branches after
verification. Preparation is independent. Wait for the lead's proof of the
verified vpsAdmin head on remote `master` before updating the configuration.
The lead owns both integrations, source first. No activation or dry activation.

At `vpsfree-cz-configuration` base `7c990cab1f92c0135a99d7de82112edfa97a90bc`,
`flake.nix` maps channel `vpsadmin`'s sole role `vpsadmin` to
`vpsadminServices`, currently `527fb78ef65121524da11dcdf68f617ececc10ab`.
The reviewed `faca80e44877df8ef38fb46924ba68469f359f26` descends from it
by three commits. The range includes upstream package updates `182d1c0c9`
(OpenSSL gem and node REXML) and `d1c044195` (PHP development comparator)
before the fix. No flake or migration changed in this range. Recheck both
fresh bases and the complete source range if either moves.

In the clean configuration feature worktree, use the repository's
`nix develop` shell and hooks. Verify `confctl inputs channel ls vpsadmin`,
save the base lock outside the checkout, then run
`confctl inputs channel update --forward-only --commit --no-editor vpsadmin vpsadmin`.
Retain the generated changelog. Expect one commit touching only `flake.lock`,
with only `vpsadminServices.locked.{rev,narHash,lastModified}` changing.
Verify the exact integrated source and hash even on exit 0, which can mean
a skipped update. Preserve these edges and revisions.

- Service inputs follow `nixpkgsStable` and `vpsadminosStaging`.
  The private `nixpkgsModuleChecks` stays at `ddb397fda8b255035d717e1d2b9170f57a8edfc7`.
- `vpsadminWebui` and `vpsfreeNotificationTemplates` follow the service
  for their vpsAdmin dependency. Their own sources stay fixed, as do
  `vpsadminStaging` (`a2c7a56f`) and `vpsadminProduction` (`ddfc1510`).
  No independent transitive refresh is expected. Stop on unrelated sources,
  dropped or redirected edges, stale input, divergence or uncertain hook
  results. Inspect checkout and history before retrying. Never hand-edit the lock.

Check the committed diff, clean status and `confctl inputs ls --json vpsadminServices`.
Use the evaluation pattern from configuration `docs/operations/porting.md`
for `cz.vpsfree/vpsadmin/int.api1` and `cz.vpsfree/vpsadmin/int.webui1`.
Resolve each key via `confctl.machineKeys`, verify
`confctl.inputsInfo.<key>.vpsadmin` selects the exact service input and revision,
then use `nix eval --impure --no-write-lock-file` for the
`confctl.build.<key>` toplevel and autoRollback derivation paths. These
represent the shared API and PHP module/overlay consumers without a fleet
build. Export `HEAD:flake.lock` and run
`confctl inputs check-update --old-lock "$baseline" --new-lock "$final_lock"`.
Report base/head, logical lock diff, ancestry, checks and paths in the session.
Require independent review of the committed pin and applicable checks before
integration. The sole workflow is scheduled/manual maintenance. No dispatch
is needed. A failed downstream step leaves the integrated source available
and the previous configuration usable. Resume from a fresh configuration
base and retain the prior lock as recovery evidence.

## Updated integration bases and verification

The following bases supersede the starting revisions above. `git range-diff`
matches the single reviewed commit in
`d1c0441950b5e8eca20a3d8f29689af4a83d88da..faca80e44877df8ef38fb46924ba68469f359f26`
to the single candidate in
`3adc0a46982b9ababfc22c580759da6c59e5fed0..452904723a19c406f746333dc10f8349525223d8`
with `=`. The three upstream theme commits leave VPS creation, pool selection,
rollback, API error catalogs and declarations unchanged. The plugin validation
applies only to `ui/theme`. No migrations, flake input changes or scope expansion.
Keep the passing full/core API run `49608036034/1` and integration run
`49608035999/1` (still running at refresh) attributed to `faca80e44`.
Completed, unaffected backend results can support the equivalent patch after
checking inputs. Record new-head results separately in [state](state.md).

Shared PHP login and page rendering, template, Czech gettext and prepared
fixture inputs changed. After implementer0's quick checks and applicable
independent review, implementer2 needs fresh packaged
`./test-runner.sh test 'webui#vps-user-core'` evidence or its exact CI equivalent
on the candidate. Verify the one Czech member POST, localized `#perex`, retained
hostname, smaller disk retry controls and existing success cases. Use the
current cumulative CI selection for all required cases and prerequisites.
The theme helper joined the shared UI rule and `webui-protocol` gained theme
reads and writes. The old selection count and any old wire result cannot establish
current qualification. Avoid duplicate local execution when CI covers the case.

Configuration `5d8ce6ed8b84e06e9d6af65666d550880bcf5ac7` already pins
`vpsadminServices` to `3adc0a46982b9ababfc22c580759da6c59e5fed0`. That
pin-only advance includes the earlier package updates and all theme commits.
Use this configuration commit's lock for comparison and recovery. Once the
lead verifies the candidate on remote vpsAdmin `master`, implementer3 expects
only the one storage fix in the channel changelog. Keep the same three locked
fields, graph checks and two representative evaluations above. Reassess any
further source or target movement before updating. No deployment.
