# Site provider fallback policy

[`config/provider-fallback.nix`](../../config/provider-fallback.nix) supplies
`providerFallbackConfig` through the workspace's existing package override.
The composed package installs it as
`share/dev-workspace/provider-fallback.json`. Provider identities and credentials
remain in the host's provider catalog; the policy contains only routing choices.

The site has no automatic Codex fallback rules. A cyber-policy failure
leaves the provider and model unchanged and stops the turn. You can still
select Daybreak when starting a session. Snajpagent handles gateway
availability separately.

A paired viewer with an explicit empty rule list also blocks new automatic
switches when the user profile still has the old policy. Keep the profile
available to recover operations already in progress.

See the runtime's [provider documentation](https://github.com/aither64/dev-workspace/blob/master/docs/codex-providers.md)
for the authoritative transaction and recovery contract.

For a policy change, keep the nested runtime selection and matching host-module
input aligned under the [deployment procedure](../agent-instructions/deployment.md#workspace-runtime-selection).
The `provider-fallback-composition` flake check compares the installed policy
with this source and verifies its read-only mode. Package validation and runtime
checks must also pass before activation. Native Codex stays at the selected
version; a policy change does not require a Codex upgrade.

An empty rule list does not cancel pending operations or undo persisted
worker selections. Recover uncertain
operations with their original identity and a compatible forward package;
preserve binding, journal and continuation evidence. Disabling rules does not
make an older package compatible with new state.
