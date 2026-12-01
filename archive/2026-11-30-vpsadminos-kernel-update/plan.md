# 2026-11-30-vpsadminos-kernel-update

## Goal

update vpsadminos stable kernel to 6.12.120

## Affected repositories

- vpsadminos: stable kernel catalog and related release metadata required by its
  kernel update procedure.
- linux: downstream 6.12.120 kernel source, if required by that procedure.

## Approach

Architect0 owns the bounded process/lineage investigation and design brief.
Implementer0 will own the complete update, source publication, quick checks,
commits and review evidence after the brief is accepted. Use the retained
reviewer for any required independent final review, then required longer checks.
Publish feature branches; do not integrate defaults or deploy without approval.

## Decisions

- Scope is the stable kernel update to 6.12.120, preserving downstream patches.
- Implementer0 owns narrow kernel package I. The later independent selection
  package Q uses implementer1; implementer2/3 remain unassigned.
- Correct the demonstrated Git 2.54 recovery limitation in the kernel-update
  guide as a separate focused documentation commit; no new tooling.
- User accepted and authorized package Q: explicit none/target-union/all
  livepatch selection, including BOTH stable and unstable selector-only updates.
  Architect0's Q amendment is accepted; implementer1 owns isolated execution.
  Q uses separate vpsadminos-livepatch-selection worktree/registration and branch
  2026-11-30-vpsadminos-kernel-update-livepatch-selection, based on the reviewed
  kernel feature head64e137c27c4a0840c3e2f84ae4f61c195e11391a.
- Broad workflow trigger and shared-dependency coverage stay intact. Empty
  affected selection skips expensive work; explicit global/manual cases run all.
  No new framework. Q integration is not approved by the earlier kernel approval.
- Original I CI exposed an existing production livepatch-manager unload sysfs
  race inherited by Q. Bounded repair phase M: architect0 brief, implementer0
  complete fix/fixture/check/evidence ownership; isolated vpsadminos-livepatch-unload
  worktree/branch based on Q finald63539e. Preserve preflight/ownership/rollback
  release checks and reject unreadable/invalid present state. No generic retry
  framework or blanket error swallowing. Final review before affected runtime.
  New manager behavior needs its own concrete integration scope approval.

## Compatibility and deployment

Remain on the stable 6.12 series. Preserve existing kernel options and downstream
interfaces. Architect verifies patch compatibility and recovery requirements.
No production deployment or configuration pin update is requested.

## Documentation

Maintainers use the existing vpsAdminOS kernel update guide. Keep exact revisions,
validation and publication receipts in this session. Change project docs only
if the update changes a lasting contract or reveals an incorrect procedure.

## Testing plan

Follow repository kernel-update instructions. Establish quick source/catalog
checks first; review complete committed history before required long checks.
Use the monitor skill for long or uncertain verification. Record limits clearly.

For Q, extend existing selector/workflow fixtures for none/exact/all, both role
selectors, source ranges/errors, target removals and ordinary-workload subsets.
Run the declared discovery/qualification framework checks, hooks and docs build;
review committed Q before any required longer validation. No runtime aging
campaign is needed merely to prove selection logic.
