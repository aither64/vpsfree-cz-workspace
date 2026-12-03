# vpsAdmin coverage model for selective livepatch tracks

## Scope and source identity

This is a read-only investigation of the smallest compatible reporting and
advisory contract for a native-rooted selective livepatch track. It proposes no
source change, build, deployment, module operation, or database migration.

The production selection inspected is vpsFree.cz configuration
`9cec687a676a8648df5f8c2167158d8b3bc5c256` (`flake.lock`), which pins
`vpsadminProduction` to vpsAdmin
`ddfc1510b31c5023205f36deb52b47813c86d28a`. The security-advisories default
remote head inspected is
`5edb29b36cde83750663d6810120209932f192be`. Manager and kernel transition
semantics are corroborated at vpsAdminOS
`7019f933390d65284f5a1b0fc4ce51a35de6f55f` and Linux
`1dfea587406b7dd79973831d1677fb2418e5e9aa`.

## What vpsAdmin records today

The node reporter emits security-evidence schema 1. Its kernel object binds the
report to `boot_id`, estimated boot time, booted and reported releases, Linux
source revision, configuration digest and command line. It separately reports
booted/current system closures and booted/current vpsAdminOS, vpsAdmin and
nixpkgs identities. This distinction is sound: `/etc` may describe a system
activated after the running kernel booted.

For livepatches, the reporter enumerates directories below
`/sys/kernel/livepatch`, treats every directory as `loaded=true`, reads only the
`enabled` and `transition` sysfs flags, and enriches the row from the booted or
current `livepatch-monitor.json`. The resulting module fields are:

- module `id`, monitor `kernel_version` and scalar `patch_version`;
- `loaded`, `enabled`, `transition`, userspace `applied_at`, and nullable
  `verified_at`;
- nested `patches` with only `name` and scalar `version`.

The production reporter does not populate `verified_at`. It does not read
`replace`, a module byte digest, a track/set identity, a coverage manifest, fix
IDs, omissions, or configured-but-not-yet-loaded stages. The nested patch names
have no declared fix/CVE semantics. A sysfs module with missing monitor metadata
still produces a row plus an evidence error.

The API persists one immutable event or mutable current snapshot. The relevant
tables are `node_kernel_evidences`, `node_kernel_livepatches`, and
`node_kernel_livepatch_patches`. Their HaveAPI resources expose the same fields
and filters. Snapshot revisions cover the assembled report, so current fields
are tamper-evident as a bundle, but the bundle cannot attest information that
the reporter never supplied.

### Current event inference

`StableState` considers the livepatch observation complete when every reported
module has non-null loaded/enabled/transition values and there are no related
collection errors. A module is effective only when it is loaded, enabled, and
`transition == false`. A stable public baseline also requires a known boot and
no module in transition.

The recorder compares each complete observation with the last public stable
kernel event:

- a new effective module produces public `livepatch_change/applied`;
- disappearance or stable disablement of a previously effective module can
  produce public `livepatch_change/removed`;
- a release change outside a transition produces
  `reported_release_change`;
- other module/release differences, including pending transitions, produce an
  internal `livepatch_inventory_change` snapshot.

The only livepatch action values are `applied` and `removed`. There is no
pending, reversed, cancelled, stalled, or partial action. In particular, if a
forward transition starts and is reversed before it ever becomes the stable
public baseline, the history contains inventory observations but no semantic
cancel event. `applied_at` is when userspace noticed stable state, not the exact
kernel transition instant.

No kernel health contract exists in this path. The reporter records relevant
panic/Oops sysctl settings, but it does not read `/proc/sys/kernel/tainted`,
record an Oops/warning incident, or state livepatch eligibility. A canonical
looking reported release is therefore indistinguishable from complete canonical
coverage at the API boundary.

## What security-advisories assumes today

The collector reconstructs the same module fields and consumes boot,
`reported_release_change`, `livepatch_change`, and internal inventory snapshots.
For one CVE dossier, `accepted_livepatches` contains exact tuples of:

`id`, `patch_version`, `kernel_version`, `kernel_source_revision`, and
`vpsadminos_revision`.

The evaluator requires the module tuple, the booted kernel release, and a clean
matching booted **or current** vpsAdminOS revision. A present Linux revision must
match, but a missing Linux revision is accepted. It does not inspect the nested
patch list, a module digest, fix IDs, omitted fixes, or a coverage manifest.

