# 2026-12-04-livepatch-ci-failures

## Goal

We've recently merged some changes into staging regarding livepatches. I can see that the CI is not passing, please investigate, find root causes and suggest solutions. E.g. commit 0b63ba353659632a98efa9b8e1e6722cd8718c81 has failures and the older commits as well.

## Affected repositories

- vpsAdminOS staging; the supplied SHA is confirmed in its canonical bare repository.
- Initial scope was investigation/recommendations. Latest user steering prioritizes fixing recent failures at the current staging head; corrective development and necessary checks are now in scope, with no merge/deployment approval.

## Approach

1. Inventory completed CI failures at the supplied SHA and a bounded set of older staging livepatch commits.
2. Trace distinct failure signatures to source/history, separating primary failures from downstream effects and unrelated infrastructure problems.
3. Recommend the smallest fixes and the checks that would validate them, with uncertainty stated explicitly.

Architect0 owns investigation planning and synthesis; implementer0 owns CI evidence extraction. Further independent source packages follow the architect's brief. The lead owns allocation, acceptance and reporting.

## Decisions

- Initial investigation used existing runs only. For the corrective phase, reproduce/diagnose current failures and implement evidence-backed fixes on an owned feature branch; publish under normal repository rules. Default-branch integration and deployment remain separately approval-bound.
- Stop each evidence thread when its mechanism is established or identify the exact missing evidence.
- Keep shutdown kernel-failure detection intact. A passing semantic example and pre-shutdown health sample do not validate final VM shutdown.
- Do not use the recent green 6.12.113.5 qualification row as a matched baseline for the failing 6.12.48.1 Intel row.

## Compatibility and deployment

No deployment or state/schema changes are planned. Recommendations must assess any affected kernel, livepatch artifact and test-runner compatibility.

## Documentation

Readers: maintainers diagnosing staging CI. Keep investigation evidence and proposed remedies in this session; no product documentation change is needed for an investigation alone. Use design.md for the architect's brief and link the CI/source evidence from state.md.

## Testing plan

Refresh current-head failures and use existing logs/source evidence first. Architect defines bounded reproductions and quick/long checks. Use mandatory final independent review after completed commits/quick checks and before long integration validation; investigation-only reproductions remain diagnostic checks. Long/uncertain operations use the monitor skill. Stop unexpected local kernel builds under the verification rule; do not hide kernel warnings or weaken acceptance. No unrelated historical CI work.
