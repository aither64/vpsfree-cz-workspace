# 2026-11-29-worker-monitor-visibility

## Goal

The workspace workers can go idle, but leave monitors around that will wake them when the monitored action finishes. This is used e.g. to watch github workflows. While a useful mechanism, it is inscrutable from the outside. Worker status should signify that while he is idle, he is monitoring something and waiting for a result. It'd be also useful if we could see the monitors in the portal... for example even the worker status could link what is it waiting for.

Suggest a solution.

## Affected repositories

- `dev-workspace`: runtime monitor records, worker status and portal shell.
- `codex-web`: inspect only if the shared worker-status contract requires it.
- This request authorizes investigation and a proposal, not implementation.

## Approach

Architect-owned bounded source investigation followed by a recommendation for
an idle-worker monitoring indicator, links to waiting operations, and a portal
monitor list. Reuse existing monitor ownership and notification semantics.
Lead accepts the source-grounded proposal and presents the UX and tradeoffs.

## Decisions

- Preserve the existing execution state and expose waiting context separately.
  Exact presentation and interface changes remain provisional pending investigation.
- No runtime changes, deployment, integration or new monitors for this task.

## Compatibility and deployment

Assess additive portal/API exposure, backend neutrality and retained records;
record any migration requirement in the proposal. Deployment is future work.

## Documentation

Readers: workspace users choosing the solution and developers implementing it.
Current proposal belongs in this session's `design.md`; implementation would
update the owning runtime documentation alongside code.

## Testing plan

Validate feasibility against current source and representative state transitions.
The proposal includes implementation acceptance criteria and a bounded check
plan. No application test run is needed for investigation-only work.
