# Support/admin/read browser port

Ready for source/quick-check acceptance, 2026-11-30. Browser runtime parity is
pending. P5/P6 remains parked. No index, commit, hook, push, server, VM or
lifecycle action was performed for this package.

Owner: implementer4, session `2026-11-29-ci-test-performance`.
Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-ci-test-performance/vpsadmin`.
Original base: `8df386afd5c32d8c03589fa4bd60f77509780a90`.
Current shared HEAD: `ca1d37e1419451582e1df80afe489d1dcf5789b0`.
All fourteen owned paths below are uncommitted. No migrations or product-code
changes. This is one test-fixture port, with no dependency or action-version
changes, schema change, deployment or integration.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-ci-test-performance/

## Assertion inventory and source boundary

Each key denotes exactly two owned paths:
`tests/playwright/webui/specs/<key>.spec.cjs` and
`tests/playwright/webui/lib/mock/scenarios/<key>.cjs`.

| Key / factory | Original → current tests / textual expect sites | Preserved assertion scope |
| --- | --- | --- |
| incident-escalation / incidentEscalation | 1→1 /117→118 | Full create wizard and status DOM; zero/current/saved/retired policies, draft isolation, positive-limit validation, shared permission, forbidden role, scoped history, diagnostics, EN/CS. Added named creation receipt count. |
| support-pages / supportPages | 8→8 /114→114 | User/admin incident and OOM lists/details/filters; OOM rule CRUD; public/user/admin outages, affected tabs/forms/updates; monitoring roles, acknowledge/ignore, CS state labels. |
| security-advisories / securityAdvisories | 18→18 /164→164 | Anonymous visibility, user affected rows and VPS links, complete serial admin draft/CVE/node/revision/publication/correction/update/outage-link/retraction/deletion workflow; stale drafts and published correction rejection, confirmation/CSRF, empty states. |
| misc-pages / miscPages | 4→4 /55→55 | User reminders and lifetime gating, exact userdata script/edit/deploy/delete, admin lifetime/reminders/console controls, user/admin NAS filters, authenticated redirects and unsupported target rejection. |
| admin-cluster / adminCluster | 11→11 /205→205 | Overview/lists, localized single-option config and cancel, confirmed network enablement/counts/layout, DNS/environment/location/package/item/location-network/IP forms, templates/node forms, evidence ordering/provenance/scope/layout/tooltips, maintenance/news/help actions. |
| navigation-readonly / navigationReadonly | 6→6 /51→51 | Overview/version/news/stats, public/admin Node and pools/system history, object history, chain filters/details and admin navigation. |
| transactions / transactions | 5→5 /37→37 | All four chain states, own/admin filters, session links, detailed payloads, CS labels/concerns and dashboard JavaScript updater. |

All **53 original test names and 743 original assertion sites** were compared
against the exact original base using an assertion-statement multiset plus test
name/order comparison: zero original assertion removals/changes. Current total
is744 sites. The specs only add mockJourney/late-bound fixture initialization
and the one named creation receipt assertion. Incident creation uses the shared
mock-only `waitForTransactions:false` option; it preserves the complete wizard,
submitted options, notification and status DOM assertions. It asserts controller
count `incident.vps.create == 1` instead of waiting for physical execution.

[webui-coverage.md](webui-coverage.md) remains the authoritative 19-script/20-spec
cross-layer disposition matrix. These browser fixtures prove real PHP rendering,
normal sessions/CSRF, JavaScript and UI contracts. They do not prove API
permissions/DB enforcement, actual node execution or data preservation. P2 owns
real-wire C1/auth views/shared VM; the retained real API/backend operation and
storage guarantees stay in their assigned real suites. No physical assertion is
relabeled as passed by a fixture response.

## Finite fixtures and metadata consumers

Every factory returns finite `fixtures`, `state`, `routes`, `session` with
explicit `actionsByRole`. Those declarations are the exact consumed-action
source of truth and feed P2's union from immutable real API role/locale captures;
there is no duplicate action manifest in this evidence. All declared admin/user/
anonymous × EN/CS projections pass. P2 confirmed the final shared projection
contains18/217/325 actions; capture/provenance ownership remains P2.

Synthetic identities are admin1/user2, actual captured levels99/1. Topology is
env11/location12/node13/pool21; support VPS101; incident-created VPS102; secondary
admin node23/location22. Fixture roots consumed by existing specs:

| Factory | Fixture roots / finite state |
| --- | --- |
| incidentEscalation | `incidentPolicies`, `vps`, `osTemplates`; two current policies, exact five raw-override saves, saved report variants201–207, one authored stopped creation. |
| supportPages | `support`, `vps`, `osTemplates`; mailbox201/assignment202/incident203/rule204/OOM205; UI rules211/212; outages301–303 and updates304/305; monitors401–405; export501. |
| securityAdvisories | `securityAdvisories`, `vps`; published201/202, hidden203/204, UI-created205; CVE/node-status/revision traces; update1001; links1101–1103 and outage301. |
| miscPages | `adminMembers.managed`, `storage.datasets.nas_list`, `networking.hostAddresses.user_ptr`, `vps`; managed user3/payment701/state702/userdata703; NAS41/routed IP52/host53. |
| adminCluster | `clusterAdmin`, `osTemplates`, `cluster`, `kernelEvidence`; explicit networks51–53/package72/item73/DNS61/location33/news94/help95; reported/reconstructed events601/602 and evidence603. |
| navigationReadonly | `newsLog`, `objectHistory`, `transactionChain`, `node`, `location`; overview news601/history602/chain701/transaction702. |
| transactions | `transactions.userSession`, `transactions.states`; session801, chains810–813/transactions820–823 with authored state/label/payload variants. |

The overview helper is confined to these seven consumers. `supportSeed`,
`supportVpsReads` and `submitted` supply their explicit read-only form rows and
exact submission predicates. No generic CRUD, permission, auth, token, node or
queue engine was introduced. Owner3's private VPS helpers are not imported.

Mutations require exact namespace/key/value bodies, exact synthetic identity,
cardinality1 and declared ordering. Missing, extra, unknown, duplicate or wrong
identity requests persist in the strict Scenario journal and fail verification.
Cancellation/invalid-CSRF/forbidden paths have no authorized mutation route.
Navigation/transactions contain GET routes only. Background/poll reads have
explicit finite bounds. Authored stale-revision failures preserve state; no
permissive success fallback exists.

Wire rows use resolved Resource associations and exact nested path_params.
Convenience `*_id` fields absent from actual output declarations were removed;
actual scalar raw IDs/object IDs remain. Root responses carry their own path
arguments. Nested submitted resource IDs are replaced with the authored resolved
association in returned rows, including OOM rules and outage updates.

Admin configuration uses P2's `configurationRows({role,language})` hook for only
the two explicit old browser-seed options, `incident_policy_fixture_alpha.mode`
and `warning_limit`. It appends to actual role/locale configuration, preserving
required session configuration reads. The original three mode saves are
observe/notify/observe. No shadow configuration endpoint remains.

## Completed quick checks

All commands ran in the session worktree with no listener, database, VM or new
dependency setup. Node uses the repository flake inputs:
`nix shell --inputs-from . nixpkgs#nodejs -c node ...` (24.22.3).

