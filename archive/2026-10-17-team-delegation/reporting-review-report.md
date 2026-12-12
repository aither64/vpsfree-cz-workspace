# Reporting and stale-catalog repair review

Review remains open. The reporting repair has no unresolved finding from this
review after the original-attempt recovery correction. The added stale-catalog
repair's R1 is corrected at `a8e6575e`; its remediation introduces the Important
R2 below. Final consumer pins are still being
consolidated, and no deployment or live reporting acceptance is certified here.

## Reviewer and scope

Independent standalone reviewer `/root/refresh_review`, native thread
`01a14b10-0cbd-7760-aeff-8e27f5b7d7e7`, GPT-6 Astra, xhigh. I verified the exact
native session metadata and all three recorded turn contexts in its own rollout
record: the parent is `01a14b08-0c07-7780-8234-e09df84ff436`, agent path is
`/root/refresh_review`, and every context selects `gpt-6-astra` / `xhigh`. These
match the installed-catalog fallback policy and
`reporting-reviewer-native-settings.json`. No eligible retained reviewer exists.
Session identity was rechecked with `dev-session current` and both environment
markers. No child agents or source edits were used.

High risk; all four lanes covered: general, architecture/repetition,
scope/proportionality, and risk/compatibility. This continues the previous
`refresh-review-report.md` review, retaining its accepted count/delegation
conclusions and checking the complete series plus the new reporting and
stale-catalog changes.

## Resolved Important R1: a removed saved team traps the request in recovery

Origin: general and risk/compatibility. Runtime commit
`b83308f3dcc05d3963e384b749be9f6f7a59132a`;
`portal/internal/web/preparation.go:271` and
`portal/internal/web/static/app.js:2163`.

`freezePreparationPreset` resolves the requested team before comparing catalog
digests. If a catalog update removes or renames the saved team, a fresh or
already-frozen request carrying that old catalog gets `unknown team preset`,
not the structured `preparation_catalog_stale` proof. The browser therefore
continues its GET-404 / identical-POST recovery loop and never makes the draft
editable. This is the same recovery failure for another supported catalog
change; the new documentation explicitly says unavailable choices require an
explicit replacement.

There is a related second trap after a structured rejection. The new recovery
branch uses `restoreDraftSelect` to append an unavailable team as a normal
selectable option. Acknowledgement removes the only new submission gate;
there is no validity gate for `data-saved-draft-value`. The user can acknowledge
and submit that missing team with the *current* digest, freeze the body again,
and receive the generic unknown-preset error. Preserving the visible old choice
is useful, but it must require an explicit supported replacement before a new
body is frozen.

Check the installed catalog digest before resolving the requested preset in the
unaccepted-request path, while retaining the current exact accepted-request
recovery ordering. Gate resubmission of an unavailable restored team without
silently selecting defaults. Preserve the existing allowance for exact lead
model/effort overrides; model discovery is not the team catalog's authority.
Cover a removed/renamed team in the server test and
the browser acknowledgement/resubmission path, alongside the existing
ambiguous-acceptance and upload-preservation tests. No source was changed by
the reviewer.

## Important R2: the replacement gate changes model-discovery failure behavior

The committed correction at `a8e6575e` fixes the digest ordering and gates
restored choices. Its gate currently includes model and effort as well as team.
Origin: general and scope/proportionality; runtime
`a8e6575e7b12e199346ed4394b6995232167cb96`,
`portal/internal/web/static/app.js:1841`.

Keep the correction scoped to unavailable teams: `selectCreationSetting` and
`populateEfforts` intentionally allow exact configured lead overrides when live
model discovery is absent. A saved non-default model initially restored with
`data-saved-draft-value` stays marked if `/api/models` fails, so the expanded gate
blocks that supported override even after explicit catalog acknowledgement.
Before this change, the new-session flow keeps the exact model/effort usable
when model discovery fails; the server validates the override separately.
Requiring a different model in this case broadens the requested stale-team
repair and conflicts with preserving saved choices.

