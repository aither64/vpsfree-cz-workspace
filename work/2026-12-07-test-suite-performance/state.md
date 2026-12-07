---
lifecycle: active
---

# 2026-12-07-test-suite-performance

## Status

- Implementation authorized: grouped-cost scheduling, calibrated costs and maintenance instructions in both repositories, plus current kernel deduplication. No affected-selection or NFS profile changes. No merge/deployment approval.
- Revised optimization-only plan and both cost calibrations accepted: affected-test selection deferred; descending exact-cost groups randomized within each group. Typed whole-parent schedulingCost defaults to 10 on common scale 1/5/10/20/50; measured short/long overrides and maintenance instructions for both repositories are planned. Resource backfill, script randomization, fixed runners and OOM-safe prebuild batches preserved. No implementation.
- Historical timing and source investigation accepted. The test job increased from 53m52 (Aug 25) to 121m40 (Nov 18). New long persistence/NFS coverage, duplicated kernel selection and scheduling/resource effects explain concrete added work and current bottlenecks; exact causal percentages are unmeasured.
- Session identity verified: `dev-session current` and both shell markers match the trusted thread binding.

## Phases

- [x] Investigation and evidence accepted
- [x] Recommendations prepared and delivered in the final response and [findings](findings.md)
- [x] Revised optimization-only plan accepted and delivered
- [ ] Implementation and quick checks
- [ ] Independent final review
- [ ] CI verification and measured performance comparison
- Deployment/usability: no production changes requested.

## Next actions

- Implementer2 owns shared runner/OS instructions, implementer1 owns OS costs/kernel dedup and hook recovery; Git commit order implementer2 then implementer1. Implementer0 prepares vpsAdmin and adopts OS after reviewed publication. Architect0 and implementer3 prepare measurement plan/baselines. Lead owns acceptance, review invocation, publication and monitoring.

## Documentation

- [Plan and package ownership](plan.md).
- [Findings and ranked recommendations](findings.md), [historical run evidence](run-timings.md), [source history and options](source-history.md).
- [Concrete staged plan](design.md), [current persistence/kernel recommendation](persistence-kernel-plan.md), [scheduler design](scheduling-plan.md), [selection design](selection-plan.md), [NFS profile tradeoff](nfs-plan.md).
- Current [OS cost calibration](vpsadminos-costs.md) and [vpsAdmin cost calibration](vpsadmin-costs.md). Earlier scheduling/selection notes are reference evidence, superseded where the current design says so.
- Product documentation unchanged because this deliverable is an investigation and proposals, not a supported behavior change. Routine findings/evidence do not trigger mandatory independent change review.

## Repositories

- `vpsfreecz/vpsadminos`: read-only investigation. No session project worktree/branch registered.
- OS feature worktree now exists at `worktrees/2026-12-07-test-suite-performance/vpsadminos`, branch `2026-12-07-test-suite-performance`, base `f2b3b9820d7b4d59a28d2b11a506b3ab098bba70`. Creation returned a post-checkout overcommit signature error after Git created it; implementer1 owns supported hook/registration reconciliation. vpsAdmin worktree creation assigned to implementer0.

## Commands run

- `dev-session current`: exact bound slug; environment identity matches.
- `dev-session team list 2026-12-07-test-suite-performance --as-is`: retained Full team (5 implementers), saved purposes/access verified; architect0 and implementer0/1 assigned bounded independent packages.

## Results

- Latest optimization-only revision supersedes earlier jitter and affected-selection decisions below. Static exact-cost groups, uniform within each group, common ranks 1/5/10/20/50 and default 10; instructions planned in both repository entry points/testing docs. OS cost calibration accepted from 114 parents across three retained December successes; costs use parent wall execution excluding preparation/queue. [OS evidence](vpsadminos-costs.md) records ranges, boundary flags and current-identity caveats. [vpsAdmin evidence](vpsadmin-costs.md) covers 125 current parents with two full successes and one focused complete-parent cross-check; initial firm userdata50, evacuation/complexdestroy20, eleven short5, other/boundary10, no invented rank1. Old physical WebUI timing excluded for current mock fixture.

- Follow-up current-source planning: OS staging `f2b3b9820d7b4d59a28d2b11a506b3ab098bba70`; vpsAdmin master `c45b205fc75ce7705d78454f7af90209bb8b7cf3`. NFS and persistence/kernel planning evidence accepted in [nfs-plan.md](nfs-plan.md) and [persistence-kernel-plan.md](persistence-kernel-plan.md). Current persistence transition remains supported; current kernel duplicate selection is eight scripts through four wrappers, with unique CPU affinity/syslogns/release coverage retained.
- User chose nightly full suite and clarified no formal release process. Targeted pushes/merges with broad/unknown fallback to full and manual full option; fixed runners and prebuild batches unchanged.
- [Scheduling plan](scheduling-plan.md) and [selection plan](selection-plan.md) accepted: typed parent cost with bounded random variation and existing resource backfill; central OS rules/exact-script transport with conservative full fallback and safe multi-commit base comparison. vpsAdmin adopts common runner via compatible OS input update; full pin delta needs checks, not just scheduler behavior.

- Architect checkpoint: successful staging push Aug 25 run `32848649553` (`b8d492b153bf33dfa8725cd0b071191ce8086ce5`) versus Nov 18 run `44221856155` (`ccd51ed38ebffa2e744f7f8847668bc2e3413378`): build 4m03 → 3m29; test job 53m52 → 121m40. Critical span about 63m30 → 128m47. Nearby runs support the broader trend.
- Nov 18 retained log: approximately 28m47 image preparation and 91m38 VM execution; 110 tests / 324 scripts. Old detailed logs may have expired (HTTP 410), limiting exact per-test regression attribution.
- Focused source follow-up accepted: new persistence/NFS coverage, overlap between split kernel wrappers and umbrella coverage, randomized scheduling and runner capacity differences establish added work and current bottlenecks. The historical per-cause elapsed contribution remains unmeasured.
- Subsequent focused checkpoint: Nov 18 selects 14 identical kernel script keys via umbrella and split wrappers; umbrella occupies 32m21 and reserves 16 GiB/16 CPUs. Oct 12 commit `4cfe2d271ae90d1dcd4b34f817067b649806ccd3` restored split wrappers while retaining umbrella selection. Exact elapsed saving from removing overlap is unmeasured.
- Persistence starts 33m24 into VM execution, spends 58m15 in 12 serialized scripts, and finishes 20m56 after all other tests. Duration-aware ordering is a concrete coverage-preserving opportunity; 20m56 is observed tail, not guaranteed saving.
- NFS cancellation spends 36m37 in 100 cycles across four examples, of which 8m20 is explicit sleep floor. Preserve stress/upgrade coverage when proposing optimizations.
- Latest Dec 7 build 24m21 includes activation 11m59 and compatibility 8m52. This is separate added current workflow cost, while the matched Aug/Nov build jobs were stable. Runner5 has 38.8 GiB/45 runtime CPUs versus approximately 91 GiB/72 on runner1/3; content/head differences prevent a controlled speed ratio.

## Open questions

- Old successful per-case logs expired, so the exact contribution of each change to the whole 67m48 increase cannot be reconstructed. Improvements remain proposals, with no benchmarked savings.
- NFS quick/full is a separate optional frequency proposal, not active implementation scope and without a classifier. Current full profile remains ordinary/default. Candidate cost annotations need current-source identity checks during implementation; no changes or speedups verified.

## Cleanup

- No tests, builds, temporary services or deployments launched. Leave session open.
