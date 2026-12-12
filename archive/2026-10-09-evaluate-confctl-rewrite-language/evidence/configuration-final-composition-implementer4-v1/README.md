# Final normal configuration composition: SOURCE_READY

Owned `flake.nix` is staged and frozen at configuration HEAD
`537701dcc84105b99e27357533381a3e79940b8e` on the registered final `-go` branch.
The owning diff is **53 additions/8 deletions**, two bounded blocks. No other
application file was edited or staged by imp4. Root's concurrent README.md and
extensions/README.md prose remains unstaged and untouched by imp4. No commit,
sign/ref/push, lock/input/channel/SDK/hash/handler, host or lifecycle action.

The source scope proof reverses only the added composition bindings and replaced
shell-output block and restores HEAD's flake **exactly**. Thus all inputs,
channels, mkConfctlOutputs, impureEval and all checks including alert-recipients
are preserved byte for byte; flake.lock also equals HEAD. No old whole flake/lock
was transplanted, and the old0c worktree/three dirty paths and old719 roots were
not modified. See `scope-proof.json` and `source-ready.json` for source/index facts.

## Final source interfaces

| Output | Selected behavior |
| --- | --- |
| `packages.x86_64-linux.confctl` | Normal published core package, exact pinned b8 input |
| `packages.x86_64-linux.vpsfree-confctl-ext` | Current configuration producer with caller devPkgs |
| `packages.x86_64-linux.confctl-extension-registry` | Same producer's operational ten-source binding |
| `devShells.x86_64-linux.default` and `.confctl-go` | Same configDevShell derivation: tools-mode mkConfigDevShell, caller devPkgs, extra site package and extensions hookGoModules declaration |
| `devShells.x86_64-linux.service-ruby` | Explicit normal CLI plus Ruby3.4, Bundler, bundix, bundler-audit, Git/Nix/OpenSSH/Nixfmt; checkout-local BUNDLE_PATH/BUNDLE_APP_CONFIG, no automatic install/bootstrap |

`fixtureRegistryTemplate` remains available from the existing producer for
explicit private fixtures. It is intentionally not exposed as an operational
flake package: there is no consumer requiring a new public empty-binding output.
No confctlGo input or prototype package exists on this final branch.

The Go shell preserves the **entire** upstream shellHook via overrideAttrs,
sets the derivation environment's CONFCTL_EXTENSION_REGISTRY to the operational
registry and appends `CONFCTL_EXTENSION_ROOT=$(pwd -P)` at entry. It retains
upstream CONFCTL_SRC/MANPATH/PS1. Ruby service tools are absent from the added Go
extraPackages; the normal API itself remains the upstream package/tool composition.

The hook declaration is exactly directory `extensions`, source
`siteExtensions.moduleSource`, proxy `siteExtensions.goModuleProxy`. It uses the
current a033 caller's Go1.26.8, Git, Lefthook, Nixfmt and CC, while the normal CLI
and lower checker use the published core's package outputs. No compiler/CGO
override or operator cache. The committed vendor/proxy hashes are unchanged.

## Actual quick checks and ownership qualification

- Nixfmt1.5.0 `--check flake.nix`: native0/.050s.
- Installed `nix-instantiate --parse flake.nix`: native0/.077s; parsed-expression
  stdout deliberately discarded, avoiding a redundant source snapshot. This is
  syntax parsing, not flake evaluation, dependency realization or runtime proof.
- `git diff --check HEAD -- flake.nix`: native0/.012s.
- Selection DATA `selectors.nix` was formatted and passed Nixfmt; it was not
  evaluated or built. No uncertain package/shell/integration checks were run.

The first final-freeze assertion incorrectly required the **whole** worktree to
have no unstaged changes after root began its allowed prose pass. That assertion
failed; owned flake/index checks had passed. `freeze-first-qualification.json`
records it honestly. The corrected freeze checks only imp4's owned flake and
staged path set, and records/preserves both root-owned prose paths. No source
correction, check replay or unrelated cleanup followed.

## Root selections after ordinary commit and committed review

From the final configuration worktree, normal requests are:

```sh
nix build --no-write-lock-file --no-link --json \
  .#confctl .#vpsfree-confctl-ext .#confctl-extension-registry
nix build --no-write-lock-file --no-link --json \
  .#checks.x86_64-linux.alert-recipients
```

The alert-recipients check is a real changed-core Nix-library/metadata consumer,
not a host-system build. Do not broaden this into all checks/fleet outputs.

