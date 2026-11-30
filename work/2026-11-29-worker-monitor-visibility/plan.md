# 2026-11-29-worker-monitor-visibility

## Goal

The workspace workers can go idle, but leave monitors around that will wake them when the monitored action finishes. This is used e.g. to watch github workflows. While a useful mechanism, it is inscrutable from the outside. Worker status should signify that while he is idle, he is monitoring something and waiting for a result. It'd be also useful if we could see the monitors in the portal... for example even the worker status could link what is it waiting for.

Suggest a solution.

On 2026-11-30 the user requested implementation, then added a fix for frequent
“Activity unavailable” and “Timing update unavailable” messages, including this
session. The brief pause preceded this expanded request.

## Affected repositories

- `dev-workspace`: runtime monitor records, worker status and portal shell.
- `codex-web`: conditional scope if the activity/timing diagnosis locates the
  cause in its shared activity contract; monitor visibility remains dev-workspace.
- Implementation, regression checks, independent review and feature publication
  are authorized. Deployment and default-branch integration are not requested.

## Approach

Implement the accepted recipient-specific monitoring indicator and Resources →
Monitors list. Architect refreshes the sufficient implementation brief against
current sources. A bounded diagnostic package investigates activity/timing
unavailability, including read-only evidence from this session where possible.
Release disjoint implementation packages once interfaces and file ownership are
settled; sequence shared UI edits and all index/commit windows. Owners supply
regression evidence and documentation, followed by independent final review.

## Decisions

- Preserve the existing execution state and expose monitor context separately.
- Fix the cause of incorrect unavailable status; preserve honest stale/unknown
  behavior when data cannot be obtained. Do not fabricate activity or timing.
- Read-only monitor visibility; no new monitor controls or wake-up mechanism.
- Current root, runtime registration and session binding were reverified after
  the user's move notice. Current source heads replace yesterday's baseline.

## Compatibility and deployment

Use additive portal/API exposure and unchanged monitor records. Preserve exact
current recipient identity across provider/lead changes; old root provenance
does not authorize retargeting monitors. Record any additional compatibility
constraints uncovered by the activity diagnosis. Deployment is future work.

## Documentation

Readers: workspace users choosing the solution and developers implementing it.
Current design belongs in this session's `design.md`; implementation updates
the owning runtime documentation alongside code. Diagnosis/evidence remain in
session records.

## Testing plan

Use focused existing Go/Node fixtures for monitor visibility, recipient mapping,
terminal/notification distinction and activity/timing regressions. Add actual
failed-request/state transition evidence before choosing a fix. Run quick checks
and commit all intended changes before independent final review; run applicable
longer checks afterward under the monitor skill. Avoid live CI runs or worker
restarts merely to prove a read-only view.
