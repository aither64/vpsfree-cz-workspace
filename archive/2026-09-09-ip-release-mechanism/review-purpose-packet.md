# Purpose eligibility and documentation placement review

Review the bounded follow-up, not the already reviewed prerequisite series.
Read the mandatory-change-review skill and your assigned lane reference. Work
read-only, perform your own review and do not spawn nested agents. Report
Blocking/Important/Advisory findings with paths and commits; no findings is a
valid result. Inspect source and consumers independently.

## Outcome and decisions

The user found owned IPs from any-purpose networks missing in WebUI Networking.
Network/IpAddress/HostIpAddress Index used literal purpose=vps equality. The user
chose a separate usable_for=vps|export filter, preserving literal purpose, and
requested adoption throughout Networking and DNS lists/selectors. usable_for
includes any plus the requested purpose. Both supplied filters intersect, and
visibility/other filtering still apply. This is network-purpose compatibility,
not assignment availability. No arbitrary multi-purpose CSV parameter or change
to existing purpose semantics. Campaign selection/release logic is unchanged.

Reorganize IP release documentation by lifetime/owner under the updated installed
skill and runtime guide. Preserve all accounting, writer coordination, pending
recovery and rollback requirements. No invented release numbers or compatibility
for intermediate unmerged feature schemas. No screenshots, new migration, mail
changes, generic locking changes, production deployment or session cleanup.

## Repositories and commits

Workspace root: /home/aither/workspace/ai/vpsfree.cz
Session: work/2026-09-09-ip-release-mechanism/{plan,state}.md
Worktrees: worktrees/2026-09-09-ip-release-mechanism/<repository>

- vpsadmin base0cb73e7390dd345118b6e3080e88ad758c53da92,
  head039ee3b6f52f9f51a0136e79691b07bf8a7132a4.
  - 9e2ecb0a5: additive API filter, small Network mapping, parameter locales,
    SQL application, member input whitelists, deterministic Network ID order,
    API contract specs. Explicit order fixes an IN-query pagination regression.
  - cd1d5d1e8: Networking/DNS consumers and browser assertions. DNS transfer
    selector also handles a compatible any-purpose interface without a VPS.
  - 039ee3b6f: documentation placement and filter explanation.
- vpsfree-kb-contracts base13fdab021319c3654b86175095a62e3365d322e9,
  heade550be8ff402a9222bd2f37894e328de12095b91. Five exact vpsAdmin references;
  only the vpsadmin lock node changed, explicit OS6bdf458fd override retained.
- vpsfree-notification-templates stays f275bf35abc0dc501881b5af78b1e19fb98aec68.
  No diff for this follow-up.

These are retained unmerged feature branches. Both project upstreams were
fetched; vpsAdmin was rebased onto instructions-only upstream941451cff.
Old follow-up head6ab80f551 differs from the reviewed tree only in upstream
instruction files and their docs index entry. All application tests still apply.
Current master is an ancestor. vpsAdmin is pushed because the
KB contract fetches its exact GitHub revision. Hosted workflows start on push;
no local long integration test has started before this review.

## Documentation

vpsAdmin docs/README.md indexes the following:
- docs/ip-release.md: campaign behavior, atomicity, outcomes, retry, privacy/UI.
- docs/ip-locking.md: lasting ownership/accounting, reservation participation,
  provenance and network invariants, asynchronous disown completion, filters.
- docs/ip-ownership-operations.md: repeatable accounting audit, retained SQL,
  verified reconciliation and pending-chain recovery.
- docs/upgrade-ip-ownership-reservations.md: existing multi-location charge
  column/legacy writers to coordinated writers plus migration20260909170000;
  all writer, schema, registry, WebUI/discovery ordering and rollback limits.
Session documentation-map.md maps the handoff; rollout-notes.md owns earlier
review schemas/resets, site overlay steps and this individual review update.
Check applicability/placement and retention, not just links.

## Verification

- API first run:62 Index examples,61 pass/1 fail. Failure was new network
  compatibility results arriving in purpose-index order with an ID cursor.
  Fix: explicit Network.Index ID order; corrected network contract12/0
  (seed58058). Final it_behaves_like member cases for IpAddress/Host2/0
  (seed24422). Other resource cases passed in the original run (seed61785).
- PHP syntax and PHPUnit96 tests/398 assertions passed. Final DNS syntax passed.
- Ruby lint for eight changed Ruby files passed; all commit hooks passed.
- API locale normalization passes with only usable_for keys added. Core-only
  normalization was corrected to retain existing plugin translations.
- Node syntax for three changed browser files passed.
-28 local Markdown links/anchors passed; manually checked source/destination
  map for provenance/resource-type audit, chain recovery, writer/registration
  freezes, overlay/discovery order, history retention and redistribution limits.
- KB bin/check before the instructions-only rebase passed: 60 concepts, 120 variants and all
  existing image references validated. No screenshots generated and no page
  labels/routes/contracts changed. Rebased exact-pin recheck is delegated to
  purpose_ci_watch; its result will be recorded before reviews start.
- Planned long validation: webui#networking-dns, current-head CI and review UI.

## Ownership, consumers and compatibility

The Network model owns compatibility mapping. Existing allocation selection
already accepts any+vps or any+export, but its allocation/locking code is not
changed here. The three public Index APIs retain literal purpose and existing
member scope/administrator owner filtering. WebUI uses the pinned PHP client's
API discovery and scalar query parameters. The Go client exposes literal
Purpose; no manual Terraform purpose usage was found. Existing clients keep
working without regeneration. New WebUI calls require the new API first.

The live review WebUI currently uses a runtime copy of its previous forms while
the API is old. The deployment will suppress repeat dev seeding, preserve current
ownership/quota/campaign data, deploy the API before exposing new forms and
refresh discovery. Documentation moves alone cause no deployment. See session
rollout-notes.md; do not execute deployment or mutate the cluster during review.

Overall classification: high because public filtering/visibility and operational
upgrade/rollback guidance are touched. All four mandatory lanes apply; reviewers
must use gpt-6-astra with xhigh effort and fresh context.

## Applicable current instructions

Read workspace AGENTS.md and its applicable routed procedures, particularly
documentation, git, verification and knowledge-base. Read each project AGENTS.md
and vpsAdmin docs/agent-instructions/{development,testing,localization}.md.
The KB workflow is in the existing vpsfree-kb-contracts worktree (the older
external name in vpsAdmin localization.md refers to this same repository).

## Remediation boundary under preparation

All initial reviewers completed. Architecture/risk/scope reported the same
Important no-VPS export-interface issue; general noted the test gap.
The remediation permits NetworkInterface.Show for its VPS/export owner or admin,
while keeping Index/Update VPS-only. IpAddress.Show association expansion also
permits export-owned allocation metadata that HostIpAddress already exposes;
direct IP visibility stays unchanged. PHP guards vps_id before association
resolution and suppresses VPS actions for export interfaces. The owned/unowned
export fixtures cover list, details, PTR and DNS selector rendering. No ownership,
quota, assignment writer, campaign, schema or notification behavior changes.
Architecture and risk will review the committed final boundary in fresh contexts.
