# Blog theme branch review

## First committed candidate

Review the complete vpsfreecz/blog range
`567455a67bdc9ee73e56450f299d8c71724c0007..8e80d4768e0ae2cdbf8aa995dd1020b1f43e84d1`
in `worktrees/2026-12-14-blog-dark-theme-preview/blog`. The branch has one
commit, “Add system, light and dark themes to the blog,” and the worktree is
clean. The style, template, translations and corresponding script inventory
belong to one feature. There are no migrations, dependencies, input updates,
generated metadata streams, or earlier approaches in this series. A browser
selection correction was folded in before commit.

Goals and constraints are in [plan.md](plan.md) and [design.md](design.md).
The user requested Auto, Light and Dark near the links, with the original
layout and fixed light subtitle contrast. The design uses an origin-local
preference, CSS system fallback and the existing Hugo asset pipeline. The
existing VPN preview excludes tracking and production Discourse. The feature
does not change publication infrastructure or articles.

Quick checks reported by implementer0 passed. These include the ordinary
index hook for 125 bilingual article bundles, git diff whitespace check,
pinned Node syntax, Python AST parse, bilingual Hugo fixture rendering in
both preview topologies, and script inventory positives and negatives.
Chromium fixture checks covered labels, resize, keyboard and focus, choices
and reload, live system changes, same-origin storage events, cleared/invalid/
denied storage, JavaScript disabled, and print. The measured light subtitle
contrast is 9.46:1. Real-content browser checks and full live verification
follow review.

Documentation routing checked: README and author guide → blog maintainers,
existing preview instructions → unchanged command and output topology.
Deployment guide and configuration's blog-static runbook → operators,
existing signed static release and rollback → unchanged. The design and
session records hold this initiative's implementation and preview detail.
No project docs change is needed for use of the existing workflow.

Risk is medium for shared UI and per-origin browser preference. No public
route, API, database or hosting contract changes. Old releases ignore the
preference. Missing theme JS falls back to CSS Auto. The retained reviewer
is reviewer0 using its saved GPT-6.2 Sol and xhigh. Apply general,
architecture/repetition, scope/proportionality and risk/compatibility lanes.

## User preview feedback

Use the prior reviewed implementation and scoped fixes as the baseline for
the second review. The user asked for a dedicated theme picker row immediately
below the navigation links and showed a footer appearing above the page bottom
on a short post with a taller sidebar. The footer keeps its content-column
width and follows the bottom of the longer page column. On shorter pages it
reaches the bottom of the viewport, including the collapsed mobile sidebar.
Check mobile and desktop, both palettes, CTA clearance with larger nav text,
and short, long, and missing-translation render examples. The attached input
is retained outside version control. No revised labels or product text.

Updated base-to-head range is `567455a67bdc9ee73e56450f299d8c71724c0007..25fb4618cdc0d0fdc6ce3fc9ed2ffa20d9628f50`.
It contains `3a6571607a9b61501123d5c3d1e3595765e8ce53` (theme, with its nav
placement polished in the same commit), followed by
`25fb4618cdc0d0fdc6ce3fc9ed2ffa20d9628f50` (the independently reversible
footer fix shared by both themes). The previously verified live preview used
`bcff2335c15ac493551b59a895bbd379bf4a1c8f`. Relative to that snapshot only
`assets/css/site.css` changed, by 12 insertions and four removals. The branch
has no migrations, dependency updates, or superseded commits. The static
publication, asset and preference contracts remain those of the first review.

Both ordinary pre-commit hooks passed the staged check for 125 bilingual
bundles. Pinned Hugo rendered the real corpus and synthetic VPN fixtures.
Chromium 154 and Firefox 151 passed focused geometry and interaction checks
for both palettes and languages, enlarged navigation, mobile touch, the
missing-translation fixture, short and long articles, and mobile sidebar
open and closed. At normal desktop size the second row moves the registration
graphic down 24 px. The footer reaches the viewport bottom on short mobile
pages. Compact evidence is in `theme-quick-evidence/`.

## Tagline spacing follow-up

The user asked for a little more space between “Zápisky nejen ze serverovny”
and the menu below. Increase the desktop gap by 8 px. At smaller widths the
expanded sidebar already places the registration graphic between them.
Check the CSS and both language pages around the 1200 px breakpoint, keep the
picker and footer behavior from the previous review, and confirm the revised
theme and separate footer commits still form the clean branch history.

Final range `567455a67bdc9ee73e56450f299d8c71724c0007..db0f6419910358f02cea5ecdbbe4d7da681dd96f`
contains the amended theme commit `a74aac5b1c0af4eeb4c76600bfc322d251e0830d`
and the same footer patch at `db0f6419910358f02cea5ecdbbe4d7da681dd96f`.
Only the desktop margin changes compared with the previous full review at
`25fb4618cdc0d0fdc6ce3fc9ed2ffa20d9628f50`. Both hooks, pinned Hugo, and
focused Chromium Light/Dark in both languages passed. The menu gap increases
from 0 to 8 px at 1200 and 1440 px, and the 1199 px expanded layout stays
as rendered before. The separate picker row and the registration link remain
usable. No migrations, dependency updates, or superseded commits.

## Picker spacing and selected border

The user asked for more room above the separator below the theme picker and a
less prominent selected border. Add 8 px of desktop navigation padding below
the picker. The narrower navigation already has 12 px of bottom padding. Use
a shared muted blue-gray checked border with a minimum 3:1 contrast against the
selected tile. Keep the existing stronger keyboard-focus outline and distinct
border on only the checked tile in forced colors. Test both palettes and the
desktop-breakpoint geometry. The footer stays an independently reversible
commit, with the two visual changes folded into the theme commit.

Final reviewed candidate is `87e0667eb542b62a48a6ccedf9c50622698e5354`,
based on `567455a67bdc9ee73e56450f299d8c71724c0007`. Theme commit
`196b2820622dec1c21ba5da56da945e2a862a857` contains the final theme and
both changes. The footer patch is unchanged from the earlier review.
Only `assets/css/site.css` changed from `db0f64199103` (+3/-2). Both hooks
passed the 125-bundle check and pinned Hugo rendered the bilingual fixture.
Chromium verified both palettes and languages at the breakpoint, fixing the
desktop gap at 8 px and retaining 12 px below the breakpoint. The selected
border is 3.19:1 against its fill and 4.09:1 or 4.50:1 against the sidebar.
Forced-colors and keyboard indicators passed. No migrations, dependencies,
generated streams or obsolete commits.
