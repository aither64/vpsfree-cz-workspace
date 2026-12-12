# Stage 2: configuration operations and executable extensions

Implementation brief for the [accepted Go plan](go-rewrite-plan.md), 2026-10-10.
Lead accepted the finite source binding, explicit live root, public module and
protocol decisions below. This is source-grounded design, not executed evidence.
Finish [Stage 1](stage1-design.md) with its existing schema before these slices.
Keep all 41 references, their fixtures/normalizers, and historical packages intact.

## Independently reviewable slices

| Slice | Owning changes | Completion boundary |
| --- | --- | --- |
| A1: mechanical promotion | Move the Go module and its code to the confctl root; adjust imports and opt-in package consumers. | Same handlers, schema, outputs and wire protocol; no new commands or registry policy. |
| A2: declarations and binding | General static declarations, source/root validation, public SDK documentation and candidate-only fixture registry preparation. | Combined registry owns parsing/help; invalid bindings fail before effects; existing executable conformance and 41 references still pass. |
| B: configuration operations | Implement init/add/rename/rediscover and actual rediscover hook dispatch. | Disposable-tree/state tests and new differential cases establish templates, operation ordering and partial failures. |
| C: site ownership | Move the two handlers into a separately pinned configuration-owned Go package and opt-in registry/shell. | Public-SDK-only site imports and cross-package conformance pass; production Ruby scripts/defaults remain until Stage 7. |

A1 precedes A2; B requires A2; C uses the published post-promotion commit and
completes against B. Each slice gets its own quick checks, intended commit and
independent affected review. No early review assignment arises from this brief.

## A1: module, package and consumer inventory

Move `experiments/confctl-go/{go.mod,cmd,internal,extension,site,registry.json}`
to the repository root. Module: `github.com/vpsfreecz/confctl`; public import:
`github.com/vpsfreecz/confctl/extension`. Keep `confctl-go-prototype`, hook-driver
and the temporary bundled site executable names. The production `confctl` name
and default Ruby package do not switch here. No old-import shim or duplicate tree.

Keep `experiments/confctl-go/{package.nix,fixture-package.nix,README.md}` as the
opt-in package entry/documentation. Change package `src` to the repository root
and its registry input accordingly; retain wrapper tool order and installed
`share/confctl-go-prototype/registry.json`. Update all experimental imports,
including core/SDK/site tests and both driver entrypoints. Adjust the registry
test's relative fixture path. Stage 1's final files participate in this move.

Check `flake.nix` package/check consumers, top README, SDK README,
`tests/compat/README.md` and the compatibility catalogue's source-path links.
Keep `tests/compat` as its separate module and retain `tools.nix`; it does not
import the SDK. The real-tier image takes a literal native package argument;
unchanged executable/share paths require no image/launcher change or rebuild.
Normal `nix/package.nix`, default shells, Ruby sources and production pins stay
unchanged. Do not rewrite historical receipts or pinned store paths after moving.

Protocol stays 1.0; it is independent of Go module versioning. Site code pins an
exact post-promotion reviewed commit through its canonical Go pseudo-version,
with `go.sum` and Nix dependency hash. No semantic-version release is requested.
The prototype registry has no production adopter or persisted-state migration;
A2 may tighten unreleased schema1 without a compatibility loader.

## A2: one registry, explicit binding and the existing service boundary

`extension/registry.go` owns public serializable declaration DTOs; private
`internal/core/extension_registry.go` owns loading/binding and adaptation to
Stage 1 `internal/cli` specs. Keep process supervision in its current owner.
Use the existing top-level `{schema:1, extensions:[...]}` plus required nonempty
`bound_sources:[{path:"flake.nix", sha256:"<64 lowercase hex characters>"}, ...]`.
Paths are unique clean relative file paths within the live root; reject absolute,
parent-traversing and symlinked source entries. Hash actual regular-file bytes.
Do not recursively scan the checkout, discover Git roots or hash unrelated files.

Retain registration fields `id`, `protocol`, literal `argv`, `groups`, `commands`
and `hooks`. Generalize commands with `options` and typed `arguments`; retain
`option_sets`. Options map to Stage 1 `Key/Names/Kind/Default/Multiple/Negatable/
Choices/Metavar/Description` with snake_case JSON names; kinds are switch, string
and integer. Preserve null versus
false/empty defaults and explicit presence. Arguments have `name`, `required`
and optional `variadic`; required arguments precede optional ones and only the
last may be variadic. Extension arity is enforced before execution. Command
aliases are deferred; option aliases use `names`. No embedded shell command.

The two option sets retain their exact meanings: machine-filter is show-trace,
attr and tag; confirmation is yes. Neither silently adds managed filtering.
Reject unknown fields/trailing JSON, duplicate IDs/paths/options, invalid defaults,
parent/leaf collisions, undeclared parent groups and unsupported protocol majors.
Each extension owns its command-root subtree; reserve all builtin roots and help,
including unavailable commands. Hook-only registrations need no command group.
Require nonempty handler and absolute executable argv[0], without executing or
requiring the executable to exist for help. Missing executables fail on invocation.

