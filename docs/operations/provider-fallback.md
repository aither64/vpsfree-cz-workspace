# Site provider fallback policy

[`config/provider-fallback.nix`](../../config/provider-fallback.nix) supplies
`providerFallbackConfig` through the workspace's existing package override.
The composed package installs it as
`share/dev-workspace/provider-fallback.json`. Provider identities and credentials
remain in the host's provider catalog; the policy contains only routing choices.

The site enables one automatic transition per failure chain. An exact terminal
Codex `cyberPolicy` failure on provider `codex-lb` or `openai` can select
subscription provider `openai` and model `gpt-daybreak-blue-latest` for the failing
worker. The worker keeps its reasoning effort. The policy has no effort override
or usage-exhaustion rule. A failure at an already selected
target cannot start another transition in the same chain.

Target discovery must confirm the exact model and captured effort before a
switch. Unavailable authentication, model entitlement or effort support holds
the operation without choosing another target. A successful switch saves that
worker's selection. The continuation must then pass its history, freshness and
receipt checks. Selection alone does not establish that work resumed or completed.
See the runtime's [provider documentation](https://github.com/aither64/dev-workspace/blob/master/docs/codex-providers.md)
for the authoritative transaction and recovery contract.

For a policy change, keep the nested runtime selection and matching host-module
input aligned under the [deployment procedure](../agent-instructions/deployment.md#workspace-runtime-selection).
The `provider-fallback-composition` flake check compares the installed policy
with this source and verifies its read-only mode. Package validation and runtime
checks must also pass before activation. Native Codex stays at the selected
version; a policy change does not require a Codex upgrade.

To disable new automatic routing, set `rules = [ ];` and prepare a compatible
package through the ordinary review and activation process. This does not
cancel pending operations or undo persisted worker selections. Recover uncertain
operations with their original identity and a compatible forward package;
preserve binding, journal and continuation evidence. Disabling rules does not
make an older package compatible with new state.
