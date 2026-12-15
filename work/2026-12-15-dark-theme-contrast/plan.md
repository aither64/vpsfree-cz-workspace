# vpsAdmin PHP WebUI theme contrast

## Goal

Assess the light and dark themes after a report of weak dark-mode contrast.
Improve readability and review how container rounding fits the existing design.
Show full-page captures of representative pages in both themes.

## Approach

- Use GPT-6.3 Astra at xhigh for assessment, implementation and independent review, as requested.
- Build on the existing PHP theme selectors, CSS tokens and controls. Compare representative text, links, forms, states and section boundaries before and after the edit.
- Use the existing PHP test fixtures for synthetic preview data and the normal WebUI theme control. Capture entire pages in Chromium at matching viewports.

## Scope and compatibility

The feature belongs to the `vpsadmin` PHP WebUI. Preserve account and browser theme selection, UI routes, actions, API behavior and persisted state. A stylesheet adjustment is reversible through the previous WebUI package and needs no data migration or backend rollout order. Assess the exact KB screenshots affected separately from the requested previews.

## Verification

Use repository hooks and applicable WebUI checks, confirm contrast and visual states in both themes, and obtain an independent review of the committed history. Publish the feature branch. Integration requires explicit approval.