`CONFCTL_EXTENSION_REGISTRY` and `CONFCTL_EXTENSION_ROOT` are the only authority.
Both absent means builtin-only. A partial/empty pair, invalid registry, differing
`realpath(CWD)`/`realpath(ROOT)` or stale bound file fails with registry exit1
before parsing help, logs, tools or extension startup. The existing version-only
pre-registry fast path remains. There is no executable/Nix discovery on help.
Clones with identical declared bytes work when the caller explicitly supplies
their live root; the registry never fixes a checkout to a store path.

The configuration owner explicitly chooses the finite declaration/package/Go
source/lock records and uses the same explicit source set for its Nix package.
Edits outside that set remain allowed. Validate once per invocation: this detects
stale source, not concurrent editing, and supplies no sandbox or operation lock.
Rebuild the opt-in package/registry deliberately after a bound edit; never rebind
automatically. Generated inventory and runtime JSON are not bound source records.

Keep FD3/4 JSON-RPC, initialization/service negotiation, invocation cancellation,
stdio/CWD and the completion/service barrier unchanged. The eight existing
services and public context-aware SDK remain the API; no internal/core imports,
recursive CLI, build/deploy RPC, new worker cap, timeout, cache or daemon.
Route generic typed command values into `Invocation.Options/Arguments/RawArgv`
through the owning registry. Preserve the known command's Options/log adapter
and successful-log unlink/failure retention; new declarations need no fake
builtin Options entries. Static help uses the combined registry only.

### A2 integer boundary after Stage 1's arbitrary-precision correction

Lead accepted exact integers throughout general declarations and invocation/hook
options through the standard JSON-number boundary below. This is A2 work, not
part of A1's mechanical move. Keep wire1.0 and the
known payloads. At inspected Stage1 `a3198567`, `cli.Value` uses `big.Int`, while
SDK `Invocation.Options` is `map[string]any` and `protocol.go` unmarshals `Run`
with the default float64 conversion. `Peer.Call` already uses UseNumber for
responses. The new option path must not round-trip through float64 or int64.

Concrete boundary: retain a declaration default as `json.RawMessage` so absence
and explicit null remain distinguishable; decode its value with a standard
`json.Decoder.UseNumber`, with the existing unknown-field/trailing-value checks.
An integer default is null or a JSON number matching `-?(0|[1-9][0-9]*)` in full.
Reject strings, fractions, exponents and wrong types; parse decimal digits with
`big.Int.SetString(..., 10)` and copy into the private registry value. Absence/null
retain the declared no-value semantics, never zero. CLI input still follows
Stage 1's Ruby radix/separator grammar; JSON defaults do not acquire that grammar.

Compile declaration-default presence into `cli.OptionSpec.DefaultPresent bool`,
alongside its typed Default. For JSON declarations this is true exactly when
the RawMessage default field is present, including literal null. Preserve this
bit through registry validation/copying and the invocation's compiled command;
do not infer it from `ParsedValue{Value: Null, Present: false}` or retain a second
default map. Parser initialization may still need false/empty-list/null values
for options without declared defaults; those values do not establish wire presence.
The one generic projection includes a canonical option key exactly when its
ParsedValue.Present or compiled DefaultPresent is true:

| Declaration / CLI input | Generic Invocation.Options result |
| --- | --- |
| No default field; option absent from CLI | Omit the key. |
| Explicit default null; option absent | Include the key with JSON null, only for kinds that permit null. |
| Explicit typed default; option absent | Include its typed value, including false, zero, empty string or empty list. |
| Valid explicit CLI option, regardless of default | Include the parsed value; negated false, numeric zero, empty string and ordered repeated values are not omitted. |

CLI text does not introduce a null sentinel: string `null` stays text; integer
`null` fails parsing before effects. Keep switch/list default validation strict.
Builtin and option-set factories own their existing defaults and presence metadata
in that same compiled tree. Preserve the specialized runtime-kernels payload
exactly (`yes`, `attr`, `tag`, `show-trace`, including its existing null/list shapes);
do not apply generic omission to its established four-field adapter. Origin-hook
options use the generic projection of their actual compiled origin command.
Add actual registry/parser/SDK and hook assertions for every table row, cloned
metadata and default-free parser initialization; retain exact specialized payload
tests. This presence bit adds no wire field or alternate registry authority.

The core command and origin-hook adapters convert a typed Number to
`json.Number(value.Integer.String())` before ordinary json.Marshal/Encoder use.
This emits a canonical decimal JSON number, not a quoted string or an embedded
big.Int object. Preserve missing map keys, explicit null, booleans, strings and
ordered lists; clone mutable lists/numeric registry values before adaptation.
SDK Run decoding uses UseNumber and a single-value/EOF check, so extension authors
receive `json.Number` for these options and can parse its String into a big.Int.
Use the same conversion for hook origin options; do not rebuild them through
untyped default json.Unmarshal. No new public numeric wrapper or custom serializer.

Pinned declared Go1.26.5 source supports this choice: `math/big/intmarsh.go:71`
has pointer-receiver MarshalJSON; `encoding/json/encode.go:425-436` conditions
address-based marshaling, while `:610-628` writes validated json.Number digits.
`decode.go:838-847` and `stream.go:37-39` preserve number text with UseNumber.
Do not rely on addressability of big.Int values inside an interface/map.

