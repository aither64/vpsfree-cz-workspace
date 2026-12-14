---
lifecycle: archived
---

# Idle worker Daybreak controls

- [x] Implement the per-worker control for idle subscription workers, the enabled
  badge, and the placement of bulk actions below the member list.
- [x] Pass focused settings tests, the Team Playwright regression, independent
  review, the deployment contract, the package builds and runtime CI.
- [x] Deploy the host and application on aitherdev and verify the actual Team
  dialogs reported by the operator.
- [x] Confirm all three deployed heads on their remote master branches, release
  aitherdev and clean up temporary release assets.

Aitherdev is running Codex CLI 0.175.0. The portal displays individual controls
on eligible idle subscription workers. The two reported dialogs both exposed
an enabled **Enable Daybreak** button. Both workers' saved model and reasoning
matched their original selections, their badges were hidden while off, and the
team-wide actions followed the member list. The live browser used GET and HEAD
only. Disposable browser and native tests exercised enabling and disabling.
The existing cybersecurity-error fallback still selects the deprecated model
alias. This rollout delivers the manual controls.

## Delivery

The operator authorized the aitherdev deployment, merge and release of the
Daybreak changes. They asked the OAuth session to integrate its own workspace
selection before this deployment. OAuth released its machine claim and merged
the branding provider and workspace selection independently. This session
merged the following three commits on their respective remote master branches.
The feature branches and registered worktrees remain under the initiative slug.

| Repository | Deployed and merged commit |
| --- | --- |
| aither64/dev-workspace | `37a10f0c724a0cb521cd17ce96bd1cfe0715c444` |
| aither64/vpsfree-cz-workspace | `625033b2059f4eb7fd0ed02f2e0900ed87d9d5c6` |
| vpsfreecz/vpsfree-cz-configuration | `31c27b7645cb01ba748e7ffc95749406363e217d` |

The independently accepted runtime series has two functional commits. The only
later runtime edit was a gofmt alignment. The configuration has one generated
pin. The refreshed workspace has one commit atop public master `5f58edba`.
Reapplying the previously accepted pin diff to that baseline in an independent
Git index reproduced the entire final tree `f4b8a7fe`. The new baseline supplies
branding provider `eabf68d8`. All sibling lock entries were preserved, and the
packaged branding module matched the previously running file byte for byte.
There are no migrations. The workspace and configuration comparisons capture
their full final ranges. [Independent review](review.md) ·
[Feature CI](https://github.com/aither64/dev-workspace/actions/runs/48965768937) ·
[Master CI](https://github.com/aither64/dev-workspace/actions/runs/48973333615).

## Activation and verification

Confctl dry-activated and switched host generation `2026-12-12--12-02-40`
with automatic rollback available. Its system and firewall health checks both
passed. The system observer briefly lost its user bus during the switch. The
original launcher exit, confctl output, recovered systemd result and both live
system links subsequently confirmed success. The profile maintenance operation
`155cf6e6-5c0a-44ac-8e81-519a0b80590c` completed with outcome `updated`
and zero blockers. The actual portal executable, package registration, Codex
daemon selection, four systemd user services and local/HTTPS health checks
were verified after activation.

| Active selection | Nix store path |
| --- | --- |
| Workspace profile | `/nix/store/jlvp9jm5d0qygsa8kzy951l7akg0cs0w-dev-workspace-0.2.0` |
| Aitherdev system | `/nix/store/5x86vj230c94pqd1brxqmgr1ycf9r1nb-nixos-system-aitherdev-26.05.20261204.64ac961` |

The first GET-only browser run completed its assertions but kept an upstream
HTTP request open after closing Chromium. The local verifier now destroys its
own outstanding requests at teardown. The complete verification rerun exited
zero, including both dialogs and the pre/post roster comparison. Existing
operator instructions are in dev-workspace/docs/codex-providers.md.

Exact remote ancestry was checked before releasing machine claim
`1e47474b-2d42-4056-9559-3583a8a2490e` at 12:54:38 UTC on December 12.
Its fresh status was `released`; all three short repository claims were also
released. Five disposable merge/build worktrees and six session GC roots were
removed. The running package and system are retained by their managed profiles.
The session remains available in the portal.