A loaded, enabled, non-transitioning accepted tuple can mitigate that dossier's
CVE. A first-time transition cannot start mitigation. Existing mitigation is
preserved through a narrowly checked atomic replacement only when both exact
tuples are accepted and the outgoing side was already protecting the same boot;
ambiguous or unreviewed transitions end protection. A reboot or changed boot ID
resets all livepatch state.

Version classification otherwise uses `reported_release` before
`booted_release`. This is the dangerous ambiguity for an alternate track: a
selective module that publishes a canonical-looking uname can satisfy ordinary
version-range logic even though it deliberately omits one or more fixes.

## Minimum additive evidence contract

Structured coverage must be authoritative. The uname is only a unique
human/operator track label. An alternate label must be outside the canonical
release namespace, must never equal `6.12.113.N`, and must not be interpreted as
the fixes associated with a canonical ordinal. During a mixed-version rollout,
choose a label that the old version classifier rejects as unparseable so an old
consumer fails to `unknown`, not to false coverage.

One report needs a coverage envelope in addition to the existing kernel,
deployment, software, module and error fields:

```text
coverage:
  track_id                  stable lineage namespace; canonical and selective differ
  coverage_id               immutable configured set/plan identity
  coverage_digest           SHA-256 of the canonical coverage manifest
  configured_module_ids     exact ordered stages expected for this set
  omitted_fixes[]           { fix_id, reason }
  state                     stable | transitioning | partial | unknown

livepatches[]:
  id                        current module ID
  module_digest             SHA-256 of the exact .ko bytes
  replace                   exact sysfs replace value
  loaded/enabled/transition current observed state
  included_fix_ids[]        exact manifest fix IDs supplied by this module
  existing version/time fields retained for compatibility

boot_health:
  boot_id                   must equal kernel.boot_id
  state                     healthy | degraded | unknown
  taint_mask                integer or null, with decoded flags when known
  eligibility              eligible | ineligible | unknown
  reasons[]                 stable machine-readable reason IDs plus operator text
  incidents[]               incident records for this boot only

incident:
  id, kind, reason
  first_observed_at, last_observed_at
  source, source_digest
```

The coverage manifest digest must bind the native base identity, track and
coverage IDs, ordered expected module IDs and byte digests, each module's
included fix IDs, and every omitted fix with its reason. The evidence snapshot
revision then binds that immutable manifest to the exact runtime tuple:

- boot ID, booted release and Linux source revision;
- booted system closure and clean booted vpsAdminOS revision;
- track/coverage ID and digest;
- exact observed module IDs/digests and per-module
  loaded/enabled/transition/replace state; and
- same-boot health and incident evidence.

Keep the current activated system identity separately. It is useful deployment
provenance, but it must not substitute for the booted tuple. If a module comes
from an activated successor closure, its byte digest and manifest identify the
artifact without pretending that the successor kernel booted.

The report should include the configured module list even before all stages are
loaded. Otherwise an observed stable prefix is indistinguishable from the
intended complete plan. `partial` is therefore an honest plan state, not an
error and not full coverage. Unknown metadata, a digest mismatch, mixed tracks,
or conflicting included/omitted fix IDs makes the envelope `unknown`.

At the relational API layer, the smallest faithful shape is additive columns
for the envelope on `node_kernel_evidences`, `module_digest` and `replace` on
`node_kernel_livepatches`, normalized per-module included-fix rows, normalized
per-snapshot omission rows, and normalized per-snapshot boot-health/incident
rows. Reusing the existing `patches(name, version)` rows would preserve their
current ambiguity and cannot associate an omission with the set. All new
resources need the existing Node/snapshot/source filters and revision binding.

## Effective coverage and advisory rules

For a snapshot with an accepted exact boot/track/coverage tuple, vpsAdmin's
effective fix coverage is:

```text
union(module.included_fix_ids)
for modules where
  module digest belongs to the accepted coverage manifest
  loaded == true
  enabled == true
  transition == false
  replace has the qualified value
  module belongs to this exact boot, track and coverage digest
```

It is never the highest uname and never the highest patch/module version.
Configured but unloaded, disabled, transitioning, wrong-digest, wrong-track,
or wrong-boot modules contribute no new coverage. A fix present in both the
included and omitted sets is invalid evidence. An intentionally omitted fix is
not covered. Missing or untrusted structured evidence is `unknown`.

