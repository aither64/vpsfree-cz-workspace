# 2026-11-26-oauth-dark-theme

The production Dark OAuth logo correction is merged into site `master` at
`a43e338e`. Both built API configurations contain the verified reverse SVG.
Activation is separate.

The legacy PHP WebUI spacing fix is merged into vpsAdmin `master` at
`4e5027d1`. Chromium verified 10px on both sides of the menu and 18px
before the footer. The site channel update is published at `5d106743` on
`2026-12-14-webui-spacing-channel` and merged into site `master`.

The approved default-branch integration is complete. Verified application
heads went into `vpsfreecz/vpsadmin:master` and `vpsfreecz/vpsadmin-webui:main`
before the final pins went into `vpsfreecz/vpsfree-cz-configuration:master`.
The [state](state.md) records the exact heads and passing post-merge checks.
The development preview uses its retained inputs.

Current follow-up: HaveAPI OAuth changes are merged into
`vpsfreecz/haveapi` master and the protected workflow published 0.33.0.
After verifying that the failed first build had published no packages,
the user-authorized tag replacement selected the reviewed test fix.
The [state](state.md) links the first attempt, replacement and registry
verification. The vpsAdmin feature at `922a1a57` adopts the released
runtime, packaging and tooling consumers. Independent review and all
eight exact-head workflows passed.

Delivered the reviewed forced-password-change fixes to the development preview.
The native Cancel can submit with empty password fields, and the
informational alert uses its original Light colors. Chromium verified both
on the reviewed `472943ff` feature, and the refreshed preview passed API and
PHP health with the HaveAPI hook active. The [state](state.md) records the
independent login review and the separate PHP account-switch appearance finding.

Previous follow-up delivered. The active OAuth/theme features are on their
current default-branch bases, and the same development endpoints are running
on the reset NixOS 26.11 cluster. The live configuration uses vpsAdmin
`214b30b2`, site configuration `b05bf22f`, React/BFF `7d5866a2`, HaveAPI
`5cd30855` for the scoped preview, and vpsAdminOS staging `9f346619`.
The 26.11 node bundle correction preserves the stock 26.05 packaging.
See [state](state.md) for deployment evidence and the unverified PHP
fixture logout.

Latest follow-up delivered to the development preview. The Dark OAuth logo
uses the original vpsFree vector artwork on a transparent canvas through the
existing declarative logo input. The verified 234 × 80 slot and 24px title
spacing keep the sign-in form in place across Light, Dark and system theme.
See [design](design.md) for asset provenance and [state](state.md) for exact
source, runtime and browser evidence.

Previous follow-up: give the OAuth sign-in logos a stable display size when
switching themes. Use the existing larger Light logo as the preferred reference,
preserve image proportions and restore the gap beneath its heading. Move the
opt-in PHP icon variants to `light/` and `dark/` directories. Reduce regular PHP
content and sidebar padding to 14px and 10px, respectively. Verify in one
development preview refresh.

Previous follow-up: give the PHP Dark menu its own `#172a43` navy background
in Dark and system Dark, per the user's approval. Retain the active tab underline.
Widen the PHP timezone tip to align with other sidebar content as shown in
image-8. Verify both changes in one development preview refresh.

Previous follow-up: reduce the OAuth login form width slightly and use the
existing footer background on the PHP WebUI header in Dark and Auto when the
system theme is dark. Keep the PHP console rescue form inside its sidebar.
Apply the smallest layout changes, update affected existing
assertions and deliver the reviewed result to the development preview. The
preceding console update is accepted.

Previous follow-up: transaction-spinner dark rendering/provenance, reinstall
form border, opt-in theme icon variants, dynamically host-themed remote console
in PHP and React where affected, and a tiny UI-wide control-padding increase.
Architect0 owns the sufficient design/verification brief. Owner0 investigates PHP
surfaces; owner2 traces actual console ownership/embedding across repositories.
No application edits or runtime actions before a sufficient relevant release.
Keep compact established UI conventions, security/theme/transport contracts and
all accepted prior visual fixes. No merge, production, host profile or KB campaign.
See current state for package ownership and milestones.