Before A2 closes, test actual declaration-to-parser-to-encoded-Run-to-SDK handler
and origin-hook paths, including defaults, radix CLI values, both signs beyond
int64, values above 2^53, zero, invalid defaults and exact unquoted wire digits.
Check null versus missing, other value kinds, known site payloads, copied-default
isolation and rejected declarations before effects. Keep all 41 references
unchanged. These are pending checks, not runtime proof or permission to impose
numeric handler ranges, worker caps or resource allocation policy.

### Preserve the existing 41 candidate inputs

Add one private preparation function in `tests/compat/harness/run.go`, used only
when the supplied candidate registry and `Case.Extensions` are both present.
After existing `WriteFiles` and original-script copying, read that case's actual
`config/flake.nix` bytes, including existing fixture substitutions. Copy the
packaged candidate registry template and replace only `bound_sources` with that
file's SHA-256. Write `candidate-registry.json` under the case run directory,
outside `config`, before its before-snapshot and command launch. Pass this file
and the existing config root through the paired environment variables.

Record template/prepared hashes in a separate preparation sidecar, outside the
observation/state tree. This creates no traced subprocess or normalized event.
Do not change fixtures, copied scripts, golden JSON, observations or normalizers;
the original oracle path never prepares a registry. The packaged template is
test input, not a valid unbound operational registry. No public rebinder or
loader bypass. Test distinct per-case flake bytes, stale-byte refusal and absence
of config-tree mutations. Hook-driver must use the same bound loader before logs.

## B: configuration mutations and rediscovery

Add `internal/core/configuration.go` with Init/Add/Rename/Rediscover operations,
inline template constants in a companion file, and a small operation context
carrying origin command/args/options. Adapt Stage 1 handler availability only
after each operation's tests pass. [Ruby configuration][configuration] and its
[spec][configuration-spec] own templates and filesystem behavior, not `template/`.

Preserve init's allowlist (`shell.nix`, `.confctl`, `.gems`, `.gitignore`);
`.git` still makes the directory nonempty. Preserve template bytes/Nix API,
creation/print order and partial files on failure. Init's direct `Dir.mkdir`
with mode `0755` is subject to umask; `FileUtils.mkdir_p(mode: 0755)` sets every
newly created ancestor/leaf to `0755` even under umask `077`. File creation with
mode `0644` remains subject to umask. The accepted [Ruby edge captures](evidence/stage2-b-ruby-edge-characterization.json)
(`pure-path-and-mode`, `init-077`, `add-077`) establish directories `0700` for direct
init creation, directories `0755` for mkdir_p and files `0600` under `077`; they do not
establish Go parity. Add/rename check flake before their exact argument-count checks.
Add writes nested module/config files with depth-dependent imports. Rename moves
the directory and runs rediscovery; it does not rewrite embedded names/imports.
No automatic Git init, pin update, generation migration or template extension.

Rediscovery follows directory links as the original does, traverses hidden and
nested directories, requires existence of both module/config files, then sorts
relative paths. Do not replace it with Go WalkDir's different symlink behavior.
Retain printed paths, temporary `.new-<6 hex>` write and rename for cluster.nix;
failed replacement and earlier writes remain. Characterize unusual names and
linked directories in disposable fixtures instead of silently sanitizing paths
or adding traversal caps. No whole-command transaction or rollback promise.

After a successful inventory rename, invalidate settings/inventory **before the
first hook**, then dispatch `rediscover.after-write`, including internal calls
from add/rename. Set the actual origin command/options/raw args, empty action,
nil generation and no selected-machine restriction. Hooks can request all fresh
inventory through services; do not eagerly evaluate it when nobody requests it.
Order remains `(order, extension ID, handler)`. Await each child and all service
work; invalidate after every hook, including failure, before continuing/returning.
Failure stops later hooks but keeps completed files. No deploy implementation:
`deploy.prepare` remains available only to the existing conformance driver here.

## C: configuration-owned package and adoption boundary

Lead registered the same-session configuration worktree at base
`6e4947b52abe103c582bfab2d0b37a8f17a7c02d`. Its checkout hook reported missing
declared gems; lead owns environment repair/verification before commits, without
bypassing hooks. The following remains implementation planning, not execution.
Add `extensions/{go.mod,go.sum,default.nix,registry.nix}`, a command entrypoint and
private site handlers there. Nix builds the executable and static JSON with an
explicit source list and pinned public SDK. Add opt-in package and Go shell
outputs; the shell deliberately exports the immutable registry and live
`pwd -P` root. Use an additive `pkgs.mkShell` rather than changing existing shell
bootstrap/defaults. No runtime Go build/download or configuration evaluation
for help; no new confctl-to-site flake dependency cycle.

Move site tests importing internal/core to **confctl-owned executable conformance**;
site tests import only the public SDK. Candidate `fixture-package.nix` takes the
site executable/registry as explicit inputs and retains the existing installed
fixture registry path. Remove `site/`, its command subpackage and registry
installation from the core package only with that replacement in place; the
core package must not depend on the configuration flake. Retain historical
source/package evidence.
Keep `scripts/*.rb` and production/default pins until Stage 7. Go never loads
those files, including when the bound registry is present; document that behavior
in opt-in instructions without injecting warnings into the 41 accepted outputs.

