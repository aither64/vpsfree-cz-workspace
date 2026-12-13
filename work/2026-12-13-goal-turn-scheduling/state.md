---
lifecycle: active
---

# Lead workload, team reports and queued requests

## Status

- [x] Establish a separate tracking record at the user's request.
- [x] Verify that the observed queue delay occurred inside one active turn.
- [x] Reassess cost attribution, native capabilities and alternative designs.
- [x] Record the revised proposal and practical validation plan.

## Next actions

The [design reassessment](design.md) is ready for discussion. Start a
future trial with narrower tool output and complete delegated packages.
Measure queue notices separately. A clean forced yield requires a native
capability absent from the inspected release.

## Repositories

Tracking only on workspace master. No feature branches or deployment.

## Evidence

The user authorized tracking after the initial in-chat investigation.
`dev-session current` found no bound workspace session. Created a separate
initiative with `dev-session start 2026-12-13-goal-turn-scheduling --as-is
--no-codex --no-attach --json`. Its receipt has a null thread ID and the
team query confirms that there is no retained lead or roster. This chat
owns the reassessment.

The original example had a queued message waiting over 16 hours during
one goal turn. A small scheduling simulation exercised ordering and
deduplication. It established neither runtime support nor token savings.

## Reassessment evidence

- The fixed window, method, results and proposed paired trials are in
  [design.md](design.md). Read-only native history and queue data supplied
  counts and times. The independent sample selected existing tracked,
  ordinary session manifests under work and the December archive and
  counted completed lead turns since 1 December UTC. Individual contents
  and raw logs stay with their original owners.
- The installed Codex 0.175.0 experimental JSON schema exposed steering,
  interruption and queue operations. The [client's conditional steer](https://github.com/aither64/codex-web/blob/662375a61c6dd1618a90571ee9f4a79db5c3aa93/codex/conditional_steer.go#L12-L20)
  only targets a particular active turn. The [package contract](https://github.com/aither64/dev-workspace/blob/3ef0edf7ffd0244c6123289f5d0aab1367e0978c/docs/codex-package.md#native-cache-policy)
  consumes published native binaries. The separate local Codex source
  snapshot is useful for understanding internals but does not prove a
  method is exposed by the installed version.
- Read-only replay at a fixed cutoff produced 101 extra boundaries using
  the previously suggested timer and response count. Savings and delivery
  guarantees remain unverified. No change to a running session was needed.

## Scope and next decision

The deliverable is a proposal under discussion. This phase only changes
tracking. Product documentation, code, rollout and production acceptance
belong to a future implementation. The main open choice is whether
cooperative queue handling suffices or a guaranteed native handoff is needed.
