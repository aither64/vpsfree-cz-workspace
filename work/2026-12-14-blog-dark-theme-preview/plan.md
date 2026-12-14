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
