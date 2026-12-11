# Dataset snapshot and backup removal: implementation design

Status: accepted design, implementation authorized by the user on 2026-11-27.
Owner: architect0 (design.md only). Application implementation, checks and fixes
belong to lead-assigned implementers. Lead accepts package releases and owns
plan/state/portal records. The 2026-12-09 user request additionally authorizes
rebasing the feature branches and preparing a populated development cluster for
PHP and React UI review. The later explicit “merge it all” request authorizes
the named repository integrations, TypeScript SDK publication and React
consumption; the accepted HaveAPI integration boundary is recorded immediately
below. Production deployment and session lifecycle actions remain outside scope.
Earlier source-only release boundaries below describe their original phases.

## HaveAPI default-lineage integration brief (accepted)

Lead accepted this bounded disposition after the user's integration/publication
request. **C owns the master-based successor and its checks; no client repin or
regeneration cascade is selected.** Architect work ends at this brief. Keep all
current application sources, deployed tuples, data, roots and original receipts.

Fresh SSH fetch confirmed actual `origin/master`
`56068b556e642a65a6c744b874dd019463f86ef9`. Reviewed source range is
`1ef9b204ba45bb261d3334be5c555cc1856b713b..3e16fdb3166ebf2b95c4a4acd91fa7752e874c5d`;
its common ancestor with master is
`0e7166a0f8f15827bfac051666a53bf449e999ec`. Baseline-to-master divergence is
18 source-only and 23 default-only commits. Existing inventory and its SHA-256
`10d8bfb358f0b025b1a19fa44a16773a0517fa8cca16e8e46435e9bbabc86c53` are recorded in
[C-clients.md](C-clients.md). This assessment adds `range-diff`, stable patch-ID
and endpoint-file comparisons; it ran no tests, builds or generation.

All 15 general prerequisite patches already exist on master. Each following
pair has the same stable patch ID; range-diff differences are cherry-pick
trailers only (source baseline side → master side):

| Source commit | Master equivalent |
| --- | --- |
| 9d404273 | 209a7ac0 |
| 0116bbe1 | ff0c2f07 |
| 9efeadf9 | 391b0190 |
| 3d94938c | 661f571b |
| 0dbe8176 | 0454207e |
| f385d42c | 69454b95 |
| a105ab13 | c85b1d18 |
| 8208dd45 | 51047a21 |
| 3d217c32 | ab4ffe18 |
| 4d59d78c | 15a14862 |
| 43a171d3 | ef4c0cdc |
| a73453e5 | 50ae16c6 |
| 59e33fea | eb91a4d0 |
| f4ccdeed | 83689f88 |
| e0f96171 | f29c1e46 |

The other three are not functional prerequisites. `c54404c0` and `1ef9b204`
prepare patch releases 0.32.1/0.32.2; do not replay their version/dependency
metadata. Master already has the 0.32.1 notes through `cc06cb8c`; the missing
0.32.2 changelog is unrelated to this Go fix. `591a1b60` changes only two EN/CS
installation hints from runtime 0.30.2 to 0.32.0; lead explicitly excludes that
documentation correction from this integration package. None of these omissions
removes code required by the reviewed generator fix.

The complete baseline→master endpoint diff is 27 files, +393/-65. In Go, Rust,
TypeScript and Ruby client subtrees, it changes only component version files and
the Go/Rust/TS gemspec dependency constraints. Go templates/specs/metadata and
shared Ruby schema sources are identical; the Go template's baseline/master
blob is `fe7e6ce2bd5f20c7a61715e981d5b7e67414ea63`. Rust/TS emitters, templates and
embedded Rust runtime are unchanged. Preserve master's documentation CSS fix,
Ruff updater and tests, Python tooling pin and Nixpkgs updates through
`c555305170f8bdcc9d420912c04cdf3d6d61d08c` (commits `b606b4b3`, `3194488d`,
`cd6b1d1d` through `56068b55`). Do not transplant the old full tree or old lock.

**Implementation and acceptance:** C replays only the reviewed `3e16fdb` change
onto the freshly verified actual master, producing one owning Go fix commit.
Its file boundary stays `clients/go/template/action.go.erb` and
`clients/go/spec/unit/global_output_metadata_spec.rb`: four output-metadata
guards plus the existing offline emitter/runtime fixture, with blocking helpers
unchanged. Original stable patch ID is
`545a1dd823ea1c8e27940c62f856092380deeb2d` (+181/-4). Record final range-diff/patch
equivalence and complete default-to-successor diff; any substantive conflict or
new baseline impact returns to lead. There are no migrations in this change or
its integration. Preserve `3e16fdb` at its existing public feature ref before
history changes, because current clients and archive7313 consume that exact SHA.

Run the existing Go unit/emitted-runtime suite and applicable root lint/hooks on
the actual successor and its effective dependencies; the old suite's 99/0 result
at `3e16` is historical evidence, not a new-head pass. Capture versions/locks,
final clean head, two-file scope and master metadata preservation. The changed
Nixpkgs/tool environment makes this focused current-input check necessary.
Affected independent review includes the complete successor history and explicit
no-migration conclusion; required final-head CI remains distinct. No broad API,
physical, server, release-package or client-regeneration campaign follows from
this transplant alone. Lead owns acceptance and the ordinary short merge-claim,
fresh-target/fast-forward/SSH-push window after preparation.

**Versions, pins and deployed equivalence:** HaveAPI's
`doc/agent-instructions/releases.md` requires master to retain `X.Y.0`; its
0.32.0 is deliberate development-line metadata. API server/export runtime stays
0.32.2; the generated TypeScript consumer runtime stays published
`haveapi-client@0.32.0`. No HaveAPI coordinated package release is selected.
Existing Go/Rust/TS clients retain generator SHA `3e16fdb`, source VERSION
0.32.2, PATH locks, source hashes and shared-schema identities literally.
C confirms `vpsadmin/docs/api-schema-export.md` permits committed feature inputs;
the client regeneration guards require exact source identities, not generator
default ancestry. TS `docs/releasing.md` and `.github/workflows/release.yml`
require the SDK release on its own main branch and fetch the exact generator pin
from `tools/generator.json`. A publicly fetchable retained `3e16fdb` satisfies
that producer-source boundary; no repin is needed just to integrate its fix.

The new master commit will be an **equivalent successor**, not proof that
`3e16fdb` itself became an ancestor. Preserve original reviews, generated-client
and archive hashes, API export and deployed receipts; bind successor equivalence
to the final comparison/review. Whole HaveAPI trees and Nix inputs differ, so
this is not a claim of identical packages or a runtime refresh. If a later task
selects a new generator pin, C must refresh the matching locks/provenance and
compare complete generated outputs under that actual source; old 0.32.2 receipts
cannot be relabeled. Current TS publication/React consumption remains C/D's
separate authorized delivery package. No source, index, runtime or lifecycle
mutation is performed by this design assessment.

## T: typed snapshot-list execution brief (authorized and released)

User approved “please rework it”; lead accepted A/B/C/D source release after
inspecting the settled proposal and illustration. This section is authoritative;
earlier question-only dispositions below are historical. Rework, necessary
checks, feature publication and controlled development-preview refresh are in
scope; default integration, SDK/package publication and session lifecycle are
not. **Current release is source/quick-check preparation only: no primary live
mount edit, runtime mutation, long integration/build/browser run or push yet.**
Lead owns subsequent execution/publication windows and final EN/CS prose. Keep
the exact `71` backend/PHP and `b61` React evidence, roots and running cluster.

### Settled interface and authority

`Dataset::PreviewSnapshotRemoval` keeps its route, POST, admin-only authorization,
nonblocking behavior and boolean inputs/defaults recursive=false and
disable_plans=true. Its output is `hash_list`, namespace `snapshots`, with
**exactly five row fields**: Integer `id`, Integer `dataset_id`, String
`dataset_name`, nullable Datetime `created_at`, nullable String `label`. IDs are
positive stable logical IDs; names are the complete dataset names. Preserve
unique snapshot IDs, order `[dataset_id,id]`, every relevant source/backup/closed
history and one complete unpaginated list. No raw snapshot name, public topology,
old manifest wrapper, dataset array, echoed root/options or redundant counts.

Global output metadata declares String `manifest_digest` and Integer
`plans_to_disable`. Wire placement is `response.snapshots` and sibling
`response._meta` in the ordinary status/response/message/errors envelope.
Digest is `v3:` plus 64 lowercase hex characters; plan effect is nonnegative and
zero with disable_plans=false. Ordinary HaveAPI global metadata extensions are
allowed and preserved, e.g. `path_params`; do not enforce an exact two-key
metadata object or discard the original ActionResult/envelope/receipt. Required
feature fields must validate; no action-state receipt belongs to this readonly
preview. Rows retain an exact allowlist, not permissive internal-field exposure.

The **internal operation return contract** is
`{snapshots: [...], manifest_digest: 'v3:...', plans_to_disable: n}`.
`SnapshotRemovalManifest#export` computes the new rows and plan effect, then
hashes the existing canonical representation of
`{manifest_version: 3, inventory: <complete private inventory>,
preview: {snapshots: [...], plans_to_disable: n}}`.
No digest self-reference or prefix substitution. Existing internal helpers may
calculate names/counts without exporting the old wrapper. The action calls the
existing read-only `RemoveSnapshots#preview`, `set_meta` with the two global
values, then returns `preview.fetch(:snapshots)`. Preserve one repeatable-read
snapshot, zero task/lock/persistence mutation during preview, complete private
ownership/topology/plan/empty-structure coverage and its current-read locked
submission recheck. `verify_review!` accepts only the new v3 domain and recomputes
the same projection before effects. Submission inputs remain root route ID,
recursive, disable_plans and required manifest_digest; never accept snapshot IDs
as authority. Stale output remains `errors.manifest_digest: ['stale_preview']`
with existing localized/sanitized errors and normal task/partial-failure recovery.

### UI state, empty scope and compatibility

Consumers validate list and metadata together, then bind them to the **captured
request** root ID/options/context; they do not infer scope from rows. Retain
epoch/principal/dataset/options invalidation and reject late results. For a
nonrecursive request every row must name that root; recursive ancestry remains
server authority. Do not require a root row, reconstruct a dataset array or
silently filter/deduplicate malformed rows. Missing/invalid fields, duplicate or
misordered IDs, inconsistent names for one dataset, invalid UTC dates, invalid
digest/plan effect and unsupported layout fail closed. Generated optional fields
do not replace application narrowing. PHP obtains rows with `getResponse()` and
global metadata with `getMeta()`; React uses data **and** meta while retaining
the full ActionResult, rather than a data-only narrowing that loses the digest.

Keep the accepted three-column Dataset / Snapshot(date) / Label table, native
ID tooltips, snapshot total=`rows.length`, separate plan effect, two stages and
same-row controls. Remove selected-dataset-name lists and per-dataset plan counts.
Show root-only versus root+subdatasets scope from captured options. PHP's
standalone route need not fetch a root name: use the existing scope wording and
a tooltip with the captured root ID; React may reuse its already-loaded root
name. No new association/name fetch is required. Empty list is valid even with
positive plan effect; it is not proof of empty scope or a no-op. Empty selected
datasets remain private-digest-bound. Preserve numeric names, null date/label
markers, dataset/file preservation, irreversible/partial-failure and keep-plan
warnings. Back/Cancel returns to review with acknowledgement cleared; Change
options clears preview/stages and retains options; navigation makes no removal
call and pending submission blocks exits/replay. Normal CSRF/perex/return and
uncertain-outcome protections remain.

Capability checks require output layout `hash_list`, namespace `snapshots`, the
five declared field types and nullable=true for created_at/label. Global fields
are at `preview.meta.global.output.parameters`: manifest_digest String and
plans_to_disable Integer. Preserve POST/nonblocking preview and existing
admin/remove support. New UI + old v2 API is unavailable with normal
feedback; old UI + v3 API cannot consume a new preview and any retained v2 digest
is rejected before effects. Clear/reject old PHP v2 review state before rendering
or advancing; old loaded React must reset/refresh safely. No dual parser, global
auth/session revocation or compatibility persistence. A bounded re-preview
interruption during the coordinated refresh is accepted; no atomicity claim.

### Packages and source windows

| Owner | Files/deliverable | Dependency and acceptance |
| --- | --- | --- |
| A / implementer0 | Isolated vpsadmin candidate: Dataset action, removal operation/manifest, owning API/model specs, both physical-removal suite/helper consumers and storage/API contract docs. No PHP paths. | Complete actual v3 wire + metadata description, exact private digest/locked authority retained, v2 stale rejection, zero-effect preview, coherent physical helper inputs. Supply actual response/description/stale/empty captures and final clean source receipt. |
| B / implementer1 | Same isolated candidate: `webui/lib/dataset_snapshot_removal.lib.php`, `DatasetSnapshotRemovalTest.php`, owning finite removal browser assertions/fixtures, POT/CS PO/MO and `docs/webui-backup-cleanup.md`. | Consume list+metadata, captured request/state, v2 invalidation, unchanged presentation/CSRF/safety; ordinary HaveAPI parity uses A's actual captures. B owns PHP-specific fixture/spec edits; coordinate shared fixture files explicitly with A before edits. |
| C / implementer2 | Existing HaveAPI/client worktrees: bounded Go template/emission tests for nonblocking described global metadata; then final API schema/export provenance and Go/Rust/TS generated streams + genuine development TS archive. | No server nested-type work. Preserve blocking/action-state behavior and no-metadata consumers. Export only A+B final clean committed source, using C-owned exporter worktree/output paths; no writes to A/B's shared candidate. No release/tag/registry publication. |
| D / implementer3 | React capability/adapter/parser/local review state, feature components/tests/finite browser fixtures, affected EN/CS and owning docs; consolidate one development SDK input stream. | Source work independent on settled contract; final typed input/archive/package checks wait for C's exact genuine final client candidate. Preserve ActionResult/meta, existing shared dialog guards and packaged b61 runtime until refresh. No SDK handwritten generated-output edits. |
| E / implementer4 | Existing-cluster refresh/source-pair preparation and preservation/readiness receipts. | Planning only until final A+B/C/D source freeze and affected review. Then ordinary provider pair/graph/rooted preparation with fresh capacity and lead-owned activation release; no node/OS/framework or fixture redesign. |

A/B may edit disjoint files concurrently in the already prepared isolated `71`
candidate. **A gets the exclusive index/history/hook window only after B explicitly
hands off a stable completed PHP tree.** A stages only agreed ownership, retains
logical commits and hands the window back explicitly if B must commit/fix.
Neither changes primary during this work. No concurrent index/history commands
or changing files beneath another owner's check/export. Freeze the combined
committed candidate before C's export; A API corrections invalidate affected
exports. C alone owns generated outputs and archive; D waits for that handoff
before changing its single SDK dependency stream. No repository merge claim is
needed for feature work; no default integration is authorized.

### Proportional checks and handoff

