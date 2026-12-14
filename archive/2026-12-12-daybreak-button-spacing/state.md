---
lifecycle: archived
---

# Daybreak button spacing

- [x] Correct the bulk actions and the member settings layout.
- [x] Complete independent review, focused checks, the Team Playwright regression
  and feature CI.
- [x] Deploy to aitherdev, verify the live desktop and phone layouts, merge all
  three commits and release the machine.
- [x] Confirm [post-merge CI](https://github.com/aither64/dev-workspace/actions/runs/48986819844) passed at the deployed runtime commit.

The operator reported that the controls lacked breathing room on the Team tab
and in member settings. The bulk controls now inherit the portal’s regular
quiet-button padding. Live measurements, in CSS pixels, were the same at 1280
and 390 px viewport widths. No horizontal overflow was observed.

| Clearance | Before | Live |
| --- | ---: | ---: |
| Roster to bulk buttons | 0 | 16 |
| Between bulk buttons | 6.4 | 11.2 |
| Member Daybreak toggle to Save | 4 | 16 |
| Bulk buttons to visible result | 0 | 12 |

Browser checks opened the reported session using GET and HEAD and made no
worker changes. The matching conversation settings toggle also has a 12 px
bottom margin. The Team Playwright regression passed. The two session-page Go
tests, immutable-input comparison, cross-project deployment contract, feature
CI and final desktop/phone post-deployment checks passed. Only portal styling,
the owning template and the release pins changed. There was no migration or
operator documentation change. [Review](review.md) ·
[Feature CI](https://github.com/aither64/dev-workspace/actions/runs/48984273997).

| Repository | Deployed head verified on remote master |
| --- | --- |
| aither64/dev-workspace | `3ef0edf7ffd0244c6123289f5d0aab1367e0978c` |
| aither64/vpsfree-cz-workspace | `cfd36b109994c4830400812d71e04cccf8dd0276` |
| vpsfreecz/vpsfree-cz-configuration | `520534cf45f4997c3fbc6471cbed64c62c502378` |

Each comparison has one commit. Shared workspace master retains its local
tracking commit. Only the public workspace pin was pushed to remote master.
The normal confctl and workspace-host activations exited zero. Confctl
generation 2026-12-12--15-22-54 activated
`/nix/store/yby106icbchkll965zkv8c3xw453j2dg-nixos-system-aitherdev-26.05.20261204.64ac961`.
The selected application is
`/nix/store/20099m0a47krb26fjv5ads45h3svyyp3-dev-workspace-0.2.0`.
Both profiles, the active portal executable, registration, Codex version,
four workspace services, authenticated boundary and health route were checked.

Machine claim e6e3c1e6-364d-460a-a882-2746fb580804 was released and re-read
as released at 14:42:05 UTC on December 12. All three repository claims were
also released. The four temporary checkouts and four release roots were removed.
The registered feature branches and worktrees are retained. The session remains
available in the portal.
