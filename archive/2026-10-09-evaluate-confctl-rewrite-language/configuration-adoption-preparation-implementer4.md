# Configuration adoption preparation

Implementer4 owns candidates in the existing same-session
`vpsfree-cz-configuration` worktree on the session branch, based on published
`0c557149fd4e6e653cd876b16382559efbb548e4`. That history/ref is preserved.
Retention `065a8c3` is accepted without findings and remains frozen; accepted
helper branches are unchanged.

This is source preparation only. The final reviewed/published core head and
public SDK version/checksums have not been supplied. No input URL, lockfile,
SDK requirement/checksum or vendorHash has changed. No candidate commit,
publication, installed acceptance or production/default-branch cutover is ready.

## Source candidates

`flake.nix` exposes normal `packages.x86_64-linux.confctl`, composes the existing
`confctl.lib.mkConfigDevShell` with caller `devPkgs`, tools mode and the site
package, and uses `overrideAttrs` to preserve the entire previous shellHook while
adding the operational registry and live `pwd -P` root. Default and `confctl-go`
select that same shell. The intended API was read from committed tooling
`4c0bf832815e4b7ef906df8e1a11357bbc120d18`; its review/remediation and final core
assembly remain lead-owned.

The raw `confctlGo` input/prototype import/output is deliberately retained until
the replacement passes installed checks. Its later removal and generated lock
change are not part of this pre-pin preparation. With today's old input, the
normal package/shell is not the final Go delivery pair; do not treat a current
shell entry as proof of the new adoption.

An explicit `service-ruby` shell supplies Ruby3.4, Bundler, bundix, bundler-audit
and ordinary configuration tools, plus the normal packaged CLI. Its Bundler paths
are local to the checkout. It does not run a Bundler bootstrap at entry. Existing
service Gemfiles, Ruby scripts/checks and host/service modules remain untouched.
The current service lock names Ruby3.4.9 and Bundler4.1.0.beta2; verify the selected
service lane against that lock during final installed checks rather than altering
it as part of the Go adoption.

`extensions/internal/site/protocol_test.go` adds a finite public-SDK hook-consumer
case for default `switch` and explicit `test`, origin selection/options, no second
confirmation, carried exclusion and unselected-state preservation. It runs actual
site handlers over the existing FD3/4 fixture. It does not claim that the real
core deploy dispatcher emitted the context: that is the separate core/installed
case below. No handler or entrypoint compatibility fix was needed.

The existing ten bound source paths, two registry IDs, three handlers and
`default.nix { pkgs; configSrc; }` outputs remain unchanged. Bound-file edits
require rebuilding the package and operational registry from the final source;
do not edit generated hashes or use the empty-binding fixture operationally.

## Checks and deferred dependencies

Static Nix parse, Nixfmt, Go formatting and whitespace checks pass at native
receipt `38c79a`. These checks do not evaluate the final shell or package.

Lead supplied only the existing public SDK module cache at
`/tmp/confctl-configuration-sdk-modcache`, with GOPATH
`/tmp/confctl-configuration-sdk-gopath` (native `22af9e0`). Its public checksums
match the existing go.sum. No local replace or internal/core import is used.
Lead resolved the configuration's current-lock `devPkgs.go` at native `e0bf7c`:
`/nix/store/h3rc4y3szd0391wryw9hslrijdvni030-go-1.26.8`, from Nixpkgs source
`/nix/store/1ffpr0yhnxfkyj467rjjxfzsmc9564qb-source`. The core Go1.26.5 export
remains a distinct declaration and was not used for the configuration tests.

From `extensions`, both bounded checks passed with that exact Go1.26.8:

| Command | Actual result |
| --- | --- |
| `go test ./... -count=1` | native0, `internal/site` 0.589s; receipt `0a521d` |
| `go vet ./...` | native0; receipt `4fe36e` |

Both used `GOTOOLCHAIN=local`, the supplied SDK cache/GOPATH,
`GOCACHE=/tmp/confctl-configuration-adoption-go1268-cache`,
`GOPROXY=off`, `GOSUMDB=off` and `GOFLAGS=-mod=readonly`.
This tests the source candidate against the existing published SDK, including
the new protocol case. It is not final-new-SDK or installed adoption acceptance.
The module cache serves preparation/site quick checks only; it supplies no proof
or workaround for the separate T3 offline-hook consumer dependency gap. No hook
install/trust/check action was performed.

Final read-only status `1c4048` confirms only `flake.nix` and the protocol test
changed. Lock/SDK/vendorHash/registry declarations remain unchanged. Candidates
are unstaged and uncommitted pending the final dependency handoff.

### T3 immutable module proxy preparation

The complete new T3 contract was read. A later owned edit to
`extensions/default.nix` exposes `moduleSource = source + "/extensions"`, using
the same filtered immutable source as the site application. This adds a third
candidate file; the earlier two-file status above remains its historical read.
Static parse, Nixfmt and whitespace pass at `6b3222`. Pins, Go manifests,
application vendorHash and registry declarations remain unchanged.

The current declared Nixpkgs buildGoModule implementation recalculates goModules
from finalAttrs.proxyVendor and finalAttrs.vendorHash. The dependency output is
the application's override with proxyVendor=true and a **separately computed
proxy fixed-output hash**, selecting only its goModules output. The application's
existing vendored-content hash remains unchanged.

