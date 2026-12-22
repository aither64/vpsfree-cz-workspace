---
lifecycle: active
---

# 2026-12-22-sysinfo-loadavg-backport

## Status

Investigation and design. Production inventory and source/build lineage checks
are assigned in parallel. No source changes, builds, or rollout yet.

- [ ] Source reassessment, exact inventory, and accepted design
- [ ] Stable source, catalog and exact-target livepatch implementation
- [ ] Quick checks and independent final review
- [ ] Kernel/livepatch builds and isolated runtime verification
- [ ] Artifact handoff and any justified 6.18 issue

| Package | Owner | Status | Acceptance / next evidence |
| --- | --- | --- | --- |
| 6.18 reassessment and stable design | architect0 | Executing | design.md: exact refs, privacy and ABI, released implementation boundaries |
| Running kernel inventory | implementer0 | Executing | Read-only cluster provenance, exact releases/counts and exclusions |
| Build and livepatch workflow | implementer1 | Executing | Exact baseline/package evidence and available build/test path |

## Next actions

Accept the design and confirmed target matrix as they arrive. Release settled
source/package work without waiting for unrelated targets.

## Documentation

Session portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-22-sysinfo-loadavg-backport/

## Repositories

Linux and vpsAdminOS; exact refs/worktrees to follow discovered package provenance.

## Commands run

`dev-session current`, `dev-session team list ... --as-is --compact`,
`dev-session url ... --as-is`; verified against the bound workspace and room.
The host tool shell requires the installed user profile and user home to resolve
`dev-session` and Git. Fetched the coordination workspace origin before recording
the initial plan.

## Results

Discovery in progress; no product checks claimed yet.

## Open questions

Which exact builds are running? Is the 6.18 fallback appropriate for stable?
Which stable and existing livepatch baselines must the new artifacts use?

## Cleanup

No production changes or test resources.
