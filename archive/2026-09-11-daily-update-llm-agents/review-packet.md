# Mandatory change review packet

## Requested outcome and acceptance criteria

Repair the failing `vpsfree-cz-configuration` daily-update workflow, run it so
the root `llm-agents` input reaches the newest stable Codex, and update the
independent Codex pin used by `dev-session`. Acceptance requires the repeated
Overcommit signature failure to be explained and reproduced, the repaired
workflow to complete and push its generated updates, both configured Codex
packages to report 0.154.0, the extension-bearing user-profile package to retain
all vpsFree.cz capabilities, the host and workspace generic-runtime pins to
match, and the package transition to retain its validation and rollback
guarantees. The final integrated configuration must build and deploy on
aitherdev, while the workspace application must update through its separate
user-profile transition.

## Initiative and repositories

- Slug: `2026-09-11-daily-update-llm-agents`
- Plan: `work/2026-09-11-daily-update-llm-agents/plan.md`
- State: `work/2026-09-11-daily-update-llm-agents/state.md`
- dev-workspace worktree:
  `worktrees/2026-09-11-daily-update-llm-agents/dev-workspace`
  - base `4b3d426d0484a62bac5bcfc7d5c7b6ff2140b045`
  - head `823a699258f443ec20d6c23d36474e0432f1feab`
- vpsfree-cz-configuration worktree:
  `worktrees/2026-09-11-daily-update-llm-agents/vpsfree-cz-configuration`
  - base `6956ff4197d36e731084b3167b0d5e76b5003583`
  - head `8e826757ae57ef1df06c4e54be50ae6dc9af7563`
- vpsfree-dev-workspace worktree:
  `worktrees/2026-09-11-daily-update-llm-agents/vpsfree-dev-workspace`
  - base `3e3f0ff7c2d23f08f19887822efa12f969bbb56f`
  - head `e97d396a60e7a114e7e1c621df2557dc78450576`
- workspace feature worktree:
  `worktrees/2026-09-11-daily-update-llm-agents/workspace`
  - base `b8c77cc525ad2b13bf724d38cd0f4f854efe7d96`
  - head `d3b48f5e99d14040fe303c00b02c882314a19181`

## Commit split

- dev-workspace `823a699`: generated `flake.lock` update plus its inseparable
  hand-written exact revision in `flake.nix`; together these define one pin.
- vpsfree-cz-configuration `c48a2928`: one hand-written workflow repair.
- vpsfree-dev-workspace `e97d396`: generated `flake.lock` update plus the exact
  generic provider revision in `flake.nix`; together these define the
  extension-bearing package's provider pin.
- workspace `d3b48f5`: generated `flake.lock` update plus the exact organization
  package revision in `flake.nix`; together these define the deployable
  user-profile package.
- vpsfree-cz-configuration `8e826757`: a separate `confctl --commit` generated
  update aligning the host's direct generic provider input to `823a699`.

The repositories remain separate because each provider owns its downstream
pin while the configuration repository owns daily dependency automation and
the host-side provider revision. The workflow-generated root llm-agents update
is deliberately not pre-created on the feature branch: the acceptance
criterion is to run the repaired workflow and let its existing
`confctl --commit` path generate and push that update.

## Root cause and implementation

The job installs/signs Overcommit from the checked-in bundle (0.72.0), then
`bundle lock --update` selects Overcommit 0.73.0. Overcommit hashes its effective
merged configuration, including defaults shipped by the gem, so 0.73.0 rejects
the 0.72.0 signature when the first dependency commit invokes the hook. All six
scheduled runs from 2026-09-06 through 2026-09-11 failed there after tests,
RuboCop, and bundler-audit passed.

The repair runs `bundle exec overcommit --sign` immediately after the updated
bundle is installed and before tests and commits. The source `.overcommit.yml`
still comes from the reviewed checkout, and the generated dependency commits
continue to run the configured hooks.

dev-workspace moves its exact llm-agents pin from
`c2a308c84bbfa9f30827344219b7284f8104bdd8` (Codex 0.153.4) to
`d706bc302d3a7854659e3b5b5ad35270f7dcf8da` (Codex 0.154.0), updating that
input's lock metadata and upstream nixpkgs input together.

The actual user-profile package is a provider chain: the workspace flake pins
`vpsfree-dev-workspace`, which calls generic `dev-workspace.lib.mkPackage` with
the vpsFree.cz commands, skills, and vpsadmin/vpsadminos cluster providers.
The remediation propagates generic revision `823a699` through organization
revision `e97d396` and workspace revision `d3b48f5`; it does not activate the
generic package directly. The configuration's direct `devWorkspace` input is
also set to `823a699`, satisfying the exact-revision deployment contract
before the now-authorized NixOS deployment.

