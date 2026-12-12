# 2026-10-16-portal-session-request-fix

## Goal

Fix portal session creation failing with `unknown session request field` and
replace the saved request's poorly spaced text copy button with the established
copy icon. Deploy the reviewed result to aitherdev using its configuration.

## Affected repositories

- `dev-workspace`: creation form validation, recovery layout, regression coverage.
- `workspace`: select the exact fixed runtime in the nested flake input.
- `vpsfree-cz-configuration`: matching `dev-workspace` channel pin and aitherdev
  system artifact. Application selection remains in the workspace user profile.
- `codex-web`: metadata-only native root initialization (follow-up user report).

## Approach

Compare the actual browser form with the strict preparation parser. Preserve
strict validation, admitting only the already supported notification preference.
Reuse the portal copy control and its feedback, with space around the saved text.
Publish isolated feature branches, run focused checks, commit and independently
review the full series before longer packaged/browser verification and deployment.

## Decisions

- Initial direction authorized deployment. Later explicit direction authorizes
  this fix in all four repositories into `master`, after deployment and live
  acceptance; the latest yes also selected the two original stalled recoveries.
- Keep all feature refs and the initiative active until final exact integration,
  deployment and release are proved. No archive/delete is authorized.
- This conversation created the initiative after `dev-session current` found no
  current session and neither DEV_SESSION identity variable was present.
- A bounded form allowlist and recovery control fix is lead-owned; no separate
  application implementer is needed. Consult the installed policy for review
  and verification utilities; do not invent a team.

## Compatibility and deployment

The parser already contains validation and persistence for
`browserNotificationsEnabled`, but its allowlist omits that field. Admitting the
existing exact boolean field preserves request/state formats, notification
defaults, idempotent retries, old clients, and strict rejection of other fields.
No database, schema, journal, API client, daemon protocol or cluster changes are
intended. The copy control changes only browser markup/styles and reuses the
existing clipboard handler. No coordinated node upgrade is needed.

Select the published runtime through the workspace's direct nested override and
configuration's confctl channel. Verify matching locks, build outside claims,
and activate system then user profile through the coordinator's exact owned
reservation. Preserve live identity/recovery receipts; profile selection is
forward-only. Recover through the same operation or a compatible successor.

## Documentation

Readers are portal maintainers and the deploying operator. Update the owning
session-preparation documentation if the control wording changes. Keep exact
rollout revisions, logs and review evidence in this initiative. No KB publication
or vpsAdmin WebUI change is involved.

## Testing plan

- Regression for notification preference true, false, omitted, malformed and
  duplicate values, retaining unknown-field rejection.
- Focused Go web checks, syntax/format checks and existing recovery browser
  coverage, using the repository's Nix environment.
- Independent committed full-branch review including migration/history inventory.
- Packaged checks and browser recovery verification after review, with fresh
  verification watchers for long/uncertain checks.
- Matching deployment locks, built aitherdev artifact, coordinated activation,
  and live portal checks for request acceptance and accessible copy layout.

## Resumed deployment baseline

While this initiative waited for archive cleanup, the Codex-update initiative
selected runtime 3c57e2ea with Codex 0.163.0, configuration 107255f8 and workspace
a158608e on aitherdev. Preserve that supported deployed baseline. Only this
initiative's branches were refreshed over those published exact sources; the
portal patches remain equivalent. Incoming upstream integration stays with its
owner. Aitherdev activation must wait for the coordinator's held reservation,
and final branch readiness must reflect the integrated upstream baseline.
Rebuild/recheck refreshed artifacts; old successful checks remain scoped to old
exact sources and cannot alone prove the new composition.

## Follow-up: metadata-only native rollout