Quick: A's existing focused actual-API/spec batch covers described types, wire
allowlists, all-history/empty+nonzero-plan cases, read-only consistency, v2 stale
and hidden-only drift/current-read rejection. Adapt and exercise the **actual**
physical helper against those captures before any VM run; retain its independent
prequeue DB/order oracle and all preservation/retry guards. B runs focused PHP
regression/locale/parity checks; D focused parser/adapter/component/type/locale
checks including metadata extensions, response/context races and mixed versions.
C runs existing generator fixtures for described nonblocking scalar metadata on
hash/object/list outputs, empty lists, unchanged blocking receipts and absent
metadata; generated client compile/runtime checks and archive-source equality
follow the clean export. Normal hooks, final source/history receipts and affected
independent review precede long integration/browser/package preparation.

Longer: one existing finite removal browser scenario per UI in EN/CS and both
widths verifies the changed state/data boundary and retains relevant negative
paths; update only affected screenshots, not a new screenshot campaign. One
ordinary exact-final-head CI selection supplies required API/physical/wire
coverage; do not combine old passes into a new qualification or run local five
plus duplicate CI. Select the affected physical parent through that route if
required, preserving all five examples; no unrelated full-suite calibration.
Existing `71` physical/CI and `b61` browser/package evidence may inform unchanged
invariants but is not a pass for this v3 wire. Lead owns concrete long-run/push
release after quick checks/review; no such run is launched by this brief.

Early copy for lead's writing pass: reuse “Scope: this dataset only.” / “Scope:
this dataset and its subdatasets.”, “Snapshots to remove”, existing accurate
plan-assignment/keep-plan text and existing preservation/failure warnings.
Empty wording can remain “No snapshots in the selected datasets.”; a positive
plan count stays visible separately. Retire selected-datasets/per-dataset-count
copy where unused. No new prose framework; lead finalizes EN/CS before commits.
KB no-impact remains bounded to this admin-only flow with unchanged member
navigation/capture routes; owners report a concrete contrary binding, not a
contracts pin update by default.

After frozen reviewed sources/package inputs, coordinate primary PHP promotion
with the existing ordinary services update for API and packaged React; E records
actual pair/graph/source/applied identities, fresh fit/default reserves and
preservation of fixtures, credentials and original roots. Retain already accepted
ordinary activation-upsert semantics; no stop/reset/manual reseed. Verify real
authenticated previews through final then Back/Cancel in both UIs, including
empty/plan scope, with zero removal. Rollback uses retained operation-compatible
roots/source pairs, clears incompatible review state and preserves credentials,
history and recovery records; no downgrade to a reader lacking RemoveSnapshots
STI support. New package/SDK publication remains a separate blocked decision.

## Historical proposal: typed snapshot rows plus digest

The proposal below is now authorized through T above. Its question-only status
and future-work phrasing describe the prior decision stage, not a current hold.

**Revised recommendation after the user's list-only question:** use the existing
nonblocking POST action with typed `hash_list` snapshot rows and ordinary typed
global metadata. My earlier recommendation overweighted retaining the existing
multi-array envelope. That envelope is not a user requirement; a nested-type
framework is unnecessary for this simpler outcome. This is a proposal only,
with no implementation/client/runtime release and no new merge blocker.

Current `71` action payload, inside `response.dataset`, is:

```text
manifest_version: 2
manifest_digest: "v2:<sha256>"
manifest:
  root_dataset_id: Integer
  options: { recursive: Boolean, disable_plans: Boolean }
  datasets: [{ id: Integer, full_name: String, plan_count: Integer }]
  snapshots: [{ id: Integer, dataset_id: Integer, name: String,
                label: String|null, created_at: UTC timestamp|null }]
  counts: { datasets: Integer, snapshots: Integer, plans_to_disable: Integer }
```

| Current non-row field | Actual use at `71` PHP / current React | Smaller replacement |
| --- | --- | --- |
| manifest_version | Reject unsupported saved/wire previews. | New digest domain/prefix plus required list layout; no separate integer needed. |
| manifest_digest | Submitted unchanged; server locks/recomputes full private scope before effects. | Keep one opaque scalar in global metadata, including when rows are empty. |
| root_dataset_id / options | Validate response context; hold final target/options and show root/recursive/plan choice. | Capture the requested route ID and submitted option values with the result; retain epoch/context invalidation and submit those exact values. No echo required. |
| datasets id/full_name | Join snapshot rows to names; show selected scope including empty datasets and final root. | Each row contains dataset_id and dataset_name. Root label comes from existing dataset page context; scope says root only or root plus subdatasets. |
| datasets plan_count | React per-dataset plan display; both validators sum assignments. | Omit per-dataset counts; retain only total plans_to_disable metadata for accurate effect, including empty datasets. |
| counts.datasets | Internal public-array consistency check; no longer a deletion total. | Omit. |
| counts.snapshots | Display total and public-array length check. | Use complete list length. No pagination or limit/truncation allowed. |
| counts.plans_to_disable | Separate plan-assignment effect in both UIs. | One integer metadata field; zero when plans retained. |

Smallest recommended response inside the normal HaveAPI envelope:

```json
{
  "snapshots": [
    {"id": 12, "dataset_id": 4, "dataset_name": "1/child",
     "created_at": "2026-12-09T12:45:32Z", "label": "Before update"}
  ],
  "_meta": {"manifest_digest": "v3:<sha256>", "plans_to_disable": 2}
}
```

The IDs/values above are illustrative. No Custom, per-row digest, raw snapshot
name, duplicate dataset array or public physical topology is needed. IDs remain
stable logical identities/tooltips; display still uses the owning date formatter.
The existing supported DSL can declare this without a resource/model/framework:

```ruby
output(:hash_list, namespace: :snapshots) do
  integer :id
  integer :dataset_id
  string :dataset_name
  datetime :created_at, nullable: true
  string :label, nullable: true
end
meta(:global) do
  output do
    string :manifest_digest
    integer :plans_to_disable
  end
end
```

`Action#set_meta` supplies the two global values and `exec` returns the row list.
Evidence: server `action.rb:164–185,377–379,444–506`, `metadata.rb` and the existing
vpsAdmin `incident_policy_read_action.rb:10–31` already describe/set global
metadata alongside rows. Reuse that metadata mechanism, not its pagination.
The existing Go/Rust/TS generators support typed flat row lists. The specific Go
gap is `clients/go/template/action.go.erb:208–245`, which emits global output
metadata only under `action.blocking?`; the metadata model already exposes
`has_global_output?`. Fixing nonblocking described metadata emission/decoding and
testing it is a bounded Go-generator task, not a reason to reject the useful
shape or to make the action blocking. Exact remaining touched template branches
and generated diff belong to a future implementation package, not this proposal.
Rust/TS described scalar metadata and PHP `Response#getMeta` already support the
mechanism; actual regenerated client/consumer checks would still be required.

An empty snapshot list is valid, including with nonzero plans_to_disable. It
means no snapshots to remove, not no selected datasets or no plan effect. The UI
would deliberately stop enumerating empty dataset names and individual plan
assignments; root/recursive scope and the total plan effect remain explicit.
No second request/association fetch reconstructs scope. All selected empty
datasets, plan identities, hidden histories/memberships/origins and snapshot rows
stay in the private digest input and locked recheck. Retain all-history logical
dedup/order, one read-only repeatable-read preview, admin-only authorization,
options/defaults, two stages, CSRF/normal feedback and live data preservation.
Missing metadata, malformed/incomplete rows, stale request context or unknown
digest prefix fail closed; no submitted ID list becomes deletion authority.

A chosen wire change requires a new review digest domain (illustrated as v3),
clearing old v2 saved reviews, API/PHP/React adaptation, the small Go-generator
fix plus normal exact-source export/all-client synchronization, focused empty-
list/plan-effect/metadata/complete-list and private-drift checks, independent
review and controlled preview refresh. No broad nested-schema work is needed.
Current `71`/`b61` evidence and existing registry-release limitation retain their
actual attribution. Root owns the user decision; no such work is released here.

## Prior assessment: schemaful nested preview (question only, 2026-12-10)

The recommendation below assumed retaining the multi-array shape and is
superseded by the simpler list proposal above. Its DSL/client limitations remain
valid evidence; they do not make that old shape mandatory.

**Recommendation: keep the Dataset preview action and its single complete
response. A genuinely typed nested manifest would improve documentation and
generated clients, but the currently pinned HaveAPI does not express it. Do not
replace it with persistent or paginated resources merely to obtain types.** This
is a design assessment, not an implementation release; all `71f82858`/`b61`
sources, services, guests, roots and data remain frozen. No export or generation
was run. The existing SDK registry-release blocker remains separate.

At API `71f82858a7b34453ddb84231230069f356518b51`,
`api/lib/vpsadmin/api/resources/dataset.rb:503` already uses schemaful
`output(:hash)` with Integer `manifest_version` and String `manifest_digest`;
only `manifest` is opaque Custom. Package lock/gemset pin HaveAPI server and
generators `0.32.2`. Inspection used the matching installed source under
`vpsadmin/api/.gems/ruby/3.4.0/gems/`; this is static source/declared-dependency
evidence, not a fresh loaded-runtime receipt. The PHP client is separately
versioned and must not be used to infer the Ruby server version.

| Option | Actual support and consequence | Recommendation |
| --- | --- | --- |
| Current hash + Custom manifest | One coherent nested result; PHP/React validate its complete public v2 shape themselves. Schema cannot describe its inner fields. | Smallest conventional choice on the current stack. |
| Flatten scalars into declared output; retain Custom dataset/snapshot arrays | Supported, improves discovery/types for options and counts, but the important row arrays remain opaque. Changes the wire contract for limited benefit. | Possible, not worth a protocol change alone. |
| Transient resource or flat `hash_list` action | No database model is required for a HaveAPI resource. Typed flat rows work; a resource reference is one association, not a nested typed array. Separate lists lose one-response consistency; combining snapshot and empty-dataset rows needs a special mixed-row encoding. | Neither pagination nor a mixed-row workaround is cleaner here. |
| Typed nested object/list parameters | Would preserve the natural version/digest + root/options/datasets/snapshots/counts shape with described row fields. No such DSL/types are present in the pinned server/generators. | A separate, explicitly chosen HaveAPI/client change if this benefit warrants cross-project scope. |

Supported partial flattening would look like this inside the existing action
(illustration only, not a selected replacement):

```ruby
output(:hash) do
  integer :manifest_version
  string :manifest_digest
  integer :root_dataset_id
  bool :recursive
  bool :disable_plans
  integer :dataset_count
  integer :snapshot_count
  integer :plans_to_disable
  custom :datasets
  custom :snapshots
end
```

Evidence boundary: server `lib/haveapi/params.rb:131–222` defines scalars,
`resource`/`references` and Custom; hash/hash_list are whole-action layouts, not
typed nested parameters. `parameters/resource.rb:15–105` expects associated
Show/Index actions and describes resource/value/choices references.
`model_adapter.rb:23–25` permits hash-backed, model-free output;
`action.rb:444–505` serializes the four flat layouts. There is no `resource_list`
parameter DSL. Calling `param` with an arbitrary Ruby Hash/Array type would not
provide nested field metadata or generator support.

Comparable vpsAdmin source: `resources/debug.rb:6–32` returns a typed, transient
read-only `hash_list` without a model; `ip_release_campaign.rb:137–179` previews
existing IpAddress rows through paginated Index; requests-plugin
`resources/registration.rb:78–98` previews an existing persisted request. Neither
preview is a precedent for one complete multi-collection review manifest.

Client/export consequences are concrete: TypeScript `ir.rb:3–4,121–163` and
Rust `ir.rb` accept scalars/Resource/Custom plus the four layouts, not nested
object/list descriptors. TypeScript `emitter.rb:121–128` emits Custom output as
`unknown`; Rust `model.rb:14–20` uses `serde_json::Value`. Go
`parameter.rb:19–26` plus `input_output.rb:39–41` omit unhandled Custom fields;
`parameters/typed.rb` supports only scalar types. PHP
`webui/vendor/haveapi/client/src/Client.php:350–358` returns Response for hash
layouts and ResourceInstance/List only for object layouts; `Response.php:46–60`
unwraps data without a nested manifest schema. Merely renaming a resource or
changing a layout does not generate typed nested rows. The exporter preserves
declared metadata (`tools/api-schema-export/snapshot.rb`), not inferred structure
from an example response. Full schemaful support therefore needs server
description/serialization, export compatibility, generator/runtime and consumer
work, rather than a declaration-only API patch.

C's precise client clarification binds the maintained generator/runtime source
to HaveAPI `1ef9b204ba45bb261d3334be5c555cc1856b713b`, client heads Go `bc8e3c3`,
Rust `313ae639`, TypeScript `18d58b97`; these are the authoritative existing
client inputs, distinct from inspecting installed gem `0.32.2` sources. Typed
flat output rows are emitted by Go `clients/go/template/action.go.erb:195–245`,
Rust `generator.rb:277–280` and TypeScript `Emitter#action_declarations:163–185`.
They need neither persistence nor pagination. However, the current Go template
exposes global output metadata only for blocking actions: moving the digest,
options/counts into metadata on this nonblocking preview would lose generated
Go header access. Do not make preview blocking to work around that. Resource
outputs are also not uniform nested DTOs: Go resolves a target Show output,
TypeScript emits a partial id/label record and Rust a JSON-map Association.
PHP `0.32.0` (Composer source `d0d51d09ada7beb863d2cd726ca446504312579a`)
`ResourceInstance#__get` may lazily fetch an unresolved association. Preserve
the original reviewed snapshot rather than following such a reference for data.
Typed generated output is still conservative/optional; strict completeness,
version/count/reference and digest validation remains necessary.

Any chosen successor must retain admin-only nonblocking POST and zero preview
mutation/persistence; `remove_snapshots.rb:15–23` takes one read-only repeatable-
read snapshot. Retain all selected datasets including empty ones, all unique
logical snapshots including backup-only histories, stable IDs, explicit options,
counts and opaque digest. `snapshot_removal_manifest.rb:11–14` binds private
physical inventory plus public projection; submission reloads/locks and verifies
it before effects. Types never make public rows deletion authority or expose
topology. Do not fetch associations later to complete the displayed review.

If the user chooses typed nested support, first settle its finite supported
field/array/nullability contract and exact generator feasibility; no speculative
general schema framework is selected here. A changed wire projection needs a
new review version/digest domain and coordinated PHP/React reset/refresh; a
schema-only change preserving exact wire/canonical bytes requires evidence before
retaining v2. Follow `docs/api-schema-export.md`: final clean API export, affected
Go/Rust/TypeScript synchronization and PHP decoding checks, strict complete-shape
and hidden-drift tests, independent review and controlled preview refresh.
Current `71` CI/storage and `b61` UI evidence remains attributed to those inputs;
unchanged internals may be reused after impact assessment, never relabelled as
success for a new protocol. Preserve retained operation readers/roots and fixtures
on recovery. Root/lead owns the user's choice and any future package release.

## S presentation revision: dates, tooltips and action rows (2026-12-10)

