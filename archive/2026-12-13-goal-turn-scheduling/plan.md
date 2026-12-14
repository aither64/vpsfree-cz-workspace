# Lead workload, team reports and queued requests

## Goal

Reassess how the workspace can reduce the cost of long-running work and
keep queued user input responsive across solo and team sessions. Explain
what goal accounting measures and which parts of the proposed design the
installed runtime can actually support. Implement the approved design on development branches.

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

Use this chat for analysis and this workspace initiative for the decision
record and implementation. Keep the existing lead, team and unrelated sessions
out of the change set.

See the [design and verification brief](design.md). Prioritize context
volume and delegated work boundaries, keep immediate actionable reports,
and evaluate a single queue notice separately. Defer periodic forced
turn endings and a second report queue.

## Compatibility and deployment

Identify behavior available on today's installed package and any native
dependency. Cover retained sessions, older senders, mixed versions,
restarts, stop and rollback. Keep the trial disabled and retain direct message bodies and receipts. The subsequent rollout direction is recorded below.

## Documentation

Keep the proposal and evidence in this initiative. The generic automatic
goals, team reporting and session delivery guides describe current behavior.

## Testing plan

Use read-only aggregates and scheduling scenarios. Define reproducible
acceptance criteria for delivery latency, token costs, successful completion
and recovery before a future implementation is rolled out.


## Implementation

- In dev-workspace, narrow goal policy and role guidance, add a CLI output
  projection and show observed queue wait in the portal. Use the existing
  activity observer and conditional steer for explicitly selected leads.
- In the workspace, update role guidance, shared instructions and the
  package workflow. Keep full roster support during upgrades.
- Check CLI output for both backends, policy scope, scheduling, recovery,
  hold and race behavior, browser copy and catalog limits. Review the
  committed branches before broader package checks. Leave rollout,
  coordinated runtime selection and matched cost trials separate.


## Authorized rollout

After the existing provider-fallback initiative finishes and releases
aitherdev, reconcile the published changes with the integrated baseline.
Keep unrelated changes and the native package intact. Set one runtime
revision through the configuration channel and the workspace nested input,
then compare both locks. Use the reviewed package and existing verification,
including new checks for any changed behavior. Build the committed host
and profile sources and retain their outputs. Under the machine claim
verify the selected host, dry activation and no-reboot switch when needed,
then select the workspace profile and check live continuity. Preserve
journals and the prior generations if recovery is needed. Integrate verified
heads into master for all three repositories and release aitherdev after
remote and deployment proof. Keep the queue reminder trial disabled.
