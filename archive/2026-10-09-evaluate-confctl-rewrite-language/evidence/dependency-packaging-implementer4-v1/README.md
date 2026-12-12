# Dependency packaging: first staged checkpoint

Owner imp4, registered `confctl-dependencies`, branch
`2026-10-09-evaluate-confctl-rewrite-language-go-dependencies`, base/current HEAD
`b8a8f4bc8c0e156f284e0009c460270cd5247ceb`. This checkpoint is uncommitted.
UI/terminal sources/tests/pager notice belong to imp0; generator/client and
gen-data sources belong to imp2. Their concurrent changes are preserved. No
accepted b8/config375/old0c worktree/ref, flake.lock or channel was changed.

The maintained-dependency design and current design.md were read. The root
module minimum is **Go1.26.0, including SDK consumers**; current selected builder
is Go1.26.5, with GOTOOLCHAIN=local. Downstream adoption needs a newly published
core/SDK and matching dependency outputs; existing b8/config375 acceptance is
not acceptance of this follow-up. Rollback uses those retained releases and
matching source/registry. There is no persisted-state migration.

## Current module handoff

`go.mod`/`go.sum` are owned only by imp4 and staged for imp0's source work. Public
Go get/download confirmed the exact approved graph; `go-graph.stdout` records
the actual complete module JSON and `module-licenses.json` records version,
module/checksum and retained license identities.

| Module | Version |
| --- | --- |
| golang.org/x/term | v0.47.0 |
| golang.org/x/sys | v0.49.0 |
| github.com/charmbracelet/x/ansi | v0.11.9 |
| github.com/bits-and-blooms/bitset | v1.24.6 |
| github.com/clipperhouse/displaywidth | v0.11.0 |
| github.com/clipperhouse/uax29/v2 | v2.7.0 |
| github.com/lucasb-eyer/go-colorful | v1.4.1 |
| github.com/mattn/go-runewidth | v0.0.27 |

The direct requirements are term/sys/ansi. Bitset is reached by ANSI's declared
module graph even though Go get does not add it as an explicit root require.
No incidental transitive version upgrade or TUI framework was selected. Do not
tidy this shared manifest from another owner while imports are being assembled.
Imp4 will reconcile the final manifests after the actual published regenerated
vpsAdmin client version arrives. **No vpsAdmin client is pinned yet**, and no old
pin or invented pseudo-version is an interim dependency.

Actual public acquisition used
`/nix/store/403r87cdqmfbzz9vignz8mdycivk99ls-go-1.26.5/bin/go`, public
`https://proxy.golang.org` and `sum.golang.org`, GOENV/GOWORK off,
GOTOOLCHAIN=local, empty private/no-proxy exemptions and task-owned caches.
Native Go get0/1.189s, download all0/.518s and module list0/.019s. No operator or
other-session cache was used. Full paired command streams/statuses are retained.

**Keep `.work-cache/modules` until root explicitly releases it or transfers
immutable materialization.** Root authorized imp0 to read this same cache for
offline owning quicks. No concurrent cleanup is allowed. Other task caches also
remain under this one evidence root; no /tmp root or raw source snapshot was
created. Retained license copies are intentional source distribution, not a
scratch source copy.

## Nix and notice implementation

- `nix/go-dependency-hashes.nix` owns exactly two currently explicit
  `lib.fakeHash` markers: ordinary vendored content and separate file proxy.
  No actual hash is guessed. Do not commit this checkpoint with those markers.
- `nix/package.nix` and `nix/docgen-tool.nix` use the same ordinary hash against
  the same clean root source. Their existing program/check phases remain intact.
  `nix/go-module-proxy.nix` obtains the root package's ordinary buildGoModule
  override with `proxyVendor = true` and the **separate** proxy hash, selecting
  only its goModules output.
- `flake.nix` replaces root hook proxy=null with that immutable proxy dependency.
  The existing directory `.` / self.outPath source descriptor is retained.
  Hook manifest/trust schema, preflight, private caches, telemetry, readonly
  checks and file-only resolution are unchanged. No online hook fallback.
- All four helper filters include the real root go.sum alongside go.mod; the
  checker already did. Their source sets remain small; no trimmed/synthetic
  module or local replacement is authored.
- Five stdlib-only package owners retain vendorHash=null and set proxyVendor=true
  to use module mode, avoiding buildGoModule's otherwise automatic `-mod=vendor`.
  With null hash no proxy derivation is created, and the existing builder keeps
  GOPROXY/GOSUMDB off. The non-vendor default is readonly module mode for this
  Go directive. The actual source dependency check below verifies no external
  imports for these command/check/test subsets.