From tracking, `selectors.nix` supplies one bounded selection of the actual
configuration outputs, site source/proxy and **the exact dev-tools derivation in
the composed shell's nativeBuildInputs**, without reconstructing another toolset:

```sh
nix eval --impure --json \
  --file evidence/configuration-final-composition-implementer4-v1/selectors.nix \
  --apply 'selection: selection.identities'
nix build --impure --no-link --json \
  --file evidence/configuration-final-composition-implementer4-v1/selectors.nix \
  hookTools proxy shell serviceRuby
```

The selector asserts exact b8 core/current a033 caller, shell alias equality and
agreement between the directly nominated producer and flake package/registry.
It returns actual sourceRoot/moduleSource, package/registry/proxy/tools, hook
manifest and affected derivation identities. No new output path is guessed.
Root selects a fresh watcher for this evaluation/build and subsequent runtime.
Bind any eventual published candidate to its exact committed source as usual.

After selected realization, check both aliases from the matching final root:

```sh
nix develop --no-write-lock-file --command bash -c \
  'command -v confctl; command -v vpsfree-confctl-ext; command -v confctl-hooks; go version; printf "%s\n" "$CONFCTL_EXTENSION_REGISTRY" "$CONFCTL_EXTENSION_ROOT"; confctl --help'
nix develop --no-write-lock-file .#confctl-go --command bash -c \
  'command -v confctl; command -v vpsfree-confctl-ext; command -v confctl-hooks; go version; printf "%s\n" "$CONFCTL_EXTENSION_REGISTRY" "$CONFCTL_EXTENSION_ROOT"; confctl --help'
nix develop --no-write-lock-file .#service-ruby --command ruby --version
```

Expect normal packaged CLI/site/tools, the actual operational registry, physical
shell-entry root, caller Go1.26.8 and explicit service Ruby3.4.9. These commands
are future DATA, not checks already performed. Shell entry grants no hook trust.

For **T3**, reuse the existing actual-module driver from archived
`confctl-tooling-current719-v4/check.py` in
`evidence/tmp-cleanup-2026-10-15/retained-temporary-evidence.tar.gz` and its existing
Nix wrapper pattern. Replace its old tooling/configuration bindings with this
selection's `hookTools`, `identities.moduleSource` and `proxy` derivations/context;
remove obsolete719 identity assertions in favor of actual final SDK/manifests.
The existing driver consumes exactly CONFCTL_HOOK_TOOLS (bundle bin/confctl-hooks),
CONFCTL_HOOK_MODULE_SOURCE and CONFCTL_HOOK_PROXY. Keep Nix dependency contexts;
do not pass a bare unbound store-string proxy. It already uses a standalone
disposable Git repository, poisoned operator module environment, actual staged
commits/partial staging, stale-manifest refusal and restore. No new harness or
shared linked-worktree installation is needed. Root owns selecting/adapting that
existing runtime wrapper after committed review; no such execution occurred here.

## Technical facts for root's two README passes and acceptance

Use `nix develop`/`.#confctl-go` as aliases and `nix build .#confctl` for the normal
CLI. Remove obsolete prototype/opt-in/Ruby-bootstrap wording; there is no
configuration shell.nix shim to advertise. Document explicit service-ruby and
ordinary Bundler installation there, rather than doing bootstrap in the Go shell.
Document package/registry/source correspondence, moduleSource/proxy consumers,
re-entry after a bound source change and normal explicit hook retrust after a
manifest/compiler/proxy/tool binding change. No shared-hook migration is implied.

Regenerate the final operational registry after this bound flake change and
match it to its finite source, not the earlier introduction output. Root/imp0
then run existing old719 plus final/rebuilt-site matching/stale-source, deploy
switch/test and netboot/runtime state acceptance with fake later effects.
Rollback selects the retained old0c/719 source/executable/matching registry; it
does not change current fleet channels or undo already written site state.
Normal hooks/commit, whole-branch review, publication, affected builds/T3/shell/
installed checks remain root-owned; this is source readiness, not adoption acceptance.

Identity: current native0 `79f066`, both DEV_SESSION variables absent `a0c346`,
roster67 `2e1e94` retained imp4 Sol/xhigh/implementation/workspace_write. Current
repository guidance and approved base/caller/composition design were read. No
overrides/delegation, temporary roots/raw snapshots, host or lifecycle action.
Root owns shared state/portal updates; session stays open.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/)