Carry both handlers' [existing state/selection contracts][site-contracts]: ordered
netboot list excluding carried machines, manual kernels including their own
targets and zero matches, deploy-hook exclusion, direct file-save semantics,
corrupt/missing JSON, retained unselected keys, sentinel/error cleanup and
completion-ordered error details. Cancellation must not become a successful save.
Keep live PWD and `configs/node/kernels.json` evaluation timing; no Nix module
change. Generic new extension state is extension-owned; core generation roots
are unavailable. Reverting package/pins leaves old site state readable; completed
configuration writes require operator inspection/restoration, not auto-undo.

### C handoff: packages, source authority and publication order

The inspected core is published B `719363dbce6d360db0eccbab6a694e026015d0c4`.
The completed module query at
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage2-c-sdk-query/`
records the exact SDK version **`v1.0.1-0.20261010191747-719363dbce6d`**, Go1.23
and that Origin.Hash. Use it in module
`github.com/vpsfreecz/vpsfree-cz-configuration/extensions`; do not guess a v0
pseudo-version, use a local replace, or create a semantic release. SDK stays at
reviewed B while the CLI's later C package removes its bundled site code.
The completed download receipt in the same directory records module Sum
`h1:0m9lfz/WupZNrNtzR32JrEmf5y1KGHlyRN3qJDY9drA=` and GoModSum
`h1:7DPDEtyyh6HeQ/0d+/xnIxjWXKqW5TSsdVl1I6hwGis=`; carry those exact SDK identities
into dependency verification rather than selecting a different revision.

Current site `scripts/discover_netbootable.rb`, `scripts/runtime_kernels.rb` and
`configs/node/kernels.nix` are byte-identical to the retained ae670dc snapshot.
The two scripts still total 155 lines. Port the existing Go handlers mechanically
to `extensions/internal/site/site.go` and their command entry to
`extensions/cmd/vpsfree-confctl-ext/main.go`, changing only module/package imports
unless a separately evidenced correction is needed. All three handler names,
selection/state/error ordering, PWD behavior and Ruby scripts remain unchanged.

`extensions/registry.nix` is the site's sole static declaration/source-list owner:
export `boundSourcePaths` and a declaration function taking the executable path.
Use this finite list, including files used by package checks:

```text
flake.nix
flake.lock
extensions/go.mod
extensions/go.sum
extensions/default.nix
extensions/registry.nix
extensions/cmd/vpsfree-confctl-ext/main.go
extensions/internal/site/site.go
extensions/internal/site/site_test.go
extensions/internal/site/protocol_test.go
```

`extensions/default.nix { pkgs; configSrc; }` returns `{ package; registry;
fixtureRegistryTemplate; }`. Build the Go module from that explicit file set,
with module root `extensions`, reviewed go.sum and computed vendorHash.
`registry` is immutable JSON: the existing two IDs/registrations, actual packaged
executable path and SHA256 of each listed source's bytes. Produce it with the
standard Nix JSON encoder; no extension execution or machine evaluation.
The fixture template uses the same declarations with `@SITE@/bin/vpsfree-confctl-ext`
and empty bound_sources, solely for existing private harness preparation.
It is not a loadable operational registry. No second hand-maintained manifest.
Bound root flake/lock edits deliberately make an existing registry stale until
the opt-in package/shell is rebuilt; unrelated files and generated state are
unbound. No automatic rebind, whole-tree scan or editor lock.

Keep the graph one-way: configuration consumes the public SDK and CLI source;
the normal core package never consumes configuration. Lead accepted this
publication order before implementation:

1. Prepare the site module/package/registry against B, with no default adoption.
   Its independently checked/reviewed source commit supplies the external test
   executable for core C. Pure state/version tests stay with the site. Independent
   site protocol tests use public SDK Peer/Serve with a finite fake service peer;
   they import no internal/core and add no public helper API.
2. Core C removes `site/`, `cmd/vpsfree-confctl-ext` and root `registry.json`.
   `experiments/confctl-go/package.nix` retains CLI/hook-driver and tool wrappers,
   but neither builds a site binary nor installs a site registry. Core registry
   unit tests use private synthetic declaration data. Move the cross-boundary
   cases from `site/handler_test.go` to core-owned executable conformance, with
   an explicit `CONFCTL_TEST_SITE_EXECUTABLE` and `siteconformance` test build tag.
   Requested conformance fails if the supplied binary is missing; ordinary core
   module/package tests have no site dependency. Use the actual external handler,
   core supervisor and disposable SSH helper, retaining the two error-order/state
   cases and netboot coverage through the retained fixture suites.
3. Core `fixture-package.nix` requires `{ pkgs; fixtureTools; sitePackage;
   registryTemplate; }`. Keep the shallow fake Git/OpenSSH/Nix substitution;
   only this fixture composition substitutes @SITE@ with the supplied package
   and installs `share/confctl-go-prototype/registry.json`. The existing harness
   binds actual per-case flake bytes as before. Check retained41 and B21 with the
   external package; do not edit their inputs/references/normalizers/provenance.
   Review and publish the complete core C commit before selecting its downstream
   CLI pin. Update owning package/test/SDK README consumers, not old image evidence.
4. Configuration then adds a separate **flake=false** `confctlGo` source input
   pinned to that exact reviewed/published C core commit. It is a new opt-in input,
   not a repin of production `confctl` or a channel member. Import only
   `confctlGo/experiments/confctl-go/package.nix` with existing devPkgs; do not
   evaluate a second confctl flake or add configuration as a core input. Lead
   manages the new root input/lock through the declared confctl workflow and
   verifies existing lock nodes/channel mappings unchanged. Keep the input pin
   commit separate from functional changes under configuration guidance.

Add configuration `packages.${system}.{confctl-go-prototype,vpsfree-confctl-ext,
confctl-extension-registry}` and `devShells.${system}.confctl-go`. The new mkShell
uses those reviewed packages and declared Go/Nix/Git/SSH/format tools, with
`CONFCTL_EXTENSION_REGISTRY` set to the immutable registry and
`CONFCTL_EXTENSION_ROOT` to shell-entry `pwd -P`. Do not alias the prototype to
confctl, inherit the Ruby bootstrap shell or embed a store path as the live root.
No Nix evaluation/download/build occurs during later CLI help. Existing root
mismatch and stale-source refusal still apply after changing directories/files.
The default shell, production package, confctl input, channels and Nix modules
stay unchanged; this additive shell does not prove a Ruby-free default.

Each repository's intended commits get its own quick/package checks and mandatory
affected review. Final configuration checks use the exact external SDK and C CLI
pin, immutable registry/executable hashes, isolated clone/binding/help failures,
site unit/protocol tests and core executable conformance. Conformance's explicit
composition must never acquire a default core→configuration dependency. Lead
selects/runs checks after accepting this handoff; no network/API/fleet call,
benchmark/image run, deployment, production script removal or merge follows here.

### C package prerequisites: refused vendor plan v1

The retained `stage2-c-site-vendor-plan-v1/{argv.nul,stdout.raw,stderr.raw,status.json}`
under the session's `/tmp/2026-10-09-evaluate-confctl-rewrite-language-` prefix
records exit0 in 2.748 seconds and **1125 planned derivations**, not an accepted
build. `stage2-c-site-packages-v1.nix` preserves config6e4947's immutable inputs
and devPkgs; the frozen source selects package Go1.26.8. Separate Go1.26.5 module
tests do not prove this package. No toolchain/source substitution is proposed.

The actual schema4 `stage2-c-site-vendor-drv-v1.json` names exactly five direct
derivation edges, each requesting only `out`. These are the cache-query frontier:

| Role | Exact output |
| --- | --- |
| Builder Bash | `/nix/store/jnyfsf2mp08d1xyz2m72ic2vz2kcx0sd-bash-5.3p9` |
| Vendor Git | `/nix/store/g2f1qz4fwxxj6xs3q58zykrlzj1f9hiq-git-minimal-2.54.0` |
| Build environment | `/nix/store/l325vp92jbs1xz51vrniwq02m6wdnbyi-stdenv-linux` |
| Package Go | `/nix/store/h3rc4y3szd0391wryw9hslrijdvni030-go-1.26.8` |
| Certificates | `/nix/store/6x3vic5vm4jzp29yna1qkp0xmf3qm35i-nss-cacert-3.126` |

Later query-only work uses pinned Nix2.34.8 `path-info --json --json-format 1
--recursive` on those literal outputs: local daemon with `--offline`, official
cache with `--store https://cache.nixos.org`. Require nonnull records, complete
references and exact identities; command exit0 or filesystem existence alone
is insufficient. Remote metadata may cover all five, but copy candidates are
only roots with missing registered closure objects. Never query/copy all1125
recipes or unrequested outputs. Cache availability and closure size are unknown
until those completed receipts are inspected.

