# 2026-12-03-live-patch-freezer-analysis

## Goal

When applying live-patches, we sigstop/sigcont processes that are blocking the transition. I was wonder how it would compare with using freezer instead of sigstop/sigcont. Would that work? We'd have to probably freeze whole containers, not just single processes like we do it now. Please investigate and suggest if we should user freezer instead of sigstop/sigcont. I wonder if it would be less disruptive than sigstop/sigcont, otoh I'd expect the freezer approach to be slower, plus it wouldn't cover processes outside of containers, i.e. blockers directly on the host.

## Affected repositories

- vpsadminos: current livepatch blocker handling and container cgroup layout.
- linux: read-only kernel livepatch/freezer/signal reference, especially the
  transition to 6.12.113.2 and MariaDB blockers reported by the user.

## Approach

Source-based investigation only. Compare transition correctness, application
visibility, affected scope, completion latency and host-process coverage.
Architect0 owns kernel semantics and recommendation in design.md;
implementer0 owns the current-tooling.md trace. Lead accepts evidence and
communicates the result. No production operations or implementation requested.

## Decisions

## Compatibility and deployment

Account for both supported cgroup layouts and actual kernel revisions. No
deployment, integration or lifecycle operation is part of this investigation.

## Documentation

Keep findings and exact source references in this session for operators deciding
whether to change the livepatch tooling. Product documentation is unchanged.

## Testing plan

Inspect primary sources and compare the two evidence packages. Separate proven
semantics from estimates; no claim of measured performance without a benchmark.
Describe a bounded disposable-node experiment only if needed for a future change.