Gate the unavailable team using the installed catalog. Keep existing exact
model/effort fallback behavior when discovery is unavailable, or distinguish an
authoritative unsupported selection from absent discovery if that is an intended
separate contract. A focused browser case should retain a saved non-default
model, reject `/api/models`, complete team-policy acknowledgement and verify
that the valid current team and exact override can still be submitted.

## Reporting and recovery findings resolved during review

The lead identified that the scheduler moves an uncertain original profile
attempt to `reconciling` and its reservation to `blocked_recovery`, while the
ordinary activation claim guard previously accepted only `held` and
`deployed_review`. This prevented the new candidate-reconcile entry from
recovering the very first-upgrade refusal it was intended to handle.

The correction in the reporting commit permits that reservation only for the
original reconciling profile attempt with a matching unknown history entry,
attempt, kind and prepared artifact. Candidate, claimed job and owner checks
remain in force. I inspected the actual activation guard and independently ran
the focused test: 1 test, 12 assertions, no failures. It checks wrong candidate
and wrong artifact refusals and retains the original attempt and unknown-to-
applied history. This narrow correction is accepted.

The archive-recovery fixture initially advertised the new reporting capability
while supplying a preceding agents-only registration plan. The final reporting
commit supplies the exact owned startup argv in that fixture rather than
removing the capability. I inspected that correction. The focused archive
recovery/switch check passed independently: 1 test, 5 assertions. The failed CI
run remains historical evidence; final-head CI is still required.

## Contracts and component boundaries

The shared dev-workspace runtime owns reporting. The actual consumers are the
workspace's direct nested runtime input through the retained vpsFree extension,
and configuration's `devWorkspace` host-module input. Neither the extension nor
codex-web source/API is changed. The pinned codex-web module is
`v0.0.0-20261016194058-5daae414ed9c`; its existing native send options, queued
policy readers, receipts and deduplication remain the dispatch authority.

The startup plan adds only five owned dotted `mcp_servers.team_reporting`
overrides. Host validation binds exact package, state, workspace, profile and
tool. Complete argv changes force the normal idle restart even with the same
native binary. Legacy fully bound MCP process flags remain supported, and the
stable profile remains the dispatch authority across upgrades/custom profiles.

The workspace helper accepts only message and stable message ID from the tool
arguments. Native `_meta.threadId` resolves exactly one validated ready,
non-retiring member in the registered workspace. It rejects malformed,
ambiguous, unknown, removed, retired and archived callers. The dispatch command
revalidates the expected lead under the session lock and expected member under
the team operation lock. Message text uses stdin, diagnostic output is bounded
and sanitized, and the native send receipt is returned with the exact message
ID. No sandbox, saved model/effort/instructions, roster or native-version
expansion is introduced.

Candidate-aware preparation/recovery is justified by the concrete predecessor
failure to decode MCP startup argv. It retains selected-generation ledger and
catalog authority, exact managed owner/reservation/source/output/token, normal
approval/submission, and the original exited worker attempt and worker lock.
Its ordinary activation path preserves generation, baseline, compatibility and
busy-session checks. Post-selection recovery remains forward recovery through
the selected generation. The reviewed claim correction does not create a new
job or transfer ownership.

For the lead's cutover question: finishing the current native turn can make that
conversation idle without stopping its session. A finite invocation of the
documented candidate-reconcile command after that yield can use the same
original attempt, provided it retains the exact source/output, original managed
owner and reservation, real lead identity and unchanged predecessor token. It
still must acquire the worker lock, prove the prior service exited, and pass
ordinary quiesce/activation checks. Another busy conversation must still refuse;
neither a delay nor this source review proves live idleness or successful
activation. Keep independent command output and the authoritative original-job
result. No recovery invocation was launched by this reviewer.

## History and lineage checkpoint

Runtime range inspected:
`27ffc685e2c8de02ebb689f6cecc2e7137f28e49..b83308f3dcc05d3963e384b749be9f6f7a59132a`.
Its complete logical series is:

