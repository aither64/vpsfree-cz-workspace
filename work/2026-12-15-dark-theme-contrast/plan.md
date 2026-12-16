# vpsAdmin PHP WebUI theme contrast

## OAuth login follow-up

Apply the amber and cream dark link colors to the API-rendered OAuth login
form. Inspect the existing theme CSS and login markup to keep the fix scoped
to the requested form and preserve its light appearance and behavior.
Use the existing synthetic OAuth renderer and browser fixtures to verify
explicit Dark, system Dark and Light. Show full-page screenshots before
integration. This follow-up has its own vpsAdmin feature branch.

## Goal

Assess the light and dark themes after a report of weak dark-mode contrast.
Improve contrast in dark mode only. Review container rounding in both themes
and preserve all other light-mode styling. Show full-page captures from both
themes. Give dark links a distinct non-blue hue and preserve readable
contrast on the brighter table, hover and status backgrounds.

## Approach

- Use GPT-6.3 Astra at xhigh for assessment, implementation and independent review, as requested.
- Build on the existing PHP theme selectors, CSS tokens and controls. Compare
  dark text, links, forms and states before and after the edit. Verify light-mode
  visual parity apart from the shared container corners.
- Use the existing PHP test fixtures for synthetic preview data and the normal WebUI theme control. Capture entire pages in Chromium at matching viewports.

## Scope and compatibility

The feature belongs to the `vpsadmin` PHP WebUI. Preserve account and browser theme selection, UI routes, actions, API behavior and persisted state. A stylesheet adjustment is reversible through the previous WebUI package and needs no data migration or backend rollout order. Assess the exact KB screenshots affected separately from the requested previews.

## Verification

Use repository hooks and applicable WebUI checks, confirm contrast and visual states in both themes, and obtain an independent review of the committed history. Publish the feature branch. Integration requires explicit approval.

The user approved merging `vpsadmin` into `master` after the amber link
contrast is verified across its actual backgrounds and states. After
verification and source integration, update channel `vpsadmin` in
`vpsfree-cz-configuration` to the verified integrated source and merge
its `master` update. Follow the existing Confctl mapping and verify the
generated lock and affected service evaluations. Deployment is separate.
