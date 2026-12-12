# 2026-10-17-team-delegation

## Goal

Make leads coordinate and communicate when implementation specialists exist,
and give new Full-team sessions two implementers. Preserve hands-on lead work
in smaller teams without implementers. User accepted the proposed plan and
requested implementation on 2026-10-17.

## Affected repositories

- dev-workspace: repeated-role catalog counts, creation/recovery validation,
  fallback prompts and presets, tests and owning documentation.
- workspace: installed role prompts and roster, workspace instructions and
  policy tests, nested runtime selection.
- vpsfree-cz-configuration: matching dev-workspace channel selection and
  aitherdev deployment.

## Approach

Use end-to-end work packages with owners, acceptance criteria, dependencies,
and checks. Architect owns Full-team investigation/design and implementation
boundaries. Implementers own execution, tests, technical docs, quick checks,
commits and follow-up fixes. Lead retains acceptance, coordination, tracking,
approval-bound actions and user communication. Serialize overlapping edits and
Git operations. Lead-designed retains lead-owned design; Solo and Lead and
reviewer retain hands-on leads. No automatic scheduler is introduced.

Add catalog schema 5 with optional initial_member_counts (default one per
non-lead role), retain schema-4 reads, and create stable numbered members.
The site's Full team has lead, architect0, implementer0, implementer1 and
reviewer0. Keep the unmanaged compatibility recipe unchanged to retain retries
of its preceding three-specialist reservation. Reject oversized fresh selection
snapshots and guard exact journal publication under the existing 64 KiB bound.

## Decisions

- Coordinator policy with narrow coordination exceptions when implementers exist.
- New teams only: no saved prompt refresh or existing roster changes. Forks and
  retries retain their exact selections. Shared guidance remains globally visible.
- Existing models, effort, access and default preset remain unchanged.
- Missing specialists allow lead execution; busy or inaccessible retained
  specialists require resolving the condition instead of taking their work.
- Deployment and reporting repair are in scope. The latest conditional approval
  permits the three named default-branch integrations only after review/checks
  and actual deployed reporting pass; state.md records its source and scope.

## Compatibility and deployment

Existing roster and receipt field layouts remain unchanged. New runtime must
read preceding catalog schema 4 and old single-member receipts. Old packages
cannot consume new repeated-role creation snapshots; recover forward using a
compatible package. No database, external service protocol or managed-node
coordination change is intended. Direct threads do not require more native
child capacity. Pair workspace's nested runtime pin with configuration's
dev-workspace channel; preserve extension and unrelated inputs. Build and deploy
feature refs under the aitherdev machine reservation; application selection is
through the user profile. Preserve deployed generations and recovery evidence.

## Documentation

Readers: leads, architects, implementers, package maintainers and operators.
Keep durable behavior in runtime session/portal docs and site team guidance.
Keep exact rollout revisions, commands and evidence in this initiative.

## Testing plan

Focused catalog, runtime, web/CLI creation, receipt/recovery and prompt tests;
validate count failures and digest compatibility. Check interrupted creation,
forks, retained prompts and adding the next numbered member. Commit intended
changes and run mandatory independent review before longer packaged/integration
checks. Run final deployment-pin consistency check and smoke-test both members.

## Accepted reporting repair continuation

The current user approved the decision-complete daemon-start reporting repair
and conditionally authorized integration: "deploy it and if verified, merge it",
then "Implement the plan." Exact targets/order and proof conditions are in
state.md; this supersedes the earlier merge hold only for those three defaults.
Design.md owns the pre-implementation brief. Preserve original behavior/evidence;
repair only tool registration, routing/locked identity validation, compatible
host preparation/recovery, tests and owning docs. No roster or Codex migration,
sandbox expansion, prompt/settings changes or automatic completion forwarding.

## Urgent pre-deployment catalog recovery repair

The user additionally required fixing the demonstrated stale-catalog form loop
before deployment or integration. Exact preacceptance rejection returns an editable
saved draft with text, settings and uploads preserved, then fresh team-policy
acknowledgement. Installed digest is checked before a removed team is resolved.
Only unavailable teams block resubmission; exact model/effort overrides retain
their existing discovery-failure behavior. Ambiguous acceptance retains the exact
request body and ID. Design.md records the preimplementation brief; owning
session-preparations.md explains the supported recovery contract. This repair is
a separate runtime commit under the same final review/check/deployment gates.

## Live catalog blocker and owned idle continuation

User renewed the live repeated-stale-catalog blocker before pending profile
activation. Read-only live backend observation confirms fresh GET digest
bd3278a2 and predecessor preparation.js without structured rejection recovery.
This is the already-reviewed fixed browser path, still undeployed; do not invent
a second fix unless additional evidence shows a distinct defect. Preserve all
saved text/settings/uploads and ambiguous acceptance protection. Add actual
fresh browser session creation plus stale saved-request recovery to post-cutover
acceptance before conditional merges. Live session creation necessarily follows
the repair's profile activation; no CLI-only creation proves this browser fix.

User also explicitly requested concrete background continuation on natural idle.
Use one owned bounded service: up to24 read-only require-idle checks of this lead and the exact previously
observed foreign blocking thread, five minutes apart (at most two hours).
Invoke the exact reviewed candidate-reconcile on the original job/attempt only
after both known blockers prove idle. These prechecks never quiesce, send work
or change foreign state; they are hints, not a substitute for the command's
complete final locked idle checks across every session. Any additional actual
busy blocker discovered by that normal guard returns to bounded waiting. Candidate recovery
retains all exact source/token/owner/reservation/job and final locked idle checks.
A busy race returns to bounded waiting; a non-busy failure stops with receipts.
Already-selected candidate uses stable original-job reconciliation. No new job,
owner, force, daemon restart bypass, or indefinite poll. Own lead turn must settle.
Retain compact progress, status and logs; successful original job emits native
coordinator notification. A finite terminal deferral remains visible for external
read-only supervisor. Keep reservation and every session/branch open.
