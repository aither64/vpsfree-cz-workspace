# Blog dark theme preview

## Goal

Add a dark theme to blog.vpsfree.cz, use the existing theme as Light, improve
the contrast of “Zápisky nejen ze serverovny”, and place Auto, Light and Dark
controls close to the article, RSS and language links. Share a private preview
for feedback and polish before integration.

## Affected repositories

- vpsfreecz/blog owns the Hugo templates, styles, assets and branch preview.
- vpsfree-cz-configuration is deployment reference. vpsf-status and the
  vpsAdmin PHP WebUI are design references.

## Approach

Auto follows the device theme. Place localized controls with the blog
navigation. Preview real article and index layouts in Czech and English.

After the live preview, the user asked for the theme controls on a separate row
below the links and showed a footer above empty reading canvas when the sidebar
was taller than the article. Keep the footer aligned with the reading column
and let normal layout place it at the bottom of the longer column. Check short
and long pages, mobile sidebar states and both palettes. The user attachment
stays outside version control.

The next preview follow-up adds 8 px above the desktop menu, where it sits
directly under the tagline. Check the layout around the desktop breakpoint
and refresh the internal preview. On narrow screens the two are already
separated by the registration graphic.

Later feedback asks for more room between the picker and its lower separator,
and a less prominent border on the active theme. Add 8 px above the desktop
separator and soften the checked border in both palettes. Preserve the keyboard
focus outline and the checked-only shape in forced colors.

## Compatibility and deployment

This is a static presentation change. Preserve bilingual host and URL
contracts, content, feeds, search and commenting behavior. Theme preference
belongs to the visitor's browser. The blog source can be reverted through its
ordinary publication workflow. Branch preview is separate from production
publication. Leave integration for explicit direction after the preview round.

## Documentation and verification

Record design decisions in [design.md](design.md) and current evidence in
[state.md](state.md) for maintainers. Run the blog's Nix build and checks,
verify preference behavior, both languages, mobile layout and contrast.
Review the committed implementation independently before calling it ready.
