# CI build prioritization

## Goal and scope
Suggest how to restore the vpsAdminOS build → binary-cache upload → integration-test critical path without waiting for auxiliary checks. User initially requested a proposal and approved implementation on 2026-12-31, explicitly requiring that verification not let full CI run long or waste runner capacity. Implement the two-workflow split, publish the feature branch, keep verification bounded and cancel costly session-branch CI promptly. No default-branch integration approval.

## Affected repositories
Read-only investigation of `vpsfreecz/vpsadminos`, particularly GitHub workflow/build/check scripts and run 53008248989/job 164131279385. No registered application worktree or branch.

## Approach
- Accepted original architect recommendation and implementer0 timing evidence (`design.md`, `run-evidence.md`).
- Architect releases existing brief with bounded verification and source freshness.
- Implementer0 owns both workflow files, quick checks, commits, review evidence and fixes in the registered feature worktree.
- Independent reviewer reviews committed final series after quick checks.
- Lead publishes the reviewed feature branch and promptly cancels costly session-branch CI, with no long full suite.

## Constraints and acceptance
Preserve OS build, cache publication and integration-test coverage; separate auxiliary workflow/job scheduling from actual runner priority. Distinguish observed timings from unknown/running values. Explain relevant dependency, cache, required-status and trust boundaries. No new custom scheduler or broader CI redesign by default.

## Verification
Read-only GitHub/source evidence only. No builds/tests or mandatory change review for this investigation/proposal. Implementation and its quick checks/final independent review/CI validation require a subsequent implementation scope.