- PASS original assertion multiset/test-name comparison against the exact base:
  all53 names/743 sites retained; only one creation count assertion added.
- PASS final14-file syntax/whitespace, seven Scenario initializations,
 384 unique finite route declarations with acyclic existing prerequisites, and
  every declared EN/CS role action projection. Final combined batch2.2s.
- PASS `node .gems/p2-support-contract.cjs`:89 bounded assertions,0.60s. Covers
  exact OOM CRUD/resolved VPS, DNS CRUD/readback, maintenance lock parameters,
  exact userdata script/deploy/delete, incident creation/five draft saves and
  other-policy isolation, advisory create/CVEs/node revisions/publication/
  stale-draft+published rejection/correction/clear+restore, plus duplicate,
  missing required remainder, wrong order/field/identity and read-only rejection.
  These are fixture-contract checks, not production authorization proof.
- PASS final network-free actual packaged PHP:489 finite initial GET responses
  across16 factory-role combinations, recursive typed ResourceID associations,
  warnings converted to exceptions and an explicit no-network client. The
  export+probe batch1.58s. This parses authored initial state; browser execution
  and complete mutation receipt rendering are not claimed.
- PASS owned `git diff --check`; untracked scenario whitespace also checked.

The parser uses PHP8.4.28 at
`/nix/store/cc1v0h3rik5qjx5nbjkkqrjxyzd3qznn-php-with-extensions-8.4.28/bin/php`
and existing packaged Composer client at
`/nix/store/4g3ibpq7ydg13ri2gs2i5lrhfdmsy3l2-vpsadmin-webui/vendor/autoload.php`.
The transient check scripts/input are ignored, untracked `.gems/` files:

