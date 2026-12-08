---
lifecycle: active
---

# Portal CPU optimization

Phase: deployed and verified; ready, awaiting merge approval. User authorized tracing, optimization and
application deployment on aitherdev. No default-branch integration approval.

- [x] Live baseline and cause established
- [x] Three focused optimizations committed and published
- [x] Quick tests and independent final review
- [x] Final composed package built
- [x] Final CI and application activation
- [x] Final live comparison and readiness handoff

The final candidate is deployed and healthy. A six-minute run averaged 174.5%
CPU including restart work; its later three minutes averaged 147.8%, versus
the original 197.0% one-minute baseline. This is roughly 25% lower in the later
window, with changing live load and startup reconciliation as limitations.
Five-second samples in that later window ranged 56.8–257.4%; CPU use above one
core remains. No further implementation or test is pending in this bounded
optimization batch. See [rollout](rollout.md) for all measurements, exact
packages, activation/recovery and cleanup evidence; [design](design.md) for
profiling and implementation rationale.

## Final published heads

All branches are `2026-12-08-portal-cpu-optimization`, under the corresponding
`worktrees/2026-12-08-portal-cpu-optimization/<repository>` directories.

| Repository | Final head |
| --- | --- |
| codex-web | `8f7b9cf922390aca5d5ec1ba85ee5d31a6b19719` |
| dev-workspace | `d4dfb57ab285d7cb55c0566a6c0bc8ce896c2ec5` |
| workspace | `8dc89cbf031b020b25b4d7e978a8fed7e900ece0` |
| vpsfree-cz-configuration | `c47d74e8bdcc8f7ff222e39a7049bc10c9b1626d` |

The runtime avoids display enrichment for background transcript reads, reuses
pure binding validation for exact bytes plus full owned catalog equality, and
skips archived/missing-thread/wrong-socket recovery entries before backend
receipt reads. Current admission, permissions, sidecars and eligible recovery
checks remain in place. No persisted-format, native Codex, host-module or UI
change. Extension and unrelated input identities are unchanged.

## Verification

- Focused codex-web page/metadata, provider and portal progress tests passed;
  portal checks also passed against the published pinned dependency.
- Targeted race checks passed: provider 10.764s, portal 5.311s, codex-web 1.664s.
- Existing focused recovery tests passed on final source (56.533s).
- Binding benchmark: original 8.84/9.28 ms and 702.5 kB; candidate 1.066/1.060 ms
  and 483.7 kB, approximately 8.5x faster and 31% less allocation in this fixture.
- Formatting/diff checks and final deployment composition contract pass.
- Configuration Overcommit hooks pass; generated-message width warnings kept.
- Codex-web CI 48086376518 and initial runtime CI 48086810788 passed.
  Final runtime CI 48093001082 passed, including creation smoke and essential contracts.
- Final build passed: package `k94c7ay5q6c5giz5d7cjjl8v5vd1pjwc`, derivation
  `85p40x54xd3c42wnafwhd3g7pm63rx8r`, both dev-workspace-0.2.0.
- Independent `/root/final_review`, gpt-6.1-sol/xhigh, passed all four lanes
  twice with no findings. [Review](review.md) records both exact revision sets,
  complete-history, consolidated-pin, no-migration and documentation conclusions.
  [Packet](review-packet.md) records scope and coverage. Comparisons captured
  for every registered final head. No merge or lifecycle action authorized.

## Operations and retained resources

Created this initiative with --no-attach --no-codex in the existing conversation;
there is no retained lead/team roster. Lead owns implementation; standalone
review uses the installed catalog fallback. CLI verification watcher failed
before command launch with token-refresh 401; parent monitored each exact
verification invocation without duplicate runs.

Machine claim `2f522b13-154a-4bf4-8433-e714675b5f2a` is held and verified for
final configuration c47d74e8. Retain it until deployment effects are settled
and the complete deployed lineage is merged. Final package and predecessor are
protected by profile generations 349 and 348. Redundant session roots and raw
perf/trace captures have been removed after summarizing them. No temporary server or
development cluster was created. Preserve unrelated shared files/index changes.

The first switch waited on a long automatic archive scan. Administrative recovery
stopped only its timer/scan; ordinary activation restored the timer. The service
manager's interrupted-result flag was cleared; no session or journal was deleted.
Native Codex remains PID 246026 and the system profile is unchanged. Read-only
native and naming model-list probes passed. No model prompt was submitted.

A configuration worktree command initially waited for another owned operation;
retry after completion succeeded. Its Nix shell prepared missing hook gems.
Installed runtime commands must run outside that shell to avoid incompatible
Ruby gem paths. The final composition check was first attempted while the pin
rebase was still running; it correctly refused the intermediate mismatch and
passed after the committed final selections were present. The perf package was
reclaimed before its second use; the exact cached output was restored and rooted.
[Measurement note](../../notes/dev-workspace/2026-12-08-portal-cpu-measurement.md)
preserves reusable lessons.

Final portal PID 2147884 runs package k94c7ay5q6c5giz5d7cjjl8v5vd1pjwc.
Both switches exited 0; final health/session pages and native/naming probes pass.
The final sampled recovery share is 4.17% versus 10.1% originally. Metadata
scans and binding decoding are below the 1% report cutoff. Restart instruction
reconciliation, retry monitoring, state decoding and GC remain material costs.

Next: explicit integration direction for codex-web, dev-workspace, workspace
and vpsfree-cz-configuration into master. Refresh only as required by then-current
bases and final-head checks; merge with exact-head proofs, then release the
held machine claim. No merge, archive, deletion or session stop was performed.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-08-portal-cpu-optimization/