**Sufficient brief; B and D released under the lead's current package.** This
supersedes only earlier presentation requirements for this removal flow. B owns
PHP in the isolated same-session `vpsadmin-simplification` worktree; D owns React
in `vpsadmin-webui`. Primary `7e069` is frozen. Live API/PHP `ad4` and React `43d8`
remain running until a separately coordinated refresh. No backend, public v2,
SDK, BFF, fixture, dependency or physical-test change belongs to this package.
The two supplied screenshots were read in place; do not copy them into Git.

**Table and scope.** Use one three-column table: Dataset / Snapshot / Label.
Snapshot displays `created_at`, not raw `name`. PHP's existing
`dataset_snapshot_list` in `webui/forms/dataset.forms.php:552` uses
`tolocaltz(created_at, 'Y-m-d H:i')` under Date and time; reuse that exact
format/timezone convention. React reuses `formatDateTime(created_at)` from its
ordinary `DatasetSnapshotsPage`; that existing page distinguishes raw Name from
Created, so do not claim its current raw-name table is already timestamp-first.
The requested removal table deliberately uses the date as snapshot identity.
Omit raw Name and duplicate Created columns. If raw names are subsequently
requested, the column must be called Name, never Snapshot. Null dates and labels
use the owning UI's ordinary unavailable marker, never an invented epoch/date.
Keep distinct rows even when formatted dates coincide, existing server ordering,
all logical snapshots including backup-only history, and each row's full dataset
name, including descendants. IDs remain the internal join/key/request identity.

Move dataset/snapshot IDs to native `title` tooltips on their corresponding
displayed dataset name/timestamp. Apply this to the table, selected-dataset scope
and final root label; no visible `(#ID)` suffix or ID column in this flow.
Escape all labels and title attributes; PHP may build only these controlled
escaped spans, not weaken generic output escaping. Preserve numeric dataset
names as names. Retain the selected dataset names, including empty datasets, as
scope information with ID tooltips. Remove dataset totals from both review and
final deletion summaries. Report only the logical snapshot count as snapshots
to remove; plan-assignment effects may remain separately and accurately stated.
Keep explicit preservation of datasets/files, irreversible deletion, possible
partial failure and the keep-plans/new-backup warning. Public `counts.datasets`
and the complete manifest still validate internally and remain unchanged.

**Actions.** PHP review: Change options and Continue in one existing table
cell/row, both with normal `.button` styling (`XTemplate::html_submit` establishes
that convention). Final: Change options, Back to review, destructive submit in
one cell/row. Keep each submit name/value, hidden fields, phase, nonce, CSRF and
digest check; only Change options/Back use `formnovalidate`. Use `form_out_raw`
when rendering the row explicitly so `form_out` does not append another row.
No global template/CSS changes or duplicate button IDs.

React review: secondary Change options beside Continue in one action group.
Final: secondary Change options, secondary Back to review, danger submit in one
footer group. Retain `ConfirmDialog` and its pending Escape/overlay protection.
Its footer currently has two fixed buttons; add only one optional secondary
footer action, supplied by this feature and absent by default. Render it in the
existing footer alongside cancel/confirm, apply the existing pending/cancel
disabled guard, and use existing `cancelLabel` for Back to review. D owns this
small `ConfirmDialog`/test change; unchanged consumers retain the two-button
default. No new dialog framework or copied pending-overlay mechanism. Keep
normal button sizing/spacing and one logical row at ordinary desktop widths;
allow normal responsive wrapping within that same group rather than clipping
controls or placing each in a separate block.

Change options clears the preview and both confirmation stages while retaining
the selected option values. Back to review (React also Escape/backdrop dismissal)
preserves the reviewed preview/options/digest but clears acknowledgement, so
Continue requires acknowledgement again. No navigation action submits removal.
Pending submission blocks these exits and duplicate submission. Preserve current
admin/capability gates, default recursive=false/disable_plans=true, context/options
invalidation, v1 rejection, strict v2 validation, stale/uncertain handling, normal
perex/task feedback and safe return. No persisted-state/schema/auth change or
automatic replay; the existing two deliberate confirmation stages remain.

**Files and checks.** B: feature helper `webui/lib/dataset_snapshot_removal.lib.php`,
its `DatasetSnapshotRemovalTest.php`, owning finite
`storage-backup-export.spec.cjs` assertions, affected gettext and PHP feature guide.
D: `DatasetSnapshotRemoval{,Review}.tsx`, focused tests/browser spec, the small
`ConfirmDialog` extension/tests, snapshotRemoval EN/CS blocks and directly affected
REQ-048/workflow/work-log prose. No parser/adapter/export regeneration. Lead
finalizes changed EN/CS copy before commits; owners retain exact terminology
sources and normal locale/hook checks. No overlapping repository/index ownership.

Run the existing focused PHP regression and React component/type/locale checks;
exercise the actual finite removal browser scenario in each UI. Cover formatted
date (including null), tooltip-only IDs and escaping, no dataset deletion count,
both action rows, Back/Change/reset and zero mutation on navigation, existing
default/recursive/keep-plan/empty/member cases and normal rejection feedback.
React's shared-dialog tests must retain the default two-button and pending
Escape/backdrop behavior. Capture current review/final in EN/CS at desktop and
narrow width, reusing the existing fixture scenario; no duplicated options-only
screenshots or full unrelated browser/physical suite. Independent affected review
follows committed quick-pass changes and precedes controlled refresh. Required
CI selection remains its existing separate policy obligation, not a reason to
run a standalone physical test for this presentation change.

**KB and refresh.** Retained S assessment (`A-backend-evidence.md` documentation
section) found this admin-only removal flow outside member capture journeys.
Current canonical KB contract `873758fd6aec0c03f50a94600e0ceab97946f255` still binds
member backup-list/restore/export captures, not this removal review/final flow.
No existing member route, shared PHP style/navigation, API claim or capture changes;
React's optional footer leaves other consumers unchanged. Thus no KB source/pin,
capture regeneration or production write is selected. Owners update only affected
feature prose and report any contrary binding found in their final diff.

Both UI revisions consume the same v2 API and unchanged stored-state contract;
no coupled API migration is needed. After review, A/B coordinate primary PHP
promotion because the mount exposes edits immediately; E owns the ordinary
services refresh needed for packaged React, preserving actual source/pair receipts,
fresh admission, original roots, fixtures and credentials. No node/OS update,
stop/reset or manual reseed. Previously accepted ordinary activation upserts keep
their preservation/readback requirements. Use current v2-capable rooted sources
for rollback; do not downgrade retained operation readers. Final live acceptance
is a fresh real preview through final then Back/Cancel in both UIs with zero
removal, and focused visual/readiness proof. This brief itself launches no checks,
builds, evaluations or runtime actions.

## S: public snapshot preview simplification (2026-12-09)

**Sufficient source brief; lead accepted the direction and owns package release.**
This section supersedes the older public physical-manifest schema, UI inventory
and confirmation wording below. Internal deletion scope and safeguards remain
unchanged. The user now requires one logical snapshot table with each snapshot's
dataset, without branches, trees, copies, pools, locations or other storage
topology in these feature APIs or UIs. This does not change unrelated storage
APIs or remove necessary internal maintenance/recovery documentation.

Inspected source: vpsAdmin primary `688a8055acc62b7a4778d1e25499fcf12925280d`
(runtime API `f9081332fe8cdaf52af234faa0276e966beea4af`, product-equivalent
published source); React `8c3ac81ef9f4fcbaec9c9dfd3f611d2c0ffb5f09`.
Key source paths are `api/lib/vpsadmin/api/operations/dataset/{remove_snapshots,
snapshot_removal_manifest}.rb`, `api/lib/vpsadmin/api/resources/dataset.rb`,
`api/models/transaction_chains/dataset/remove_snapshots.rb`, PHP
`webui/lib/dataset_snapshot_removal.lib.php`, and React
`src/lib/api/datasetSnapshotRemovalManifest.ts` and
`src/pages/app/datasets/DatasetSnapshotRemoval{,Review}.tsx`.
The current builder exports its physical inventory directly; the change is a
public projection of that authoritative inventory, not a smaller deletion scope.

### S verification addendum: default 433654d dependency refresh

This bounded addendum covers only default
`e2695108ef76208eb40a149d742ef1e07a5840f0` to
`433654d5a0bebb0a34fad695307415a54c19828d`. A inspected the complete two-commit,
16-path, +48/-48 delta retained in `.s-preview-api/promotion-default-delta.diff`;
architect read that delta and relevant existing consumer/verification recipes.
It updates packaged API Faraday 2.15.1→2.16.0, Puma 8.1.4→8.2.0,
net-imap 0.6.8→0.6.9 and mime-types-data 3.2026.1202→3.2026.1209;
other Ruby package locks/gemsets include REXML 3.4.6→3.4.7. PHP Guzzle changes
7.17.4→7.17.5 in Composer lock and generated package source/hash. No product,
API declaration, fixture/helper, workflow or flake-source change is in this
delta. No new node/OS qualification or physical calibration is selected here.

A owns the isolated rebase, normal hooks, three owning commits and feature
equivalence. Record final clean base/head, preserved feature blobs and actual
dependencies before checks; old heads remain attributed to their original runs.
Primary source promotion, publication and E's graph/update remain separately
released. This addendum permits no architect execution or new verification tool.

**One focused A batch is sufficient before promotion.** Repeat the existing
10 API examples: actual v2 preview/description/rejection/stale captures, safe
missing-model/v1 errors, read-only repeatable-read/current reads and concurrency.
Run the existing 18-case snapshot-removal PHP regression and four-capture real
HaveAPI decoding/parity, plus the small existing
`webui/tests/Regression/OAuthCallbackErrorHandlingTest.php` for safe generic
callback failure feedback. Retain the already prepared selector/inventory check
in the same batch. Expected cost is approximately the prior 126-second batch
plus ordinary dependency preparation and the small callback regression, not a
new full API/PHP/browser campaign. A records actual duration/results and stops
on a concrete failure rather than adding speculative suites.

Use ordinary locked project `composer install --no-interaction --prefer-dist`
in the isolated candidate before PHP checks; the WebUI Nix shell does not install
the project vendor tree. A observed old vendor Guzzle7.17.4 despite new lock7.17.5.
Record installed versions/paths for Guzzle, HaveAPI and PHPUnit, and the final
Composer lock identity. For Ruby, capture effective Bundler lock, activated
`Gem.loaded_specs` versions/paths and actually required features. The API dev
shell uses `api/Gemfile`, not `packages/api/Gemfile.lock`. Its current dev lock
SHA256 `4741f3d93c72c528d89be3217c2763313bc2d0e6dc96a7d242b17b5581fb4a59`
equals old batch78699's lock: it lists Puma8.2.0/Faraday2.16.0 already, but
net-imap0.6.8 rather than packaged433's0.6.9. Do not silently rewrite that lock
to claim package parity or call a listed-but-unloaded gem executed. Full package
dependency identity and actual startup belong to E's final services closure.
The focused removal cases do not qualify IMAP, MIME or console-router behavior.

**Actual transport boundary:** `.s-b-php/actual-fixture-parity.php` uses the real
HaveAPI Action/Response parser but overrides `directCall` via
`DatasetSnapshotRemovalTest::client()` and returns supplied JSON as HTTP200,
including error envelopes. It proves decoding/rendering/controller/reset, not
network dispatch, HTTP-status conversion, connection errors or Puma serving.
Rack request examples likewise do not start a Puma listener.

Relevant existing HaveAPI0.32.0 consumer source further narrows the dependency:
`Client.php:369-426,496-535` builds/sends ordinary action requests with Httpful;
`Client/Authentication/OAuth2.php:39-58,110-114` supplies Guzzle to League's
token exchange. The Guzzle patch therefore does not itself replace snapshot
action transport. The callback regression injects provider failures and checks
generic safe handling; it does not prove Guzzle HTTP error behavior. Retained
browser proof plus this narrow regression and fresh real OAuth is sufficient for
this dependency-only feature refresh: no feature-specific HTTP-status mapping
changed, and no new Guzzle non-2xx/connect-error guarantee is claimed. Do not add
a mock HTTP framework or rerun the whole storage browser script solely to cover
Guzzle; that script's snapshot HTTP422 path exercises Httpful. If preparation or
real OAuth reveals a transport failure, diagnose that exact path before choosing
an existing faithful HTTP fixture, rather than broadening preemptively.

**Reuse with exact limits:** A's78699 at1f55/e269 (10 API cases, four captures,
PHP18/134, parity, selector/inventory) remains old-source evidence; fresh captures
and loaded-input receipts establish the rebased source's coverage. B's68436 at
`b0e1be67ae967268152b5a767df6ed7a9b26fae9`/e269 passed the packaged finite four
browser journeys, 144 component tests and all12 inspected EN/CS desktop/mobile
originals. With A's equality proof for PHP/JS/templates/locales/browser fixtures
and relevant configuration, retain these as layout, state-machine, cardinality,
locale and confirmation evidence; they do not prove the 433 PHP package. Keep
the earlier PHP256/2125 and API60/4 risk coverage at their literal input scope.
No duplicate12 screenshots, full60/256/40 rerun or physical test follows merely
from the new SHA. Evidence links: [A](A-backend-evidence.md),
[B](S-B-PHP.md), [D](d-react-evidence.md).

React43d8 source/browser/CI and staged five-output package checks retain their
scope: the fixed3c nixpkgs pair has no API dependency. E must still match both
frontend/BFF derivation and output paths in the final services graph; API package
updates cannot be treated as a complete-cluster cache hit. Full feature review
at1f55/43d8 and the accepted narrow doc/matcher closures remain applicable when
A proves feature equivalence. Lead/reviewer own the final-head review disposition;
any needed follow-up is the actual dependency delta/equivalence and new evidence,
not an automatic full feature re-review. A substantive conflict resolution or
transport fix requires its own affected quick checks and review.

**Required real updated-cluster acceptance:** E records the selected services
closure and packaged dependency identities, exact applied proof and healthy
API/supervisor, retaining node/DNS descriptors and all fixtures/roots. B performs
a fresh normal PHP OAuth authorization-code login in an isolated review browser
context so Guzzle's token exchange is exercised, not merely a reused access
token; preserve other credentials/sessions/preferences. D verifies real React
OAuth/BFF against the updated API. Through actual HTTP, both UIs request v2
preview, show the complete logical root/recursive/keep-plans inventory, reach
the distinct final confirmation, then cancel with zero removal calls. Check the
normal safe rejection feedback through a nonmutating preview error if available
in the existing readiness recipe; do not alter fixtures or manufacture a network
outage for it. Preserve intentional v1/v2 mismatch/fresh-review handling, and
compare fixture identities/history/GUIDs/hashes/plans before and after update.
This proves real HTTP/OAuth/PHP/React joining and safe cancellation, not storage
deletion or exhaustive network-failure handling. Failure/uncertainty retains the
ordinary pending-target recovery and compatible STI-class backend requirements.

Future required final-head CI selection/execution remains separate current-input
evidence. Earlier passing receipts are not inferred green at433, and this scoped
reuse brief does not waive repository checks or integration approval.