Lead supplied the current-719 proxy hash:
`sha256-DlJ/GcftQwG029Es278zjfrS1/fhWkzsNUzQKj5rhxk=`.
The fresh Luna acquisition took 1.513s and returned the expected fakeHash
mismatch/native1 for selected derivation `ik0wl15qg8ghwxa634qxh2ada7q7kc39`.
This is hash discovery, not a passing package realization. Its actual logs are
under `/tmp/confctl-delivery-sdk-proxy-hash-v1/` as run.json, status.json,
stdout.log and stderr.log. Lead owns the next realization with the actual hash.

Lead subsequently reported actual proxy realization native0 at
`/nix/store/9701dawm4wjfzb2vdmq4bs0d6j9cawlp-vpsfree-confctl-ext-0.1.0-go-modules`.
That successful realization is separate from the expected discovery failure.
The later current-candidate evaluator names proxy derivation
`/nix/store/qgvm5pnwa3qcmvlhl42s01xjpygqy5vn-vpsfree-confctl-ext-0.1.0-go-modules.drv`;
the same proxy output is present. No derivation identity is inferred from an
output basename.

The source now exposes `goModuleProxy` using that exact separate hash and passes
this finite entry into the new mkConfigDevShell argument:

```nix
hookGoModules = [
  {
    directory = "extensions";
    source = siteExtensions.moduleSource;
    proxy = siteExtensions.goModuleProxy;
  }
];
```

Nix parse, Nixfmt, whitespace and unchanged pin/manifest/registry checks pass at
`c4fb54`. Only the three owned candidate files are modified. No fake/reused hash,
null external-dependency proxy, throwing placeholder, new hash-override API or
missing-output reference was introduced. This hash is scoped to current719
manifests and configuration Go1.26.8. The final published SDK requires a freshly
computed proxy hash before any final commit; no intermediate pin commit is
selected. The new SDK pin remains deferred.

Imp5 owns the compiler/proxy-bound wrapper manifest, snapshot preflight, private
caches, file-only GOPROXY, readonly checks and existing ToolSet trust. A compiler,
proxy or manifest change requires normal explicit retrust. No local filesystem
replace or operator-cache fallback is accepted. The existing site quick-check
cache is not a hook dependency declaration or T3 acceptance result. Actual
extension-edit/partial-staging hook acceptance remains a separate installed
fixture after the real proxy, combined tooling and final dependencies exist.

Final pin work waits for the exact published dependency handoff. Use ordinary
`confctl inputs set` for the direct core input, and the existing channel commands
for channel-owned inputs. Lead owns `--commit`, normal hooks, publication and
prose. SDK/version, go.sum and computed vendorHash updates must use the real
published module, without a placeholder or guessed hash.

## Four finite acceptance cases

1. Installed normal CLI/site/shell selection, matching copied root, stale source
   refusal and rebuild; packaged hook tools in a standalone disposable Git repo.
   No live/common hook install, trust or config mutation in this checkout.
2. Real disposable deploy invokes prepare once with default switch/nondefault
   action, original names and false/empty/default options, then fresh metadata
   before build/resolve. Imp3 and imp2 own that core composition; the site test
   does not mask a missing dispatcher fix.
3. Existing netboot/runtime protocol and state tests cover ordered noncarried
   nodes, manual/deploy filtering, refusal, preserved unselected state and partial
   failures. Reuse those tests and the new origin/action consumer case.
4. Final package/registry/shell and declared platform checks through the root's
   watcher after real dependencies, quick checks, commit and review. No fleet or
   kernel build, host activation, real GC, reboot or kexec.

## Usage and recovery notes for lead's prose pass

After final dependency and installed acceptance, document `nix develop` and
`nix develop .#confctl-go` as aliases selecting packaged `confctl` plus the site
registry. Keep `CONFCTL_EXTENSION_ROOT` bound to shell-entry `pwd -P` and run from
that matching checkout. Bound-file changes need a deliberate package/registry
rebuild and shell re-entry. Document normal `nix build .#confctl`, the site package
and operational registry outputs, without calling the legacy prototype normal.

Document `nix develop .#service-ruby` for existing Ruby service tooling and explicit
Bundler dependency installation. Keep shared-hook migration out of shell entry;
use the core's packaged `confctl-hooks` prepare/trust/install/restore contract only
in an independently owned disposable repository for adoption tests.

Rollback selects the previous reviewed input/SDK/package/shell set with its
matching rebuilt registry. It does not undo completed netboot/runtime state
writes. The current README advertises a `shell.nix` shim that is absent in this
checkout; correct that prose during the final pass rather than inventing a shim.

Session remains open.

The read-only [site fixture handoff](configuration-site-fixture-handoff-implementer4.md)
gives root/imp0 the present immutable old719 source/package/operational registry
pair, all current candidate selectors, their present/unbuilt states and finite
unexecuted commands. Lead's current candidate eval native0/3.168s is distinct
from realization: source and proxy are present, while new candidate site package
and registry outputs are absent. Final published SDK identities remain deferred.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/)
