# Per-user vpsAdmin theme

## Goal

Add a saved account preference with Auto, Light and Dark. Auto is the default.
Apply it to the PHP and React WebUIs and allow users to change it in their profile.

## Affected repositories

- `vpsadmin` owns the account preference and legacy PHP WebUI.
- `vpsadmin-webui` owns the React WebUI.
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
rollback behavior in the design. Prepare feature branches and the React PR for
review. Default-branch integration requires specific user direction.

## Documentation and testing

Record the contract and implementation packages in [design.md](design.md). Use
the owning product documentation for any lasting member or maintainer guidance.
Check defaults, supported values, profile persistence, local override precedence
and reset, account changes, and behavior with older API versions. Verify both
UIs using their established checks and isolated browser fixtures or test data.