Lead accepts signatures/trusted-cache provenance and the missing-object union's
NarSize/download totals against fresh free-byte/inode capacity before any copy.
If accepted, use literal-output `nix copy --from https://cache.nixos.org`, with
normal signature checks; no build, .drv restoration or alternate source/cache
fallback. Requery local closure metadata and compare hash, size, references and
deriver against accepted remote records. Retain **all five** needed output roots,
including already-present ones, under fresh session-owned roots before replanning.
Root only outputs proved present; do not use recipe realization as recovery.

Also prove/retain the three direct source objects from that record: frozen
`gfnsfmyv9x102pmsk94cn0jxrwbbbgw7-vpsfree-confctl-extension-source`,
`l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh` and
`shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh`, all under `/nix/store`.
Then repeat the unchanged hash-guarded expression's complete offline goModules
dry-plan. With all exact direct prerequisites valid, the expected remaining work
is the single site vendor derivation; that is a conditional expectation, not
acceptance by count. Inspect the actual set and refuse standard/compiler/kernel
reconstruction or any unexplained prerequisite. A missing signed exact output
is a blocker, not permission to switch Go versions or build its source graph.

The v1 frozen vendorHash was fakeHash. Even an accepted one-item replan does
not authorize vendor realization: lead separately selects the bounded dependency
fetch/hash-discovery step and its expected mismatch, then the real vendorHash
and full package plan/checks. Nix offline does not prove the vendor builder needs
no network, and the host's downloaded SDK is not automatically its sandbox cache.
Full-package prerequisites and package/runtime success remain separate gates.
Preserve refused evidence; no recovery/build was performed by this design task.

#### V2 full-package prerequisite follow-through

Historical prerequisite proposal, closed by the package acceptance below. Keep
the refused plans and conditional expectations as evidence of the investigation.

