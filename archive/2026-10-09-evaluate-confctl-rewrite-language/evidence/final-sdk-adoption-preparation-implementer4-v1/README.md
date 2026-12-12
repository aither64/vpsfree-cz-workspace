# Final configuration adoption: preparation for root release

**Prepared, not adopted.** Canonical core `confctl-final`, branch
`2026-10-09-evaluate-confctl-rewrite-language-go`, is reported at
`b8a8f4bc8c0e156f284e0009c460270cd5247ceb`, tree
`120640d7280b1509345d55f80b65255fe3ee9456`, 18 commits. Whole-branch review is
active, not accepted publication. No new public SDK version/checksum or final
configuration/package identity is assigned here. Every command below is future
DATA, gated on root's separate implementation release after review/publication.

Read design: `delivery-reset-design.md`, **Configuration feature adoption —
startable imp4 handoff**, **T3: offline Go dependencies — imp5/imp4 contract** and
**Exact SDK retention, recovery and checks**. The existing API is sufficient;
no new architect decision is needed for this sequence. A concrete SDK/API
incompatibility or changed state/module interface would require referral before
changing that contract. Root must supply the actual published core head, resolved
SDK handoff and any branch-isolation choice; no new approval is inferred here.

## Retained candidate and ownership

Configuration worktree is
`worktrees/2026-10-09-evaluate-confctl-rewrite-language/vpsfree-cz-configuration`,
HEAD/published history `0c557149fd4e6e653cd876b16382559efbb548e4`. Static inspection
shows exactly the same three unstaged paths, totaling 105 additions/21 deletions:

| Path | Prepared behavior to reuse |
| --- | --- |
| `flake.nix` | Normal confctl package; caller-pkgs tools shell; retained shellHook plus operational registry/live physical root; default/confctl-go alias; explicit service-ruby lane; extensions hookGoModules binding |
| `extensions/default.nix` | Same filtered source for site package/registry; moduleSource; separate proxyVendor goModules output |
| `extensions/internal/site/protocol_test.go` | Actual public-SDK runtime.prepare consumer test for switch/test, origin selection/options, carried exclusion and preserved unselected state |

Imp4 later owns the authorized flake/extension dependency edits and focused
site checks. Root owns isolation, exact publication/pin handoff, normal commits,
prose, publication and review coordination. Imp0 owns the existing installed
CLI/site consumer and immutable pair selection. Imp5's packaged hook wrappers
are reused; no shared hook migration or new checker. Do not reset/rebase published
0c history or overwrite the retained dirty candidates.

## Ordered release sequence

1. **Root finishes core review and publishes the reviewed feature head.** Keep
   the original public branch `2026-10-09-evaluate-confctl-rewrite-language`
   and its SDK719 ancestry unchanged, plus the existing exact SDK ref. Do not
   retag or repin old consumers. The reconstructed head above is not a guessed
   SDK version. Follow ordinary fetch/publication rules; any source correction
   changes the final handoff.

2. **Resolve the public module, then release dependency edits.** With declared
   configuration Go and root's selected fresh module control/cache, query the
   actual published head through the ordinary public proxy/checksum database:

   ```sh
   GOPROXY=https://proxy.golang.org GOSUMDB=sum.golang.org GOTOOLCHAIN=local \
     "$CONFIG_GO" list -m -json "github.com/vpsfreecz/confctl@$PUBLISHED_CORE_HEAD"
   GOPROXY=https://proxy.golang.org GOSUMDB=sum.golang.org GOTOOLCHAIN=local \
     "$CONFIG_GO" mod download -json "github.com/vpsfreecz/confctl@$SDK_VERSION"
   ```

   `PUBLISHED_CORE_HEAD`, `SDK_VERSION` and `CONFIG_GO` are unresolved handoff
   values, not assignments. Record the canonical returned Version, Sum,
   GoModSum and origin when provided, binding resolution to the published
   revision. A missing public module or a different revision is not completion.
   Do not construct a pseudo-version from a timestamp/short SHA, reuse the719
   checksum, use local replace/internal-core, or fall back to an operator cache
   as evidence. Git reachability and public module resolution are separate facts.