Each dossier should declare `required_fix_ids` and accepted structured coverage
tuples/manifests for the relevant native build. A CVE is covered only when all
its required fix IDs are in the effective union. This lets several stable
additive modules jointly satisfy a CVE without claiming that the node has the
canonical tip. Existing `accepted_livepatches` remains a legacy path for
previously reviewed canonical reports; it must not admit a selective track.

Advisory release-range evaluation must use `booted_release` for native kernel
source coverage. Once a livepatch/track label differs from the booted release,
`reported_release` is display and predecessor-state evidence only. If a
non-native label is present without accepted structured coverage, the result is
`unknown`; it must never be compared with canonical fixed-version rules.

A transition cannot start a mitigation interval. An already established
per-fix interval may survive a transition only under the current conservative
same-boot rule: the exact outgoing and incoming manifests are accepted, both
contain every required fix, and a previously protecting module remains the
proved counterpart. Otherwise coverage becomes unknown/absent until a stable
snapshot. A cancelled forward transition that never reached stable coverage
must not create a mitigation interval.

Boot health is a separate result dimension. A CVE can be covered by an accepted
stable module while the same boot is degraded or tainted; report both facts.
Do not call that node fully patched, healthy, or generally eligible. Conversely,
a later independent CVE can be covered by its exact active fix even though an
unrelated fix is omitted or an earlier incident makes future activation
ineligible. Health affects operational eligibility, not the truth of exact
per-fix code coverage already observed.

## Boot epochs and incident handling

A reboot begins a new epoch. No livepatch, omission, health, eligibility, or
incident state is carried across a changed boot ID without fresh evidence. A
zero taint mask alone does not prove that no incident occurred; if the incident
source is unavailable, health is `unknown`. An Oops/TAINT_DIE report makes the
epoch degraded and ordinarily ineligible, with its first/last observation and
source digest retained.

If policy permits a deliberate selective operation on such an epoch, the
manager preflight and receipt must bind the exact boot ID and current incident
digest. A new incident or changed digest invalidates the preflight. This scoped
decision does not rewrite health to healthy and does not turn omitted fixes into
coverage.

## Pending transition, cancellation, and recovery

The exact Linux behavior is important to tracking. While a transition is
pending, writing the opposite value to that module's `enabled` file calls the
ordinary reverse transition path. It flips the target and lets tasks reconverge
through normal consistency checks. It is not force, does not repair the
incident, and can itself remain pending. The current vpsAdminOS qualification
helpers reverse by writing `0` to `enabled` and wait for reverse convergence;
configuration rollback by itself does not unload or reverse a live kernel.

vpsAdmin can infer useful observed lifecycle events from successive snapshots:

- `transition_started_forward`: `enabled=1, transition=1` from a stable origin;
- `transition_reversed`: the same pending module changes to
  `enabled=0, transition=1` before forward stability;
- `transition_cancelled`: convergence returns to the exact pre-transition
  stable effective set without ever publishing the forward target;
- `applied` or `removed`: only after a new stable boundary is observed.

These events need the module ID, track/coverage tuple, boot ID, direction and
the observed interval. Without a manager receipt, they are observations rather
than exact action times. Reports missed between two stable samples cannot be
invented as cancellation.

The reusable operator process is:

1. Under the managed operation lock, preflight the exact boot, track, coverage
   and incident digest; inspect existing transitions and overlap between the
   next module's changed functions and task stacks.
2. Load one stage only. Wait for its exact module/digest to reach
   `enabled=1, transition=0` before the next stage.
3. If an accidental forward transition is still pending, write the opposite
   enabled value through that same lock and wait for safe reverse convergence.
4. For a reverse blocker, inspect task `patch_state` and stacks. The relevant
   blockers are tasks still in the patched state with a function that is about
   to be unpatched on their stack. Never force and never remove the module.
5. If reverse cannot converge, keep the transition and partial coverage visible,
   disable future autoload, fence/fail over as required, and reboot into an
   approved native-fixed generation. A configuration rollback alone is not
   recovery.

## Compatibility and rollout order

Use explicit schema/version gates so older software fails closed:

1. Add database columns/resources and make every API server accept both reporter
   schema 1 and the new structured schema. Old reports retain their current
   canonical behavior; missing structured fields never imply selective
   coverage. Because the HaveAPI contract changes, implementation would require
   the repository's Go/Rust/TypeScript client synchronization assessment.
