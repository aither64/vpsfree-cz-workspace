# Failed initial request: investigation only

Target found by read-only receipt inspection:2026-10-14-ubuntu-container-build,
root01a1462f-50bf-76a2-8ce3-36218e05aeaa. First creation attempt failed at
2026-10-16T19:27:54Z with the exact pre-submit error. Native rollout contains
one session_meta record and no other records. Target records are unchanged.
User selection of this session is pending; no recovery is authorized by CWD.

The independently reviewed correction fixes fresh requests; ordinary retry for
this older failed attempt still cannot consume another initial-submission grant.
Do not clear initial_goal_attempted or infer no-submit from empty history alone.

A bounded possible recovery uses the existing thread ensure-initial interface
under the same transition and exact session creation exclusion, followed by the
ordinary exact-receipt portal retry. It must first prove all of the following:

- The original failed receipt is attempt1, kind new, exact quoted error, and
  matches its captured request, goal hash, model, effort and team snapshot.
- Original package code can produce that exact error only before turn/start;
  the serialized creation operation made one initialization invocation. There
  is no prior admitted initial request or pending/unknown submission.
- Creation journal, tracking incarnation, root thread, socket and authority
  still match that receipt. Its saved team/settings remain unchanged.
- The exact native root remains idle with complete empty history, and its
  rollout contains only the matching original session metadata.
- No concurrent initialization/lifecycle/package transition can race the
  proof or submission. Verify the selected fixed generation under the lock.

This is not an executable recovery procedure or a permission to resend. Complete
and independently review the no-submit evidence and locking/interface contract
before choosing that operation. If any proof is missing or has changed, retain
all state and refuse the recovery. Never edit private journals or replace the
saved request to make retry pass.
