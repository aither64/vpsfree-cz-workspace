# First final site unit: SOURCE_READY

Owned source/index is frozen in registered `vpsfree-cz-configuration-final`,
branch `2026-10-09-evaluate-confctl-rewrite-language-go`, HEAD
`130c22480fab70ac9b0d175df875d01f2c03d696`. Root's c480db4 seed remains the
ten staged paths; the four owned paths below are updated and staged. No commit,
sign/amend/ref/push, flake or lock change was made. Root-owned README seed prose
and handlers were left unchanged. Original0c/its three dirty files and old719
store inputs were not modified.

| Owned path | Final source change |
| --- | --- |
| `extensions/go.mod` | Actual public SDK `v1.0.1-0.20261015170350-b8a8f4bc8c0e`, go1.23 retained, no replace |
| `extensions/go.sum` | Exactly the final SDK module and go.mod checksums; obsolete719 entries removed by ordinary offline `go mod tidy` |
| `extensions/default.nix` | Retained moduleSource/proxyVendor goModuleProxy wiring; both dependency hashes deliberately `pkgs.lib.fakeHash`, awaiting root's actual computations |
| `extensions/internal/site/protocol_test.go` | Exact retained53-line `TestRuntimePrepareAdoptionActionAndOriginSelection`, including its explanatory comment, added once |

**Not commit-ready until root replaces both fakeHash markers.** They are explicit
discovery state, not guessed/reused719 hashes. Root owns the first coherent
site-introduction commit after computed hashes, ordinary hooks and its prose
pass. The direct core pin and final shell/registry composition are separate later
units; no raw confctlGo/prototype input enters this branch. Preserve master's
alert-recipient check, all other checks/channels and lock.

## Actual module and quick evidence

Public SDK Origin is exact `b8a8f4bc8c0e156f284e0009c460270cd5247ceb`;
Sum `h1:pJe9X9RnmfmpQsJEyAHXRKGlt1dvSzUQyYUH/fHQPgU=`,
GoModSum `h1:7DPDEtyyh6HeQ/0d+/xnIxjWXKqW5TSsdVl1I6hwGis=`.
Root's actual get/download matched that handoff, using ordinary public
`https://proxy.golang.org`/`sum.golang.org`, declared Go and this unit's fresh
cache. No local replace, operator cache or private proxy was used.

Selected caller is current stable `a033e66ab94a6bedf2c3d58d93a36319d3cbbbaf`,
source `/nix/store/mcw86k11xl4bnd6mhb7b93l34kxr13lz-source`, x86_64-linux with
Ruby3.4 overlay; actual compiler Go1.26.8
`/nix/store/h3rc4y3szd0391wryw9hslrijdvni030-go-1.26.8`, GCC wrapper15.3.0
`/nix/store/dy6j7267wrgjlr2z748sbx83zj16vs3c-gcc-wrapper-15.3.0`.
This supersedes the old1ffpr assumption; no core-compiler or CGO override.

Compact paired streams/statuses are beside this note:

| Receipt | Actual result |
| --- | --- |
| `go-get.*` | Imp4 sandbox native1/.019s: DNS socket operation not permitted while reading oldseed719.mod; no manifest edit |
| `root-go-get.*`, `root-module-download.*` | Root network-capable normal commands native0/1.370s and0/.017s; final public facts matched |
| `go-tidy.*` | Offline native0/.760s, stale old sums removed |
| `site-test.*` | `go test -mod=readonly ./... -count=1`, native0/12.223s total, actual site package0.610s |
| `site-vet.*` | `go vet -mod=readonly ./...`, native0/3.276s |
| `gofmt.*` | Declared Go gofmt -l, native0, empty output |
| `nixfmt.*` then `nixfmt-v2.*` | Initial1 only unformatted discovery evidence expression; formatted that file, final0/.036s for expression and owned default.nix |
| `whitespace.*` | `git diff --check HEAD -- extensions`, native0 |