2. Roll out the API everywhere before a new reporter sends the new schema.
3. Roll out the vpsAdminOS manifest/manager and reporter. Until a fresh report
   arrives, the new fields remain unknown; do not synthesize them from uname or
   old patch names.
4. Update security-advisories to collect the new typed resources and bump its
   raw evidence/evaluation formats. Use a new dossier schema for
   `required_fix_ids` and accepted coverage manifests so old tooling rejects
   selective dossiers instead of ignoring their contract.
5. Only then qualify and activate an alternate track. Verify the API and
   advisory result on the exact fresh boot/track/coverage/health tuple before
   relying on it.

The safe mixed-version matrix is intentionally asymmetric:

- old reporter -> new API/tool: legacy canonical evaluation only;
- new reporter -> new API -> old advisory tool: the alternate label must yield
  unknown and selective dossiers must be withheld;
- new reporter -> old API: unsupported, so API deployment comes first;
- selective module with any consumer lacking structured support: not eligible
  for coverage claims.

Reporter rollback is possible because the new API still accepts schema 1, but a
selective node then becomes unknown after its last trusted structured snapshot
expires or a new observation lacks the contract. Do not roll the API back until
new reporters are reverted and no selective evidence depends on it. Tooling
rollback must withhold the new dossier schema rather than relabel it. Manager or
configuration rollback does not change the live kernel; reverse the exact track
under the managed lock or reboot.

No existing database row needs to be rewritten as selective evidence. Leave
legacy rows legacy, add null/default-free fields, and require a fresh new-schema
report for every structured conclusion. Historical alternate coverage without
such evidence remains unknown.

## Exact source locations inspected

At vpsAdmin `ddfc1510b31c5023205f36deb52b47813c86d28a`:

- `libnodectld/lib/nodectld/system_probes/security_evidence.rb:111-145,161-194,403-530`
- `api/db/migrate/20260713120200_add_node_kernel_evidence.rb:3-24,110-137`
- `api/db/schema.rb:1132-1154,1179-1199`
- `api/lib/vpsadmin/api/kernel_evidence/payload_parser.rb:44-81,211-230`
- `api/lib/vpsadmin/api/kernel_evidence/report.rb:5-28,71-153,278-309`
- `api/lib/vpsadmin/api/kernel_evidence/stable_state.rb:5-52`
- `api/lib/vpsadmin/api/kernel_evidence/snapshot_reader.rb:41-93`
- `api/lib/vpsadmin/api/kernel_evidence/snapshot_writer.rb:126-155`
- `api/lib/vpsadmin/api/operations/node/record_kernel_evidence.rb:21-45,84-141,285-340,375-418`
- `api/lib/vpsadmin/api/resources/node_kernel_evidence.rb:6-24`
- `api/lib/vpsadmin/api/resources/node_kernel_livepatch.rb:5-29`
- `api/lib/vpsadmin/api/resources/node_kernel_livepatch_patch.rb:5-30`
- `api/lib/vpsadmin/api/resources/node_kernel_event.rb:6-41,44-80`
- `api/models/node_kernel_event.rb:18-40`

At security-advisories `5edb29b36cde83750663d6810120209932f192be`:

- `docs/evidence.md:1-100,489-583`
- `lib/security_advisories/advisory.rb:148-203,376-382`
- `lib/security_advisories/evidence_collector.rb:250-298,464-527`
- `lib/security_advisories/evaluator.rb:937-993,1012-1117,1143-1154`
- `spec/evaluator_spec.rb:135-158,180-389`

Manager/reversal evidence at vpsAdminOS
`7019f933390d65284f5a1b0fc4ce51a35de6f55f` includes
`os/livepatches/batches/6.12.113/1/qualification/helpers/nfs-sysfs-client-lifetime.nix:240-259`
and the equivalent later-batch helpers. The exact Linux transition semantics are
in Linux `1dfea587406b7dd79973831d1677fb2418e5e9aa`,
`kernel/livepatch/transition.c:184-205,648-692,719-751` and
`Documentation/livepatch/livepatch.rst:95-171`.

## Verification limits

All checks were source/history reads. No schema export, test, build, node query,
module operation, migration, or deployment was run. The proposed field names
and format-version numbers remain implementation design choices; the invariants,
fail-closed query rules, rollout ordering and reversal semantics are the required
contract. Current production boot/module/health state on node5 and node25 remains
unobserved, as recorded in `runtime-evidence.md`.
