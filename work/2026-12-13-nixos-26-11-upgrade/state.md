---
lifecycle: active
---

# NixOS 26.11 for vpsadminos.org

## Phase

- [x] Verify session identity and identify the affected repository and upstream refs.
- [ ] Accept configuration and rollout design.
- [ ] Commit and verify the feature branch.
- [ ] Complete independent review and builds.
- [ ] Deploy the builder, then the remaining machines serially and verify services.
- [ ] Fast-forward remote master and release settled machine claims.

## Current work

| Package | Owner | Status |
| --- | --- | --- |
| Upgrade design and verification brief | architect0 | Assigned |
| Builder access and fleet health baseline | implementer1 | Assigned |
| Configuration worktree and tracking | Lead | Initial tracking, worktree registration pending |

## Repository and upstream snapshot

- Configuration repository: `vpsfreecz/vpsadminos-org-configuration`.
- Default branch: `master`. At kickoff: `99dac1e1ba13075e8cf7c8e17ac3fd2668cd6ac9`.
- At kickoff, confctl master: `a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17`.
- At kickoff, vpsAdminOS staging: `9f346619aa60a4fb2f5c10ceae2c8acae5a4d5d2`.
- The user's initial request authorizes merging the configuration to its default
  branch after the whole fleet has been deployed and verified.

## Next action

Register the configuration worktree once the runtime's provider transition
permits it, then release the implementation package when the design is settled.
No production machines have been changed.