### S services projection: scheduling metadata boundary

E's requested services projection for promoted API/PHP
`ad4cac418db6697fd80d02cbf46359f337545da3` and React43d8 refused before producing
a usable services graph. The public unprojected diagnostic and normalized
comparison found exactly one difference: top-level `schedulingCost`, absent in
retained config and10 in requested config; VM layouts/resources/shares and all
other compared non-machine/non-label fields match. Evidence is retained in
`e-review-cluster/s-refresh-433-20261209/retained-layout-diff.json` and
`requested-config-diagnostic.json`. No activation or pending-state change followed.

Installed provider57l3 `flake.nix:71-138` excludes only `machines` and `labels`
from its top-level equality check. There is no established public skip-field
flag. Do not edit the applied envelope/build context, strip metadata from the
requested descriptor, or activate the unprojected diagnostic to evade that guard.

**Accepted lead source choice:** select the
original applied OS source `28f31fdb8af68ae522c246f1a333f37f33e94b58` through
the documented `vpsadminosWorktree` setting, naming an own registered clean
canonical OS worktree with its recorded branch checked out. The provider README
Runtime Updates and `lib/source_selection.rb:13-44` establish this interface;
`flake.nix:210` imports that source's `tests/make-test.nix`. Do not modify the
canonical staging ref, source code, applied records or another session's files.
This changes the declared future build input, not the running node selection.
Ordinary update preserves the recorded OS share and boot-host QEMU/virtiofs tools;
services projection retains other guests' applied descriptors. E owns one clean
registered retained-input worktree, backup of the cluster configuration, and
changing only its `vpsadminosWorktree` field. API/PHPad4 and React43d8 stay frozen.

The original source produced the retained configuration without schedulingCost,
so one ordinary projected evaluation with that selected source is the bounded
compatibility check. Success is not yet established; any new differing field
stops the attempt for an exact report. If it passes, E owns the actual graph,
pair comparison, admission and rooted preparation. E must capture actual
selected sources, pass the unchanged layout guard, compare final React pair
derivations/outputs, verify services compatibility and perform fresh admission
before the already scoped ordinary update. All package/runtime receipts remain
bound to their real inputs; this route does not relabel0131 evidence as28f or
require a node update/kernel investigation. Lead retains the activation driver
and recovery scope; this preparation release grants no OS/node activation.

The unselected current0131 alternative
requires a narrow provider source fix: classify schedulingCost as scheduling
metadata outside topology equality, retain its valid requested value, and test
metadata-only acceptance alongside genuine layout-change refusals. That needs
separate implementation/review/tooling delivery authority; it is not released
by this diagnosis. No new framework, private helper or metadata repair is proposed.

### S physical test correction: v2 public contract and private oracle

**Sufficient source brief for A's released two-file correction.** Exact ad4 CI
`48412662091/attempt1` reached three previews and zero `remove_snapshots` calls;
the physical parent failed its five examples on the stale v1 helper while the
other39 required IDs passed. This is a test-consumer defect, not evidence that
physical purge passed or failed. Preserve the original causal logs/qualification
limits; no successful new aggregate is inferred.

A edits only the isolated candidate's
`tests/suite/storage/dataset-snapshot-removal-common.nix` and
`tests/suite/storage/dataset-snapshot-removal.nix`. Primary/ad4 and runtime remain
held. Change the shared preview validator to version2 and `v2:` plus64 lowercase
hex, asserting the exact complete public key sets/types/order/references/counts
specified in S above: root/options/datasets/snapshots/counts; dataset
id/full_name/plan_count; snapshot id/dataset_id/name/label/created_at; counts
datasets/snapshots/plans_to_disable. Assert no action-state receipt on preview,
logical-ID dedup across histories, selected root/options and empty datasets.
Never restore private topology to the API or weaken completeness to make this
consumer pass.

Replace the old `expect_removal_order(chain_id, preview)` public-topology oracle
with an independent private fixture DB graph captured **before queueing** the
removal whose commands it checks. Reuse existing fixture inspection mechanisms
(`backup_topology_report`, `branch_entries_for_dip` and ordinary read-only model
queries) rather than the production inventory/order helpers. Determine selected
dataset/copy IDs from explicit fixture scope; include all relevant source and
backup copies, closed/non-head histories, empty structures, every membership
including shared SIP memberships, and every origin/dependent edge. Do not lose
memberships by keying nullable source membership IDs into one hash. Reject an
unresolved selected endpoint rather than silently dropping an edge.

Match captured physical identities/paths to the actual chain's destroy commands.
Require every expected source snapshot command after all backup destroy commands,
and each dependent branch teardown before destruction of its origin snapshot.
Check appropriate membership/branch/tree command identity and empty-structure
coverage, accounting for shared copies' last-membership destruction without
requiring a fictitious physical delete per logical row. The expected dependency
relation must not call or mirror production topological sorting. Private fixture
state is a test oracle only, never client-supplied removal authority. Capture
afresh when a later retry/removal's fixture state has changed.

For `disable_plans:false`, replace public `plans[].action` expectations with
public `plans_to_disable == 0`, existing before/after DB plan membership identity
equality and action/job identity/definition equality. Keep retained-job execution
proof. Preserve all existing full-then-incremental transfer, shared/branched
history, closed-pool, partial-failure/hold/retry, stale-review/cached-job, recursive
scope, live data/property/identity and unrelated-history assertions. No product,
API/schema/client/UI/dependency change, new test framework or weakened VM resource
declaration belongs to this correction.

A's cheap preflight loads the **actual edited helper** with actual v2 response
fixtures and finite manually authored private graph/command inputs, without VM
or live API. Valid ordering must pass; swapped source/backup order, dependent
after-origin, missing endpoint/command and lost shared/empty structure must fail
the corresponding oracle assertions. This qualifies the handwritten safety
oracle's boundary, not real storage effects. Run syntax and normal hooks, fold
the fix into the owning storage commit and supply exact source/history/evidence.
Affected independent review of the completed committed oracle follows quick
checks and precedes physical execution. Do not repeat broad unchanged API/PHP or
visual suites for this test-only change.

One corrected existing five-example physical parent remains required after that
review; preserve its sequential examples and native result accounting. Expected
cost is20–30minutes including preparation (failed parent1233s, roughly1027s setup).
No local fit is established: declared24GiB RAM/shm and16CPU plus ordinary8GiB
reserve already exceed the reported approximately28GB free shm, before complete
outstanding demand. Keep the review cluster running; no RSS-based admission,
reserve/resource reduction, stop/reset or assertion reduction. Remote transport
selection/qualification is independent of this sufficient source release; no
local run is authorized by this brief.

**Verification route: one ordinary remote CI run after correction and review.**
The existing `.github/workflows/ci.yml` exposes only dispatch `mode=auto|full`
and `stop_on_failure`; it has no test/filter input. Push selects `auto`, computes
the cumulative diff from the newest compatible qualifying ancestor and supplies
the generated filter to the self-hosted native runner:
`test --state-dir "$TEST_RUNNER_STATE_DIR" -f --jobs auto --filter "$SELECTION_FILTER"`.
An exact native `storage/dataset-snapshot-removal` selection can run all five
examples, but there is no narrow remote dispatch for it in the current workflow.
Do not add a workflow, override the generated filter or start a separate local
parent before the required remote run.

The retained ad4 selection receipt binds baseline
`e2695108ef76208eb40a149d742ef1e07a5840f0`, run `48359708017/attempt1`, policy epoch2,
to ad4's 40 required script IDs and local prerequisites
`inventory`, `mock-component`, `selector`, `workflow`
(`.ci-a-48412662091/selection/{baseline,selection,selection-context}.json`).
Failed ad4 is not a qualifying baseline. `tools/ci_qualification.rb`
`baseline_valid?` requires a successful run and complete qualified receipt;
`tests/README.md` permits whole successful prerequisite-job reuse within the
same run, not individual-case resumption or importing another run's results.
The failed native job is not such a successful prerequisite, and its old source
cannot contain this correction. The 39 passing scripts remain valid evidence
at ad4; they cannot be combined with a standalone corrected parent to qualify
the new head.

A prepares the final two-file correction, cheap actual-helper checks, normal
hooks, owning-commit fold and review packet. After affected independent review,
the existing authorized feature-branch publication requests one ordinary push
run at that exact final head. Lead owns route acceptance and exact-run observation;
do not dispatch an additional `auto` or `full` run alongside it. Expect cumulative
40 if the relevant baseline/selection remains unchanged, with the corrected
five-example physical parent executed once among them. This is a qualification
obligation, not a request to repeat unrelated tests for confidence. The new
selection receipt determines the actual baseline, IDs and local checks; no
fresh selector or remote lookup was run for this assessment. If no compatible
baseline is available, stop at that reported gap: the documented explicit full
bootstrap requires a separate lead disposition, not an invented diff base.

The physical parent's estimated20–30minutes is not the whole CI duration; queue,
preparation and other selected parents add work. Native remote admission and
actual runner capacity remain execution-time requirements; local no-fit does
not establish remote fit. Preserve default resources/reserves and the running
review cluster. Completion needs exact run/attempt/head, successful local
prerequisites, all selected native IDs including all five physical examples,
captured evaluated inputs and a successful final qualification receipt.
Independent component workflows retain their own required statuses. This
read-only route assessment performed no evaluation, build, test, dispatch or
runtime change.

### S public contract and private authority

Keep the two action names/routes, HaveAPI envelope, scalar output declarations
and `Custom manifest`. Keep admin-only authorization and inputs
`recursive:false`, `disable_plans:true`; removal requires `manifest_digest`.
Preview returns `manifest_version:2`, `manifest_digest:"v2:<64 lowercase hex>"`
and exactly this public `manifest` shape. No v1 compatibility parser or fallback.

| Object | Required fields |
| --- | --- |
| manifest | `root_dataset_id`, `options`, `datasets`, `snapshots`, `counts` |
| options | `recursive:boolean`, `disable_plans:boolean` |
| datasets row | `id:positive integer`, `full_name:string`, `plan_count:nonnegative integer` |
| snapshots row | `id:positive integer`, `dataset_id:positive integer`, `name:string`, `label:string/null`, `created_at:UTC ISO-8601 string/null` |
| counts | `datasets:nonnegative integer`, `snapshots:nonnegative integer`, `plans_to_disable:nonnegative integer` |

These are existing logical Snapshot fields: `Snapshot.id`, `dataset_id`, `name`,
`label` and `created_at`. Use the existing record timestamp meaning; do not invent
physical creation precision, sizes or reclaimable-byte estimates. Dataset
`full_name` identifies the logical hierarchy, not a storage filesystem path.
`plan_count` counts that dataset's source plan assignments; the total to disable
is their sum when `disable_plans` is true, otherwise zero. It does not count
distinct shared plan definitions and does not expose their internal membership
IDs. Show effects as dataset plan assignments, not deletion of shared definitions.

Derive snapshot rows from **all** validated `scope.all_snapshots`, including
backup-only occurrences in old/closed/non-head histories, and deduplicate by
logical `Snapshot.id`. Take dataset association from the actual Snapshot record.
Do not deduplicate by name, timestamp or label; distinct IDs remain distinct even
when names match. Sort datasets by ID and snapshots by `[dataset_id,id]`.
Every snapshot resolves to one selected dataset, root is present, datasets are
unique, and counts equal complete array lengths. Retain selected datasets with
no snapshots so scope and plan effects remain visible. Missing/inconsistent
storage still rejects preparation; it is never filtered from the list.

Public serialization is an explicit allowlist at every level. Omit all old
`copies`, `snapshot_locations`, `trees`, `branches`, physical identifiers/paths,
node/pool/location/role fields, origins, history IDs, owner IDs and plan membership
objects, including counts of internal structures. Clients validate v2, exact
public key sets/types, unique IDs, dataset references, counts and option/root
equality. They must not filter invalid rows into apparent success. A single full
response remains required; local table pagination may expose every received row
without changing the submitted scope.

Keep the old full physical inventory/effects builder private, along with all
scope/ownership/availability/clone/download/reference/automation validation.
Compute the digest from canonical compact JSON of
`{manifest_version:2, inventory:<complete private inventory>, manifest:<public projection>}`,
using existing sorted-key/ordered-array canonicalization and SHA-256. Neither
private inventory nor its independently usable components are response fields.
Under acquired locks, recompute this same full authority before any plan edit or
deletion. A hidden-only copy/tree/branch/membership/origin/plan change must stale
the review even if the public snapshot table is unchanged. Dataset labels and
options are bound too. Clients treat the digest as opaque and submit no chosen
snapshot IDs or reconstructed authority. Snapshot/structure deletion, source-last
ordering, live-data/DIP-shell preservation and partial-failure/retry semantics
remain unchanged.

Keep ordinary successful removal output empty with its action-state receipt;
do not add deleted-location details. Keep top-level
`errors.manifest_digest:["stale_preview"]` for stale, missing-format or old-version
review rejection as appropriate to the existing required-input handling, with no
queued work. Expected preparation/lock rejection in these two actions must use
small action-local localized public wording without raw topology identifiers or
model names. Preserve detailed reasons through existing internal diagnostics;
do not rewrite global errors, unrelated Dataset actions or the ActionState
protocol. Existing ActionState exposes the chain label/progress/status, not the
private inventory. A verifies actual rejection paths, including inherited guards
and ResourceLocked, rather than only testing the happy preview. UI feedback must
not promise automatic retry or completed deletion after mere task acceptance.

### S UI and text

Keep the existing plan-adjacent entry/options, admin/capability gating and normal
feedback. Render **one snapshot table** across all selected datasets, with
columns Dataset, Snapshot, Label and Created. Dataset displays `full_name` and
ID; Snapshot displays its name and ID. IDs disambiguate equal names. Use existing
date/empty-value formatting and escaping. Keep the same table accessible on
small screens using the owning table's normal overflow behavior; no per-copy
cards, topology sections, second location table or hidden technical tooltip.
A short scope/plan summary includes empty selected datasets and assignment
effects; it is not another topology table.

Preserve two deliberate stages while removing repeated technical explanation:
review the complete table, check one initially unchecked acknowledgement, then
Continue; a distinct final confirmation gives snapshot/dataset totals, plan
effect and an explicit destructive submit. PHP may use its final named submit
`confirm=1` instead of a redundant second checkbox; its saved final stage and
one-use CSRF remain mandatory. React uses its existing ConfirmDialog. No typed
phrase or extra confirmation layer. Cancel/back and changed context/options
reset acknowledgement as before. Final copy states permanent snapshot deletion,
preserved live files, and possible partial deletion on failure; unchecked plan
disablement warns that schedules may recreate snapshots and the next backup can
take longer. No branch/tree/pool/source-copy vocabulary in this feature's entry,
help, table, confirmations, success/rejection text or action descriptions.

PHP keeps normal perex, notify_user and sanitized return navigation. React keeps
ordinary task tracking, durable local mutation locks and uncertainty handling.
Unknown outcomes are not automatic resubmission. Refresh/stale errors clear both
confirmations and require a new authoritative preview. Preserve authentication,
user preferences and unrelated session state.

