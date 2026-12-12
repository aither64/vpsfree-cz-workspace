# Application activation contention

Observed at 2026-10-20T14:21:03.581387+00:00 from
/proc/locks and the exact owned activation process. Profile jobe7325de7 remains
running, attempt291ef894; phaseprofile_intent. Activation process2404326
waits for an exclusive flock on transition.lock (fd:01:8545182). Existing
shared holder2402097 is a coordination prepare for
2026-10-20-portal-citation-deployment. GC and pending Codex reconciliation also
wait for this lock. This is resource contention, not a failed activation.

No other session/process was interrupted and no lock bypass, replay, release
or lifecycle mutation was attempted. The original exact job and reservation
remain retained. Fresh utility01a159a6 continues authoritative observation.
