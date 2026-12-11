---
lifecycle: archived
---

# 2026-11-26-snapshot-removal-plan

## Dev cluster released; scoped cleanup delivered (2026-12-11)

User explicitly requested “release the dev cluster and clean up”. The sole public
`vpsadmin-devcluster reset 2026-11-26-snapshot-removal-plan` command, original63617/
PID3961923, completed exit0 in27.817295s and was joined. It stopped the exact owned
runner/guests and removed this disposable cluster's disks, fixture data, private
credential bundle, applied/configuration metadata and socket directory. No second
reset, private lifecycle helper, manual cluster-state deletion or metadata rewrite
was used. [Original lead reset](e-cleanup-20261211/lead-reset.json); raw output stays
in its private capture outside the portal.

All six session-owned fixture/Vite registrations were stopped through ordinary
public service commands (E75211 exit0); the remaining cluster service registration
was stopped after reset (E37714 exit0). The service registry is empty and all7
history entries are retired/stopped/errornull. Exact before/after process proof
accounts for52captured PID/start identities (38cluster+14fixture/Vite), all absent;
all7cgroups are absent/unpopulated, no matching host mount remains, both exact
cluster path and `/tmp/vpsfree-devcluster-aa584d446b52` are gone. Public status
returns schema2/foundfalse/kindvpsadmin. [Service results](e-cleanup-20261211/service-stop-results.json),
[post-reset effects](e-cleanup-20261211/post-reset-process-proof.json).

After consumers ended, E removed35proved obsolete owned rootlinks and4reproducible
recursive derivation dumps. All39deletion paths are verified absent. Their measured
allocated file total is110469120bytes (about105.35MiB); this is not a measurement
of cluster-disk space reclaimed or Nix store collection. No `/nix/store` paths
were directly deleted and no global GC/shared temporary-directory sweep ran.
[Cleanup plan](e-cleanup-20261211/artifact-cleanup-plan.json), SHA256
3e6dedc9247b7833071f08ebb626f272b07fdaf617e5fca18637c7a47790732a;
[cleanup result](e-cleanup-20261211/artifact-cleanup-result.json).

One candidate root remains at`gcroots/e-s-refresh-ad4-source-20261209/result`:
its exact path lacked provenance in the bounded creation receipts, so it was
retained. Peer roots/caches, screenshots, source checkouts, merged/retained branch
refs and compact result/review/lineage records were preserved. No broader cleanup
or future background task is queued. Eallcommands/effects are joined and settled;
cleanup accepted with this explicit retention limit, capacity returned after
compact record reconciliation and concrete follow-up ownership retained.

- [x] Exact cluster/registration ownership and no active consumers verified.
- [x] Cluster released; seven registered resources stopped; paths/processes/mounts absent.
- [x] Proved obsolete owned roots/dumps removed and compact evidence retained.

The dev preview URLs are no longer running. The initiative itself remains active
and open: cluster release/cleanup did not archive, delete, stop or finalize the
session. No source changes, deployment or new tests were performed.

## Configuration vpsadmin channel merged (2026-12-11)

User requested “please update vpsadmin channel in vpsfree-cz-configuration, so that I can deploy it”, then explicitly approved “merge vpsfree-cz-configuration as well”. Delivered configuration/master commit `904b1953087aaa8ac501277338d94da7e35a5ede`, tree`6ab5326f0a833f2c291e134af3580ddeea63c38d`, on freshbase`ffbe893b6e74537d265bb646ad036d567259d6a0`. Normal ff merge/Nix hooks/SSH push and exact authoritative feature/default equality passed; original root62855 joined exit0. Claim`0c267fd6-cdc6-4485-94bf-9d711ed3ed64` released and resulting state verified. [Integration receipt](.merge-lead/config-integration.json).

Channel`vpsadmin`, role`vpsadmin`, maps only to`vpsadminServices`. Its pin changed from`f2192db212dedd32bf4deec631154c3055c757f4` to merged backend`e2f040390e5b8052ed2519f24ac1b1614e0cd0ac`, NAR`sha256-BiPgMPOs+xWCNqJo4EY5I14nFA+L6slmeVDb/uPnSwg=`. Sole changed file is`flake.lock`,+3/-3: lockedrev/time/NAR only. Root independently verified all68other nodes and all follows unchanged, including OS/node/React channel inputs. Normal confctl-generated changelog/message retained. This is mechanical pin-only content, so standalone substantive review/build was not required.

E ran the normal repository Nix/confctl channel updater and mandatory Overcommit0.76/Ruby3.4.12 hooks; Nixfmt/commit-message/pre-push checks passed, expected generated-message TextWidth warning left unchanged. Channel readback, complete JSON graph scope, diff cleanliness, exact stable patch/message equivalence and clean source/target passed. Initial missing hook-gem setup was reconciled normally, without bypass. Configuration master advanced during preparation only in the devWorkspace node; original generated6607 update was retained and cleanly replayed onto that baseline as the single final904b update. [Owner handoff and original graphs](.e-config-vpsadmin-channel/handoff.json).

- [x] Scoped normal channel update, generated commit/hooks and lock/pin verification.
- [x] SSH feature publication and approved configuration/master integration.
- [x] Exact remote proof, released short claim, joined effects and deploy-source handoff.

The user can deploy from updated configuration master. Prepared checkout is`worktrees/2026-11-26-snapshot-removal-plan/vpsfree-cz-configuration`. No build, dry activation, deployment, live query, machine reservation, lifecycle or cleanup action was performed. E recordwriter/capacity returned with configuration/failure/provenance ownership retained. No eligible configuration default-push CI runs were present in the one initial snapshot.

Backend/master run48751972597/attempt1 at e2f now has runtime terminal **SUCCESS**. All registered post-merge backend/HaveAPI/Rust/TypeScript/React runs have passed; Go/configuration had no eligible workflows. Current-run qualification artifact inspection is ACCEPTED:40 unique required scripts/40success exactly once,22 successful parents, all5 selected physical-removal examples,62 matching raw events and44 hash/reference-complete evaluated inputs. Selection and native producers both originate this same masterrun/attempt1. Final qualified/native_complete true, errors[], localchecks success and runner0. Baselinee269/run48359708017/a1/policy2 remains cumulative provenance; this is actual currente2 execution, with no dcdc/71 outcome composition. [Accepted receipt](.ci-a-48751972597/qualification-receipt.json) SHA2567c294e702e07bbb05644774e48dcfaa31aecc25f70899ce32efdc18e3c58e2a8; [original final artifact](.ci-a-48751972597/qualification/qualification.json) SHA2569b4300be8b3542f5011b7ff21e7b353e484afed8ee7b0fd72a960d8f6543a98e. All owner retrieval/comparison handles are joined, compact A/packet records settled and capacity returned; no new tests or runtime actions. Source changes, services, guests, credentials, data, roots and branches remain retained; session stays active/open.

## Integration and TypeScript publication delivered (2026-12-11)

User approval: “okay, good enough. merge it all. the typescript client can also be published and consumed by the react ui.” All six intended feature repositories are integrated into their approved remote defaults. Ordinary fast-forward merges and SSH pushes completed, exact remote refs were verified, and every short merge claim was explicitly released before CI/records. No production deployment or session lifecycle/cleanup was performed.

| Repository | Default | Integrated head | Authoritative operation receipt |
| --- | --- | --- | --- |
| HaveAPI | master | `b7be2b728b8c357fffd6ba612c3ae5c29b1b55d0` | [Integration](.merge-lead/haveapi-integration.json) |
| vpsAdmin API/PHP/storage | master | `e2f040390e5b8052ed2519f24ac1b1614e0cd0ac` | [Integration](.merge-lead/backend-integration.json) |
| Go client | master | `30ecb10f342b3504d74a9624608ac6cc67b4e363` | [Integration](.merge-lead/go-integration.json) |
| Rust client | main | `301d3ab1f5c1663aee64e95cec75c5360fd1ace2` | [Integration](.merge-lead/rust-integration.json) |
| TypeScript client | main | `957b5992a077823f3ae3f6b4315e25f26a9d49e9` | [Integration](.merge-lead/ts-integration.json) |
| React WebUI | main | `ecc8a589fe18f5e47de3aa99ecd04ed5ccf9a059` | [Integration](.merge-lead/react-integration.json) |

TypeScript **0.8.0** is published on npm and consumed by React's normal manifest/generated lock/registry provenance. Actual metadata HTTP200 and349946-byte download match the retained immutable tag-workflow archive SHA256 `a674189913ec78b3e638be54b2c86269bee6d3de09b3813519b304f220d6e533`, with recorded SHA512 integrity and1396 verified members. Tagv0.8.0/source957 and release run48750638853/attempt1 passed after one protected-environment approval. All1388 runtime/declaration files match the earlier tested development SDK; only package identity/lock provenance differs. RegistrygitHead is omitted and is not invented; source binds through exact artifact equality. [Actual registry intake](d-react-registry/registry-intake.json), [release approval](.merge-lead/ts-release-environment-approval.json), [content comparison](.merge-lead/ts-tag-artifact/c-content-comparison.json).

The first registry404 was resolved after exact publish logs explicitly reported asynchronous npm processing and a later sole-owner intake succeeded. No republish, repack, retag or workflow rerun occurred. Local/workflow archive checksum difference was confined to the generated manifest's0600/0644 tar mode/header checksum; all file contents were identical. A stale local installed SDK was detected before tests, retained outside the checkout and replaced through ordinary installation. All154 retained cachefiles remained unchanged.

