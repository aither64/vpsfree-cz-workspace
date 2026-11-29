# 2026-11-29-ci-test-performance

## Goal

vpsAdmin CI workflows take too long and are blocking the runners. Investigate the runs on github and suggest improvements to make it run faster. We for example select a subset of tests to be run... perhaps that is broken or insufficient. I'm told it now runs as long as 12h, that's completely unacceptable.

## Affected repositories

- `vpsfreecz/vpsadmin`: GitHub Actions history, workflow configuration and directly referenced test/build selection code, read-only.
- vpsAdminOS inputs only where the vpsAdmin workflow delegates builds/tests to them.

## Approach

Compare a bounded sample of recent runs and the slowest examples. Separate queue delay, elapsed workflow time and occupied runner time. Attribute cost to workflow jobs/steps and compare selected tests with actual execution. Trace event-specific selection and build/cache behavior at exact source revisions. Recommend changes in priority order, with coverage risks and measurement criteria.

| Package | Owner | Deliverable / acceptance | Status |
| --- | --- | --- | --- |
| GitHub timing evidence | implementer0 | `run-findings.md`: exact run/job links, times, SHAs, bottlenecks and limitations | Executing; capacity confirmed |
| Selection/source diagnosis | implementer1 | `selection-findings.md`: selection behavior and source references, proven defects vs hypotheses | Executing; capacity confirmed |
| Recommendations | architect0 | `design.md`: evidence-backed priorities, smallest first package and measurement criteria | Executing; capacity confirmed |

## Decisions

- Scope is investigation and suggestions. No workflow edits, CI reruns/cancellations, deployment or integration.
- Existing full-team members retain settings and ownership. Other implementers remain unassigned because the two evidence packages cover the independent work.

## Compatibility and deployment

No runtime or persisted-state changes. Recommendations must distinguish runner-hour savings from wall-clock savings and preserve appropriate regression coverage. No deployment is planned.

## Documentation

Readers: vpsAdmin maintainers and CI operators. Keep investigation evidence and proposals in this session; no product documentation changes are needed for a read-only investigation.

## Testing plan

Read existing GitHub API run/job metadata and relevant completed logs. Inspect source at exact revisions. Any quick selector reproduction must be bounded and avoid running the integration suite. No long builds/tests are justified for this deliverable. Routine investigation/findings do not trigger mandatory final change review.