3. **Apply one final direct input/SDK update in the released configuration.**
   `confctl` is a direct input, not a channel role. The channels remain unchanged.
   Use root's explicitly selected bootstrap packaged CLI, outside any stale site
   registry environment:

   ```sh
   env -u CONFCTL_EXTENSION_REGISTRY -u CONFCTL_EXTENSION_ROOT \
     "$PIN_CONFCTL" inputs set confctl "$PUBLISHED_CORE_HEAD"
   # From extensions, after the public identity/checksum handoff:
   "$CONFIG_GO" get "github.com/vpsfreecz/confctl@$SDK_VERSION"
   ```

   Use the same selected public module environment for `get`; inspect the actual
   go.mod/go.sum diff and perform dependency cleanup only if necessary. Preserve
   the module path and supported protocol. No manual lock edit, broad input
   update or unrelated channel refresh. Only root uses --commit and owns normal
   hook signing/commit serialization. Keep generated pin messages/changelog and
   isolate pin updates from functional commits under configuration rules.

4. **Compute both hashes from the same final SDK-pinned manifests.** Do not reuse
   either old719 hash. In a root-owned expression importing the prepared
   `extensions/default.nix` with the configuration's unchanged caller `devPkgs`,
   request only the dependency outputs for hash discovery:

   ```nix
   vendorCandidate = (site.package.overrideAttrs (_: {
     vendorHash = pkgs.lib.fakeHash;
   })).goModules;
   proxyCandidate = (site.package.overrideAttrs (_: {
     proxyVendor = true;
     vendorHash = pkgs.lib.fakeHash;
   })).goModules;
   ```

   Root's fresh watcher builds each explicitly selected attribute separately;
   the expected fakeHash mismatch/native1 is hash discovery, not package/test
   success. Imp4 later records the actual vendor hash in the application binding
   and actual separate proxy hash in its existing override. Realize the corrected
   dependencies under root's selection; never equate discovery with realization.
   No new public hash parameter or hand-built proxy/cache is needed.

5. **Finish the same candidate, then run owning quicks/normal commit/review.**
   Keep the raw confctlGo/prototype until the replacement works, as the accepted
   design requires. Once demonstrated, remove its input/import/prototype output
   and obsolete lock node through the normal generated-lock route; the exact
   `inputs set confctl "$PUBLISHED_CORE_HEAD"` route can regenerate the selected
   lock after that source removal without selecting another revision. Inspect
   pruning/transitive diff. Root retains one final logical pin stream and selects
   any affected follow-up review/checks; no intermediate dependency publication.
   Preserve mkConfctlOutputs, impureEval, channels, registry IDs/handlers and
   bound-source list. Handler changes require an actual SDK compatibility failure.

   Known focused commands, after release, from `extensions` are
   `go test ./... -count=1` and `go vet ./...`; use the declared config compiler,
   normal formatting/whitespace and active hooks. Root arranges ordinary commits
   and independent committed-deliverable review before long installed checks.
   Do not run the obsolete prototype checks or a fleet/host build to fill a gap.

6. **Build/select the final coherent pair and run existing finite acceptance.**
   After all bound-file changes, regenerate package and operational registry
   together from the same filtered source. For root's watcher the normal package
   requests are `nix build --no-write-lock-file --no-link --json .#confctl
   .#vpsfree-confctl-ext .#confctl-extension-registry`; shell checks use both
   `nix develop --no-write-lock-file` and `nix develop --no-write-lock-file
   .#confctl-go`. Select narrowly; do not build all configuration checks/hosts.
   Record actual immutable source/package/registry/module-proxy/tools paths only
   after evaluation/realization, root them through installed acceptance and send
   imp0 the coherent source/registry/executable set. The empty-binding template
   is never operational authority.

## Compiler, shell and output consumers

The configuration's existing caller Nixpkgs receipt is source `1ffpr0y...`,
declared Go1.26.8 (`h3rc4y3...`), Ruby3.4 overlay. Later evaluate/confirm that same
locked caller package set; do not silently substitute the core's Go1.26.5 or set
CGO/compiler workarounds. Core `self.packages.SYSTEM.confctl` supplies the normal
packaged CLI; `mkConfigDevShell { pkgs = devPkgs; mode = "tools"; ...; }` supplies
the caller's Go/Nixfmt/Git and hook tools. The prepared `.overrideAttrs` retains
the complete upstream shellHook, exports the generated operational registry and
sets `CONFCTL_EXTENSION_ROOT` to shell-entry `pwd -P`. Run the CLI in that matching
root. Default/confctl-go select the same shell; service-ruby retains explicit
Ruby3.4/Bundler/bundix/bundler-audit without automatic bootstrap or service edits.

