---
lifecycle: archived
---

# Kernel bug solution proposals

Phase: proposal handoff complete; candidate implementation decisions remain.

- [x] Verified `dev-session current`, complete environment and trusted binding.
- [x] Confirmed installed delegated Full team, ready member purposes and write access.
- [x] Assigned architect and both implementers with nonoverlapping record boundaries.
- [x] Three source-verified solution and regression proposals.
- [x] Initial architect design and source/pin matrix.
- [x] Final architect synthesis and lead acceptance inspection.
- [x] Portal artifacts and final handoff; local Markdown targets and whitespace checked.

## Scope and ownership

See [plan.md](plan.md) for backlog and acceptance. Architect0 owns design;
implementer0 owns syslog then NFS; implementer1 owns swap reporting. Reviewer0
is unassigned: investigation/planning/evidence do not automatically trigger
review. No project code, branches, worktrees, tests, builds or deployments.
No incident attribution. The original initiative remains outside our ownership.

## Commands and results

Identity matches `2026-10-20-kernel-bug-fix-proposals` and
`/home/aither/workspace/ai/vpsfree.cz`. Roster addresses/settings verified;
all three working members have saved workspace_write access. Workspace routing,
session, Git, commit, lifecycle, documentation, verification, project map, team
and selected-package coordination guidance read. Shared checkout remains master;
unrelated working/index changes are preserved. No declared workspace hook
framework or active custom hooks found.

## Repositories and resources

Canonical linux.git and vpsadminos.git are read-only references. No registered
feature heads, source changes, machine ownership or rollout. Source gaps will
be reported before any object materialization. Initial tracking commit is pending: the claim tool refused workspace ownership
because this proposal-only session has no registered workspace feature repository
(`repository is not registered to this session: workspace`). No claim was held,
no fetch/commit/push was attempted and no registration or feature worktree was
invented to bypass the refusal. Records remain saved locally. The initial-commit
requirement precedes project-code commits/external mutations; neither is planned.
Resolve the supported tracking-only ownership path before a later commit.

## Accepted package findings and evidence

All package paths and their relevant source/evidence were inspected by the lead;
architect assessed technical boundaries. No independent mandatory final review
was assigned: the skill excludes planning, investigation, design reconciliation,
tracking and evidence alone. These are candidate solutions/test designs, with no
implemented behavior or accepted operational procedure. A later implementation
requires its own final review after commits and quick checks.

- [Syslog](proposals/syslog.md): keep partial buffer ownership local, skip
  initialized destructor on setup failure, balance inode/parent/user/ucount and
  checked/free dynamic name ownership. All four affected setup allocations and
  normal teardown have discriminating unexecuted test designs.
- [Swap](proposals/swap-reporting.md): shared scalar policy for all reporting
  branches, saturating capacity/usage and clipping Used, Free=Total-Used. Preserve
  finite configured capacity and CSS/seq ownership. Recommended 64-bit plus
  representable compat scope; byte/KiB and wider conversion changes deferred.
- [NFS](proposals/nfs.md): adapt official upstream
  `4aeb63d5ac2dba2a474e7b64d60776d9dd1c6cd2`; deactivate server before putting
  client on calldata failure; preserve RPC task failure callback ownership.
  Current pinned mainline corrected; inspected stable .113/.18.y remain affected.

The architect's [source matrix](architecture-evidence.md) verifies stable .113
for all three, newer catalog .18.49 corrected/refactored syslog/swap paths and
NFS still affected. Missing local a770 object was resolved only for bounded
exact-hash HTTP source inspection; no Git materialization occurred. Old NFS
adapter/fallback and actual loaded control state remain distinct and unknown.

Actual quick evidence: exact tree/blob/path/ownership inspection, bounded official
HTTP, package consistency and local-link checks; swap scalar model PASS for
1,288,408 selected combinations, including the two handed-off wraps and legal
limit-read race. The scalar model is not kernel verification. No runtime
fault injection, kernel/product tests, builds, source changes, implementation,
livepatch qualification, merges or deployment were performed. No incident
causality, charge/reclaim corruption or host-hang chain is claimed.

## Next action and open questions

Proposal set and final architect synthesis accepted; local link/whitespace checks PASS.
Next action is user selection of any later implementation scope; no source work
or operational action begins automatically. Future implementation target(s), final swap semantics, and optional
livepatch work remain decisions to be presented, not authorization to act.

## Documentation

Proposal records belong here because they describe candidate solutions and
future checks, not implemented behavior. No project documentation edit is needed
within the present research scope.

## Portal and session status

[Stable session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-20-kernel-bug-fix-proposals/).
Useful design/proposal/evidence artifacts are registered through the validated writer.
The session stays open and active. No archive, delete, stop, finalize or delayed
cleanup is authorized or performed. No resource claim is held.
