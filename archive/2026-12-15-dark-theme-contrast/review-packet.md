# PHP WebUI dark contrast and shared corners

[Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-15-dark-theme-contrast/)
· [Plan](plan.md) · [State](state.md) · [Corrected brief](design.md#corrected-release-boundary)
· [Full-page comparison](php-theme-capture.md)

## Scope correction and independent review

The user limited changes in Light to rounded corners. The original base is
the Light reference, including its legacy colors, contrast and interactions.
Only Dark gets contrast changes. The previous candidate and its verification
are historical. The lead coordinates a fresh independent review by reviewer0
(GPT-6.3 Astra, xhigh) before the corrected packaged run and final pictures.

This is a low-risk reversible presentation change. Review general correctness
and architecture/repetition, especially scope, selector specificity, theme
precedence and coverage. Confirm documentation placement, the complete
history and final diff, migration lineage and repeated update disposition.

## Exact candidate

The sole project is `vpsadmin` in
`worktrees/2026-12-15-dark-theme-contrast/vpsadmin`, local branch
`refs/heads/2026-12-15-dark-theme-contrast`. Parent and merge base
`3adc0a46982b9ababfc22c580759da6c59e5fed0`. The complete series contains one commit,
`df1fed68148ee85caf34f56fbfc1cfda7ba07c8e` **webui: improve dark contrast and tighten card corners**.
Tree `7a1cb1093738cf34993ae5f1f64fb5f57f33a8e6`, stylesheet SHA-256
`1a2b7138017ba5b05a9c64f63d39613c3785c0520dd2fcfcf87c119acca3776c`. Inspect the complete series and unfiltered patch
from the worktree with

```sh
range=3adc0a46982b9ababfc22c580759da6c59e5fed0..df1fed68148ee85caf34f56fbfc1cfda7ba07c8e
git log --reverse --format=fuller "$range"
git diff "$range"
```

| File | Added / removed | Purpose |
| --- | ---: | --- |
| `webui/public/template/css/theme.css` | 87 / 43 | Two equivalent dark blocks and seven shared corner edits |
| `tests/playwright/webui/specs/theme.spec.cjs` | 95 / 29 | Existing browser cases check dark contrast, Light appearance and shared geometry |
| `tests/playwright/webui/specs/transactions.spec.cjs` | 3 / 1 | Check the localized dark link and the original Light link on done and failed rows |

Both specs assert colors and geometry bound to this stylesheet, so apply and
revert them together. No obsolete approaches, unused compatibility paths,
follow-up commits, generated changes, repeated updates or dependency/config
changes remain in the range. **No migrations** or schema changes, hence no
migration versions with merge, release, deployment or consumption provenance.
The local `origin/master` had advanced to `452904723a19c406f746333dc10f8349525223d8`
during previous work. That storage allocation change affects no owned path.
The lead retained the original base for matched comparisons.

## Owner checks

The working tree and index were clean after amending the single commit.
The worktree-private Overcommit 0.76 launchers passed Nixfmt, MigrationSpecs,
both i18n checks, subject, text-width and trailing-period hooks. Git ran as
`nix develop .#vpsadmin -c env -u RUBYOPT -u BUNDLER_SETUP git -c core.hooksPath="$(git rev-parse --git-dir)/hooks" commit --amend -F "$message_file"`.
No common hooks, other worktrees or remote refs were changed by the owner.

```sh
git diff --check "$range"
nix shell --inputs-from . nixpkgs#nodejs -c node --check tests/playwright/webui/specs/theme.spec.cjs
nix shell --inputs-from . nixpkgs#nodejs -c node --check tests/playwright/webui/specs/transactions.spec.cjs
nix shell --inputs-from . nixpkgs#ruby_3_4 -c ruby tools/select_ci_tests.rb --check-inventory
git diff --name-only "$range" | nix shell --inputs-from . nixpkgs#ruby_3_4 -c ruby tools/select_ci_tests.rb
```

These checks passed. The two spec rules and `ui-shared` selected 20 mock
scripts for this range, no unknown paths and no wire or backend scripts.
Hosted selection is cumulative. Existing cases retain the same fixtures, VM,
script count and whole-parent default scheduling cost of 10.

### CSS comparison with the original base

A Python byte comparison joined the prefix before the explicit dark block
to the suffix starting at the coarse-pointer media query. The only unequal
lines were 31, 104, 118, 123, 150, 162 and 163. Restoring only those radius
values in memory yielded a byte-identical 6,396 bytes in both revisions,
SHA-256 `190c50d128fe5d97ad5c2b5894a0a5049d640fb4f8442ccbb42df869fa235e13`.
The original root, theme tiles, native controls, print, coarse-pointer,
forced-color and reduced-motion handling are preserved. The two dark blocks
matched after normalizing the root selector. The dark theme-control container
scopes the existing border token, leaving selected and forced-color rules
in charge of the indicators.

Both themes use 4px outer radii and 3px inset perex radii. Joined edges stay
square. Dark row hover is painted behind transparent cells so inline status
colors and sidebar states persist. The main transaction list still replaces
the state class with `.bg` until pointer exit. Light uses all original hover,
focus, link, status and field rules, including lower-contrast pairs.

### Bounded Chromium comparison

Before commit, `nix shell --inputs-from . nixpkgs#nodejs nixpkgs#php -c env NODE_PATH=… node`
ran an in-memory Playwright 1.59.1 probe in Chromium 152.0.7977.75 at
1440 × 900, scale 1. The source file hashes match the final commit. PHP
rendered XTemplate with synthetic data, `getVersionLink()`, profile, sidebar
and transaction links, activity fills, table headings and a History-style
form. The probe loaded `main.css`, `scheme.css`, `theme.css` in order and set
the root mode and OS scheme directly. It compared foreground, background,
border, outline, shadow, decoration, opacity, padding and size on 204 DOM
elements at rest, excluding radii. It also compared representative hover,
focus, disabled, checked and forced-color states and sampled unfocused
Object edge pixels on all four sides. The disabled sample blurs the focused
button before disabling to avoid sampling transient native focus.

| Candidate and OS | Reference | Result |
| --- | --- | --- |
| Light on dark OS, Auto on light OS | `3adc0a46982b9ababfc22c580759da6c59e5fed0` | All compared values matched, including native inset `#767676` field edges, `#2998ff` links, `#5eafff` headings, and unchanged `#969678` Show fill through hover |
| Dark on light OS, Auto on dark OS | `804bafb5cd0c94d6b6ff2f8986a779c6bdc90659` | All compared values matched, including header and profile hover, inline activity, sidebar statuses, native-width solid edges, Show, menu, focus and checked tile |

The field stayed 323 × 23 in both schemes. The forced-color selected tile
kept its 3px double border and visible keyboard outline. Print media had
no screen table-heading token. Dark measured pairs in both modes follow.

| Sample | Rest | Hover |
| --- | ---: | ---: |
| Revision and profile links / header | 11.25∶1 | 16.85∶1 |
| Header-cell link and PHP inline heading / heading fill | 16.85∶1 | 16.85∶1 |
| Active-session Log / green row | 5.25∶1 | 6.87∶1 |
| Sidebar done and failed links | 7.90∶1 and 8.51∶1 | 10.35∶1 and 11.14∶1 |
| Header submit and Show edge / fill | 5.08∶1 | 3.94∶1 |

All four painted dark field edges were `#a4b9d1`, 5.22∶1 against the
`#27415d` stripe and 8.76∶1 against the `#0d192b` field. The dark checks
cover 4.5∶1 for sampled text, 3∶1 for sampled essential edges and focus,
and the 1.2∶1 design target for adjacent regular, alternate and hover rows.

These are component samples. Independent review, the corrected packaged
`./test-runner.sh test 'webui#theme' 'webui#transactions'`, hosted CI and
implementer1's matched full-page browser comparisons still await the lead's
release. This package changed no PHP, JS, templates, translations, console,
separate WebUI, user preferences, authorization, protocol, data or deployment
order. Reverting the stylesheet or WebUI package restores the earlier look.
Cached assets may retain the prior theme. No integration or deployment here.

## Historical review and remediation

Reviewer0 assessed the original `af10a192aa29f41a6225ccf02d3af24388458d7e`.
The intermediate `b89e097b4e8bb872f1b6af18447dff38e4ac74bb` addressed the
light header regression. Published candidate
`804bafb5cd0c94d6b6ff2f8986a779c6bdc90659` also fixed the inset field edges.
The original dark field had painted top and left contrast of 1.51∶1 at
the base and 2.02∶1 in the first reviewed revision. The correction retains
the dark solid edges and returns Light to the base, including its legacy
hover colors, native borders and unpaid member label contrast. No earlier
review, screenshot or packaged result qualifies the new revision. The
local remote-tracking feature ref still pointed to the superseded candidate
at handoff. The lead owns publication after review.

## Documentation routing and evidence

| Topic | Reader and class | Owner | Conclusion |
| --- | --- | --- | --- |
| Appearance preference | Developers, reference | `docs/README.md` → `docs/webui-appearance.md` | Saved value, Auto and browser override unchanged. No product documentation update or relocation needed. |
| Cascade and component behavior | Maintainers, implementation reference | `webui/template/template.html`, `webui/public/template/css/theme.css`, `webui/lib/xtemplate.lib.php`, `webui/forms/users.forms.php`, `webui/forms/object_history.forms.php` | Local comments explain dark row hover and native inset shading. Actions, layout and labels remain the same. |
| Browser qualification | Contributors, how-to | `docs/agent-instructions/testing.md`, `tests/README.md` | Same mock cases, selector and runner. No new operations or upgrade path. |
| KB impact | KB maintainers, assessment | `docs/agent-instructions/localization.md`, `vpsfree-kb-contracts/docs/webui-change-workflow.md`, [corrected assessment](design.md#kb-impact) | The previous light palette estimate is withdrawn. Contracts at `80dcb9796fe94d11136646cc951420aba860178b` pin older vpsadmin `8df386afd5c32d8c03589fa4bd60f77509780a90`. Three possible corner crops need reconsideration at a future refresh. No media or pin changes here. |
| Current verification | Reviewers, individual execution | [State](state.md), [brief](design.md), [capture record](php-theme-capture.md) and this packet | Keep superseded evidence separate. Full-page previews are for visual review. |

## Final dark link refinement

[Refined brief](design.md#dark-link-refinement) · Final local range
`3adc0a46982b9ababfc22c580759da6c59e5fed0..be665d472f0fdeee3faa528b4a39b17eb89c4363`,
tree `fc3baab73dffbf967fcd886c131898dd3200856d`, stylesheet SHA-256
`c2ab46bbd921f9e6952723156eabbc8a545f0508697f35ce9750e55d6d9477bb`. The complete series remains
one amended commit, same three files (+199/−73), no migrations, obsolete
commits or repeated updates. Compare the narrow delta with
`git diff df1fed68148ee85caf34f56fbfc1cfda7ba07c8e..be665d472f0fdeee3faa528b4a39b17eb89c4363`.
The earlier review, full-page evidence and 498.68s packaged pass apply to
`df1fed68148ee85caf34f56fbfc1cfda7ba07c8e`. The lead coordinates review,
fresh dark pictures, focused qualification and publication of this revision.

The only CSS changes since that checkpoint are `--vpsadmin-link: #92f0ff`
and `--vpsadmin-link-hover: #e4faff` in both dark blocks. Replacing just
those four values reproduced the final file byte for byte. The focus token
remains `#9dd5ff`. The two existing specs check the localized transaction
link and distinguish hovering the Overview row from hovering its View all link.

The same bounded PHP and Chromium probe ran the new assertions. Explicit
Dark and Auto/dark matched. Samples at rest and over the anchor were
6.32∶1 / 7.61∶1 for active-session green and 9.52∶1 / 11.46∶1 for done.
Ordinary and striped links measured 10.04∶1 and 8.06∶1 at rest. On the
`#335471` row they reached 6.09∶1 with the pointer away from the anchor
and 7.33∶1 over it, up from 5.06∶1 and 6.62∶1. Light on dark OS and
Auto/light matched the prior sampled link and hover styles. Shared CSS
still differs from the original base only on the seven radius lines.
The private hooks, both diff checks, normalized dark comparison, both
Node syntax checks, inventory and path selector above passed again.

## Warm dark links

[Amber and cream brief](design.md#dark-link-refinement) · Current range
`3adc0a46982b9ababfc22c580759da6c59e5fed0..5a237e45d4c264eb1e1cde2cc4a05bce95999f8c`,
tree `4d5edd502d2f5bdc31b9103c3a86100644e92773`, stylesheet SHA-256
`e64d35c4ded59254a37707691c5b21d0ebd6a5df788e8cdd7ef078e93115a4f1`.
The single consolidated commit still has three files (+199/−73), no
obsolete commits, migrations or repeated update streams. The delta from
`be665d472f0fdeee3faa528b4a39b17eb89c4363` is exactly four mirrored
CSS substitutions and three matching RGB expectations in the same specs.
Amber `#ffe19a` separates links from navy, with cream `#fff9e0` on hover.
Byte checks confirmed every other CSS and test byte unchanged, including
Light, corners, focus and all selectors. Dark blocks remain equivalent.

Private Overcommit, both range whitespace checks and Node syntax passed.
The PHP XTemplate Chromium probe matched explicit Dark and Auto/dark.
View all measured 10.26∶1 at rest, 6.23∶1 on row hover away from the link,
and 7.51∶1 on direct hover. Rest / hover on active green was 6.46 / 7.79,
done 9.73 / 11.73 and warning 9.16 / 11.04 with the underline retained.
Earlier runs apply to their own revisions. Independent review, exact-head
packaged checks, refreshed pictures and publication remain with the lead.

## Rebase onto the verified SSH master

Original reviewed range `3adc0a46982b9ababfc22c580759da6c59e5fed0..5a237e45d4c264eb1e1cde2cc4a05bce95999f8c`.
Rebased range `452904723a19c406f746333dc10f8349525223d8..1e3980d47dfa8f142138d75d3863ab61a22a6f00`,
tree `64d16f237d9b1330cdb57744d9a99b5f9773b1a1`. The private Nix Overcommit 0.76
rebase completed without conflicts. `git range-diff` returned
`1: 5a237e45d = 1: 1e3980d47`. Both stable patch IDs are
`6b06c6c88c9ccfa98aaac1db3011b1aeccc736b0`. The author, message and
full binary diff matched byte for byte. One commit (+199/−73) remains,
with no superseded commits, migrations or repeated update streams.

| Unchanged path across both heads | Git blob (mode 100644) |
| --- | --- |
| `webui/public/template/css/theme.css` | `3a86d580c84e66fd5b9c1c588bfac0b00f0e711e` |
| `tests/playwright/webui/specs/theme.spec.cjs` | `13c6b9a255a649e357d835dbc76f765ae234ebaa` |
| `tests/playwright/webui/specs/transactions.spec.cjs` | `77d57e287d7d0899e59de78ec0c247625946688a` |

Whitespace, both Node syntax checks, inventory and the path selector
from [owner checks](#owner-checks) passed on the clean rebased head.
The selector chose 20 mock scripts with no unknown paths. Both dark blocks
match after normalization. Shared CSS still differs only on seven radius
lines. The [amber audit](design.md#amber-link-background-audit), independent
review, pictures and native monitor `c5195304-d0e3-4032-9cdf-83049d0b040e`
remain attached to `5a237e45d`. The lead confirmed that `webui#theme`
(156.67 s) and `webui#transactions` (63.08 s) passed there, exit 0.

The sole upstream change affects VPS storage errors and `vps-user-core`.
The PHP tree and the two serialized scenario definitions (20 and 36 routes)
match, and the extra VPS refusal route leaves role actions unchanged.
The API, locales and scenario are inputs to shared fixture generation.
The revision-pinned Git flake and clean checkout evaluated to the same
`/nix/store/jyyff1k7k3y3zzjm62im2sz81lq33fmj-webui-prepared-suite`.
The lead owns the current-head build, packaged PHP metadata and three
mock component checks. This appendix records evaluation only.