| File | SHA256 |
| --- | --- |
| p2-support-contract.cjs | 4b5791aef5c136fd5f8c239096e2abd8d49e6d4067101abd7ea0dbf19ebb7d22 |
| p2-support-export.cjs | 2727ea9237b21806a4819e84d3e247064c353ef93faf76d86c07c657a4c0f1d1 |
| p2-support-parser.php | 6ed89a1c6127549a24368281e5e6c7d32cb4508f207db1fda6802b3e5f2ae662 |
| p2-support-parser-input.json | ab3801c142e1de25e63a8220a96395d3a70431107afc4d707bcb69d9aaca2124 |

Earlier parser failures were diagnosed and corrected in one affected source
batch: missing actual referenced `.show` declarations, duplicate ResourceID
aliases, and the **derived projection's** omitted user IP-assignment action.
P2 verified that action already existed in immutable raw user metadata and
regenerated the union. No borrowed admin permission, new capture, assertion
deletion or product change was needed. Restart transport retries were reconciled;
no interrupted children or checks survive.

## Source identity and next dependency

| Owned path suffix | SHA256 |
| --- | --- |
| specs/incident-escalation.spec.cjs | 6d5ba0ffe199ac8e8f4c9a343cfd717f5245fade05ddfb7eb2ec0a561116bfed |
| lib/mock/scenarios/incident-escalation.cjs | 81cd279f506c40991f4f34f80a8d9a25ab57f22ff4cce26f909e93079ee0b3e7 |
| specs/support-pages.spec.cjs | ca515710a831a30f4e2162af2bac641c1dafcb27888fd9e7d917afd27cbb5111 |
| lib/mock/scenarios/support-pages.cjs | b2b60f4c2581a64c1b1887c71feb183665ab2bc39d1ef166d7d4cf94b36b9087 |
| specs/security-advisories.spec.cjs | 42af62cb11fc67ad55b4b9f8ded8d118c2c75930d6a656f4373d53b6bd7988ef |
| lib/mock/scenarios/security-advisories.cjs | d7fed5df81b52540dfbac4b7ddc6f9f682bb8529a68192d7ab6c83e22af561f1 |
| specs/misc-pages.spec.cjs | 4f180d0990efb998a71068d9018dc71136b5ec3614a2becc3d1ac0115540c146 |
| lib/mock/scenarios/misc-pages.cjs | 0a99eb7bf98c01e5410fe095be38c0f0f23c83d6287c3aead90f5ee6b5ba94e5 |
| specs/admin-cluster.spec.cjs | 6488fb49a24c0a9ee9e566f45e9a4dc84a3366486250b143b09bcb3db95fa6e1 |
| lib/mock/scenarios/admin-cluster.cjs | f224836953b0a8ef062349859a5950d160975561fcc63cbfad3c528866cf7ce9 |
| specs/navigation-readonly.spec.cjs | 0bb535a6c107b6504bf201b21b9058e45ac33d3719542069e8fbadbd1596ee0e |
| lib/mock/scenarios/navigation-readonly.cjs | aa3a7d2274c3621f9ce1ffa6c87f3790bdc2cf9198997ba9b288cdcd083e436d |
| specs/transactions.spec.cjs | bc01a5c6538b79e81a3534877681d8bad104ab7a68040f9428f9de2773aa95f1 |
| lib/mock/scenarios/transactions.cjs | 4588a915c9b511a2ecc674bacb16304736fc1a6b1589d58c78d0772cc4157c8d |

Prefixes in the table are relative to `tests/playwright/webui/`.

No source blocker remains. Lead accepts source/quick evidence and controls the
exclusive commit window. P2 owns final shared registration/metadata/VM wiring.
The feature-registration gate permits that wiring once all old-to-new assertion
dispositions and quick contracts are ready, while runtime parity remains pending.
After all intended source/docs commits and the complete quick pass, independent
final review precedes long packaged mock-browser/real-wire/backend verification.
This evidence is source readiness, not whole-branch readiness or runtime parity.

Authoring instructions already live in tests/README.md and routed testing guide
under parked P5 ownership; no new documentation framework or permanent probe
harness was added. Review readers use this owner evidence and webui-coverage.md;
future test authors use those repository documents. P5 final P2 documentation
parity and the retained PR-input comparison wait for explicit package resumption.