- `licenses/go/` retains all eight actual upstream LICENSE files verbatim plus
  a version/path notice. CLI and docgen install that directory into their own
  share/doc notice trees; vendor distribution retains upstream notices too.
  Existing copied-code notices, including imp0's surviving pager notice, remain
  separately owned/intact. Add the new client's actual licensed material only
  when that approved published client is selected.

## Actual bounded source checks

All checks use declared Go1.26.5/Nixfmt1.4.0 or installed Nix syntax parsing.
No product build, application/test invocation, hook/sign/commit/ref/push or long
integration check was run by imp4.

- `stdlib-imports.json`: go list -mod=readonly -deps -test -json across carrier,
  rollback, netboot builder, kexec and checker command/private packages; native0/
  1.220s, 235 packages including test variants, **zero external imports**, fresh
  empty task module cache and GOPROXY/GOSUMDB off. It reads full current root
  manifests and current actual source; there is no copied/trimmed source tree.
- `old-vendor-mode.*`: expected native1/.016s inconsistency diagnostic for the
  previous -mod=vendor mode against the newly dependent full root go.mod. This
  is a source probe explaining the module-mode choice, not a passing build or
  a historical failure reclassified as success.
- `nixfmt.*`: declared formatter accepted all ten changed/new owning Nix files
  plus the evidence selector, native0/.112s. `nix-parse.json` records native0 for
  the same eleven explicit files. Parsed-expression stdout was discarded, not
  saved as a source copy. Parsing does not realize dependencies.
- `whitespace.*`: owning module/flake/Nix/license whitespace native0/.012s.
- Eight license file copies match the actual downloaded module LICENSE bytes;
  the graph matches approved module versions exactly. No product runtime claim.

## Root's finite dependency selections

`dependency-selectors.nix` is unexecuted DATA except Nixfmt/syntax parsing. It
imports exact b8's locked caller and the one assigned current worktree, asserts
the selected core Go1.26.5 and root1.26.0/three versions, and provides these
dependency-only attributes:

```sh
nix build --impure --no-link --json --print-build-logs \
  --file evidence/dependency-packaging-implementer4-v1/dependency-selectors.nix \
  ordinaryFake
nix build --impure --no-link --json --print-build-logs \
  --file evidence/dependency-packaging-implementer4-v1/dependency-selectors.nix \
  proxyFake
```

Each intentional fakeHash mismatch/native1 is hash discovery, not packagepass.
Root chooses timing: the final generated-client requirement/imports will alter
the final stream. Final hashes must bind those completed manifests and sources;
do not accept an earlier eight-module discovery as the final client hash.
After actual hashes replace the two markers:

```sh
nix build --impure --no-link --json --print-build-logs \
  --file evidence/dependency-packaging-implementer4-v1/dependency-selectors.nix \
  ordinary proxy docgenOrdinary
```

This selects dependencies only and verifies that the normal CLI/docgen share
ordinary vendored contents. `identities` supplies source/manifests/compiler/
dependency-derivation facts for root's selected evaluation. Later reviewed
product selections are `package`, `docgen`, `checker`, `helpers.carrier`,
`helpers.rollback`, `helpers.builder`, `helpers.kexec`; these reuse existing
fixture bindings and do not invoke helpers. The optional selector system argument
can use aarch64-linux under root's supported native watcher/CI policy, with the
same Go version assertion. No target build or ARM execution is claimed here.

## Remaining ownership/gates

Await actual reviewed/published generated-client version and explicit license
grant. Imp4 then acquires that real module, adds its manifest/sums/license in
this **same uncommitted stream**, tidies after all imports exist and refreshes
the graph/ordinary/proxy materialization. Root owns uncertain realization,
ordinary hooks/coherent commits, affected and whole-branch review, native
package/docs/helper/closure tests and T3 actual offline proxy/preflight/refusal/
retrust checks. No commit-ready/final dependency acceptance is asserted now.

Owning docs facts for root's prose: docs/development-hooks.md currently calls the
core root dependency-free; internal/docgen/README.md currently says null vendor.
Those statements need their narrow update to the new ordinary/proxy bindings and
Go1.26 SDK minimum before final review. No other owner prose was edited here.
Live Nix logs/input/process responsibilities remain the source owners' contract.

Native current `9a2785` matched the binding; DEV_SESSION pair absent `92fb25`;
live roster67 `8dd2d0` retained imp4 Sol/xhigh/implementation/workspace_write.
No overrides/delegation. report_to_lead MCP was absent in this tool set; the
normal same-session team assign --to lead route successfully delivered the
initial manifest report (native `ad2ebc`). Root owns state/portal integration.
Session remains open.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/)
