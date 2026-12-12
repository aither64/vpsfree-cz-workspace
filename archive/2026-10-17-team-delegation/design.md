# Team delegation design and verification brief

## Ownership and scope

This thread owns implementation because the new initiative was created without
a Codex roster. Runtime, site policy, docs and matching deployment pins are in
scope. No existing session prompt or member is reconfigured.

## Catalog and creation contract

Schema 5 adds optional team-level `initial_member_counts`, an object mapping
existing non-lead catalog role names to positive integer counts. Omitted roles
have one member. Unknown roles, lead counts, null/noninteger values, counts
above 63 and expanded totals above 63 specialists are invalid. A count-bearing
team must fit max_open_agents. Schema 4 forbids this field and keeps its exact
existing digest and interpretation. Nix accepts both input versions; Go accepts
both installed catalog and metadata versions. New site configuration emits 5.

Sorted role names expand into contiguous canonical zero-based addresses. Keep
designer -> architect mapping and one native role policy per role, not per
member. Creation member/role lists remain the saved authoritative selection.
All Go/Ruby receipt and preset validators check contiguous indices per role,
including interleaved roles, and reject duplicates, gaps and noncanonical
spellings. ApplyPresetSpec stores the actual index. Existing manual add/fork
logic already supports numbered members; verify it with repeated-role creation.

The site's Full team uses implementer count 2 and max_open_agents 4; native child
capacity stays 4 because direct team threads require no native capacity. The
legacy unmanaged Full-team recipe remains unchanged so preceding interrupted
reservations keep their exact retry path. Other preset composition is unchanged.
Fresh selection acceptance bounds the serialized creating-journal envelope,
including JSON escaping, a maximum filesystem-length slug and trailing newline,
against the existing 64 KiB limit. The writer checks its exact encoded record
before publication. Retained snapshots keep their existing readers and limits.

## Coordination policy

Full-team lead performs initial scoping, routing, acceptance inspection, session
tracking, approval-bound coordination and user communication. Architect owns
substantive investigation/design and independent implementation boundaries.
Implementers own bounded end-to-end packages, diagnosis, source/tests/technical
docs, quick checks, commits and review fixes. The lead maintains a small owner,
dependency and acceptance backlog and assigns useful independent work to both
implementers. Serialize overlapping edits and staging/commits; do not duplicate
specialist investigation or take over blocked assignments. Short coordination
steps are permitted; dependent implementation remains delegated. Lead-designed
keeps lead-owned design. With no implementation members, the lead implements;
temporarily unavailable members do not qualify for that fallback. Long checks
retain the separate utility watcher and independent review retains its gates.

## Compatibility, deployment and recovery

No roster/creation receipt field change or database migration. Both old and new
single-member selections remain readable by the new runtime, with saved settings
unchanged. Old binaries reject new repeated-role creation receipts; recovery is
forward-only. Existing forks/retries preserve their saved lineup, even after
catalog change. No API client generation, service protocol or node update is
needed. Publish runtime before selecting its exact feature revision in the
workspace nested override and configuration dev-workspace channel. Preserve the
extension revision and other inputs. Verify paired locks, deploy aitherdev under
its coordinator reservation, then select the composed application user profile.
At the original checkpoint no master integration was authorized. The current
conditional integration direction is recorded in state.md. Retain generations,
branches and logs.

## Acceptance and checks

- New Full team has lead, architect0, implementer0, implementer1, reviewer0 with
  existing role policy and settings; portal count/summary reports five/two.
- Both managed and unmanaged creation store index 1 correctly, retries reuse
  exact identities, forks preserve them, and subsequent add chooses index 2.
- Every receipt reader rejects gaps, duplicates and malformed addresses and
  accepts old receipts and the expanded selection; schema-4 digest stays stable.
- All four mode prompts and workspace guidance agree on ownership and review.
- Quick: focused Go catalog/runtime/web/lead-policy tests, Ruby receipt tests,
  instruction tests and Nix evaluation/format checks. Commit and independently
  review final history and compatibility before long packaged checks.
