---
lifecycle: active
---

# Portal performance and regression guardrails

Phase: ready, awaiting merge approval; deployed and healthy. User asked to continue optimization
and create instructions/checks against future portal performance regressions.

- [x] Fresh live baseline and next hot path
- [x] Design and performance-check scope
- [x] Optimization, developer guidance and deterministic regressions
- [x] Quick checks, committed final history and independent review
- [x] CI/composed build, authorized deployment and live comparison
- [x] Final handoff; new merges require approval

Current runtime: `e75878269e58c8f006da393e5cac961cdec98bc9`.
Workspace: `9627c7bf29386f7d66ecb5f0f034bdaa56c41ce2`.
Configuration: `16c687aae154dd5d4559cc99aebf988cfc580f8c`.
All are published on `2026-12-08-portal-performance-guardrails`; no new merge
approval. Runtime base afc4183f, workspace remote base a8c04378 plus initial
tracking69e31e68c, configuration base d1f0f6eb. Exact comparison receipts captured.

Live package `/nix/store/gx5aii4q0iwhadhgwkb4n9vyxz763d8v-dev-workspace-0.2.0`,
deriver `/nix/store/gykmhadrvcvvhlxivznq6jfns69kj6cb-dev-workspace-0.2.0.drv`.
Profile351, portal3956430, native246026 preserved. Health/root/session HTTP200;
native/naming probes11/1 models. Host system and native packages unchanged.
Fresh typed machine claim `c88f4e01-7aff-4a87-baae-d6c01a60d461` held; owner
`8f634a42-00c1-4cbe-a455-e0465ce2d3ea`. Keep it held until the deployed runtime,
workspace and configuration lineage is integrated and effects remain settled.
Next operator action after measurement: merge these three branches into master
only on explicit user direction, then release the verified machine claim.

Evidence and rationale: [design](design.md), [review packet](review-packet.md),
[independent review](review.md), [rollout and CPU comparison](rollout.md).
Contributor guide: dev-workspace/docs/how-to/portal-performance.md, routed by
AGENTS and README. No product documentation depends on these rollout records.

## Implementation and verification

- Runtime f7d8ff46 reuses one1MiB exact-byte wire certificate only for maintenance
  operations; fresh file/typed/identity/semantic validation remains. e7587826 adds
  contributor cost/scaling guidance. Each consumer has one final pin commit.
- Full maintenance/userstate suites pass; race suites pass. Warm allocation gate
  at1/100 participants is61/1677 versus cold401/14280. Negative control restoring
  cold Store.Load fails both budgets (415/14513), then original source restored.
- Diagnostic three-run benchmark: cold16.81–17.64ms,1.420MB,14279 allocations;
  warm fresh-file4.53–4.62ms,0.412MB,1676 allocations. This is not a total CPU claim.
  Logs: quick-maintenance.log, negative-gate.log, race-benchmark.log (ignored).
- Independent /root/guardrail_review, gpt-6.1-sol/xhigh, all four lanes, high risk
  due execution fence: no findings. Complete history, no migrations, one pin per
  stream and documentation placement independently confirmed; focused suites
  independently rerun. No code change afterward.
- Composition contract passes; configuration Nixfmt/hooks pass. Generated
  changelog width warnings preserved under repository policy. Runtime/workspace
  have no declared hook framework.
- Exact CI48135686240 attempt1, e7587826: essential application contracts and
  session creation smoke pass; optional extended jobs skipped. Full application
  source checks supplied by CI, no duplicate local suite. ci-final.json retained.
- Composed build9627c7bf and CI observation succeeded in ~94s; build-and-ci.log.
  Native PATH-alias warning is nonfatal; no check failure/retry.

## Live evidence and recovery

Before180s:144.28% CPU (62.19–218.95%). First after180s:157.45%
(55.59–270.75%). Second window: 136.51% (57.99–208.56%). Original command64598 exited0.
20s profiles: maintenance admission7.20% to3.65%; strict maintenance decoder
6.93% to0.24%, cached decoder3.04%; GC15.83% to12.76%. Instruction reconciliation
and receipt verification remain substantial. Workload varies; no reliable total
process CPU reduction established. The current189846-byte terminal operation
fits retention budget; no live contents copied to fixtures or artifacts.

Original switch7403 exited0. It waited on auto-archive scan3804441's shared
transition lock for>10min of session-observe/worktree-list reads. Under standing
administrative recovery, stopped only scan+timer, let original switch finish,
reset the scan's systemd failed diagnostic and restored timer active+enabled.
No lifecycle state/journal removed or native conversation stopped. Recovery is
forward-only through ordinary compatible profile selection. Exact evidence and
source/system/package lineage are in rollout.md.

## Ownership, tools and retention

This conversation created the threadless initiative using --as-is --no-attach
--no-codex. No inherited binding or retained roster; team list refuses absent
lead thread. Main agent owns investigation/design/implementation. Initial
tracking commit69e31e68c; remaining records consolidated under normal cadence.
No merge, archive/delete/stop authorization for this batch.

Fresh native verification utilities /root/guardrail_checks and
/root/guardrail_build_ci used installed gpt-6-luna/low/full_access utility
`dw_318b9dc041ba4a34341a3afb985331828740176eb559fd46`. Catalog file SHA256
21d167b143a8deb5d47120ccecfdd1b8d5010e28bcbc469a20af615d9251635f,
policy digest4ae58b06cf34c345d952f2ce0288a78d739c5ee06584292062220a217e7f7922.
Runtime monitor tool unavailable; no managed registration attempted. Both
utilities finished all owned cells/sessions. Live sampling was parent-owned64598 and exited0.

Configuration worktree post-checkout hook initially failed outside Nix for missing
Ruby gems; checkout was preserved, hooks installed/signed in Nix and registration
completed separately. No hook bypass. workspace-host coordination acquire is
unsupported (exit2/no effect); used installed guide's dev-session coordination
acquire with original request. Nix emitted an ignored eval-cache-busy diagnostic
while building the read-only native probe; original command succeeded.

Owned candidate GC root removed after profile351 root proof. Owned perf root and
/tmp/portal-guardrails-{before,after}.perf removed after captures completed and
compact symbol reports were exported. Raw small logs/CPU JSONs remain as merge/review evidence; compiled read-only
probe removed after final health/native/naming checks passed. No owned command
sessions or code cells remain running. Selected profile protects deployed package; predecessor profile
remains for recovery evidence. Preserve unrelated shared-checkout changes.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-08-portal-performance-guardrails/
