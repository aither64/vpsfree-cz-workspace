# License text packaging for the final configuration adoption

Architect0, 2026-10-16. **Recommendation awaiting lead disposition; no
application change is authorized by this record.**

Install the site's existing MIT text and the SDK's exact existing GPL text in
the site output. Also correct the three already identified core producers to
install their own root GPL text before final configuration adoption. The core
omission predates the maintained-library change, but affects the same binaries
being delivered now. It is a small packaging defect, not a reason to reopen the
SDK API or conduct a general license audit. Fixing only the site would leave
that known omission in the normal CLI, prototype and docgen outputs.

This recommendation changes the proposed final core head and the configuration's
two final source bindings. Lead must dispose that material change before
releasing implementation. The existing clean/published core and all retained
consumer/recovery sources remain intact until root selects the ordinary next
steps. Core changes remain unselected; the new dependency-output evidence below
does not alter that decision boundary.

## Source and evidence boundary

The inspected core is `3bad743d82da8a3c924f4f6f74bf307e9ae52214`, tree
`8e040d43615e5d287b991ee599d2e9da434bb563`, in
`confctl-dependencies-assembly`. Configuration is held at
`c0d0081c05bbd51649d66fe4392e3c755dff2807`, over generated pin
`b67994fcbae31f3bfe273acf00a6f2359edd081c` and default
`ae98e9dbf05cd3f6b2d0c32255a4cb2d58c3865b`, in
`vpsfree-cz-configuration-dependencies`. Both worktrees belong to this session.

The current SDK is the actual public module
`github.com/vpsfreecz/confctl v1.0.1-0.20261016122934-3bad743d82da`, with module
sum `h1:02AugvzKleABPG9eY0fvIjqGAxuwYOCJjCIJz6sMbMg=` and go.mod sum
`h1:DGque96qb5keMGVRgjr5NeSN6qQ9WbpQUArOhAd4ilk=`. Imp4's later
[handoff](../dependency-api-packaging-implementer4-v1/configuration-adoption-handoff.md)
recorded its three frozen unstaged paths with two pending fake-hash expressions.
It supersedes the initial brief's “not yet frozen” status. It does not authorize
expanding imp4's hash-only producer assignment. Root owns the README changes.

Useful existing evidence is
[source-brief.md](source-brief.md),
[license inspection](../dependency-api-packaging-implementer4-v1/configuration-adoption-license-inspection.json),
[public module facts](../dependency-api-packaging-implementer4-v1/configuration-adoption-module-facts.json),
and [caller.stdout](caller.stdout). The early license inspection's public-cache
readback was pending; the later module facts and this read-only inspection both
find the exact GPL text in the acquired public SDK module.

Root's subsequent
[dependency-content-binding.json](dependency-content-binding.json) now proves
actual realized content under the selected Nixpkgs26f4107e/Go1.26.8 caller:

- Ordinary output
  `/nix/store/ifbhi7pph57g14g9331sai2vxcx55s5v-vpsfree-confctl-ext-0.1.0-go-modules`,
  NAR `sha256-XxW0dqrereh37pJT2xjVaJxQXaoTaY9egOrzModm2Y0=`, contains exactly
  the SDK root `LICENSE.txt`, extension README, three production Go files and
  `modules.txt`. Its license has the GPL digest/length below and mode0444.
- Proxy output
  `/nix/store/r0lf94wk9qppwyqzqg83jf3xwki2h66d-vpsfree-confctl-ext-0.1.0-go-modules`,
  NAR `sha256-j5yBAHEx0P6rDSbRiDNSuJa02pp6thb4dQK1oMERY7Q=`, contains only the
  six selected SDK cache files, bound to the public module. This is not a
  second set of linked third-party packages.

The receipt preserves the earlier content-guard qualification. Lead also reports
the actual74-row import census has only `confctl/extension` externally, with20
named site tests, vet and gofmt passing. These results settle dependency-content
availability; they do not yet validate the site product's installed licenses.
The recommendation is unchanged: copy the two identified texts in the existing
site producer, after explicit lead disposition of the frozen source scope.

| Source text | Bytes | SHA256 |
| --- | ---: | --- |
| Configuration root `LICENSE.txt`, MIT, copyright 2018 vpsFree.cz, z.s. | 1061 | `e4ae7a0e6715b967091824763d6ba546198a5f09966531c8bf43a03b9307f199` |
| Core root and acquired public SDK `LICENSE.txt`, GPLv3 | 35149 | `3972dc9744f6499f0f9b2dbf76696f2ae7ad8af9b23dde66d6af86c9dfb36986` |

Core `confctl.gemspec:34` declares `GPL-3.0-only`; its root license bytes are
unchanged from b8. No separate SDK license or exception was found in the five
`extension/` files. Treat that existing repository license as the SDK's declared
basis; do not infer an MIT SDK grant from the site's license, the generated
client's MIT grant, or a dependency's terms.

