# Final configuration acceptance preparation

PREPARATION ONLY. No selector, probe, verifier, formatter, syntax check, build,
shell, hook or runtime command in this packet has executed. Root must accept the
committed review before releasing these gates. Required configuration argument:
`d3f831c9940425e44ff070fc2ab7b77e842edb8a`; core is fixed to reviewed/public
`c513446fb34cdc328be89acf4c8839903574cf88`. There is no default revision or mutable
worktree fallback. Root owns actual receipts, persistent roots, execution,
monitoring, disposition and the separately owned installed VM selection.

`selection.nix` and `t3.nix` require `configurationRevision`. They preserve the
accepted caller's path-valued configSrc and site26f/Ruby3.4 overlay. Assertions
bind the final pair, actual Go1.26.8/GCC15.3/nixfmt1.5/Ruby3.4.9 outputs, normal
core package equivalence, default/alias equivalence and exact site SDK/manifests/
producer/license plus frozen Ruby inputs. No SDK acquisition is needed. SDK9a
and oVS/N6g dependency content stay exact; the new bound flake.lock requires a
new site source/package/registry identity. Never substitute the old registry.

The normal CLI's already realized core identity is
`/nix/store/s8hv095smgc26a9hgpbq812c1b3jwgij-confctl-dev.drv` ->
`/nix/store/k7rpqzry6arqsnvwbpxgxqc0c1vzqgm2-confctl-dev`.
All final configuration-dependent paths remain prospective until evaluation.
`identities` exports both derivation and output for each of these finite products:

| Attribute | Gate |
| --- | --- |
| normalCLI | Exact installed corec513 package, enabled checks and normal closure |
| sitePackage, registry, fixtureRegistryTemplate | Final site package, ten-path operational source binding, private placeholder template |
| ordinary, proxy | Existing SDK9a ordinary vendor and independent file proxy, retained hashes |
| hookTools, hookGoTools, checker | Actual configured shell tools, bound module/proxy manifest and filtered checker |
| shell, aliasShell, serviceRuby | Default/Go alias identity and retained Ruby shell, including actual outputs/drvs |
| alertRecipients | Existing finite configuration alert-recipient check |
| probePython | Caller26f interpreter for the existing Python verification probes |

The identity JSON also exports immutable configuration/core sources, filtered
site source/module source, caller tools, registry/template paths and the module
manifest. `verify-installed.py` requires the exact final configuration argument
and an explicit new results directory. It compares the new build outputs to
these identities, checks three installed MIT/GPL files/modes, all ten bound
sources against immutable final configuration, executable/protocol/template
bindings, exact hook manifests and Ruby-free normal/site/tools closures.
It reads no application worktree and publishes no registry or trust state.

These are root's intended commands, not a runnable batch driver. Root wraps each
argv with its current safe receipt handling: exact environment/CWD/stdin, paired
raw streams, native status and elapsed duration, retaining failures and stopping
on nonzero status. Never invoke/import old run.py/main loggers. Use the required
fresh verification watcher for long or uncertain commands. Do not add --offline
to Nix realization/development: allow normal substitution and preserve all
operation-owned roots until root's checks finish. Do not use --no-link.

First root creates fresh owned execution/root directories under this packet and
checks that no receipts will be overwritten. No such directories were made here.
Scrub inherited CONFCTL_*, GEM_*, BUNDLE_*, GO*, CGO_ENABLED, CC and CXX for these
commands, then set GOTOOLCHAIN=local, GOENV=off and GOWORK=off as in accepted v2.
Do not inject the core Go1.26.5 tool PATH into the configuration shells.

```sh
PREP=/home/aither/workspace/ai/vpsfree.cz/work/2026-10-09-evaluate-confctl-rewrite-language/evidence/tui-restoration-v1/configuration-acceptance-preparation-v1
CONFIG_REVISION=d3f831c9940425e44ff070fc2ab7b77e842edb8a
CONFIG_REF="git+file:///home/aither/workspace/ai/vpsfree.cz/repos/vpsfree-cz-configuration.git?ref=2026-10-09-evaluate-confctl-rewrite-language-go-dependencies&rev=$CONFIG_REVISION"
RUN="$PREP/execution-v1"
```

Identity command, receipt label `identities` (stdout must be
`$RUN/identities.stdout`):

```sh
nix eval --impure --no-write-lock-file --json --file "$PREP/selection.nix" \
  --argstr configurationRevision "$CONFIG_REVISION" identities
```

Root reads NORMAL, SITE, HOOK_TOOLS, REGISTRY, CONFIG_SOURCE, CORE_SOURCE and PROBE_PYTHON
directly from that JSON's normalCLI, sitePackage, hookTools, registry,
configurationSource, coreSource and probePython fields. Persist the immutable source inputs:

```sh
nix-store --add-root "$RUN/roots/configuration-source" --indirect --realise "$CONFIG_SOURCE"
nix-store --add-root "$RUN/roots/core-source" --indirect --realise "$CORE_SOURCE"
```

