# Lead workload, team reports and queued requests

## Goal

Reassess how the workspace can reduce the cost of long-running work and
keep queued user input responsive across solo and team sessions. Explain
what goal accounting measures and which parts of the proposed design the
installed runtime can actually support. The requested outcome is a design.

## Affected repositories

- `dev-workspace` owns portal delivery, retained team reporting and the
  automatic goal policy. `codex-web` owns the native client.
- Check the packaged Codex boundaries and the site's role instructions.
  Treat the integration session as read-only reference evidence.

## Approach

1. Reconcile objective edits, lead activity, team input and goal accounting.
2. Examine whether shorter turns or report batching would address the costs.
3. Design a common delivery policy with explicit wake, failure, retry and
   user-control semantics. Test the assumptions on recorded activity.

## Decisions

Use this chat for analysis and this tracking-only workspace initiative for
the decision record. Keep the existing lead, team and unrelated sessions
out of the change set.

See the [design and verification brief](design.md). Prioritize context
volume and delegated work boundaries, keep immediate actionable reports,
and evaluate a single queue notice separately. Defer periodic forced
turn endings and a second report queue.

## Compatibility and deployment

Identify behavior available on today's installed package and any native
dependency. Cover retained sessions, older senders, mixed versions,
restarts, stop and rollback. This phase is design only.

## Documentation

Keep the proposal and evidence in this initiative. The generic automatic
goals, team reporting and session delivery guides describe current behavior.

## Testing plan

Use read-only aggregates and scheduling scenarios. Define reproducible
acceptance criteria for delivery latency, token costs, successful completion
and recovery before a future implementation is rolled out.