The [accepted vendor hash](evidence/stage2-c-site-vendor-hash.json) is hash-discovery
evidence, not package acceptance. The v2 freeze changes only that literal hash and
one README word. Under the same temporary prefix, completed
`stage2-c-site-full-plan-v2/{argv.nul,stderr.raw,status.json}` records exit0 in
2.890 seconds and **745 unique planned derivations**; that plan was refused.
The three-node `stage2-c-site-full-drv-v2` and two-node
`stage2-c-site-stdenv-records-v2` captures establish the exact selected edges:

- Package `x62zf5791crfsig7vqjlsyrr2mlzk048` selects only Bash, Go1.26.8,
  `l325...` stdenv and site go-modules `out` outputs.
- Both registry text nodes select Bash and **`4j2l0cvsy5izi98k7flqj166iqzcn2lr`
  stdenv's `out`**, `/nix/store/4lgbwpg4r41kcsms7nlwrzdlmhw83skj-stdenv-linux`.
  The operational registry also selects the intended site package output.
- The two stdenv recipes have identical input drvs/srcs, including the
  minimal-bootstrap-test edge. Their default native inputs differ by the GCC
  wrapper, and their output identities differ. Retained `l325...` cannot satisfy
  the registry edge. Its registered closure also does not prove every input
  needed to rebuild another stdenv recipe.

The smallest **new standard-output query** is therefore only `4lgbw...` above.
Its complete registered output closure would cut the bootstrap reconstruction
path without rebuilding stdenv. Later watcher command shape, not executed here:

```sh
/nix/store/azi9n31ia037jml4ibi4nfwz1v4hmrj6-nix-2.34.8/bin/nix path-info \
  --store https://cache.nixos.org --json --json-format 1 --recursive \
  /nix/store/4lgbwpg4r41kcsms7nlwrzdlmhw83skj-stdenv-linux
```

Apply the preceding nonnull/signature/reference/capacity gates to this literal
output and its closure; query local daemon records with `--offline --store daemon`
before proposing any copy. Lead must accept the missing-object union first.
Cache availability, missing bytes and inode needs were unknown at this point. Retain the
accepted exact output after any copy-only recovery and prove local identities;
do not request bootstrap/compiler recipes or substitute the other stdenv.

The five vendor-stage output roots remain retained per lead. Before replanning,
recheck the package's Bash/Go/`l325...` registered closures and the exact vendor
output `/nix/store/5hdqlf5bh3g3ba5dxbndx18v83i89i0w-vpsfree-confctl-ext-0.1.0-go-modules`.
The initial full plan contains no go-modules derivation, but hash discovery
alone is not its retention proof. Retain that output and the v2 source
`/nix/store/l19hll0s361mdn74bvk3z5gc60xnhbg0-vpsfree-confctl-extension-source`, plus
the two unchanged direct builder scripts listed above, after proving validity.

Then repeat the identical frozen-expression full offline plan. Conditional on all
those prerequisites, only three intended derivations should remain: package
`x62zf5791crfsig7vqjlsyrr2mlzk048`, registry `ad8288862dsvmqw7c7p0wmjar6hms58d`,
and fixture template `mgplzys15gvrxx84q8m9p9l9x3iqvxfb` (full names in the captured
three-node record). Inspect the exact set; a count alone does not authorize it.
Any missing vendor output or extra standard build reopens its owning prerequisite
gate. No recursive recipe capture is needed for this initial one-output query.
Source commit/review could proceed separately; package realization was blocked
until lead accepted recovery and the complete replan. Go1.26.5 direct tests remain
separate from package Go1.26.8 checks. No source/toolchain/default change follows.

**Completed site-only checkpoint:** published configuration
`67e9be86bbb1bdfc369ba1ce194f60a4462b2af4` passed
[committed source review](stage2-c-site-review-report.md) and
[package checks](evidence/stage2-c-site-package-acceptance.json).
The accepted replan/build contained **four** approved derivations, including the
explicitly absent vendor output; the earlier three-item expectation was conditional.
The raw build stage passed in 22.010886 seconds, with no certified aggregate time.
The actual ten-source registry/template and five-node closure passed. B-loader
clone help/stale probes are representative binding evidence only; the separate
core acceptance follows below. SDK B pin, protocol, production defaults and
reference suites are unchanged. [Obsolete host-check cache cleanup](evidence/stage2-c-site-unused-cache-cleanup.json)
removed 126,836,736 allocated bytes while retaining source/module caches, Nix
roots and diagnostics. No further prerequisite operation follows from this note.

**Completed core checkpoint:** published
`4cc0d9592d49857da17028e2b55462c96b3f4060` has accepted
[committed source](evidence/stage2-c-core-committed-source.json),
[four-lane final review](evidence/stage2-c-core-review-acceptance.json),
[four-derivation package build](evidence/stage2-c-core-package-acceptance.json)
(63.221311 seconds; complete 141-node closure/content checks), actual
[tagged external conformance and refusal cases](evidence/stage2-c-core-conformance-acceptance.json),
and [41+21 complete reference comparisons](evidence/stage2-c-core-reference-acceptance.json)
using only the existing five harness Equal identity exclusions. Normal core has
no bundled site/registry; fixture composition supplies the external package
explicitly. The initial ambient pre-push hook signature failure was resolved
with verified cached declared tools, without signing, bypass or source changes.
The next assigned slice is configuration's opt-in input/package/shell, following
the accepted publication order above. SDK B remains pinned; no production/default
switch, full 29-command parity, real-host acceptance or integration follows.

