# 2026-12-03-live-patch-freezer-analysis

## Goal

When applying live-patches, we sigstop/sigcont processes that are blocking the transition. I was wonder how it would compare with using freezer instead of sigstop/sigcont. Would that work? We'd have to probably freeze whole containers, not just single processes like we do it now. Please investigate and suggest if we should user freezer instead of sigstop/sigcont. I wonder if it would be less disruptive than sigstop/sigcont, otoh I'd expect the freezer approach to be slower, plus it wouldn't cover processes outside of containers, i.e. blockers directly on the host.

Follow-up: implement existing STOP/CONT assistance for arbitrary total blocker
counts in bounded batches, preserving protection against stopping the manager
itself. User authorized implementation with default64 distinct TGIDs and an
invocation CLI flag `--batch-size N`. The user subsequently authorized targeted
verification followed by integration into vpsadminos/staging, explicitly waived
waiting for full CI, and requested latest-staging rebase/reconciliation.
Implementation is now merged at `0b63ba353659632a98efa9b8e1e6722cd8718c81`;
see [state.md](state.md) for final verification/reuse and integration receipts.
No production deployment or session closure was requested.

## Affected repositories

- vpsadminos: current livepatch blocker handling and container cgroup layout.
- linux: read-only kernel livepatch/freezer/signal reference, especially the
  transition to 6.12.113.2 and MariaDB blockers reported by the user.

## Approach

Initial source-based investigation compared transition correctness, application
visibility, affected scope, completion latency and host-process coverage.
Architect0 owns kernel semantics and recommendation in design.md;
implementer0 owns the current-tooling.md trace. Lead accepts evidence and
communicates the result. Investigation is complete; production operations remain
out of scope.

The follow-up design is owned by architect0 in implementation-plan.md, linked
from design.md. Implementer0 supplies a bounded test/interface inventory to the
architect. Lead owns acceptance, scope, tracking and the user-facing plan.

Architect0 released the updated64-process/CLI brief. Implementer0 owns the
cohesive source/tests/operator-docs/hooks/commits/push/evidence package in the
registered vpsadminos feature worktree. Independent reviewer0 owns final review
after intended commits and quick checks. Monitoring skill owns long checks.

## Decisions

- User confirmed this compares approaches before wider production use; no
  observed MariaDB error needs diagnosis in this request.
- Any freezer proposal must cover cgroup v1 and v2, per explicit clarification.
- Keep STOP/CONT for the batching plan. Do not solve scale by merely increasing
  a fixed global cap, introducing concurrent pauses or changing the backend.
- Preserve guarded stop/resume and protect the manager and its live helpers.
- The plan must distinguish bounded per-batch candidate state and diagnostic
  previews from arbitrary total work. Progress claims apply to finite or
  stabilizing workloads; no promise of convergence under endless churn or
  permanently ineligible blockers.
- Accepted narrow design: progressive pages and targeted second observations;
  retain exact all-sibling safety checks and their existing per-TGID safety
  bound. Arbitrary total process counts do not require unbounded individual
  thread-group membership or a new probabilistic membership proof.
- User reports roughly 150 MariaDB processes plus some MySQL processes on the
  largest nodes and initially required at least32 processes per batch. The
  intermediate32-TGID proposal was superseded by the64 default below. Explain
  continuation via a retained directory iterator separately from pinned process
  identities; scanning work quanta yield without prematurely actioning a page.
- Latest user direction supersedes the fixed32 plan: default64 distinct TGIDs,
  with positive invocation-local `--batch-size N` on load/unload/cancel. No
  runtime service/config schema change. Preserve serial STOP/CONT and no hidden
  batch-size reduction; descriptor capacity is checked for selected size.

## Compatibility and deployment

Account for both supported cgroup layouts and actual kernel revisions. No
production deployment or lifecycle operation is part of this initiative.
The initial investigation was read-only; the later implementation was explicitly
authorized for integration and delivered to staging. Existing guardian completion
and pending-receipt recovery/rollback requirements remain preserved.

## Documentation

Keep findings and exact source references in this session for operators deciding
whether to change the livepatch tooling. Implementation updates the existing
live-patches(8) reference and canonical livepatch process/operator guide; keep
runtime check/history/publication receipts in implementation-evidence.md/state.md.

## Testing plan

Inspect primary sources and compare the two evidence packages. Separate proven
semantics from estimates; no claim of measured performance without a benchmark.
Describe a bounded disposable-node experiment only if needed for a future change.

For the implemented STOP/CONT batching: meaningful private-proc/native pidfd and
guardian regressions, selected-size/resource boundaries and150-process paging;
existing generated-manager aggregate; mandatory independent final review and
focused remediation follow-up; existing four-machine production-manager VM on
the reviewed source after cache admission. Reuse across equivalent refreshes
requires exact selected derivation/input identities and explicit accounting of
metadata-only differences, preserving the actual executed head. The final user
direction excludes waiting for full CI as a delivery gate.
Freezer experimentation remains out of scope.