Previous footer delivery and evidence (retained provenance):

Current footer follow-up is delivered to the development preview. Dark/Auto
footer#0d192b is distinct from page#111f33; Light and the other accepted layout,
empty-panel, header, authentication and branding behavior are retained. Final
source2c69 is committed, independently reviewed, published and actually deployed.
Normal update/activation/actual identity and health passed. Fresh readiness and
finite eight-capture visual checks passed; the lead inspected all eight images.

Four exact2c69/attempt1 CI workflows passed; aggregate48992247039/attempt1 remains
under its existing runtime observer5a37. After terminal success, reconcile only
the compact qualification artifact; diagnose actual failed evidence before retry.
No further source/review/deployment/visual work is needed for this feedback.

Application/configuration/HaveAPI/frontend/OS changes remain unmerged by user
direction. Tooling workspace5f58/provider eabf were integrated under separate
explicit authority; aitherdev remains released and preview services stay running.
Lifecycle remains active. Await userfeedback or explicit named integration direction.
See [current checkpoint](resume-current-20261212.md), [state](state.md),
[design](design.md) and [reviews](review-empty-panels-20261212.md).
Historical planning follows.

## Visual refinement requested after preview (2026-12-11)

User requests PHP dark to match vpsf-status/OAuth neutrals with sparse blue and retained contrast; attractive rounded content containers and a sidebar background container should be shared by light and dark. OAuth theme controls must become compact and less prominent. Trace and explain the unrequested light-theme submit color change; preserve/restore the original light visual identity rather than extending an unrequested redesign. Existing authentication, theme/Auto transport, storage and return behavior remains unchanged. Architect0 owns the bounded brief, owner0 owns B edits, existing preview remains running until reviewed refresh. Verify visual delta proportionately, reusing unchanged behavior proof. No source/runtime framework, merge, production rollout or cleanup is requested.

## Current request (2026-12-11)

Refresh the four feature repositories atop current default branches; take over
the final PHP WebUI dark-theme implementation into this session's own vpsAdmin
branch; preserve its accepted visuals while joining first-visit/login/app-return
theme flow. Deliver a reviewed, verified deployment to the session's vpsAdmin
development cluster for interactive preview. Use released production HaveAPI
dependencies; assess current actual availability. Preserve existing authentication,
redirect, persisted-data and rollback contracts. Architect owns the amended
brief; existing component owners retain execution. No merge, production rollout,
release publication or session lifecycle action is authorized by this request.


## Goal

I'd like you to add dark theme support to the oauth server in vpsadmin API.

- the login should have controls for light/dark/auto switch, use compact icons
- the login form shows vpsfree.cz logo in production. we'll need the logo in a dark variant. see if you can reuse it from vpsf-status. we can make the logos configured declaratively instead of a sysctl, so the logos would be provided through vpsfree-cz-configuration
- vpsadmin should have some default logo if it is unset
- dark color scheme should look similarly to vpsf-status, look there for inspiration
- it has to be interconnected with the react UI. so when the user is logging from the react UI, the auth server must use the same theme as the client. I imagine this will be passed as a query parameter. We also have to land back into the same theme when returning to the UI.
- php webui so far doesn't have a dark theme, so there will not be any interconnection
- it'd be nice if we could have scheme integration also from haveapi online documentation available at api.vpsfree.cz. It should work in the same way as the react UI, so the same theme is preserved.

Look it over, suggest a solution and create an implementation plan.

## User correction, 2026-11-26

The user rejected production HaveAPI source consumption mixed into the feature
commit and URL-only logo options that require site-specific nginx endpoints.
Production must consume a released HaveAPI gem; any source override needed to
check an unreleased combination belongs exclusively to explicit development
verification and separate history. No HaveAPI publication is authorized here.
Nix logo inputs must accept actual file paths, retain those assets in the Nix
store, and let vpsAdmin configure/serve its auth assets without each installation
adding nginx endpoints. Preserve the accepted light/dark/auto behavior and the
explicit removal of core.logo_url fallback.