1. `67a1d1c783b18552f0624e4cd69ce9016632d3d1` — repeated-member counts/creation.
2. `c38ab3568d260817bd99e93b65887efa46fd6da5` — complete delegation packages.
3. `1ee4a8c6e25c28f8fd5d03737370e3be44513a79` — startup reporting and necessary first-upgrade support.
4. `b83308f3dcc05d3963e384b749be9f6f7a59132a` — separately reviewable stale-catalog browser/server repair.

The two previously reviewed runtime commits are unchanged. Reporting fixes
were folded into their owning unmerged commit; the browser repair is correctly
separate. No obsolete reporting approach remains in this runtime series.
Reporting's host upgrade support, tests and owning documentation belong with
its behavior because the predecessor cannot otherwise deploy it normally.

The workspace base is `aa6312c585abf81963ef6d43e153581ed9361a26`, preserving the
intervening tracking-only master commits. At the latest inspection its head is
`9ef17669be727ef227d9537b2adfe2043efd91ec`, with one runtime-pin commit
`11d064f6330a53e4a56e37b277d60edceb55ed53` before the unchanged site-policy
patch. Range-diff against deployed `39b9ce52..59449dfb` confirms the policy
patch is unchanged. The extension revision and unrelated lock nodes remain
unchanged.

Configuration base is `3ae43f560ec7c0e6400322a5777118232dcdb26b`. The latest
observed head, `19133187611eeb19183fa62b88a0ca53a1416434`, still has two pin
updates (`a067be6a`, `19133187`) and selects an intermediate runtime. The lead
has explicitly said this stream is being regenerated. These intermediate
consumer heads are not a final history/pin acceptance. Recheck the complete
final consumer series and matched final runtime inputs after consolidation.

No migrations: no database or roster migration is added. The catalog schema-5
count behavior is already deployed at runtime `c38ab356`, workspace `59449dfb`
and configuration `976c7ca4`; reporting does not convert saved state. The
stale-draft flag is an optional browser record field, not a server migration.
Existing accepted/uncertain preparations keep their exact immutable request
and receipt semantics.

Runtime retains the deployed head as an ancestor. Consolidated workspace and
configuration histories are not descendants of their deployed feature heads.
The preserved `2026-10-17-team-delegation-deployed` sources and rollout receipts
must remain. Final completion needs `reviewed_change` lineage and successful
replacement system/profile deployment; pin consolidation alone is no proof of
deployed equivalence. No default-branch integration was performed by this
reviewer.

## Verification and remaining acceptance

Independent quick checks completed in the repository Nix environments:

- Focused Go MCP routing, legacy binding/custom profile, receipt/privacy,
  reporter resolution/locked revalidation and startup registration tests pass
  across `cmd/workspace-portal`, `internal/teamruntime`, `internal/agentteams`.
- Candidate recovery actual-claim test passes, 1/12.
- Archive-recovery switch regression passes, 1/5.
- Paired deployment checker passed for the earlier matched runtime `71c58c7e`;
  this must be refreshed after the final pin update.
- Full runtime range and earlier consumer ranges pass `git diff --check`.

I inspected the new pinned-native fixture but did not run long tests. Its
synthetic dispatcher proves native tool exposure/attribution across warm,
new/forked and restarted threads, while its dispatch/dedup helper is a fixture;
it does not itself prove the real live session locks, concurrent native
reports, retained legacy queued-provider policies, or first production upgrade.
The applicable long packaged/native/provider/browser checks and final CI still
belong after resolution of the finding and final committed review.

Actual deployed reporting remains an explicit acceptance gate: both real
retained implementers and a new Full team must call the host MCP tool themselves,
with matching receipts and exactly one lead message per stable ID, including
duplicate retry and concurrent caller isolation. Preserve the idle/busy and
forward-recovery checks. Earlier successful assignments and failed sandboxed
CLI reports do not satisfy that gate. Conditional integration approval does not
take effect until those required checks and live acceptance pass.