Owners draft matching EN/CS strings in their existing feature catalogs; lead
performs the final writing pass. Update API description/locales and public
contract portions of `docs/storage/remove-snapshots.md`, PHP
`docs/webui-backup-cleanup.md`, React feature/workflow/API/requirement/work-log
documentation and actual examples/fixtures. Keep internal storage teardown,
reference ordering, rollback/STI and recovery sections accurately technical and
clearly separate. Do not globally replace branch/tree words or rewrite unrelated
DisableBackups documentation. This remains an admin-only surface; the existing
member KB capture routes/role do not exercise it. Reconfirm that bounded impact
against current affected paths; no KB branch/pin/publication or production probe
is required absent a relevant contract change.

### S ownership, compatibility and update boundary

A/B use only the registered isolated candidate
`worktrees/2026-11-26-snapshot-removal-plan/vpsadmin-simplification`, initial head
`688a8055acc62b7a4778d1e25499fcf12925280d`, with active hooks. A owns API/source,
B PHP; disjoint edits proceed after lead release. A takes the first short index
and commit window, explicitly returning it before B's window. No primary PHP
product edits/checkouts or live mutation during implementation. D edits its own
React source; running packaged8c and current SDK archive remain frozen until a
justified rebuilt pair is selected. Lead owns source promotion and runtime release.

This incompatible preview shape is still an unmerged feature: replace it once,
do not add a dual-schema bridge. At every PHP request, validate saved preview
version/digest/shape **before rendering, continuing or submitting**; discard v1
feature review state using normal refresh feedback, leaving login/preferences
intact. New PHP against old API rejects v1 preview safely. New API rejects old v1
digests; old loaded React must fail safely and request refresh. Retained old
client/server combinations need no transparent operation during the update.

The lead accepts a short coordinated development-preview interruption after
committed/quick-checked/reviewed candidates and ordinary preparation. Public
`update <slug> services` retains the fixed primary source mount; it cannot
atomically retarget the isolated candidate. E/A plan final source promotion to
the existing mount and ordinary services activation; inform the user to refresh
old reviews. Do not claim no human browser is open, zero downtime or atomicity.
No global session revocation, new selector, server framework or stop/reset.
Normal activation's declared seed/OAuth upserts are permitted, with fixed
credentials and preservation/readback; no separate manual reseed or skip-seed
patch. Preserve fixtures, history, plans, roots, credentials, service/process
ownership, other guest descriptors and the existing applied recovery contract.
On failure reconcile the ordinary pending target; do not repair metadata or
reset. Retain old rooted outputs/source for a coherent paired rollback if needed;
all old review digests must still be discarded. Exact promotion/build/update
preparation belongs to E/A and does not block independent source implementation.

### S packages and sufficient checks

| Owner | Deliverable / file boundary | Dependency and acceptance |
| --- | --- | --- |
| A implementer0 | Candidate API manifest/operation/actions, EN/CS API catalogs, focused API/model specs and serialized preview/description/error fixtures, storage contract docs; integration consumer adjustments if required | This v2 contract. Explicit public allowlist, complete logical dedup, full private digest, safe action errors, v1 rejection, no internal deletion/locking regression. Supplies exact fixture and declared-contract assessment early. |
| B implementer1 | Candidate PHP helper/forms/controller only where needed, regression/mock browser fixtures/tests, gettext EN/CS and PHP cleanup docs | Saved contract; A fixture for final parity. One table, two guarded stages, v1 session clear-before-render/submit, defaults/stale/uncertainty/normal outcome preserved. A then B index windows. |
| C implementer2 | Existing Go/Rust/TS clients' contract assessment/evidence and only justified generated/docs/archive changes | Inspect final A actual declarations/dynamic metadata. Custom inner shape/value change alone is not generator proof. If declaration-neutral, stop before export/regeneration and prove genuine existing archive reuse; if declared change, run normal exact-source export/sync workflow. No release/version bump by implication. |
| D implementer3 | React manifest type/parser/tests, dataset adapter only if needed, removal/review components/tests, serialized fixtures/e2e, feature EN/CS blocks, relevant docs/requirements/work log; actual frontend/BFF package pair | Public v2 shape and A fixture; C dependency disposition. One logical table, guarded stages, safe old-client/server mismatch, no topology fields/copy in product flow. Preserve genuine SDK provenance and matching development package metadata. |
| E implementer4 | Existing-cluster update/readiness and fixture preservation evidence | Final clean A+B/D inputs, C disposition, affected review, lead update release and fresh admission. Ordinary services update only; compare pre/post fixture identities/counts/GUIDs/hashes/plans, credentials and applied sources; real API preview and both UIs through final confirmation then cancel. No removal or new fixture campaign. |

Quick evidence must include: actual API JSON exact allowed keys (not merely
hidden columns); duplicate physical memberships yielding one logical row; equal
snapshot names with distinct IDs remaining distinct; unique backup-history-only
snapshots; descendant labels/IDs and empty datasets; deterministic counts/order;
hidden-only topology/plan drift rejected before mutation; public rejection text
without technical topology; unchanged admin/defaults and ordinary task receipt.
Retain concurrency/current-read/clone/reference/source-preservation tests and
existing physical proof; do not replace them with projection-only assertions.

B/D cover valid/malformed/v1 previews, v1 persisted PHP state, duplicates/missing
dataset references/count mismatch, two confirmations, direct-final/replayed
submission, options reset, stale error, unknown outcome and zero mutation on
cancel. Use nearest existing PHPUnit/component and finite browser fixtures;
no new harness. Capture the implemented one-table review/final stage at desktop
and mobile in EN/CS. API mocks prove presentation, not storage deletion.

Run repository-required quick checks before final independent review of the
complete intended committed changes, then only applicable longer checks/CI.
Use the existing selector and source-impact assessment; unchanged physical
deletion evidence remains tied to its exact recorded source/input, never relabeled
as a new run. Minimal real acceptance is E's existing-cluster authoritative v2
preview (including descendant/retained-plan variants) plus PHP/React review and
cancel, proving payload omission and preserved fixtures. No destructive live
test is needed for this projection change. A supplies exact paired fixtures;
C supplies declaration/archive disposition; E supplies actual applied proof.
Remaining runtime preparation and final prose are owner tasks, not unresolved
public-interface decisions or reasons to hold independent A/B/D source work.

## Populated review cluster: execution brief (2026-12-09)

This is a sufficient deployment/fixture brief for lead release to implementer4
(E). It does not report a deployed cluster. E owns preparation, admission,
registered launch, fixture creation, readiness and recovery evidence in
[E-review-cluster.md](E-review-cluster.md). Architect owns this brief only;
implementer0 (A) owns rebased API/PHP, implementer2 (C) generated clients,
implementer3 (D) React and its frontend/BFF packaging. Lead owns acceptance,
execution release and user handoff. The lead accepted the affected final
source/history review without findings and released E's exact source export,
graph/preparation and conditional native build/startup, plus D's actual-provider
package/check batch. Fresh admission and source/provenance checks below still
apply; release is not a successful-build or running-cluster receipt. Preserve
existing session services and resources; the closed November recovery, remount and test-prebuild investigations
are not prerequisites or fallback procedures for this new work.

### Selected layout and sources

Use the installed public `vpsadmin-devcluster` provider, `dual` topology and
`bridge` networking. Keep its default React and DNS enablement. Services hosts
the real API, PHP, packaged React frontend and OAuth BFF; node1 hosts review
VPSes, node2 hosts two distinct backup pools. The two default DNS guests remain
part of the capacity calculation. This needs no storage topology, storage-profile
provisioner, extra Vite server or change to shared defaults. Two backup pools on
one node are two removal destinations, not independent failure domains.

The current public wrapper selects runtime
`/nix/store/xc7125sa9bspvylyhwk614gk6wf7srjh-dev-workspace-0.2.0` and provider
`/nix/store/7vmkhwkggaw4hkyc66smpzqamrfjvp1d-vpsfree-dev-workspace-tools-0.1.0`.
E's [actual selection and preparation receipt](E-review-cluster.md#first-exact-source-preparation-batch-2026-12-09)
records the change from the initially inspected scfd9wza/ixch23r5 packages and
byte equality of the relevant provider guide, startup script, flake, resource
definitions, native runner and source selector.
The provider's `share/vpsfree-dev-workspace/dev-clusters/vpsadmin/README.md`
owns initial setup, retained starts, React, source selection and recovery;
`nix/test.nix:2014–2116` defines the guest resources. The current runtime's
`docs/dev-sessions.md#temporary-services` owns registration. E must recheck the
selected package before execution if it changes.

At the initial preflight this session had no cluster directory, retained disks
or applied/maintenance selection. E subsequently initialized only its native
config/socket identity through the public config command, with the exact receipt
linked above. Preserve that owned preparation. A native `stopped` status alone
does not establish disk/state absence; reconcile any later effects before retry
rather than selecting fresh/reset.

The provider takes API/PHP from this session's `vpsadmin` worktree and React/BFF
from its `vpsadmin-webui` worktree. Freeze the final source tuple after the owners
finish their relevant changes; no concurrent edits to those inputs during build
and review. PHP is served through a live worktree-backed tree, while Ruby and
React changes require the ordinary services update. Record all optional source
inputs actually selected, the OS revision and lock graph. Without an owned OS
worktree, the provider selects canonical local `origin/staging`, not implicitly
the API's previous test-runner pin.

D's current source release is React
`8c3ac81ef9f4fcbaec9c9dfd3f611d2c0ffb5f09`, rebased onto
`ae58f7f3119c3223d1b9eafde3e243071a67a048`. Its genuine development SDK archive
has SHA-256 `f19547ab137b37f7ed765763644686616e3c1e2618be100493b1aa2426b83002`
from TypeScript source `18d58b97e48a87c7b9248e1efaddbf30dc1a6dbd`.
C's final declaration-equivalence receipt must bind that archive to A's final
rebased API; unchanged declarations are not yet a final runtime receipt. Follow
React `docs/design/PACKAGING.md` for the retained archive/importNpmLock inputs.
D owns exact `frontend`, `bff`, `provenance`, `source-contents` and
`package-contents` outputs/checks and their roots. A later source correction
supersedes these candidate identities in E's receipt. Published SDK 0.7.0 lacks
the operations: the genuine local archive is suitable for this development
preview, while the published compatible SDK prerequisite for React merge remains.

### Accepted development package provenance

The lead accepted the ordinary provider's `path:` React input for this isolated
development review. D confirmed the existing contract in
`nix/provenance.nix`, `docs/design/PACKAGING.md:108–116` and
`scripts/check-package-contents.test.mjs:58–62`: frontend and BFF must have matching
honest `commit: "unknown"`, `dirty: true`, `source: "unavailable"` build metadata
when their flake input has no Git revision fields. This is a supported non-release
build, not a clean embedded-SHA or public-release claim. The provider's separate
selected-source labels cannot replace that actual package metadata.

Prove the frozen clean React commit's content against the actual captured path
NAR/source manifest, then bind that source to the **actual provider-selected**
frontend/BFF derivations and output closures and finally to applied guest
receipts. Keep the two matching build-info files unchanged. D's package checks
must consume this provider pair; a direct Git-flake build has different provenance
inputs and derivations and cannot substitute for its acceptance. No provenance
injection, package/provider patch or alternate launcher is needed. E's receipt
binds API/PHP `f9081332fe8cdaf52af234faa0276e966beea4af`, React `8c3ac81e`,
the optional Go source and actual OS selection; verify these frozen inputs at
each subsequent phase.

The first no-build evaluation stopped at one missing source-export derivation,
`wcg0612pgaaz9q1rk8d2fkjg0f07h181-vpsadmin-source-f9081332fe8cdaf52af234faa0276e966beea4af.drv`.
Its inspected phases only copy the existing source and write revision files;
E's exact dry-run reported that one build and no fetched dependency or kernel.
The lead released its rooted realization, which E completed and verified.
Preserve that exact output/root receipt. The subsequent attempt established that
IFD-disabled evaluation still rejects this already-realized output: it is an
unconditional import prohibition, not a missing-output-only guard. The original
instruction to realize the export and continue with IFD disabled is superseded.

Exact provider Nix 2.34.8's public configuration descriptions also state that
`max-jobs=0` does not stop `preferLocalBuild=true` derivations. Enabling IFD with
zero local jobs, empty remote builders and substitution disabled therefore does
not establish a general existing-output-only fence. `nix eval --read-only` only
documents suppressed derivation instantiation; it does not promise that fence.
Do not use the store's `read-only=true` setting on the live writable filesystem:
that mode disables database locking and assumes immutable storage. No supported
existing-output-only IFD interface was established in this bounded check.
That existing-output-only route was not actionable; its failure remains part of
the preparation history. The genuine rooted source export remains valid and
does not establish full graph or VM admission by itself.

**Accepted replacement boundary:** the lead released ordinary IFD-enabled public
evaluation/preparation for the frozen reviewed selected graph, using absolute
provider Nix
`/nix/store/wknkybkzrc16r11vk5vrykh4wmw7a353-nix-2.34.8/bin/nix`, one local job,
a small core count, remote builders disabled and normal configured binary caches.
Small trusted source/config/text/gem/npm-metadata builds are allowed, including
prefer-local derivations, without per-derivation approval. These job/core settings
are scheduling hints, not a hard memory cap or no-build fence. This release
supersedes the internal IFD-disabled/existing-outputs-only restriction; it does
not alter source, tooling, guest metadata, default reserves or ownership.

During evaluation, an unexpected kernel, image, VM, large compiler or unrelated
builder, or insufficient headroom, requires stopping and reporting the exact
dependency/effects. Once the graph is known, fresh practical admission and D's
matching actual-provider package/check batch permit the released ordinary image
and dependency builds and native startup. E owns execution and receipts. This
is bounded preparation for the requested development cluster, not a new user
permission gate or a reason to investigate evaluator internals further.

### Admission and launch

E's fresh measurements and current existing-service inventory are in
[E-review-cluster.md](E-review-cluster.md); do not duplicate or reuse November
admission figures. The selected default layout is **26,624 MiB guest RAM and
shared-memory backing, 14 vCPUs**: services 8 GiB/4, two nodes each 8 GiB/4,
two DNS guests each 1 GiB/1. Keep at least the ordinary 8,192 MiB RAM and shm
reserves: **34,816 MiB plus any additional demand/overhead** is the runtime
floor, not an admission promise. The provider directly runs OSVM and has no
test-runner admission scheduler. Current samples fit that floor; they are not
reservations and do not account for future A/C/D build overlap automatically.

Before launch E must produce one fresh, finite admission receipt covering:

- Available RAM/shm and effective cgroup bounds, CPU capacity and current known
  demand, including retained session services and concurrently authorized builds.
  Count full outstanding VM backing demand, not only current resident pages.
  Add QEMU/virtiofs/service overhead beyond guest allocation. Sequence this launch
  after conflicting preparation work; do not lower guest budgets or reserves.