The accepted correction is at the top of architect-owned design.md. B owner0
and E owner3 have implemented their disjoint source packages. B source/history
and quick gates are complete and independent final review is running; E has
committed path-based branding and awaits the reviewed B successor for its final
input update and review. Old
build/native receipts prove their old exact inputs; changed inputs need targeted
new evidence. Do not repeat completed authentication flows without an affected
acceptance reason. No release, merge, deployment, lifecycle or cleanup authority
is added by this correction.

## Affected repositories

Implementation scope: vpsadmin (OAuth server), vpsadmin-webui (React/BFF),
haveapi (provider response extension and online documentation), and
vpsfree-cz-configuration (site branding). vpsf-status is the visual/asset reference;
web confirms dark-logo provenance. No vpsadminos changes are needed.

## Approach

The user accepted implementation on 2026-11-26, with the explicit amendment:
"we don't need to keep core.logo_url sysctl fallback. aside from that, implement
it". Deployment and default-branch integration remain separate actions.

1. Inspect current OAuth forms, branding and authentication flow.
2. Inspect theme and OAuth flows in the React UI and HaveAPI documentation.
3. Reuse vpsf-status design conventions and existing logo assets where suitable.
4. Record a concrete cross-project contract, compatibility and verification brief
   in [design.md](design.md), then present the proposal to the user.

## Decisions

- Preserve the distinction between an explicit theme preference and the scheme
  resolved from the operating system. Determine exact transport from source.
- Keep existing OAuth state/redirect security and retry behavior.
- PHP WebUI theme integration is out of scope.
- Implement the accepted brief in session-owned project worktrees.
- Use the existing semantic palette and both transparent vpsf-status logos;
  copy site assets into configuration rather than depend on the status package.
- Exchange `theme=light|dark|auto`; React maps system to auto. Keep the effective
  scheme separate. New clients request success-response theme with
  `theme_return=1`, preserving compatibility with strict older docs callbacks.
- The choice on the OAuth page wins on successful return. Consume it only after
  existing authentication validation; errors retain the initiating preference.
- Keep OAuth state, PKCE and registered redirect URI semantics unchanged.
- Reuse deploymentConfig JSON for branding; remove core.logo_url registration
  and consumers. Scheme override → declarative common logo → bundled vpsAdmin
  wordmark. No migration solely to delete dormant settings rows.

## Compatibility and deployment

The accepted design covers clients without theme parameters, staggered client/server
updates, dormant logo sysconfig rows, declarative assets, deployment ordering and
rollback. No migration or API-schema/SDK change was introduced. Configuration
retains its reviewed scoped0b base while current master2f264616 has six later
commits; later integration requires separate approval and fresh reconciliation.

## Documentation

Current readers: the user, implementation owners and reviewers. Proposal and
temporary evidence belong in this session's plan/state/design. Future lasting
theme/configuration contracts belong with their owning project when implemented.

## Testing plan

The corrected B/E source and full history have passed independent final review.
B quick gates cover release-mode behavior (18 examples,0fail/2 narrowly pending
known-release hook cases) separately from explicit compatible-source behavior
(4 examples,0fail/0pending). Actual Nix store-path/derivation inputs preserve
image bytes and closure references. Final production package provenance and
four scoped E system builds passed, including both API logo-file closures.

The current-head ordinary services-up passed34/34 examples, and all27 API CI
jobs passed. Failed runner/state-directory preparations remain separately
preserved; no new runner framework or full authentication campaign was added.
The integrated built-in-logo browser check remains an explicit nonblocking gap,
with HTTP/SVG specs, actual store-copy/closure proofs and current services
acceptance retained at their exact scopes. Broad integration CI remains queued
at the final observation; prior913 results/failures are historical only.

Prior native authentication, React and documentation evidence remains reusable
only for unchanged behavior and actual artifact identities. Future released
HaveAPI hook/docs consumption is required for full production theme return.
No test success supplies integration, deployment, release or lifecycle authority.
Exact current heads, outcomes and next actions are in [state.md](state.md).