### Configuration opt-in package prerequisites

Configuration `0c557149fd4e6e653cd876b16382559efbb548e4` is committed; all four
[final review lanes](stage2-c-configuration-review-report.md) passed, with a
coherent three-commit history and no migrations.
[Source quick checks](evidence/stage2-c-configuration-quick-checks.json)
preserve the default-shell derivation and actual ten-file registry producer.
The [full package/shell plan](evidence/stage2-c-configuration-package-plan-refusal.json)
was refused: 1541 unique derivations include standard Nix/OpenSSH reconstruction.
This is a prerequisite diagnosis, with no source/toolchain change or realization.

**Original prerequisite proposal, resolved by the completed checkpoint below:**

The completed `stage2-c-config-package-plan-v1` and
`stage2-c-config-direct-derivations-v1` captures under the existing session `/tmp`
prefix give these direct edges. Every edge selects `out` unless stated otherwise:

| Owning derivation | Direct prerequisites |
| --- | --- |
| CLI `k75mk60ljir0g6dq11d2mmih75f71p1l` | Bash, Go1.26.8, `l325...` stdenv, Git, OpenSSH, Nix, make-shell-wrapper-hook. |
| Site `2wa6fgbz5hpfahk4cs8bs88vhfnrf8fi` | Bash, Go1.26.8, `l325...` stdenv, site vendor output. |
| Registry `m1fql4q90qpm0pwskk3smjqhlg1spkk7` | Bash, `4lgbw...` stdenv, intended site output. |
| Shell `zl28c3814bh0av83p0j5vp1zkrs0cdab` | Bash, Go1.26.8, `l325...` stdenv, intended CLI/site/registry outputs, Git, nixfmt, **Nix dev and OpenSSH dev**. |

The exact standard-tool output candidates are below. The CLI wrapper's `out`
paths differ from the prior core package; the shell's `dev` selections must not
be silently replaced with them. Full Git also differs from vendor Git-minimal.

| Selected output | Literal path for later local/cache metadata query |
| --- | --- |
| Git out | `/nix/store/b1wn5clix1mz4vpfih7x9cnj9qfh7c6h-git-2.54.0` |
| OpenSSH out | `/nix/store/43zp0r021jgfnxpp2zmvm59ivfl85w3k-openssh-10.5p1` |
| OpenSSH dev | `/nix/store/f8dqyw7wr55xwc96q2wx6vqb2c1azqq5-openssh-10.5p1-dev` |
| Nix out | `/nix/store/bxgja2ppiqi6w2bgn0r07d7mgnl1k6k2-nix-2.34.8` |
| Nix dev | `/nix/store/x2pxnf8a6g0k4k4grmsyaxyv1arrl5b2-nix-2.34.8-dev` |
| nixfmt out | `/nix/store/ffrsk7yvqqmlj7d40hs2prkqgly2gr2q-nixfmt-1.5.0` |

First obtain fresh local registered/reference proof for these six outputs and
the already retained Bash `jny...`, Go `h3...`, stdenvs `l325...`/`4lgbw...` and
vendor `5hd...` full paths recorded above. Physical existence and old receipts are
not current closure proof. Query only missing selected outputs from the official
trusted cache; use complete returned reference unions to avoid duplicate copies.
Do not assume a dev closure contains its out sibling. Lead accepts signatures,
nonnull records, complete references, actual missing-object byte/inode capacity
and copy-only scope before recovery. Retain all needed valid roots, including
surviving ones; compare post-copy local NAR hashes/sizes/references/derivers.

One small nonrecursive schema4 capture is needed to bound the helper remainder
and confirm the new vendor recipe's selected output. Proposed watcher command:

```sh
/nix/store/azi9n31ia037jml4ibi4nfwz1v4hmrj6-nix-2.34.8/bin/nix derivation show \
  --extra-experimental-features 'nix-command flakes' --offline \
  /nix/store/049faz5h2hlc77kx3f6hvc147xrfc1n5-make-shell-wrapper-hook.drv \
  /nix/store/a773f8da6j9x8wha17inhwl16jbxa579-vpsfree-confctl-ext-0.1.0-go-modules.drv
```

The CLI names helper output
`/nix/store/7whrgb2wib2q83wgbs78xsq9h25lf3aw-make-shell-wrapper-hook`; the site still
names vendor `5hd...`. Inspect their exact owning edges before classifying any
remaining helper build. Die/binary-wrapper names elsewhere in the 1541-item plan
do not by themselves establish local prerequisites. No recursive standard recipe
capture, compiler/bootstrap build or copying of derivation closures is proposed.

Prove and retain the four direct source objects: CLI
`/nix/store/ag6h8ghfq54h0sfapllbds7hgsb867mh-kmlznmsyvfsx0fil9lk5giasyr0dlnzs-source`,
site `/nix/store/4saaigl8h3scvc3lhgm05ng1lipkyy1j-vpsfree-confctl-extension-source`,
and the unchanged `l622...`/`shkw...` builder scripts named above. Include any
additional source objects needed by accepted local helper builds from their
actual records. These are source retention requirements, not cache substitutions.

