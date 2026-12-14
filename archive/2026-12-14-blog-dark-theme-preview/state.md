---
lifecycle: archived
---

# Blog dark theme preview

Phase: merged, automatically deployed and verified on both public sites. The user said “okay! let's merge it” in
this session, approving the reviewed blog feature for `vpsfreecz/blog` on
`main`. The lead checked the clean, published head
`87e0667eb542b62a48a6ccedf9c50622698e5354` against the fresh remote base
`567455a67bdc9ee73e56450f299d8c71724c0007`. The complete series matches
the final independent review and passing feature CI: theme and footer, seven
files, no migrations or dependency changes. The portal comparison is captured.
Remote `main` was verified at the approved head after a fast-forward from the
recorded base. Claim `c5162b1f-e7ff-401f-b4f3-37f14cf8467c` was released
and the disposable integration worktree removed. The [main push workflow](https://github.com/vpsfreecz/blog/actions/runs/49311281954/attempts/1)
passed on attempt 1. The target confirmed selection of
`87e0667eb542b62a48a6ccedf9c50622698e5354-5013fe27f0cbb992` at 14:47:23 UTC,
receipt SHA-256 `f60ffe8cb592c05cc72eb1130f58f32d0a0cb90a88cc23f9b1d68216d5b90c4b`.
Runtime observer `953a38bf-60fd-4459-ae25-b062871702c4` reported success.
Both public homepages returned HTTPS 200 with the localized picker and exact
reviewed CSS and JS. Chromium replayed those public response bytes and verified
automatic mode, explicit selection and persistence across reloads. Evidence is
in `previews/87e0667eb542/production/{http-and-assets.json,browser.json}`.
[Live Czech blog](https://blog.vpsfree.cz/) · [Live English blog](https://blog.vpsfree.org/).

- [x] Merge the approved feature into blog main.
- [x] Verify the main push deployment and both public language sites.
- [x] Confirmed ownership of the Hugo blog at vpsfreecz/blog (main).
- [x] Complete the design and select the VPN preview route.
- [x] Implement and run quick checks on `25fb4618cdc0`.
- [x] Deliver the VPN browser preview.
- [x] Complete independent review, fixes, and full verification.
- [x] Collect the user's first polish feedback.
- [x] Put the theme picker and the navigation links on separate rows.
- [x] Place the footer at the bottom of the longer page column in both themes.
- [x] Check and refresh the polished candidate.
- [x] Add and verify a little more space between the desktop tagline and menu.
- [x] Add space below the desktop picker and soften its selected border.

The configuration repository supplies deployment context. The blog repository owns publication.

The registered worktree is `worktrees/2026-12-14-blog-dark-theme-preview/blog`.
Its same-named branch starts from blog `main` at
`567455a67bdc9ee73e56450f299d8c71724c0007`.
The user requested GPT-6.3 Astra for the retained architect. Roster revision 38
confirms `architect0` at that model and xhigh for its next turn.

[Design and verification brief](design.md). The VPN preview of `87e0667eb542`
is live ([Czech](http://aitherdev.int.vpsfree.cz:4567/),
[English](http://aitherdev.int.vpsfree.cz:4567/en/)). The registered service is
`f2652e05-2d92-4861-85db-cb8abc33b675`. Both homepages and feeds returned HTTP
200. The served CSS and JavaScript hashes matched both language homepages
and the committed inputs. Picker screenshots are in `previews/87e0667eb542/`. User
workstation reachability is unverified. The route is internal plain HTTP.

| Package | Owner | Status | Next evidence |
| --- | --- | --- | --- |
| Theme and preview design | architect0 | Accepted | [Brief](design.md) |
| Preview access and browser checks | implementer1 | Accepted on `bcff2335c15a` | Browser and service evidence in `previews/bcff2335c15a/` |
| Blog theme implementation | implementer0 | Both corrections verified in the single hooked commit `bcff2335c15a` | [Original range and evidence](review-packet.md) |
| Independent review | reviewer0 | Complete on `8e80d4768e0a`; both narrow changes inspected and quick-checked | No blocking findings, obsolete history, streams or migrations |
| User polish | implementer0 | Committed `25fb4618cdc0`; scoped Chromium checks and hooks passed | [Revised review packet](review-packet.md) |
| Refreshed preview | implementer1 | `25fb4618cdc0` live, asset-verified and browser-checked | `previews/25fb4618cdc0/browser-polish.log` and screenshots |
| Polish review | reviewer0 | Passed `25fb4618cdc0` without findings | Checked live CSS, final layout, history and compatibility |
| Tagline spacing | implementer0 | Committed `db0f64199103`; hooks and targeted Chromium passed | [Spacing evidence](review-packet.md) |
| Spacing preview | implementer1 | Accepted on live `db0f64199103` | Bilingual geometry, screenshots and storage record |
| Spacing review | reviewer0 | Passed `db0f64199103` without findings | General lane, two focused commits and no migrations or update streams |
| Picker polish | implementer0 | Committed `87e0667eb542`; ordinary hooks and focused checks passed | [Review packet](review-packet.md) |
| Picker preview | implementer1 | Accepted on live `87e0667eb542` | Browser geometry, screenshots and cleanup under `previews/87e0667eb542/` |
| Picker review | reviewer0 | Passed `87e0667eb542` without findings | General lane, two focused commits, no migrations or update streams |

## Picker spacing and selected border

The final CSS adds 8 px above the desktop separator and keeps the existing
12 px padding in the narrow layout. The muted blue-gray checked border has
3.19:1 contrast against the selected tile fill and 4.09:1 in Light or 4.50:1
in Dark against the sidebar. The distinct keyboard outline and checked-only
border in forced colors passed focused Chromium and independent review.
Only `assets/css/site.css` changed from `db0f64199103`. The independent
footer patch is identical. The previous fully verified site behavior and
operational contracts still apply. The live preview serves CSS SHA-256
`204fcc4a29785866460523ec28b4e605b0b1a3fcd204bc133592762245684dae` in both
languages from candidate `87e0667eb542b62a48a6ccedf9c50622698e5354`.

The feature ref was verified at that SHA after using the previous exact head
as the push lease. [Build blog attempt 1](https://github.com/vpsfreecz/blog/actions/runs/49289348385/attempts/1)
passed, as confirmed by `a641bd11-1122-439f-a618-b302ca3e254b`. The previous registered
service and its owned 70 MiB output were retired. The new 70 MiB snapshot is
retained for active preview at the established URLs. See
`previews/87e0667eb542/snapshot-storage.txt`.

## Tagline spacing follow-up

At widths of 1200 px and up the desktop menu is 8 px below the tagline. The
earlier margin was 0. Both languages passed on the live preview, with their
separate picker row and zero horizontal overflow. The desktop registration
link remains reachable. The narrow layout remains as tested before, with the
registration graphic between the tagline and menu. The final theme commit
folds in the one-line spacing change and the independent footer patch is
unchanged. The final exact head is `db0f6419910358f02cea5ecdbbe4d7da681dd96f`.
It was published using a lease on the previous exact feature ref. GitHub
[Build blog attempt 1](https://github.com/vpsfreecz/blog/actions/runs/49287632510/attempts/1)
passed on the exact feature head, as confirmed by runtime observer
`33c700e0-49a0-4797-a064-38fe49ada0cc`. The feature workflow skipped deployment.

## Discourse theme question

The blog's CSS color scheme also applies to the full-app Discourse iframe.
After the initial check found no dark palette, a fresh signed-out check
confirmed Default now has Dark palette 1 alongside Light. The regular topic
and embed both served media-specific styles. Chromium switched the live
discussion from Light to Dark and back when only a test parent's color scheme
changed. The preview omits the forum, and signed-in settings can override
the defaults. [Tested topic](https://discourse.vpsfree.cz/t/podpora-selinux-na-vps/351?embed_mode=true)

The Default theme editor saves **Dark Color Palette** on the theme in
Discourse's database. The selected NixOS module manages site-setting
defaults. This session only inspected the public forum.

## Preview polish

The final polish separates the picker into its own row below the navigation and
moves the footer to the bottom of the longer page column. The footer keeps the
reading column width. The theme commit contains the picker change and the
separate footer commit can be reverted independently. Both normal hooks passed.
Chromium and Firefox checks covered two languages, both palettes, short and
long pages, enlarged text, forced colors and mobile sidebar states. The
retained GPT-6.2 Sol/xhigh reviewer revisited the affected general, architecture
and scope lanes and found no issues. They independently checked exact rendered
CSS, page-bottom alignment, viewport fill and CTA clearance. No obsolete
history, migrations, update streams or new compatibility contracts.

On the current VPN candidate, both homepages, both RSS feeds and the paired
short posts returned HTTP 200. The preview-only robots directives are present.
Chromium on the exact served CSS confirmed a 4 px gap between the menu and
the picker, zero reading canvas below the footer on both short posts, and the
same page-bottom alignment on a long article. Desktop and mobile screenshots
are under `previews/25fb4618cdc0/`. The prior preview was retired and its
70 MiB output removed. The active 70 MiB snapshot is retained in support of
the user's review. The inventory is `previews/25fb4618cdc0/snapshot-storage.txt`.

The feature ref is published at `25fb4618cdc0d0fdc6ce3fc9ed2ffa20d9628f50`.
The previous exact ref was used as the push lease. The runtime observer
`0b1c8b23-2995-445b-b0c0-397518d2d6d3` confirmed [Build blog attempt 1](https://github.com/vpsfreecz/blog/actions/runs/49283532911/attempts/1)
passed `bin/check`, `bin/check-release` and `nix build .#site` at that exact
revision. Deployment was skipped. At that checkpoint, remote `main` was at the original base.

## Independent review

Retained reviewer0, GPT-6.2 Sol with xhigh, reviewed the complete single-commit
range at medium risk in the general, architecture/repetition,
scope/proportionality, and risk/compatibility lanes. The reviewer confirmed
documentation placement, script fallback, and unchanged static deployment and
rollback contracts. Two Important findings were reproduced in Chromium:

1. The checked theme disappeared visually under forced colors. Only the
   checked tile now gets a border. Focus keeps its separate outline.
2. At 1200 px with enlarged text, the absolutely positioned navigation could
   wrap over the registration graphic. The desktop navigation now reserves
   flow height. The translated and missing-translation cases passed at 200%
   text sizes across the sidebar breakpoint. The registration image moves
   down 2 px at normal desktop size.

Both fixes are confined to `assets/css/site.css` and directly implement the
review findings. The checked border remains unique when forced colors are
active, and focus has its own outline. The final patch changes no public
contracts or design beyond the two fixes. The lead checked the `git range-diff`
and accepted the focused browser evidence. Both amendments were folded into
one feature commit on the unchanged base, with no migrations, obsolete
commits or repeated updates. The ordinary hook passed on 125 bilingual bundles.

The feature ref was published and verified at `bcff2335c15ac493551b59a895bbd379bf4a1c8f`.
[GitHub Build blog](https://github.com/vpsfreecz/blog/actions/runs/49280180911/attempts/1)
passed `bin/check`, `bin/check-release` and `nix build .#site`. Deployment was
skipped. The runtime observed the exact run under
`5ccca096-2e93-4560-a536-e811e3655136`. At this earlier checkpoint the blog default branch was at
`567455a67bdc9ee73e56450f299d8c71724c0007`. Local `nix develop -c bin/check --real-vpn`
passed (exit 0, 84 seconds) under watcher `a6fe0b23-2264-4f75-bbbf-370a5104a2d0`
against the registered preview. Its log is `previews/bcff2335c15a/check-real-vpn.log`.

Final Chromium samples included the paired Linux article, archives and
pagination, Pagefind, article tables, code, archived comments, and a 2017
chart. The browser also verified 390 px touch controls, forced colors and
200% text at the desktop breakpoint in both languages. Measured ratios were
9.46:1 for the Light subtitle, 11.71:1 for Dark article text and 8.02:1 for
Dark article links. See `browser-smoke.log` and `browser-detail.log` under
`previews/bcff2335c15a/`.

## Handoff

The session preview stays registered. Its 70 MiB output and ownership are
recorded in `previews/87e0667eb542/snapshot-storage.txt`. Desktop and mobile
screenshots are in the session Files view. Production publication status is
at the top of this record.