- The exact final-source `cluster-config` and `runner` dependency graph, missing
  outputs/substitutions and identified image builders. The public start builds
  the config and then realizes the runner before guest startup; no public
  build-only provider command is documented. Public Nix evaluation/dry-run of
  those outputs with the provider's same selected inputs is the bounded next
  preparation observation after A/C/D source release. Do not invoke private
  provider helpers. Native Nix local job/core settings can sequence supported
  builders, but are not memory caps. Apply the accepted IFD preparation boundary
  above; the earlier no-build probe is historical. A compressor-cache setting is not total RSS.
  Account preparation peak and any concurrent work separately from the runtime
  floor; if a remaining build cannot be sized or substituted, report that exact
  derivation and stop before launch. Unexpected local kernel builds follow the
  repository's stop-and-diagnose rule.
- Shared filesystem space/inodes for Nix download/unpack/build/output coexistence,
  retained source images and writable guest images. Nodes each declare a 20 GiB
  tank disk and services a 12 GiB root; add the actual evaluated DNS root images,
  closures and temporary staging. Sparse initial allocation is not the eventual
  writable budget. Bound review payloads below 16 MiB per object. Count `/tmp`,
  workspace and `/nix/store` once when on the same filesystem. The preliminary
  roughly 145 GiB available is evidence to refresh, not an arbitrary size cap.
- Bridge/KVM/helper readiness and absence of conflicting selected guest IPs/DNS
  endpoints. The provider's existing frontend-address check must pass without
  `--force`. An address conflict is a concrete blocker; no foreign action or
  network fallback is included in this package.

The unresolved preparation-size proof is an execution dependency, not an open
layout decision. E should return either an admitted exact graph or its named
missing output/builder limit after that one preflight batch. Do not start a
polling campaign or expand tooling to manufacture admission.

After the lead releases execution and E satisfies admission, use the public
registered launch from the workspace, with a fresh saved resource UUID:

```sh
dev-session service run 2026-11-26-snapshot-removal-plan --as-is \
  --id <saved-fresh-uuid> --name removal-review-cluster \
  --cwd /home/aither/workspace/ai/vpsfree.cz --json -- \
  vpsadmin-devcluster start 2026-11-26-snapshot-removal-plan \
  --topology dual --network bridge
```

Keep the exact argv/resource ID for uncertain-response retries. The registered
cgroup includes ordinary descendants; an exited launcher is not proof the guests
stopped. Use the existing long-operation monitoring procedure. The provider
handles source selection, credentials, config roots, boot and node refresh.
Keep React enabled before first boot because its credential mount cannot be
added to retained guests by an ordinary update. Preserve runtime output privately:
unfiltered `urls`, `config` and status/account payloads can contain credentials.
Do not paste them into reports, commands with literal secrets, or tracked records.

### Bounded fixtures and seed sequence

Create only new disposable objects in this isolated API, with labels prefixed
`removal-review-20261209`. Inventory seed/preexisting objects separately and leave
them intact. Reuse the seeded hypervisor pool on node1; do not create a duplicate
pool over `tank/ct`. Create two **new** backup-role pools on node2 with distinct
filesystems, `tank/removal-review-a` and `tank/removal-review-b`, using ordinary
Pool creation. Check DB and ZFS absence first, wait for their normal chains and
online state, and cap allocations to this small fixture set.

Place the standalone control in a new primary-role pool on node1 at
`tank/removal-review-control`, using ordinary Pool/Dataset creation after the
same absence checks. Do not put an unattached root on the seeded hypervisor
pool: its snapshot path requires an associated VPS. This follows
`create_remote_backup_dataset_with_backups` (remote-common:3403 onward) and
the previously observed hypervisor-root limitation in [E-verification.md](E-verification.md).

| Object | Retained content and purpose |
| --- | --- |
| `removal-review-20261209-php` VPS on node1 | Running, small live sentinel plus two labeled source snapshots; both snapshots physically backed up to both destinations. Has the normal backup-plan membership. Primary target for default disable-plans review. |
| `removal-review-20261209-react` VPS on node1 | Independent running VPS with the same bounded two-version history and two destinations. Has plan membership; separate material for unchecked disable-plans review. |
| `child` below the PHP VPS dataset | Must have the same owner as its parent. Small live sentinel, one source snapshot and one real backup; exercises recursive=false versus true. Create using the parent's member identity and verify ownership before population. Add a plan membership if supported by the same definition. |
| Unrelated standalone control dataset | Separate root in the dedicated primary-role control pool, small live sentinel, one source snapshot/backup and a plan membership. Record its IDs/counts/checksum as an untouched comparison; a third VPS is unnecessary. |

Use one enabled lightweight OS template and small ordinary VPS resources that
fit the node/seeded member quotas. Templates, user IDs, source datasets and pool
IDs must come from the actual fresh cluster, not copied integration-test IDs.
Two member-owned VPSes plus admin login allow checking both admin visibility and
ordinary-member absence without placing production data in the cluster.

Use ordinary API operations for Pool/VPS/Dataset creation, snapshots and plan
assignment. The existing storage fixture is the source example, not a test suite
to run against review state: `tests/suite/storage/remote-common.nix` has
`create_pool`, `create_vps`, `ensure_dataset_in_pool` (1026), `create_snapshot`
(1480), `fire_backup` (1615), `create_descendant_dataset` and
`create_remote_backup_vps_with_backups` (3319). A second destination copy and
immediate backup use the existing `TransactionChains::Dataset::Create` and
`Dataset::Backup` entrypoints in the normal authenticated API task context;
there is no claimed public Backup action. E may use a small session-owned fixture
script following those established entrypoints, with returned IDs and chain
receipts; no new API/framework, fabricated metadata, raw SQL history insertion
or raw ZFS replication is needed.

Account for normal creation-hook effects before adding backup copies. E observed
that the two new VPSes and child already acquired their destination-A copies;
reuse those inventoried fresh effects and create only absent destination-B or
control copies. This does not adopt preexisting data. Keep exact IDs, ownership,
confirmed/unlocked state and reconciled rejected attempts in E's fixture map.

**Current child ownership correction:** admin creation made the new child4
admin-owned beneath member2's parent. Final recursive preview correctly rejects
this (`operations/dataset/remove_snapshots.rb:61`); the earlier brief's acceptance
of mixed ownership was insufficient. The frozen Dataset API has no `Chown`
action or owner input on `Update`. A whole-VPS ownership roundtrip is not the
fixture remedy. Child creation takes its namespace mapping from the parent VPS
and charges optional diskspace to the parent owner (`operations/dataset/create.rb`
and `transaction_chains/dataset/create.rb:48-60` at `f9081332`).

The lead conditionally accepted and released to E the authenticated native
model correction of **only child4.user_id from 1 to 2**, after E proves the exact
fixture state is settled, all resource-use owners and namespace mapping already match member2
and no export, clone, download, foreign mount or descendant ownership obligation
needs transfer. Use existing application resource locks over the parent source,
child/source/copies and a database transaction with fresh identity/owner checks.
Preserve history, plans and live data; compare inventory, GUIDs, hashes and plan
memberships afterward, then obtain a fresh recursive preview. Any failed audit
or locking prerequisite means no mutation and an exact gap report. This release
supersedes the public-interface-only restriction solely for this proven metadata
repair. It permits no invented helper, raw SQL, `update_columns`, blind force,
whole-VPS chown, delete/recreate, source change or removal-guard relaxation.
E owns the complete audit, repair and postcondition checks; the architect does
not repeat that audit or execute runtime work. Independent React pair proof and
the scoped React handoff may proceed while this PHP fixture correction runs.

Prepare each backup copy before attaching the existing `daily_backup` definition.
Its environment binding and membership use the conventional
`ensure_dataset_backup_plan` pattern (remote-common:106) and public
`dataset.plan create`; do not redefine a shared plan or change global schedules.
Retention is held in native `DatasetInPool` attributes, not the public ZFS
property inputs. For explicitly inventoried newly created source and backup
copies only, E may use the normal authenticated guest task context to call
`DatasetInPool.find(fixture_id).update!(min_snapshots: 2, max_snapshots: 3,
snapshot_max_age: 604800)`. Apply this after creation chains settle and before
creating review snapshots/backups or assigning plans. Verify each dataset/pool
identity, absence of pending fixture work or plan membership, and read back the
stored values. If concurrent work exists, serialize through the existing source
locking path before changing retention; do not introduce a new locking mechanism.
Leave preexisting copies and shared plans unchanged; no raw SQL or history
fabrication is needed.

The seven-day age is positive deliberately: `Dataset::Rotate` subtracts
`snapshot_max_age` in seconds from the current time, so zero makes existing
snapshots eligible for age rotation above the minimum; it does not disable age
rotation (API `api/models/transaction_chains/dataset/rotate.rb:10-24,61-66` at
`f9081332fe8cdaf52af234faa0276e966beea4af`). Min=2 preserves two versions against
the development creation hook's min=max=1, while max=3 bounds later history.
This does not freeze the original versions against future scheduled rotation.
Leave scheduler/services running; record the next scheduled time and warn that
subsequent jobs may change the manifest.

Write and checksum a small v1 payload, create a labeled snapshot and complete its
first backup to each destination; change to v2 and repeat, checking full then
incremental send completion and the expected snapshot/branch paths. Leave an
unsnapshotted live sentinel as an explicit preservation target. Read historical
payloads through an existing read-only mechanism without leaving active clones,
exports, downloads or holds that would prevent review. All chains must settle
successfully before handing off. This package does not need synthetic empty
branches, repeated rollback graphs or failure injection; list naturally present
tree/branch history accurately. Ordinary `PreviewSnapshotRemoval` calls are
allowed for readiness. Never call `RemoveSnapshots` or `DisableBackups` while
preparing material for the user.

### Readiness, acceptance and recovery

E must distinguish successful build, running guests and usable review. Require:

1. Exact source/input/config/output receipts and verified GC roots for required
   config, runner, frontend/BFF, host boot payloads and any rollback consumers.
   A Markdown path or copied JSON is not a root. Keep roots and sizeable artifacts
   inventoried with their review/recovery retention condition.
2. Complete non-pending applied provenance, actual guest `/run/current-system`
   and closure-residency proof, API/supervisor/node readiness and online pools.
   Provider source labels describe selected builds, not activation by themselves.
3. Admin authentication in both real UIs, with preview and removal capabilities
   advertised by the rebased API, working React OAuth/BFF, and no removal controls
   for an ordinary member. Existing older React fixture services are not this
   deployment and must not be used as evidence for it.
4. Both review VPSes running, fixture IDs and sentinel checksums recorded, two
   real destination histories, child/control coverage and matching server preview
   rows/counts. Preview default options and recursive/keep-plans variants, reach
   the complete inventory and distinct final-confirmation stage, then cancel.
   Confirm options reset review as intended. No review inventory is consumed.
5. User handoff with the verified PHP/React URLs, each fixture's VPS/dataset ID
   and role, next schedule caveat, and navigation to its dataset's Backup plans
   / snapshot-removal form. PHP's direct route is
   `?page=dataset&action=remove_snapshots&id=<id>` with a validated local return
   target when needed. Use the React dataset details/backup surface. Direct the
   user to the portal Cluster service account fields for admin login; secret
   fields are the supported credential channel, never a report or commit.

The user's review cluster remains available with its fixtures, credentials,
disks, provenance and service registration. An uncertain launch/seed/update keeps
its original IDs and pending effects: inspect and reconcile before retry, do not
create duplicate VPSes/chains or erase pending records. Resume an ordinary
same-target update only under its existing recovery contract. Do not use reset,
stop, release, legacy helpers or credential rotation as automatic repair. Old
backends lacking the persisted removal-chain STI class remain unsafe after a
user executes a removal; retain compatible backend and node/client combinations.