- Longer: packaged catalog/site policy and affected Go/Ruby suites; paired-pin
  deployment check, composed package build, scoped aitherdev build/dry activation,
  guarded deployment and member creation/assignment smoke check.

## Reporting repair design and verification brief

The accepted reporting repair is owned by this solo lead. Native 0.163.0 does
not install a newly inserted per-thread MCP server on a materialized warm
thread. External disposable synthetic probes also established that model tool
calls carry native `_meta.threadId`, and the direct native call API replaces a
forged value with the actual thread. These are supplied probe findings; this
initiative will add an executable pinned-native regression and live acceptance.
No Codex or codex-web upgrade/API change is intended.

Register exactly one owned `mcp_servers.team_reporting` stdio server when each
registered workspace's shared daemon starts. Generate separate restricted `-c`
assignments for that server only; preserve unrelated MCP configuration. The
helper receives package, state, workspace and stable host-profile authorities,
including custom profiles. Its changed exact launch argv/digest must require
normal idle daemon reconciliation even when the native executable is identical.
Do not reconfigure saved settings or bypass busy sessions. Preserve prior helper
request/probe contracts and marker/pending readers. Advertise reporting startup
support separately in the runtime contract so new host commands pass the new
profile authority only to compatible helpers. The installed predecessor cannot
validate the new MCP launch argv: first upgrade preparation uses the supported
candidate-aware host entry and activation retains exact coordinator generation,
owner and claim checks. Interrupted selection recovers forward to that candidate.

The workspace-wide MCP tool accepts only `message` and stable `message_id`.
`_meta.threadId` selects exactly one validated current ready member with no
retirement intent in this registered workspace. Missing, malformed, unknown,
ambiguous, removed, retiring or archived callers fail closed. Scan only this
workspace's private roster directory; validate full roster/session identity and
active tracking before routing. Preserve legacy fully bound `team-mcp` flags and
process invocation for retained queued policies; queued MCP policy recovery is
not rewritten. Newly issued member policies contain their saved sandbox and
instructions without late MCP insertion. Provider capture/recovery continues to
accept retained legacy MCP policy while new reporting comes from daemon startup.

Dispatch remains host-side through stable profile `bin/dev-session`, with text
on stdin and real member sender. Carry expected native member and lead identity
to that command. Under the existing session lock verify active tracking and exact
lead; under the existing team operation lock revalidate exact ready/non-retiring
member thread and sender immediately before native delivery. Existing submission
ID/digest receipts provide retry deduplication; no automatic forwarding of final
turns. A failure or lost reply directs retry with exactly the same message ID,
text and options. Return usable bounded delivery receipts without exposing report
text in diagnostics. Native metadata is the caller boundary; local host operator
remains trusted, and no sandbox permission expansion is part of this repair.

No roster-format/database migration. Original Full-team count/delegation changes
and saved prompts/models/effort/access remain intact. Keep actual deployed
revisions/source roots for final lineage and consolidate superseded pin streams
before final review. Update owning runtime portal/session/upgrade docs; keep
host rollout identities in this initiative's rollout record.

Quick checks in the repository Nix shell cover workspace routing (including two
sessions, duplicate/retired/removed/archived/malformed identities), exact locked
revalidation and stable delivery/uncertain retry, command stdin and custom profile,
owned launch-argv validation and unrelated MCP preservation, saved policy and
provider recovery. Go checks explicitly use `-mod=readonly`. Commit all intended
changes and whole-branch history/migration/pin inventory, then independent final
review across all four lanes before longer checks.

Long checks use a fresh catalog Luna/low watcher: pinned synthetic native
materialized warm predecessor members through idle upgrade restart, new members,
forks/reconnects/provider restart, concurrent reports and duplicate-ID retries;
packaged runtime/workspace checks and scoped aitherdev preparation. Include busy
deferral and interrupted forward recovery. No real credentials/inference or live
state belongs in synthetic fixtures; use function_call namespace
`mcp__team_reporting` and name `report_to_lead` in synthetic Responses SSE.

