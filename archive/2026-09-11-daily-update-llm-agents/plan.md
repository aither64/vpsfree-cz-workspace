# Repair daily dependency updates and refresh Codex

## Goal

Diagnose and fix vpsfree-cz-configuration daily-update, run the repaired
workflow to publish current llm-agents for the newest stable Codex, and refresh
any independent pin used by development sessions.

## Affected components

- vpsfree-cz-configuration: daily-update workflow and generated input/dependency
  updates. Feature branch/worktree: `2026-09-11-daily-update-llm-agents` in
  `worktrees/2026-09-11-daily-update-llm-agents/vpsfree-cz-configuration`.
- dev-workspace: independent `llm-agents.nix` pin that supplies the Codex
  package used by the workspace App Server and `dev-session` terminal clients.
  Feature branch/worktree: `2026-09-11-daily-update-llm-agents` in
  `worktrees/2026-09-11-daily-update-llm-agents/dev-workspace`.
- vpsfree-dev-workspace: organization extension package that pins the generic
  runtime and adds the vpsFree.cz commands, skills, and development-cluster
  providers. Feature branch/worktree: `2026-09-11-daily-update-llm-agents` in
  `worktrees/2026-09-11-daily-update-llm-agents/vpsfree-dev-workspace`.
- workspace: the deployable user-profile flake that pins the organization
  extension package. Workspace feature branch/worktree:
  `2026-09-11-daily-update-llm-agents` in
  `worktrees/2026-09-11-daily-update-llm-agents/workspace`.

## Approach

1. Inspect failed job logs, updater, hook configuration, and pin consumers.
2. Reproduce the failure and make the smallest supported repair, keeping
   functional changes separate from generated dependency updates.
3. Run quick verification and mandatory adaptive review on committed changes.
4. Publish the workflow fix through fast-forward integration and dispatch the
   workflow; investigate failures and verify published llm-agents/Codex.
5. Propagate the generic runtime revision through `vpsfree-dev-workspace`, the
   workspace deployment flake, and the host configuration's `devWorkspace`
   input. Verify the complete organization package, integrate each provider
   before its consumer, and update the user-profile generation through the
   package-owned activation command.
6. Merge every reviewed feature branch into its default branch, deploy the
   resulting aitherdev system configuration after the workflow finishes, and
   verify both the NixOS deployment and user-profile Codex runtime. Keep this
   initiative open for follow-up.

## Compatibility and deployment

The workflow already updates and pushes default-branch dependencies; the user's
request to repair and run it authorizes that existing behavior. The user-profile
workspace is independent from system configuration and must be updated through
`workspace-host`, not by deploying the aitherdev system configuration. Keep
Numtide's Codex package and its nixpkgs identity intact for cache reuse.

The user subsequently and explicitly requested default-branch integration and
deployment of aitherdev. Integrate providers before consumers, run the repaired
workflow from configuration `master`, then build and deploy aitherdev from the
updated remote default branch. The NixOS deployment may update the host module
and other workflow-refreshed inputs, but it is not a substitute for the
separate `workspace-host` user-profile activation.

Codex 0.154 introduces forward-only state database migrations 0053 and 0054,
which add nullable columns. The existing compatibility probe starts the
candidate App Server with the real `CODEX_HOME`, so it can apply those additive
migrations before the package transition commits. Exact-version testing proved
that Codex 0.153.4 deliberately ignores newer migrations and continues to start
against a database migrated by 0.154. The user accepts this forward-only schema
advance; rollback restores the previous binaries and services, but not the
earlier schema. Isolating the probe is outside this dependency-update change and
could weaken its validation of the real user configuration.

Codex's App Server protocol is experimental, so the dev-workspace package must
validate its browser client against schemas from the newly pinned Codex before
activation. The package-owned generation transition must quiesce native clients,
switch the App Server and terminal client together, preserve conversation and
authority state, and retain the previous tested generation for binary/runtime
rollback. Other configuration consumers can remain on the older llm-agents
revision during the Git integration window. Before user-profile activation,
align the workspace's nested generic runtime with the direct `devWorkspace`
input recorded by vpsfree-cz-configuration so the deployment contract remains
exact. This updates configuration source and will be included in the
now-authorized aitherdev NixOS deployment. No coordinated multi-node upgrade is
needed. All dependency updates remain revertible in Git, and both NixOS and
workspace profile deployments retain their normal rollback generations, subject
to the accepted forward-only Codex state schema.

## Testing plan

Use the configuration Nix development shell and mandatory hooks. Reproduce and
check the hook-signature failure after bundle updates. Check workflow syntax
and actual GitHub Actions execution, including generated commits and final
push. Evaluate old/new Codex versions and llm-agents revisions for configuration
and development-session consumers. Realize the package from its configured
cache and verify --version when feasible. Run applicable workspace/package
checks for any independent pin update.
