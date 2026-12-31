# Publication and bounded CI cancellation

Lead-owned driver for the reviewed feature branch only. No merge, rerun,
workflow dispatch, deployment or full-CI verification is authorized.

## Identity / preflight

- Branch: `2026-12-31-ci-build-prioritization`.
- Base / fresh origin staging: `fe901826eb3dbaefdbe354491afea97a68790d4d`.
- Reviewed head: `39e5773f23621a8f59be9dd217106105fac1cbda`.
- Registered application worktree clean; canonical SSH origin verified.
- Independent final review accepted: [report](final-review.md).
- Ordinary user GitHub push/admin access verified earlier using the standard
  `HOME=/home/aither` gh environment, without reading credentials.

## First attempt, December 31, 2026 20:08:40 UTC

`git push -u origin HEAD:refs/heads/2026-12-31-ci-build-prioritization`
inside `nix shell nixpkgs#git nixpkgs#gh` failed with exit 1 before publication:
`env: ‘ruby’: No such file or directory`. The active pre-push hook was not bypassed.
Fresh `git ls-remote --heads` confirmed the feature ref remained absent.
Cancellation discovery was not reached. Returned documented environment
preparation to implementer0; no source changes or repeated passing checks needed.
Raw disposable log: `artifacts/publication/driver.log`.

## Retry environment

Implementer0 inspected the hook and development environment read-only. The installed
pre-push hook is the standard Overcommit 0.76.0 Ruby shim. No repository PrePush
section and every installed default PrePush hook disabled: no OS/VM/test build is
configured on push. The documented `nix develop --command bash -c 'env
HOME=/home/aither git push --set-upstream origin
2026-12-31-ci-build-prioritization'` supplies the compatible repository Ruby/gems.
No arbitrary Ruby, project GEM_HOME export into workspace CLI, hook bypass or
global configuration change. Stop if unexpected substantial OS/kernel/VM/check
builds or expensive hooks appear. The 20:10:44 UTC retry prepared only small
source/bundix/devshell derivations and the existing 44-gem bundle.

## Outcome — December 31, 2026

The documented devshell retry passed the active pre-push hook and published only
`refs/heads/2026-12-31-ci-build-prioritization` over SSH. Remote-head proof:
`39e5773f23621a8f59be9dd217106105fac1cbda`; later fresh `ls-remote` also confirmed
remote staging remained `fe901826eb3dbaefdbe354491afea97a68790d4d`. Local application
HEAD is unchanged and worktree clean. No PR was created.

Both automatic push runs were created at 20:11:04 UTC for this exact branch/SHA.
The driver selected only `.github/workflows/ci.yml` and
`.github/workflows/nix-checks.yml` with exact branch, SHA and push event filters.

| Workflow | Workflow ID | Run / attempt | Cancellation POST accepted | Terminal API evidence |
| --- | --- | --- | --- | --- |
| CI | 162100852 | 53031102568 / 1 | 20:11:10 UTC | completed / cancelled, updated 20:11:27 UTC |
| Nix checks | 476047096 | 53031102608 / 1 | 20:11:11 UTC | completed / cancelled, updated 20:11:17 UTC |

At 20:11:44 UTC direct fixed-attempt GitHub API reads verified both terminal
conclusions, exact head/branch/event/workflow/run/attempt identities. The queued
Nix checks and in-progress CI were canceled promptly, rather than retained for
build/test verification. Cancellation is **not passing CI**. No other branch or
default CI was touched; no dispatch, rerun, merge or deployment occurred.

Raw disposable retry log: `artifacts/publication/retry.log`. Authoritative terminal
reads are retained in the session command journal (handle
`cb1f2a6fbabc4ab12d697777e5f51b25`).

### Observation-tool limitation

Runtime CI observation starts were rejected (`invalid monitor request or lead`)
for IDs `e7ed99b2-a2d6-4b3b-b0c1-8c949622fedf` and
`b8324173-a76f-470f-8d94-68b5601fcb9a`. No durable registration/execution owner was
acknowledged. Status/cancel returned unknown, not proof of registration or
successful observer cancellation. No replacement watcher or runtime repair was
attempted. A single bounded direct fixed-attempt read established terminal remote
cancellation for both already-canceled sources; no long observation remains
necessary. No tool-availability result is used as CI evidence.