After accepted recovery/retention, repeat the identical four-target offline plan.
Expected work is the four intended CLI/site/registry/shell derivations plus only
explicitly inspected small helpers still absent; no exact count is accepted yet.
An absent vendor output reopens its existing bounded gate. Reject standard package
reconstruction or unexplained additions. A shell derivation output is not proof
of `nix develop` activation; retain the existing separate shell verification
boundary. SDK/source/protocol/state/reference identities and selected tools stay
fixed. This source-only analysis did not prove cache availability or capacity.

**Completed prerequisite checkpoint:** the accepted
[copy scope](evidence/stage2-c-configuration-prerequisite-copy-scope.json) found
nine of eleven selected tool/vendor roots valid. Only the Nix and OpenSSH dev
roots needed recovery: their 113-node union contained 83 existing and 30 missing
objects, totaling 161,124,944 missing NAR bytes and 17,085,556 download bytes.
[Copy and retention](evidence/stage2-c-configuration-prerequisite-recovery.json)
passed with `require-sigs=true`; all 113 post-copy NAR hash/size/reference/deriver
identities matched, and 17 output/source roots were retained. No standard package
or compiler reconstruction was accepted.

The unchanged full offline [replan](evidence/stage2-c-configuration-package-plan-acceptance.json)
accepts **exactly six** derivations: the four intended outputs plus source-inspected
`0ivlc3kzb8ds1drr3vhjcx3whdh4jqb9-die-hook` and
`049faz5h2hlc77kx3f6hvc147xrfc1n5-make-shell-wrapper-hook`. Their
[completed realization](evidence/stage2-c-configuration-package-acceptance.json)
took 32.321 seconds, with a complete 224-node registered closure. Actual package
Go1.26.8 test/vet/build-info, wrapper tools and current ten-source registry producer
passed. Earlier site/core proofs remain scoped to their own compositions; this
receipt supplies the current configuration evidence.

The initial max-jobs0 shell entry refused the generated environment-dump build.
The first bare-drv-object dry-plan was not output-realization evidence. Both
remain retained: a corrected `^out` plan accepted exactly one `get-env.sh`
environment dump, built in 1.296 seconds. Actual clean opt-in shell entry/help,
Go1.26.8 and paired registry/live-root checks then passed in 5.647 seconds.
Identical clone and unrelated-file edits were accepted; partial/empty pairs,
wrong root, stale sources and a symlinked bound leaf refused with exit1 and no
clone `.confctl`. The earlier v1 source/shell failure and withdrawn copied
after-map also remain historical; the accepted review did not use that map.

[Published configuration](evidence/stage2-c-configuration-published-head.json)
is reviewed `0c557149`, sent by SSH with a lease on old `67e9be86` after confirming
unchanged upstream `14cd296a` and passing active hooks. No default integration or
configuration branch workflow run occurred. **Stage2 acceptance is complete.**
[Core CI acceptance](evidence/stage2-c-core-ci-acceptance.json) confirms RuboCop
`38086818675`, RSpec `38086818733` and Tests `38086818670` all succeeded at exact
core head `4cc0d9592d49857da17028e2b55462c96b3f4060`. Implementer0 is assigned only
Stage3 I1 from clean core `4cc0d959`, with no Stage3 code accepted yet. Production
defaults/pins, selected tools, SDK/protocol/state/reference boundaries and later
stage obligations remain unchanged. Only the additive shell is accepted; this
does not establish full replacement readiness or a Ruby-free default.

## Verification and handoff gates

- A1: root-module build/import tests, go vet and current module/race tests; same
  opt-in package commands and all 41 differential cases. Verify default Ruby
  package expression and historical artifacts did not change.
- A2: actual CLI custom-group/options/help tests; invalid schema/collisions,
  partial/mismatched/stale binding and clone cases with no log/tool sentinel
  effects. Change declared bytes versus unrelated bytes. Exercise FD/stdio,
  service rejection, cancellation and fixture preparation through real entrypoints.
- B: byte/mode/order/template tests against pinned Ruby in disposable trees;
  missing-flake/arity, rename failure and leftover partial writes. Hook tests
  observe the new list and preceding hook writes, verify origins, fail-fast and
  no overlapping services. Add separate cases; do not replace the accepted 41.
- C: public-module-only site tests and cross-package executable state/SSH/UI
  conformance for both handlers. Check Nix package/registry source lists and
  explicit shell binding without adopting production defaults.

Proposed quick commands after each intended slice: root `go test ./...`,
`go vet ./...`, and focused `go test -race ./internal/cli ./internal/core ./extension`;
site and harness have separate module checks. Lead selects final focused names
and package checks in declared environments. Committed review precedes uncertain
isolated integration; use the mandated watcher for long checks. No benchmarks,
images, fleet calls or deployment/default cutover are required for this stage.
Exact reviewed SDK/site commit pins and site worktree registration remain lead
handoff inputs, not architectural blockers or permission to adopt production.

[configuration]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/cli/configuration.rb#L12
[configuration-spec]: ../../worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl/spec/confctl/configuration_spec.rb
[site-contracts]: go-rewrite-plan.md#supported-extensions-and-the-two-site-ports
