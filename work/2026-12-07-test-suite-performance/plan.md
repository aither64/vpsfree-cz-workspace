# 2026-12-07-test-suite-performance

## Goal

vpsadminos test suite used to take a little over an hour, now it takes two hours. can you check what made it to take so much longer? suggest ways we could make it faster.

Current scope: focus on optimization and defer affected-test selection. Use per-test cost ranks with a default, process higher-cost groups first and randomize within each equal-cost group. Implement the shared scheduler, calibrated costs, kernel deduplication and author guidance; NFS profile changes remain a separate proposal.

User has now authorized implementation and measured CI results/savings. Implement the current design: shared scheduler, calibrated test costs in both projects, kernel deduplication and author-maintenance guidance. Affected selection and NFS profile changes remain deferred. No default-branch integration was authorized.

## Affected repositories

- `vpsfreecz/vpsadminos`: shared test runner, test costs, kernel selection and author documentation; measure its existing `ci.yml` workflow. No production deployment.
- `vpsfreecz/vpsadmin`: compatible provider adoption, calibrated test costs and author documentation, preserving existing changed-part selection; measure full CI.

## Approach

Compare historical successful default-branch GitHub Actions runs, locate growth in the workflow critical path, then correlate it with workflow/test-runner/test history. Rank practical improvements using measured costs and state uncertainty explicitly.

| Package | Owner | Acceptance | Status |
| --- | --- | --- | --- |
| Historical run/job/step timing | implementer0 | Comparable runs with exact URLs/SHAs; explain growth without summing overlap | Accepted; [evidence](run-timings.md) |
| Workflow/runner/test history | implementer1 | Concrete linked changes and credible speedup options | Accepted; [evidence](source-history.md) |
| Investigation strategy and synthesis | architect0 | Quantified causal explanation and ranked recommendations with limitations | Accepted; [findings](findings.md) |
| Persistence relevance and kernel choice | implementer1 | Current support/coverage evidence; explained overlap and recommendation | Accepted; [evidence](persistence-kernel-plan.md) |
| NFS optimization plan | implementer0 | Current cost/coverage tradeoffs and smallest useful approach | Accepted; [evidence](nfs-plan.md) |
| Randomized long-first scheduler for both projects | implementer2 | Compare flags/cost approaches, recommend metadata and ordering/resource semantics | Accepted; [evidence](scheduling-plan.md) |
| Selective OS CI informed by vpsAdmin | implementer3 | Conservative change selection, base/fallback rules, safety-net and checks | Accepted; [evidence](selection-plan.md) |
| Concrete design and staged plan | architect0 | Revise to cost groups and defer affected selection; no implementation | Accepted; [design](design.md) |
| vpsAdmin initial cost calibration | implementer2 | Completed CI parent runtimes, proposed short/long ranks, evidence and uncertainty | Accepted; [evidence](vpsadmin-costs.md) |
| vpsAdminOS initial cost calibration | implementer0 | Reuse retained logs for practical parent-cost bands | Accepted; [evidence](vpsadminos-costs.md) |
| Shared scheduler / OS instructions | implementer2 | Current grouped-cost design, compatible metadata, focused specs/hooks; first OS commit window | Executing; implementation-scheduler.md |
| OS hook setup, costs and kernel dedup | implementer1 | Reconcile partially created worktree/hooks, preserve assertion coverage; second OS commit window | Executing; implementation-os-tests.md |
| vpsAdmin costs, instructions and provider adoption | implementer0 | Firm costs, provider helper/full compatibility; pin follows reviewed published OS provider | Executing; implementation-vpsadmin.md |
| Measurement brief and baseline evidence | architect0 + implementer3 | Exact comparable full-run scope/capacity; separate phases and qualify causal limits | Executing; ci-performance-results.md |

## Decisions

- User clarified the scope is the `ci.yml` GitHub workflow and old GitHub runs are the intended baseline.
- Use existing retained team members. Implementation, branch publication, required checks and CI measurement are now authorized. Complete commits and quick checks, then independent final review before long integration runs. No master/staging integration or deployment approval.
- Runners remain heterogeneous with current resources. Keep existing OOM-safe image-preparation batches unchanged. These are constraints, not optimization packages.
- Latest user direction defers affected-test selection. Its path map, exact-list CLI input, base/qualification policy and workflow changes are future work only; [selection-plan.md](selection-plan.md) retains the prior investigation.
- Dedicated optional whole-parent `schedulingCost`, positive integer with middle default 10. Group by exact value, uniformly shuffle each group, then concatenate groups in descending cost order. Cost values are relative ranks; no jitter or weighted lottery. Existing first-fit resource backfill, script randomization and prebuild limits remain. Groups do not impose an execution barrier or idle a runner while higher-cost tests cannot fit.
- User explicitly asks to calibrate vpsAdmin costs from its CI workflow runs, allows explicit lower costs for short tests, and requires instructions for assigning/updating costs when adding/changing tests. Use a small common set of coarse ranks with a middle default; assess parent VM execution time rather than preparation/queue/resource sums. vpsAdminOS calibration reuses existing logs. Unknown values retain default with evidence gaps explicit.
- Shared authoring guide: ranks 1/5/10/20/50 for typical successful parent execution ≤2 / >2–5 / >5–15 / >15–30 / >30 minutes; default 10 for ordinary or unknown work. These are calibration guides rather than duration limits. Maintain rank with runtime-relevant test edits; add AGENTS.md pointers and owning testing-documentation instructions in both repositories during implementation.
- Keep a uniform-random ordering option. Shared runner change serves vpsAdminOS and vpsAdmin after compatible provider adoption. Avoid per-script cost inheritance, timing services and seed subsystems.
- Current source evidence (OS staging `f2b3b9820d7b4d59a28d2b11a506b3ab098bba70`) shows supported persistence guest adoption/rollback paths; retain the suite in ordinary CI. Current kernel overlap is eight scripts, not the historical fourteen; keep combined two-VM case and remove CI tags from four duplicate wrappers while preserving unique standalone cases.
- User explicitly retires the two host upgrade cases `upgrade/impermanence-from-2abbe…@v1/@v2`: “the upgrade is done and we no longer need to test it.” Implementer1 removes their registration/definition and exclusive helpers/docs, preserving general impermanence behavior and the separate guest persistence suite. This supersedes the earlier legacy default-cost exception. Report removed upgrade coverage separately from kernel duplication and scheduling savings.
- NFS quick/full repetition remains a separate optional coverage-depth proposal, without any affected-path classifier dependency. Scheduling and kernel deduplication can proceed with current full NFS coverage; no shared-fixture concurrency or unmeasured speedup promise.
- User previously selected nightly full coverage and clarified there are no formal releases, only pushes/merges. Preserve that preference for any later coverage-frequency change; no release gate or active affected-selection package.

## Compatibility and deployment

No runtime, interface, persisted-data, or deployment changes yet. Plan must distinguish per-commit coverage from full/stress coverage, retain supported recovery/upgrade contracts, and identify any product-support decision needed for removing tests. Shared runner changes require compatible vpsAdminOS publication/pin ordering for vpsAdmin.

## Documentation

Readers: maintainers deciding how to improve CI. Session evidence belongs in `run-timings.md`, `source-history.md`, and `findings.md`; no product documentation change is needed for an investigation.

## Testing plan

Read-only GitHub run metadata/logs and Git history/current source. Check arithmetic, comparison scope and causal evidence. No new test execution is needed. Plan future checks appropriate to equal-cost randomization, descending queue priority, unchanged coverage and constrained-runner backfill. Selector checks are deferred with affected-selection work. Routine planning/findings/evidence do not trigger mandatory change review.
