---
lifecycle: active
---

# Vinyl Cache option rename

## Phase

- [x] Scope and session identity established.
- [ ] Design and compatibility investigation.
- [ ] Implementation and quick checks.
- [ ] Independent final review.
- [ ] Integration verification and feature-branch publication.
- [ ] Default-branch integration, pending separate approval.

The 26.11 vpsAdmin changes are merged. The related production configuration
branch in `2026-12-01-vpsadminos-nixpkgs-2611` is still in progress. Design will
establish the exact pin and branch ordering. No production activation is planned.

| Work | Owner | Status |
| --- | --- | --- |
| Trace the cache integration, pins, and compatibility requirements | `architect0` | Assigned. The [design brief](design.md) will release implementation packages. |

Next action is accepting settled package boundaries and creating the corresponding
feature worktrees. No project branches, build outputs or services are owned yet.
