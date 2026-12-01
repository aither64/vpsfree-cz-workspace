# vpsAdminOS port to nixpkgs 26.11

## Goal and scope

Finish the vpsAdminOS port to the existing, unreleased nixpkgs `release-26.11`
branch. Reconsider the work from `2026-11-22-vpsadminos-nixpkgs-2611` as read-only
reference and create this session's own feature worktrees and branches.

## Approach and ownership

The retained Full team has architect0, implementer0 through implementer4,
reviewer0 and observer0. Preserve their saved settings. architect0 owns prior-work
assessment, compatibility analysis, design and verification planning, recorded
in [design.md](design.md). Implementers own released complete packages, including
source, documentation, checks, commits, evidence and fixes. The lead owns scope,
acceptance, tracking, approvals and resource coordination.

First establish prior provenance and current upstream state, then release safely
independent implementation packages. Reuse earlier work only when its rationale
and current compatibility remain valid. Keep all source-session resources intact.

## Compatibility and deployment

Assess Nix module/package API changes, runtime dependencies, kernel/ZFS/LXC,
persisted state, rolling upgrades, mixed versions and rollback. Avoid unrelated
upgrades. A port does not authorize default-branch integration or production
activation; prepare and publish feature branches, review and verify them first.
No merge, production rollout or session lifecycle action is currently approved.

## Documentation

Developers and operators need supported input versions, consequential port
choices and any changed upgrade/recovery constraints in vpsAdminOS's existing
documentation. Keep exact revisions, temporary failures and test evidence here.
Use the documentation skill and reconcile the documentation before final review.

## Verification and delivery

The architect selects bounded quick checks and longer integration checks based
on the affected interfaces and repository guidance. Commit intended changes and
pass quick checks before independent final review; run long integration checks
after review. Observe long/uncertain operations through the monitoring skill.
Stop unexpected local kernel builds and diagnose cache/provenance first.
Inspect and consolidate obsolete unapplied branch history, preserve supported
state paths and obtain independent whole-history/migration conclusions.
Publish the final feature branch and report exact evidence and remaining limits.