**First-boot observation resolved (2026-12-09):** E reports that the original
registered start reached ready at 12:02:26 UTC and returned successfully at
12:04:28 UTC (`ExecMainStatus=0`). Both nodes progressed, with no observed
`boot-wait-failure`. No retry, stop, reset or source change occurred. The earlier
12:00 firmware-only console, absent shell/ping and pending applied record were
intermediate observations, not a boot failure or kernel diagnosis. Recovery
assessment is closed. E proceeds with normal applied/API/node proof and fixtures
under the existing release; successful startup alone does not establish all
review-readiness criteria. See [E's execution evidence](E-review-cluster.md).

For historical comparison only, this launch selected OS
`28f31fdb8af68ae522c246f1a333f37f33e94b58`, node kernel
`88hv7hil5bf7gcpw6q4h1mywxwwhpdqz-linux-6.12.121` and initrd `my3pqafs...`.
A supplied the existing passing physical CI receipt `48281895141/attempt1`
for API `f9081332`: OS `e9d55ba` used kernel
`alkl9mci57k88bzql9n7rh609q9c5d73-linux-6.12.118/bzImage` and initrd
`c8qldl842pb7j4q060kcj85l5xn9pgl1-initrd/initrd`. QEMU's exact path, 8192 MiB,
four CPUs and the declared node kernel-parameter array match this launch;
CI networking was user/socket, while this cluster uses user/bridge. The receipt
is the retained `.ci-a-48281895141/native-logs/os-test-storage__dataset-snapshot-removal-fa774f5a/config.json`,
with physical config equality in `diagnosis.json` and five passing examples in
`test-runner.log:6-17`. These input differences did not establish a regression;
the original launch subsequently succeeded. No replacement OS, additional run
or boot-source investigation is needed for this resolved observation.

The read-only inspection established a conditional recovery boundary: the
public provider's 900-second readiness loop and native runner's per-machine
900-second shell waits are separate, so a CLI failure would not alone prove
descendant termination. The installed OSVM source
`54lgjrkr.../osvm/lib/osvm/machine.rb:892` records `boot-wait-failure` diagnostics;
`kg4ldwxx...-devcluster-runner-lib/devcluster_runner.rb:116-159` then performs
automatic shutdown on failure (120-second grace, 10-second kill fallback) and
socket cleanup. Provider `7vmkhw.../lib/maintenance.rb` requires complete
non-pending applied proof for an ordinary retained start. Those failure paths
were not observed here and are not current recovery work or a stop request.

This planning/evidence amendment requires no independent change review by itself.
A/D's substantive rebase resolutions, test adaptation and packaging changes need
affected final independent review after their quick checks, before long acceptance
runs; the lead controls that release. A's new strict PHP mock browser harness
does not prove this real API/storage deployment. The five successful real storage
examples remain exact-6dd evidence with only justified impact-aware reuse. The
human review environment neither replaces still-required automated acceptance
nor authorizes merge, SDK release or production deployment.

## Settled implementation contract (2026-11-27)

The vpsAdmin implementation worktree starts at
`99207a8dcd92f5907c52dbc99af52b30aa7ecac1`, matching the inspected API baseline.
The lead confirmed the React worktree base as
`ed4e67a9db36758a7b3549141a0e348a4acf03be` from its successful creation receipt. No source-assumption refresh is indicated by
these unchanged heads. Backend owner implementer0 agreed to the flat manifest and
ordinary structured-error representation below. This section settles the previous
manifest/error mechanics placeholders. The lead accepted the PHP/React release
boundary and assigned both owners against this contract. Backend runtime safety proof remains
with A; it does not change the UI contract.

### Wire fields and validation

Both actions use the existing Dataset resource envelope and routes specified
below. Preview declares `output(:hash)` with integer `manifest_version`, string
`manifest_digest`, and Custom `manifest`. Both inputs are Boolean with `fill:true`:
`recursive:false`, `disable_plans:true`. Removal adds required String
`manifest_digest`; no server-side or client-side fallback when it is missing.

Version 1 has the following complete JSON object in `manifest`. Every listed key
is required. IDs are positive JSON integers (current schema uses integer IDs);
nullable fields are explicit JSON null, never omitted. Index/count/history values
are nonnegative integers. Names/labels are plain strings and must be escaped by
UI renderers. No credentials, download URLs, secret keys or arbitrary commands
appear. Time is UTC ISO-8601 or null for a missing historical timestamp.

| Field / row | Exact fields and types |
| --- | --- |
| Manifest root | `root_dataset_id: ID`, `options: {recursive: boolean, disable_plans: boolean}`, arrays `datasets`, `copies`, `snapshot_locations`, `trees`, `branches`, `plans`, and `counts` below |
| datasets | `id: ID`, `parent_id: ID/null`, `user_id: ID`, `name: string`, `full_name: string`, `current_history_id: integer` |
| copies | `id: ID` (DatasetInPool), `dataset_id: ID`, `pool_id: ID`, `pool_label: string`, `pool_role: "primary"/"hypervisor"/"backup"`, `pool_filesystem: string`, `pool_open: boolean`, `node_id: ID`, `node_name: string` |
| snapshot_locations | `snapshot_id: ID`, `snapshot_name: string`, `snapshot_label: string/null`, `created_at: UTC string/null`, `history_id: integer`, `dataset_in_pool_id: ID`, `snapshot_in_pool_id: ID`, `snapshot_in_pool_in_branch_id: ID/null`, `branch_id: ID/null`, `origin_snapshot_in_pool_in_branch_id: ID/null` |
| trees | `id: ID`, `dataset_in_pool_id: ID`, `name: string` (computed `full_name`, e.g. tree.0), `head: boolean` |
| branches | `id: ID`, `dataset_tree_id: ID`, `name: string` (computed `full_name`), `head: boolean` |
| plans | `id: ID` (DatasetInPoolPlan membership), `dataset_in_pool_id: ID`, `environment_dataset_plan_id: ID`, `dataset_plan_id: ID`, `name: string`, `action: "remove"/"retain"` |
| counts | `datasets`, `copies`, `snapshots`, `snapshot_locations`, `trees`, `branches`, `plans`, `plans_to_disable`: nonnegative integers |

Each source snapshot copy has one location with all three branch/origin fields
null. Each backup branch membership has one location; membership and branch IDs
are non-null, origin is nullable. Multiple rows can share a snapshot or copy ID.
No backup SIP without membership may be silently omitted: reject inconsistent
storage. Every tree and branch appears, including empty ones. `counts.snapshots`
counts distinct logical snapshot IDs; other collection counts equal array lengths,
and `plans_to_disable` counts action=remove. A plan action must agree with options.
All joins must resolve within the arrays, except dataset.parent_id may refer to
an ancestor outside the selected scope. Source ownership and all destructive
relationships are validated server-side, not reconstructed from UI parameters.

Array ordering is deterministic: IDs ascending for datasets/copies/trees/branches/
plans; snapshot locations by `[dataset_in_pool_id, snapshot_id,
(snapshot_in_pool_in_branch_id || 0), snapshot_in_pool_id]`. Canonical digest input
is `{manifest_version:1, manifest:<the complete object>}` with recursively sorted
object keys, these ordered arrays and compact UTF-8 JSON. Digest is `v1:` plus
lowercase SHA-256 hex. Neither client computes a replacement digest nor chooses
its own delete set. UI validates version, mandatory field types, distinct primary
row identities, required cross-references and matching counts before review.
Unknown additional keys may be ignored; unknown version or invalid/missing rows
blocks progression. This is boundary validation, not a second storage validator.

Both APIs are admin-only. Preview is nonblocking and emits no action-state receipt;
removal uses the normal empty dataset container plus action-state receipt. Preview
errors reject the whole inventory, not a partial manifest with a usable digest.

### Stable stale-review response

Use the existing HaveAPI `error!(localized_message, errors_hash)` convention,
confirmed by implementer0 against resources/ip_address.rb. A changed, unsupported
version or malformed supplied digest gives the ordinary known failure envelope:

```json
{"status":false,"message":"<localized review-again explanation>","errors":{"manifest_digest":["stale_preview"]}}
```

`errors.manifest_digest` containing the exact nonlocalized `stale_preview` marker
is the machine contract. The backend API spec must freeze its actual envelope;
PHP/React read their normal client error details, not translated prose. Missing
required input can use ordinary parameter validation. Known unsafe/busy storage
uses ordinary rejection; permission, transport uncertainty and missing removal
receipt retain their established distinct handling. Neither UI auto-replays a
removal. On stale_preview clear the reviewed inventory and both confirmations,
retain selected options, and require a new explicit preview and review. The UI
may show its own localized stale-review explanation instead of rendering the
raw machine marker.

Actual API examples captured by A are available in
[preview.json](api-fixtures/preview.json),
[description.json](api-fixtures/description.json) and
[stale.json](api-fixtures/stale.json). Architect inspection confirmed the complete
v1 source-plus-backup example under `response.dataset`, hash/Custom preview
output declarations, no preview task receipt, and top-level
`errors.manifest_digest:["stale_preview"]` with `response:null` on stale rejection.
Preview/stale action envelopes have no top-level `version`; the description
fixture separately has protocol `version:"2.0"`. Consumers use ordinary client
parsing and the declared data fields, not an assumed envelope-version field.
These are endpoint serialization examples, not ZFS/concurrency or complete
manifest-case verification. A retains those checks and C owns the final committed
schema export/client proof.

### Release boundary and remaining proof

PHP can implement the ordinary preview/review/final progression against this
fixture contract. React can implement manifest validation and review components
in parallel; generated method integration depends on C’s TypeScript candidate,
and final typecheck/transport proof must use that generated client. No handwritten
SDK augmentation or direct endpoint bypass is authorized. A owns the API
declarations, builder/digest, locks, teardown and source-level serialization tests.
A is responsible for giving B/C/D the first real preview/error fixtures promptly.
Independent UI work does not depend on completion of ZFS or concurrency tests.

The backend must reject any deletion-affecting drift before construction. The
manifest binds hierarchy, copy/path identity, snapshot/membership/origin history,
empty structures and plan memberships. Transient maintenance, external reference
and lock state are rerun as safety checks; they are not volatile digest fields.
Plan automation topology must still match the supported validated definition;
unknown or changed unsupported automation rejects. If supported topology can
change removal effects without changing these memberships, A must report the
concrete case before extending the contract. No extra generic token/plan service
is indicated.

## Recommendation and settled decisions

Add a separate administrator-only dataset action that removes all managed ZFS
snapshot history from its primary/hypervisor copy and every backup copy. Delete
all relevant backup branches and trees, including heads and empty historical
containers. Preserve the live source filesystem, logical dataset, VPS state,
quotas/properties and backup DatasetInPool shells/destination associations.

Keep `DisableBackups` unchanged: it preserves backup history and has a different
purpose. Do not implement removal by looping ordinary Snapshot.Delete, which
rejects datasets with backup copies, or by DatasetInPool::Destroy, which removes
live containers, associations and other state.

User decisions incorporated:

- Remove relevant branches and trees as well as snapshots.
- `disable_plans:true` by default, preventing scheduled recreation. An explicit
  false remains available for a one-time purge; retained plans can recreate
  history immediately after completion.
- Both UIs require a complete snapshot inventory and two distinct confirmations.
  Deletion must match that review; changed history/options require renewed review.

`recursive:false` remains the conservative default. True selects the existing
logical dataset subtree, including its root. Separately mounted datasets outside
that hierarchy are excluded. Every selected dataset must have exactly one active
primary/hypervisor source and the same owner, matching existing cleanup guards.
Backup-only, deleted or otherwise inactive datasets are unsupported in this first
version: their cleanup needs a separate lifetime/ownership contract. Existing
internal lifetime destruction is broader; no public backup-only endpoint is claimed.

All pool copies are intrinsic scope, with no pool-selection matrix or
`backup_first` option. Include closed backup pools and non-head histories. Closed
means unavailable for new backups, not exempt from deletion. Any included pool or
node that fails availability/maintenance checks rejects the entire preparation;
never silently skip it. A failure after queueing can still produce partial deletion.

## Evidence and exact source

Only canonical bare Git objects and this session's findings were used. No peer
session records or worktrees supplied content. Cached remote refs were not fetched
and do not establish current remote or deployed versions.

| Repository / inspected ref | Revision |
| --- | --- |
| vpsadmin / refs/remotes/origin/master | `99207a8dcd92f5907c52dbc99af52b30aa7ecac1` |
| vpsadmin-webui / refs/remotes/origin/main | `ed4e67a9db36758a7b3549141a0e348a4acf03be` |
| vpsfree-kb-contracts / refs/remotes/origin/master | `c064b4fe87d66486c5eb8f43cb278a464d8574ab` |

vpsAdmin local master `b4ef8535a629ee8c9cd753afecdb05e0895d0eea` differs and is
not the design baseline. [Backend findings](backend-findings.md) and
[UI findings, including U2](ui-findings.md) contain the detailed source inventory
and line references. Key directly inspected evidence:

- [Existing preflight and locking](https://github.com/vpsfreecz/vpsadmin/blob/99207a8dcd92f5907c52dbc99af52b30aa7ecac1/api/lib/vpsadmin/api/operations/dataset/disable_backups.rb),
  [irreversible cleanup chain](https://github.com/vpsfreecz/vpsadmin/blob/99207a8dcd92f5907c52dbc99af52b30aa7ecac1/api/models/transaction_chains/dataset/disable_backups.rb),
  and [supported disable-backups behavior](https://github.com/vpsfreecz/vpsadmin/blob/99207a8dcd92f5907c52dbc99af52b30aa7ecac1/docs/storage/disable-backups.md).
- [Membership-aware removal](https://github.com/vpsfreecz/vpsadmin/blob/99207a8dcd92f5907c52dbc99af52b30aa7ecac1/api/models/transaction_chains/snapshot_in_pool/destroy.rb),
  [tree removal](https://github.com/vpsfreecz/vpsadmin/blob/99207a8dcd92f5907c52dbc99af52b30aa7ecac1/api/models/transaction_chains/dataset_tree/destroy.rb),
  and [backup branching](https://github.com/vpsfreecz/vpsadmin/blob/99207a8dcd92f5907c52dbc99af52b30aa7ecac1/docs/storage/branching.md).
- [Transfer empty-destination path](https://github.com/vpsfreecz/vpsadmin/blob/99207a8dcd92f5907c52dbc99af52b30aa7ecac1/api/models/transaction_chains/dataset/transfer.rb#L28)
  creates a fresh tree/branch and sends a full first stream without deleting or
  recreating the backup destination association.
- [HaveAPI hash/custom output precedent](https://github.com/vpsfreecz/vpsadmin/blob/99207a8dcd92f5907c52dbc99af52b30aa7ecac1/api/lib/vpsadmin/api/resources/webauthn.rb#L54)
  permits a normal action with scalar fields plus a structured manifest; no new
  API framework or persisted preview model is indicated.

## API and reviewed-inventory contract

Proposed API 7.0 actions on Dataset:

| Action | Input | Output / effects |
| --- | --- | --- |
| `PreviewSnapshotRemoval`, POST `/datasets/:id/preview_snapshot_removal` | `recursive:false`, `disable_plans:true` | Read-only, nonblocking; complete manifest, `manifest_version:1`, `manifest_digest` |
| `RemoveSnapshots`, POST `/datasets/:id/remove_snapshots` | Same booleans and required `manifest_digest` | Blocking ordinary chain-backed action; empty dataset output and normal `_meta.action_state_id` |

Both enforce `user.role == :admin` server-side. Preview POST allows the normal
input envelope without creating a chain or mutating storage, schedules or preview
records. Existing auth/CSRF/transport policies apply; UI visibility is no authority.
The removal API does not need extra confirmation booleans: the two UI stages are
interaction safeguards, and the digest is a concurrency precondition, not an
authorization credential or proof that a human read the page.

One server-side inventory builder supplies both endpoints. The manifest contains:

- Root dataset identity, owner, requested options and all selected dataset IDs,
  names and hierarchy; source and backup copy IDs, pool/node identities and roles.
- Every snapshot location: logical snapshot ID/name/time, copy ID and, for backup
  history, each membership with its tree/branch identity. A logical snapshot in
  multiple locations must show all locations; no deduplication may hide a deletion.
- All selected tree/branch IDs and head flags, including empty containers, plus
  their ownership and origin dependencies used to plan deletion.
- Selected plan memberships and the exact remove/retain effect; totals for logical
  snapshots, physical locations, datasets, trees, branches and affected plans.

Use a versioned structured `custom :manifest` output with explicit scalar version
and digest declarations. Document its shape beside the operation; validate shape,
version and completeness at UI boundaries because Custom is not fully typed by
all generated clients. A complete single-response inventory is the smallest
initial implementation. Local display pagination/grouping may operate on that
complete inventory. Never paginate server data silently, delete only displayed
rows, or proceed after a partial/failed payload. If measured payload limits require
pagination later, every page must belong to one immutable manifest revision and
completion must be proven before confirmation; that is not needed for this brief.

The preview reads a consistent database snapshot using a short read-only
transaction with repeatable-read semantics (independent of production's usual
READ-COMMITTED). It checks supported scope and known pending/unsafe state, then
ends. No resource locks survive the request. Its availability result is advisory;
removal repeats checks under resource ownership. Concurrent activity can make a
preview stale immediately, which is safe because removal rejects drift.

Compute `v1:<sha256>` from canonical serialization with deterministic key/row
ordering. Include all deletion-affecting identities, membership/dependency and
plan state, options and displayed identity labels. Exclude timestamps of preview
creation, changing space usage and other unrelated telemetry. No secret, database
preview token, expiry service or signing infrastructure is needed. The client
returns the digest; it never supplies authoritative snapshot IDs or paths.

During removal, acquire the complete scope's locks, re-read fresh authoritative
state, rerun safety checks and recompute the same manifest **before** plan edits,
confirm-destroy marks or command construction. Compare the required version/digest.
A missing, unsupported or stale digest yields an ordinary known API rejection,
queues no chain and changes nothing. Provide a stable stale-review classification
in the existing HaveAPI error representation, associated with `manifest_digest`,
plus localized explanation. The settled implementation contract above defines the exact marker;
clients must not detect staleness by matching translated prose. UI resets both
confirmations and requests a fresh inventory. It must never substitute a new
digest and submit automatically.

## Storage safety, ordering and plans

Reuse existing cleanup preflight and lock conventions in a small focused scope
helper where useful, preserving DisableBackups behavior. Do not introduce a
configurable generic purge framework. Acquire VPS locks for hypervisor sources,
source copies, all backup copies, then affected snapshot copies and required
membership/tree/branch locks in stable order. Re-read scope after acquisition and
reject identity/hierarchy drift. Locks remain held through asynchronous chain
completion; conflict means rejection/retry, not a long blocking preview.

Extend existing checks to backup snapshots and all their structures: confirmed
rows, consistent dataset/copy/tree/branch ownership, active owner/source/VPS,
maintenance/node/pool availability, pending transitions, mounts, external clones,
external references and unsupported automation. Reject inactive clones too.
Known unsafe state rejects the entire scope before any work. No forced unmount,
clone deletion, hold removal or recursive ZFS destroy is permitted.

Internal backup branch references are expected and must be removed safely.
Current DatasetTree::Destroy sorts by static reference_count and ID; that is not
sufficient for arbitrary nested dependencies. For example A with one dependent B,
where B has two leaves, can sort leaves/A/B although B must disappear before A.
Reference decrements are confirmations at chain closure, not a live ordering aid.

Build a bounded deletion order from branch-origin membership edges across every
selected tree in a backup copy. Remove dependent branches and their entries before
origin snapshots; deleting one child entry is insufficient if its branch still
exists as a ZFS clone. Validate that reference counts are fully explained by the
selected internal edges, and reject external residuals, cycles, dangling or
cross-copy/owner origins. Shared SnapshotInPool records survive until the last
membership is removed. This requires a focused ordering helper/test, not a
standalone graph subsystem.

Execution order after complete preflight and matching review:

1. If `disable_plans:true`, use existing plan unregistration with confirmations
   and `keep_shared_group:true`. Remove only memberships/actions for selected
   sources; preserve shared plan definitions and unrelated group members.
2. Delete backup memberships in dependency-safe order through
   SnapshotInPool::Destroy, which also removes empty branches/trees. Explicitly
   remove pre-existing empty branches/trees not reached by membership teardown.
   Delete selected backup heads as well as history. Preserve DatasetInPool shells.
3. Delete source SnapshotInPool copies last, preserving the live source filesystem.
   The last-copy helper removes the logical Snapshot record.

Do not pass a raw backup SnapshotInPool to the source/unbranched removal path.
Use existing node commands 5212/5207/5214 and nonrecursive ZFS destruction.
Make the entire mutation suffix irreversible, including metadata/NoOp helpers,
so rollback never pretends deleted history can be restored.

Existing Snapshot/GroupSnapshot/Backup/Transfer/Rotate and plan mutations acquire
the relevant source/copy locks. Scheduled jobs recheck action/group membership
after acquiring them. This supports both choices without a new scheduler feature:
true prevents future scheduled recreation; false allows it after release. The
next backup into an empty retained destination uses a full first transfer, then
normal incrementals. Plans need not exist for this action to work.

Active download generation/transfers/restore/clone operations conflict through
existing copy/snapshot/VPS locks and must reject preparation. Finished downloadable
archive/stream files are separate exported artifacts and are not deleted by this
ZFS-history action. Existing last-copy cleanup nulls SnapshotDownload.snapshot_id
but misses from_snapshot_id; include a narrow same-helper reconciliation of both
references before claiming complete metadata cleanup, with success/failure tests.
Do not remove downloadable files or change their independent expiration policy.

## UI proposal

PHP and React use the existing dataset-plan surfaces and VPS-to-dataset entry
paths. The user's explicit double-confirmation request justifies adding a review
step and final confirmation; ordinary submission/task/result conventions remain.

1. Options start with recursion off and disable plans on. Request the read-only
   preview; no destructive operation occurs here.
2. Display the complete inventory grouped by dataset/pool/tree/branch, with each
   snapshot visible or reachable through local table pagination. Show empty
   branch/tree removals, counts and plan effects. Require an unchecked first
   acknowledgement and deliberate Continue.
3. Present a distinct final confirmation for that unchanged dataset/options/digest,
   with the destructive consequence and totals. Cancel returns to review. Only
   its final confirm submits one RemoveSnapshots request.

Any context, option, capability or manifest-version change invalidates review and
both confirmations. A server stale-review rejection does the same. Unknown
submission outcomes retain the normal uncertainty guard; they are not converted
into automatic preview-and-retry. Rechecking a busy task is not resubmission.

PHP uses normal XTemplate review tables/follow-up confirmation in
page_dataset.php, server-controlled stage state bound to dataset/options/digest,
and scoped single-use CSRF; direct-final or replayed POST cannot bypass progression.
Known rejection uses perex and the existing page. Acceptance uses notify_user and
sanitized return redirect, reporting queued work rather than successful deletion.

React uses plan-adjacent Card/TableCard and existing ConfirmDialog, generated SDK
methods, capability discovery, local mutation locks, ordinary trackActionState and
MutationUncertaintyPanel. Require both actions and complete expected parameters.
Keep member/support denial, pending/double-click guards and accepted work after
navigation. No new BFF endpoint, task controller or result/polling page is needed.
[UI findings](ui-findings.md) give exact comparable files and test boundaries.
Final English/Czech copy follows the lead's context-owning writing/localization pass.

## Failure and recovery

Construction or stale-review rejection rolls back preparation and queues nothing.
After the irreversible boundary, plan removal and successful physical deletions
can persist even if later work fails. Source snapshots last preserve them through
backup teardown failures, but do not make the operation atomic. Unmanaged holds
or clones and a node becoming unavailable after preflight remain possible failures.
Successful deletion confirmations apply; failed/future rows remain as determined
by the ordinary chain machinery. Test that behavior instead of assuming it.

Use the existing task/transaction view to inspect failure and actual storage.
Reconcile uncertain node effects and confirmations before further mutations;
fatal chains retain locks. Removing a lock alone is not recovery. A deliberate
retry needs a new complete preview of remaining history and both confirmations.
No durable API idempotency key or automatic retry service is proposed. Browser
closure does not cancel accepted work. Software rollback cannot restore deleted
history or removed schedules; retained external copies are the only recovery data.
Recovery must retain backend support for persisted removal-chain records, including
completed chains, as described below.

## Compatibility and future delivery

Expected changes are additive API/UI contracts plus focused orchestration and
metadata cleanup. No database migration, ZFS format, node command/wire format,
vpsAdminOS change, configuration option or coordinated node rollout is indicated.
Confirm this against the eventual diff; source inspection is not runtime proof.
Deploy compatible API/supervisor code with the existing scheduler guards before
enabling the action. Drain/restart older workers where necessary. New UIs hide
it when either action/required input is missing; old UIs and clients continue to
use existing actions. Remove affordances before removing endpoint support and
finish/reconcile pending chains before any backend rollback. These steps alone do
not make a pre-feature backend compatible: persisted transaction-chain STI rows
retain the class name `TransactionChains::Dataset::RemoveSnapshots` after
completion. An older backend without that class can fail to load chain history
or ActionState records that resolve it. While these records remain, retain a
compatible backend/class implementation, including during recovery; do not roll
back to an unmodified backend that lacks it. Do not rewrite historical chain
types or introduce a generic STI fallback to bypass this requirement. Preserve
old exports/ordinary plan behavior.

This persisted-class restriction follows the independent review's Important
compatibility finding, accepted by the lead on 2026-11-27. The source boundary is
the new `api/models/transaction_chains/dataset/remove_snapshots.rb` class and the
existing `api/models/transaction_chain.rb` STI-backed history. A owns the matching
storage-documentation correction; this disposition changes no API, schema or
application behavior. Completed chains are durable state even without a database
migration, so their reader compatibility must be retained explicitly.

Both new actions change the declared API. From the final clean committed source,
export schema/provenance and synchronize/check Go, Rust and TypeScript clients
under vpsAdmin docs/api-schema-export.md. Record exact source/generator/input/client
heads or revision-specific no-change evidence; saved-schema consistency alone is
insufficient. Synchronization does not authorize publication or integration.
React requires a published TypeScript SDK containing both actions before its
merge, with registry manifest/lock/integrity and no temporary override. PHP's
HaveAPI client discovers actions dynamically. No bespoke CLI or Terraform resource
is needed; ordinary dynamic CLI availability and compatibility should be checked.

Maintain vpsAdmin storage/removal, transaction/failure and PHP cleanup documentation
through existing docs/README.md and docs/storage/README.md; explain how this differs
from disable-backups and plan deletion. Update React requirements/workflows/API
contracts/evidence/inventory and dated work log. Run the canonical external
vpsfree-kb-contracts WebUI impact workflow, including reported bilingual pages and
screenshots, even for an admin action. Do not reuse preservation-action semantic
IDs for destructive removal. The cached vpsAdmin localization guide names an old
KB repository; the workspace routes to vpsfree-kb-contracts. Actual impact may
justify no member-page change, but must be recorded. No production KB write,
release, deployment or integration is authorized by this plan.

## Implementation packages and acceptance

Future allocations require a fresh live roster and lead release. These suggested
owners are existing members, not current implementation assignments. Packages own
their source, tests, documentation, evidence and review fixes. The lead sequences
shared indexes/commits and generated outputs; design.md remains architect-owned.

| Package / proposed owner | Files and deliverable | Dependencies / acceptance |
| --- | --- | --- |
| A — implementer0 | vpsadmin Dataset actions; new operations/dataset/remove_snapshots.rb and chain; focused manifest/order helper; narrow snapshot_in_pool/destroy.rb reconciliation; API locales, storage docs, focused specs/integration tests | This brief. Complete authoritative inventory, under-lock digest check, all safety/ordering/failure contracts and source-data preservation. Shared helper changes retain DisableBackups behavior. |
| B — implementer1 | vpsadmin webui/forms/dataset.forms.php, pages/page_dataset.php, relevant backup entry/helper, PHP locales/docs and regression/browser specs | Frozen A action/manifest/error contract. Complete preview and two server-guarded stages, one removal POST, ordinary perex/redirect/CSRF behavior. Disjoint PHP work can run alongside A after lead releases contract. |
| C — implementer2 | Go/Rust/TypeScript generated outputs, saved schema/provenance and repository-required checks | Final committed A API contract and each repo's own instructions. Complete generated comparisons; no invented handwritten SDK members. Publication remains separately directed. |
| D — implementer3 | vpsadmin-webui dataset API adapter; new removal review component beside DatasetBackupCleanup; DatasetPlansPage wiring; locales, tests, docs/inventory, package/lock | Frozen A contract and usable generated TS candidate. Same review semantics with existing task/uncertainty mechanisms. Published SDK is merge prerequisite, not a reason to bypass generated transport. |
| E — available UI owner after capacity confirmation | vpsfree-kb-contracts actual impact changes/evidence and isolated bilingual captures if needed | Exact pushed PHP/UI revision and settled copy/layout. Every reported control/page/capture assessed; no production publication without exact approval. |

A owns both preview and deletion: splitting them would separate the shared safety
contract. No downstream application work should start while A's relevant manifest
and stale-error representation remains fluid. Contract fixtures may be prepared
once frozen; unrelated release/publication decisions need not block local work.
All intended substantive implementation commits and quick checks precede mandatory
independent review; longer integration follows it. The design record itself does not replace that final implementation review.

## Meaningful checks and evidence to produce later

Quick, in each repository's declared Nix environment:

- API resource/operation/chain specs: admin-only access, defaults and false opt-out,
  full manifest/ordinary receipt, deterministic ordering/digest, empty history,
  root/recursive boundaries, all pools/closed histories, no side effects from preview.
- Digest drift tests for added/deleted snapshots, new descendants/copies, changed
  plan membership/options, branch origins and empty structures. Rejection must
  precede any confirm-destroy mark, plan mutation or queued transaction. Test real
  database isolation/fresh rereads and concurrent scheduler/plan/clone/transfer work,
  not only mocked query results.
- Dependency tests with shared memberships across trees, unequal nested fanout,
  cycles, external residual references, mounts/clones and empty trees. Assert child
  branch destruction precedes origin snapshot deletion and source deletion is last.
- Partial command/confirmation outcomes, plan true/false and shared-group behavior,
  finished-download references, unknown submission and explicit fresh-preview retry.
- PHP syntax/normal regression suite plus focused forms/CSRF/direct-final/replay/
  capability/one-request/stale review tests; React typecheck, adapter/component tests,
  normal audits/build and generated-member/receipt tests. Verify complete inventory
  beyond one display page, no hidden duplicate locations, two distinct confirmations,
  option reset, missing receipt and uncertainty without automatic replay.
- Required lint/hooks; API static topic exact-once coverage and integration selector
  updates for new files; localization and docs inventory checks. Client regeneration
  and checks use final API provenance and each client's documented commands.

Longer isolated verification after committed review, using normal test-runner and
monitor workflow, with a bounded storage scenario batch:

- Real ZFS source plus multiple backup destinations, rollback-created nested/shared
  history, non-head and empty trees, closed pool coverage and recursive children.
  Assert selected snapshots/branches/trees vanish and retained DIP shells remain.
  Assert live source file/checksum, dataset identity/quotas, VPS running state and
  unrelated datasets/history are unchanged. No production storage tests.
- Plans disabled by default; stale loaded scheduled jobs cannot recreate history.
  With explicit false, verify lock exclusion during cleanup, then a new source
  snapshot, full initial backup into a fresh tree and subsequent incremental backup.
- Reject unavailable target before mutations. Inject a hold or later failure after
  one backup deletion: truthful failed task, preserved remaining history/source,
  reconciled database/node state, and successful fresh-preview retry. Exercise a
  reviewed inventory changed by scheduled work before final confirmation.
- Focused PHP/React bilingual desktop/mobile browser scenarios for the complete list,
  both confirmations and ordinary task/error/return experience. Fixture UI results
  remain distinct from real storage results and external KB capture checks.

Record exact base/head, commands/results, source/input identities, changed files,
remaining limitations and migration/history provenance. Reuse the existing
branching-destroy, branching-shared-snapshot-prune, interrupted-backup and cleanup
fixtures; their current existence is not evidence they passed at this revision.
No tests were run for this proposal.

## Remaining implementation proof, not planning blockers

Product defaults, scope, double confirmation and review-to-delete guarantee are
settled. Before release, A must prove snapshot-consistent preview reads, under-lock
freshness and hierarchy/copy membership serialization in the actual ActiveRecord/
MariaDB environment; complete branch-before-origin command order; resource lock
coverage; and partial confirmation behavior. A/B/D must test the settled normal
HaveAPI stale-error representation and Custom manifest validation. If a gap needs
new lifecycle, schema, node protocol, broad locking or persistent-preview machinery,
return that consequential deviation to the lead before expanding implementation.
No such expansion is justified by the current evidence.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-26-snapshot-removal-plan/
