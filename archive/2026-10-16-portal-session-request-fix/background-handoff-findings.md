# Background integration handoff findings and proposed improvement

The user asked for status, then requested process improvements. This is an
investigation/proposal, not an implementation or authorization to change routing,
other-session tracking, coordinator state or recovery journals.

## Observed evidence

Run d4e6e0ad-a198-42da-a575-80d5c4cd4116 is in prepare, continuation
needs_attention, with no submitted jobs. Reason: local default branch has
unpublished changes. Shared master7c6a0378 is one tracking-only commit ahead of
origin/mastera4aa81eb. It adds plan/state/manifest for another initiative.
No other initiative records, commits or branches were edited or published.

Pre-merge lead verification checked remote baselines and own clean worktrees,
but missed that shared local master was ahead. The returned background admission
receipt established runnable preparation, not successful preparation/job admission.

Attention event5c1b557b-544c-7e2a-c4ab-aa7960ee44a8 is marked delivered at attempt0
with a receipt. Its registered target is01a1451e-cea2-7052-a69e-0368e4305946.
This agent environment identifies CODEX_THREAD_ID and CODEX_SESSION_ID as
01a14515-83dc-7592-acfc-7dc8a6f4b1d8. The targets differ; delivery receipt alone
cannot establish that this conversation resumed or accepted responsibility.
Retained notification evidence: notification-integration-attention-event.json;
run/job status: notification-attention-status.json. Original tracking explains
that this initiative began threadless and later materialized a separate anchor.
Do not silently rebind an owner or fabricate acknowledgement.

The retained workspace operation has an expectedHead but no prepared snapshot.
A later feature-head refresh must account for that cache through supported
recovery. Do not hand-edit journals, replay jobs, or invent another run to evade it.

## Recommended changes

1. Cheap preflight across every repository before handing off: local/remote
   default heads, unpublished tracking commits, source cleanliness and known
   refresh needs. Report accepted/preparing separately from admitted merge jobs.
2. Bind continuation to the initiating conversation through a supported explicit
   adoption/handoff contract. Validate the target before relying on idle-agent
   wake-up, including threadless and externally initiated sessions.
3. Keep actionable attention pending until an agent acknowledges the exact run
   and reason revision. A native send receipt proves transport only. A bounded
   watchdog retries wake-up and exposes unacknowledged attention in the portal.
   Duplicate wake-ups are tolerable; ordinary operations retain idempotent IDs.
   Informational delivery remains independent of operation completion/release.
4. Test the complete handoff: preparation failure after parent idle, wrong target,
   accepted transport without agent pickup, agent restart and duplicate wake-up.
   Success means the owning agent resumes and handles the same run; message
   submission alone is insufficient.

Priority: recipient binding and acknowledged agent pickup, alongside the cheap
preflight that would have caught this particular Git blocker. Preserve current
review, integration approval, ownership and compatibility boundaries.

## Current authorized task

The notification fix remains deployed, independently reviewed and live-verified.
Three master merges are explicitly approved but have not executed. Reservation
0057b2f2 remains held. Next recovery is to reconcile shared tracking publication
without changing another owner's records, then resume the same run with supported
refresh semantics. Process redesign remains a proposal requested by the user.
