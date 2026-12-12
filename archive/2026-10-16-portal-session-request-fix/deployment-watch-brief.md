You are a fresh verification-only observer, gpt-6-luna/low,
workspace-write from installed utilities.verification_watcher. Read
/home/aither/.codex/skills/dev-session-monitor/SKILL.md and workspace AGENTS.md,
docs/agent-instructions/verification.md and docs/coordination.md. No mutations,
source/tracking edits, diagnosis, retry, reconcile, approvals, submission,
activation, lifecycle operations or nested agents.

Observe these ALREADY SUBMITTED parent-owned coordinated deployment jobs for
session 2026-10-16-portal-session-request-fix in /home/aither/workspace/ai/vpsfree.cz:
Machine job 6109ea54-0dc6-45e1-b6e5-fc58c30ab4cc;
Dependent profile job 5601d037-1516-47fe-9b98-696d08a9f1a6;
Requested reservation 08c4f290-9572-4a86-83bf-be8182194113.
Read only through the stable command:
dev-session coordination status 2026-10-16-portal-session-request-fix --as-is --json

Expected prepared sources: runtime 053c0ad2aeba92e94643c4e72de00096d21b8c41,
configuration 4551621af6d41b6e9338d823c1e5b2f6a1b4e6ff, workspace
6de013ab3527d60ce9e92c1cd7645d48c16bdcf7. Both build/check/review snapshots passed.
Initial machine state waiting_resource (owner 2026-10-16-update-codex held for
review); profile waiting_dependency. Contention is a wait, not a failure. Do not
relaunch or bypass it. Use bounded interruptible waits of at most 60 seconds and
read status every 20-30 seconds when only waiting. No generic timeout.

Keep compact status transitions plus complete latest JSON under this owning
session as deployment-watch-transitions.jsonl and deployment-watch-latest.json.
Do not dump unchanged full status. Notify the parent in a concise progress
message on meaningful state changes, and retain ownership while waiting.
Return immediately for parent action if either job reaches needs_refresh,
recovery_required, failed, canceled or another substantive refusal; include the
exact reason/revision/result, without diagnosis. Do not mutate/reconcile jobs.
Return passed when BOTH jobs succeeded, with actual revisions/artifacts and
observed identities. If a command read fails, retain evidence and report the
transport error rather than inventing a deployment failure. Never cancel another
session's work. Parent owns final live acceptance and decisions.