The site's command and implementation import `confctl/extension`; that SDK's
three implementation files import only the standard library. The root module's
ANSI, terminal and generated-client requirements are selected module-graph
metadata, not evidence that their implementations are linked into this site
command. The source supports installing the SDK's own license here; it does not
justify copying the entire core third-party notice set into the site output.
This was a static import inspection, not a new compiled-binary examination.

Configuration `extensions/default.nix` filters its source through the ten
`registry.nix` bound paths. The root license is absent from that set and there
is no license-install phase. The SDK license is present in the actual acquired
module, outside the site's filtered source. No license text needs to be invented
or duplicated into a new checked-in source file.

## Site correction: one existing producer

Extend only `extensions/default.nix` beyond its currently assigned hash changes,
after lead releases that scope. Add a small `postInstall` to the existing
`buildGoModule` package with these two copies:

| Immutable input | Installed destination relative to `$out` |
| --- | --- |
| `${configSrc + "/LICENSE.txt"}` | `share/doc/vpsfree-confctl-ext/LICENSE.txt` |
| `vendor/github.com/vpsfreecz/confctl/LICENSE.txt` | `share/doc/vpsfree-confctl-ext/licenses/confctl/LICENSE.txt` |

Use ordinary `install -Dm444` and fail if a source is absent. Quote both paths.
The first input uses the producer's existing `configSrc`: Nix captures the
license as an immutable build input even though it is outside the filtered
executable source. The second comes from the same fixed-output ordinary vendor
tree used to compile the SDK, bound by the module version, sums and discovered
vendor hash. Do not use a mutable checkout, ambient module cache, URL download,
new fetch pin or a self-reference to the package's own `goModules`.

Go1.26.8's installed `share/go/src/cmd/go/internal/modcmd/vendor.go` supplies the
source rationale: `vendorPkg` calls `copyMetadata`, which walks back to the
module root; `metaPrefixes` includes `LICENSE`. Thus this root `LICENSE.txt`
is selected when `confctl/extension` is vendored. The retained
`buildGoModule` implementation inspected at
`/nix/store/1ffpr0yhnxfkyj467rjjxfzsmc9564qb-source/pkgs/build-support/go/module.nix`
copies ordinary `goModules` to `vendor` after entering `modRoot` and keeps that
working directory for install. It does not inherit the package's `postInstall`
into the dependency-only derivation. This reference-source inspection is not
an exact-current-caller product receipt. Root's later content binding now proves
the actual ordinary vendor contains the exact GPL file; final product install
behavior and both installed copies remain to be checked.

Preserve `{ pkgs, configSrc }`, every exported attribute, source filter,
`modRoot`, command, check phase and the registry's ten bound paths. A text-only
license input does not grant command authority or need a registry schema entry.
`extensions/default.nix` already belongs to the bound paths, so its changed
producer hash and resulting package executable path update through the existing
registry mechanism. The existing file proxy remains a dependency source; do not
turn it into an installed notice bundle or add an unused full-package override.

Root's existing extension README can identify the two installed texts and their
origins in a short paragraph. Keep the site's MIT source terms intact and say
that the binary includes the GPL-licensed confctl SDK. Do not describe the whole
binary as MIT-only or claim that copying these two files settles every
distribution obligation.

## Core correction: the three known producers

Source inspection confirms that the normal, prototype and docgen producers
explicitly install dependency licenses but omit their root `LICENSE.txt`.
Read-only inspection of their existing outputs corroborates that omission in
`share/doc`: none of the license/notice files matches the root GPL digest.

| Existing output inspected | Existing producer | Add this destination relative to `$out` |
| --- | --- | --- |
| `/nix/store/6sysnm46ydsakza3la9ap7hwygk5f5jw-confctl-dev` | `nix/package.nix` | `share/doc/confctl/LICENSE.txt` |
| `/nix/store/z7vg7m66ahwj7cb565ghp2gxcp5j6qis-confctl-go-prototype-0.1.0` | `experiments/confctl-go/package.nix` | `share/doc/confctl-go-prototype/LICENSE.txt` |
| `/nix/store/7v54z8h1k704qlszx14ng3mzrscxq1x2-confctl-docgen-dev` | `nix/docgen-tool.nix` | `share/doc/confctl-docgen/LICENSE.txt` |

Each already builds from a root containing the license. Add only an
`install -Dm444 LICENSE.txt` copy to its existing `postInstall`; preserve all
third-party/source notices, wrappers, docs composition, CGO and native check
inputs. The prototype fixture inherits that copy through its existing producer;
no fixture adapter change or string patch is needed. There is no license
framework, helper API, license duplication, new dependency, module-source change
or filtered-helper expansion in this correction.