Application **vendorHash** feeds normal `buildGoModule` compilation/checkPhase
(`go test ./...`, `go vet ./...`). Separate **proxyVendor goModules hash/output**
feeds the existing hookGoModules entry `{directory="extensions";
source=site.moduleSource; proxy=site.goModuleProxy;}`. The immutable hook manifest
binds go.mod/go.sum presence/bytes, file proxy and compiler through ToolSet.Gofmt;
SDK changes require rebuilding that bundle and explicit retrust. Hooks preflight
the detached snapshot, use readonly/file-only module resolution/private caches
and never download or consume the operator cache. Shell entry does not grant trust.

## Finite acceptance and evidence disposition

Reuse `internal/core/{extension_registry_test,site_conformance_test}.go`,
`tests/delivery/installed_driver.rb` and the actual T3 hook lane. No new harness.
Root/imp0 select these existing cases with final dependencies:

| Cell | Required observation |
| --- | --- |
| Normal CLI/shell/registry | Final help/docs and site commands; matching copied root passes; stale bound bytes refuse; actual rebuilt source/package/registry restores use |
| Deploy preparation | Actual default switch and nondefault test, original names/options including false/empty/default values, then fresh metadata before fake copy/build effects |
| Site state/protocol | Ordered non-carried rediscover; manual/deploy filtering, decline, unselected kernels.json preservation and partial failure through existing fake-service/FD3/4 cases |
| Package/hooks | Changed package/registry/shell with declared inputs; standalone disposable Git hook prepare/review/stage/trust/install, real extension edit/partial staging, stale manifest refusal and restore |

For installed selection retain the old719 row unchanged and provide its existing
`rebuiltSource`, `rebuiltPackage`, `rebuiltRegistry` fields with the final pair;
also add a `final-sdk` row whose ordinary source/package/registry fields are that
same final pair. This uses the fixture's existing optional-field contract:
rebuilt-pair coverage is enabled, and normal deploy/state flows exercise the new
pair as well as old719. Merely supplying rebuilt fields would leave ordinary
site flows testing only old719. Preserve explicit Nix dependency contexts and
realization; no string-only/eval-only output is an installed input.

Reuse actual hook acceptance `evidence/delivery-current719-installed-v4.json` and
its retained `confctl-tooling-current719-v4/{check.nix,check.py}` members in
`evidence/tmp-cleanup-2026-10-15/retained-temporary-evidence.tar.gz`, adapting only
the released immutable module/proxy/tool inputs. Root/imp5 retain ownership of
that selected runner. Preserve proxy derivation context, empty/private caches,
real staged commits/partial staging, stale manifest refusal and normal restore.
Do not install/trust in this shared linked worktree. Existing Overcommit hooks
remain active for owning commits; no hook bypass/migration is selected.

Current evidence `delivery-public-signal-installed-result-v2.json` records the
separate reviewed app1ee/fixture421 run: 23 succeeded, one expected rebuilt-pair
skip, zero failed; VM status0/512.926s. It does not claim final reconstructed-core
execution, new-SDK compatibility or the skipped rebuilt-pair result. Old719
source4saaigl/package m734477/registry k9bs4x were recovered exactly and rooted
by root with historical hashes matched; retain that old set and public SDK719
history. Do not relabel it as final adoption or repin it. Existing platform
results may be reused only where root's normal source/dependency scope permits;
changed final outputs need their own selected checks, not an ARM runtime claim
from package evaluation/build.

Root's prose pass updates README/extension usage from prototype to normal CLI,
documents the explicit service-Ruby lane and stale-source rebuild/re-entry,
corrects the absent configuration shell.nix claim and adds moduleSource/proxy
exposure to the extension output description. Rollback selects the previous
reviewed input/SDK/package/shell with its matching registry; it does not undo
completed site-state writes. No schema/production/shared-hook/default-branch
integration or session-lifecycle action follows from adoption checks.

Preparation identity: current native0 `07d326` matched the bound slug; both
DEV_SESSION variables absent `9f62f9`; native roster `4e9aca` retained imp4
Sol/xhigh/implementation/workspace_write. No overrides/delegation. Only this note
was authored; no source/index/ref/pin/vendor/SDK edits, module network,
Nixeval/build/runtime/checks, /tmp roots or source copies. Session remains open.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/)
