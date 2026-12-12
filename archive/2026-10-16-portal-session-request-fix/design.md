# Follow-up initial-message design

The lead owns this bounded lifecycle correction. Native Codex0.163 can write a
rollout containing only session metadata before its first turn, especially while
team creation runs. A regular rollout file therefore does not prove a submitted
initial user message.

Change codex-web's initial-message helper only: when the application explicitly
proves its first submission is still allowed, accept a persisted thread with
no turns as a fresh candidate. Require exact thread/cwd, application source,
non-ephemeral paginated root metadata, empty preview/embedded turns, idle status
and a complete empty oldest-turn page. Existing matching initial messages remain
idempotent. Any first turn, conflicting text, missing data, nonempty cursor,
active/wrong thread or ambiguous retry still refuses submission. No change to
HistoryMaterialized's wider lifecycle contract or persistent formats.

Keep the caller's prepublished initial_goal_attempted guard. A failed request
from the previous package remains conservatively blocked on retry unless an
ordinary recovery path can prove its no-submit outcome; do not edit its records
or resend an uncertain first turn. Investigate recovery separately if needed.

Consumers: dev-workspace's CLI/root initialization and team creation; update its
Go module and Nix codex-web input together, then matching workspace/configuration
runtime pins. System activation precedes application selection. Existing history,
options, policies and journals remain loadable; no migrations or fleet update.
Retain old artifacts and recover forward through coordinator jobs.

Acceptance: a metadata-only idle root starts exactly once under a fresh grant;
repeating with existing matching history succeeds; attempts without that grant,
partial/unknown/active/forked/conflicting history never start a turn. Test the
native delayed pre-turn metadata write with the packaged0.163 binary. Run quick
focused Go tests, final committed independent review, then packaged/native checks
and a coordinated deployment. Confirm actual portal creation beyond field parsing.

Current composition retains the merged archive-aware state contract in59833652;
the initial-message library patch remains identical. Current system/profile
must not be rolled back to a pre-archive package. The affected independent
composition review checks exact contract equality and preservation of the
archiving files alongside the matching1f3cf7ae/5daa selections. Deployment uses
fresh snapshots of the original queued jobs; no repeated request recovery.

## Internal informational notification delivery

Lead-owned xhigh design; no roster exists. Runtime Ruby owns this change.
notification_payload derives a delivery messageId from owner/event/current
failed-attempt count only for send retries. Stored logical message identity,
payload digest and options stay immutable. The first native ID remains exactly
the legacy messageId; retries use domain-separated deterministic event_id values.
This bounds identity generation to actual failed attempts and reuses existing
worker locks, backoff and receipt recording. It permits duplicate informational
turns by design. No general codex-web delivery method changes.

Engine.finish removes only its outbox precondition and retains lifecycle fence
and all other proof requirements. Integration.complete stops waiting for outbox
delivery; update_tracking_lifecycle likewise considers jobs and reservations
settled independently of notifications. Pending messages remain pending/retry in
the ledger and stay observable. Automatic archive/suspend blocking remains out
of scope. No outbox schema, package capability or migration is required.

Acceptance checks: inject a lost native reply in notification fixture, verify
same event/options with new deterministic native ID and later delivery; preserve
exact-ID reconciliation within one attempt. Finish with a retry event must still
reject incomplete review, unmerged heads, pending operations and lifecycle
fences, then release with all real proofs. Full integration fixture must finish
and export records with pending notifications without mutating their state.
Run focused Ruby syntax and matching test cases first, commit, independent
general/architecture/scope/risk review of complete follow-up range including
no-migration conclusion, then complete affected Ruby/package/consumer checks.
Retain exact heads and deploy using ordinary prepared system/profile jobs.

### Review correction: retained delivery after completion

Important finding from retained reviewer01a14580: normal Engine.owner requires
active lifecycle, so completed tracking stranded remaining notifications. The
lead extends only retained notification admission to active/complete tracking.
Shared verified_owner_tracking validates identity, manifest and native thread;
notification_owner requires an existing exact owner, matching identity/socket/
thread/workspace, current generation, no fence and no suspension. It creates
no owner and cannot admit ordinary work for completed sessions. Scheduler skips
ordinary claim/reconcile admission if no pending jobs, then validates retained
notification admission; worker repeats that exact check under existing locks.
One per-owner scheduling helper exposes this existing loop body for a regression
through scheduler dispatch and actual worker command. Ordinary Engine.owner
continues to require active lifecycle. Existing archive/suspend behavior remains.

Regressions must attempt delivery AFTER actual tracking completion, exercise both
scheduler and worker admission, preserve stored owners, keep ordinary work
refused, and reject wrong owner, recreated tracking, abandoned lifecycle, fence
and suspension. This materially extends the reviewed admission boundary and
requires same-reviewer affected general/architecture/scope/risk rerun.

### Composition with newly deployed background coordinator9b50f357

While pins were regenerated, the independent idle-coordination initiative merged
and deployed background integration support. Rebase our two logical commits onto
9b50f357 and preserve its schema-2 reader/worker capability and pause/generation
semantics. Earlier pre9b50 candidates cannot load retained schema-2 journals and
are historical evidence, not rollback targets. Our change adds no journal format.

Resolve overlapping docs and scheduler/lifecycle code explicitly: per-owner
scheduling admits ordinary work only when jobs or unfinished background runs
exist, keeps background dispatch even with no jobs yet, then validates retained
notification delivery separately. Remove both foreground and newly added
background notice delivery waits. Keep background completion's existing rule
that lifecycle remains active for lead review. Retained-complete notification
admission therefore remains relevant to manual completions and explicit lead
completion. Preserve all pause/owner/generation/approval and operation fences.

Test foreground completion/retained delivery, background finish with pending
completion notice, replayed background submissions/refreshes and dispatch of
background preparation before any job exists. Repeat affected independent review
of the complete new composition; do not certify the old patch as unchanged.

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