This is pre-existing debt in origin, but material to the present delivery:
the normal package is being adopted now, and the other two are explicitly
advertised and verified products of this rewrite. Earlier successful builds and
third-party notice checks do not prove that the root license was included.
Recommend closing these exact omissions now, not describing 3bad's packaging
as complete and silently deferring them. This finding does not itself show a
license violation in private execution; it identifies missing delivered text.
No other producer census is proposed.

The existing GPL text's section4 requires providing the license with conveyed
copies; section6 addresses object-code conveyance under sections4/5 and a
Corresponding Source route. The site's MIT text requires preserving its notice.
These terms support retaining both texts without relabeling either component.
The linked site binary is not justified as mere aggregation by running in a
separate process from the core CLI. No SDK linking exception was found. Copying
license text is a bounded packaging remedy, not proof of all whole-work/source
distribution requirements. Root should retain its exact public source/build
recipe references in the delivery record and avoid an unconditional compliance
claim; no new licensing grant or general legal audit is selected here.

## History, compatibility and verification ownership

If lead accepts the core correction, root binds a new exact final core head
after ordinary owning implementation/review. Under the existing18-owner map,
the prototype copy belongs at owner2, docgen at14 and normal package at17.
Root owns any ordinary consolidation confined to the new assembly branch and
the affected final-history assessment; this report performs or authorizes no
ref action. Preserve 3bad's published receipt, b8/config375, old719/0c, author
WIP and accepted user-testing worktrees. No source behavior or migration changes.

All five public SDK files, Go source, module versions and dependency manifests
should remain byte-exact. Nevertheless, a new final core identity gives a new
public SDK pseudo-version and module sum. Resolve those through the normal
published route rather than guessing or retaining an artificial mixed final
pair. Fold the final direct pin into configuration's first generated commit
and the one final SDK/sums/vendor/proxy plus site copy into its second functional
commit. Preserve selected-default channels, follows and unrelated inputs. Do
not append superseded pin versions. Core dependency content hashes may remain
valid when their inputs/content are unchanged; demonstrate reuse rather than
guessing. Site vendor/proxy hashes require exact final acquisition/discovery:
even unchanged SDK code can change module metadata or the cached module zip.

The package paths and registry executable binding change normally. Protocol,
handlers, CLI, permissions, source-filter trust rules and persisted state do not.
There is no coordinated host rollout or default-branch integration in this
proposal. Existing retained pairs remain rollback/testing inputs; reverting a
software pair does not claim to repair those old artifacts' missing texts.

After scope disposition, the implementer owns only the identified producer
copies; root owns prose, hashes, final bindings, commits and release sequencing.
Finite acceptance should establish:

1. Scoped diff, declared Nix formatting/parse and ordinary hooks; exact unchanged
   source/license bytes, SDK files, manifests and producer behavior except the
   selected copies. Preserve all prior failures and original receipts.
2. Reuse the exact current dependency-content binding where inputs/content remain
   unchanged. Rebind any later final SDK identity normally. Confirm that the site
   hook runs at the module root only in the product and copies the proved vendor
   GPL file. Record actual discoveries and successful corrected hashes
   separately; never commit fake markers or rerun discovery solely because this
   note was updated.
3. Independent affected review after committed source/quicks and before long
   acceptance, with the complete final history/pin inventory. Reuse unchanged
   source analysis only with its exact binding; no blanket reset of prior
   functional acceptance or assumption that old outputs prove new ones.
4. In the already required package acceptance, verify exact length/digest/mode
   of both site texts and each of the three core copies, including the inherited
   prototype fixture. Retain existing notices/wrappers and the ordinary
   Ruby-free closure checks. Bind the site registry's unchanged ten-source set
   and the new output to the selected final pair. No invented full-tree binary
   equality claim is needed for this doc addition.
5. Continue root's planned final SDK/site checks, offline hook tests and installed
   pair acceptance against that actual final source. This note adds the finite
   file-copy assertions, not another generic runtime campaign. Long execution
   and monitoring remain root's responsibility under the existing procedure.

This investigation only read guidance, source, public-cache files, existing
receipts and installed filenames/texts, then wrote this document. It ran no
studied programs, tests, Nix evaluation/build, network, Git mutation, cleanup or
lifecycle operation. A retained fake dependency derivation path was absent
during read-only inspection; a cache lookup did not bind the current Nixpkgs
source. Neither is a product failure or evidence of successful packaging. The
exact selected caller remains Nixpkgs26f4107e/Go1.26.8 from root's receipt;
root's subsequent actual vendor-content proof is now reconciled above, while
product install behavior remains pending. Same-session current/env/live/native checks retained
architect0 Astra/xhigh/workspace_write. Session remains open.
