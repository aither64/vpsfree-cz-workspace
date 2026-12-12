---
lifecycle: archived
---

# Portal session creation latency

Phase: analysis complete. This conversation had no bound current session; created a
separate solo investigation with `dev-session start portal-creation-latency
--no-codex --no-attach --json`. This avoids starting a competing model turn.

- [x] Read workspace routing and relevant project guidance.
- [x] Locate deployed runtime and matching slow creation receipt.
- [x] Reconstruct timing of the critical path.
- [x] Record analysis and prioritized optimization proposals in [analysis.md](analysis.md).
- [x] Prepare findings and stable portal handoff.

Scope: generic dev-workspace and its codex-web integration, read-only. No
project branch or worktree, code changes, review, build, deployment, or merge.
All unrelated shared-checkout changes are preserved.

Result: filtered `thread/list` in normal first-attempt directory recovery takes
98.2115 seconds. Its filesystem-first repair inspects unrelated rollouts before
applying filters. Database-only listing of the same empty directory takes
0.0041 seconds; loaded-thread discovery takes about 0.24 seconds. The measured
original creation is 103.546437 seconds, with about 97.34 seconds preceding root
thread creation. Team initialization accounts for about 3.38 seconds.

Recommended next action: implement a deliberately selected database-only or
first-start path, retaining recovery for lost responses, memory-only threads,
stale databases, and initial prompt deduplication. No code changes were requested
or performed, so no project branch, mandatory change review, build, integration,
or deployment applies. End-to-end performance after a fix is not yet verified.

Evidence: newest portal creation receipt (new, delegated team,
gpt-6.1-sol/high) starts at 2026-10-02T13:42:56.558441026Z and reaches ready
at 2026-10-02T13:44:40.104878948Z: 103.546437 seconds, attempt 1. A no-Codex
tracking session finishes in a few seconds (not a controlled benchmark).

Deployed package:
`/nix/store/9g8wd2fppjgq1bvcwkscsbp5r1wb9yk9-dev-workspace-0.2.0`.
Workspace App Server is already running Codex 0.160.0. Exact runtime and Codex
source were inspected; source identities and rationale are in analysis.md.
No production conversation content is recorded in these notes.

Verification: one operation-only watcher, gpt-6-luna/low from installed utility
policy (catalog 4676433c6831fbaca91da8ffde84891aff6ce065a17c74c2f367f1acf1d15b17),
ran the read-only RPC timing probe; exit 0. A known quick follow-up compared
database-only empty and existing directories (0.0041 and 0.0073 seconds).
Private probe, timing-only logs, exit status, and the retained Codex source GC
root are under `~/.local/state/dev-workspaces/verification/2026-10-02-portal-creation-latency/`.
No other session, shared service, account setting, or model prompt was mutated.

Documentation: internal investigation only, registered as a portal artifact;
no project behavior changed and no reusable project documentation edit is needed.
The initial tracking commit is 0a0144d9. Final evidence remains in working-tree
tracking under the normal cadence; no extra checkpoint commit or archive.

Stable portal URL:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-02-portal-creation-latency/

This coordination-only initiative has no registered branches and no remaining
analysis work. Completion leaves its session open for follow-up; no archive,
deletion, runtime stop, or branch cleanup was requested or performed.
