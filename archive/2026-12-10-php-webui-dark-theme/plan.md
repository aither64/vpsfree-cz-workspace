# 2026-12-10-php-webui-dark-theme

## Goal

I'd like to add dark theme support to php webui in vpsadmin. use the current design as light theme and find appropriate style for the dark theme. you can take inspiration from vpsf-status and its dark theme. we will need theme control icons (auto/light/dark), somewhere near language controls, I suppose. theme controls should be available before and after login. there may be hardcoded colors in the source code, so those must be handled appropriately.

## Affected repositories

- `vpsadmin`: PHP WebUI styling, browser theme preference, shared header and legacy color consumers.
- `vpsf-status`: read-only reference for its existing dark palette and theme controls.
- `vpsfree-kb-contracts`: assess visible WebUI impact under its canonical workflow; change only if required by that assessment.

## Approach

Architect `architect0` investigates and records the design and verification brief in `design.md`. Release complete, independent implementation packages to the existing implementers once their interfaces and file ownership are settled. Preserve the current light appearance, provide a coherent dark palette, and expose accessible auto/light/dark icon controls beside language selection before and after authentication. Inventory hardcoded colors, including dynamically rendered content and widgets.

Milestones: settled design and package boundaries; implemented themes and controls; quick checks and committed full branch; independent final review; browser/usability verification and published feature branch.

## Decisions

- Theme selection is a WebUI concern; no API, daemon or OS changes are intended.
- User explicitly confirmed Auto by default: follow the device setting, with explicit Light/Dark choices saved in the browser.
- Existing KB screenshots and pins remain unchanged/light, per user direction; new verification PNGs stay separate.
- Show actual implementation screenshots. Ten local and ten final CI captures were retained and viewed; links and exact source provenance are in package-d.md.
- User rejected the first actual dark screenshot as visually poor. Reopen visual design, first distinguish capture fidelity from product appearance, then rework the dark treatment and show revised actual pages. Prior passing CI is not visual acceptance. Preserve Light and existing KB media.
- Integration and production deployment require their own explicit approval. Keep the session open.

## Compatibility and deployment

Preserve API and database contracts, authentication and authorization behavior, and the current light theme. The design must document preference persistence, automatic system selection, first rendering, and behavior when browser storage is unavailable. No schema migrations are expected. Ship as ordinary WebUI assets; rollback must tolerate an existing browser preference.

## Documentation

Developers maintaining WebUI colors and controls are the lasting readers. The settled explanation lives in near-source JS/CSS comments for preference semantics, palette/fallback/print and external-image boundaries; independent review accepted this placement without a new general product page. Session design, check results, review and rollout status stay here. Apply the user-facing writing skill to new interface labels before commit. Assess KB screenshot/contracts impact without publishing KB changes.

## Testing plan

Derive quick syntax/lint and browser checks from vpsAdmin's documented Nix environment and test commands. Cover default/system selection, all explicit modes, persistence across navigation/login/logout, unavailable storage, accessibility/keyboard controls, light regressions, dark forms/tables/feedback/widgets/charts, and dynamically inserted content. Independent final review follows committed intended changes and passing quick checks, before long integration checks. Keep verification bounded and report any untested scope.
