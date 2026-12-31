# CI build prioritization

## Goal and scope
Restore the vpsAdminOS build → binary-cache upload → integration-test critical path without waiting for auxiliary checks. User initially requested a proposal and approved implementation on 2026-12-31, explicitly requiring that verification not let full CI run long or waste runner capacity. Implement the two-workflow split, publish the feature branch, keep verification bounded and cancel costly session-branch CI promptly. No default-branch integration approval.

## Affected repositories
`vpsfreecz/vpsadminos`: `.github/workflows/ci.yml` and new `.github/workflows/nix-checks.yml`. Implementer0 registers branch `2026-12-31-ci-build-prioritization` and its worktree from fresh `staging`. Historical timing baseline is run 53008248989/job 164131279385; it is not implementation verification.

## Approach
- Accepted original architect recommendation and implementer0 timing evidence (`design.md`, `run-evidence.md`).
- Architect releases existing brief with bounded verification and source freshness.
- Implementer0 owns both workflow files, quick checks, commits, review evidence and fixes in the registered feature worktree.
- Independent reviewer reviews committed final series after quick checks.
- Lead publishes the reviewed feature branch and promptly cancels costly session-branch CI, with no long full suite.

## Constraints and acceptance
Preserve OS build, cache publication and integration-test coverage; separate auxiliary workflow/job scheduling from actual runner priority. Distinguish observed timings from unknown/running values. Explain relevant dependency, cache, required-status and trust boundaries. No new custom scheduler or broader CI redesign by default.

## Verification
Implementer performs hooks, workflow lint and targeted structural equivalence checks without expensive builds. Independent reviewer checks exact committed whole series and final diff, including history/migrations/permissions and publication independence. Lead publishes only reviewed feature branch; promptly cancel costly session-branch CI triggered automatically, do not dispatch or wait for full integration. Treat cancelled/unrun checks as gaps, not passing results. Hosted cold-resource fit, runtime timings, cache substitution and end-to-end behavior remain intentionally unverified.