Publish the runtime, regenerate workspace nested and configuration confctl pins,
prove paired inputs/current defaults/machine frontier, review and build exact
snapshots, then switch system before profile on the existing reservation without
reboot. Actual retained acceptance lead owns assignments to both actual members;
each calls report_to_lead and retries its ID. Require host receipts and exactly
one corresponding lead message per member. Also create an authorized new Full
team and prove end-to-end reporting without changing old saved settings. Only
then apply the recorded conditional approval through the installed integration
driver, ff-only SSH order runtime, workspace, configuration. Prove exact remote
heads and deployed/final lineage, then supported completion/finish may release
the reservation. Keep all sessions and feature refs retained.

### First-upgrade preparation and recovery detail

Source inspection found that the predecessor's ordinary profile worker invokes
its own host binary, which rejects the new registration argv before selection.
The existing candidate switch entry cannot prepare a managed snapshot or recover
that still-predecessor profile. Add explicit `workspace-host coordination
candidate-prepare` and `candidate-reconcile` entries, restricted to a clean exact
registered workspace source built as the executing candidate, actual managed
lead/owner, held reservation and explicit unchanged predecessor profile token.
Ledger/catalog authority remains the selected predecessor. Preparation creates a
normal profile snapshot; approvals/submission remain stable coordinator actions.
If the predecessor worker refuses the new argv at profile_intent, candidate
reconciliation may recover only that original exited attempt under its existing
worker lock and exact claim, baseline and source/artifact proof. Ordinary forward
recovery applies after selection. Preserve the predecessor refusal/unknown-to-
applied disposition, never replay through a new job or fabricate a bootstrap
owner. This is compatibility support needed for the first reporting startup
upgrade, not a general candidate mutation API.

## Stale-catalog preparation repair brief (before implementation)

Urgent user steering adds the demonstrated browser loop to this deliverable:
POST rejection freezes a stale catalog body; reload recovers 404 and replays it.
Only a structured, exact-request pre-acceptance catalog rejection may unlock that
body. The server emits this proof solely while no preparation exists, before
receipt publication or upload claim. Existing/uncertain acceptance, generic 409,
GET 404, persistence errors and network failures keep immutable-byte recovery.
The client preserves request ID, text, name/date, sensitivity, notification and
model/effort/team settings, upload scope and upload selection storage. On this
specific rejection it clears only frozen attempt bytes/attachment snapshot and
reloads the fresh catalog form; existing catalog-change acknowledgement applies
before resubmission. No automatic team/default choice or duplicate session.
Storage failure must retain the previous recoverable bytes. Test fresh and
already-stuck drafts, uploads/settings, wrong proof, generic errors and ambiguous
accepted requests, plus server rejection-before-upload/receipt behavior. Keep
this independently reviewable browser/server repair as a separate runtime commit;
review affected lanes before any long checks/deployment and reconsolidate pins.

## Provider ownership correction brief (before implementation)

Source inspection during final recovery verification found that the restart
ownership guard accepts only legacy per-thread MCP helpers captured in thread
policy. New daemon-start reporting helpers have no such policy and would be
classified as unrelated once members materialize. Preserve the existing busy,
parent PID, native binary and cgroup proofs. Admit only the owned reporting
process invocation from an exactly validated launch marker, matching package,
state root, workspace and custom stable host profile; preserve legacy binding
and code-mode child recognition. Share Ruby invocation construction with its
startup-argv validator to avoid an authorization-rule copy. No generic MCP or
foreign-child allowlist, sandbox expansion or policy/settings change.

Quick regressions must reject wrong parent, busy inventory, stale/malformed
launch marker, foreign package/workspace/profile/state and extra argv, while
accepting current owned daemon-start and retained legacy helpers. Extend pinned
native evidence to exercise actual reporting helper processes against the real
restart ownership guard where feasible. Review affected general, architecture
and risk/compatibility lanes and final histories after committed quick checks,
then exact packaged/native/provider checks. No activation/integration until
corrected provider recovery and actual reporting acceptance pass.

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
