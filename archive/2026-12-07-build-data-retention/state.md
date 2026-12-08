---
lifecycle: archived
---

# Build data retention instructions

## Current status

Requested instruction work delivered: reviewed feature commit
`91e3b4bf720ae2acc0bbe7a4a4c2839f25b927b6` fast-forwarded into workspace
master and pushed over SSH. Fresh remote master equality verified at that SHA.
Repository claim released and authoritative released state verified. No remaining
implementation, review, checks, deployment or integration work. Session left open;
no lifecycle action requested or performed.

## Phases

- [x] Design brief accepted
- [x] Instructions implemented and committed
- [x] Quick checks passed
- [x] Independent final review accepted
- [x] Approved workspace master integration and remote proof
- Deployment/usability: instruction-only change; no application deployment needed.

## Packages and documentation

| Deliverable | Owner | Status / evidence |
| --- | --- | --- |
| Bounded retention instruction design | architect0 | Accepted [design.md](design.md) |
| Four instruction files, checks, commit, publication | implementer0 | Accepted [implementation.md](implementation.md) |
| Independent final review | reviewer0 | Accepted; no findings; details below |
| Approval, integration, claim release and tracking | lead | Verified complete; session remains open |

Canonical guidance: [Active build and test data](../../docs/operations/workspace-storage-retention.md#active-build-and-test-data).
AGENTS.md, verification.md and deployment.md route to it. Covers registered roots
for all needed outputs in the correct store, stable per-session/attempt paths,
retention records and prompt safe cleanup, including failed/abandoned attempts.
Existing archive, collector, recovery and lifecycle boundaries are preserved.

## Repository and history

- Origin: `git@github.com:aither64/vpsfree-cz-workspace.git`; target `master`.
- Retained branch: `2026-12-07-build-data-retention`.
- Retained worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-07-build-data-retention/workspace`.
- Initial feature base: `6d31a5b736e5e23742e2fc5269c5f9a641724277`.
- Final reviewed, published and integrated head: `91e3b4bf720ae2acc0bbe7a4a4c2839f25b927b6`.
- Full remote-default range: `96e311df211875837d9911b40734845aa96a3fe4..91e3b4bf720ae2acc0bbe7a4a4c2839f25b927b6`:
  initial tracking commit `6d31a5b73`, then sole instruction feature `91e3b4bf7`.
- Feature diff: four intended files, +75/-7. No obsolete approaches, fixups,
  migrations, persisted-format changes, repeated pin/input update streams or
  deployed intermediate heads. Independent reviewer confirmed these conclusions.
- Owner fetch/rebase onto master made no head change; comparison captured at
  full remote-default range above. Complete series/final diff checked before merge.

## Checks and independent review

Owner final-head checks passed: `ruby test/agent_instructions_test.rb` (10 runs,
234 assertions); `git diff --check master..HEAD`; four canonical links/anchor;
existing Disposable test data anchor/host-policy link; installed Nix 2.34.9 help
semantics; `bash -n` on three command snippets without execution. AGENTS size
16,317 bytes. No declared hook framework/core.hooksPath/active common hooks;
no hooks bypassed. See implementation evidence for the initial byte-limit fix.
No build, live root creation, GC, existing-data cleanup, runtime or long tests.

Reviewer0 retained independent thread `01a25294-2e56-7172-92a3-b27f51a4baa0`,
`gpt-6.1-sol`/xhigh, read-only; exact identity/settings/roster verified.
General, scope and risk lanes, conservatively high risk for deletion/rollback
instructions. Final review covered both ranges above and returned no Blocking,
Important or Advisory findings. It independently checked Nix command-reference
semantics and ignore coverage, accepted all-output/correct-store protection,
ownership/quiescence/recovery safeguards and narrow scope. It explicitly accepted
whole history, no migrations/repeated streams, authoritative documentation home,
entry-point reachability and preservation of archive/maintenance/recovery policy.
Owner passing checks were reused without duplicate execution. No new source or
head change after review. No live-GC verification claimed or needed.

## Approval and integration receipt

User answered “Yes, merge after checks and review” to this conversation's async
question asking to merge these instructions into workspace master (2026-12-07).
Scope: workspace/master only. Conditions satisfied before claim acquisition.

Selected package coordination guide and workspace coordination/deployment/git
procedures read. Claim `107c052f-57dc-40d1-9798-85df4a77d5cc`, owner
`d927c769-b988-4296-a788-6ecd7100b673`, acquired held for workspace repository only.
After authoritative held check, took shared tracking lock without waiting; checked
exact reviewed feature, local master, unstaged feature paths and empty index,
and fresh remote master `96e311df211875837d9911b40734845aa96a3fe4`. Executed
`git merge --ff-only 91e3b4bf720ae2acc0bbe7a4a4c2839f25b927b6` and normal SSH
master push. Both passed; fresh `git ls-remote origin refs/heads/master` returned
exact final head. No uncertain effects or outstanding command. Released before
records/handoff; authoritative status confirmed `released`, revision 2,
2026-12-07T22:34:21Z. No machine claim/deployment.

## Preparation and cleanup

Session identity matched trusted binding and shell markers for lead; members
resolved `dev-session current` from bound tracking directory when workspace-root
lookup with absent markers failed. No identity takeover. A superseded-generation
assignment refused and was retried with exact stable UUID/message. An invalid
non-UUID assignment attempt was rejected before dispatch. Preserve these lessons
in normal transport usage; no runtime repair was needed.

No builds, test images or GC roots created. Temporary commit-message file was
removed by its trap. The now-unneeded local claim request JSON was removed after
release; authoritative claim receipt remains in runtime. Unrelated shared files
and index preserved. Feature branch/worktree retained. No session cleanup,
archive/delete/stop/finalization or delayed background cleanup.

## Next

No task work remains. Session stays open for user-directed follow-up.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-07-build-data-retention/)
