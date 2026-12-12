# Package B: header alignment and dark footer refinement

Current committed head: `deacc1fc26872afe1c532aadddd5ceb28b6972ca`; tree:
`90da4fc3a6696d73d6219341540d4cf7263613bd`. Base is unchanged:
`1af7d0411915efb5d3f6d46b6843b357e337f489`.

Only `webui/public/template/css/theme.css` differs from previous head
`1b8d21c1b29d183e2edca8b2c4690b9ec9c036a1` / tree
`c9122f029fb8b5811ca41088abc97f3f707d557a`: common screen/projection
`#slogan_wrap {width:auto}` and theme-control margin zero align the shared row;
both dark footer rules now use `var(--vpsadmin-surface)`. The maintenance comment
records the intentional common alignment. No other declarations or tokens change.
Light footer, print, internal control padding, targets, focus/no-JS/forced-colors
and incident responsive rules remain unchanged.

CSS blob: `8e0e11c16c3ba861acf973efff37716890f729b0`.
SHA256: `55bbc982939d62fa2e9f0aa84ee350dbdc4a476683701e596ad60e90259c0e61`.

| Package | Final commit | Parent |
| --- | --- | --- |
| A | `cc489e44e7f646d2318378437b0c4673451ccaec` | `1af7d0411915efb5d3f6d46b6843b357e337f489` |
| B | `e3aac6bb14fd8d09bca40cd83694183e85db2610` | `cc489e44e7f646d2318378437b0c4673451ccaec` |
| C | `43ac544d8595872145abb9b714c2c436a3f1ed7e` | `e3aac6bb14fd8d09bca40cd83694183e85db2610` |
| D | `deacc1fc26872afe1c532aadddd5ceb28b6972ca` | `43ac544d8595872145abb9b714c2c436a3f1ed7e` |

A/C/D parent-relative binary patches match the old series exactly. B contains
only the accepted refinement; its old-to-new delta equals the full-head delta.
The ordinary interactive `fixup -C` replay preserved the base and ended without
conflicts. No obsolete fixup, migration, schema change or dependency/pin stream
remains. Original source and evidence are retained, including the verified old
four-commit bundle, full mbox, individual patches, CSS and review packet.

Quick checks passed: exact inverse-delta byte equality; CSS delimiter/quote and
explicit/auto full-block parity; unchanged palette and main/scheme/print bytes;
owned and final-range whitespace. Footer text/muted/hover/focus contrast on the
new backing is 13.5637/8.7829/11.4312/9.0341:1. These checks do not establish
actual alignment rectangles or visual acceptance.

Normal command `nix develop .#vpsadmin --command git commit -F .../B-message.txt`
created transient correction `2ff113a61e61603058ef2ee14179a6b6123e73a4`.
All mandatory pre-commit and commit-message hooks passed without warnings.
The correction was folded into B with ordinary interactive replay; hooks were
not bypassed. Final source and index are clean. No push, runtime/build/evaluation,
CI, deployment, merge or lifecycle operation was performed.

[Exact old/new receipt and per-commit trees](artifacts/header-footer-css-1/final-receipt.json)
contains full identities and patch digests.
[Quick audit](artifacts/header-footer-css-1/quick-audit.py),
[range comparison](artifacts/header-footer-css-1/range-diff.txt) and
[old series receipt](artifacts/header-footer-css-1/old-series.json) retain the
bounded evidence. Remaining dependency: lead's affected independent review,
then D's one existing theme journey and ten raw images. The previously documented
incident-page runtime gap remains outside this correction.

[Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-10-php-webui-dark-theme/)

## Publication hook environment follow-up

Host Ruby loaded user-global Overcommit 0.71.0, which expects the legacy Git
configuration signature key. The existing repository bundle loads Overcommit
0.76.0 and verifies the already-recorded local signature history. Current
`.overcommit.yml` was inspected: no PrePush check is enabled, and there is no
repository PrePush plugin. Signature verification remains enabled (`1`);
no additional trust signature or configuration change was needed.

Using the existing root-bundle exports from the declared Nix shell (`GEM_HOME`
and `RUBYLIB` pointing at `.gems`, its `bin` first on PATH), Bundler with the
existing Nix Ruby 3.4.12 verified the configuration and executed the installed
PrePush entrypoint with the actual proposed old/new ref line. It exited 0.
No push, network operation or install command was executed. The initial template
identity preflight observed a mismatch; after the normal framework invocation,
the installed pre-push/master and bundled template all match SHA256
`247d2a1d4fc3d57c2bfc906697f298f703a57d44491db6d2a2b16315e322be12`.
No manual hook install/edit or bypass was used. Source/index remain clean at
`deacc1fc26872afe1c532aadddd5ceb28b6972ca`.

The lead's normal publication retry should use the declared Nix shell and
repository bundle: `nix develop .#vpsadmin --command bundle exec git push ...`,
retaining its exact expected-remote force-with-lease. The member did not retry
publication. The passed local hook check proves this environment/trust path,
not remote publication or CI.