After successful original deployment/merges, the user reported initialization
failed with "materialized Codex thread has no initial user request". Native
Codex0.163 can persist session metadata before any initial turn. File existence
alone cannot establish submission. Extend investigation to codex-web and update
the runtime's Go/Nix dependency and both consumers if that library needs a fix.
Preserve exact-message replay checks, ownership, saved team settings, ambiguous
submission refusal, old histories and state formats. No migration is intended.
Add a native/focused regression for a metadata-only persisted thread, plus
conflicting history and unknown-outcome coverage. Use the original explicit
deployment direction for a follow-up deployment; preserve deploy-before-merge.

## Current archive-aware baseline and remaining rollout

The archiving initiative completed independently; user directed continuing this
portal initiative on2026-10-17. Current supported runtime master59833652 adds
local-first archive, detached archive execution and tracking sync. Our clean
patch-equivalent runtime1f3cf7ae inherits those files/capabilities unchanged while
selecting the reviewed library5daa. Both consumer pins are regenerated from the
current merged baseline, one final logical commit each; original and intermediate
refs/rollout evidence are retained separately.

New candidates must retain the current archiveRecoveryPolicy2, trackingSyncPolicy1
and archiveExecutionPolicy1 contracts, journals, inventories and tracking receipts.
No new format or migration is introduced by our patch. Mixed system/profile
selection remains ordered system then application; both use matching runtime/
library identities. Recovery or rollback must use an archive-aware generation;
older ap414/aqai closures are retained historical evidence, not rollback targets
for state produced by the completed archiving release. No coordinated fleet or
kernel update is required. Existing owning archive/session/coordination docs
remain authoritative; these exact rollout boundaries belong in this record.

Both specifically selected stalled creations were recovered once with their
saved original text and retained roots; do not replay them. Ubuntu lead high was
restored through ordinary settings API after initial default effort; its saved
team/member identities were retained. Their ready journals remain intact.

Reservationb47dc9ad is now ours. Refresh existing system43207b3a and dependent
profilef8b9ad9e with fresh reviewed/verified snapshots, profile first to preserve
system-before-application execution. Do not replace job IDs or old attempts.
After live acceptance create a new four-repository integration run, preserve
incoming master changes via reviewed/certified mechanical refreshes, converge
exact merged artifacts and finish normally. Never replay completed48f5faf2.

## Internal notification follow-up (explicit user direction)

The user prefers duplicate informational status messages over blocked operations
and directed "yup fix it right away" after learning this is an internal Codex
notification. The approved one-time resend succeeded; original integration
08da9e42 completed and reservationb47dc9ad released. Never replay that run.

Implement in dev-workspace only; workspace/configuration consume a matching new
runtime for deployment. codex-web's strict ordinary user-request delivery remains
unchanged. This is a new substantive follow-up on already merged feature refs;
retain original merged history and all compatibility contracts.

Informational delivery is at least once. Preserve event messageId, text, context
and saved model/effort/policy in the existing schema-1 outbox. Derive a native
delivery UUID from the event and its already persisted failed-attempt counter;
attempt0 keeps the old message ID. After failure, the counter increments and
next retry uses a new deterministic UUID. A crash before counter publication
first reconciles the same ID, then advances on failure. No new fields/migration,
new library API, or changed handling of commands/user requests is needed.

Notification delivery must not gate exact-proof machine release, integration
completion or lifecycle:complete tracking. Preserve pending notifications and
ordinary background retry, and keep lifecycle archive/suspend guards unchanged.
All job settlement, current live identities, deployed/final ancestry, explicit
human acceptance and ownership/fence checks continue to gate release.

Docs: owning runtime docs/coordination.md and docs/integration.md describe
at-least-once internal delivery and independence from completion. Record exact
rollout source heads/receipts separately here. Old runtime can read the unchanged
ledger but reverts to stricter notification gating and old identity reuse; this
behavior is explicitly documented. Mixed workers preserve existing schema and
contracts. No system schema or coordinated fleet update is needed.

