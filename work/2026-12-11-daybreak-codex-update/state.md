---
lifecycle: active
---

# 2026-12-11-daybreak-codex-update

## Status

Planning delivery complete; implementation has not started. See [plan.md](plan.md).
The user requires automatic cybersecurity fallback to keep working and selected
the latest Numtide package instead of waiting for the latest OpenAI release.

- [x] Inspect current portal settings, fallback and package selection.
- [x] Confirm Numtide target: Codex 0.175.0, revision
  `3c86edb22294daf3848ca9a86b0577276c52abb1`.
- [x] Verify relevant 0.175.0 source protocol and write implementation plan.
- [ ] Prove signed native cache substitution and actual destination availability.
- [ ] Resolve implementation ownership, write design brief and implement.
- [ ] Quick checks, commits and independent final review.
- [ ] Longer native/integration checks and authorized deployment.
- [ ] Explicitly approved default-branch integration, if requested.

## Decisions and next action

Next implementation step: establish isolated worktrees and the exact native
package/cache proof, then settle the validated replacement model and propagation
contract in `design.md`. Recommended Blue fallback is `openai` / `gpt-6-sol` /
Daybreak on, subject to destination discovery and unchanged effort support.
Do not infer Red alias mapping or change live selections during planning.

The latest upstream release was 0.177.1, but the user's later Numtide instruction
supersedes that target. Cache availability remains unverified, not failed.
Saved Daybreak metadata and each turn's selected access program are separate.
Fallback route equality and durable execution proofs must include Daybreak.

## Session and repositories

Created this ordinary planning initiative with
`dev-session start daybreak-codex-update --no-attach --no-codex --json` because
`dev-session current` found no current session and no environment binding existed.
The creation receipt establishes this new slug; a subsequent command with both
explicit identity variables returned the same slug. No other session was adopted.

No lead thread or team was created by this tracking-only start. `dev-session team
list` reports no valid lead Codex thread. There is no retained roster to delegate
to; this chat performed planning. Resolve the intended thread/team binding before
substantive team implementation rather than borrowing or inventing members.

No project worktrees or feature branches created. Planned scope is codex-web,
dev-workspace, workspace and vpsfree-cz-configuration. Source reads used fetched
`origin/master` and exact workspace lock revisions, not stale bare `HEAD` refs.
Initial source heads are recorded in the plan. Preserve the extension selection.

## Evidence and validation

- Read required workspace procedures, documentation/handoff skills, repository
  instructions and current repository-owned Codex update skills.
- Read current site fallback: one exact `cyberPolicy` transition from `codex-lb`
  or `openai` to subscription `openai` and the Blue alias, preserving effort.
- Official GitHub API and exact Numtide metadata confirm target 0.175.0.
- Read exact target source for discovery, saved metadata and explicit turn access
  programs. Upstream tests demonstrate that saved metadata alone does not select
  inference treatment and survives restart/fork independently.
- Inspected source/pin compatibility and current forward-only deployment rules.
- No builds, inference requests, implementation tests, review or deployment run.
  Plan validation consists of source checks, links and whitespace review.
- The documentation connector failed authentication; direct official HTTP sources
  worked. A guessed old upstream `v2.rs` path did not exist; the target uses split
  `v2/thread.rs`, `turn.rs` and `model.rs` files. Public TypeScript omits the
  experimental fields, so implementation must generate experimental schemas.

## Documentation and retention

The implementation plan is the only substantive deliverable. Maintained product
documentation will change with implementation; it should not describe this
proposal as already supported. No raw downloaded source or sensitive data is
tracked. Disposable reference downloads are under `/tmp/daybreak-codex-plan`.
No temporary servers or deployment outputs were created.

The shared workspace remained on master. It had many unrelated dirty paths and
no staged changes at inspection; preserve them and commit only this initiative's
three tracking files. No declared top-level hook framework was found.
Keep lifecycle active for the proposed implementation and future user direction.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-11-daybreak-codex-update/