## Non-goals, alternatives, and user decisions

- Do not bypass or disable Git hooks.
- Do not pin Overcommit merely to preserve an obsolete signature.
- Do not treat the aitherdev NixOS deployment as the workspace application
  update; the user-profile package must still transition through
  `workspace-host`.
- Do not change protocol code, public CLI/module interfaces, or lifecycle
  behavior as part of this dependency update.
- Do not archive, delete, or stop the initiative.
- Re-signing only in the initial setup step was rejected because it is exactly
  the obsolete pre-upgrade signature. Re-signing after the bundle update is the
  smallest fix at the ownership boundary.
- The user explicitly requested running the default-branch update workflow,
  updating any independent dev-session Codex version, merging every affected
  branch into its default branch, and deploying aitherdev. This authorizes the
  existing workflow push, provider/consumer integrations, package-owned
  user-profile activation, and aitherdev NixOS deployment.

## Quick verification

- Inspected failed Actions runs 34582148197, 34458612073, and 34022838287; all
  fail in `Update package dependencies` with the same signature message.
- Isolated reproduction on the base revision: 0.72.0 signature fails after the
  lock selects 0.73.0; `bundle exec overcommit --sign` then allows the commit,
  Nixfmt, and commit-message hooks to pass.
- `nix shell nixpkgs#actionlint -c actionlint
  .github/workflows/daily-update.yml`: passed.
- dev-workspace new input evaluation: Codex 0.154.0.
- vpsfree-dev-workspace and workspace nested input evaluations: Codex 0.154.0.
- Built the new Codex derivation from `cache.numtide.com`:
  `/nix/store/8vfvwkn3biviq6lmyj1r886fqcd5lkjn-codex-0.154.0`.
- Current configuration root input evaluation: Codex 0.153.4; current upstream
  llm-agents evaluation: Codex 0.154.0, proving the workflow has work to do.
- `git diff --check`: passed in all four worktrees.
- Configuration commit ran Nixfmt and commit-message hooks successfully; its
  72-column advisory is within the repository's explicit 80-column rule.
- `check-dev-workspace-deployment` passed against the configuration worktree at
  generic revision `823a699`, proving the workspace's nested runtime matches
  the host-side direct runtime pin.
- Official upstream release checks: checkout v7.0.1, cache v6.1.0, and
  install-nix-action v31.11.1; the workflow's major refs are current.

## Risk, compatibility, ownership, and consumers

Overall risk is **high** because the dependency pin supplies a persistent
Codex App Server plus managed terminal clients, and activation/rollback and
mixed generations are operationally significant even though no protocol code
changed. Every reviewer uses `gpt-5.6-sol` at `xhigh` effort. Selected lanes:
general, architecture/repetition, scope/proportionality, and
risk/compatibility.

dev-workspace owns the Codex package, App Server/browser protocol validation,
terminal client provenance, package-generation activation, and rollback. Its
public Nix module/CLI contracts do not change. vpsfree-dev-workspace owns the
organization extension catalog, and the workspace flake owns site configuration
and the user-profile deployment source. vpsfree-cz-configuration imports the
generic `nixosModules.host` at the same exact revision and separately uses its
root llm-agents input for non-workspace Codex tooling. Existing package
activation is expected to validate the browser contract against the new
package, quiesce native clients, switch App Server and terminal clients
together, preserve conversations/authorities, and retain the previous tested
generation.

Risk review established one accepted Important compatibility condition. The
candidate probe inherits the real `CODEX_HOME`, and Codex 0.154 adds nullable
columns through state migrations 0053 and 0054. The probe already advanced the
real database before activation. Codex 0.153.4 intentionally ignores future
migrations, and an isolated 0.154-create to 0.153.4-start smoke kept both App
Servers running. The user explicitly accepts the forward-only additive schema:
rollback restores binaries and services, not the earlier database schema.
Changing probe isolation is outside this pin update and could stop the probe
from validating the real user configuration. Configuration consumers may
temporarily remain on 0.153.4 during integration; no coordinated node upgrade
is required.

All review lanes are complete. General, architecture, and scope reported no
code findings; the one general advisory about stale tracking wording was
reconciled. Architecture confirmed that the four-repository provider chain and
exact host pin are correct. Risk reported only the accepted forward-only state
migration above. Full flake checks passed, all four branches were integrated,
the repaired workflow completed and published Codex 0.154.0, and both the
workspace profile and aitherdev NixOS configuration were deployed and verified.