Test/vet used the same newly publicly acquired task module cache offline,
GOTOOLCHAIN=local, GOENV/GOWORK off and declared Go/CC PATH. This is owning source
verification, not T3 hook dependency provision or installed adoption acceptance.
Disposable caches are removed after checks; their historical paths remain in
the original receipts. No /tmp roots or raw source snapshots were created.

## Root's separate dependency discovery commands

`dependency-discovery.nix` imports the exact current130c caller with its existing
overlay and current final worktree's producer. It asserts caller revision/Go and
final SDK requirement. Both selected outputs are **only goModules dependencies**;
the expression does not build the application. It has been Nixfmt syntax/format
checked, not evaluated or realized here. Root selects a fresh watcher for:

```sh
nix build --impure --no-link --json --print-build-logs \
  --file evidence/final-sdk-site-implementer4-v1/dependency-discovery.nix vendor
```

```sh
nix build --impure --no-link --json --print-build-logs \
  --file evidence/final-sdk-site-implementer4-v1/dependency-discovery.nix proxy
```

Each fakeHash mismatch/native1 is expected hash discovery, not a passing build.
Record each actual returned hash separately. Replace the application's fakeHash
with the vendored-content hash and the existing proxy override's fakeHash with
the file-proxy hash, then stage those final source bytes and realize corrected
outputs under root's selection. Do not use vendor hash for proxy or infer output
identities. The proxy output is obtained through the same package override;
there is no public hash-override parameter or new cache framework.

Root owns corrected-hash Nix/package checks, normal hooks/commit, independent
review and long watcher checks. Its supplied Ruby/Bundler/GEM_HOME/GEM_PATH/
BUNDLE_PATH/BUNDLE_GEMFILE/BUNDLE_FROZEN controls remain the normal hook lane;
imp4 did not sign/install/alter hooks.

## Technical prose/composition handoff and remaining gates

- The producer still exposes package/registry/fixtureRegistryTemplate, plus
  moduleSource and goModuleProxy. The proxy consumes the exact SDK manifests
  from the same finite filtered source; application and proxy hashes are distinct.
- Later composition uses caller `devPkgs` with tools-mode mkConfigDevShell,
  extra site package, the existing extensions hookGoModules entry and retained
  upstream shellHook. Normal confctl/default/confctl-go select the published CLI;
  export operational registry and live shell-entry `pwd -P`. Explicit
  service-ruby retains existing Ruby tasks without normal-shell bootstrap.
- Keep registry IDs, three handlers and ten bound-source paths unchanged.
  Build the operational registry after final flake/lock/bound-test/hash changes.
  A changed bound checkout needs matching package/registry and shell re-entry;
  the empty-binding fixture template never grants operational authority.
- Root's prose should describe normal CLI instead of the old prototype and
  explain explicit moduleSource/proxy exposure, dependency rebuild/retrust and
  rollback. No README prose was edited by imp4. Rollback uses retained0c/719
  source/package/registry explicitly, without downgrading current fleet channels
  or undoing completed kernels.json/netboot state writes.
- After the separate direct pin/composition, root selects the inherited
  `checks.x86_64-linux.alert-recipients` consumer and normal package/site/registry/
  shell checks. Imp0 reuses existing installed site tests with unchanged old719
  plus actual final/rebuilt pair, deploy switch/test, rediscover/runtime partial
  state, stale-source refusal and standalone disposable T3 hook trust/partial
  staging/stale-manifest/restore. These remain unrun for this unit.

Session current native0 `6c7be4`, DEV_SESSION pair absent `af04c6`, native live
roster67 `444361` retained imp4 Sol/xhigh/implementation/workspace_write. Full
current base/caller/adoption design was read. No overrides/delegation, source
contract deviation, host/fleet/channel action or lifecycle action. Root owns
shared state/portal integration; session remains open.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/)