Verify retry IDs stable per counter and distinct after failures, saved options
unchanged, successful receipt finalizes original event, release with failed
notifications succeeds only with all actual operation/integration/live proofs,
and integration completion retains pending outbox. Quick focused Ruby checks
precede final independent review; packaged checks and exact consumer builds run
after review under fresh utility watchers. Deploy system then user profile on
aitherdev through a new ordinary reservation; no direct activation. Existing
approval covers deployment, while new substantive merge scope will be resolved
under the normal integration gate after a concrete reviewed/deployed result.

## Background handoff correction (approved by user 2026-10-17)

User accepted background-handoff-findings.md and instructed “ok, proceed with the
fix”. Same verified initiative and roster:null; lead owns substantive xhigh design
and implementation. Scope is runtime coordination with matching site/workspace
pins and guides. Preserve strict ordinary request replay and all owner, lifecycle,
generation, approval, integration and live-state proofs.

Design: background commands verify CODEX_THREAD_ID/CODEX_SESSION_ID agree with
the retained managed lead before promising wake-up. Unknown/external callers must
use supervised continuation or explicitly select the managed lead as recipient;
never silently rebind the session, root thread, socket, policy or roster. The
current external conversation therefore remains responsible under supervised
observation; no claim that it can be resumed through another App Server.

Background attention and completion notices keep transport delivery separate
from agent pickup. A bounded journal handoff record binds generation, semantic
event ID and pending/acknowledged state. Explicit integration acknowledgement
checks that exact event and the verified recipient. Acknowledgement has a finite
lease; an unclaimed/expired action schedules a bounded-backoff reminder through
the same logical outbox event and existing delivery IDs/options. No new unbounded
outbox stream. Pending pickup never gates operation completion or machine release.
Status and portal expose pending pickup separately; status reads stay read-only.

Run cheap all-repository Git preflight before accepting background handoff: fetch
and compare remote/default/local refs, own source cleanliness and reviewed heads.
Unpublished local defaults fail with repository/ref detail before any journal or
mutation. Ordinary certified refresh handles tracking-only remote advancement.
Preparation retries re-evaluate an unprepared cached expectedHead only through
review/certification and retained proof; never directly edit private journals.

The current run has zero submitted operations and cannot accept substantive new
source under its original frozen review. Add bounded cancellation for prepare-only
runs under their existing run/admission locks, refusing jobs, submission attempts,
or any activation history. Preserve the original request, steps and receipts,
record canceled outcome and terminal continuation, retain the machine reservation.
This is not uncertain-effect recovery or release. New reviewed material work uses
a new ordinary run after that proven no-effect cancellation.

Compatibility: retain schema1 ledger/jobs/native protocol and schema1/2 journal
readers. Add bounded optional journal metadata; predecessor readers can load it
but lack recipient/ack guarantees. New metadata is retained across package
handover; rollback to a schema2-capable predecessor intentionally loses the new
handoff policy, without changing operation effects. No database migrations.
System host contract precedes application profile selection. Preserve archive
capabilities and retained schema2 journals; pre-background packages cannot rollback.

Acceptance: wrong/missing/mismatched caller refuses before run creation; explicit
managed-lead handoff is deliberate. All-repository preflight catches unpublished
tracking before preparation. Background preparation failure emits one durable
action; successful transport without pickup remains pending and is reminded;
wrong/stale acknowledgement refuses; correct pickup suppresses reminders for its
lease; restart/lease expiry permits duplicate wake-up without operation replay.
Exercise the host CLI and worker/scheduler paths, not only payload construction.
Preparation cache refresh retains exact review proof. Cancellation refuses every
possible submitted/uncertain effect and preserves old run evidence/reservation.

Quick focused Ruby/Go checks before commits and retained independent four-lane
whole-branch final review. Lead verifies requested narrow fixes. Fresh Luna/low
utility runs longer Ruby/package/consumer/host/CI checks after review. Deploy
through the exact reservation and new approved ordinary jobs. Verify live paths
and portal. Finish approved repository integration through the coordinator after
applicable final scope direction; no replay of original recovered user requests.
