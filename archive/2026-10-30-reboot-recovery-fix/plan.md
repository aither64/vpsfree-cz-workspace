# Reboot recovery repair

Find why retained sessions cannot recover after aitherdev reboot, implement the
smallest compatible fix, verify it, deploy it and integrate the affected branches.
The user also directs resuming 2026-10-24-vpsadmin-haveapi-upgrade and
2026-10-30-linux-cve-review after the fix is verified, and subsequently added
2026-10-30-oomd-abuse-policy.

Initial scope: dev-workspace recovery authority and submission observation;
workspace runtime selection and vpsfree-cz-configuration only as deployment needs.
Read retained identity diagnostics without modifying session records. Reproduce
the failing precondition with disposable state before changing recovery behavior.
Preserve retained threads, journals, submission receipts and ownership checks.
No schema migration is planned; old/new packages must continue reading existing
state. Application selection is forward-only; recovery uses a compatible newer
package. Host deployment uses the configuration repository if required.

Verification: focused regression and negative identity/submission tests, quick
checks, committed independent whole-branch review, relevant package/integration
checks, deployed portal health and recovery. Continue only the three requested
sessions after verifying the fix. The user authorized merging the verified fix;
record the concrete affected repository/target set once root cause is known.

Documentation: keep investigation and rollout evidence here; explain lasting
recovery invariants in dev-workspace's existing session/recovery documentation.
This external conversation uses a newly created threadless maintenance session;
there is no retained roster, so the lead owns investigation and implementation.

## Complete recovery follow-up

User clarified that all broken sessions must be fixed; helper archival is not
the requested product behavior. Audit all 113 active tracking manifests and
repair restoration failures without retiring conversations. The installed portal
reports 15 failed, 44 idle, two active and 52 stopped. Twelve failures occur at
whole-directory discovery (extra exec/subagent conversations or cold members not
in saved discovery); three roots have unresolved send receipts.

Restore terminal access using retained identity/creation/operation/authority
proofs, independent of inactivity, unknown neighboring conversations and send
resolution. Preserve queued work and receipts, and keep execution held. Only
the three explicitly requested leads are to continue automatically. Archive
and auto-archive retain their existing strict discovery and submission gates.
No helper archival, history edits, new identities or implicit native resume.

## Outcome

Completed: both causes fixed, all 15 failed sessions restored, all 113 audited
without recovery failure, the requested continuations delivered, exact final heads
merged and claims released. See state.md and followup-rollout.md. No archival.
