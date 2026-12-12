# Go delivery reset: active implementation briefs

**Current checkpoint: ready, awaiting merge approval.** Core b8 and configuration375
are reviewed, published and verified within the selected acceptance scope; see
the [final handoff](delivery-final-handoff.md). The briefs below record completed
implementation. Explicit approval naming each repository and its `master` target
is still required for integration. The session remains active.

This is the architect-owned implementation brief under the user-approved
[active plan](plan.md#active-delivery-reset-approved-by-the-user). It supersedes
conflicting acceptance gates in earlier comparison, native, helper and tooling
briefs for new delivery work. Existing CLI usage, actions, confirmations, known
exit behavior, machine data/state and helper interoperability remain contracts.
Human presentation and internal Go structure may differ. Raw environment/order
and terminal-transcript equality, strict-nine policy and Bash/header provenance
are not prerequisites. Keep old evidence unchanged and report actual new checks.

No general environment scrubber or replacement policy is needed: retain existing
production configuration inputs and process owners. Exercise environment variables
that affect behavior without comparing the entire inherited environment. Source
inspection and routine failure diagnosis are authorized; no provenance research
queue is needed. This brief adds no public option, state schema or service API.

## Ownership and starting point

The assigned main feature worktree is
`worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl`, starting at
reviewed `5e3b34ab2ac52c11cdb3dd4e8d972005cd617ed5`. Paths below are relative to
that repository, including the root Go module. Inspect the current worktree before
editing and preserve any concurrent work; the starting revision is not a reset
instruction.

| Owner | Implementation boundary |
| --- | --- |
| implementer3 | Main comparison integration; sole shared `internal/core/cli.go`, `internal/cli/{registry,builtins}.go` integration owner. Later build/status and public operation wiring follow this owner. |
| implementer4 | H1–H4 helper assembly; the M3 retention/GC adapter below uses a separate isolated branch and handoff. |
| implementer5 | Normal CLI package, docs, development shells, hooks and ordinary CI in an isolated tooling integration branch. |
| implementer0/1/2 | Delivery acceptance tests; health then isolated M2 build; gen-data then isolated M3 deploy, respectively, under lead assignments. No competing shared dispatch edits. |
| architect0 / lead | Architect edits `design.md` and this brief only. Lead owns tracking/checklist, feature imports, final prose pass, review and subsequent assignments. |

Reuse reviewed capabilities already in main: generation readers/listing,
comparison resolver/Git/core, pager UI, inherited and captured process owners,
Basic terminal/input-wait, logging and warning integration. Main's reviewed
GP-WAIT and LOG/PROCESS successors replace the old C-U prerequisite wait.
Do not import entire old branches over newer main implementations. Take corrected
component deltas when a dependency is genuinely absent; report their source
commits and conflicts normally. Existing unit review is useful evidence, while
the new assembled change still receives review and integration checks.

## Milestone 1 — implementer3: public diff/changelog now

Use [C-U](go-public-comparison-composition-source-design.md) for its composition
and effect-order details, with its native/provenance-before-edit sequence retired.
The current `Engine.Compare` has four unbound pager callbacks. Implement one
coherent public capability, without a new pager, process framework or formatter.

1. In `internal/core/compare.go`, create one invocation-local
   `bufio.NewReader(stdin)` and share it between `e.compare` and Basic input.
   Bind `GitConfig` to `pagerGitConfig(ctx, e.Root, stdin, stderr)`, `Probe` to
   `pagerProbe(ctx, e.Root, comparisonRuntimeShell, command)`, `Start` to
   `startPagerPipe(ctx, e.Root, comparisonRuntimeShell, command, stdout, stderr)`
   and `Basic` to `newLinuxBasicPager(ctx, stdin, stdout, stderr, input)`.
   Use the existing callback return types. Keep borrowed streams open and
   preserve buffered confirmation input; do not create a second stdin consumer.
2. Add `ComparisonHandler` to the registry and mark only diff/changelog available.
   Keep every existing declaration, option/default, positional argument and
   parsing rule. Dispatch once through `e.Compare` before generic inventory/status
   handling, with `LogComparisonCLI` and existing log close/retention ownership.
   Preserve argument failure 64, operational failure 1, success 0 and existing
   executable SIGINT/SIGTERM mapping. Keep the current entrypoint signal owner.
3. Bind private `comparisonRuntimeShell` using package ldflags
   `-X github.com/vpsfreecz/confctl/internal/core.comparisonRuntimeShell=${pkgs.runtimeShell}`.
   Reuse the existing shell adapter for configured pager command strings. No new
   shell-discovery fallback or public setting: an unbound source binary fails
   only if it reaches the shell adapter. Ordinary test binaries may receive the
   same declared binding explicitly. Tooling must carry it into the normal package.
4. Preserve selection and operational order: managed machine filtering; first
   confirmation unless `--yes`; current metadata versus explicit generation
   selection; partial-missing second confirmation; resolved-generation table;
   serial query and pager ownership. Diff performs no comparison mirror work;
   changelog uses existing mirror/cache and literal Git argument construction.
   No new eager query, cache cleanup, activation, generation write or GC occurs.
5. Reuse Page's current selection, pipe/error/close and cancellation behavior.
   Keep the existing redirected Null-body behavior for this milestone and document
   it; formatting latitude is not a reason to silently change output routing or
   effects. Preserve externally supplied Git/remote/pager payload bytes. Inherited
   process cancellation targets its owned child and joins it; preserve terminal
   restoration and borrowed descriptor ownership. No descendant-kill guarantee.

### Allowed main paths

| Paths | Change |
| --- | --- |
| `internal/core/compare.go`, `internal/core/cli.go` | Composition, comparison log/dispatch and comments describing current availability. |
| `internal/cli/registry.go`, `internal/cli/builtins.go` | Comparison handler and the two availability changes only. |
| `internal/core/compare_cli_test.go`, `internal/cli/registry_test.go` | Update old refusal expectations; verify CLI declarations, dispatch and unrelated availability. |
| **New** `internal/core/comparison_delivery_linux_test.go` | Meaningful public/process/PTY integration tests named `TestComparisonDelivery…`; reuse existing disposable helpers where useful. |
| `internal/core/compare_test.go`, `internal/core/compare_log_test.go` | Focused regressions where composition exposes an actual missing case. |
| `experiments/confctl-go/package.nix` | Runtime-shell binding and install existing pager/live-terminal notices; retain already installed notices and wrappers. |
| `experiments/confctl-go/README.md`, `docs/flake-inputs.md`, `docs/compatibility/commands.md` | Accurate comparison availability, behavior and limits; lead performs final user-facing prose pass. |

No change to the old native harness, Expected/captures/normalizers, other command
availability, dependency pins, shared process/pager implementation or normal
package is needed for initial composition. If ordinary tests expose an actual
owner defect, report the reproducer and concrete additional paths to lead for
ownership coordination; diagnose it normally. Do not restart a source audit.
Implementer0 owns its separately named delivery test files. Implementer5 owns
normal package/docs entrypoints; it consumes the resulting comparison binding
without editing the experimental package concurrently.

### Behavioral acceptance and checks

Use disposable configuration roots, Git repositories and fake nix/ssh tools;
no production host or operator index/config. Use a local helper and owned PTY for
interactive checks. Barriers, bounded deadlines and cleanup replace timing races.
Keep old immutable oracles intact; new tests assert these behaviors rather than
whole terminal transcripts:

| Case | Required outcome |
| --- | --- |
| Public routing/CLI | Both leaves reach real comparison composition; help and invalid options/arguments preserve usage and exit categories. All unrelated leaf states stay unchanged. |
| Selection/confirmation | Current, named/numeric/current-generation, empty/no-match and partial-missing cases; yes/no/EOF; refusal prevents later query/Git effects. Buffered confirmation/key suffix remains usable. |
| Diff/changelog | Changed/same/unknown/offline inputs and role filtering; diff has no mirror effects; disposable Git changelog preserves range/options and forwarded body; failures retain prior effects. |
| Paging | Redirected/disabled, configured System pager and Basic fallback; literal data arguments; empty input reaches EOF; missing executable and ordinary child nonzero follow existing policies. |
| Resource lifetime | Early pager exit, cancellation, write/start failure and normal completion terminate/join owned children, close owned pipes and restore saved terminal state. Borrowed descriptors remain usable. A fixture peer survives direct-child cancellation. |
| CLI exit/logs | Success and failure retain/remove logs through the existing owner; test entrypoint interrupt statuses only with a genuinely launched disposable executable. Log wording need not match Ruby. |

Run from the root module in `nix develop --no-write-lock-file .#experimental`.
Start with `go test ./internal/core -run '^TestComparisonDelivery' -count=1`,
existing affected comparison/log tests, and
`go test ./internal/cli ./internal/ui ./internal/git ./internal/generation`.
Run owning `go vet`, gofmt and Nix formatting plus normal commit hooks.
Do not enable the old strict comparison-native selection variables as a gate.
After quick checks and the normal commit, lead arranges independent review.
Longer full `go test ./...`, `go vet ./...`, targeted race/process checks and the
installed `.#confctl-go-prototype` check run through the required watcher when
duration is uncertain. Package checks prove the actual shell/pager and notices;
they do not require Bash source ancestry or whole-environment equality.

M1 is done when both commands are implemented, meaningful quick checks pass,
the commit is reviewed and the selected installed behavior passes. A wiring-only
commit or a source review is not installed acceptance. Report exact commits,
checks and any outstanding platform or package check separately.

## Parallel helper delivery — implementer4

Assemble the corrected accepted capabilities in an isolated branch using ordinary
commits: H1 `ce15a6c`, H2 `cd096bb`, H3 `26d77f9`, H4 `882f547` (full revisions
and their prior checks remain in state.md). Retain the H3 cleanup containment
correction and H4 literal argv, TLS and owned-temp cleanup corrections. Reuse the
implementation and relevant tests from the existing helper worktrees; preserve
dirty retained work and avoid importing unrelated ancestor capabilities.

H4's M6 manual dependency is `12b6c60ab161ddf6687e9c593c97efcf167bb053`:
`nix/docgen.nix`, `nix/kexec-netboot-man.nix`,
`nix/modules/confctl/kexec-netboot/kexec-netboot.8.md`, and
`tests/docgen/{check.nix,check.py,fixture.md}`. Implementer5 owns any changes to
these six shared doc-producer paths. Implementer4 may import the unchanged M6
commit before H4 into the isolated helper branch; both branches reuse that same
dependency, not separately rewritten copies. Lead integrates it once. Subsequent
helper manual amendments go through implementer5.

Lead's subsequent assembly handoff supplies the self-contained M6 producer as
tooling commit `eb961521afd714f57810659c779507a63594d602`; the helper-only change
has been rebased onto that dependency. Use that shared assembled producer, without
adding the historical M6 implementation a second time. This is the lead-reported
assembly status, not a new package-check result.

Own `cmd/{carrier-env,auto-rollback,build-netboot-server,kexec-netboot}/`,
`internal/{netboot,kexecnetboot}/`, `nix/helpers/{auto-rollback,build-netboot-server,kexec-netboot}.nix`,
`nix/modules/confctl/carrier/{base,package}.nix`,
`nix/modules/confctl/carrier/netboot/nixos.nix`,
`nix/modules/confctl/kexec-netboot/default.nix`, and the helper-only
`autoRollbackFor` binding in `nix/flake/mk-confctl-outputs.nix`.
Own `docs/{carrier,auto-rollback}.md`; hand the small root README/manual changes
to implementer5/lead to avoid overlapping docs edits. No shared CLI/core edits.

Preserve command paths/options, module interfaces and per-machine package sets;
carrier profile actions and statuses; auto-rollback handshake/check-file and
activation behavior; netboot JSON, boot-file URLs, links, kernel arguments and
selection/default semantics. PXE configuration is machine-consumed data, even
when it contains visible menu text. Keep current compatible emitters; do not use
the human-output allowance to normalize stored data or boot protocols.

Use existing command/private-package tests with fake children, temporary profiles,
lock contention and injected failures. Cover old/new generation readers and
helper interoperability, handshake success/failure, no unintended root deletion,
partial installation, local HTTP/TLS downloads and literal kexec argv. No real
reboot/kexec/activation or host GC. Then verify installed helper names, declared
tools, notices and Ruby-free closures with small Nix fixtures. Existing x86 checks
may be reused where inputs remain applicable; assembled/package and aarch64
checks remain explicit. Give lead a coherent series and minimal module import
handoff. No fleet deployment or pin update is implicit.

## Parallel tooling delivery — implementer5

Reuse corrected D1/D2 docgen (`0b0e732`, `c7c9644`), reviewed T1b-M backend
`7596a50`, corrected T2 checker `80f8fc4` and trust/runner `c79bfc7`.
Use final corrected owners without replaying superseded fixes into the delivery
series. Consume current main's registry and formatter; do not import stale shared
core/UI files from those private branches or create another CLI catalogue.

Own normal `nix/package.nix`, `nix/flake/mk-{confctl,config}-devshell.nix`,
`shell.nix`, `flake.nix` tooling/package outputs, new normal `cmd/confctl`
entrypoint, `cmd/confctl-docs/`, `internal/docgen/`, `nix/{docgen-tool,docs}.nix`,
`template/docgen/`, the retained Markdown/Pandoc backend/manual paths, and
`internal/hookcheck/` plus its narrow command/install/config consumers.
Own the relevant `.github/workflows/`, development-hook documentation, root
README and normal documentation entrypoints. Do not modify helper-owned modules,
experimental comparison package or shared core/CLI. Hand helper manual content
through its owner, and queue user-facing prose for lead's pass before final commit.

Build normal `confctl` from the same core as the experimental binary, retaining
signal/exit behavior, runtime-shell binding, declared executables and all relevant
notices. No parallel implementation. Retain exported Nix shell function arguments
and minimal/tools/bundled-confctl mode names as compatibility entrypoints; normal
Go usage must not bootstrap Ruby, Bundler or `.gems`. Keep explicit legacy/oracle
and service-Ruby lanes separate. Feature-branch package wiring is authorized;
installed production selection and configuration-repository adoption are not.

The stable `cmd/confctl/main.go` entrypoint is approved now: implementer5 owns
this new path and uses the existing `core.Main` with the experimental entrypoint's
signal-context and exit mapping. Implementer3 continues to own shared core and
registry. No entrypoint refactoring or new core API is needed.

Compose the existing staged checker and explicit trust flow with pinned hook
tooling. Preserve staged-content validation, warning-versus-rejection policy,
literal paths, partial staging and generated `--commit` behavior. Do not auto-trust
a changed policy or mutate the shared bare clone's hooks/config while assembling
this work. Implement/test installation in disposable repositories; retain ordinary
active hooks for source commits. A live worktree hook transition needs the lead's
coordinated handoff. No stash/reset/restaging workaround.

### FixedConfig and checker binding: selected design

Use two derivations with a one-way dependency. Build the small checker executable
first from a fixed-name filtered source containing its command, the existing
`internal/hookcheck` package, module manifests and any actual imported Go source
dependencies. Exclude generated `lefthook.yml`, hook receipts/bindings, Git
metadata, docs and the upper tools bundle; disable VCS stamping for this binary.
Do not use the whole checkout as checker source. The filter is a short explicit
package/path list, not a hash manifest or a new provenance subsystem.

The upper dev-tools/config bundle depends on that checker and the declared Git,
Lefthook, formatter and shell packages. Generate `lefthook.yml` with the exact
existing `FixedConfig(checker.Program)` template and the lower derivation's
absolute checker executable path. A Nix literal renderer is sufficient; verify
its bytes against FixedConfig in an ordinary test, without running a target
architecture binary during a cross build. The checker does not embed the upper
bundle's output path or generated policy. Generated policy changes therefore do
not feed back into the checker source/output identity. Use the actual checker
output/program/resolved path and executable digest in the existing ToolSet; the
upper wrapper supplies the remaining fixed bindings. Never hash a binary that
contains its own required digest.

An explicit install/update prepares this exact policy as a reviewable candidate;
it does not automatically stage, trust or overwrite a different policy. Before
trust publication, staged and working policy bytes/modes must agree and equal
FixedConfig for the selected checker. Retain PrepareTrust/CommitTrust, the
private receipt, finite tool identities, forbidden extra configs and prepared
runner context. RunHook never grants trust. Changing checker/tools or policy
requires explicit review/retrust; unrelated source edits do not. No wildcard
store-path admission, PATH-based checker substitution or general YAML loading.
Test initial install, generated-policy update without an output-identity cycle,
stale receipt, staged/working mismatch, changed tool and successful explicit
retrust in disposable Git roots. Live shared-hook migration remains separate.

### T3: offline Go dependencies — imp5/imp4 contract

Select a **Nix-built file proxy**, not the operator's module cache or a hook-time
download. The configuration's extension module requires the public SDK and has
no vendor tree; `GOPROXY=off` plus an empty private GOPATH cannot check it.
Keep detached snapshots and private writable caches. This changes dependency
provisioning only; it neither skips extension checks nor adds a trust framework.

**Concrete API:** add optional Nix argument `hookGoModules ? [ ]` to
`lib.mkConfigDevShell`; pass it as `goModules` to `nix/dev-tools.nix`. Each entry is
`{ directory; source; proxy; }`: directory is exactly `"."` or `"extensions"`,
source is the immutable Nix source directory containing that module's manifests,
and proxy is the immutable `buildGoModule` **proxyVendor=true** `goModules` output
(null only for a declared module needing no external dependencies). Duplicate or
other directories refuse. Core's normal dev-tools supplies its root entry from
the same core source; imp4 supplies the configuration's `extensions` entry from
the same filtered site source used to build the extension. Empty defaults remain
valid for repositories without a reached Go module; a reached module without a
declaration refuses, never inherits a default SDK or cache.

Imp5 owns new `nix/hook-go-tools.nix`, the existing dev-tools/shell/flake
composition, `cmd/confctl-hooks/{main,bindings}.go` and their tests. Build a small
immutable Go-tool output containing real wrapper files `bin/gofmt` and `bin/go`
and fixed `share/confctl-hooks/go-modules.json`. Wrappers exec the declared
`pkgs.go` executables. The internal manifest holds each directory, exact go.mod
and go.sum SHA-256/presence (absence distinct from empty), and absolute proxy
output or null; use the Nix JSON encoder. It contains no path to its own output,
checker or upper bundle. `ToolSet.Gofmt` names this output/wrapper; checkGo uses
its `go` sibling, retaining the existing ToolSet/receipt/context shape. Both
wrappers and manifest belong to that same immutable output. Its identity is
already part of explicit trust; changing a manifest, proxy or compiler changes
the output and requires retrust. This relies on the existing immutable Nix-store
boundary, not on a claim that a gofmt digest authenticates arbitrary mutable
sibling files. Do not accept a manifest path from the snapshot or environment.

Before **any Go vet/test child**, checkGo preflights all reached root/extensions
modules together against this bound manifest using the detached snapshot only.
Validate the fixed manifest shape, finite directories, regular manifest files,
exact bytes/presence and declared store-proxy availability; reject missing,
stale, duplicate or mismatched bindings before dispatch. Preserve existing
no-follow/snapshot confinement; no working-tree fallback. Exact manifest bytes
bind module versions/checksums without a second Go-module parser. During Nix
materialization, use the declared Go's module metadata to reject filesystem-local
replace directives; the hook's exact manifest match retains that decision without
running a parser child. This finite contract never follows an operator checkout.
Use
`-mod=readonly` for vet/test so checks cannot repair manifests or silently select
a staged vendor tree. Keep both current root/extensions check routes and error
propagation; no silent skip when dependencies are unavailable. Staged go.mod or
go.sum changes also reach this preflight/check route even without a selected .go
file; do not rely solely on observing a gofmt invocation to trigger it.

For each reached module set `GOPROXY=file://<declared-proxy>` with **no fallback**
(or `off` for null), `GONOPROXY=none`, empty `GOPRIVATE`, `GOSUMDB=off`,
`GOTOOLCHAIN=local`, `GOWORK=off`, `GOENV=off` and controlled GOFLAGS. Explicit
GOMODCACHE, GOPATH, GOCACHE, HOME and temp paths stay under the invocation's
existing owned control directory; never use an operator cache or write the store.
Go may unpack verified proxy modules into that private cache while checking.
There is no direct/VCS/network resolution or toolchain download path. This is
offline module resolution, not a network sandbox for arbitrary repository tests.
Missing/corrupt proxy content is a hard check failure, not a fetch opportunity.

Imp4 owns `extensions/default.nix` and configuration `flake.nix` composition:
reuse the same SDK-pinned module source to expose a proxyVendor goModules output,
with its separately computed fixed-output hash, and pass the entry through
hookGoModules. The existing vendored application build may remain unchanged;
use an override/dependency derivation for the proxy, not a hand-built cache.
Nix preparation may fetch the published dependency before hook use under normal
build ownership. A root-fetched SDK cache alone supplies no hook binding. SDK or
go.mod/go.sum edits require rebuilding the proxy/tool bundle and explicit normal
retrust; the old binding must refuse those staged edits. No public CLI flag or
persisted receipt schema change is needed; the Nix argument and generated
tool-output manifest are the finite cross-consumer interface.

**Finite checks:** imp5 extends existing command/trust tests for all-module
preflight (stale extension rejects before root Go starts), missing declaration,
go.sum absent/empty, changed SDK manifests, escaped/local replacement, and
changed tool-output refusal followed by explicit retrust. Assert literal proxy,
readonly flags and owned-cache paths; poison ambient GOPROXY/GOPATH/GOMODCACHE
and confirm none is consumed. Add one actual Nix fixture with a tiny external
module proxy, empty HOME/cache and network unavailable: a staged extension edit
runs vet/test successfully; missing proxy/module content fails without fallback.
Imp4 then runs the same route with its actual published SDK/site candidate and
one extension edit, preserving partial staging. Reuse tests/hooks and existing
command fixtures; no new harness. Known quick checks precede commit; a fresh
watcher owns uncertain-duration package/fixture checks. After the final combined
fix, lead requests a **new affected-lane review2 turn** for this cross-consumer
contract. The hooksPath and nativeCheckInputs fixes retain their existing owners.

#### T3 callback seam — explicit internal API

Imp5 changes the existing internal API directly; no variadic compatibility shim:

```go
type GoCheck func(context.Context, Invocation) error

func CheckPrepared(ctx context.Context, input PreparedInput, tools ToolSet,
    invoke Invoke, checkGo GoCheck) ([]Finding, error)
```

After full prepared-context validation and successful CheckFiles, call checkGo
**at most once**, only for pre-commit with a selected `.go` path, a changed
`go.mod`, `go.sum`, `extensions/go.mod` or `extensions/go.sum`, including their
deletion/rename-away/type changes under T3a below. Use captured, validated
metadata; do not rediscover the checkout or invoke gofmt to obtain context.
Any CheckFiles error, non-warning finding or cancellation stops
before the callback; warning-only findings permit it. Commit-msg and unrelated
selections never call it. Nil is valid when this route is not reached; a reached
Go route with nil refuses explicitly, avoiding a silent semantic-check bypass.
Update existing internal callers/tests to the explicit fifth argument.

The callback receives `Invocation{Dir: validatedSnapshotDir, Env: controlledEnv}`
with a fresh environment slice from the existing control-directory binding.
Program is empty and Args/Stdin are nil: this value supplies validated execution
context, not a synthetic formatter/tool request. No exported snapshot reader,
new context schema or artificial gofmt invocation is added. The callback borrows
the snapshot/control lifetime synchronously; it must not retain, close or mutate
the snapshot or launch background work. Keep the existing process cancellation
and owned-cache rules.

The command supplies a closure capturing its already validated ToolSet, output
writers and Invoke, delegating to its existing checkGo adapter. That adapter
preflights **all** reached module bindings before its first Go child, then runs
the bound vet/test sequence. Remove the gofmt-observation side channel and the
second post-CheckPrepared checkGo call. Return the collected findings plus any
callback error unchanged; propagate failure once, without retry or success
conversion. Tests cover manifest-only selection, mixed selections invoking once,
warnings versus errors, cancellation, commit-msg/unrelated no-call, reached nil
refusal, fresh controlled context, and stale extensions blocking all Go children.

**T3a trigger correction:** retain the callback signature and prepared schema.
`Selected` continues to contain only actual non-gitlink staged entries, sorted
and unique as validatePrepared requires. Never insert a deleted path, rename
source tombstone or artificial sentinel there. Derive one local `needsGo` bool
from (a) the selected Go/manifest paths above and (b) any of the four exact
manifest paths present in the already captured `HEAD` list whose current entry
in the complete validated staged `Entries` is absent or not regular mode
100644/100755. This is lead's approved finite HEAD-versus-Entries predicate.
It covers deletion, rename-away and changes to nonregular types without sending
nonexistent files to CheckFiles or a formatter. Do not use
"any HEAD path missing" or "a module exists" as a trigger; an unrelated edit or
deletion with unchanged regular manifests must not call the callback.

One concrete completion is needed: a HEAD symlink becoming a regular manifest
is Git `T`, omitted by ACMR, but the new Entries mode is regular. HEAD contains
only paths, so the approved predicate alone misses it. Capture's cached diff
must also admit `T` status; add its destination to Selected only when it is one
of the four manifest names and its current staged mode is 100644/100755.
Preserve existing ACMR destination semantics and ignore other T records for
Selected. The HEAD predicate handles disappearance/nonregular types; never
weaken Selected's staged-entry/non-gitlink validation. A manifest symlink/type
change either fails existing file checks or reaches the existing regular-file
manifest preflight and refuses; never follow it as dependency authority.
No additional Git query, HEAD byte
capture, working-tree comparison, prepared field or exported API is needed.
Keep callback invocation after the existing CheckFiles/error/cancellation gate
and compute its union once, not once per path. The callback's all-module
preflight must examine the bound expected manifest presence as well as staged
module discovery: removing go.mod must not make a bound module disappear from
validation by an early absent-file skip.

Imp5's regression must start from a committed HEAD, then exercise manifest
deletion, rename-away to an unrelated filename, regular-to-symlink/type change,
symlink-to-regular, and a mixed root/extension change through real Capture and
prepared validation.
Assert refusal before any Go child for a stale binding, at most one callback,
and no deleted formatter operand. Add unrelated edit/deletion and unchanged
manifest controls with zero callbacks. Existing staged-mod/sum-only and partial
staging tests remain. This supersedes the earlier Selected-only trigger, not
the snapshot, trust, schema or offline dependency contract; review2 rechecks the
final owning fix in its new affected-lane turn.

#### T3b: supported telemetry disable within the private lifetime

Imp5 adds one synchronous supported command to checkGo, without an API, schema
or cleanup-framework change. After **all** module bindings and environments
preflight successfully, and only when at least one module will be checked, run
the existing bound `tools.Gofmt.Output + "/bin/go"` with literal arguments
`[]string{"telemetry", "off"}`. Use the validated snapshot root as Dir and the
first validated module environment; all module environments must share the same
owned HOME/XDG_CONFIG_HOME and control-directory lifetime. The existing Invoke
owns, cancels and joins this child. Run it once per reached hook invocation,
before every vet/test child; do not run an earlier Go probe/version/env command.
A spawn, output-write, nonzero-status or cancellation failure stops subsequent
Go checks and retains normal parent cleanup/error reporting. Stale module
preflight starts no Go child, including this initialization command.

This uses Go's documented telemetry command to write its own mode beneath the
already registered private config subtree. Do not author its mode file, change
operator telemetry settings, export `TEST_TELEMETRY_DIR` or internal telemetry
child variables, or rely on `GOTELEMETRY=off`: GOTELEMETRY is a non-settable
reported value. Keep the finite controlled environment, GOTOOLCHAIN=local and
offline proxy rules. The relocated module cache stays under registered gopath,
with `-modcacherw` for ordinary owned cleanup; telemetry disabling does not
replace cache ownership or authorize broad cleanup/retries/background waits.

Decision source: declared Go1.26.5 at
`/nix/store/403r87cdqmfbzz9vignz8mdycivk99ls-go-1.26.5/share/go/src/`:
`cmd/go/main.go` main (98–110) detects exact telemetry-off before counter.Open
and MaybeParent, using cmdIsGoTelemetryOff (223 onward);
`cmd/go/internal/telemetrycmd/telemetry.go` documents the non-settable env value
and calls telemetry.SetMode; the vendored telemetry `start.go` parent returns
before child creation when Mode is off. Its default directory comes from
os.UserConfigDir, so the same private XDG_CONFIG_HOME must reach initialization
and subsequent checks. These are bounded source findings, not a new runtime
pass or a claim that arbitrary repository tests cannot start background work.

Extend the existing T3 fixtures: assert the exact order telemetry-off once,
then root/extensions vet/test; initialization failure/cancellation prevents both;
no modules/unrelated selection or stale binding starts no initialization.
The real file-proxy parent-lifetime regression must use fresh owned config/cache,
exercise normal and failing/cancelled semantic checks, and verify that parent
cleanup succeeds without post-cleanup telemetry recreation. A mode query, if
useful inside that fixture, runs only after successful disable in the same
environment; it is not an extra production probe. Retain the first actual
telemetry cleanup failure separately, and rerun the finite regression under the
normal watcher rule if duration is uncertain. No hook-time fetch or host effect.

#### Installed tooling fixture boundary — failed a2bec2eb batch

The installed batch at `a2bec2eb` exited 1 after 94.4373301230371 seconds;
`/tmp/confctl-tooling-installed-v1/{hook-nix-status.json,hook-nix.stdout,hook-nix.stderr,batch-status.json}`
retains its actual failure. It is not installed acceptance and did not reach the
current719 representative run. Imp5 owns the three finite fixture corrections;
no production trust/launcher relaxation follows from this batch.

The normal upper wrapper binds its tools through literal packaged `--tools`;
the outer command passes its received environment to the existing trust checks.
`forbiddenControls` correctly rejects `CONFCTL_HOOK_*`, including the fixture's
`CONFCTL_HOOK_TOOLS` selector. Keep that rejection and the distinction from the
lower `check-prepared` command, whose private context variables are supplied by
RunHook only. Do not add a production selector, silently scrub forbidden controls
in the wrapper, allowlist test keys in trust, or change a receipt/context schema.

In `tests/hooks/installed_test.go`, capture the exact test selectors
`CONFCTL_HOOK_TOOLS`, `CONFCTL_HOOK_MISSING_CONTENT_TOOLS` and
`CONFCTL_HOOK_MODULE_FIXTURE` into local test values, then exclude precisely those
owned selector keys from each fixture child's explicit environment. Apply this
to **Git as well as launcher children**, since Git invokes installed hooks.
Use the local executable paths as argv/program selections. No global Unsetenv or
blanket CONFCTL_HOOK_* stripping: intentional forbidden-control regressions must
still reach production unchanged. Keep the existing poisoned Go settings in the
offline fixture; these exercise the controlled child environment, not selectors.
Verify a normal installed trust/install/commit/restore chain succeeds, while
deliberately reintroducing a selector/control rejects trust/run without publishing
new trust or installing hooks. Preserve the partial-staging assertions.

The other corrections stay in their test owners: `tests/hooks/dependencies.nix`
must set the fixture file proxy at the ordinary goModules derivation's effective
pre-download override point, after buildGoModule's direct-proxy default, while
retaining proxyVendor and its fixed-output hash. No network/cache fallback or
hand-built replacement for the consumed goModules output. In
`tests/hooks/config_test.go`, capture Nix stdout and stderr separately, decode
only complete successful stdout as JSON, and retain stderr for diagnostics.
Do not strip warning-looking text from mixed output or suppress warnings to make
JSON parse. These fixes require a new checked/reviewed candidate and selected
installed run; neither the diagnosis nor earlier unit successes is a batch pass.

#### Lefthook startup: separate private runner repository

The corrected-selector CURRENT719 run at immutable `a2bec2eb` failed with native
status 1 after 17.1945177372545 seconds, after prepare/trust/install and during
the initial actual commit. Its raw evidence is under
`/tmp/confctl-tooling-representative-v1/`. Lefthook's initial Git repository
discovery failed in the detached non-Git snapshot. This is a production
composition failure, separate from the earlier fixture/proxy/JSON failures;
scripted Invoke success did not establish this boundary.

**Selected implementation for imp5:** leave the captured snapshot non-Git and
unchanged. Give Lefthook a separate, fresh `runner` directory beneath the existing
owned control directory. Register its directory identity in control.known before
any child can populate it, using the existing creation/cleanup pattern. After
trust approval/rechecks and before Lefthook, initialize that empty directory with
the already identified `ToolSet.Git.Program` through the existing joined Invoke:
`git init --quiet --template= --initial-branch=confctl-hook-runner .` with Dir set
to runner. Use the finite private environment, no inherited Git controls, and
GIT_CONFIG_NOSYSTEM=1/GIT_CONFIG_GLOBAL=/dev/null. No template hooks, original
config, index, refs, objects, alternates, remotes or worktree linkage is copied.
Do not stage files or create a synthetic commit: this repository provides only
the runner's startup metadata, never file-selection authority.

Create `runner/lefthook.yml` exclusively from the already validated policy bytes;
keep it read-only after creation. Before launch recheck runner identity, a real
local `.git` directory (not a gitfile/symlink), and exact policy bytes against
FixedConfig/current trust. The fresh root contains only that policy and the
Git-created administration; no extra runner configs/source directories are
copied. Keep the existing snapshot/working-policy and context rechecks. Use
supported literal Lefthook arguments:
`run --force --no-auto-install --no-stage-fixed --skip-lfs PHASE`, with PHASE
limited to the existing pre-commit/commit-msg values, Dir=runner. Force ensures
the fixed checker command does not depend on this empty repository's file list;
the other flags prevent implicit hook installation, staged-file repair and LFS
hooks. Do not modify FixedConfig or persistent trust formats for these flags.

The runner environment still contains the existing private context binding and
the unchanged controlled PATH/tool identities. Its discovery ceiling is the
control directory, preventing parent repository discovery. **Do not set
GIT_DIR, GIT_WORK_TREE, GIT_INDEX_FILE, alternates, permissive safe.directory or
LEFTHOOK_CONFIG overrides.** Lower LoadPreparedTools/CheckPrepared keep reading
the existing validated context; Snapshot, Entries, Selected and HEAD still mean
the original captured staged content. Unchanged FixedConfig starts the lower
`check-prepared` OS process in runner. CheckPrepared explicitly dispatches every
formatter/Go child with Dir=validated snapshot and a fresh controlled environment
with its existing ceiling, not runner's Git metadata. Do not call os.Chdir or
change FixedConfig, add an override or change the context schema to move the
lower process. The absolute commit-message binding stays unchanged. No child recapture,
new context field, exported provider API, original-worktree fallback or `.git`
inside the snapshot is needed. This is the only change to working-directory
ownership: Lefthook starts in runner; semantic checks remain in snapshot.

Initialization failure/cancellation stops before Lefthook; preserve its actual
status/stderr in the returned error. Existing HookOutcome.Started continues to
mean Lefthook was started, not merely private Git initialization. Join every owned
child before normal control/snapshot cleanup. Runner is a registered owned
subtree, so reuse identity-checked recursive cleanup; retain refusal for a
replaced directory/symlink or unknown control-root entry. Do not expand cleanup
to the temp parent or original Git directories. This adds one concrete resource
owner, not a generic repository factory or a new cleanup scheme.

**Bounded source basis:** the installed output's locally read derivation binds
Lefthook2.1.5 to its upstream v2.1.5 source; its source store path was absent,
so the following tagged upstream files were read directly. In
[git/repository.go](https://raw.githubusercontent.com/evilmartians/lefthook/v2.1.5/internal/git/repository.go),
NewRepository requires Git root/hooks/info/admin paths and Precompute uses that
repository. [command/lefthook.go](https://raw.githubusercontent.com/evilmartians/lefthook/v2.1.5/internal/command/lefthook.go)
constructs it before loading config.
[cmd/run.go](https://raw.githubusercontent.com/evilmartians/lefthook/v2.1.5/cmd/run.go)
declares the selected flags;
[command/run.go](https://raw.githubusercontent.com/evilmartians/lefthook/v2.1.5/internal/command/run.go)
joins precompute and gates automatic synchronization, while
[config/load.go](https://raw.githubusercontent.com/evilmartians/lefthook/v2.1.5/internal/config/load.go)
loads main/local config from that repository root. This explains the route;
actual corrected installed acceptance remains required.

Imp5 owns runner.go plus focused runner/command/installed tests; no capture
selection/schema rewrite. First test actual pinned Git+Lefthook in a disposable
repo through RunHook: both hook phases reach the real lower checker, an invalid
staged source fails, partial staging remains intact, and empty unrelated staging
does not bypass author/message checks. Assert snapshot has no .git, Lefthook and
the lower OS process run in the isolated runner, validated context still names
the snapshot and all formatter/Go child Dirs are that snapshot. Assert runner has
no original Git authority, and original index/config/
hooks/ref bytes stay unchanged by the inner run. Exercise init failure, checker
failure, cancellation, runner-root replacement/foreign control entry and cleanup.
Then rerun the corrected installed fixture and CURRENT719 through the required
watcher after quick checks, commit and affected-lane review. Passing rev-parse
alone is not acceptance; require the actual fixed checker and semantic child
path to run. Preserve all previous failures and report new results separately.

### Commit-message comment prefix — finite supported behavior

The entry adapter passes a **literal configured prefix** to CheckMessage. Default
to `#` only when neither `core.commentChar` nor `core.commentString` is configured.
Accept a nonempty custom character/string unchanged, including multibyte or
multi-character commentString. Resolve applicable assignments through the declared
Git's normal config scopes/includes; when both alias keys occur, use the last
applicable assignment in Git config order, not an unconditional commentString
priority. Preserve the value's bytes without trimming or taking its first byte.
Explicit empty values and config-read errors refuse rather than becoming defaults.

For literal `auto`, pass **`auto` unchanged**. This deliberately retains the
predecessor's literal treatment; it does not claim to know the automatic character
selected internally by Git. No message-content inference, guessed `#`, second
Git cleanup pass or additional hook phase is added. Consequently a line beginning
with `auto` is excluded by the existing prefix check, while a line beginning with
Git's automatically selected character is not excluded by that rule. Document
this finite limitation in the hook guide. Git still owns its own final cleanup.

This supersedes T2's instruction to resolve auto to an unavailable actual prefix.
Keep the current CommentPrefix field/context schema, trust flow and checker
algorithm; adjust its misleading resolved-prefix comment/error wording only as
needed. Do not rewrite the commit message. Tests cover absent/default, custom
character, multi-character string, both-key order, explicit empty/read error,
and literal-auto versus `#` lines, retaining existing error/advisory exit policy.
No package or unrelated test gate follows from this decision.

### Prepared child ToolSet seam — approved finite API

Approve one exported helper:
`LoadPreparedTools(ctx context.Context, input PreparedInput) (ToolSet, error)`.
It serves the lower command `check-prepared PHASE`; it neither discovers the
upper bundle nor accepts a new tool/config path argument. The command accepts
exactly one valid phase, constructs PreparedInput from the existing
`CONFCTL_HOOK_CONTEXT`, `CONFCTL_HOOK_CONTEXT_SHA256` and
`CONFCTL_HOOK_MESSAGE` values, and rejects missing/malformed input (including a
noncanonical 64-lowercase-hex digest). It then loads tools and calls the existing
`CheckPrepared(ctx, input, tools, invoke)` with that same input.

The loader must:

1. Honor cancellation and reuse the existing private regular-file reader,
   digest comparison and canonical context decoder. Validate the trust-record
   schema **before** `toolsFromRecord` indexes its tool rows. Do not export the
   private record or add a receipt/context format.
2. Reconstruct the ToolSet with `toolsFromRecord`, then reuse the complete
   `validatePrepared` checks: phase/message, trust digest, tool/child binding,
   owned control/snapshot identity, entry/policy coverage, exact FixedConfig and
   extra-config refusal. Extract a small shared private reader if needed; do not
   copy the validator or add a second policy engine.
3. Obtain the running executable independently through `os.Executable` and
   physical path resolution, never argv[0], PATH, environment or a context-supplied
   self path. Require it to equal `tools.Checker.Resolved`. Reuse
   `identifyLocalTool(ctx, tools.Checker)` to verify the declared output/program
   confinement, executable and digest; reject failure or identity mismatch.
   This relies on the existing immutable-store assumption, not a claim to verify
   loaded memory against a hostile same-user/root actor.
4. Return a copied ToolSet only after those checks. Invoke no checker/tool, capture
   no Git snapshot, publish no trust and close none of the parent's resources.
   CheckPrepared retains its own digest/full validation before dispatch, so a
   changed context between load and check refuses. No fallback on loader error.

RunHook remains the authority that compares the operator-approved receipt and
fixed upper ToolSet, rechecks them, and launches the exact lower checker through
the fixed Lefthook policy with a private prepared context. The child borrows this
validated invocation. A context plus its hash is an integrity binding, **not an
authenticated trust grant**: reconstructing tools from it is not an independent
approval of those tools. Direct check-prepared use does not establish or refresh
trust. Preserve the existing cooperative local-operator boundary; this seam does
not claim to prevent a user who can replace the context and launch environment
from bypassing their own hooks. Normal installed hooks must still enter RunHook.

Focused tests: valid pre-commit and commit-msg prepared inputs with the same
findings/results as CheckPrepared; malformed/truncated tool rows refuse without
panic; wrong hash/phase/message and altered policy or snapshot refuse; another
checker path or digest refuses even with an otherwise consistent context; context
replacement between loader and CheckPrepared refuses; cancellation and every
loader refusal leave invoke count zero and parent resources/trust unchanged.
Use existing fixtures and package-private test seams, not a new exported resolver
framework. One installed disposable-repository run must exercise the actual lower
executable through RunHook/Lefthook, including stale trust rejection. The existing
wrong-expected-ToolSet CheckPrepared test remains meaningful and is retained.
No application/shared-core edit or main-M1 gate follows from this tooling seam.

Quick checks cover docgen/checker packages and affected Nix formatting. Installed
checks then exercise clean Go shell entry/help/docs, real disposable Git commits,
initial/alternate-index/partial staging, hook/editor failure and retained lock/file
effects, trust refusal and explicit trust/install/restore. Verify output links and
manual content rather than exact roff/HTML layout. Check actual normal runtime
closure for Ruby dependencies while retaining explicit service/oracle tooling.
Ordinary CI uses this path and current action-version guidance; no configuration
repository or daily-update workflow edit outside the assigned repository.

## Milestone 2 — build/full status: startable adapter handoff

Start the adapter now in one isolated session worktree while implementer3 finishes
M1. Old B1 source/native/provider-before-edit gates are superseded by this reset;
normal code, quick tests and review apply. Public build/full status follow M1's
integration. No Bash/ABI provenance study is needed. Use the
[B1 composition brief](go-build-core-adapter-design.md) for operational ordering
and the **current prefix** of the
[login correction](go-production-login-provider-design.md), not its historical
logname proposal.

Current main observation (HEAD `5e3b34a`, M1 edits in progress): ordered
`generation.DecodeJSONValue`, readers/root identity, corrected `NixLiteral` and
checked captured-process/log ownership are present. **Writer, internal/build,
B1 tagged streaming and production login are absent.** The existing
`processWithTestConnectionLog` merges callback chunks; it is reusable capture
machinery, not the missing stdout/stderr-tagged B1 API. This is a current source
finding, not a new test result.

Reuse the owning deltas: B1a `e813d3d` supplies
`internal/generation/{write,current,reuse}.go`/tests, `CreateFlake`, `NewWriter`,
`Writer.Save`, `Writer.SetCurrent` and `FindReusable`; B1b `822b483` supplies
`internal/build` with `Plan`, `Run(hosts []string, c Callbacks) (Outcome, error)`
and `NewProgress`. Ordered JSON owner `88d4e290` is already represented in main:
use it in place. Import only missing corrected deltas, retaining main's newer
reader/formatter/logging code and the accepted malformed-rollback disposition.

Selected interfaces (new core adapter; private types stay in package core):

```go
func (e *Engine) Build(inv cli.Invocation, stdin, stdout, stderr *os.File) error
func (e *Engine) buildSelected(hosts []string, options buildOptions,
    ui buildPresentation, deps buildDeps) (build.Outcome, error)
func (e *Engine) StatusCLI(inv cli.Invocation, stdin, stdout, stderr *os.File) error
func processWithStreams(ctx context.Context, root string, argv []string,
    input []byte, chunk func(stdout, stderr []byte) error) (Result, error)
func productionBuildLogin() (*string, error)
```

`buildOptions` holds `MaxJobs, Cores *string` (nil absent, nonnil empty preserved)
and `ShowTrace bool`. Extract directly from the typed invocation; status adds no
new Nix options and uses absent overrides. `buildDeps` contains one run callback
matching the above stream route with Engine context/root bound, `Now func()
time.Time`, and `RootDir func() (string,error)`. Production RootDir calls login
then `ComputeRootIdentity(e.Root, login)` at each actual Writer demand. Tests
supply an explicit temporary root directory independently of the login value.
`buildPresentation` holds only the group/progress/close callbacks needed by Run;
plain serialized progress is sufficient. No live-view prerequisite or new UI
framework. Build selects/confirms once, rejects empty selection, then calls
buildSelected. Later status/deploy call buildSelected directly without another
CLI parse or build confirmation. Preserve complete/partial Outcome on errors.

B1-P extends the existing capture owner, not a second runner: route tagged
chunks through one serialized callback, retain full separate Result buffers,
nil-input behavior, one Wait and current cancellation/error ownership. Adapt
the old merged callback through this route. The error-returning callback above
supersedes the old void sketch so logging/progress-write failures propagate.
The build wrapper reuses current `processLogStart`, checked `logText` and
`processLogFinish`; do not replay captured output or replace current error
precedence with the older design's logger assumptions. Give every actual Nix
compatibility attempt a fresh progress parser; only successful tails flush.

The ordered Nix adapter binds Run's existing callbacks, literal argv, scoped
plan/settings/key caches, bounded compatibility fallbacks, one build timestamp
and authoritative post-build output evaluation. Preserve global-versus-instance
settings and absent/empty/auto option meaning. Save/reuse/current/root sequence,
root names, realpath namespace and partial effects stay with Writer. Implement
the already chosen Linux+cgo login: libc getlogin, C getenv(USER) only on null,
owned immediate copy/free; preserve nil versus empty. No os/user/logname fallback,
eager login or cached login. A !cgo build refuses only a reached production login
demand. Ordinary tests inject it; package checks exercise the declared cgo build.

**Minimal author split:** lead assigns one available retained implementer the
isolated adapter/import unit: missing generation/build owners, new
`internal/core/build{,_nix,_process,_roots}*.go`, login files/tests from the current
login brief, and the narrow `process.go` stream change with focused regressions.
Keep that change out of main until handoff; do not edit another owner's worktree.
Implementer3 alone imports/reconciles it after M1 and owns `StatusCLI`/`status.go`,
`cli.go`, registry/builtins, public tests and experimental package integration.
Implementer5 carries the cgo requirement to the normal package. No second main
owner or separate login team is needed; this paragraph makes no delegation.

For StatusCLI, preserve current selection/confirmation and reuse the existing
query/render owners. Absent generation builds via buildSelected, then reevaluates
current input metadata. Present `none` preserves today's no-build/no-target-
toplevel path; present named/numeric/current resolves stored inputs and toplevel
with the existing readers, including present-empty semantics. Preserve original
worker count before missing-host filtering, per-host query order/partial fields
and ordinary offline/outdated success. Keep `Engine.Status(ms, all) (string,error)`
as the existing none-mode compatibility entrypoint; extract shared query/render
internals only as needed. Wire StatusCLI once and remove the availability
restriction only when all modes work; do not change CLI declarations/defaults.

**Tiny acceptance:** compose the actual Run+Writer with fake Nix results, a fixed
clock, two hosts and temporary config/GC roots. Cover a new save and reuse, ordered
metadata, confirmation refusal/no child, a failed attempt followed by success with
no stale progress tail, and a late root/current failure preserving earlier files.
Add one fake-child tagged-stream/log-error/cancellation regression and scripted
nil/empty/error login with lazy call counts. Public status fixtures cover absent,
none and explicit generation, no duplicate build/prompt, and offline exit policy.
Run focused core/build/generation tests and vet in the declared Nix shell, commit
normally and obtain review; later run one tiny real Nix build/package and old/new
state-reader interoperability in disposable roots through a watcher if needed.
No production GC roots, activation or cleanup. These finite checks replace the
old prerequisite research; source-only preparation does not claim installed
build/status acceptance.

## Milestone 3 — parallel retained-adapter handoff

Imp4 prepares retention/GC and imp2 prepares deploy in separate session worktrees.
Reuse the accepted implementations below; ordinary adapter edits and disposable
checks can start now. No old source/native/provider gate, new scheduler or shared
dispatch edit is required. Lead assigns the authors; imp3 alone integrates public
CLI/registry changes. Existing helper and health reviews remain separate evidence.

### Imp4: generation rm/rotate and collect-garbage

Import RT1 `3d3a002` (`Writer.Remove`, `PlanRotation`) and private GC `c047020`
(`runGenerationGC`, progress/workers/tests), reusing imp1's B1 Writer dependency.
The [retention brief](go-generation-retention-design.md) and
[GC brief](go-generation-gc-source-design.md) own removal order, retention
arithmetic, three distinct caller policies and error/worker semantics. Their old
live-view-before-binding requirement is replaced by plain serialized progress.

Add these Engine methods, all returning `error`, each taking
`(inv cli.Invocation, stdin, stdout, stderr *os.File)`:
`RemoveGenerations`, `RotateGenerations`, `CollectGarbage`.
Own new `internal/core/generation_mutation.go`,
`generation_mutation_test.go`, `generation_gc_adapter.go` and
`generation_gc_adapter_test.go`, plus the imported RT1/GC files and focused fixes
to those owned files. No `generation.go`, `status.go`, writer/root implementation,
shared Process, registry or dispatch edits.

Reuse `SelectGenerations`, local readers, `generationStatuses` and existing
carrier/SSH routing. Local removal uses
`generation.NewWriter(e.Root, e.generationRootDir)` and `Writer.Remove`; tests
inject a temporary roots callback. Confirm the complete selection before effects.
For a unified record, local destruction precedes remote destruction; append its
changed host only after both succeed. Preserve earlier deletions on later error,
root-before-record deletion, current/rejected-record rules and no current repair.
Remote removal uses existing literal nix-env/carrier-env profile deletion and
full decimal IDs, not a native-sized conversion or a shell rm operation.

Bind `gcDependencies.Prepare` to reached settings setup and an Execute closure
using `SSHArgs` plus the shared tagged/logged captured runner with nil input.
Pass chunks into the retained void `gcExecute` feed; return synchronous log errors
from the new stream callback and let the existing task context propagate feed
failures. Keep one runner/Wait and the GC pool's drain/cancel policy. A small
mutex-protected textual gcView is sufficient, with `tty=false`; no terminal
framework or artificial flush delay. Preserve literal `nix-collect-garbage`,
signed worker/no-work behavior and normal failed-host aggregation.

Do not collapse caller policies: standalone GC filters runnable noncarried
machines without adding a managed filter; rm/rotate retain their own selection,
local/remote flags, post-removal carrier remap/dedup and collectGarbage rules.
In particular rm can call GC with an empty final task set, while rotate does not.
Default CLI names/options/confirmations/known exits remain unchanged.

### Imp2: deploy composition

Import private `internal/deploy` from `718a546`; consume its existing
`Prepare(Input) (Plan,error)` and `Run(ctx,Plan,Deps) (Report,error)`.
The [deployment brief](go-private-deployment-design.md) owns action/copy ordering,
activation/profile transitions, rollback handshake, reboot/wait, health retries
and accepted worker-count corrections. Implement:

```go
func (e *Engine) Deploy(inv cli.Invocation, registry Registry,
    stdin, stdout, stderr *os.File) (deploy.Report, error)
```

The registry argument is the already loaded invocation registry, not a new
registry scan. Own new `internal/core/deploy.go`, `deploy_process.go`,
`deploy_rollback.go` and matching tests (add `deploy_health.go` only if useful),
plus the imported private deploy files. No shared CLI/registry, extension,
status/query, health scheduler, build/root or Process edits. Return the actual
partial Report on failure; imp3 consumes its RetainLog independently of CLI status
and retains known argument, operational and hook-failure status mapping.

Select/validate action and confirm once, then call
`e.HooksFrom(registry, "deploy.prepare", selectedNames, inv)` once before either
build or stored-generation resolution, including copy-only. Stop on hook error
or nonzero status. The existing hook owner invalidates inventory/settings after
each subscriber; rebind original selected names to fresh machines afterward.
Build mode calls `buildSelected` directly with invocation options and a fresh
build dependency set; explicit generation uses existing local Build resolution,
missing-generation handling and confirmations. Preserve separate selected-machine
order and returned host-generation order when constructing deploy.Input.

| Existing deploy.Deps field | Concrete adapter binding |
| --- | --- |
| QueryTarget / CarrierName / AutoRollbackDefault | Existing queryWithInputs/statusConnection and machine metadata; request current/profile state only, no input-info query. Preserve nil/current and source default timing. |
| Copy | Literal nix-copy-closure, current captured/logged runner, task-local stderr progress; preserve per-command NIX_SSHOPTS nondefault-port behavior and ordinary failure versus infrastructure error. |
| Activate / SetProfile / SetCarriedProfile | Existing SSHArgs/machine routing with source action/profile argv; return the real normal success bool and propagate infrastructure/cancellation errors. |
| ActivateWithRollback / RebootAndWait | Implement the existing client handshake and wait policy in the owning deploy adapter, with owned child join; health success is not rollback connectivity confirmation. No invented deadline or check-file cleanup. |
| Checks / RunHealth | Reuse the accepted health adapter's selected-check construction and healthProcess, then `health.Run(ctx, checks, workers, deps)` with the already selected checks. Do not call public HealthCheck and repeat selection/confirmation. At reached nonempty health only, use the accepted CLI Integer grammar for deploy's text max-jobs; preserve original text for Nix. |
| Confirm / ChooseActivation / ChooseHealth | One retained input reader, existing answer/EOF semantics and source branch choices. Preserve retry-all versus retry-failed and keep-going; no extra prompt. |
| WithActivation / WithBulkCopy / Event | Direct scoped calls and serialized progress are sufficient; preserve body/error/cancellation and log lifetime without a new live-view prerequisite. |

An Event sink that writes must latch a write failure, cancel only the owned
invocation context and wait for Run to join before returning the error; never
turn failed output/logging into a successful deploy result.

### Shared seams: one author for each existing file

Imp1 owns `build_roots.go` and supplies exactly
`func (e *Engine) generationRootDir() (string,error)` for both B1 and RT1: lazy
productionBuildLogin then ComputeRootIdentity, every reached call, no caching.
B1's production RootDir callback is this method; retention only consumes it.
Imp1 also owns the tagged capture extension. Deploy's concrete non22-port copy
requires a command-local environment override, so use one underlying runner:
`processWithStreamsEnv(ctx, root, argv, input, env, chunk)` with the same types as
processWithStreams plus `env []string` before chunk. Nil env inherits; supplied
env is the explicit per-command copy. Existing processWithStreams delegates with
nil env. No global os.Setenv, second runner or independent Process patch by imp2/4.
The consuming adapter preserves checked logging and any copied Engine's logOwner
along with Log. Imp1 hands off the compiled seams once; other owners may prepare
callback tests meanwhile, but must not commit a dummy production binding.

Imp3 retains `status.go`, `generation.go`, shared dispatch/registry and
`extension.go`. Inspection found HooksFrom currently fixes Action to `switch`:
imp3 must correct **native deploy.prepare only** to carry the validated effective
action from the actual invocation (default switch; second argument otherwise),
preserving the existing no-origin fixture and other events. Imp2 supplies an
integration regression/handoff, not a duplicate hook dispatcher. Likewise any
thin export of the existing CLI Integer parser belongs to imp3, not a second
parser. Health's existing owner supplies reusable check/process helpers if a
small extraction is needed; imp2 does not rewrite health.go or its scheduler.

**Small fixture acceptance:** retention uses two disposable generations/roots and
fake remote tools: confirm refusal, local-then-remote failure residue, current
link unchanged, rotation policy and post-GC carrier dedup, one failed/cancelled GC
task with all owned work joined. Deploy uses two fake targets: prepare hook once
before build/resolve with actual action and fresh metadata; copy-only; ordinary
copy failure preventing activation; one-by-one ordering; partial activation,
rollback confirmation failure and health retry/keep-going/RetainLog. Exercise
scripted clocks and fake children, never a host reboot/activation/GC. Run owning
core/generation/deploy tests and vet with ordinary hooks; review coherent commits
before longer installed checks. Report remaining shared seams explicitly; source
or stub callback success is not installed operational acceptance.

## Public confirmation and retry cancellation — bounded source finding

**Accepted implementation, lead reconciliation:** imp3's unit is
`a16b6bee30de4d6c3fce7274a3decc9168199e1b`, tree
`4ba814a559554fde911156a63408f88ab564ee21`, imported exactly into MAIN
`24fb281e`. Reviewer0's final all-four/High review reports **NO FINDINGS** in
[the materialized final review](delivery-prompt-cancellation-review-final.md).
The finding below describes the earlier source baseline; the unit's source and
review are no longer pending. Later installed acceptance and the separately
observed exit-status difference are recorded below; they do not invalidate this
wakeup unit's review.

**Source finding at clean MAIN `8529dc7bd047a7e47463863a61228a902022bf66`:**
`test_connection.go:155–182` waits in `bufio.Reader.ReadString` without context.
Its public callers include test-connection, SSH/cssh, comparison, health, build,
status, generation removal/rotation/GC and deploy's initial confirmations.
`deploy_process.go:163–205` also discards the context passed to Confirm,
ChooseActivation and ChooseHealth before blocking in `deployChoice`.
`internal/deploy/run.go` supplies the context and stops on a returned error;
the adapter, not the deployment state machine, loses cancellation.

The normal `cmd/confctl/main.go:14–38` actually uses `signal.Notify` and a
cancelled context, rather than NotifyContext. It selects SIGINT=130/SIGTERM=143
only after `core.Main` returns. Cancellation cannot by itself release these
blocking line reads while an input pipe/terminal remains open without a complete
line or EOF. This is a concrete missing wakeup path in source. No new installed
hang, cancellation result or Ruby/Go runtime comparison was executed here.

The original Ruby files remain unchanged from `cc40679`: `bin/confctl`,
`lib/confctl/cli/{app,command,cluster}.rb`. `Command#ask_confirmation` and
`ask_action` use `$stdin.readline`; the command code does not install an INT/TERM
handler that turns interruption into a passive flag. Ruby documents
[SIGINT as Interrupt](https://docs.ruby-lang.org/en/3.4/Interrupt.html).
The locked GLI version is 2.22.2; its tagged
[AppSupport](https://github.com/davetron5000/gli/blob/v2.22.2/lib/gli/app_support.rb)
catches Exception and its normal handler uses
[StandardException's exit code 1](https://github.com/davetron5000/gli/blob/v2.22.2/lib/gli/exceptions.rb).
Thus a caught Ruby Interrupt/SignalException unwinds the prompt and normally
maps to 1 (excluding debug rethrow/custom changes). That is source evidence,
not an installed receipt, and it does **not** establish parity with Go's 130/143.
**Historical lead disposition for the wakeup unit:** this unit preserves the
Go entrypoint's SIGINT=130/SIGTERM=143 mapping. No silent remap or Ruby exit-parity claim belongs
in this fix. Later disposable acceptance records the actual original Ruby/GLI
status separately. If that demonstrates a known-exit mismatch, lead will select
a finite entrypoint correction with an explicit compatibility record and review.
That condition is now met by the following actual receipt; only the numerical
mapping decision is superseded by this new brief.

### Observed public signal exit compatibility — accepted correction

**Accepted source checkpoint:** application
`1ee0ad95e7155478c0fc5492350c336ef005b258`, tree
`80b8775c0019df02230ba1b31fb704fb5cee9c25`, changes only the normal entrypoint,
existing status regression and root's owning compatibility paragraph. Fixture
`421b21ceb9ae4cf6ff7404910caf189b1e91d0d6`, tree
`c2e9edefb7a3bae439d81d56a86c76bd3f1d51dd`, changes five numeric lines from491.
Focused Go/vet/Ruby checks and ordinary hooks passed (recorded message-width
warnings retained). [Reviewer0's final all-four/High report](delivery-public-signal-review-final.md)
has **NO FINDINGS**, accepted by lead; the
[packet](delivery-public-signal-review-packet.md) binds both exact ranges.

**Installed runtime passed:**
[public_signal_installed_v2](evidence/delivery-public-signal-installed-result-v2.json)
completed all stages0/512.926s on the exact reviewed app1ee/fixture421 pair:
23 passed and one expected independently rebuilt-pair skip. The
[six actual Go pipe/PTY rows](evidence/delivery-public-signal-observations-v2.json)
all reached the prompt and returned1/native signal null, matching the separately
recorded original Ruby observations. Dry-first/failed-health permission and
reverse-confirmation retained-effect/log/owned-child join checks passed. This
closes the finite observed exit difference without claiming all-phase Ruby or
remote-effect equivalence. Complete compact logs remain in
`evidence/public-signal-installed-v2/vm-logs.tar.gz`; root removed the settled
8GiB temporary tree.

**Earlier unavailable-input failure retained:** `public_signal_installed_v1` failed selection
evaluation (native1/26.22s), before image/VM, because the three selected old719
source/package/registry store inputs had been garbage-collected. This is an
unavailable-input failure, not an application failure or numeric parity result.
Root/imp4 recovered the exact outputs from committed configuration0c557149:
identity evaluation0/3.996s and realization0/22.716s, historical executable/
registry hashes matched and all three inputs rooted, with no source/config/pin
changes. The later v2 pass used the same old719/original bindings after this
recovery. The earlier v6 receipt below remains app81f/fixture491 only.

**Evidence and disposition (2026-10-15):**
[installed run v6](evidence/delivery-installed-acceptance-v6-result.json) used
application `81f853ffe8afa9e31681617f7f0b101538a47ccc` and fixture
`491db5c9a7e7304369d021c608c83106ae951292`: native0/426.506s, 23 passed and one
expected independently rebuilt-pair skip. The
[six raw original signal rows](evidence/delivery-installed-original-signals-v1.json)
all reached the confirmation prompt and returned **exit 1, native signal null**:
INT/TERM on empty and partial pipes, PTY TERM and terminal Ctrl-C. Go returned
130/143. Passing the fixture's separate expectations does not establish numerical
compatibility. The earlier malformed Ruby row and installed955 failures stay
failed. The user's preserve-known-exits contract justified the accepted correction;
its finite runtime confirmation is the later v2 result above.

**Source basis:** original `bin/confctl` calls `ConfCtl::Cli::App.run`;
`lib/confctl/cli/app.rb:13–23` exits with `cli.run(ARGV)`, and its `on_error`
callback retains the normal GLI handler. The actual original package's locked
GLI2.22.2 was read at
`/nix/store/z126jpcgqyvl5fmcddksr1aczyll0f27-confctl-deps/lib/ruby/gems/3.4.0/gems/gli-2.22.2/lib/gli/`.
`app_support.rb:90–94,224–240` catches Exception and extends it with
StandardException; `exceptions.rb:5–6` supplies exit 1. `GLI_DEBUG=true` rethrow
is a separate path, outside this ordinary CLI receipt. This supports the public
handled-error mapping, not a claim about every Ruby phase, signal or child.

**Accepted correction contract:** in `cmd/confctl/main.go`, keep
the existing INT/TERM notification, received-signal channel and send-before-cancel
order. After `core.Main` returns, the existing `case <-received` sets `code = 1`
for either signal instead of choosing 130/143. Leave the no-receipt branch and
`os.Exit(code)` intact. No prompt-specific flag, new context-cause type, signal
framework, immediate exit or numeric 130/143 rewrite is needed. Retain the
accepted borrowed-input wake/join path, serialized confirmation, process cleanup,
retained failure logs and `core.Main`'s deferred log close before final exit.

`internal/core/cli.go` continues to classify operational errors as 1 and usage
errors as 64, preserve success 0, and return extension/explicit deploy-hook codes
at their existing boundaries. When the parent receives no signal, preserve those
forwarded values, including 23/130/143. A child's own signal/exit is not a parent
signal receipt. Leave `Result`, `commandCapture`, its private `captureCause`
ownership and machine/helper protocols unchanged. Parent cancellation does not
undo completed copy/activation/state effects, prove a remote command stopped,
or authorize signalling detached/unowned processes. Existing precedence remains:
a received parent signal selects the public cancellation result after cleanup.

**Finite acceptance and ownership:** imp0's accepted fixture updates only the
relevant expectations in `tests/delivery/installed_driver.rb`:
the six Go initial-confirmation rows, dry-first/health permission and reverse
confirmation cancellation require exit 1/native signal null. Keep the original
Ruby rows as independent raw observations and retain every existing prompt,
open/partial-input, no-later-effect, retained-log and owned-child cleanup oracle.
Do not change the actual child-signal tests, synthetic NotifyContext helper
semantics or unrelated numeric assertions to manufacture agreement. No-parent
forwarding of 23/130/143, success 0, ordinary error 1 and usage 64 remains the
contract. Imp3's accepted `log_process_error_test.go` table covers unchanged
no-error forwarding of 0/1/7/23/64/130/143 and cleanup-error precedence;
it is helper coverage, not an actual entrypoint runtime test. The entrypoint
quick check compiled with no test files, and focused status/cancellation tests,
affected vet and fixture Ruby static checks passed. Lead's fresh watcher completed
the actual reviewed-pair pipe/PTY and cleanup/effect checks successfully in v2. The reviewed
9fb+IRF1 fixture unit and app81f/fixture491 receipts remain valid for their exact
versions; the v2 runtime receipt is separately bound to app1ee/fixture421.

No CLI/options/state/API or deployment ordering changes. Rolling back this
executable to app81f restores its earlier 130/143 mapping without state conversion.
Keep the correction with the normal entrypoint's final composition owner in the
proposed history, and its installed assertions with the post-composition fixture;
do not rewrite the accepted after-J wakeup unit's historical outcome. Imp3's
refreshed recipe folds this accepted source into17 and fixture assertions into18.
Root owns the separately selected reconstruction and runtime work; architect0
only reconciles these two design documents.

### Implementation brief for the accepted prompt unit

Reuse the existing plain-line operation `linuxGenDataLine` in
`gendata_prompt_linux.go:48–79` unchanged. It already reads bytes through
`inputWait`, retains the caller's buffer, preserves partial-line/EOF results,
joins the notifier and closes only acquired wake-pipe ends. No password editing,
termios change or UTF-8 admission is part of that plain-line operation.
Use a small private callback, not a new input framework:

```go
type commandLine func(context.Context) (string, error)
func linuxCommandLine(stdin *os.File, input *bufio.Reader) commandLine
func testConnectionConfirm(ctx context.Context, line commandLine, out io.Writer) error
func deployChoice(ctx context.Context, line commandLine, out io.Writer, choices string) (string, error)
```

`linuxCommandLine` is an inert closure over the original borrowed file and the
one retained buffer, calling `linuxGenDataLine` with the existing native
Pipe/Poll/Byte/Wake/Close operations. The existing inputWait notifier is the
only added concurrent activity and is joined on every return. There is no
goroutine blocked in a second ReadString, stdin close/dup replacement, deadline
or nonblocking-flag mutation, global directory change or terminal-mode change.
Do not change inputWait or the gen-data protected-input semantics to fix this.

Capture the file **before** wrapping it in bufio. Construct one reader/callback
per command and pass that callback through private helpers/dependencies. Compare
keeps exactly the same reader for its later Basic pager; deploy retains one
reader for all initial confirmations and interactive rounds; status retains it
across repeated confirmations. Never try to discover an fd inside a bufio.Reader
or create a new reader for every line. Retain existing exported Engine method
signatures. For their generic io.Reader entrypoints, raw `*os.File` gets the
native route; deterministic reader fixtures get an explicit synchronous callback
using their retained buffer. Such generic-reader tests do not establish that an
arbitrary blocking io.Reader can be interrupted. Every real public stdin path
must select the explicit native file/buffer binding, including paths whose
private helper currently receives only a bufio.Reader.

Thread `e.Context` to ordinary confirmations and the **actual callback context**
to deploy Confirm/ChooseActivation/ChooseHealth. Check cancellation before
emitting a new prompt and after a successful/EOF line result before accepting a
choice. Preserve a reached non-EOF read or output error as primary; do not turn
it into EOF/refusal or overwrite it with a later cancellation. Cancelled partial
input is never accepted as permission. A simultaneous complete line/signal has
no invented total ordering, but cancellation already observed before permission
prevents the next phase/retry. The existing process/deployment context guards
still own subsequent effects; completed earlier effects are not rolled back.

Keep each prompt's existing parser/return policy: testConnectionConfirm accepts
case/strip-compatible `y`/`n`, repeats blank/invalid input, accepts a valid partial
last line at EOF and returns `end of file reached` on empty EOF; `n` remains
`Aborted`. Deploy keeps exactly its existing `yn`, `ysa`/`ysar` and `crfa` choices
and caller-owned skip/abort/retry effects. No timeout, implicit default, extra
confirmation or `--yes` acquisition is added. Preserve buffered suffixes such
as `y\nQ` for Basic and `y\nr\n` for later choices. Match current cleanup error
precedence of linuxGenDataLine; do not silently discard a failed wake/close.

One additional reached public edge belongs to this same fix:
`extension.go:178` calls `Engine.Confirm`, whose separate ReadString is at
`engine.go:239–263`. `Invoke` later waits for reverse handlers at line324, so a
blocked confirmation can also hold extension cancellation open. Keep
Engine.Confirm's bool/EOF/yes/always semantics distinct from the ordinary
Aborted-returning helper. Factor its body into a private context/line form;
its exported wrapper uses `e.Context`. The supervisor binds one retained reader
and a dedicated, context-aware one-token prompt gate per invocation, then uses
the handler context. Hold that gate across prompt+read, not the machine/cache
mutex; release it on every return. This serializes core reverse prompts without
parallel readers or a new protocol. Hooks still refuse prompts before input
access. Existing extension child, protocol cancellation and WaitHandlers owners
remain; no FD3/4/schema/service change or claim about an extension independently
reading inherited stdin is made.

**Owning assignment:** imp3 owns the accepted isolated core unit, including the new
`internal/core/command_line{,_linux}.go` helper and prompt-call changes in
`test_connection.go`, `ssh.go`, `compare.go`, `health_cli.go`, `build.go`,
`status_cli.go`, `generation_mutation.go`, `generation_gc_adapter.go`,
`deploy.go`, `deploy_process.go`, `engine.go`, `extension.go`, plus focused
owning tests. Imp3 coordinates shared Engine/extension changes; this is one
coherent assignment, not parallel edits to these files. Existing gen-data and
inputWait files are reused, not refactored. The separate `confctl-hooks` trust
prompt and IPC/protocol ReadString calls are outside this bounded correction;
do not replace all reads by search. No application edit is performed here.

### Finite acceptance prepared by imp0, not run by this design

Unit tests cover cancelled-before-read/no pipe acquisition, blocked/partial line
cancellation, EOF with/without a last line, refusal/invalid-repeat, writer/read
error precedence, queued second line, and notifier/owned-end cleanup. Keep the
existing pager suffix, gen-data inputWait and checked-log tests. Use actual
owned pipes for wait/borrow checks: keep the producer open during cancellation,
then prove the borrowed input still works afterward; no sleep-only success.

For acceptance, launch the **normal CLI executable** with confined evaluator/
SSH/activation/health fixtures, not only the test binary's NotifyContext wrapper.
Use an owned pipe or disposable PTY; wait for an observed prompt, retain both
parent-side endpoints, signal the CLI and join it with a bounded deadline.
The test's timeout cleanup is only a failure path and never a passing result.

| Actual process cell | Required observation |
| --- | --- |
| Initial test-connection confirmation, pipe | SIGINT and SIGTERM while empty, plus a partial `y` without LF with writer still open; bounded exit, current wrapper status recorded, no SSH command after prompt, retained failure log. |
| Initial confirmation, PTY | Explicit SIGTERM and terminal-generated Ctrl-C under the fixture's foreground process group; no added terminal-mode mutation, prompt cancellation without newline, terminal/input endpoints remain test-owned. |
| Deploy dry-activation retry permission and failed-health retry permission | Reach the existing dry-first `Choose [ysar]` after one successful dry activation, or `Choose [crfa]` after one failed health probe; cancel before permission. Use the exact fixture correction below. Earlier effects remain, no later activation/health round/copy occurs, and all owned children are joined. |
| Buffered and ordinary input | Owning actual-PTY tests prove `y\nQ` reaches Basic; the installed comparison case follows the explicit pager coverage disposition below. Multiple queued deployment choices remain ordered; yes/no, invalid retry, empty EOF and valid final partial line retain their existing outcomes. |
| Extension ui.confirm | Fixture extension requests reverse confirmation then awaits its reply; cancel while prompt waits. Core notifier, reverse handler and owned extension child all finish; concurrent reverse prompts serialize or cancel without a second stdin reader. Hook requests still refuse. |
| Original Ruby/GLI comparison, separate receipt | Use the existing explicit original Ruby oracle lane with its locked GLI, normal entrypoint and confined fake effects. Reach an actual confirmation/retry prompt with an owned pipe or disposable PTY; send SIGINT/SIGTERM, including PTY Ctrl-C in the fixture foreground process group. Keep input open, join with a bounded deadline, and record raw exit/signal status, output and effects for each cell separately from Go. Do not force a 1/130/143 expectation from source or alter Go's mapping in this wakeup unit. |

For the other ordinary command families, focused caller tests establish that
the public file/buffer/context binding reaches the same helper; do not multiply
effectful platform/VM cases. Preserve reader/write/log errors and existing
operation cleanup results. Imp0 may prepare these fixtures now; actual launches
wait for lead's corrected-candidate selection, quick checks, commit/review and
fresh watcher for uncertain-duration runs. No production host operations,
operator stdin/signals, host GC/activation or framework/provenance work.

## Final installed acceptance — finite imp0 task

Lead may assign implementer0 one isolated acceptance branch containing only new
`tests/delivery/packages.nix`, `tests/delivery/installed_driver.rb` and
`tests/suite/delivery_installed.nix`. Use existing `tests/make-test.nix` and its
RSpec-style runner; no general harness, product edit or old Expected rewrite.
Read the existing carrier/netboot and auto_rollback suites for fixture layout,
but do not run their real boot/activation scenarios as this task. Dependencies
are accepted helper assembly `4a01fc2` over M6 `eb961521`, accepted delivery tests
`9b91634`, and the final reviewed CLI/tooling plus operation-adapter imports when
available. Start helper fixtures now; add CLI cases as those commits arrive,
without freezing fingerprints or making incomplete main block helper progress.

Use ONE disposable fixture VM through the declared test runner for every
effectful installed case. All profiles, GC roots, config/check/temp files and
HTTP trees belong to that VM/test root. Never mount the host's `/run`, profiles,
GC roots, configuration or home into it. Fake activation, SSH, copy, GC, reboot
and kexec commands record literal argv/effects and reject unexpected calls.
For fixed absolute helper paths, arrange fixture files at those paths **inside
the disposable guest only**. No kernel activation, reboot, kexec load or real GC,
even in this fixture. No silent host fallback if the runner is unavailable.

| Installed component | Small actual fixture route and acceptance |
| --- | --- |
| carrier-env | Import its existing package with a recording `onChangeCommands`; provide fake nix-env in the guest's controlled PATH. Exercise temporary profile set/delete, callback after success and callback failure retaining the first effect. |
| auto-rollback | Execute the package's file output directly, not a guessed bin path. Guest `/run/current-system` and requested toplevel point to fixture trees whose switch-to-configuration records only. Verify switching/switched/confirmed handshake, confirmation unlink, timeout/rollback attempt and retained checkfile. |
| build-netboot-server | Import its package with existing configFile binding to guest-private roots/assets. Populate fixture `/nix/var/nix/profiles`; allow the guest-only lock path. Verify index/links/menu meaning, current generation, second build replacing roots and contained old-root cleanup. **Do not run this binary with --help:** it ignores argv and performs its build. |
| kexec-netboot | Import the package with fixture machineFqdn, the real manual producer and `pkgs.kexec-tools` replaced by a recording derivation. Serve known index/kernel/initrd on guest loopback. Verify selection, downloaded payload at fake load, literal kernel args, decline and partial-download cleanup. No real kexec executable is reachable through the binding. |
| Normal confctl | Use the actual normal package for installed help/version, registry/CLI syntax and docs/notices checks. For operations, import the same package with explicitly supplied fixture tool packages using the existing experimental fixture-package pattern; do not rely on PATH to outrank wrappers. Exercise disposable config/inputs Git commits, comparison, build/status, one retention/GC route and deploy copy-only plus fake activation/health failure after integration. Preserve confirmations, machine payloads, state and known exits; assert effects instead of terminal goldens. |

The four ordinary x86 helper packages already built remain the installation/
closure observations recorded by lead. Fixture-bound outputs are separately
labeled: they exercise installed code with confined tool/config bindings, not
actual fleet actions or proof that a fake command implements Nix/SSH/kernel
behavior. Reuse existing fixture tools and data; add only missing recorder cases.
For the CLI tool overrides, retain the same application source/build flags and
wrapper construction. Exact dependency injection belongs in packages.nix, not
new production CLI flags or environment backdoors.

**Representative interoperability:** reuse `internal/generation` reader/writer
adapter fixtures: old Ruby-created flakes record read by installed Go; Go-created
record read by the existing explicit Ruby oracle adapter in the guest; reuse
preserving metadata and a later failure retaining earlier current/root effects.
Use old netboot index fixtures with installed Go kexec, and inspect new builder
JSON/URL/link/kernel-argument fields with the existing old-consumer adapter or a
finite isolated old reader. If an old consumer cannot be safely isolated, report
that cell unrun rather than execute it on the host. No Ruby dependency enters the
normal CLI/helper closure just because the separate oracle lane uses Ruby.

**Platforms:** evaluate the existing normal CLI and all four helper derivations
for declared x86_64-linux and aarch64-linux with the current lock; preserve
per-machine package sets. Reuse applicable successful x86 outputs, then build
changed final outputs. Have the watcher realize the aarch64 outputs via an
available supported builder or substitution; report actual builds separately
from evaluation and cache availability. Run the finite installed fixture on
x86 first. Do not claim aarch64 execution from evaluation/cross-build success;
run the same fixture on an available aarch64 runner or retain that explicit gap.
No pin change, kernel build campaign or foreign-binary host execution.

**Extensions/adoption:** reuse existing executable conformance/registry fixtures
with the normal package: valid source-bound registry, stale binding refusal,
rediscover and deploy.prepare action/names/options, then one netboot/runtime-
kernels site flow in a disposable configuration copy. Lead separately owns the
configuration repository's pin/SDK/site-registry/shell/hook adoption and rollback
assignment. Imp0 tests a supplied candidate; it does not edit that repository,
refresh production pins or deploy it. Existing extension/state protocols remain.

Quick: owning fixture syntax/format checks and existing relevant Go tests only;
ordinary hooks/commit, then lead review. Long/uncertain Nix evaluation, package
builds and the VM run go through the required watcher, with explicit package
arguments and no automatic full old suite. Stop unexpected kernel builds under
the verification procedure. Report a small per-component/platform table of
actual commands/results, fixture-versus-ordinary package identity and remaining
gaps. Final whole-module checks, branch/history review and feature publication
remain lead-owned; no merge, production cutover or session closure is implied.

### Residual acceptance seams — bounded final decision

**Current installed result:** reviewed app1ee/fixture421 completed all stages0/
512.926s with 23 passed and one expected rebuilt-pair skip in
[v2](evidence/delivery-public-signal-installed-result-v2.json). All six actual Go
pipe/PTY confirmation rows returned1/null, matching the separately observed
original rows. Dry-first/health, reverse confirmation, SystemPager and
new-index/old-Ruby-reader cells passed, with retained effects/logs/joins. The
[accepted correction](#observed-public-signal-exit-compatibility--accepted-correction)
therefore has finite installed confirmation. Earlier app81f/fixture491
[v6](evidence/delivery-installed-acceptance-v6-result.json) remains23/1skip with
the old130/143 mapping. Corrected-pair v1 still failed on unavailable old719
inputs before image/VM; exact recovery and the later v2 pass do not erase it.
No installed Basic, successful installed provider-TLS or ARM operational VM
claim follows. The earlier failed selection and its fixture policy follow as
history; for the accepted corrected executable, the cancellation expectations below
become1/null while all effect and cleanup assertions stay unchanged.

The earlier selection used application `81f853ffe8afa9e31681617f7f0b101538a47ccc`,
fixture `8b66277a8a1803f4d406c9c61f21b1a6b6bf4bb0` and original Ruby
`cc40679d267165aecfa569128438bb55fe910268`. Lead now reports the actual
installed955/app81f VM as **17 passed, 6 failed, 1 unselected**. The six initial
Go signal rows, reverse gate, helpers including new-index/old-reader, ordinary
29-command help/docs, six real Git commits, retention, deploy phases and old719
site flows passed. Six failures are currently diagnosed as fixture mismatches;
the aggregate run remains failed. This does not update separate race/build
results or select another run.

**Retry fixture correction — imp0, no product change.** Name the activation cell
"cancels dry-activation retry permission before final activation". Keep
`deploy -y -gselected --disable-auto-rollback --interactive --no-health-checks`
and add `--dry-activate-first`. Keep the existing single selected non-carried
host/generation and copy rule; remove the activation rule's exit-23 override.
Require the recorded `switch-to-configuration dry-activate` call to succeed.
Answer the copy `Choose [yn]` with `y`; wait for the **first** actual
`Choose [ysar]` and cancel with TERM while input stays open. Do not send `y` or
`r` there: this cell checks retry permission, not a completed retry. Before
cancellation require one successful copy, exactly one successful dry activation,
zero final `switch` activations and zero health probes. The held app81f recorded
exit143; the accepted corrected entrypoint requires1/null. Require an unchanged
effect trace, no new probe, retained failure log and joined owned
children. Preserve already completed effects; do not wait ten seconds for a
retry after an intentionally failed real activation.

The health cell keeps `deploy -y -gselected --disable-auto-rollback --interactive`,
without dry-first or `--no-health-checks`. Its activation rule succeeds; the
existing health probe returns7 against expected0 with timeout0/cooldown0.
Answer the reached copy `Choose [yn]`, activation `Choose [ysa]` and initial
health `Choose [yn]` with `y`. At actual `Choose [crfa]`, require one copy, one
successful final activation and exactly `health\n` in the probe marker; cancel
with TERM. The earlier app81f recorded exit143; the accepted corrected entrypoint
requires1/null. Require unchanged trace and the same single probe marker:
no second health round, later activation or copy. Keep all prior effect/log and
owned-process cleanup assertions. Health was not reached in the failed combined
example; source supports this path, not a new runtime pass.

Source: `internal/deploy/run.go:680–790` offers activation retry only with
DryActivateFirst and returns error on failed final activation; its health loop
at 1000–1030 offers choices after a failed completed round.
`internal/core/deploy_process.go` maps those guards to `ysa`/`ysar` and `crfa`.
Original Ruby `lib/confctl/cli/cluster.rb:730–774,838–883` has the same dry-first
pre-activation retry and failed-health choice policy. Read-only image evidence
in `/tmp/confctl-installed-v4-diagnosis-v1/read-only-image-reads.json` records the
old fixture reaching `yn`, then `ysa`, then `activation failed`; it never reached
`ysar`. In that failed run, original Ruby signal row0 stopped before its prompt
because fixture clusterName was missing, so numerical comparison was then
unavailable. The later v6 rows and correction brief above supersede that limit.
Imp0 owns fixture expectations; lead owns review/run selection.

**Gen-data success/provider TLS: retained test coverage, not an additional
installed-only blocker.** The existing owners are imp2's
`internal/core/gendata_cli_test.go` and private `internal/gendata` provider tests,
plus imp3's `TestGenDataDeliveryMainTLS` in `internal/core`, documented in
[the public review packet](delivery-gendata-public-review-packet.md). The latter
already exercises six actual production-client/public-Main cases through the
owned loopback CONNECT proxy, private CA and existing TLS API fixture over
net.Pipe. Retain those tests on the final candidate and their generation-file,
ordering/partial-effect, status and secret-free-log assertions. The accepted
safe refusal/CLI syntax cells, normal package checks and these actual owning
tests together cover the required behavior at their respective boundaries.
Do not create a second provider/TLS harness solely to duplicate them in an
installed binary. Successful installed gen-data/provider TLS remains an explicit
unobserved end-to-end limit, not evidence of a defect or an extra release gate
by itself. No live vpsAdmin API, credentials, endpoint override or production
trust claim is needed. A concrete package/provider discrepancy would require
the owning imp3/imp2 correction and affected checks.

**Installed comparison pager — imp0 fixture correction and coverage disposition.**
The complete one-file driver correction at
`9fbf77de9c6e45c2c450807a12bc3d07ecd2558b` and IRF1 have closed step9 source-unit
review. The corrected fixture491 now passes the installed SystemPager cell in
v6 with unchanged application MAIN81f. The following contract retains that
bounded coverage; the earlier installed955 failure remains recorded.

`comparisonPagerEnabled` (`internal/core/compare.go:91–97`) requires both output
descriptors to be TTYs, nonblank PAGER and no `CONFCTL_TTY=0`. The inspected
pre-correction `fixture_env` has empty PAGER; `fixture_start(tty: true)` leaves stderr in a
regular file. Fixing those alone still cannot select Basic: `findPager` in
`internal/ui/pager.go:265–310` falls back to `cat`, and `nix/package.nix` prefixes
coreutils into the installed wrapper's PATH. A missing PAGER command or caller
PATH override cannot remove that fallback. No production defect follows.

Selected small launcher extension: add `tty_stderr: false` to `fixture_start`
and forward it through `fixture_run`. Require `tty: true` when enabled; send
child stderr to the **same existing PTY slave** as stdin/stdout. Precreate the
ordinary stderr capture as empty so the current waiter remains valid; for this
mode explicitly report merged PTY output, not separately captured stderr.
Keep the sole master drain/waiter and current owned-session cleanup. All other
callers retain separate stderr and current descriptor behavior.

For the installed comparison cell only, use `tty: true, tty_stderr: true` and
set PAGER (and GIT_PAGER for deterministic priority) to
`File.join(B.fetch('coreutils'), 'cat')` (that binding is the existing bin directory).
Keep `CONFCTL_TTY` unset, the valid generation
and real disposable Git history, and one queued `y\nQ` write. Assert the real
comparison marker, successful bounded exit and no residual owned child. This is
**installed confirmation plus SystemPager**, not Basic consumption of Q: rename
the case/result accordingly, and remove the unconditional `queued_input: true`
claim. Do not require a Basic page prompt or claim Q caused the exit.

Shared confirmation → Basic coverage remains with the existing
`TestComparisonDeliveryBasicAndCancellation` in
`internal/core/comparison_delivery_linux_test.go:417–459`: actual PTY, one
`y\nQ` write after confirmation, observed Basic prompt and absence of later
`r19` output. `TestCommandLineRetainedBufferAndEOF` separately checks the retained
suffix; it is not a substitute for that actual Basic test. Retain their existing
candidate results, without inventing a new run here. This source-backed coverage
disposition needs no special unwrapped-binary launcher, package variant,
production pager override or extra delivery gate solely for installed Basic.
Imp0 owns the fixture; lead owns review/check selection. The runtime claim is
limited to the separately recorded v6 SystemPager cell, not installed Basic.

**New builder index → old Ruby reader: reported passing in installed955/app81f.**
Lead's actual VM result now closes this previously unrun direction for the
selected fixture/producer/oracle. This is distinct from the six failed examples
and does not claim an old boot chain or physical PXE. The earlier proposed
bounded route below is retained as design context, not another blocker or run
selection. H3/H4 ownership remains in
[the helper design](go-helper-netboot-design.md): imp4 owns the producer/consumer
contract; imp0 owns the installed three-file fixture consumer.

Earlier proposed route: imp0 extends the existing installed builder example
in `tests/delivery/installed_driver.rb` after its successful build, using the
actual generated `machines.json` bytes. Feed those bytes, unchanged, to a small
offline method adapter executing the original Ruby index/selection bodies from
`nix/modules/confctl/kexec-netboot/kexec-netboot.rb` at selected `cc40679d`.
The existing helper design identifies discovery/index at 164–219 and selection
at 221–375; imp4 supplies the bounded adapter against those actual methods,
without rewriting the reader in the fixture or loading the top-level helper.
Use the existing explicit original-source/oracle Ruby dependency bindings in
the disposable guest, not bare Ruby or a new production package dependency.
Keep the adapter local to this fixture; no generic oracle framework or new API.

Reuse the example's two generations and explicit current selection; add a
variant only if needed to exercise the existing selected variant fields. Check
the old consumer's actual chosen machine/generation/variant, URL strings and
kernel parameter array against literal fixture expectations. Stub only external
proc/fetch/download/process boundaries; index fetch returns the produced bytes,
and download/process calls must remain absent. No kernel load, reboot, network
provider or host `/proc`/profile access. Preserve the installed builder's existing
asset/menu/link/cleanup assertions. Missing methods/dependencies or a skipped
adapter leave this direction unaccepted. Record the exact producer/oracle and
runtime result separately; this proves reader/selection compatibility, not an
old installed boot chain or physical PXE. Lead selects any narrow fixture change,
review and watcher-run later; no extra run or source edit is selected here.

### Native ARM package acceptance — finite hosted CI extension

Lead reports that the aarch64 helper realization with `max-jobs=0` failed after
19.0145 seconds: dependencies substituted, but the uncached fixture outputs had
no available target builder. Keep that attempt failed; successful evaluation or
dependency substitution is not a completed package build. The selected route is
native GitHub-hosted ARM, not another local attempt, remote-builder assumption,
cross-build or binfmt fallback.

**Current result:** [hosted run 38748079475](evidence/delivery-assembly-native-ci-v1.json)
at exact `81f853ffe8afa9e31681617f7f0b101538a47ccc` succeeded on both native x86
and ARM through source/cgo, normal packages/rendering, all four fixture helpers,
installed hooks and closure checks. This closes the declared native CI build
scope below. It does not establish ARM operational-VM or physical-PXE behavior.
Original unavailable-builder and hosted policy-failure attempts remain failed.

**Proposed later owner: imp5 under a new lead release**, after its active R1 fix
and final assembly/review. Do not expand the current source hold. Change only
the existing `.github/workflows/go.yml` job and its short CI/platform notes;
execute the resulting jobs after the reviewed feature is published. No workflow
edit, build, dispatch, publication or runner reservation is performed by this
design. Keep existing action references unless a required compatibility change
is established. At implementation, follow the verification procedure's official
upstream latest-compatible action check; this brief does not select new refs.

Use `strategy.fail-fast: false` and these two explicit `matrix.include` rows,
with `runs-on: ${{ matrix.runner }}` and the existing bounded job timeout:

| runner | system | expected Go architecture |
| --- | --- | --- |
| `ubuntu-latest` | `x86_64-linux` | `amd64` |
| `ubuntu-24.04-arm` | `aarch64-linux` | `arm64` |

[GitHub's hosted runner reference](https://docs.github.com/en/actions/reference/runners/github-hosted-runners)
lists both labels and identifies the ARM row as arm64. The existing
[Nix installer](https://github.com/cachix/install-nix-action) supports Linux and
ordinary local builds; retain its normal positive/auto build
capacity, not the failed attempt's `max-jobs=0`. Set its supported
`enable_kvm: false` for this job; no VM suite is selected. Record the workflow
commit/run, runner architecture and native Nix system; refuse a mismatch with
the matrix row. Do not set GOARCH/GOOS to simulate the target or silently use
another host if the hosted label is unavailable. That lane stays unaccepted.

Both rows run the same finite current checks, with the matrix system substituted
for the presently hard-coded `x86_64-linux` attributes:

1. Use `devShells.<system>.experimental` for the existing root `go test ./...`,
   `go vet ./...`, gofmt and declared Nix-format checks. Require native
   `go env GOARCH` to match the row and `CGO_ENABLED=1`; verify the selected core
   CgoFiles include `build_login_linux_cgo.go`. Preserve the normal package's
   cgo-enabled build as well; the resolved derivation/build environment must
   use CGO_ENABLED=1, never the unavailable-login fallback. If the packaging
   owner needs to make that existing requirement explicit, the only additional
   path is `nix/package.nix`; no login implementation change follows.
2. Build `packages.<system>.confctl`, `confctl-docs`, `confctl-dev-tools` with
   the existing result links and `--no-write-lock-file`. Their dependencies
   include `confctl-docgen` and `confctl-hook-checker`; retain their checks.
   Build `checks.<system>.{docgen,hook-policy,hook-dependencies}` explicitly.
   Keep the existing installed-hook tests in disposable repositories, normal
   CLI `--help`, documentation-file and normal Ruby-free closure assertions.
   No shared or production hooks are installed.
3. Build **only** the four helper derivations from the existing
   `tests/delivery/packages.nix`: attributes `carrier`, `rollback`, `builder`,
   `kexec`. Import locked `nixpkgs` for the matrix system and supply the same
   checked-out flake source to that owner. Reuse its confined callback/config/
   fake-kexec bindings, with the fixture-only boot-data correction below; no
   new package family or flake API.
   A workflow-local `nix build --impure --no-write-lock-file --no-link --json
   --expr` may select the list from this existing owner using
   `f = builtins.getFlake (toString ./.)`,
   `pkgs = import f.inputs.nixpkgs { system = builtins.currentSystem; }`, and
   `p = import (f.outPath + "/tests/delivery/packages.nix")
   { inherit pkgs; src = f.outPath; }`, returning
   `[ p.carrier p.rollback p.builder p.kexec ]`. The earlier native-system
   check binds currentSystem to the row. Local-path evaluation is the only
   reason for `--impure`; do not refresh locks or inject host configuration.
   Retain derivation/output paths and build/check results for each output.
   Existing package check phases run normally. Do not invoke the installed
   helpers afterward, **especially not `build-netboot-server --help`**, which
   performs a build. Do not apply the normal Ruby-free closure assertion to
   these deliberately Ruby-backed fixture bindings.

This adds native package/cgo and included unit/CLI/hook-smoke acceptance on each
architecture. Report x86 and ARM results independently, separating evaluation,
realization/substitution and checks actually executed. Four fixture-bound helper
builds do not certify ordinary machine bindings or installed operational behavior.
The effectful guest fixture, mixed old/new state scenarios and deployment/
activation/GC/reboot/kexec behavior remain outside this ARM job and explicitly
unrun on ARM until separately selected on a supported runner. Keep `testSystems`
and the VM/KVM matrix unchanged. A queued, failed or skipped ARM job leaves the
platform gap open; an x86 pass cannot close it. Root's fresh watcher monitors
the published workflow and preserves the original unavailable-builder failure.

### ARM-CI-1 — fixture boot data without an x86 syslinux dependency

**Closed narrow correction, lead reconciliation:** ordinary amended CI commit
`a32ff9132113a87da6c7328e9ced6fe62e84812c` includes the MINI correction; step 9
is closed. The original immutable ARM evaluation retains its actual syslinux
refusal/status 1. Corrected evaluation of the complete four-helper list returned
ARM status 0 in 9.132 seconds and x86 status 0 in 5.839 seconds, with
`allowUnsupportedSystem=false`. These are evaluation receipts, not builds or
runtime. Exact import is MAIN `8dff03fc5dea6bc1949c7b5de8abc8f38f191a77`, tree
`6360222808147b9932716a8d76a437b14303dae1`.

**Retained design for imp0's separate minimal patch:** replace only
the fixture `netbootConfig.syslinux` value in `tests/delivery/packages.nix`.
Reviewer2 reports that the ARM helper-list import at `d0a906` reaches pinned
`pkgs.syslinux`, which is unsupported on ARM. Source inspection confirms that
`internal/netboot/tftp.go:45–50` uses this field only as the base directory for
seven data copies. `internal/netboot/profiles_test.go:39–41` already supplies
known `asset:<name>` bytes for those files. The installed fixture does not boot
PXE. This is a fixture data correction, not a new helper API or an ARM production
syslinux implementation.

In the existing `let`, define one `pkgs.runCommand` fixture data derivation for
**both** architectures, without a system conditional. Its output contains only
`share/syslinux/` and these seven regular files: `pxelinux.0`, `ldlinux.c32`,
`libcom32.c32`, `libutil.c32`, `memdisk`, `menu.c32`, `reboot.c32`. Use the literal
finite list and `printf 'asset:%s' "$name"` to write each file: exact ASCII bytes,
no trailing LF, no executable payload. Bind `syslinux = toString fixtureBootData`
in the existing JSON config. The derivation's builder is native to each selected
Nix system; its output data contract is architecture independent. No fetch,
cross-package syslinux, unsupported-platform override, metadata-check bypass or
fallback is allowed. Keep production helper code, module/syslinux bindings,
package signatures, workflow's four-output list and all other fixture bindings
unchanged. Comment that these bytes verify copying, not physical bootability.

**Current VM assertions:** extend the existing builder example in
`tests/delivery/installed_driver.rb`. After each of its two successful builder
runs, collect exactly these seven destination files beneath the current TFTP
root, require regular nonsymlink files and compare `File.binread` against the
literal expected `asset:<name>` map. Retain the first map before the second run
replaces/removes old roots; assert both maps in the outer example. Do not compare
the entire TFTP directory to seven names: its generated menus/subdirectories
must remain. Preserve existing generation/current links, kernel/initrd payload,
menu parameters, inputs-info, contained old-root cleanup and outside-sentinel
assertions. No new suite binding/export/schema is needed; change
`tests/suite/delivery_installed.nix` only if imp0's in-flight composition actually
requires it, not for this data field.

Imp0 owns these fixture files; no parallel author edits them. The narrow patch
has been imported separately from broader installed acceptance. Its earlier
expanded candidate `54407593979adb5628c7e9679cab65b5519b97b2` has now been
superseded by accepted `8b66277a` after IA-F1–F5/A1 direct step 9, imported into
MAIN `ea012b3e20c47c38c7142e52d98a466fe92346da`. That source acceptance does not
relabel prior VM receipts or establish new runtime results. Quick checks remain
the declared Nix formatter, Ruby syntax and ordinary owning hooks. The native
four-helper builds through the existing CI owner remain separate from the
completed platform evaluations, with platform checks enabled. A later selected
VM run must exercise the new copy assertions. Record evaluation, builds and VM
runtime separately; the prior VM receipt remains evidence for its old source,
not a pass for this changed fixture. No PXE boot, real firmware/syslinux behavior
or ARM VM execution is claimed. This design performed no evaluation, build,
runtime or application-source edit.

## Configuration feature adoption — startable imp4 handoff

The retained old configuration candidate is in the same-session
`worktrees/2026-10-09-evaluate-confctl-rewrite-language/vpsfree-cz-configuration`
checkout at `0c557149fd4e6e653cd876b16382559efbb548e4`, with exactly three dirty
preparation paths: `flake.nix`, `extensions/default.nix` and
`extensions/internal/site/protocol_test.go`. Preserve that branch/worktree and
the exact old719 pair. The isolated current-default base decision below now
governs the final candidate; imp4 edits only the separately released new worktree.
**Final site, generated pin and normal composition/consumer correction are
committed at375. Complete source/history review at85 found only Important C-F1;
lead closed it through the exact requested fix and step9 verification.** Package,
shell, alert, T3 and final installed adoption checks have passed. Configuration375
is published on the new `-go` feature branch with exact readback. The selected
delivery is ready, awaiting explicit named repository/master merge approval.
The old CLI `4cc0d95` and SDK `719363d` are historical inputs,
not the delivery candidate. Lead owns branch isolation, commits, publication and
final prose; no rewrite/reset of the published `0c` history. Lead supplies the
separate adoption branch carrying the required site implementation once; imp4
does not import legacy history into core.

### Final adoption base and caller contract — source-only decision

**Current default isolation executed by root.** Root created/registered
`vpsfree-cz-configuration-final` in this session on new branch
`2026-10-09-evaluate-confctl-rewrite-language-go`, starting at fetched
`origin/master` `130c22480fab70ac9b0d175df875d01f2c03d696`; a fresh fetch still
matches that base. The current HEAD is
`375b5a21c901d186a2f9c9428b2d7757b7a80411`, tree
`d56d6f345140cf077f47e534ba5724d1355de8c8`, with exactly three ordinary commits.
Unit3 folds the workflow and six caller/rule documents into the reviewed85
composition; the first two commits and parent537 are unchanged. Installed
adoption and publication are complete; default integration is not authorized.
Do not rebase, reset,
stash, commit or copy a whole tree over the original published0c checkout and
its three dirty paths. Retain its exact source/package/registry, old SDK719 and
public history independently. This is a configuration feature base choice,
not a fleet update or default integration. No branch/action was performed by
this source-only design.

**Actual checks and review checkpoint:** site tests/vet/gofmt and owning Nixfmt/
parse/whitespace passed. Two deliberate fakeHash discoveries returned native1
with distinct hashes; corrected dependency-only realization then passed0/2.214s:

| Dependency | Final hash |
| --- | --- |
| Application vendor | `sha256-vQEri/30XEzl44gN+FQLQtG1VoBbKb4B62d5ZbH332Q=` |
| Hook file proxy | `sha256-M1ix9UeBhJcf4a1cem90StSr7UxE5zdIDMPg/dXHh6A=` |

These are dependency results, not site package/registry/shell execution. All
three ordinary commits/hooks passed with TextWidth warnings retained. Old0c's
three-path dirty diff still matches the setup prefix2281beaf. Root applied the
plain-writing pass to owning output/trust/recovery docs without temporary
default-branch-policy prose. Complete inventory/equality/history and the
46321-byte full diff (SHA256
`1a990924e0df8333341af5aeda18ec2fe95401d35b8e0e86e198631d03469378`) are in
`evidence/configuration-final-root-v1/` and bound by the
[complete review packet](delivery-final-configuration-review-packet.md).
Reviewer0, saved Astra/xhigh/read_only, completed all four lanes/High, native
turn `01a140b4-1912-7d00-a868-dd8d7a7000c1`. The
[final report](delivery-final-configuration-review-final.md) contains exactly
Important C-F1 and no other findings. The old85 packet remains historical.
The amended375 full three-commit inventory and 54337-byte diff (SHA256
`8e7e23971cfa10437a96107d0b65a52e5e9a52eb84c6a76efb021542378d8423`)
are in `evidence/configuration-final-cf1-root-v1/`. Lead's
[step9 source verification](evidence/configuration-final-cf1-root-v1/step9-source-verification.json)
and [runtime closure](evidence/configuration-final-cf1-root-v1/runtime-closure.json)
close the exact requested C-F1 remedy without a confirmation rerun. Runtime
source, Nix, pins, SDK and handlers are unchanged. Workflow inverse equality,
YAML/six Bash blocks, documentation scope, quick checks and ordinary amend/hooks
passed. Actual package/shell/alert/T3 results and the final installed result
are distinguished below.

Preserve the expected discovery mismatches, sandbox DNS/socket failure and
initial evidence-format/freeze-scope/inspection-assertion failures separately.
Do not relabel those attempts as successful checks. The local core watcher's
reported0/75s lacks raw streams; the parent's mistaken duplicate realization
returned0/10.482s with actual JSON and empty stderr, recorded with a separate
caveat. Hosted b8 native CI remains actual package-execution evidence; neither
local observation supplies new configuration acceptance.

**Actual released dependency handoff:** accepted core
`b8a8f4bc8c0e156f284e0009c460270cd5247ceb` is published on the new core `-go`
branch, with original26c1/defaultcc40679 unchanged by remote readback. The
[public module receipt](evidence/final-feature-publication-v1/public-sdk-result.json)
binds these exact values to that published head:

| Field | Actual value |
| --- | --- |
| Version | `v1.0.1-0.20261015170350-b8a8f4bc8c0e` |
| Sum | `h1:pJe9X9RnmfmpQsJEyAHXRKGlt1dvSzUQyYUH/fHQPgU=` |
| GoModSum | `h1:7DPDEtyyh6HeQ/0d+/xnIxjWXKqW5TSsdVl1I6hwGis=` |

This is actual public resolution/download evidence, separate from retained719
Git ancestry. The committed site unit uses this SDK with moduleSource/proxy and
protocol-test preparations. Root completed the separate generated direct pin,
normal composition and owning prose. Root has completed review disposition,
selected acceptance and feature publication; default integration remains gated.

The complete old feature series above merge-base
`14cd296ad24cec0d62161f691c7d0374bda9e35c` is exactly three commits:

| Old commit | Final-candidate disposition |
| --- | --- |
| `c480db4ca9a9f535a57d0251c38136f8bd48299c` | Carry the configuration-owned site module, registry, package and tests once; update their initial SDK/dependency binding to the final published version before committing the new introduction. |
| `1a006b0d0caf0e953751ecae23eb351bf27214fe` | Omit the temporary raw `confctlGo`/4cc0d95 input and lock node. |
| `0c557149fd4e6e653cd876b16382559efbb548e4` | Reuse the site-output/registry concepts in the final normal composition; omit the obsolete prototype shell/package and its documentation. |

The full feature net diff is 12 paths (+1052/-8). Current master has no site
extension paths or README overlap; its only `flake.nix` delta from that base is
the `checks.${system}.alert-recipients` declaration. Its lock and other default
updates are retained as the base, including workspace, monitoring/docs, gems,
Nixpkgs and vpsAdminOS changes. The original source inspection found no apparent
extension-source conflict; root has since completed the three-commit composition.
Its remaining runtime checks are explicit above. The concrete hazards remain replacing master's lock with old0c and
losing its alert-recipient check when transplanting the old whole flake.

**Completed construction sequence:**

1. `bea717d23c883af70821ba36d707e9a9cb8c3afc` introduces the site module once,
   using the c480 seed, actual final SDK, moduleSource/proxy and retained 53-line
   action/origin test. Separate final vendor/proxy hashes are in that unit;
   old719 is never introduced and replaced in the new series.
2. `537701dcc84105b99e27357533381a3e79940b8e` is the normal generated direct
   `confctl inputs set --commit --no-editor` pin from7bee58a to published b8.
   Only confctl and its exact published transitives (`nixpkgs_2`,
   `nixpkgsUnstable`, `vpsadminos` lock nodes) change. Configuration caller,
   channels, root mappings and all other nodes remain unchanged, as recorded in
   `evidence/configuration-final-root-v1/pin-inspection.json`. No hand lock edit
   or unrelated channel update occurred.
3. `375b5a21c901d186a2f9c9428b2d7757b7a80411` composes the normal package,
   default/confctl-go aliases, explicit service-ruby, operational registry and
   hookGoModules with final owning prose. Alert-recipient and all existing
   checks/channels, `mkConfctlOutputs` and `impureEval=true` are retained. No raw
   confctlGo/prototype introduction or removal stream enters the final branch.
   It replaces the reviewed85 unit3 with C-F1's workflow and six caller/rule
   documentation corrections; the source/runtime closure is recorded above.

These are three logical final units (site introduction, direct pin, composition),
not a replay of the old pin/shell history. Normal hooks passed. Publication
readback preserved default130c. Before an approved integration, root applies the
ordinary fetch/rebase policy if default advances, rebasing
only this new branch under the ordinary policy. Preserve inherited default
updates; record any changed caller input, resolve actual conflicts and rerun
affected checks/review. Never combine old/master locks by hand or update
unrelated channels to satisfy this feature. Root owns isolation/commits/prose;
imp4 owns the released functional/dependency edits.

**Selected caller replaces the preparation's old-environment assumption.**
At130c, `inputs.nixpkgs` follows `nixpkgsStable`, locked to
`a033e66ab94a6bedf2c3d58d93a36319d3cbbbaf`
(`sha256-yvkDdToRZ4IgPc9tSBzzCYJvTLf8n5eE3rgUkpCuD5A=`). The unchanged caller
imports it for `x86_64-linux` with the Ruby3.4 overlay. Stable/staging/production
share that revision; unstable remains `55bfb4d7437bd4e09ab7cba58a43bd68eb310044`
and is not the development caller. This replaces the `1ffpr…`/Go1.26.8
assumption in the retained
[imp4 preparation](evidence/final-sdk-adoption-preparation-implementer4-v1/README.md),
which remains historical evidence, not an edited handoff. The construction above
also replaces its old-branch/prototype-retirement sequence; its public SDK,
vendor/proxy, trust and finite acceptance APIs remain applicable.

Use this `devPkgs` for site `buildGoModule`, dependency outputs and the supplied
`mkConfigDevShell { pkgs = devPkgs; mode = "tools"; ...; }`. Inspected core source
uses caller `pkgs.go` for shell/hook Go+gofmt and caller Git/Lefthook/Nixfmt/CC;
the normal CLI and lower checker remain the published core's own package outputs.
Do not replace the caller with core Nixpkgs or force the old compiler version.
The [current caller evaluation](evidence/configuration-final-setup-v1/caller-eval.json)
now passed native0/8.882s. Its
[exact identities](evidence/configuration-final-setup-v1/caller-eval.stdout) bind
a033 to `/nix/store/mcw86k11xl4bnd6mhb7b93l34kxr13lz-source`, Go1.26.8 to
`/nix/store/h3rc4y3szd0391wryw9hslrijdvni030-go-1.26.8`, Ruby3.4.9, Git2.54.0,
Nixfmt1.5.0, GCC15.3.0 and Lefthook2.1.5. The Go output matches the old receipt,
but the selected caller source is current a033, not old1ffpr. This receipt
establishes evaluated identities; later site tests/vet, dependency realization
and package/shell/registry checks passed as recorded here. Installed adoption
has now passed too. Use the declared builder/compiler with `GOTOOLCHAIN=local`,
without auto-download, operator-cache fallback or CGO workarounds.

**Actual finite acceptance after review:** the fresh service-Ruby profile passed
Ruby3.4.9/Bundler4.1.0.beta2, frozen locked install, ordinary Overcommit/RuboCop/
commit-msg install/sign/commit and local-bare push; the root lock remained exact.
The disposable fixture omitted the custom Nixfmt hook: it supplies no standalone
custom-Nixfmt result. That unchanged hook separately passed owning commits with
the same caller. Batchv1 remains overall1/100.54s at root's extra
`confctl --version` probe, whose source explicitly returns1/version unknown.
Required preceding commands passed; no application correction was made.
Additivev2 did not replay bootstrap/hooks: targeted normal CLI help and all
remaining stages passed0/241.289s. These cover CLI/site/registry/tools/proxy,
default and confctl-go aliases, service-Ruby, inherited alert-recipients and the
actual T3 offline module trust/staged/partial-staged/stale-manifest/restore lane.
All ten bound-source hashes match. New coherent source `rv1jxf…`, package
`d4j1…` and registry `b2zc…` outputs were separately indirectly rooted in Nix
and query-verified. Root removed the settled 78,416KiB/4,982-entry nested
Ruby/Git/cache fixture and bulk transient build roots; this records completed
cleanup, not a new cleanup action.

**Final installed acceptance and publication:** the
[actual result](evidence/final-installed-adoption-v1/result.json) binds app and
fixture `b8a8f4bc8c0e156f284e0009c460270cd5247ceb` with configuration
`375b5a21c901d186a2f9c9428b2d7757b7a80411`: **24 passed, 0 failed, 0 skipped**,
`expected_success`, all stages0/497.239s. Selection passed0/40.496s, image
0/220.517s and VM0/234.943s; both closure-query stages also passed. Ordinary
old719 and final-SDK pairs exercised binding refusal/restore, deploy switch/test
and partial state. The separately supplied rebuilt package/registry/source
completed the previously unselected rebuilt-pair case. Original-reader and
signal/owned-child checks also passed. Guest closure has 750 paths; the ordinary
CLI closure has 139 and no Ruby/Bundler matches. Fixture Ruby is excluded from
that ordinary-CLI assertion. Core's accepted native x86/ARM CI remains separate;
this configuration and VM declare x86.

The [verified archive](evidence/final-installed-adoption-v1/archive-manifest.json)
contains six logs in 61,583B. The
[cleanup receipt](evidence/final-installed-adoption-v1/cleanup.json) records
removal of the settled 8,590,733,312B allocated owned VM root after archive
verification, with no owned processes remaining. These are completed root-owned
actions, not new cleanup instructions.

[Normal SSH publication/readback](evidence/final-configuration-publication-v1/result.json)
now binds the new configuration `-go` branch to exact375/tree d56d6f34 and the
same three ordinary commits. Original public0c/default130c remain unchanged.
[Final local bindings](evidence/final-configuration-publication-v1/final-local-bindings.json)
show both final worktrees clean and the original0c worktree's exact three dirty
preparations preserved at ordinary-diff SHA256
`2281beaf83493b1656c1520bfeb88e4b0855adbb8716e94a551555b5c4d0c989`.
That receipt retains the incidental missing-PyYAML and unlike-diff-serialization
inspection failures with their ordinary resolutions; neither changed source.
No scheduled workflow was dispatched.

**Ready, awaiting merge approval:** selected acceptance and feature publication
are complete. The [final handoff](delivery-final-handoff.md) records the remaining
limits: finite observations rather than exhaustive command parity, no physical
PXE/ARM VM, successful installed gen-data TLS observation, production activation
or remote-stop certificate. Explicit user approval must name `confctl` and
`vpsfree-cz-configuration` and their respective `master` targets before integration.
No default merge, host operation, ref deletion or session closure is selected.

Rollback of adoption selects the retained old0c/719 source, executable and
matching registry explicitly; it neither downgrades master's fleet channels nor
undoes completed site-state writes. No schema migration, shared-hook migration,
production activation or default merge is selected. Core publication/SDK and
configuration implementation/pin/composition, C-F1 closure, feature publication
and selected installed adoption are complete. No Nix evaluation/build/runtime/network was run by architect0
for this reconciliation; the evaluated caller receipt belongs to root's setup.

The committed normal feature configuration route pins the existing
`confctl` flake input to the published final core head and uses its
`lib.mkConfigDevShell { system; pkgs = devPkgs; mode = "tools"; extraPackages =
[ siteExtensions.package ]; }`. Compose the registry environment and live
`CONFCTL_EXTENSION_ROOT=$(pwd -P)` with the existing shellHook, preserving it.
Expose the normal `confctl` package and candidate default shell; retain the named
`confctl-go` shell as an alias. Preserve the separate prototype on the old branch;
omit its import/raw `confctlGo` input from the isolated final branch. These are
feature-branch changes, not a production/default-branch cutover. Keep a separate, explicit
`service-ruby` shell with Ruby 3.4, Bundler/bundix and bundler-audit for existing
service tasks; do not inject Ruby bootstrap into the normal Go shell or remove
service Gemfiles, scripts or Ruby checks.

| Configuration paths | Owned change/interface |
| --- | --- |
| `flake.nix`, generated `flake.lock` | Final input, normal CLI/tools shell and package composition, explicit service-Ruby lane, existing site package/registry outputs. Use the final core's packaged hook tools and generated FixedConfig without a second checker or trust scheme. |
| `extensions/go.mod`, `extensions/go.sum`, `extensions/default.nix` | Published public SDK dependency and separately computed vendor/proxy hashes; retain `default.nix { pkgs; configSrc; }` with package/registry/fixtureRegistryTemplate and the prepared moduleSource/goModuleProxy outputs. No local replace or internal/core import. |
| `extensions/registry.nix` | Retain the two IDs, three handlers, public CLI declarations and finite bound-source list. Rebuild package and operational registry from the final candidate source after all bound-file changes. Never hand-edit registry hashes or use the empty-binding fixture registry operationally. |
| `extensions/internal/site/{site_test,protocol_test}.go`; optional `tests/confctl-go-adoption.nix` | Extend existing SDK/state tests only for missing adoption coverage; the optional Nix check composes existing package/registry fixtures, not a new runner. Handler/entrypoint changes require a concrete SDK compatibility need. |
| `README.md`, `extensions/README.md` | Imp4 supplies precise usage/recovery notes; lead owns the prose and commit. Shared hook/configuration files and service/host modules remain outside imp4's edits. |

Input updates use existing confctl commands: direct `inputs set` for the core
input; channel-owned dependencies use `inputs channel set <channel> <role> <rev>`
or `inputs channel update <channel> [role]`, never independent member-input bumps.
Only lead uses the `--commit` variants under its commit ownership. Generate lock
changes through the supported commands; no hand lock edits or unrelated channel
refresh. Preserve existing `mkConfctlOutputs` settings, channels and machine
module interfaces when consuming the new core. A new SDK version must be publicly
resolvable; updating a version string alone is not dependency completion.

**Finite acceptance:** run the existing site `go test ./...` and `go vet ./...`
from `extensions` in the declared Go shell, plus formatting and normal hooks.
Reuse core-owned `internal/core/{extension_registry_test,site_conformance_test}.go`
and imp0's `tests/delivery` installed route; imp4 supplies the candidate package,
registry and disposable configuration root, and does not edit their core owners.
Cover these four cases:

1. Normal installed `confctl` help/registry and the candidate shell select the
   final CLI/site pair. A matching copied root works; stale bound source refuses;
   rebuild restores use. Test hook install/trust/check only in a standalone
   disposable Git repository, never the shared checkout or a linked worktree's
   common hooks. Existing signature/refusal semantics stay intact.
2. A real disposable deploy invocation reaches `deploy.prepare` with actual
   default `switch` and one non-default action, original selected names, origin
   arguments/options including false/empty/default values, then fresh metadata
   before build/resolve. Fake later effects. Imp3 owns the core action fix and
   imp2 owns deploy composition; do not mask a missing fix in the site handler.
3. `rediscover.after-write` runs `netboot.rediscover`, producing the ordered
   non-carried node list in disposable `cluster/netbootable.nix`. Exercise
   `runtime-kernels update` and `runtime.prepare` against fake services and
   disposable `configs/node/kernels.json`: carried/manual versus deploy filtering,
   confirmation refusal, unselected-state preservation and one partial failure.
   Reuse the existing fixtures and FD3/4 SDK protocol, not production SSH/Nix.
4. Evaluate/build the changed CLI, site package, registry and shell checks with
   the current declared inputs; reuse imp0's helper/platform matrix. A fresh
   watcher owns uncertain-duration Nix/package/installed checks after quick
   checks, commit and review. Do not turn this into a fleet build, kernel build,
   hook migration or host activation/GC/reboot/kexec test.

Rollback is the previous reviewed configuration input/SDK/package/shell set,
with its matching rebuilt registry; completed site-state writes are not undone
by selecting an older package. Existing Ruby and Go readers must retain their
supported state compatibility. No schema change, service Ruby removal, live
shared-hook migration, production cutover or default-branch integration is
authorized. The exact final published dependency handoff gates pin adoption;
the selected current caller and finite checks above replace the old-environment
assumption. Old Bash/native/environment-provenance gates do not apply.

### Retained Ruby updater consumers — required unit3 correction

**Completed at375:** final reviewer0 report at85 found only Important C-F1.
Imp4 and root implemented the exact workflow and six-document remedy in the
ordinary unit3 amendment. Lead closed it through step9 source/runtime
verification; no confirmation review rerun is claimed. The design below records
the implemented boundary, while the earlier85 report and failures retain their
original scope.

**Source conclusion at frozen85:** the complete
`.github/workflows/daily-update.yml` has eight default-shell invocations covering
Overcommit install/sign, four `confctl inputs ... --commit` commands, the package
dependency-update Bash block and final Git push. `flake.nix` now makes the
default shell Go-only. Its explicit `service-ruby` already supplies the same
normal Go `confctl`, Ruby 3.4, Bundler, bundix, bundler-audit, Git, Nix, SSH and
nixfmt; it sets `BUNDLE_PATH`/`BUNDLE_APP_CONFIG` without installing gems.
`Gemfile` retains Overcommit and RuboCop, and `.overcommit.yml` enables the
Nixfmt/RuboCop hooks. The updater therefore needs an explicit Ruby environment
both for direct Ruby commands and for commits/pushes invoking installed hooks.
This was a static workflow finding; the scheduled workflow was not run.

**Implemented correction after the final review disposition:**

1. Imp4 changed only the workflow's eight existing `nix develop` calls to select
   `.#service-ruby`, retaining every command argument and their order. For the
   llm-agents call, retain `--accept-flake-config`, for example
   `nix develop .#service-ruby --accept-flake-config -c confctl ...`.
2. Before the two existing hook install/sign commands, the workflow adds one bootstrap:
   `nix develop .#service-ruby -c env BUNDLE_FROZEN=true bundle install`.
   This installs the committed root bundle without updating `Gemfile.lock`.
   Scope frozen mode to this invocation: no persistent Bundler setting or
   job-wide variable that would block the later intentional dependency update.
   Leave that block's Bundler upgrade, lock/install, re-sign, tests, audit,
   Bundix override, commits and package loop unchanged.
3. Root added one central rule in `README.md`'s development-environment section:
   Ruby service commands and commits/pushes using installed Overcommit need
   `nix develop .#service-ruby` and the installed root bundle. The same normal
   Go confctl is available there. Link the common-task `--commit` example to
   that rule; retain the default Go shell for its existing uses.
4. Root made these minimal live-caller corrections, linking to that README
   section rather than duplicating bootstrap or hook policy:
   - `docs/operations/newadmin-webui.md`: select `nix develop .#service-ruby`
     for the existing `confctl inputs channel set --commit` instruction.
   - `configs/vpsadmin/api/README.md`: change the parser-suite command to
     `nix develop .#service-ruby -c bundle exec rake spec`.
   - `docs/operations/codex-providers-aitherdev.md` and
     `docs/operations/workspace-coordination-aitherdev.md`: name the same
     profile where the generic configuration shell currently accompanies
     `confctl inputs channel set --commit`.
   - Repository `AGENTS.md`: retain the normal default-shell entry, and add the
     service-Ruby/README qualification for its `--commit` commands and Ruby
     checks. This describes the existing environment boundary; it adds no policy.
   Use `../../README.md#development-environment` from the operations guides,
   `../../../README.md#development-environment` from the API guide and
   `README.md#development-environment` from AGENTS. Preserve all host, rollout,
   provider, mail-parser/recovery and channel-command facts. Historical release
   records and remote Ruby execution receipts remain unchanged.

No flake/API/lock change or Go-shell bootstrap is needed. Preserve workflow
triggers, permissions, cache, GC-root setup, plain Nix evaluations, channel/update
semantics and push target. Keep every action reference unchanged; root's official
upstream verification is recorded in
`evidence/configuration-final-root-v1/action-upstream.json`. Do not install or
migrate hooks in a shared checkout. This correction belongs in configuration
unit3 (normal composition and its consumers), with imp4 owning the workflow and
root owning all prose/command/profile corrections, fold/commit and review.
The additional caller census is part of this same C-F1 correction, not a new
runtime or hook-migration work item.
Frozen85 remains the independently reviewed predecessor;375 is the current
remediated source with the same first two commits and parent537.

**Actual focused acceptance:** workflow inverse equality proves the eight
selectors and single bootstrap are the only command changes. YAML/six Bash
blocks, caller-document scope/links, quick checks and ordinary amend/hooks
passed. The fresh service-Ruby locked install, ordinary Overcommit/RuboCop/
commit-msg chain, local-bare push and targeted Go CLI help passed, with the lock
unchanged. Custom Nixfmt was omitted from the disposable fixture and separately
passed owning commits. The extra `--version` probe remains failed1; additivev2
did not replay bootstrap/hooks. Lead's
[runtime closure](evidence/configuration-final-cf1-root-v1/runtime-closure.json)
and the broader package/shell/T3 results above establish their respective scopes.
The scheduled updater and production push were not run. Final installed
adoption passed24/0/0 and feature publication/readback completed as recorded above. Recovery retains
old0c/719 and the prior reviewed composition; no state migration or default
integration is selected.

## Final history and unused-source reconciliation — lead assignment brief

Use imp2's [inventory](delivery-main-history-inventory-implementer2-v1.md) and
[full commit/path data](delivery-main-history-inventory-implementer2-v1.json)
as the starting map: 49 linear commits from `cc40679` through `9a5bb49`, not a
final assembled-branch inventory. The focused current-source check also covers
public deploy `c300dc2`; main advanced to
`f49454b12a52cd8d03966ee1f13f9851c7262861` during this investigation, adding the
manual producer, helper assembly, installed helper fixtures and Go documentation
generator. Those additions do not change the generic-UI caller result. Tooling
and later fixes still need to enter the final inventory. This is a design
decision, not a source edit, history rewrite or verification result.

### Remove the abandoned generic UI group, preserve active owners

**Decision: remove the four generic components together.** Current production
source has no caller of `ui.OpenLiveView`, `ui.NewFamilyProgress` or
`newLinuxLiveTerminal`; `MeasureFamilyProgress` is used only by that terminal's
progress adapter. Tests and a notice-install stanza are consumers, but do not
justify shipping an unused rendering stack. Earlier independent review remains
historical evidence, not a reason to retain it. No replacement UI is required.

Lead approved the cleanup and assigned **imp0 in an isolated branch**;
imp5 owns the coordinated package/docs reconciliation. The exact 21-file deletion set
at the inspected main tree is:

| Directory | Delete only these files |
| --- | --- |
| `internal/ui/` | `live_view.go`, `live_view_console.go`, `live_view_render.go`, their three `_test.go` files, `live_view_source.NOTICE` |
| `internal/ui/` | `family_progress.go`, `family_progress_multi.go`, `family_progress_render.go`, their three `_test.go` files, `family_progress_source.NOTICE` |
| `internal/ui/` | `family_measure.go`, `family_measure_test.go` |
| `internal/core/` | `live_terminal.go`, `live_terminal_linux.go`, their two `_test.go` files, `live_terminal_source.NOTICE` |

Three surviving logging test files reference the removed view. In
`internal/core/log_process_error_test.go`, keep `TestLogProcessSharedScopedOwner`
but replace its view with a direct `e.attachLog` callback: assert shared
root/scoped owner, borrowed byte delivery, metadata bypass, propagated callback
error, detachment and subsequent writes. Do not recreate UTF-8 line buffering.
In `log_process_error_linux_test.go`, replace the view in
`TestLogProcessNativeViewDetach` with a direct subscriber and keep the actual
temporary-log/raw-byte/close assertions. In `live_log_test.go`, remove only
`TestLiveLogActualDisabledViewLFAdmissionAndTailDrop` and
`TestLiveLogActualEnabledViewComposition`, whose subject is the removed view.
Keep its remaining raw-write, flush, callback, detach/concurrency and borrowed
storage tests, including `live_log_synctest_test.go`. Remove unused test imports.
These test-only adaptations belong to the same cleanup commit.

**Explicitly preserve** `internal/ui/pager*` and their width tables/notices,
`internal/ui/gendata_prompt*`, `internal/core/pager_basic_linux*`,
`process_pager_linux*`, `gendata_prompt_linux*`, `input_wait_linux*`,
`ssh_live_linux*`, `live_log.go`, `log.go`, `process.go`, their checked-error tests
and all active Engine/log/process interfaces. Concrete callers remain
`compare.go:80,253`, `gendata_cli.go:45`, `ssh.go:161`, `engine.go:49` and
`log.go:86`; Basic and the prompt both use `acquireInputWait`. Retain
`processWithStreamsEnv` for build and GC. This decision does not authorize a
subscription/logging refactor, error-policy change or removal of private
constructors that have transitive production callers.

Remove the explicit `live_terminal_source.NOTICE` install from
`experiments/confctl-go/package.nix` with the deletion. Imp5 supplies this small
package/docs delta for lead to combine with the cleanup; imp0 does not edit the
same package files concurrently. Imp5 must omit these
three removed-component notices from the final normal package's install list,
while preserving notices for all remaining adapted code. Do not delete shared
pager width/sanitizer/cursor notices or upstream licenses just because a second
consumer disappeared. Update only current package/UI descriptions that claim
these components are delivered; preserve historical fixture/source references.
No such current generic-UI prose was found in the inspected main README/docs.

Keep the prototype entry/package while its flake/fixture checks still call it;
its name alone is not evidence of disuse. Imp5 reconciles final normal versus
explicit experimental routes once tooling joins, rather than broad-deleting
`experiments/` or immutable compatibility fixtures. Correct stale current
`site/` ownership wording in `docs/compatibility/fixtures.md` to the external
configuration-owned extension; do not restore bundled site source.

### Proposed final commit partitions and fold owners

**Proposal only; lead has not authorized reconstruction.** After final assembly
and cleanup acceptance, lead may select a separate worktree and retained refs.
This refinement replaces the earlier fixed 13-part proposal. It uses preserved
dependency checkpoints instead of copying final shared files into early commits.
Numbers below refer to imp2's 49-commit inventory; full identities are in its
JSON sidecar. Imp2 maintains the old-to-new path/commit map. Imp3 owns the shared
CLI/registry integration decisions; component owners supply their bounded deltas.

Start with #1/#2 contracts and standalone characterization fixtures (imp0).
Then use this **chronological fold order** for the root Go implementation:

| Checkpoint / purpose | Preserved source endpoint and owner boundary |
| --- | --- |
| A. Root CLI/runtime, SDK and native configuration | Net #3–#9, endpoint `4cc0d95`; imp3. Introduce the root-module layout and external-site boundary directly. Include #4's real-tool fixtures only once their package dependency exists. No #33/#41/#42 code is moved here. |
| B. Input/channel readers, update and ordered setter | Net #10–#14, endpoint `e544c3d`; imp3. Keep that endpoint's shared CLI, extension and log interfaces, not the final ones. |
| C. Captured commands, SSH and generation readers/listing | Net #15–#19, endpoint `707c563`; imp3 owns process/SSH, imp1 generation readers. Fold the accepted `f47d0076` SSH timing-fixture correction into the complete SSH/cssh test owner (#18 within this group), applying only its test delta to that checkpoint. Do not import later whole shared/test files. |
| D. Comparison/pager and shared input readiness | Net #20–#26 plus #31, endpoint `1d0458d`; imp3. Include raw input metadata and ordered generation JSON here. Exclude all #27–#30 generic UI paths; omit later notice stanzas only at their actual introduction. |
| E. Gen-data provider, prompt and corrected shared literal | Net #32–#39, endpoint `28d7f05`; imp2, with imp3 for #33's SDK/RPC/core formatter callers. Include the actual provider/consumer interfaces and tests together. |
| F. Checked output and process-error integration | Net #40–#43, endpoint `5e3b34a`; imp3 coordinates log/process/extension/inputs/comparison changes, imp1 generation warnings, imp2 provider warnings. One complete cross-component interface transition, including tests, rather than incompatible fragments lifted into A. |
| G. Public comparison, health and gen-data composition | Net #44–#47, endpoint `cf4e054`; imp3 dispatch/comparison, imp1 health, imp2 gen-data, imp0 delivery tests. Include #46 here after its command dependencies. Omit the obsolete terminal-NOTICE stanza at its first introduction, G/#44, not F. |
| H. Build and full status | #48, endpoint `5bf31e9`; imp1. This introduces `processWithStreamsEnv`, build stream ownership, Writer/build.Run/login and their callers/tests together. |
| I. Retention and garbage collection | #49, endpoint `9a5bb49`; imp4. Depends on H's stream/process and writer owners. |
| J. Public deploy | `c300dc2` plus accepted deploy corrections; imp2, with imp3 for dispatch. Depends on G health and H build. |

For each checkpoint, use the net original parent-to-endpoint deltas or its
preserved source snapshot for the paths introduced/changed by that group.
`internal/core/{cli,extension,engine,log,process}.go`,
`internal/cli/{builtins,registry}.go`, `cmd/hook-driver` and their tests advance
**at these endpoints**. Never replace them with final assembled files in A/B.
For example, `processWithStreamsEnv` stays in H; final deploy dispatch stays in J.
F is a real shared error/ownership transition once its consumers exist, not a
sequence of retained failed fixes. Its whole caller/test set must move together.
Later accepted corrections fold into the earliest checkpoint containing all
their required symbols/callers; otherwise fold the adjacent dependent groups.
Do not invent stubs, temporary compatibility APIs or unavailable-command bodies.

The complete public-prompt cancellation correction is an explicit **after-J
transition**, analogous to F's complete checked-error transition. Its private
line callback reuses E's `linuxGenDataLine`/inputWait ownership, while its reached
callers span G/H/I/J and Engine/extension confirmation serialization. Preserve
the earlier checkpoint interfaces; do not back-transplant the final callback,
extension gate or whole caller files into C/D. Apply the accepted correction as
one bounded delta once those callers exist, with its owning tests. This keeps
the dependency and review scope explicit without temporary APIs or an enlarged
C-through-J fold. Installed prompt acceptance follows final package composition.

Apply the approved 21-file exclusion from D onward. At F, apply only imp0's
approved renderer-decoupling edits to those checkpoint versions of the three
logging test files; do not transplant a later whole test file with future
dependencies. The obsolete terminal-NOTICE stanza first appears at G/#44 and
is omitted there; it is not an F edit. This is lead's accepted placement
refinement to the registered recipe and removes the abandoned group throughout
the proposed series without changing the earlier checkpoint interfaces.
The root module and bundled site are never introduced at obsolete locations.
Keep current capability documentation with its owner; final all-command/package
documentation belongs after J. Do not replay intermediate availability prose.

After J, preserve these **separate reviewable units**, in dependency order where
needed; adjacency is not grounds to bundle them:

| Unit / owner | Final source boundary and dependencies |
| --- | --- |
| Complete public-prompt cancellation — imp3 | Accepted `a16b6bee30de4d6c3fce7274a3decc9168199e1b`, tree `4ba814a559554fde911156a63408f88ab564ee21`, exact import MAIN `24fb281e`; reviewer0 final all-four/High NO FINDINGS. The private line callback, all reached callers, Engine/extension gate and tests remain one after-J transition depending on E and G/H/I/J. This accepted unit left entrypoint 130/143 unchanged; the later observed exit correction belongs with normal composition below. |
| Markdown/manual backend — imp5 | The single six-file M6 producer (`639a3dd` in main): `nix/docgen.nix`, `nix/kexec-netboot-man.nix`, its `.8.md` manual and `tests/docgen/{check.nix,check.py,fixture.md}`. Keep these together: check.nix actually renders the helper manual. This is a documentation dependency, not a helper executable. |
| General Go docs producer — imp5 | `f49454b` and accepted corrections: `cmd/confctl-docs/`, `internal/docgen/`, `nix/{docgen-tool,docs}.nix`, `template/docgen/`. Depends on the completed registry/core formatter and preceding manual backend; no helper executable or hook capability dependency. |
| H1–H4 helper packages — imp4, imp0 fixture owner | Final `d1ebf3e` helper source/packages/modules plus imp0's `5d78128` installed-helper fixtures and the ARM-CI-1 fixture-data delta accepted in CI `a32ff9132113a87da6c7328e9ced6fe62e84812c`. Only that helper-fixture delta belongs here; CI composition stays with its owner. H4 needs the manual backend, not the general Go docs executable. Keep the helper-stage snapshot, with no future CLI/state acceptance transplanted into this unit. |
| Normal hook capability — imp5 | Final `cmd/confctl-hooks/`, `internal/hookcheck/`, `nix/{hook-checker,hook-go-tools,lefthook-config,dev-tools}.nix`, owning tests/hooks and hook docs. Fold T3/T3a/telemetry/runner corrections and accepted `0ce3a732` child Nix-state correction to `tests/hooks/config_test.go` here. Preserve the lower-checker -> upper-bundle dependency; no helper/docgen implementation dependency. |
| Final normal package/shell/CI composition — imp5 | `cmd/confctl`, normal package and shell/flake outputs, final notices and README/CI. Depends on the completed CLI including prompt correction, docs, hooks and selected helpers. Refreshed unit17 folds the complete accepted1ee parent-signal correction (entrypoint, status regression, owning docs) here; no future callback backport. Only composition lives here; do not copy other owners' implementations again. |
| Expanded installed CLI/state acceptance — imp0 | Accepted `8b66277a` after IA-F1–F5/A1 direct step 9, superseding candidate `54407593979adb5628c7e9679cab65b5519b97b2`. The complete three-file fixture remains an independent post-composition consumer. Refreshed unit18 uses the exact accepted421 driver once, including earlier9fb/IRF1 and final five numeric expectations; its other two paths retain their final postimages. Preserve helper fixtures/ARM data and prior81f/955/491 artifacts. Reviewed app1ee/fixture421 runtime v2 passed23/1expectedskip; the final rebuilt-SDK pair remains unselected. |

Retained source assembly MAIN is `1ee0ad95e7155478c0fc5492350c336ef005b258`, tree
`80b8775c0019df02230ba1b31fb704fb5cee9c25`, with the accepted parent-exit
correction; fixture421 remains separately composed. The one-file
[SSH correction](delivery-ssh-race-review-final.md)
`f47d0076` and [Nix-policy correction](delivery-policy-evaluation-review-final.md)
`0ce3a732` both have final all-four/High NO FINDINGS, imported exactly at
`03bd508f` and `81f853ff`. The new assembly-checks feature branch is published;
the original public `26c1a48a` branch and SDK719 ancestry remain unchanged.
Hosted `38748079475` succeeded on both native platforms through normal packages,
helpers, installed hooks and closures, as recorded in
[the exact-source CI receipt](evidence/delivery-assembly-native-ci-v1.json).
Earlier hosted `38743995921` remains failed at the policy permission check;
its later steps were skipped. Local Go/vet/Ruby successes and earlier full-race
timing failure retain their recorded scope. Installed955/app81f remains failed
with 17 passed, 6 failed, 1 unselected. The corrected fixture491/app81f v6 run
completed native0 with 23 passed and one expected rebuilt-pair skip; its six
actual Ruby exit1 observations justify the now-accepted entrypoint correction.
Corrected runtime v1 failed selection evaluation on missing old719 inputs; exact
recovery passed and v2 completed all stages0/512.926s with23/1expectedskip. The
six actual Go prompt-signal rows now match the separate original1/null rows;
the retained-effect/log/join checks passed. This is the finite selected runtime
result, not a new final-branch package/CI or all-phase equivalence claim.

Imp3's completed [signal refresh](evidence/history-reconstruction-signal-refresh-implementer3-v1/report.md)
retains units1–16 and replaces17/18 once. Its
[plain-data target](evidence/history-reconstruction-signal-refresh-implementer3-v1/target-binding.json)
contains 909 rows, tree `120640d7280b1509345d55f80b65255fe3ee9456`, exactly MAIN1ee
with only the421 driver substituted. The preparation's earlier pending-review/
unselected-runtime fields describe its own checkpoint; accepted review, completed
v2 and actual reconstruction below are later. The preparatory evidence remains
unchanged; its plain-data proof alone did not establish those later results.

**Canonical reconstruction complete:** registered `confctl-final`, branch
`2026-10-09-evaluate-confctl-rewrite-language-go`, now has HEAD
`b8a8f4bc8c0e156f284e0009c460270cd5247ceb`, tree
`120640d7280b1509345d55f80b65255fe3ee9456`: 18 ordinary commits from unchanged
mastercc40679 and all909 final paths/bytes equal MAIN1ee plus only the421 driver.
Actual per-checkpoint compile/finite tests/vet/format/parse/shape/hooks completed.
Unit2/3 raw whitespace2 is exactly five frozen original help assets containing
blank-description spaces/final blank lines. Their exact bytes remain; only those
paths were excluded from the remaining-path whitespace0 check. Full native
receipts retain both raw findings and the narrow exception. No source was changed
to manufacture a pass. Initial direct-local Nix pure-shape refusal and final
inventory schema-assumption failure were corrected only in evidence commands;
the original failures remain recorded. See
[the complete branch review packet](delivery-final-branch-review-packet.md).

Final immutable b8 RSpec completed66 examples/0 failures, native0/24.202s;
RuboCop0/12.771s and all committed Nixfmt0/.650s also passed. Reviewer0's final
[COMPLETE branch/history/migration review](delivery-final-branch-review-final.md)
is accepted, all-four/High **NO FINDINGS**, native turn
`01a14087-bbed-7182-b03e-299489be84da`. Its complete18-commit conclusion finds no
obsolete history, redundant dependency stream or migration. Earlier unit reviews
remain distinct. Root published the new core `-go` branch at b8; remote readback
preserves original public26c1/defaultcc40679 and retained SDK719 ancestry.
Author worktrees and earlier recipes/results remain retained.

Hosted [38776764228](evidence/final-feature-publication-v1/ci-current.json)
completed successfully on both native x86 and ARM at b8, with every step passed:
Go/policy checks, normal packages/rendering, four fixture-bound helpers, actual
installed hooks and closure checks. The
[watcher status](evidence/final-feature-publication-v1/ci-watch-status.json)
records the completed run separately from earlier81f CI. The actual public SDK
version/checksums are recorded in the adoption handoff above. Configuration
implementation/pin/composition are committed as the three-unit375 series;
complete source/history review at85 found only C-F1, closed by the requested
unit3 remedy and lead step9 verification. Package/shell/T3 and final installed
24/0/0 acceptance passed, including the separately supplied rebuilt pair;
configuration375 is published with exact readback. The final
review report's then-open publication/CI/SDK observations remain historical,
not additional unresolved copies of these completed steps. These are root's
reported actions, not actions performed by this design reconciliation.

The fold boundaries above describe the accepted reconstructed series. Source
equality, whole-branch review and actual native CI remain separate evidence;
none substitutes for final configuration adoption. Exact SDK719 retention and
separate recovery/ref requirements below remain unchanged.

The inventory identifies **no repeated dependency/channel pin stream and no
database/versioned migration/seed/SQL change**. Do not manufacture one. Final
tooling/configuration pin updates, if present, get one final update per logical
input in their owning repository; configuration history is not imported into
core. Existing lock, generation, helper and SDK data contracts still require
mixed-version acceptance. Absence of migration files is not rollback proof.

### Exact SDK retention, recovery and checks

**Preferred retention/publication design:** leave the original published branch
`2026-10-09-evaluate-confctl-rewrite-language` unchanged and retained; later
publish the reviewed consolidated source under a **new** feature branch. Lead's
read-only fetch records `origin/2026-10-09-evaluate-confctl-rewrite-language` at
`26c1a48a2c8cf362820060cef5cdb3993abd0258`, with
`git merge-base --is-ancestor` status 0 for exact SDK
`719363dbce6d360db0eccbab6a694e026015d0c4`. Lead also reports an existing local
dedicated ref still pointing exactly at SDK719. Retain it unchanged; record its
actual name in the later publication inventory rather than creating another
ref from the earlier proposed name.

Git reachability follows parent links: the published descendant branch retains
the exact SDK commit and its ancestors without pointing directly at SDK719.
A cherry-pick with identical SDK files would not preserve that object identity.
The earlier condition, "publish a retained ref before replacing the sole public
SDK history," **does not apply when that containing branch is neither replaced
nor deleted**. No additional direct old-head public branch is required here.
Keeping the existing branch untouched also avoids a new push to its historical
workflow merely to manufacture a redundant retention ref. New assembly/final
branches still have their own ordinary workflow behavior; no CI exemption is
implied. If a later proposal would rewrite/delete the containing public branch,
revisit SDK retention first under separately authorized scope.

The original retention conclusion used lead's fetched-ref/ancestry receipts and
Git's object graph. Later publication readback preserved the original branch and
default while publishing b8 under the new `-go` branch. Preserve the existing pseudo-version
`v1.0.1-0.20261010191747-719363dbce6d` and its exact object. Do not retag or repin
old consumers. Separately, actual public module resolution/download now binds
`v1.0.1-0.20261015170350-b8a8f4bc8c0e` and its recorded sums to published b8;
see [the public SDK receipt](evidence/final-feature-publication-v1/public-sdk-result.json).
That evidence closes final SDK availability, not configuration adoption or
availability of every historical module through every consumer cache.

**Publication and consumer proof:** the accepted review binds the new
branch's complete series/fold map and final tree equality; root's publication
readback and native CI now bind b8 separately from the earlier assembly branch.
Preserve those records and the old SDK/assembly/recovery refs. Configuration375
now binds its final dependency, source/package/registry and actual rebuilt-pair
checks to this published handoff through the final installed result above.
No default-branch integration or further
ref/network action follows from this design reconciliation.

Lead also retains the final pre-consolidation assembly head and each source
handoff needed for recovery. Reconstruct from the actual recorded base in an
isolated worktree, leaving current author worktrees and refs untouched. Compare
the reconstructed final tree to the accepted post-cleanup assembly tree; any
difference needs an explicit disposition. Record old/new commit mapping and
review scopes. Recover by returning to the retained assembly ref, not by
resetting another owner's worktree. Do not rewrite merged/default history or
delete refs. History cleanup does not undo runtime state or completed actions.

Quick cleanup checks in the declared Go shell: compile/test the affected
`internal/ui` and `internal/core` packages with existing pager, prompt, SSH,
input-wait and log/process tests; `go vet` those packages, gofmt, Nix formatting
and normal hooks. Confirm there are no remaining removed-symbol references or
package copy paths and that remaining notice files are installed. Keep exact
raw-log/error/cancellation assertions; no screen-transcript replacement test is
needed. No tests/builds are run by this design task.

After assembly, commits and quick checks, give the final complete base-to-head
series, net diff, fold map, consumed SDK retention and migration conclusion to
the independent whole-branch reviewer. Earlier unit reviews do not cover the
reconstructed history. Lead arranges watcher-owned full Go/race and declared
installed/package/platform checks after review, reusing exact valid results
only under the normal verification rules. Include the actual lower
checker/Lefthook installed chain and old/new state/helper fixtures; a build alone
is not representative acceptance. Preserve all earlier failed attempts as
failed. No default merge, publication by architect, deployment, host operation
or session lifecycle action follows from this brief.

## Remaining milestones, compatibility and recovery

1. **Build/full status:** implementer3 composes accepted generation writer/build
   services under [B1](go-build-core-adapter-design.md), then all existing status
   generation modes. Preserve Nix argument meaning, ordered host results,
   generation reuse/current/GC-root behavior and partial failures. Verify new
   records with old readers and old records with Go in disposable roots. Retain
   accepted malformed-output corrections; no schema redesign.
2. **Operations:** import the lead-assigned health/gen-data adapters and integrate
   deploy, retention and GC with their accepted private owners. Keep selection,
   confirmation, copy/activation/rollback, health failure, authentication and
   partial-file semantics. Use local fake tools/API fixtures and small Nix fixtures;
   no production hosts or credentials. Shared dispatch stays with implementer3.
3. **Package/adoption:** join the helper/tooling series after their handoffs;
   verify all command leaves, supported platforms, installed tools/closures,
   executable extensions, state/helper interoperability and rollback. Configuration
   pin/registry/shell adoption gets a separate lead-owned assignment. Final whole
   branch/history review and required CI precede any readiness claim.

Health handoff is approved as `HealthCheck(inv, in, out) (HealthResult, error)`.
`HealthResult.RetainLog` is consumed by implementer3 independently of the existing
command exit policy. The private health Process copy must carry both `Engine.Log`
and `Engine.logOwner` so the current checked-log owner remains active. Plain
serialized progress is sufficient; no new scheduler or rendering framework.

No database or persisted-format migration is introduced. Older and newer CLI/
helper packages must continue to consume the supported generation/configuration
and helper data; no coordinated fleet update is needed for comparison or tooling.
Mixed versions are tested at their actual contracts, not inferred from source
review. Simultaneous mutations of one configuration by old and new clients are
not a newly supported mode.

Rollback selects the previous package and hook configuration through their
existing supported route. It does not undo already completed remote actions,
configuration/input writes, cache effects or deleted generations. Preserve logs
and partial effects rather than adding broad cleanup. No ref deletion, default
branch merge, production deployment or lifecycle operation is authorized here.

Architect deliverable: these two design documents only; no code/check execution,
commit, plan/state/checklist or portal mutation. Lead records milestone evidence
and publishes the handoff. Session remains open.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
