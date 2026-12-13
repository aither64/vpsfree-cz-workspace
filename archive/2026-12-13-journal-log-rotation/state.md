---
lifecycle: archived
---

# 2026-12-13-journal-log-rotation

## Status

- The repository change is complete. Remote `master` was verified at
  `3e7245d6ad8cb170c6761b48f653aebf821d5549`. The production host still awaits
  a separately authorized rollout.

- [x] Confirm effective retention and write the host-only design.
- [x] Implement the configuration and run quick checks.
- [x] Complete independent review.
- [x] Build `em1` with confctl.
- [x] Publish the feature branch.
- [x] Fast-forward `master` and verify the remote ref.

| Deliverable | Owner | Status |
| --- | --- | --- |
| Investigate the existing writers and retention, then record the design | `architect0` | Accepted, journal limits updated by the operator to 1 GiB and 90 days |
| Implement and check the em1 host configuration | `implementer0` | Accepted, quick checks passed on `3e7245d6` |
| Review the complete branch and first activation | `reviewer0` | Accepted, Sol/xhigh |
| Prepare a clean temporary merge target and hooks | `implementer0` | Accepted, checkout and hook preflights passed |

## Next actions

- For an authorized rollout, use the [first activation and recovery notes](design.md#first-activation-and-recovery).
## Documentation

- [Host retention design and rollout checks](design.md).

## Repositories

- `vpsfree-cz-configuration`, branch `2026-12-13-journal-log-rotation`, base
  `27f6def710314de79aa5738e63dfd347749afc5d`, worktree
  `worktrees/2026-12-13-journal-log-rotation/vpsfree-cz-configuration`.
- Feature head `3e7245d6ad8cb170c6761b48f653aebf821d5549`. One commit and one
  host file, with no migrations, dependency updates or superseded history.
- Merge approval from the user in this conversation, “okay, merge it when
  done”, for this feature into `vpsfree-cz-configuration` `master`. The user
  requested the repository change and its merge.
- Merged by fast-forward from `27f6def7` to the exact reviewed and built head
  `3e7245d6ad8cb170c6761b48f653aebf821d5549` without a rebase. Git Trace2
  confirmed a successful post-merge hook. After SSH push, `git ls-remote`
  confirmed `refs/heads/master` at the same full hash. Repository claim
  `a16edbd4-74ac-44a7-a656-41d1f6b6bec2` was released.
## Commands run

## Results

- The baseline has journal size defaults and no age limit. The configured
  rsyslog destinations have no rotation stanza. Existing nginx and login log
  rotations already use the native hourly logrotate timer.
- Worktree registration created the expected clean checkout and manifest entry.
  The ambient Overcommit checkout hook reported missing project gems. The
  project shell bootstrapped its locked bundle, then the checkout hook and
  normal commit hooks passed without changing shared configuration.
- The final host evaluation sets `SystemMaxUse=1G` and `MaxRetentionSec=90day`.
  The rsyslog files use hourly checks, daily or above 64 MiB per file, with seven
  archives, delayed compression, and one main-process HUP after rotation.
  Forwarding, nginx and accounting rules, timer and daemon unit definitions
  matched the baseline. Pinned logrotate 3.22.0 accepted the generated file.
- Final independent review by `reviewer0` (`gpt-6.2-sol`, xhigh) covered the
  full range from `27f6def7` to `3e7245d6`, using the general, architecture and
  repetition, scope and proportionality, and risk and compatibility lanes.
  High risk reflects pruning of local history on activation. No Blocking or
  Important findings, obsolete history, migrations, or repeated update streams.
  The documentation advisory on recovering a writer left on an archive inode
  was applied to [the rollout notes](design.md#first-activation-and-recovery).
- The exact feature head is published over SSH. The project's only workflow
  runs on a schedule or by dispatch, so this push does not start a build.
- Confctl build registered under operation `2792d76d-58c2-481a-a7ff-c84c2a52d43e`,
  native utility `01a26fed-23fb-7742-9351-936b7bcfb5c7` with Luna/low and an
  acknowledged launch. `nix develop -c confctl build cz.vpsfree/machines/em1`
  passed in 68 seconds and built generation `2026-12-13--16-03-02` from the exact
  feature head. Build log `verification/em1-confctl-build-01.log` and confctl
  log `.confctl/logs/2026-12-13--16-02-51-confctl-build.log` in the feature
  worktree. Captured the exact base-to-head comparison before integration.
## Production verification

- First-run pruning, inode handoff and actual disk reclamation can be checked
  after activation. The first successful `messages` rotation preserves the
  oversized file as `messages.1`. It takes the next eligible rotation of
  `messages` to compress that archive.

## Cleanup

- Removed the detached merge checkout and its private tool roots after release.
  The feature worktree and both feature refs are retained.
- The confctl generation in the feature worktree on aitherdev protects the
  built system, rollback script and nixpkgs input on the local Nix store.
  `nix-store --query --roots` confirmed the registered `toplevel`,
  `auto_rollback`, and `nixpkgs.input` links under
  `.confctl/generations/cz.vpsfree:machines:em1/2026-12-13--16-03-02/`.
  The system is
  `/nix/store/gx5558jvndhcrppj1z0jl5d7v1k0gazp-nixos-system-em1-26.11.20261211.66c57d8`.
  Retain this generation under ordinary confctl retention for the operator's
  initial rollout or until a replacement verified generation supersedes it.