React PR[338](https://github.com/vpsfreecz/vpsadmin-webui/pull/338) is **MERGED** with mergeCommit/head `ecc8a589fe18f5e47de3aa99ecd04ed5ccf9a059`. Root made one final factual body update; remote bytes equal SHA256 `ee1d4d693faabb86e3455a91579af4130dcf10cab69613974914727f4aef3152`. [PR proof](.merge-lead/react-final-pr.json). Final history has one published-SDK input commit7c650734 and the owning featureecc8, with no migrations, temporary archive/override stream or fixups.

Independent affected final reviews were accepted: [backend](review-T-integration-backend.md), [HaveAPI](review-T-integration-haveapi.md), [React registry/history](review-T-integration-react-registry.md). No Blocking/Important findings. Backend advisoryB-I1 was closed by a message-only correction, preserving reviewed tree. React advisoryR-I1 was closed by the exact one-sentence SDK documentation correction; all other tracked bytes equal reviewed/build1d93. [React narrow closure](d-react-registry/ri1-successor.json). No repeat review or unchanged test campaign was needed for those direct corrections.

Verification: original final dcdc CI40required scripts/22parents/all5physical examples remains literally attributed and independently accepted for unchanged feature guarantees. Backend successor additionally passed actual Guzzle7.18 PHP/OAuth28tests/332assertions and realResponse/getMeta parity; YARD/Guzzle package identities were not relabeled equal to the deployed graph. HaveAPI current-input Go99examples/lint/normalhooks passed; minimal master-based successor preserves current default tooling/version policy and excludes unrelated release history. No new HaveAPI release, generator repin, API export or client regeneration was needed. Original3e16 public producer ref/0.32.2 provenance remains truthful and retained.

React with the actual installed registry SDK passed138tests, app/E2Etypes, docs/lint/format and ordinary production build at clean1d93 (27.943s, honest Git metadata). Finalecc8 differs only in the corrected sentence and passed affected docs/format checks. All app/adapter/parser/e2e/BFF/flake and SDK runtime/declaration bytes preserve original890 behavior. Old finite/realOAuth/BFF/v3 UI receipts remain old-source evidence; no new cluster deployment or current-head runtime qualification is inferred.

- [x] User merge/publication approval recorded for the six repository/default targets.
- [x] Fresh targets, complete histories, migration inventories and required affected reviews/closures accepted.
- [x] TypeScript0.8 published and exact registry package consumed; temporary React SDK override removed.
- [x] All six default integrations, SSH proofs, PR338 merge and explicit claim releases settled.
- [x] All registered normal post-merge CI terminal outcomes passed; exact current-master backend qualification accepted (40scripts/22parents/all5physical examples).

Post-merge observations: Go0eligible workflows/localchecks-only; Rustmain48749514613 passed; TSmain48750503610 and release48750638853 passed; all four HaveAPI/master runs48752668670/48752668666/48752668742/48752668632 passed. Backend/master Rubo48751972816/i18n48751973009/PHP48751972669/API48751972624 passed; main48751972597 passed and its exact current-master qualification artifacts are accepted. React final head ecc8 has all7/7 received successful outcomes, including main smoke48756046398. No React terminal results remain pending. Exact runtime registrations and received outcomes are retained in `.merge-lead/react-final-ci-monitor-*.json`; no additional provider reads or old-outcome composition.

All original commands/cells/children for integration/release/preparation are joined and settled; owners returned capacity while retaining concrete finding/provenance/effects ownership. Resources, branches, original reports, all7 registered services/5guests/old-new roots/caches/credentials/data remain retained and open. No machine deployment claim was acquired in this merge batch.

The dev cluster remains literally API/PHPdcdc and React890/SDK7313, with previously accepted current12snapshotlocations/2plans, root2populated[3,4,8] and root1/child4emptycontrol. Equivalent backend/HaveAPI integration successors are **not literal ancestry** of the old deployed producer commits; no new package/runtime equality is claimed. Preserve exact applied stores/source graphs through [E receipt](e-review-cluster/typed-list-dcdc-890-20261210/applied-preservation-receipt.json). Old schema/exportdcdc and cardinality688a refs remain retained historical/superseded provenance; obsolete cardinality wire is not separately merged. The initiative stays active/open under the exact-final-registration rules; this delivery does not archive/delete/stop/finalize or clean it.

## Historical verification checkpoint before integration (2026-12-10/11)

User approved “okay. looks nicer than opaque hashes as it is. please rework it.”
Phase: typed-list implementation, verification and development preview complete; integration prerequisites remain.
The sole ordinary services update b2035711-8cde-428e-9989-fef303772416,
original command session4130/PID1406460, is joined exit0 in277.515s.
E applied/preservation/HTTPv3 proof and B/D minimal real PHP/React OAuth/UI checks are accepted. No second update or new source change is selected.

| Package | Owner | Acceptance / current result | Remaining / next |
| --- | --- | --- | --- |
| Typed-list design | architect0 | Settled brief accepted in [design.md](design.md) | Capacity returned; clarification ownership retained |
| API/storage + backend publication/CI qualification | A / implementer0 | dcdc325d/tree ce424 on433;20path CAS and one actual SSH feature publication settled; focused checks pass | Main48664925270/attempt2 final qualification accepted;40scripts/22parents/all5physical examples pass; capacity returned |
| PHP parser/state/forms + finite/live checks | B / implementer1 |19/225 + actual Response/getMeta parity; current prepared-suite81442 and finite22789 accepted12/12 with8 inspected originals | Actual57045/68.715s accepted: fresh admin/memberOAuth,3Ebound HTTPv3 scopes/finalBackChange/6inspected originals/zeroRemoveDisable; capacity returned |
| HaveAPI/generated clients | C / implementer2 |3e16fdb/30ecb10/301d3ab/d5046f71 published; Go/Rust/TS checks, exact Rust docs/package/MSRV1.95 and7313 archive accepted | Capacity returned; HaveAPI actual-default lineage and registry SDK remain pre-merge obligations |
| React + SDK + finite/live checks | D / implementer3 |89004bf0/tree6812 onae58;138focused + types/docs; finite53158 accepted12/12 with16 inspected originals; PR338 OPEN/DRAFT/head890 | Actual40241/40.832s accepted: freshOAuth/BFF/4HTTP200/finalBackChangeEscapeCancel/9inspected originals/zeroRemoveDisable; compact record complete; capacity returned |
| Rooted preparation and preservation | E / implementer4 | Graph51651 and sole build76919 pass; update exit0; exact applied/listener/vendor/current data and HTTPv3 receipts accepted | Direct B/D handoffs sent; compact applied-preservation receipt complete/capacity returned |
| Final independent review | reviewer0 | All six complete ranges/all4 lanes/no findings; whole history/no obsolete streams/no migrations | Accepted; capacity returned |

- [x] Implementation and quick checks committed with normal hooks; all six feature heads published.
- [x] Complete-history/migration inventory and mandatory independent final review.
- [x] Required generated-client checks and both finite browser gates.
- [x] Rooted package preparation and ONE lead services refresh (exit0).
- [x] E final current preservation + actual HTTPv3 projection receipt accepted.
- [x] B then D real fresh OAuth/UI usability and zero-removal effect receipts accepted.
- [x] Main current-head CI and actual cumulative/native qualification inspected and accepted.
- [ ] Compatible registry SDK and HaveAPI actual-default lineage resolved before integration readiness.

Source and review evidence: [T review](review-T-typed-list.md),15914bytes/SHA256
f7319118da2afb285dc1a2d00634f3699efcbe4d22fe71097213aae37dbbc7fe;
[packet](review-packet.md); [A publication](.s-a-typed-list/publication-dcdc/final-publication.json)
SHA38aaec24b906d74394f41cf13b5a6074981d83a9963f48d38b8f8c2aefb7e192;
[C client evidence](C-clients.md); [PHP evidence](S-B-PHP.md);
[React evidence](d-react-evidence.md); [E package/preservation](E-review-cluster.md).
Actual SDK archive7313c161a82887af20fd975e78214b57315ea41d6b30428a179752edbfef19d5
is genuine unpublished development0.7.0/1396members, not the registry release.

[Ready tuple](e-review-cluster/typed-list-dcdc-890-20261210/ready-to-activate.json)
SHA2e01da1263e12edfa7ad5db6908ae8d5a38772e0ba8e47bdf010e65a2eea0749 binds
config3yrni3/systemjk2jv/API6sikz/PHPjxm99/frontend2j4592/BFF50y6 and exact
dcdc/890/7313/OS28f inputs. All old/new roots, source before-bytes/raw index/71refs,
four fixtures and two Vites remain retained. Honest NON-RELEASE build metadata
remains separate from exact source-NAR/Git proof. No source/config/credential rewrite. Actual [PHP live receipt](.t-b-live-dcdc/receipt.json) and [React live receipt](d-react-typed-list/live-890/receipt.json) bind fresh OAuth and zero-removal effects. All contexts/browser/observed processes joined. React retains one API-root ERR_ABORTED with method/start/cause unavailable and no independently enumerated profile-deletion claim. Lead displayed actual PHP final, React desktop review and mobile final originals.

PR338 remains OPEN/DRAFT/main/head890. Root wrote one factual real-v3/CI/screenshot body update, original87177 exit0, fresh remote byte equality SHA bb789769e560d62d224901a73ef91fba68df22cb7e92284d2e9939ff01c89546. [Driver receipt](d-react-typed-list/publication/lead-real-v3-pr-update.json); old publication body/hash preserved as historical.

Current preservation target is12GUID snapshot locations/2plans, all4live dataset
hashes,83 prior historical readers,156 prior DB sessions and6 BFF files, plus
account/preferences/OAuth/resource/credential evidence. [Accepted E handoff](e-review-cluster/typed-list-dcdc-890-20261210/quiescent-public-handoff.json). Prior PHP71 chain91
emptied root1/child4 before this refresh; no human identity is invented and no
restore/reseed is selected. Root2 remains populated[3,4,8] for both UIs (default
plan effect1/keep0); root1 recursive child4 is the empty/no-plan control. Old24/4
evidence is historical. E reports all prior data/auth intact, attributable normal
seed sessions157/158 and pre-activation scheduler chain92; three actual HTTPv3 projections passed and all E handles are joined.

CI: runtime owns all19 exact registrations (15 initial +4 diagnosed failed-job
retries). Latest logical results:15passed/0pending. Main48664925270/attempt2 runtime SUCCESS and exact artifact qualification ACCEPTED.
PHP48664925231/2, API Specs48664925121/2 and React PRbroad48666730296/2 passed.
The other11 checks passed attempt1. Go has0 eligible workflows/local checks only.
Original four failures remain literal: main/PHP pinned-source HTTP504 and API/
React hosted APT-index/package availability before their application assertions.
Accepted diagnoses: [backend](.ci-a-48664925270/failure-receipt.json),
[API Specs](.ci-a-48664925270/api-specs-48664925121/api-failure-receipt.json),
[React](d-react-typed-list/ci-failure-48666730296/diagnosis.json).
Root submitted one existing failed-job retry each, unchanged sources, no dispatch.
All runtime CI observations and native checks/update commands are terminal.
A exact attempt2 artifacts prove40 unique required scripts/40success exactly once,
22 unique successful parents,62 matching raw events and44 hash/reference-complete
evaluated input files. All four local obligations succeeded. Selection/native
producers both originate this same attempt2 at clean dcdc/treece424/flakec869;
cumulative baseline e2695108/run48359708017/attempt1/policy2 remains attributed.
All five serial storage/dataset-snapshot-removal examples passed: read-only preview,
stale/unavailable fail-closed, partial failure/reconciliation/fresh retry, explicit
recursion/stale jobs, retained-plan full then incremental continuation. The complete
committed v3 helper matches the actual evaluated input after standard Nix shared
indentation removal. Final qualified/native_complete true, errors[], localchecks
success and runner exit0. No old71 or attempt1 outcome composition. Work-observation
preterminal performance data is not used as a completion or total-duration claim.
[Accepted qualification receipt](.ci-a-48664925270/attempt2/qualification-receipt.json)
SHA256cee1e6a6663371919a1be260181389b394425e56899ea12d90b30874c565942f;
[original final artifact](.ci-a-48664925270/attempt2/qualification/qualification.json)
SHA2569c4bb06ddb92a06c616d425ec3f92b5827a0ab648820bec741f8cf712159f7a8.
Owner read-only retrieval/comparison and compact A/packet records settled; all
capacities returned with concrete finding/provenance ownership retained.
[Observation record](.t-ci-observation.json), [retry mutations](.t-ci-retries.json),
[activation receipt](.t-services-activation.json).

Merge limits remain: HaveAPI retained1ef9/source0.32.2 diverges from actual
master56068/default0.32.0 (mergebase0e7166a0,18source-only/23default-only commits;
current review covers1ef9..3e16). A compatible published SDK and normal React
manifest/lock/provenance conversion are required before React merge. Next: user review of the verified development UI; resolve those integration prerequisites before any merge-readiness claim. No default
integration or SDK registry release is authorized. Session remains active/open;
no Remove/Disable, stop/archive/delete, cleanup or production action is authorized.

## Revised design proposal — a typed snapshot list (2026-12-10)

User questioned whether a snapshot list alone would suffice. Revised assessment
accepts that simplifying the current envelope is allowed; the prior recommendation
below overweighted preserving it. Proposed response is one existing HaveAPI
nonblocking hash_list in snapshots, rows id/dataset_id/dataset_name/created_at/
label, with typed global metadata manifest_digest and plans_to_disable. No Custom,
resource persistence, separate reads/pagination, mixed rows or nested type framework.
Root/options stay bound to the exact request/context; snapshot count is list
length. Separate dataset rows/per-dataset counts/duplicate counts/raw names are
omitted. Empty selected datasets stop being individually named; root/recursive
scope and total plan effect remain explicit, including an empty snapshot list
with nonzero plan removals. Complete private scope/history/origins/plan identities
remain digest-bound and locked before effects, never client-supplied ID authority.

Existing server DSL and PHP/Rust/TS support the shape; Go needs a bounded fix for
described global metadata on nonblocking actions. This is a smaller change than
adding nested parameter types. New digest domain/review reset, final-source API
export/client sync and PHP/React adaptation/checks/review/controlled refresh belong
to implementation if chosen. Proposed brief is in design.md top; no code/export/
generation/release/runtime/merge work was started or released by the question.
Architect assessment accepted/capacity returned. Current71/b61 and merge/SDK
readiness facts remain literal until a successor is implemented and verified.

## Prior design assessment — nested preview outputs (superseded)

User asked whether the deletion preview should use proper HaveAPI resources/
parameters instead of a custom hash. Architect's source-backed question-only
assessment is accepted and saved in [design.md](design.md), top Proposed section.
Current action already declares a Hash output with typed version/digest; only
manifest is opaque Custom. Fully described nested fields would improve schema
discovery and generated clients (Custom is TS unknown/Rust JSON; Go omits the
generated field), but pinned HaveAPI/server+generators have no general nested
object/list parameter DSL. Typed flat lists exist and model-free resources are
possible; Resource parameters describe associations, not embedded typed arrays.
Separate/paginated lists or mixed rows do not preserve this complete multi-list
review naturally, including empty datasets and a coherent digest-bound view.

Superseded recommendation: retain the one complete nonblocking preview action/current
manifest on the existing stack. Genuine nested schema support would be the
cleaner structural improvement if separately chosen: HaveAPI description/
serialization and Go/Rust/TS generators/runtimes, then API/client/PHP/React sync
and affected verification/review. Merely flattening scalars leaves two opaque
arrays and causes a wire change for limited benefit. Do not mark the preview
blocking, persist it or lazily fetch associations to work around type limits.

This remains a design answer only: no implementation, export, generation,
dependency/SDK release, API transition, merge or runtime action was performed.
71/b61 remain accepted at their literal inputs; the registry SDK prerequisite
is unchanged. Architect/A/C read-only evidence is complete, capacity returned,
concrete clarification ownership retained; no further package is released.

Current clarification (2026-12-10): deletion supports an existing active dataset
with zero current plan assignments. Snapshot/copy/history scope is independent
of plans; preview plan_count/plans_to_disable are zero and the default plan-removal
loop is a no-op. API/storage and PHP/React eligibility have no positive-plan-count
requirement. Qualified71 physical example3 explicitly asserts empty plan
assignments after partial failure, then successfully previews/retries remaining
history deletion (224.8s); source/evidence answer accepted with no new test run.
Normal current-source/active-resource/topology/automation/stale-review safeguards
still apply; deleted datasets or missing source copies are outside this boundary.
No change is needed; merge-readiness/SDK prerequisite below remains unchanged.

## Merge readiness and administrator scope (2026-12-10)

User accepted the preview ("yeah, it looks good now") and asked whether it is
ready for merge, followed by confirmation of administrator-only visibility and
use. This requests a readiness assessment, not integration or SDK publication.

- [x] Backend merge-ready: fresh authoritative SSH default/master remains
  433654d5a0bebb0a34fad695307415a54c19828d; local/candidate/tracking/remote feature
  all equal clean71f82858/tree37b824df. Ancestry is three ahead/zero behind, so
  master can fast-forward. Complete reviewed history, no migrations/obsolete
  fixups/repeated input streams, final qualified CI and live proof remain valid.
- [ ] React merge prerequisite: a compatible published TypeScript SDK and normal
  registry dependency are still missing. Fresh public npm metadata/artifact reads
  found latest0.7.0 lacks preview_snapshot_removal/remove_snapshots and required
  generated types. Current b61 uses the unpublished development archive through
  package.json/lock and Nix packageSourceOverrides; its0.7.0 label has different
  bytes from public0.7.0. Fresh mainae58 and clean local/tracking/SSHfeatureb61
  match the tested/reviewed targets; no rebase need or new product finding.
- [x] Administrator-only confirmed in source and accepted role tests: both API
  actions authorize only User.role == :admin, which maps to level90+. Legacy
  level21 labelled Admin maps to :support and is excluded. React hides the
  component for non-admin/unauthenticated/missing capability; PHP checks its
  admin flag plus both permission-filtered API actions for visibility/direct
  route. UI concealment does not replace the independent API authorization.

Required React preparation: publish a compatible SDK, replace the temporary
archive pin/override with one normal registry dependency update (manifest, lock,
provenance and Nix packaging), then affected checks/review/publication. No SDK
release or source update is authorized by the readiness question. Backend may
be integrated independently after explicit direction for vpsadmin/master.
Retained integration will still require its fresh target/hooks/short claim.

A/D assessments are accepted, all read commands settled/capacity returned. No
branch/source/index/PR/install/check/runtime/release/merge/lifecycle mutation was
performed. Session, populated preview, credentials, data and recovery roots stay
open. References: React package.json85, package-lock.json20/6993 and
packages/frontend.nix15; API resources/dataset.rb519/549 and user.rb140–147.

## Active feedback — snapshot labels and confirmation controls (2026-12-10)

PHP and React corrections are committed, quick-checked, independently reviewed,
applied and verified through fresh real UI flows.
Both now use Dataset / Snapshot (localized creation time) / Label, ID tooltips,
snapshot-only deletion totals and grouped controls. Live datasets/files and all
existing v2 confirmation/authority safeguards remain unchanged. The uploaded
screenshots stayed outside Git.

- [x] Architect brief and main-agent EN/CS prose accepted.
- [x] PHP source/quick/render: 18 tests/171 assertions, 12 finite cases and eight
  originals; lead sampled EN review/CS final. Owning history folded normally.
- [x] React source/quick: 58 focused cases/types/i18n/lint/docs; optional dialog
  width fix b61 is exactly md→lg with default sm unchanged, nine guard tests pass.
- [x] Reviewer0 retained Sol/xhigh/read_only, all four lanes on complete
  433..faa7/ae58..41791 series: no Blocking/Important. S-P1 display-paragraph-only
  correction at71 and b61 width fix directly closed under steps9–10; original
  11292-byte report remains unchanged, SHA d2edef7534f64621cb542c355af1a5f16aa398724ceb04f6e49d97bdb7eda72f.
- [x] Correctly source-bound React63963 PASS70.156s: 12/12 cases, 16 inspected
  ENCS desktop/narrow originals; lead sampled EN desktop/CS narrow final.
  Desktop three controls share one row; narrow groups wrap without clipping.
- [x] A primary promotion71/tree37b824df, native3625 exit0: eight owned paths,
  all3349 blob-mode/index checks,3341 others unchanged, old7eCAS, fresh SSH433/7e.
  E/B received coherent return; livePHP now71, APIad4/React43d8 still applied.
- [x] A/D guarded feature publication: authoritative backend71/default433 and
  Reactb61/mainae58 verified, old leases respected, existing PR338 updated.
  Eight exact-head runs durably registered with runtime-ci; backend i18n/PHPUnit/
  RuboCop and all four Reactb61 runs passed. Main71 final artifact qualification
  is accepted:40/40 selected scripts,22parents and all five physical examples.
  [Observation receipt](.s-presentation-ci-observation.json).
- [x] E actual graph/admission/current baseline/rooted build accepted at
  jjl8q/k35mj/aipb1+i2yx; one lead services update96719 PASS287.647s.
- [x] E applied/preservation accepted: exact jjl8q/k35mj/API-PHP71/Reactb61,
  four non-target descriptors/provenance,24GUIDs/fourlivehashes/plans/history/
  credentials/preferences and all144priorDBsessionfields/fourBFFfiles preserved.
  Two ordinary driver-auth additions attributed; normal seed/OAuth receipts kept.
- [x] B actual PHP71 gate31089 PASS66.329s: fresh admin/member OAuth, real3/5-row
  v2 default/recursive/keep-plan scopes, date/titleIDs/count/2&3 styled actions,
  Back/Change/reset/digest/member/return,12progression POSTs/zero removal orprefs.
  Four actual originals inspected; lead sampled defaultfinal/recursivekeepreview.
  Contexts/browser/native effects settled and demand returned to D.
- [x] D actual React57678 PASS33.745s: fresh admin/member OAuth/BFF, four HTTP200
  v2 previews/current3&5 rows and plan effects, exact applied aipb1/i2yx, corrected
  date/titleIDs/count/rowcontrols/Back/Change/EscapeCancel/member gate. Nine actual
  originals inspected; lead sampled recursive5rowreview/defaultfinal desktop.
  Zero real Remove/Disable/unexpected/prefs/revoke/fixture writes; contexts and
  native/process identities settled. One transaction_chains ERR_ABORTED with
  unknown timing retained as a canceled-read limit, not erased by another run.
- [x] Main backend71 CI48599743175/attempt1 final qualification accepted:
  qualified/native-complete, local prerequisites/runner successful, no errors,
  missing/extra/duplicate outcome or input-binding gap;40scripts/22parents/5physical.
- [x] Deletion-order answer delivered: dependents before origins, backup history
  before source snapshots, existing destroy chains/primitives, live datasets
  preserved; unsupported/external/cyclic topology rejects. Existing qualified
  five physical examples prove ordering/partial-failure retry on their inputs.

Final sources: backend71f82858/tree37b824df/base433, three coherent streams
(API725b unchanged/PHPd6918f/storage71 equivalent replay); Reactb61ad0f6/tree9dd19b46/
baseae58, one unchanged SDK stream and folded feature. No migrations, dependency,
API/storage/SDK/config/OS change. E alone owns actual package preparation; no D
Nix output build. Source evidence links: [A history](.s-a-presentation-history/history-delivery.json),
[S-P1 closure](.s-a-presentation-history/s-p1/closure.json),
[PHP delivery](.s-b-presentation/delivery.json), [React evidence](d-react-evidence.md).

Retain failed91063 (old startup-frozen fixture assets) and92192 (actual md modal
width) separately. Corrected b61 fixture uses registered exacthead checkout,
private caches and served asset/source-map equality. All browser commands and
child identities are settled; fixture servers8eb3/83da/0624 intentionally remain
running. No real Remove/Disable/preference/revoke or fixture mutation occurred;
intercepted mock requests remain literal test evidence.

Next: human review of the corrected preview. Final CI qualification is complete;
no new execution remains assigned. Current fixtures include legitimate
scheduled snapshots, which were preserved through the refresh.
Keep credentials/preferences/sessions/history, old/new roots and recovery refs.
No default integration, SDK registry release or session lifecycle/cleanup authority.

Current delivery: both corrected UIs are applied and their live gates accepted.
Human review may continue after reloading the pages. Exact main backend71
CI48599743175/attempt1 passed under runtime operation
aa7ef36c-55f2-4c36-ab9b-94bc6de1a775 and is fully qualified at71/tree37b824df:
actual auto baselinee269/run48359708017/attempt1/policy2,40unique required scripts,
22unique parents, all5physical,62matchingevents/44bound evaluated inputs, same-run
prerequisites/producer/origin hashes and four archive digests verified. No prior
7e/ad4 outcome was composed into this coverage. All four Reactb61 and three other
eligible backend71 workflows passed. Session lifecycle remains active, with all
registered services/guests/recovery roots retained. SDK registry prerequisite
and explicit default-integration approval remain separate future gates.

CI evidence: [owner receipt](.ci-a-48599743175/qualification-receipt.json)
SHA256 d831f3ab3af9e0d66c69a3836c1c0934ca150bf974d7cb331b1164d18bf230ad;
[original final qualification](.ci-a-48599743175/qualification/qualification.json)
SHA256 1a416c0bb028b1dd572f1e0075a4f5b035254504f06af74b3b4cb36f6ead020c.
Lead checked both exact hashes and sampled source/run/baseline/coverage/physical/
effects. All five serial cases passed, including actual removed snapshots,
dependency/source-last order, held partial failure/reconciliation/fresh retry,
recursive/live/unrelated preservation and retained-plan full/incremental streams.
CI OS/config inputs remain distinct from the retained OS28f live graph. A's
artifact retrieval/native work and minimal records are settled, capacity returned;
concrete failure/finding ownership retained, no next package.

Live evidence: [PHP readiness](B-review-readiness.md), [React readiness](d-react-evidence.md),
[applied preservation](e-review-cluster/presentation-71-b61-20261210/applied-preservation-receipt.json).

E actual6684 graph/config evaluation passed (84.878s+3.885s): configjjl8q/systemk35,
frontendz9inj→aipb1/BFFv2r40→i2yx fromb61; all four non-target descriptors and
nonlabel top fields exact. Dryplan has only ordinary fixed fetches/package units,
no kernel/compiler/image producer; build62898 was the only package build.
Fresh admission and then-current baseline passed:24 snapshot locations/GUIDs,
four live hashes/plans,78 normal all-plugin-loadable historical chains and private
session/credential proof. NormalPlugin::Loader resolved a verifier-only STI gap;
no fixture/product repair. Rooted tuple/copyfit subsequently passed before the
single lead activation recorded below.

E ready tuple accepted: rooted jjl8q/k35mj/aipb1+i2yx, build62898 PASS289.436s;
full new closure1482paths/3.436GBNAR+2GiBreserve6.010GB fits guest7.329GBfree.
Lead prepared privatecapture /tmp/snapshot-removal-services-71-0h53ss_9 and
registered fresh native Luna/low/catalog4ae watcher operation
3621a71a-de5d-4fac-a6b8-938b584997a5 (thread01a260f6-590b-7f71-967d-9dca34363f63,
turn01a260f6-5e56-74d1-aedd-1e6c7e4c8de6, full-access exactutility verified).
One lead publicservices driver completed in original native96719: exit0/287.647s,
PID1796384,17:18:28Z launch. Root joined the originalhandle; nativeobserver14166
also exited0/all owned commands finished. Source/config/applied/ready hashes and
conservative host fit passed before the one launch; raw logs remain private.
E exact applied/current preservation and direct B/D live handoff subsequently
passed; both real UI gates are accepted above. No duplicate driver or rerun.

## Previous accepted revision — simpler snapshot preview (2026-12-09 evening)

Historical checkpoint before the presentation feedback above. The exact older
sources/results remain preserved; the current delivery is recorded first.

User requests one snapshot table including subdatasets, each row clearly
identifying its dataset. Remove branches, dataset trees and pool/location
details from this feature's public API/UI and relevant texts. Keep private
storage safety/digest/deletion behavior intact. The existing populated preview
now runs the accepted API/PHP ad4 and React 43d8 sources after one ordinary
services refresh, with populated fixtures and recovery roots retained.

Earlier checkpoint (2026-12-10 local): implementation, quick checks, independent
review, current-head integration/storage qualification, preview deployment/
preservation and real PHP/React usability are accepted. Ready, awaiting merge
approval; compatible SDK registry publication remains a prerequisite before
React integration. Human review of the preserved preview is the next user step.
Published backend head is `7e069f5bc3e8aaf0d9246e23e814b18e8664d526`,
tree `ca32ea1b5a0b1bb8eb3a55da858ef78cb4af7913`, on selected base 433654d5.
Only two storage test files differ from applied ad4; all 3347 other tree entries
are identical. No application rebuild or runtime update was needed. P-A1's
one-line Integer guard is directly closed; the original ea1c review is preserved.
Lead accepted A's completed promotion/publication and reconciled terminal effects
from [the final receipt](.ci-a-48412662091/correction/final-publication.json)
(SHA256 `e20719acedf6be05fb941c7d7c48d6df51bcd822fdb01b058dcc033f51d76574`).

The ordinary push-triggered CI run passed at exact 7e069, attempt 1:
[CI 48430582329](https://github.com/vpsfreecz/vpsadmin/actions/runs/48430582329/attempts/1),
runtime operation `25df2f43-2524-435c-9b82-d244aa9db7c2`, durably acknowledged
with `executionOwner: runtime-ci`. RuboCop 48430582402, attempt 1, passed under
runtime operation `e5d32864-5d4e-4e84-b03c-69b07d0beb43`. These were the only eligible
new-head workflows in A's initial snapshot; older component results retain their
ad4 attribution. No duplicate watcher, manual dispatch or local physical run.
The runtime delivered terminal SUCCESS for this exact CI source. Lead accepted
A's final artifact qualification: `qualified:true`, `native_complete:true`,
`errors:[]`, runner exit 0 and same-run local prerequisites successful. Actual auto
selection used baseline e2695108ef76208eb40a149d742ef1e07a5840f0,
run 48359708017, attempt 1, policy 2: all 40 unique required scripts and 22 unique parents
passed, with no missing/extra/duplicate outcome. All 62 events and 44 evaluated-input
hashes are bound to those final outcomes. All five physical examples passed,
including actual ZFS removal, held partial failure/reconciliation/fresh retry,
recursive/live/unrelated preservation, retained plans/jobs and full/incremental
continuation. Physical parent 2201.827s/script 2094.378s. Its CI OS d1ef graph remains
distinct from the retained live OS28f preview.
The [local observation receipt](.s-final-ci-observation.json) retains both exact
registration requests and acknowledgements, plus both terminal outcomes.

The [owner qualification receipt](.ci-a-48430582329/qualification-receipt.json)
has SHA256 `bef7a501248787578172cdbf8d1a237968b824ecef7244c84426fa6beb48ed8c`;
the [original final receipt](.ci-a-48430582329/qualification/qualification.json)
has SHA256 `6aaa9ab0eb7a54cc7ea21273233727814c23335e4fc4c5c1cbb0b96bd8dd083d`.
Lead checked both hashes and targeted source/run/baseline/coverage/physical/effects
fields. A's minimal packet/row reconciliation and all native handles are settled,
capacity returned with concrete follow-up ownership retained. No further check
or runtime update was needed. Failed ad4's 39/40 remains separate failed evidence.
Next: human preview review
at the [session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-26-snapshot-removal-plan/).
Keep the session, cluster and roots open. Default integration and SDK release
remain outside current authority. No further product documentation change was
useful for this test-only correction; rationale stays in its helper/owning commit,
[design.md](design.md) and [A-backend-evidence.md](A-backend-evidence.md).

- [x] Revised source-backed public API/UX and check brief — architect0 delivered,
  lead accepted design.md top S section and released source implementation.
- [x] API/PHP/client/React implementation and quick source checks; publication
  completed after review and controlled primary-source promotion.
- [x] Independent final affected review — reviewer0 Sol/xhigh/read_only, all four
  lanes on1f55/43d8 and unchanged clients: no Blocking/Important; Advisory S-A1
  closed by direct lead inspection of the one-clause doc-only correction in68703.
- [x] Focused contract and bilingual finite browser checks; PHP68436 and
  React7018 originals accepted, all four published React CI attempts passed.
- [x] Current433 focused dependency checks —73653 terminal0/114s,
  API10/PHP27+241/parity/selector/inventory; network/runtime limits retained.
- [x] Current433 affected General/Risk review — reviewer0 independently
  confirmed exact equivalence/dependency/reuse/history/placement, no new findings.
- [x] Current-head backend integration/storage CI acceptance: exact7e069
  run48430582329/attempt1 qualified40/40 scripts,22parents and all5physical examples;
  final inputs/prerequisites/coverage bound, no gaps. RuboCop passed.
- [x] Physical-v2 test correction — clean7e069/2test files/quick pass;
  affected four-lane ea1c review accepted, P-A1 Integer guard/float-boundary
  closure directly verified. Primary promotion/publication and auto CI's final
  qualification are accepted; original review and failedad4 evidence retained.
- [x] Refresh populated preview — ordinary update/apply/preservation accepted;
  API/PHPad4 and React43d8, selected retained OS28f, fixtures/credentials preserved.
- [x] Real PHP/React usability — fresh admin/member OAuth, actual v2
  root/recursive/keep-plan previews through final then Cancel; actual originals
  sampled by lead, zero removal/disable attempts. Human review environment ready.

| Revision package | Owner | Dependency / current status |
| --- | --- | --- |
| S-design | architect0 | Sufficient v2/publicprojection/privateauthority/one-table/compatibility brief accepted; source owners released, concrete follow-up retained |
| S-A API + isolated source | implementer0 | Source/review/S-P1closure/promotion/publication and final exactCI48599743175/attempt1 qualification ACCEPTED at71f82858/tree37b824df/base433. Actualauto baselinee269/run48359708017/1/policy2,40unique/40success+22parents+physical5/5,62events/44inputhashes/source/producer/origin exact; localprereqs/finalqualified true/nativecomplete true/errors[]/runner0, no gaps. [Receipt](.ci-a-48599743175/qualification-receipt.json) SHA d831f3ab3af9e0d66c69a3836c1c0934ca150bf974d7cb331b1164d18bf230ad. Allretrievalhandles terminal; no new run/poll/source/index/runtime/fixture action. Old7e/ad4 and originalreviews/closures remainliteral/no crossruncomposition. Lead separately accepted applied71/b61/all8finalworkflow/liveUI preservation; source/services/guests/roots/data frozenopen. Stage settled/capacity returned; concrete finding ownership retained, no nextpackage |
| S-B PHP | implementer1 | Real updated-ad4 gate57582 ACCEPTED:0/66.326s, fresh admin+member normal OAuth code login,3 actual v2 root/recursive/keep-plan scopes through final/Back/reset/Cancel/return/member guards,12 allowed progression POSTs/zero destructive or prefs/fixture writes. Five actual originals inspected; lead sampled2. All handles/context effects settled; capacity returned. Live EN/1150px mobile/private-CA/no-removal limits and old68436/74595 scopes retained |
| S-C clients | implementer2 | Complete/accepted, capacity returned: final1f55/e269 association proves accepted3b→final API/declaring/export inputs unchanged. No export/regen/repack/tests/client commit needed; allclientheads/literalTS18d58/archivef195/old10df provenance and SDK limits retained |
| S-D React | implementer3 | Full package accepted: published43d8/source+quick/126/mock12/16originals/4CI/staged+actualpair provenance preserved. Real35317 PASS/38.097s, fresh admin+member OAuth/BFF/4actual v2 previews including root1-child4 snapshot5, distinct finals canceled/zero destructive or prefs/fixture writes;9 originals individually inspected, lead sampled2. All handles closed/capacity returned; current finding ownership only |
| S-E preview refresh | implementer4 | Complete/accepted: update0/311.321s, actualq2di8/m2cb/pendingnull/rooted, APIad4/Puma8.2/livePHP Guzzle7.17.5/applied React pair proven. Full inventory/16GUIDs/4livehashes/4plans/resources/credentials/66history readers preserved, nodes unchanged, authscope99256 PASS. All handles settled; direct B/D handoff sent. Existing compact receipt only; no new check/operation. Selected28f versus failed0131 literal |
| S-review | reviewer0 | Physical-v2 ea1c/all4lanes COMPLETE/accepted; no Blocking/Important. P-A1 CLOSED at7e069 by lead exactone-line diff+RED1/GREEN11/noDB proof, normal hooks/all3348 otherentries equalreviewed. Exact10034-byte report/ea1c attribution and prior records preserved, separate closure. Runtime stays literalad4/product-byte equivalent; exact 7e069 remote qualification accepted |

### Superseded S execution checkpoints

The following paragraphs retain the sequence and attribution of earlier
observations; the current checkpoint and package table above govern next work.

Promotion freshness stop: SSH default/HEAD now
`433654d5a0bebb0a34fad695307415a54c19828d`, beyond assessed e269; own feature
remote remains688a. A stopped before primary source/index/ref/push/build effects
and assessed exactly16 packaged dependency paths: API Faraday/Puma/other gems and
PHP Guzzle+generated packaging. These materially change package inputs. Lead
released isolated equivalent rebase onto433; architect0 owns a bounded minimum
newbasis quick/reuse brief, A prepares the existing focused API/PHP recipe. No
current433 runtime pass or browser/package equality is claimed. E canonical
graph/update remains held; D staged API-independent43d8/3c pair is retained.
PHP four-capture parity uses the real HaveAPI interface with directCall overridden
to return supplied objects/synthetic HTTP200. It proves parsing/rendering and
controller/reset behavior, not Guzzle network/status/connection-error handling.
Architect's saved433 addendum is accepted: ordinary HaveAPI0.32 actions use
Httpful; Guzzle handles OAuth token exchange. One focused newbasis batch plus
fresh real PHP OAuth auth-code login and actual HTTP v2 UI/cancel acceptance is
sufficient. No duplicate whole-browser/12image/fullrisk/physical calibration run.
Dev API lock4741 already contains Puma8.2/Faraday2.16 but differs from packaged433;
actual loaded specs/paths and E packaged closure/startup stay separately proven.

Earlier ad4 promotion preflight88725 stopped before writes: project Ruby/Bundler
environment contaminated the selected workspace CLI's distinct Ruby JSON load.
That failure journal has no applied paths/staging/CAS/pending temp. A reconciled
unchanged primary688a/index/all52 before-bytes before resuming the same pinned
operation with isolated CLI environment. It remains an operational preflight
failure, not a source-test pass or product defect.

Source promotion is now complete: native30749 exit0, canonical primary clean
ad4cac418db6697fd80d02cbf46359f337545da3/tree23b1445922e9c1ab71d4d881208ba04991d7b1f5,
52 complete-file replacements/all3349 tracked blobs and modes verified, exact
target index and expected-old688a CAS. Old bytes/index/refs retained. Original
preflight and wrong-cwd guard failures were reconciled before the same operation
resumed; no product fix. A explicitly returned the coherent source window to E,
which may begin actual services preparation. Live PHP source is nowad4 while
applied API f908/React8c remain prior versions pending activation. Guarded feature
publication/initial CI snapshot is A-owned and ongoing; no default integration.

A publication is now complete/accepted: one guarded SSH push56297 exit0 with
exact-old688a lease, fresh authoritative default433/featuread4, clean canonical
HEAD/tree confirmed by lead. Separate8255-byte affected-review report appended
unchanged (SHA116eca6252fb9def66074baee3796bceceb93ff4a470670394e7e16b564c11c6),
prior77665 bytes preserved. Eight exactad4/attempt1 workflows were observed once;
Migration/RuboCop were already successful in A's initial snapshot. Six runtime
observers are durably registered; i18n/PHPUnit/Client/libnodectld subsequently
reported SUCCESS. API Specs48412662392 subsequently passed under its exact
ad4/attempt1 runtime observer; only main CI48412662091 remains pending.

Main CI48412662091/attempt1 at exactad4 subsequently TERMINAL FAILED under its
original runtime observer. A received the bounded failed-job/log/artifact and
selection-coverage diagnosis package before any retry/source change. Seven other
eligible workflows passed. Failure classification and preview impact remain
unknown until the actual causal evidence; current runtime preservation and B real
PHP gate passed, D real read-only/final-Cancel gate is executing. No CI rerun,
dispatch/cancel, source/runtime mutation or global integration readiness claim.

A's complete diagnosis found shared physical helper v1 version/prefix plus
unreached removed-public-topology ordering and plan consumers. This run made
3previews/0removals; it establishes no purge/partial-failure/continuation result.
Lead accepted one coherent TWO TEST FILE correction under architect's saved
private prequeue DB oracle/publicv2 brief. Candidate-only source/quick/hooks/
owning-storage-commit fold is released; primary/runtime stayad4/43d8, all real
PHP/React gates accepted. Affected independent review follows quick+commit.
The next physical verification is ONE normal remote push/auto CI run: no narrow
dispatch exists and cross-run39+new5 cannot qualify; new selection is authoritative
(40 expected if baseline remains). No local24GiB+8GiB-shm run fits current~28GB
free alongside the retained cluster, no stop/reset/reserve change/duplicate run.

E actual metadata capture passed, but public services projection refused retained
topology/layout before producing a services graph, builds or activation. E owns
bounded exact normalized field diagnosis; no private bypass, retained-metadata
edit or OS/node expansion. Old applied selection remains non-pending. LivePHPad4
and old API f908/React8c are still distinct; update and real UI readiness held.

Exact blocker is only top-level `schedulingCost`, absent in retained28f config
and10 with current0131 framework; normalized VM layouts/resources/shares match.
Lead accepted architect's documented recovery: E may register one own clean
retained OS worktree exactly28f31fdb8af68ae522c246f1a333f37f33e94b58 and change
only cluster config `vpsadminosWorktree` to that name, with old bytes retained.
One ordinary unchanged-guard projection is the next finite test; success/full
graph/pair equality is not inferred. No canonical ref/code/provider patch,
metadata stripping/injection or running OS/node change. API/PHPad4 and React43d8
remain frozen; E continues the existing graph/admission/preparation package only
if projection passes, otherwise reports the exact new field before proceeding.

E registered clean `vpsadminos-retained` exactly28f and changed only the supported
source selector (old config bytes retained). Checkout's normal hook-trust refusal
was reconciled with ordinary signing/post-checkout verification, no repeated
checkout/bypass/OS code edit. Ordinary projection51528 is active; success remains
unclaimed. Public executors now select runtimezgc/provider5mj5; E proved all20
provider-subtree files equal57l3, lead reverified session identity and byte-equal
coordination guides. Old/new executor and graph receipts remain distinct.

Retained28f ordinary projection passed unchanged guard (78.374s), followed by
the recursive6684-derivation graph (3.997s). Both frontend/BFF derivation AND
output paths match D's staged43d8 pair exactly; all4 non-target guest descriptors
are byte-identical to retained applied selection. `schedulingCost` is naturally
absent from the selected old framework. Actual dry plan/rooting/preparation and
fresh fit remain E-owned/pending; no services output build or activation yet.

E preparation completed: services41918 PASS/224.982s, configq2di8/systemm2cb
registered/rooted, closure1482paths/3.44GB NAR and conservative guest-copy fit
passes. Selected packaged Ruby dependencies and PHP Guzzle7.17.5 autoload path
are proven on host; actual applied listener/vendor/OAuth remain post-update gates.
Lead accepted ready-to-activate tuple and launched ONE public services update at
22:25:57Z, PID892314/native64915, operation6ab1f74c-d1cf-4bb5-a25e-d5a4b276c6c3.
Fresh source/config/applied hashes and RAM/shm/disk fit passed. Exact native
Luna/low/catalog4ae observer is registered for command completion only; lead
retains driver, E owns post-terminal applied/data preservation and B/D handoff.
Private logs/receipt are in /tmp/snapshot-removal-services-ad4-9zn5c9ly/.

Earlier root launcher40f17e8e failed preflight125 before public command launch
because non-login PATH lacked dev-session. Receipt has launchedfalse/no marker
or PID; observer2/native turn terminated with all cells joined. Absolute CLI/Git
paths and normal environment corrected in the fresh operation; no update repeat,
source fix or product test failure. Original private failure receipt retained.

Ordinary services update completed successfully: original native64915 joined,
exit0/311.321s, one public PID892314, operation6ab1f74c-d1cf-4bb5-a25e-d5a4b276c6c3.
Exact native Luna observer also terminal0/all cells joined; no root command
sessions remain. E post-update applied/package/listener/livevendor/fixture and
credential preservation checks are now released. Real UI readiness waits E's
updated/quiescent handoff; command success alone is not final usability proof.

At20:38UTC, runtime-owned observations confirm SUCCESS at React43d8/attempt1
for PR CI48397347072, PR broad48397347111 and push broad48397335704.
PR smoke48397347175 subsequently reached SUCCESS under its original observer;
all four initial exact-head runs passed. The two
uncertain broad registrations were resolved by unchanged-ID start retries;
no duplicate watcher, dispatch, rerun or cancellation was used.

B74595's native producer retains literal revision68703/dirty:true despite zero
mismatches across3349 tracked blobs and a clean Git worktree. Its actual5077-drv
graph/source/config/prepared suite differ from preliminary pure-Git prep and
remain separately attributed. The browser failure is authoritative; wrapper127
from bash_logout occurred afterward and is recorded separately. The conditional
corrected-input rerun release is recorded below. Running API f908/PHP688a/React8c and populated fixtures are
unchanged; all live v2 interoperation and human-review acceptance remain pending.

At20:41UTC, lead accepted B's exact one-line matcher correctiona4eecb07 after
targeted diff and pinned1.59.1 boundary inspection. The completed independent
review remains applicable: this narrow fix changes how the existing value1
requirement is asserted, with no new behavior or supported boundary. A owns
consolidation; B may run the one corrected-input whole check after A's clean
equivalent freeze return, without another permission step. Original74595 and its
partial captures remain failed evidence, not the completed browser gate.

Fresh default inspection found e2695108ef76208eb40a149d742ef1e07a5840f0,
two commits/17files beyond d0d4: scheduling-cost policy and OS pin e9d55→d1ef52
with followed nixpkgs94c321→3c1b4aef. No API/PHP/declaration/node/provider source
delta. A's isolated rebase/consolidation after B return is released; relevant
quick checks must cover the new basis. Old runtime evidence is not relabeled,
no new physical calibration/VM/kernel build is implied. E later binds actual
provider/service graph separately from the API lock and retained applied OS.

The noon delivery/CI below remains valid for those exact earlier inputs and is
superseded as the active user-facing presentation target. No default integration,
registry publication, production or lifecycle action is authorized.

Public v2 contract is exactly root_dataset_id/options/datasets/snapshots/counts;
dataset rows have id/full_name/plan_count and logical snapshot rows have
id/dataset_id/name/label/created_at. Deduplicate Snapshot.id over all validated
histories, retain equal-name distinct IDs and empty selected datasets. Response
omits topology/owner/history/physical-location and internal counts; digest binds
the complete private inventory plus public projection/version, recomputed under
locks. Same routes/defaults/admin/empty success receipt/stale marker remain.
Saved v1 PHP state is discarded before use, no dual-schema fallback. Short
coordinated preview interruption is accepted for ordinary services refresh;
existing fixture data/roots/auth/preferences retained, normal declared seed/OAuth
upserts permitted, no manual reset/reseed/stop. A/B/D quick committed source and
affected final review precede longer checks/activation. Lead supplied concise
EN/CS text direction and will finalize actual contexts before owner commits.

## Current request — 2026-12-09

User requests rebasing onto current default branches, then starting a vpsAdmin
review cluster with both PHP and React UIs and populated VPS/backup history.
Development deployment and disposable review fixtures are authorized. Default
integration, SDK registry publication, production changes and session lifecycle
remain outside scope. Historical capacity samples below are not admission.

Phase: human review — requested populated development environment delivered. The original
registered cluster startup succeeded; rebase, quick checks, publication and
affected independent source/history review are accepted. Real PHP and React
readiness are accepted; the registered environment remains running. Integration
CI48308088706/attempt1 passed at published688a, confirmed by its exact runtime
observer. All four eligible current-head push workflows passed. Next is human
review; no merge/release or session lifecycle action is authorized.

- [x] Rebase backend, clients and React onto freshly fetched defaults; preserve
  original refs/evidence, consolidate history, run affected quick checks, publish.
- [x] Independent final affected review: reviewer0 Sol/xhigh/read_only, all four
  lanes; no new findings. Explicit history/no-migrations/one-input-stream and
  documentation preservation conclusions accepted; original review retained.
- [x] Admit/start one registered development cluster on current verified resources;
  original native ready12:02:26UTC/start terminal0 at12:04:28UTC.
- [x] Populate two review VPS, live data, primary snapshots, child/control and
  actual history in two backup destinations; no removal during preparation.
- [x] Verify real PHP/React authentication and removal stages/cancel; hand over
  URLs/fixture map and portal secret-channel access; retain environment running.

Published vpsAdmin: `688a8055acc62b7a4778d1e25499fcf12925280d`, base/default
`d0d4d39c0a9e101a65b004521e778ada964ed53f`; three logical API/PHP/storage commits.
Published React: `8c3ac81ef9f4fcbaec9c9dfd3f611d2c0ffb5f09`, base/default
`ae58f7f3119c3223d1b9eafde3e243071a67a048`; one SDK and one feature commit.
Client defaults/heads are literally unchanged; final backend association is
accepted in [C-clients.md](C-clients.md). No schema regeneration/release.
A's 19 equal source-object groups preserve production declaration/export inputs;
packaged runtime/dependency changes are separate from schema freshness.

The published test-only successor is `688a8055acc62b7a4778d1e25499fcf12925280d`:
API ddda6e75 unchanged, owning PHP797361c5 and identical storage replay688a8055.
Only two test paths differ from f908 (+9/-2); three logical commits/no fixup/no
migrations. A's measured2,223 live API/PHP files and17 runtime/source object
groups remain equal. Isolated ordinary commits/required hooks passed, then A
updated only primary test files/index and compare-set the feature ref. Both
trees/indexes are clean and the index window returned. Previously published/applied f908
and named ref `retained/snapshot-removal-applied-f908` retain their actual scope.
Reviewer0 Sol/xhigh/read_only completed affected General/Architecture lanes,
no findings; full3commit/history/no-migration/update-stream and documentation
conclusions accepted. Prior four-lane review remains applicable to unchanged
content. A's whole minimal browser/originals execution and guarded publication
have passed and are accepted. No integration approval.

| Current package | Owner | Acceptance / dependency | Status |
| --- | --- | --- | --- |
| A mock-cardinality correction | implementer0 | Finite19-read fix/regression, logical PHP consolidation, affected review then minimal browser/originals | Complete/accepted, capacity returned: reviewed688a published, whole4case and12originals pass, all effects settled. All four eligible current-head workflows passed, including CI48308088706/attempt1 |
| C-rebase | implementer2 | Literal unchanged clients, quick/remote proofs and final API association | Complete/accepted; capacity available |
| D review package/UI | implementer3 | [D evidence](d-react-evidence.md); actual provider frontend+BFF/checks and real OAuth/forms | Complete/accepted: actual pair and real admin/member/default/keep-plan/recursive/mobile preview+Cancel pass, zero removal attempts; eight originals/public URL/private-account handoff retained; capacity available, actual finding follow-up owned |
| Review-cluster brief | architect0 | design.md populated-review section and supported packaging clarification | Accepted; follow-up ownership retained |
| E review cluster | implementer4 | [E record](E-review-cluster.md); exact rooted prep, admission, registered runtime/fixtures/readiness | Complete/accepted, capacity returned: runtime/fixture/repair and applied proofs pass; all handles settled, scopes quiescent and B handoff delivered. Targeted React-dialog record phrase corrected |
| B human UI readiness | implementer1 | [B evidence](B-review-readiness.md); real PHP access/preview/two confirmations/cancel against E fixtures | Complete/accepted, capacity returned: first57530 partial3flow passes +scoped93874 PASS cover ordinary Back/member absence/direct refusal;4originals inspected and lead desktop/mobile sample accepted, all effects closed, zero destructive/prefs/unexpected writes |

Current quick evidence: backend44 API examples;27 PHP tests/226assertions;
selector50/628 and qualification32/190 plus inventory/current native listing;
final prepared metadata and144 Node fixture tests; normal hooks. React ci:quick,
inventory/type gates and114 focused tests pass. Consolidation preserves the
checked tree. Details and exact source/input/command accounting are in
[A-backend-evidence.md](A-backend-evidence.md), [review-packet.md](review-packet.md)
and [d-react-evidence.md](d-react-evidence.md).

Current human access: [React dataset2 plans](https://newadmin.aitherdev.int.vpsfree.cz/admin/datasets/2/plans)
is accepted for review. [PHP dataset1 removal options](https://webui.aitherdev.int.vpsfree.cz/?page=dataset&action=remove_snapshots&id=1)
is also accepted for human review. Use the stable session portal's
Cluster → Web UI / React Web UI → Administrator secret fields; credentials are
never copied into records. Root-level PHP and React fixtures each have two
versions backed up to A/B; PHP also has child4, and control5 is independent.
Ordinary plan jobs run01:00/01:05UTC, so later activity can change inventory.

Final CI outcome: runtime-owned operation
`bd8b81c1-1435-414b-b48a-fb9fc67e4da2` confirmed SUCCESS for exact vpsAdmin
workflow228803702/run48308088706/attempt1 at
`688a8055acc62b7a4778d1e25499fcf12925280d`:
[existing run](https://github.com/vpsfreecz/vpsadmin/actions/runs/48308088706/attempts/1).
Together with i18n48308088787, RuboCop48308088702 and PHPUnit48308088696, all
four eligible observed current-head push workflows passed. No rerun, dispatch,
duplicate observer, build, source or environment change was made for this update.
Historical f908 CI48281895141 remains failed with its original39/40 scope.

## 2026-12-09 preparation and verification chronology

Final PHP acceptance:57530 remains FAILED/partial with3 actual admin flows
passing; its broad client return locator matched Edit profile. Separate93874
PASS completed only exact aside Back→dataset1 editor and member-owned editor
absence/direct-route refusal. No product/source change. Default inventory1/3/2/
6locations/2trees/2branches/1plan-to-disable and recursive inventory2/5/3/8/3/3
with2plans-to-disable or0when retained match the real server projection. Both
distinct acknowledgements/defaults, Back/reset and option invalidation pass.
Only12 expected PHP stage POSTs, zero destructive/unexpected/preferences writes.
All4 originals individually inspected, plus lead desktop-final/mobile-recursive
sample. Both attempts' contexts/browsers/PIDs/temps/handles are reconciled and
closed. Live EN-only and baseline1150px mobile scrolling remain explicit limits;
A's separate current EN/CS whole-script/12original gate remains accepted. User
environment acceptance is complete; no actual deletion is claimed. All E/B/D
fixture windows returned, native five-guest service/data/roots remain retained.

All four exact8c React CI observations passed. At exactf908, RuboCop, PHPUnit,
i18n, libnodectld and Client passed via runtime-ci observers; migration passed in
A's bounded read. API Specs also passed; integration CI48281895141/attempt1 is now terminal FAILURE.
A's bounded diagnosis is accepted:39/40 scripts passed; the sole failure was
`webui#storage-backup-export`. Its fourth CS mobile removal journey exhausted
the strict `storage.read.dataset.102` maximum16; the complete journey needs19
reads (independently confirmed by B). Earlier browser cases and three removal
variants passed. This is a mock-fixture cardinality defect; no real API/PHP
failure is established. A owns the smallest fixture-only correction and finite
19-accept/20-reject check, ordinary hooks and committed review candidate. E
releases primary source consumers first; actual appliedf908 remains literal.
Publication depends on all12-original inspection and fresh guarded remote proof.
The affected runtime check after committed quick-pass review is
the existing whole `webui#storage-backup-export` script and twelve original
captures. Its current native config is one2GiB/4CPU mock guest; the retired
24GiB real-cluster browser resource assumption does not apply. A owns exact
preparation/selection and fresh fit coordinated with E; review is now accepted
and execution released subject to actual admission. This does not block E's real fixtures.
A captured all3,349 tracked688a source files/NAR and exact current target graph.
The dryrun has134 config/preparation/image-assembly derivations and64 cached
paths (35.8MiB download/1.2GiB unpacked), no actual kernel/compiler producer.
Final gate accounts for E's five guests,8GiB reserve and serialized8GiB
preparation allowance. Expected5–15minutes from admitted launch, then ordinary
four-case execution/12original inspection; no launch is claimed at this checkpoint.
The exact7,806-byte affected report is appended in review.md:396–454, body
SHA256 `8f76e40035c897aa8361a8557e82cc3ab91070d55a5480875eea20fd0b5261e8`;
earlier report prefix and accepted closures remain unchanged.
The single batch has now launched in native15719 under current-policy
Luna/low/full_access utility `/root/cardinality_browser_watch` (catalog21d167b1…,
explicit danger-full-access/never). Fresh conservative margins were about8.6GiB
RAM/11.1GiB shm after E's five guests,2GiB target,8GiB preparation/reserve
accounting; one Nix job/four cores. A retains active-parent ownership and original
session/log; no duplicate watcher or run.
Native15719 completed0 on its single invocation,12:50:57–12:58:18UTC (7m21);
outer example99.95s/parent134.31s. Utility reports all owned sessions/cells
settled. Exact688a/tree776811… and locked e9d55/source3jnz1… retained. Actual
archive/private receipt retrieval and all12-original inspection remain pending.
Once they pass, A may publish exact688a via guarded SSH lease against fresh
remote f908 and return actual eligible CI identities; no manual dispatch/polling
or source/baseline change. Any freshness/artifact/effects contradiction returns
to lead; actual appliedf908 remains unchanged.

The same exactf908 CI passed all five physical snapshot-removal examples,
including partial-failure/reconciliation and retained-plan full-to-incremental
continuation; remote full/incremental backup also passed. Accept this scoped
functional evidence on CI OSe9d55/kernel6.12.118. It does not establish equality
with the separate review-cluster OS28f31/kernel6.12.121 graph or full integration
qualification. CI artifacts contain no original PNGs/traces; all12-original
visual acceptance remains unclaimed. Details are in A's existing evidence and
review packet. No duplicate retrieval/watcher or blind rerun.

The supported cluster is dual/bridge: services with real API/PHP and packaged
React/BFF, two nodes and two DNS guests (26,624MiB/14vCPU). Keep8,192MiB RAM/shm
reserves plus actual overhead/known demand. Current preflight had roughly47GiB
free shm, ample RAM and no QEMU; the actual fresh start admission is recorded below.
[E-review-cluster.md](E-review-cluster.md) owns current runtime/provider/source,
resource, cache and exact command receipts. Current selected runtime/provider
advanced through xc7125sa/7vmkhw to vp3ld801/57l3 with relevant provider/shared
runtime byte equivalence; absolute provider Nix2.34.8 is bound for new operations.

Preparation found one small source-export IFD dependency; its dryrun declares
only the standard source-copy derivation. It was GC-collected before realization;
E regenerated the exact approved identity and verified the source-export root.
The next evaluation proved IFD=false blocks imports even when outputs exist;
max-jobs0 is not a no-build fence because preferLocalBuild can still execute.
Lead superseded that unsupported internal route: allow ordinary IFD-enabled
public evaluation of the reviewed frozen graph, using absolute provider Nix2.34.8,
localjob1/smallcores/no remote builders and normal trusted substitutions. Small
source/config/text/gem/npm metadata preparation is allowed, including prefer-local
builders; job settings are not a hard memory/no-build cap. Unexpected evaluation
kernel/image/guest/largecompiler/unrelated builds or insufficient headroom stop for
an exact owner report. No private helper, live-store read-only mode or new framework.
Actual image builds/start still require the complete practical graph/admission and
D matched-package receipt. Historical bare-nix invocations lacked an absolute
executor receipt; current ambient2.34.9 is not backfilled as their launch identity.
Graph5/native23456 completed successfully: current provider outputs match the
prior successful config27xs9/runner34dj. The7,302-derivation graph/cache plan
is protected by registered rootbundle `gcroots/e-review-graph5-20261209/result`.
Dryrun:616 builds and555 fetches,411.2MiB download/1.8GiB unpacked. Image VM
builders total10,240MiB potential configured backing (services8GiB+DNS1+1),
separate from26,624MiB runtime. Pending kernel-module/initrd assembly is not
reported as kernel compilation. E sequences rooted boot payload/closure-info,
actual DNS disk sizing, images, then fresh runtime admission. D actual provider
package batch24003 passed in125s, all five outputs/three checks accepted against
graph-matching frontend/BFF derivations;
all3,149 tracked8c files and actual SDK archive match captured source. Its verified roots,
checks, inputs and final outputs remain D-owned. E received the terminal handoff
and started non-image payload/closure-info batch77890 with absolute provider Nix8,
one local job/two cores/no remote builders, after fresh clean-source/capacity
checks at11:18:29UTC. This stage prepares concrete DNS sizing before image VMs.
At that payload milestone no review guest or fixture existed; subsequent native
startup is recorded below. No populated/readiness claim is made yet.

Image batch52450 passed (219.829s actual build) with four required roots.
Actual source root disks: services12GiB apparent/3,983,290,368B allocated;
DNS2,582,642,688B apparent/1,505,873,920B allocated each, within the measured
budget. Fresh11:47:55UTC native admission confirmed frozen inputs, no other VM
processes, source/config/runner roots and no responding selected guest addresses.
Required runtime+overhead/reserve40,802,189,312B fits free shared memory
50,613,456,896B and available RAM78,909,214,720B;14vCPU vs64 affinity CPUs.
Full future private guest disks+8GiB margin69,589,794,816B fit current free
145,233,092,608B. This is measured practical admission, not a global reservation.

ONE registered native start UUID `1455b4aa-4ca7-484a-a5bb-fcf11374cbda` was
issued/acknowledged at11:49:20UTC (launcher11883 exit0). The exact saved public
service argv starts `vpsadmin-devcluster start` for this slug, dual/bridge.
The original run subsequently wrote native ready at12:02:26UTC and finished
at12:04:28UTC, ExecMainStatus0 (unit active/exited, MainPID0; registered guest
cgroup persists). Both nodes advanced and the original runner passed them.
The12:00 pre-Linux-console observation resolved within that same run; no
boot-wait-failure, retry, reset, source/OS replacement or recovery occurred.
Architect closed the boot clarification; the kernel comparison is historical
and nondiagnostic. Native guest/API/applied-source proof, population and B/D
real UI checks remain E/B/D-owned under the existing execution release.
E's original discovery93030 completed0: authenticated guest API reported literal
f908 revision; nodes101/102, ordinary member2, seeded hypervisor pool1 and Alpine
template3 were discovered. Intended new review names/pools were absent. Applied
selection has pending=null/provenance5 and retained immutable inputs. E released
A's fixture-only source/index/head window: PHP remains live-worktree-backed,
Ruby remains packagedf908, all product bytes must remain f908-equivalent. No
runtime rebuild/relabeling follows a test-only successor. Actual provider-pair
guest proof, complete history and populated B/D handoff remain E-owned next steps.
Fixture milestone: E verified packaged API
`/nix/store/8rhynimpb3xkbxa20bd36s52bss8l1pv-vpsadmin-api-f908.../api`
and active API/supervisor/scheduler. New ordinary pools3/4 are backup
`tank/removal-review-a`/`tank/removal-review-b` on node102; pool5 is dedicated
primary `tank/removal-review-control` on node101. First small Alpine/member VPS
creation is owned by native12586. The initial unauthenticated OPTIONS401 and
argument-binding TypeError occurred before dispatch and were reconciled against
empty intended DB state; the supported private CLI auth channel is now in use.
Fixture identities/retention and remaining history are recorded next.
VPS1/dataset1/DIP1 is the PHP target; VPS2/dataset2/DIP3
is React, both member2 on node101/pool1. All four sources and six backup DIPs
(10 copies total) are now confirmed/unlocked/empty, native45916 terminal0,
with min2/max3/age604800 read back on each. Child4 is admin1-owned via ordinary
Create; architect accepted this explicit fixture fact and recursive-preview
readiness remains required. Reuse auto-created A copies and add only missing
B/control copies; no duplicate targets. An SSH-quoting error wrote an own marker
to node1 `/var/tmp/removal-review-version` before any first snapshot; E retains
that diagnostic effect and corrected remote argument serialization. Corrected
actual VPS markers and full/incremental history are executing, still unclaimed.
At12:42UTC PHP source snapshots1(v1)/2(v2) and actual backup chains17/18
(full A/B),20/21 (incremental A/B) completed with Send transactions captured.
Native7205 owns the single serial history sequence; old61139 ended1 before any
snapshot. React/child/control history, historical payload/GUID readback, normal
plans and actual provider-pair/node proof remain before B/D handoff.
Native7205 subsequently completed0: six labeled source snapshots and ten real
successful backups exist. PHP1 snapshots1/2 and React2 snapshots3/4 each have
full-to-incremental history on A/B; child4 snapshot5 and control5 snapshot6 each
have A history. All four live sources have unsnapshotted sentinels/checksums.
E now verifies the ten exact backup snapshots through returned readonly views,
payload checksum and source GUID comparison, then scoped FreeClone/RemoveClone
for only those view IDs. No global sweep or snapshot removal. Daily plan
membership and final applied-pair/node proof follow before quiescent B/D handoff.
First view proof passed. FreeClone33 and scoped RemoveClone35 completed, clone1
absent. A stale Ruby object refused the first removal before admission; after
refresh there was exactly one admitted removal handle5218. An ephemeral STI
reader reload error was reconciled via canonical TransactionChain35 and actual
absence. E corrected refresh/canonical reads and reuses the successful proof;
remaining nine views continue with no duplicate return, global purge or snapshot
mutation. All returned view identities/effects remain E-owned evidence.
Native82050 subsequently completed0: all10 expected payload SHA256/source-backup
GUID/readonly/sentinel-absence checks pass; every returned view is removed via
its exact scoped chain. Prior helper errors are reconciled, no unfinished known
effect or snapshot removal. E finishes four daily memberships and one final
inventory/preview/live-sentinel/applied-system/provider-pair proof, then hands
the settled fixtures directly to B/D without waiting for narrative formatting.
Final native31651 proved four daily memberships and inventory4datasets/10DIPs/
16physical snapshots/4plans, no clones/locks, then correctly refused recursive
PHP Preview because child4's creator-admin owner differed from parent member2.
No public Dataset.Chown/Update-owner interface exists. Architect's bounded
fixture-repair brief was conditionally accepted: authenticated MODEL correction
of only child4.user_id1→2 if all coupled owners/namespace already match member2,
under established application source/copy locks and DB transaction/fresh guards.
No raw SQL/update_columns, whole-VPS chown, history/source/guard change or
delete/recreate is authorized. Any failed audit/locking prerequisite means no
mutation and exact gap. E audit passed: child resourceUse9/UCR10 owns128 as
member2, all copies/namespace already align, no dependent ownership obligations;
existing acquire_lock is supported. Repair/postcondition proof is executing.

Independent native27895 completed0: services/node systems match applied envelope,
frontendv8fp nginx root/BFF3as ExecStart and honest matching unknown metadata are
resident; PHP remains literalf908/live product-equivalent688a. React2's sentinel,
four backups/plans/locks are settled. E's first local handoff string construction
failed before send; corrected transport is confirmed0 in react-handoff-delivery.
Scoped React-only handoff is now delivered to D; PHP remains held until corrected
recursive preview and E handoff. No React2 fixture writes during D's scope.

Existing package contract supports honest matching revisionless NON-RELEASE
frontend/BFF metadata (`unknown`, dirty, source unavailable). Accepted route:
frozen clean Git content -> actual captured path NAR/source manifest -> actual
provider pair derivations/output closures -> applied guest. No relabeling,
clean-release claim, injection, provider patch or Git-flake output substitution.
The inherited React Router audit result is accepted only for isolated development;
compatible published SDK replacement remains required before React merge.

Old6dd five-example physical pass and old React/browser/package results keep
exact historical input scope. Newf908 physical evidence has its distinct CI
runtime/input scope above. New PHP whole-script/12-original acceptance and
automated integration qualification remain incomplete; source review or
zero-removal human-review preparation does not establish them.
No old failed/incomplete attempt is relabeled. Preserve original evidence and
existing registered previews. Keep this session open.

Latest A acceptance: all12 originals passed individual visual inspection;
archive SHA256 `311dbd59645c805e27ed1c68ccace22b7c527fd0cc4e308d246048eb92a6fd71`,
manifest `ef27d8e674a1c937faa6167397aa4a4462c87f2db7e74a50dbf07d735ed09adf`.
Actual config equals predicted graph; zero destructive fixture calls/journal
equality passed. PHP mobile fullPage captures retain existing1150px page minimum
and horizontal scrolling; no responsive-width claim. Package accepted, all
effects settled/capacity returned. SSH63808 completed0, local/tracking/remote688a
and defaultd0d4. Four eligible attempt1 push runs: RuboCop48308088702 and
PHPUnit48308088696 succeeded (A snapshot); i18n48308088787 now runtime-confirmed
success. CI48308088706 remains observed by durable runtime-ci operation
`bd8b81c1-1435-414b-b48a-fb9fc67e4da2`. i18n operation
`cd12f63d-1b11-44e1-9e6d-2fcb4a20fe96` is terminal success; initial unconfirmed
registration/status resolved by unchanged-ID retry, no second observer. No
manual dispatch/rerun/current-head integration-green claim.

Latest E child repair: committed sole user_id[1,2] change; protected history/
plan/copy/resource projection hash before=after563278fc6c0d…; plan3, snapshot5/
SIPs13,14 and DIPs7/8 unchanged. Existing DatasetPlans source locks, backup8,
Dataset1/Dataset4/Vps1 acquire_lock + guarded DB transaction used/released.
Native12450 ended1 only at readonly post-witness using an initial provisional
snapshot name. E is reusing the canonical name from successful physical proof
for that read, then fresh recursive Preview; mutation receipt is done and must
not be repeated. PHP remains held pending those postconditions.

Subsequent E completion6710/46420 terminal0 resolves the child postconditions:
canonical source/backup GUID and live version/sentinel unchanged, fresh recursive
PHP preview passes datasets2/copies5/snapshots3/locations8/trees3/branches3/
plans2/disable0, no locks/clones. Actual applied services/node systems/API and
provider pair proven; B's PHP handoff is confirmed. E native/runtime/fixture
phase is accepted; no remaining E fixture work or known unfinished effects.

D actual React63262 passed13:12:21–13:12:54UTC, genuine admin/member OAuth,
four fresh default/keep-plan/recursive/mobile previews and final cancellation.
Root scope has1dataset/3copies/2snapshots/6locations/2trees/2branches/1plan;
default disables1, keep disables0. No child is present in React recursive scope;
PHP owns the two-dataset recursive proof. Zero removal/DisableBackups or other
unexpected writes, unchanged inventory, closed contexts/browser, native0. Eight
actual PNGs retained; lead inspected desktop review/mobile final originals and
accepts visual criterion. Honest unknown footer and development-only limits
remain; no actual deletion/preservation certification follows from UI cancel.

## Prior accepted work and historical verification

## Status

- Phase: final isolated verification. Implementation, quick checks and independent
  source/history review are accepted, including recorded narrow corrections.
  [review.md](review.md) retains the independent report and lead dispositions;
  [design.md](design.md) owns the settled scope and compatibility constraints.
- **2026-11-28 requested cleanup complete/accepted:** removed exactly the five
  named obsolete test directories, their config roots and auto registrations;
  shared `/tmp/os-test-runner` parent and all other siblings preserved. No active
  known run/lock/socket/mount/file reference or recovery requirement remained.
  Preserved compact results, source/config/input/terminal receipts, 47 verified
  evidence hashes and the missing830 first-failure text. Regular config copies
  create no replacement roots. [cleanup.md](cleanup.md) contains path-level
  measurements, audits and final receipts.
- Removed temporary-state allocation:7,223,132,160B (6.727GiB). All15 associated
  image paths are absent, with23,720,382,464B (22.091GiB) pre-cleanup allocation,
  including the five services images19,619,643,392B (18.272GiB). Concurrent
  ordinary Nix GC collected those image/config targets. Our one ordinary GC
  exited0 and reports86 paths/55.4MiB freed; no direct store deletion or root/
  liveness override. Shared-filesystem available-space increase131.679GiB includes
  other collection/activity, is not solely ours and is not additive across/tmp
  and/nix/store. All cleanup cells/handles/native effects settled; no lifecycle,
  profile-generation, coordinator-wide or foreign-resource action.
- Continuing work after cleanup: B's earlier fresh28Nov preflight verified clean
  exact6dd but shared memory32209MiB was below even its declared24GiB +8GiB
  reserve. Post-GC20:22:07UTC resample again confirmed clean exact6dd, available
  RAM58516MiB/shared memory35514MiB. Known demand/reserves require at least
  36398MiB available shared memory, a measured884MiB shortfall, before any unknown
  additional prep demand. B stopped with no build, test, evaluation, new state,
  VM, override or repeated poll. Receipt:
  `B-browser-2026-11-28-postgc-admission.json`. Required whole browser script/
  12-original visual acceptance remains parked for a fresh safe resource window;
  original source/failed-CI distinctions remain.
- Published vpsAdmin head: `6dd2e06b51ee54ee57e9e115e849717a6223094e`.
  React: `189ce85e5836df5ecc3d098e6202fdbb943fdd96`,
  [draft PR338](https://github.com/vpsfreecz/vpsadmin-webui/pull/338).
  All five feature branches are published; client heads and provenance are in
  [C-clients.md](C-clients.md). Defaults remain recursive=false and
  disable_plans=true, with complete inventory and two UI confirmations.
- **Real storage verification accepted:** one complete unchanged scenario at
  exact6dd passed all five examples, native/wrapper exit0,61m20s. Preview/no
  mutation, stale/unavailable rejection, held deletion/reconciliation/preservation/
  fresh retry, stale jobs/recursion and retained scheduled plus ordinary other-pool
  full-to-incremental continuation passed. All owned native effects were accounted
  and resources returned. Full source/config/script/guest graph and terminal
  receipts are linked in [E-verification.md](E-verification.md). Earlier84 fixture
  failure and interrupted d5 four-pass result remain distinct historical evidence.
- Backend API Specs and i18n passed atfb1a3871; the later6dd correction changes only
  browser tests/artifact retention and preserves all API/PHP/runtime/flake/E
  scenario objects. Rust/TypeScript and all four observed React CI runs passed.
  Exact6dd WebUI-selected integration CI46005078324/attempt1 is runtime-observed
  by585190dc-f4cc-4242-8ce2-8d05838f8707 and is now terminal FAILURE. B owns
  the exact failed-attempt evidence: four preceding scripts passed, then an
  unchanged VPS-replace case timed out in send-state. Its queued chain caused
  fourteen later scripts to fail the global idle precondition, including
  storage-backup-export before any browser case or image was created. Original
  idle error was preserved when export found no result directory. Underlying
  transfer-hang cause remains unresolved; no removal product failure, baseline
  root cause or passing browser outcome is inferred. A's bounded source/log
  intersection diagnosis is complete at the artifact limit: the incremental
  sender/receiver waits lack live process/pipe/SSH/send-state evidence to choose
  the blocked step. Fifteen owning objects and the pinned runtime are unchanged;
  changed removal/download cleanup is outside the observed failing path. No
  feature fix is justified. A separate targeted remote-replace reproduction was
  proposed but is not released and would not alone explain the original CI.
  The failed check remains unresolved, not waived. Same-head storage acceptance
  remains separate. A's publication
  receipts account for all commands and superseded-run cancellations.
- **Remaining local gate:** B's whole serial PHP browser script and twelve
  host-retained original EN/CS desktop/mobile options/review/final images. The
  coherent6dd locale/export fix passed eight actual-rendered local browser and
  four public transfer/error boundary cases, syntax and normal hooks; main
  inspected the complete diff. Prior830/fb VM failures were pre-preview locale
  assumptions, not accepted removal-flow results. No new browser run launched:
  fresh shared memory33256MiB was below accepted43008MiB conservative admission.
  B is parked. E completed a bounded read-only admission observation and parked
  it after about15min unchanged, retaining ownership on external demand reduction
  or a concrete accepted budget. Latest sample15:33:57 showed RAM62752MiB and
  shm36622MiB, no safe admission. No active observation watcher/native child/tool
  cell remains, and no VM launch, duplicate polling or foreign mutation occurred.
  Additional workload changed the original known-demand assumption; the earlier
  threshold alone cannot establish safe admission. E retains HOLD until current
  backing demand is fully accounted or reduced. Foreign source/identifiers and
  demand facts remain chat-only under their sensitivity boundary. No active
  cross-session communication grant exists and no peer message was sent. A owns
  a bounded read-only applicability/retrieval check of the existing exact6dd CI.
  Its result is accepted: currently insufficient to replace B's run. The exact
  job remains in progress, published artifact count is zero and one ordinary log
  request returned404. Workflow uploads exclude the retained PNG/tar files and
  no supported documented external host retrieval interface was found. Actual
  four-case outcome, resolved runtime/input lineage and12accessible original
  images/visual inspection remain absent. No SSH guesses, new framework, test,
  observer or wait loop were used. The explicit messaging-only coordination
  approval question is pending; no grant or peer message is inferred.
  Updated workspace administrative guidance has been read, including coordination
  recovery; trusted developer boundaries still apply. Architect owns a bounded
  read-only proposal for a temporary host shared-memory capacity increase that
  preserves all contents/workloads, including supported access/claim/rollback
  requirements or a concrete infeasibility limit. No mutation or private helper
  is authorized by the investigation and no peer resource change is inferred.
  Host assessment is accepted at its read-only boundary: remount would require
  privileged access this process lacks; the actual noninteractive sudo probe
  requires a password. No remount or alternate privilege path was attempted.
  No safe demand budget is inferred merely from a larger tmpfs ceiling. B has
  one final source-only question: prove selected-script peak reachable guest
  footprint from boot hooks/fixtures without any override or source change, or
  report the declared full-suite footprint/unknown and stop. Fresh lead host
  sample21:17:30UTC still showed60820MiB available RAM/35916MiB shared memory,
  insufficient for the existing conservative condition.
  B's final source trace proves runtime-only services+node1 reachability (16GiB),
  with the configured third guest unreachable in the selected script. Overall
  preparation-inclusive peak remains unknown, so no smaller total budget or
  launch is inferred. Architect now owns one bounded existing-tool plan to
  separate/realise preparation under a known builder bound before that runtime,
  with no source/config/reserve/runner override or actual build launched.
  That phase-separation assessment is complete at UNKNOWN: public native
  prebuild exists but immediately continues to runtime, no public consume-only
  handoff was found, and serial-build hints do not establish a complete memory
  bound or exact prepared source equivalence. No build or waiver is released.
  Under the user's replacement AGENTS standing administrative authority,
  architect/E now prepare one scoped native resource-recovery plan and fresh
  activity/writer/operation evidence. Default read permission alone is not the
  authority for recovery. Trusted limits remain: no session lifecycle action,
  peer-worktree Git writes or messaging without an exact-pair grant. This phase
  is read-only; any recovery must preserve unrelated data/journals and establish
  safe exclusive control, supported graceful operations and resume conditions.
  Sensitive source/identifiers remain outside tracked records. Messaging approval
  is optional for cooperation and is not inferred or required for this assessment.
  Scoped recovery assessment is complete and NOT ACTIONABLE: uninterrupted
  writer exclusion, graceful-only native shutdown and verified restart readiness
  could not be established. Supported stop paths may escalate to forced
  termination; no supported exclusive stop/use/restore lease was found. No
  resource takeover, stop, pause, reset, direct signal, state repair or session
  lifecycle action was executed/released. Host remount and phase-separation
  paths also remain closed at their documented access/evidence limits. Further
  unchanged polling or infrastructure expansion is not planned. B's required
  isolated browser/visual check remains parked on verified capacity or a concrete
  coordinated resource window; the explicit messaging question is still pending.
- KB impact assessment and optional unpublished two-page member-scope wording
  candidates are accepted. No affected existing member capture/navigation was
  found against exact sources and fresh scoped production reads. No staging or
  production KB write occurred. React merge still requires separately authorized
  published TypeScript SDK replacement and applicable final checks/consolidation.
- Bound identity remains `2026-11-26-snapshot-removal-plan` in this workspace;
  both environment markers are absent and current matches trusted thread binding.
  Retained delegated_5 model/effort/access settings are unchanged. No default
  integration, SDK registry release, deployment, production storage mutation,
  session stop/archive/delete or other lifecycle action is authorized.

## Phase checklist

- [x] Investigation and proposed design
- [x] User-facing recommendation and implementation plan
- [x] Implementation
- [x] Quick checks
- [x] Independent final review of all intended committed changes
- [x] Complete real-ZFS storage verification and native resource accounting
- [x] React local build, browser, package and observed CI gates
- [ ] Long isolated integration and UI verification
- [ ] Ready for integration (requires separate direction)
- [ ] Development review deployment/usability (requested 2026-12-09; see current request)

## Packages

| Package | Owner | Output / acceptance | Status |
| --- | --- | --- | --- |
| D-design | architect0 | Frozen feature contract in design.md; bounded operations clarification | Host/prebuild/native-recovery assessments complete at access/preservation limits; no recovery action released |
| A-backend | implementer0 | [A-backend-evidence.md](A-backend-evidence.md); API/specs/docs/selectors/current-read proofs | CI stall diagnosis complete at artifact limit, no feature fix justified; proposed reproduction not released |
| B-PHP | implementer1 | PHP full review + two confirmations, feedback/CSRF; tests/locales/docs | Failed-CI receipt complete; runtime-only two-guest proof accepted, prep peak unknown; browser/visual gate parked |
| C-clients | implementer2 | [C-clients.md](C-clients.md); Go/Rust/TS final generation/checks/provenance and TS candidate | Implementation, required local Rust matrix and feature publication accepted; Rust/TS CI passed; owns findings |
| D-React | implementer3 | [d-react-evidence.md](d-react-evidence.md); full review/two confirmations/generated SDK/UI/docs | Final189ce85e accepted; local unit/build/browser/package gates pass in recorded scope; SSH published, [draft PR338](https://github.com/vpsfreecz/vpsadmin-webui/pull/338); exact CI IDs handed to lead; published SDK blocks merge |
| E-verification | implementer4 | [E-verification.md](E-verification.md); storage, KB and scoped maintenance | Storage/KB and exact five-path cleanup/ordinaryGC accepted; all owned effects terminal, capacity available |

One executing package per implementer; routine peer clarification is direct.
Backend owns runtime selectors/shared CI, E owns new real-storage scenario source.
Independent final review is complete; accepted narrow fixes are reconciled in
[review.md](review.md). Lead owns final copy pass before user-facing prose commits.
Current status above supersedes the chronological milestones below.

## Next actions

Resume resource assessment only after external demand changes, accepted scheduling
direction or a concrete revised budget; the bounded observation is parked, not a
standing admission. Then B runs one whole browser script and completes twelve-
original visual acceptance after fresh source/capacity checks. No launch on
unknown demand or insufficient capacity. Diagnose exact6dd terminal CI failure
through B's failed-attempt evidence and select the smallest faithful correction
or check before any rerun. Existing CI cannot currently provide complete browser/
image proof through supported access; the local B gate remains. Await explicit
messaging approval before any cross-session contact. Storage and source checks
are accepted; no reruns absent
changed inputs, unresolved failures or required unrun proof.
KB assessment is complete; API and client CI passed within the recorded source
scope. Current WebUI integration CI failed and its cause is under diagnosis. Reuse unchanged passing
evidence within its scope. Keep React draft pending authorized SDK
publication/replacement. No default integration or
deployment is authorized.

## Documentation

Use [plan.md](plan.md) for intent and scope and [design.md](design.md) for the
accepted technical proposal. Owning backend storage/recovery, PHP workflow,
React handbook/package and client generation/Custom-output documentation are
implemented and reviewed; authoritative links and placement inventory are in
[review-packet.md](review-packet.md).

## Repositories

Implementation worktrees:

- `worktrees/2026-11-26-snapshot-removal-plan/vpsadmin`, branch
  `2026-11-26-snapshot-removal-plan`, exact newly-created base `99207a8d...`;
  initial checkout hook reported unsigned Overcommit config. A owns recovery;
  registration/base already recorded, hooks installed; no bypass authorized.
- `worktrees/2026-11-26-snapshot-removal-plan/vpsadmin-webui`, branch
  `dev/dataset-snapshot-removal`, base `ed4e67a9...`; creation completed.

Planning evidence baseline follows (not a current remote assertion). vpsAdmin baseline: cached `origin/master`
`99207a8dcd92f5907c52dbc99af52b30aa7ecac1`; local master differs and was
not used. All exact findings revisions are retained in design and evidence.

UI evidence baseline: separate `vpsadmin-webui` cached `origin/main`
`ed4e67a9db36758a7b3549141a0e348a4acf03be` and KB contracts cached
`origin/master` `c064b4fe87d66486c5eb8f43cb278a464d8574ab`. These are not
fresh remote or deployed-version claims.

## Commands run

- `dev-session current`: exact bound slug.
- `dev-session team list 2026-11-26-snapshot-removal-plan --as-is`: saved
  design/implementation/review purposes and workspace-write access verified.
- `dev-session team assign`: dispatched D/B/U with bounded investigation scope.
- Workspace status/index: shared `master`, unrelated dirty files preserved,
  index initially empty. No repository-declared hook framework found.

## Results

- Backend findings and original/U2 UI findings accepted. Lead sampled the existing
  disable-backups documentation, membership-aware snapshot and tree deletion,
  and PHP/React forms/handlers rather than repeating owner investigations.
- Existing commands support snapshot/branch/tree teardown, but static reference
  counts do not establish dependency-safe ordering. The proposed operation needs
  bounded dependency ordering and rejection of external references.
- Proposed UI: preview options, complete server inventory and first acknowledgement/
  Continue, then a distinct final destructive confirmation. Both confirmations
  bind to one manifest/options and reset when changed. Empty history structures
  and plan effects remain visible even when there are no snapshots.
- Preview is read-only without persistent resource locks. Final deletion must
  recompute its versioned inventory digest after storage locks/fresh reads and
  reject drift before metadata changes or deletion.
- React requires a published generated TypeScript SDK; Go/Rust/TypeScript contract
  checks and external KB impact assessment are later implementation dependencies.
- No tests, application changes, deletion, deployment or independent final review
  ran: planning/findings alone do not trigger final change review.
- Initial planning checkpoint: `22f7b9b1e`. Later accepted findings and updates
  remain local under the consolidated tracking-checkpoint cadence.

## User decisions and remaining work

- Original request was planning; later "implement it" authorizes accepted
  application implementation and isolated verification, not deployment/integration.
- User: "fwiw it should delete relevant dataset branches and trees". Include all
  selected backup branches/trees, including heads/empty histories; preserve live
  source filesystems and unrelated data.
- User selected "Disable plans by default (stop scheduled recreation)". Default
  `disable_plans:true`, with explicit false for a one-time purge. This supersedes
  provisional false defaults. Retained plans may recreate history after closure,
  with a new full first transfer.
- User: "this will need a double-confirmation in the UIs... listing all snapshots
  that will be deleted." D/U2 incorporated this requirement; U2 is accepted.
- Planning complete; D accepted after full brief review against all user scope
  decisions. No product decision blocks implementation planning. First-version
  scope is active datasets with one source copy; backup-only/expired lifecycle
  cleanup remains separate.
- Implementation must prove consistent preview reads, fresh under-lock scope,
  branch-before-origin deletion, lock coverage, partial confirmations and actual
  HaveAPI manifest/stale-error behavior. These are explicit package acceptance
  conditions, not claimed passing results.

## Cleanup

No deployment resources or production storage mutations. Isolated verification
resources must be tracked by their owners when created. Session remains open.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-26-snapshot-removal-plan/

Implementation milestone: complete flat Custom manifest v1, canonical v1 SHA-256
digest and ordinary errors.manifest_digest:[stale_preview] frozen in design.md;
A agrees. PHP/React independent interface work released, C/E informed. Real
serialization/concurrency/ZFS evidence remains explicit implementation acceptance.

Progress milestone (2026-11-27): A/B/C/D/E confirmed capacity and saved access.
Architect has no outstanding up-front design blocker; bounded implementation
clarifications remain delegated. React locked terminology source is vpsAdmin
`a65a4dfeb92a59df4a80a737a20bcbf8558793ff`. Client worktrees created at Go
`c91d9aeb04c21f6a491f2703f707a661323aec61`, Rust
`1ea32ccac64e35e325ae6bc47af1149ba5d89d17`, TypeScript
`c4e0b85b9f12656500b3acf9b9786cecc3c3c5c1`; generator HaveAPI input
`1ef9b204ba45bb261d3334be5c555cc1856b713b`, owner C. Final clean committed
API declaration/export is C's generation dependency. E's real-storage scenario
source covers two backup pools, branching/empty history, safe boundaries,
stale/partial cleanup and future full/incremental backup; A retains stale-loaded
scheduler concurrency proof. No long integration has started.

Checkpoint: A checkout registration/base/hooks recovery accepted; no repeat
worktree registration needed. C prerequisite batch passed without source changes;
[C client evidence](C-clients.md) owns exact tool/base/lock identities. Saved-input
checks are setup consistency only, not new API synchronization. B wrote PHP
controller/helper/form and focused real-client regressions, now checking them;
actual A serialized fixtures and final lead copy pass remain. C/React dependency
is first clean committed API declaration source/export. No final review or long
integration has started.

Lead directly applied English/Czech writing skills to React locale additions and
PHP helper/new Czech PO/UI documentation. PHP wording now distinguishes queued
work from completion and selected plan memberships from shared plans, with an
explicit irreversible partial-failure warning. Owners must regenerate affected
catalogs/update expected text and verify the changed copy before commit. E source
readiness accepted using supplied quick results and targeted scenario sample;
no runtime pass claimed. Its third Git window remains pending A then B.

Focused-check milestone: B source readiness accepted; latest new-removal suite
15 tests/83 assertions passes including compiled Czech controls; sibling/new
26/220 passed; prior full suite 248/2017 exit0 with unchanged warnings classified
in existing security-advisory/pagination source. PHPUnit CLI deprecation resolved
by supported history flag; no own runtime warning remains. No broad rerun needed.
React owner reports 30 manifest tests and 22 component cases passing, with 42/42
latest related discovery/stale/component batch; final genuine SDK adapter proof
still pending. A's actual stale.json fixture confirms ordinary top-level
errors.manifest_digest:[stale_preview] and endpoint no-task assertion; E recorded
it without conflating fixture evidence with storage runtime. Lead API/React docs
and API EN/CS writing pass complete; machine contract unchanged.

Backend proof milestone: actual preview/description/stale fixtures match the frozen
contract; targeted lead sample confirms full manifest keys/counts, no preview
receipt, and stale response:null + top-level marker. PHP real HaveAPI parity
check passes on all actual fixtures. B is now waiting only A's commit window.
A broad focused batch passed 77/78 (78 examples, about 2m27s): one new RR-current-
read test exposed stale associated Snapshot lookup after a current SIP query.
A owns the fix: current-read all authoritative graph endpoints and bind associations;
no schema/global-isolation/locking expansion. Targeted isolation/guard/lint checks
follow before final focused pass/commit. Do not repeat unaffected broad work.
React actual-backend-fixture boundary tests and pinned-toolchain typecheck pass;
current 30 manifest +22 component +20 adapter discovery/error cases pass. Final
real generated SDK call/wiring remains C's committed-API export dependency.

Commit/review ordering: A leaves the new all-tests.nix scenario registration hunk
for E's third commit so the first backend head is self-contained for C's isolated
export. E explicitly authorized to include only that A-prepared registration
alongside its two test sources; A owns selector validation. Application branch
pushes held until complete committed-deliverable final review to avoid triggering
long CI before review. Feature publication follows review; no merge/deploy grant.
React independent implementation now reports 91 focused cases pass; typed calls/
page wiring/final dependency checks wait C's genuine SDK. D remains current-package
blocked, not capacity for other work. Full branch final review risk is high
(admin authorization + irreversible data deletion + cross-project API), with all
four lanes and retained reviewer0 Sol/xhigh; no reviewer turn assigned yet.

A final quick-check milestone: 42/42 focused cases pass after associated-row RR
fix; separate real cross-connection lock proof 1/1 passes for scheduler/plan/clone/
transfer/child-create exclusion and locked shared-group skip. Earlier unchanged
DisableBackups/scheduler regressions retained from 77/78 batch; its sole failing
new RR test now fixed/passing. RuboCop touched10+final2, i18n regen/health, selector
16 tests/55 assertions, Nixfmt/whitespace pass. A staging/committing owned paths
only under first window, with E registration excluded. No functional blocker
remains before required commit hooks. C/B/E remain downstream, no branch push.

Commit-hook recovery: A hook exposed Overcommit staged-view interaction with
B's untracked helper (tracked B catalogs hidden, helper remains). B diagnosed
read-only; re-generation alone cannot repair that view. Lead grants B short
isolation of ONLY own untracked helper/test after A command terminal, inventory/
content/mode preserved in owned temp storage; A ordinary hooked retry; B restores
and verifies originals immediately after terminal result. No hook bypass, no
tracked/A/E source movement, no index handoff until restoration reconciled.
A/B coordinate direct and report effects; API tests unchanged and not repeated.

Backend committed/accepted: `10df8f0230507d63551ec727605c61dca3c7985c`, exact
base `99207a8dcd92f5907c52dbc99af52b30aa7ecac1`. Hooks terminal0/pass with
no bypass. B restored temporary helper/test byte/mode exactly; original paths
present, temp copies absent, index empty. A explicitly returned first window;
B's second window granted for nine owned paths. E third remains pending. C
resumes isolated committed-source export from 10df8f0 without shared index work.
No push/default integration/release/deployment; A owns any later review fixes.

Review assembly package R released to implementer0 after accepted A delivery,
explicit capacity and fresh roster check. R owns review-packet.md/final A evidence
only; collects exact owner facts, complete series/diffs/migrations/consolidation,
provenance and doc routing without duplicate checks/analysis. C/D final fields
remain pending; lead invokes reviewer0 only when complete intended commits/quick
checks exist. B exclusive second index currently running ordinary hooks with its
nine paths; E awaits terminal B return, C isolated export can proceed in parallel.

PHP committed/accepted: `6103662dd71f55073a9b85be5ce251e64d32c561`, parent A,
exact nine B paths and all required hooks pass terminal0. B explicitly returned
second index, E third window opened for scenario pair + prepared registration.
B supplies final packet to R and retains later findings/browser ownership. C
reports repeat raw export/provenance byte equality; exact raw schema SHA256
`41a951f1a5509fd9105eb2cf27dbd14f0e0d3b15842615ec66d4774f089ba11c`
(corrected transcription). Final per-client generation/provenance stays with C.

Storage scenario source committed/accepted at `838af886c12e24c6c765819ac3526c3233e80e3f`
parent B6103662, exactly scenario pair+registration; required hooks terminal0,
index returned. B now exclusive short history window: hooked viewport fixup and
fold into B/replay E, keeping A exact ancestor, preserving E source/author and
supplying old/new range+equivalence. Final B/E heads are pending; no migrations.
C generated checked TS archive delivered to React:
`/tmp/snapshot-removal-ts-candidate-10df8f023/vpsadmin-typescript-client-0.7.0.tgz`,
SHA256 `f19547ab137b37f7ed765763644686616e3c1e2618be100493b1aa2426b83002`.
This is labelled0.7.0 development bytes, not the registry0.7.0 artifact. TS build/
typecheck/consumer/20 tests+packed consumer pass; initial consumer failure was old
schema hash expectation, corrected with exact new export. Go/Rust quick checks
pass; C owns final input equivalence/provenance/commits. React verified candidate
hash and resumes typed adapters/plans-page wiring plus final quick batch, with
repository-supported temporary unpublished SDK input that cannot merge until a
published replacement. No version bump/publication/default merge/deployment.

Final vpsadmin source history accepted after B follow-up window terminal return:
A `10df8f0230507d63551ec727605c61dca3c7985c`, B
`355433439b422234cc33f0ca686f920642b9bad4`, E/final
`44a76f5f1e8e61189616d88fc2aedee17bb22ea4`. Old B6103662/E838af886 and
fixup4111fd retained as provenance only; complete final series has no obsolete
iteration. Final tree22a7243 matches pre-squash fixup tree; only accepted browser
viewport patch differs from oldE, E three blobs/authorship/message identical,
A/API/exporter inputs unchanged, tree/index clean.
C source delivery accepted at Go `e5605d095d03311770b515facb885e1ae7dd5c86`, Rust
`313ae63950c757ddba7bbdf08773f31f99b00614`, TS
`18d58b97e48a87c7b9248e1efaddbf30dc1a6dbd`. C evidence complete, targeted
generated-member samples match Rust JSON/TS unknown+required digest/task metadata.
Go typed Custom omission explicitly accepted existing boundary, no full Go preview
support claimed and no generator expansion; R includes it for independent review.
Main SDK doc writing pass complete; final React typed wiring/quick/commit remains
sole intended source dependency before final review. No long checks or pushes yet.

React final source accepted at `93971218680ac29a9eed37bbcb36f30a65f1de99`, base
`ed4e67a9db36758a7b3549141a0e348a4acf03be`, two logical commits: SDK stream
`ad8511d0b2a644b7a9030759519286a1576976e4`, UI/adapters/locales/tests/docs
`9397121`. Complete intended working tree/index clean. Final ci:quick, 114 focused
cases/4 suites, Nixfmt, production audit0, docs299/76 pass; watcher terminal0 in139s.
Main targeted genuine generated call/preview options/receipt sample supports
acceptance. No declared hooks to bypass. Archive provenance binds final TS commit,
all693 generated sources and six metadata blobs. Final SDK documentation pass
complete; registry replacement is explicit premerge prerequisite. R must finalize
D fields before lead invokes verified reviewer0 (Sol/xhigh, read_only, exact
same-session roster ready/independent), all four high-risk lanes. No long check,
application push, release/integration/deployment yet.

Final independent review invoked via same-session assignment ce10c68e-8ead-4fa8-
a911-f06f019b2808, runtime queued receipt01a21c62-7ee8-78a3-8779-892cd252d92a.
Fresh roster verifies reviewer0 thread01a219ca-c05f-72e0-8a90-f8aea0695f6d,
review purpose/read_only/ready, saved gpt-6.1-sol/xhigh, independent/unoccupied;
no model/effort override/fallback. High risk/all four lanes, complete final heads
and sources in accepted [review-packet.md](review-packet.md). Reviewer directly
reads mandatory skill/lanes/local instructions, no nested reviewers or source
mutations. Target report review.md. R accepted complete and capacity returned.
No long integration/application push/production mutation before review decision.

Postreview verification preparation: selected CLI package resolved to
`/nix/store/n2192vx80yfylnqqich8839xx20ais7i-dev-workspace-0.2.0`; validated
catalog1184a2cf511b6e77ff7afe12433027abe06e8bb0b897f39cffc26efd443d1a7c
utility verification_watcher is gpt-6-luna/low, operation lifetime/max1, full_access.
Matching native config utilitydw_c699c3bf36ffc569cca1d7f83580bf68e6fffbb536cfad0d
uses danger-full-access/never. No operation launched; reverify acknowledgement
policy/package/source before relying on native watch. C exact longer Rust batch
prepared; D exact full-tests/build, registered loopback browser/screenshots and
Nix package batches prepared, all remain held behind independent review. No
credentials/production storage or deployment access required by these checks.

Independent reviewer runtime checkpoint confirms exact thread/session, saved
reviewer0 gpt-6.1-sol/xhigh/read_only, all four lane references and current routed
repository/workspace guidance read. Initial scope check sees no generic purge
framework/schema/node-protocol expansion; tracing concurrency/failure/UI consumers
continues, no final finding/acceptance yet. Saved read-only role means complete
report will return through report_to_lead; lead saves review.md verbatim instead
of changing role/access or requiring reviewer artifact writes. This is no blocker
and introduces no user approval request. Long-check release remains held.

Independent review Important finding R1 (risk/general): completed
TransactionChains::Dataset::RemoveSnapshots STI rows remain in DB, so class-lacking
old backend readers can raise SubclassNotFound even after pending work ends.
Accepted narrow documentation fix: every API history reader must retain compatible
STI class/backend once any chain exists; completing pending tasks alone insufficient,
no historical-row rewrite/deletion/generic fallback. A-review-fix1 assigned after
R acceptance/capacity + fresh roster, exclusive docs-only vpsadmin index window.
Main supplies direct English copy; A normal hooked separate operational-doc commit,
unchanged API/schema/export inputs, exact addendum/direct verification. Architect
updates design.md only. Reviewer continues exact-source review; no broad rerun
requested and long checks/push still held. Final report will retain R1 disposition.

Independent review Important finding R2 (general/verification): new retained-plan
scenario expected two scheduled backup actions, but standard daily_backup DSL
creates one destination action via take!; explicit fire_backup chains do not add
scheduled actions. E assigned smallest source correction: real retained scheduled
destination full/incremental proof plus ordinary explicit Backup for other pool,
retain both-pool payload assertion, no production DSL/harness changes. Fresh roster
workspace_write confirmed. E disjoint source edits allowed while A docs fix window
active, no staging until lead grant. Reviewer continues exact original ranges;
owner diff/check/head will support direct narrow-fix verification before long VM.
Two Important findings now tracked with fix dispositions; no Blocking finding
reported yet, no final review conclusion or test release.

Final review completed: no Blocking; Important I1 retained STI rollback history
and I2 single scheduled backup fixture fixed, Advisory A1 Go output limitation
clarified. Verbatim original report and exact I1 reviewer addendum copied from
own reviewer transcript into review.md, main reconciliation appended separately.
Direct narrow checks accepted docs-only vpsAdmin d0f5492, test-only vpsAdmin
`84bfc24b42bd2effc2e6e99b8e0479288ddde71d` and README-only Go
`bc8e3c3ae37cb5e53fdb298c54c875c43b935af8`; normal hooks/source checks pass,
all effects/index windows returned. No schema/API/runtime/contract expansion,
no broad rerun under step9, full original reviewed ranges/history retained.
E isolated storage command released at final84bfc24b using first fresh watcher
slot/current installed Luna/low full-access policy, exact input/runner evidence
required; fatal/uncertain state and unexpected kernel stop preserved. Await
actual launch receipt before reporting running. C/D long batches prepared and
will coordinate remaining utility capacity. Feature pushes held until local
check outcomes settle to avoid superseded CI; no production/integration/release.

Long execution receipts: E exactstorage argv launched once, native session33811,
operationd783da68-cbd2-41bb-b6d6-7f5db38b5b33, final84bfc24; owner minimal-parent
fallback after verified namedutility binding unavailable/no watcher launched.
Evidence e-storage-run-84bfc24/{input-receipt,flake-metadata,command.log,status}.
Runner reserves3VMs24GiB RAM/shm16CPUs; about4.4GiB shm headroom. PHP browser
VM runner held until E settles unless existing isolation/resource proof permits.
C Rust batch exact313ae6395 launched once native25478/log/tmp/snapshot-removal-
rust-long.log, parent fallback/no utility. D full-tests/build at93971218 launched
with maxWorkers2, parent fallback/no utility; candidate installed-file equality
and graph guards pass. D evidence d-react-postreview-unit-build.log, browser max2,
Nix--max-jobs1--cores2, no VM. Current installed runtime changed to4d0iy6l...;
owners verified same catalog1184.../Luna-low/fullaccess namedutility identity
before their attempts. No uncertain duplicate launch or changed team settings.
No watch ownership duplicated by lead; owners report results/escalations.

Runtime milestone: E closure/image prep finished11:07:24+0100,3guests launched
11:07:40-42, scenario evaluating examples/no assertion failure reported. Config
/nix/store/gywlsn200706gfqn5q9y3pycrndx6lsg-os-test-storage-dataset-snapshot-removal.json,
runner source /nix/store/zg1664ary9c3f80m8ri2iwdldmv1kcfm-source matches7 input
bytes; actual systems/full26.7MB recursive graph retained ignored in E run artifacts,
SHA2564673ffabfae297647cc6487e89f1f95eb969f056b69cf263f8004b57c3474341.
No kernel build reported, native33811 still running, no storage pass claim.
C default current-compiler12tests pass, blocking/docs/package/MSRV ongoing.
C procedure applicability accepted: Rust development verification explicitly says
ordinary checks need no live API and real_vpsadmin is #[ignore]/opt-in; unchanged
runtime/generator + additive generated task requires offline matrices, not optional
live VPS/DNS/Custom/token fixture. No production acceptance claimed or waived.
B VM browser stays sequenced after E: separate runner invocations lack shared
admission and oversized-alone fallback can overcommit; fresh short state-dir and
actual headroom/guest-release proof required at later B release. No runner fix
scope or concurrent VM invocation.

Long result milestone D1: reviewed React93971218 full suite381files/2680tests
passes native48471 exit0 (539.84s); one production BFF-mode build24.17s passes.
Input/dist build-info exactfullhead/dirty:false, no source drift. Normal chunk
size advisory only. Owner log d-react-postreview-unit-build.log. Initial3-8m
estimate overrun reassessed from active changing test workers, no aborted/restarted
coverage. D now registers own fixture2cf3730e-f6ed-4e5e-98b3-a9476d89c929 on
successful bind-probed58477, no adoption of occupied5187/5188; browser12cases
EN/CS desktop/Pixel5,max2/retries0/maxfail1 next. No browser pass yet.
C currentRust default12/blocking12 and docs pass, package verifying extracted
crate, MSRV pending; no live-server proof and no production dependency.

D browser first attempt87442 stopped at pre-page loader failure: generic Linux
cached Chromium1228 rejected by NixOS stub-ld127, no product assertion/screenshot.
Owner bounded diagnosis found immutable Nix-patched playwright-browsers store
/nix/store/bcf8w1529mgspizwjsp3iwvaq26plrgj-playwright-browsers, same pinned
Playwright1.61/Chromium149.0.7827.55/revision1228. Minimal actual chromium.launch/
version/close passed; one unchanged12case batch rerun authorized by corrected
environment, separate logs retain first failure. Source93971218 unchanged,
registered service2cf3730e...ready58477, package batch pending. No system browser
substitution/policy relaxation or automatic blind retry.
C current-compiler matrices/docs/package verify pass; exact MSRV1.95 installed
and compiling default, blocking pending, within10-25m initial estimate.
E first real fixture example executing after successful service/queue setup;
no storage assertion outcome or source edit yet. B VM still waiting resources.

C longRust complete/accepted: exact25478 terminal0 in17m10s, same clean313ae6395
and schema/locks. Six required commands pass: current1.98.1 default12/blocking12,
docs, package; MSRV1.95 default12/blocking12, live1/2 ignored intentionally.
Verified715file/183KiB compressed crateSHA2560773bd4503c50676e153415aaa3308a8ae092378f43d42e4e23a5b6ffec98221,
log21cfb83fcb348c40d2f1ef49ffecd74ab75691f37f512756a66451a23cbcec3e,
all owned process descendants ended/no utility/VM/shm/liveAPI. Optional live
fixture remains unrun by supported applicability, no actual storage claim.
D initial corrected browser12/12 passed56.1s, eight original screenshots shown
(main desktop review +CSmobile final sample). Owner visual inspection found
concrete desktop dialog four-column total-label overlap; smallest dialog2-column
fix +containment browser assertion authorized, no copy/API/mutation change.
D stopped own package build22547/PID2434061 before editing and must reconcile
all effects terminal; affected component/4browser recapture/package newhead only,
reuse full2680/old12 evidence within unchanged scope. No broad unchanged rerun.


D final visual narrow fix accepted at `189ce85e5836df5ecc3d098e6202fdbb943fdd96`:
main exact3file5+/4- diff +new EN/CS desktop originals viewed, four affected
newhead cases pass23.9s,40component/types/style checks pass, mobile originals
byte-identical. Newhead server32aa90cb...ready38495/@viteenv dirty:false. Final
screenshots d-react-screenshots-189ce85e/index.json bind paths/hashes/head, prior
buggy/loader attempts retained. Nix5output/check batch29075 now running max1cores2,
no-link/no-lockchange; source checker18files pass, overall package pending.
E storage still first fixture queued chain5, removal never submitted; no queue/
lock forcing or duplicate run. HostVM resources remain reserved; B waits terminal.

D all local gates accepted: final189ce85e clean, immutable frontend/BFF+3checks
pass native29075exit0, exact graphs/storeoutputs/provenance in d-react-evidence.
C and D feature-publication packages released (SSH feature only, no default/
registry/deploy); D requires lead prose pass on draft PR before creation, SDK
publication prerequisite explicit. CI exactrun/attempt/head IDs will go to lead
runtime-ci observer, no duplicate native watcher. API publication remains held
pending own storage/PHP/KB runtime outcomes.
E first runtime failures: fixture example1 failed931.13s at11:30:25CET, preview
example2 failed16.04s at11:30:41; same33811 continues remaining native examples.
No deletion pass/removal cause established. E prioritizes first concrete command/
output/task cause, retains full guest/DB/ZFS evidence; graceful native failfast
only if supported/owned, otherwise terminal accounting. No forced queue/lock
repair, blind rerun or source edit during uncertain effects. B resources held.

Client CI terminal outcomes via durable runtime-ci observers: Rust run45982898951
attempt1/commit313ae6395 success, monitor2fb47081-8032-433c-8cc6-984b63cd89a4;
TSrun45982934008attempt1/commit18d58b97 success, monitor0d127c1a-e3be-4e36-adc5-
343328f6cc73. executionOwner runtime-ci verified at registration; no nativewatcher
or duplicate poller. C SSHfeature heads fresh equal exactsource, defaultsunmodified.
E first cause: unrelated standalone dataset3 on hypervisorpool has no VPS; existing
Dataset::Snapshot.Create rootVPSfind_by! returns objectnotfound before removal.
Fixture-only correction approved after original terminal: ordinarycreate_vps+
dataset_info samepool preserves unrelatedplan/historymap. Existing before(:context)
setuphook instead firstit stops dependentexamples on setupfailure; no runnerchange/
customguard. Original33811 final6/6stillactive, no repair/retry/sourceedit yet.
D draftPR title/body directly edited under writing skill; exactpublishedSDKgate,
archivehash/source, factualscopedchecks/screenshots and backendfixturefailure/no
storageclaim preserved; one draftPRmain workflow release,no defaultmerge/deploy.

Publication checkpoint: C Go/Rust/TS feature branches remoteSHAs equal exactfinal
heads; Rust+TS runtime-ci outcomes success at exactruns/attempt1. ReactSSHbranch
remote189ce85e verified, draftPR338main created using directly accepted title/body
SHA2568f727169b437a0de3ca7de36c2dc8dd8927e1a4c5e4eced80c6da14c008886dd;
mainbase unchangeded4e67a9, no rebase/defaultmerge/release/deploy. StablePR
https://github.com/vpsfreecz/vpsadmin-webui/pull/338.
Runtime-ci exactReact observers registered with executionOwner runtime-ci/no
nativeutility: pushbroad45983136238(wf369520614)monitorf6495834-dc68-4b25-a8f8-
5d9d45d1a972; PRCI45983648513(wf369520612)monitorc3e9c278-c5a0-4dbd-a3c8-
b7b1776b420a; PRsmoke45983648595(wf369520616)monitor920f4954-6209-46ac-82ec-
358af72a11b0; PRbroad45983648636(wf369520614)monitor1403b1f4-b30d-414c-af86-
232b3fb62cf1, allattempt1/exact189ce85e. NoCIoutcomeclaimed yet.


Eoriginal33811 terminalexit1 at11:44:53CET,42m20s/runner2515.06s, all6failed
following invalidfirstfixture. Nativecleanup11:44:52, recorded3QEMUs and wrapper/
runner/children absent, no exactresultdirprocess/lock, rawdisks/logs retained;
no manualqueue/chain/lock/signal/privatehelper intervention. Onlyfailed evidence.
Accepted corrected830242d322cb8762d7cd152150ab37c79ec82de6 (corrected mistyped
initialSHAsuffix), parent84bfc24, onefile7+/3-; hooksallpass/no warnings/clean
indexreturned, API/packages/lock unchanged. Scenario09191f5e04ab1f34427427df62d14df6ae8482e3;
helper030ef2b7f43f1b1320bf01f9de642c26c6d819ec unchanged. Beforecontext is setup,
remaining5examples preserve all required assertions. B releasedsolelocalVM next
at830 onlyafterfresh24GiB+reserve fit, freshshortstate dir; EqueuesafterB or exact
remoteCI. A ownspublicationprep/CIeligibilitynoextraexecution yet, no defaultmerge.