Finite realization, receipt label `packages` (stdout must be
`$RUN/packages.stdout`). Retain every numbered out-link created by this command:

```sh
nix build --impure --no-write-lock-file --json --print-build-logs \
  --file "$PREP/selection.nix" --argstr configurationRevision "$CONFIG_REVISION" \
  normalCLI sitePackage registry fixtureRegistryTemplate hookTools checker \
  hookGoTools shell aliasShell serviceRuby alertRecipients ordinary proxy probePython \
  --out-link "$RUN/roots/packages"
"$PROBE_PYTHON/bin/python3" -B "$PREP/verify-installed.py" \
  --configuration-revision "$CONFIG_REVISION" --results-dir "$RUN"
```

Root checks actual selected normal/site/tool closure results, final registry
bindings and license outputs. A cache hit is valid realization; old receipt
success alone is insufficient. Any unexpected local kernel build is stopped and
investigated through root's existing guard, without cancelling foreign jobs.

Default and alias probes use the immutable final configuration source as CWD.
Help-only CLI calls must leave it untouched. The existing shellHook sets
CONFCTL_EXTENSION_ROOT to this CWD and selects the new operational registry.
Both profiles are independently retained roots even when the shell drv is equal:

```sh
nix develop --no-write-lock-file --profile "$RUN/roots/default-shell" \
  "$CONFIG_REF#default" --command bash "$PREP/shell-probe.sh" \
  "$NORMAL" "$SITE" "$HOOK_TOOLS" "$REGISTRY"
nix develop --no-write-lock-file --profile "$RUN/roots/alias-shell" \
  "$CONFIG_REF#confctl-go" --command bash "$PREP/shell-probe.sh" \
  "$NORMAL" "$SITE" "$HOOK_TOOLS" "$REGISTRY"
nix develop --no-write-lock-file --profile "$RUN/roots/service-ruby" \
  "$CONFIG_REF#service-ruby" --command bash -euc \
  'ruby --version; bundle --version; test "$BUNDLE_PATH" = "$PWD/.gems"; test "$BUNDLE_APP_CONFIG" = "$PWD/.bundle"; test "$(command -v confctl)" = "$1/bin/confctl"; confctl --help' \
  bash "$NORMAL"
```

Frozen Ruby bundle/hook fixture is separate from both source checkouts and from
the immutable source. Root creates only `$RUN/ruby-fixture/repository` and copies
these five files from CONFIG_SOURCE: Gemfile, Gemfile.lock, .overcommit.yml,
.rubocop.yml and .rubocop_todo.yml. Record their input digests from provenance.json.
This is the prior bounded hook fixture, not a configuration source snapshot.
Require no preexisting .gems/.bundle, use that repository as CWD, then:

```sh
ADOPTION_EXPECTED_CLI="$NORMAL" nix develop --no-write-lock-file \
  --profile "$RUN/roots/ruby-hook-shell" "$CONFIG_REF#service-ruby" \
  --command "$PROBE_PYTHON/bin/python3" -B "$PREP/ruby-hook-probe.py"
```

The byte-exact old probe installs the locked bundle with BUNDLE_FROZEN=true,
installs/signs/runs hooks only in its owned fixture, checks lock equality after
every command, commits a representative Nix/Ruby pair, and pushes only to its
owned local bare remote. No configuration hooks, user trust, remote publication
or application index/ref is changed. Preserve all bundle/raw hook output and
actual status/duration under new labels. A frozen install may use normal package
sources; its success is not inferred from the old operator bundle.

T3 stays deliberately offline *inside its derivation*: the byte-exact check.py
poisons ambient Go/operator caches, exercises prepared immutable tools with the
declared file proxy, trusts/installs/commits in a derivation-local fixture,
verifies partially staged source preservation, rejects a changed manifest with
its exact diagnostic and restores its own hooks. Outer realization uses normal
substitutes; there is no obsolete outer --offline flag:

```sh
nix build --impure --no-write-lock-file --json --print-build-logs \
  --file "$PREP/t3.nix" --argstr configurationRevision "$CONFIG_REVISION" \
  --out-link "$RUN/roots/t3"
```

Root records successful identity/package/verifier/default/alias/service-Ruby/
frozen-Ruby/T3 receipts and failures separately. No claim follows about the
26-case installed VM, hosted architectures, live API/fleet use, publication or
integration. Those gates and the existing installed template remain root-owned.
Do not transplant the394 source/registry or repin/reacquire SDK9a. Session OPEN;
NO MIGRATIONS.

Changes from accepted v2 are recorded in per-file `.diff` and provenance.json:
check.py and ruby-hook-probe.py are exact copies; Nix selectors require the final
revision and bind c513/caller/content; verifier replaces stale394/9a/worktree
lookups with required final identity/results and immutable source; shell probe
adds exact selected executable/registry comparisons. No old run.py was copied.
This packet has no execution or syntax/format acceptance yet, by release scope.

https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
