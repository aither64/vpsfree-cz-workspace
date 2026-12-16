# Per-user vpsAdmin theme

## Goal

Add a saved account preference with Auto, Light and Dark. Auto is the default.
Apply it to the PHP and React WebUIs and allow users to change it in their profile.
Share the React theme icon control between signed-out and signed-in UI. Fit
the signed-in account reset into the same row where practical.
Provide synthetic screenshots of the implemented PHP and React profile and
quick theme controls.

The user refined the profile layout after viewing the first captures. Both
profiles show the saved choice by itself, with ordinary save feedback. The
quick picker retains Use account theme. PHP places the theme directly
below Language in the same member form. React uses the wider label column
for UI preferences descriptions. Update the profile captures and retain the
first full React screenshot as prior-layout evidence. The PHP label ends
with a colon to match the adjacent localized labels.

## Affected repositories

- `vpsadmin` owns the account preference and legacy PHP WebUI.
- `vpsadmin-webui` owns the React WebUI.
- `vpsfree-cz-configuration` updates its existing `vpsadmin` channel to
  the verified and integrated vpsAdmin revision.
- Assess the declared API schema and existing KB contracts before selecting any
  generated-client or KB changes.

## Decisions

Keep the quick controls browser-local. The saved setting travels with the account.
Provide a way to return to the saved preference after applying a local override.
The architect will settle override lifetime and precedence against both UIs'
existing controls and authentication lifecycle.

## Compatibility and deployment

Prefer an existing authenticated preference mechanism if it supports validation,
the default for existing users and both UIs. Specify fallback, rollout order and
rollback behavior in the design. After verification, integrate the approved
feature branches, then update and integrate only the `vpsadmin` channel.
Verify the resulting input identities and remote default branches. See the
approval recorded in [state.md](state.md).

## React channel follow-up

`newadmin.vpsfree.cz` reports React `7d5866a2`, which predates the signed-in
theme icons and Use account theme. Update the separate `vpsadmin-webui`
channel to the already verified `15851b6a` on React `main`. Verify the
generated lock and evaluate the `int.vpsadmin-webui1` configuration, then
merge the configuration change into `master`. Deployment is out of scope.

## Documentation and testing

Record the contract and implementation packages in [design.md](design.md). Use
the owning product documentation for any lasting member or maintainer guidance.
Check defaults, supported values, profile persistence, local override precedence
and reset, account changes, and behavior with older API versions. Verify both
UIs using their established checks and isolated browser fixtures or test data.
