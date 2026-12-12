# Complete the confctl rewrite in Go

The user chose Go and stopped language-selection work on 2026-10-10. Retire the
Ruby settings-reuse comparator and further warm/fresh benchmark campaigns.
Preserve the existing observations and reports. Lead recorded the completed
batch cancellation and authorized bulk-storage cleanup in the
[current design checkpoint](design.md#current-design-decision-2026-10-10).
Go adoption has no further performance-measurement prerequisite. Lead accepted
the seven-stage sequence and first registry/parser/help slice below.

This is an implementation plan, not authorization to deploy, switch the default
tool or merge. Keep the feature branches and session open. The target is all
confctl functionality, a supported executable extension API, and Ruby-free
standard confctl/configuration development shells, packages and ordinary CI.
Existing Ruby extension source/API compatibility is explicitly excluded.

## Starting point and ownership

The [catalogue][catalogue] covers all 29 builtin leaves. Its 41 accepted Ruby
references cover selected inputs, not all commands: 39 packaged CLI observations
and two original-hook adapters. Keep their pinned oracle sources and provenance
immutable. The [Go prototype][prototype] implements help, `ls`, status with
`--generation none`, and two site handlers. Native rediscovery/deployment hooks
are currently harness-only; other command/status paths refuse before effects.
Help uses frozen text, and command registration accepts only the known
runtime-kernels shape. These are foundations, not replacement readiness.

| Owner | Existing assets and intended destination |
| --- | --- |
| confctl | Reuse `experiments/confctl-go/{internal/core,extension,site}` and `tests/compat`. Promote the production Go module to `github.com/vpsfreecz/confctl`, with `cmd/confctl`, private `internal/` packages and public `extension/`. Preserve historical package identities rather than rewriting evidence after moves. |
| confctl CLI | `internal/cli` owns command declarations, parsing and help; `internal/ui` owns prompts/tables/logging. Inventory/selection stays separate from execution. `internal/nix`, `git`, `ssh` own external tools; `generation`, `deploy`, `health`, `gendata` own workflows/state. Extract from the current core as each owner gains real behavior; do not build a generic workflow framework. |
| vpsfree-cz-configuration | Reimplement `scripts/discover_netbootable.rb` and `runtime_kernels.rb` as site-owned Go code under `extensions/`, with a Nix-built registry/package. Adopt through `flake.nix`, `flake.lock`, shell, hooks and CI. Changes require a registered same-session worktree; the source snapshot is read-only. |
| vpsadmin-go-client / HaveAPI | Reuse a pinned generated client through a small confctl adapter. These are dependency owners, not automatically new implementation projects. If generation changes are needed, change the owning generator and regenerate; never hand-patch generated client files or query production to generate fixtures. |

## Contracts to carry forward

Use the [command][commands] and [interface][interfaces] catalogues as the work
checklist. Retain flags/defaults, argument placement, selection precedence and
Ruby pattern semantics, ordered custom metadata with exact numbers, stdout/stderr,
prompts, partial failures and log creation/retention. Empty confirmation input
currently repeats; plain `status` builds. Go `filepath.Match`, map iteration and
generic exit-on-first-error behavior are not substitutes for those contracts.
Characterize uncovered cases when their family is implemented. Suspicious source
behavior, such as version-unknown output, generation GC option selection or
progress errors, requires an explicit correction decision rather than accidental
cleanup during the port.

Keep `mkConfctlOutputs`, module options and output names: settings, machinesJson,
machineKeys, inputs/inputsInfo, buildPlan and build toplevel/autoRollback. Retain
CWD/PWD, configured impure evaluation, Nix flag fallback and max-jobs/cores
semantics. Git updates retain lock metadata, partial mutation and generated
commit/editor/hook behavior. SSH uses literal local argv and the existing escaped
remote command string, root user, config/port rules and caller-specific carrier
routing. Status uses selected-machine concurrency; deployment copy/health/GC
limits remain their own options. Add no universal worker cap, cache, retry or
deadline. The retired settings comparator supplies no accepted cache policy.

Separate host nonzero/SSH255 results from spawn, protocol and cancellation errors.
Reuse the prototype's owned-child TERM/grace/KILL/reap machinery, with its
two-second grace, as an explicit cancellation policy to test for each workflow;
it is not a routine command timeout or proof that a remote action stopped.
Do not report an interrupted activation as rolled back without remote evidence.

Preserve `.confctl/generations/<safehost>/<timestamp>/generation.json`,
`mode: flakes`, date/toplevel/auto_rollback/inputs/inputs_info, existing aliases, symlinks,
relative `current`, and GC roots derived from configuration realpath/user.
Keep rejected/corrupt records and their roots untouched; preserve numeric/current
selection and partial deletion behavior. Test Ruby-created state read by Go and
Go-created state read by the pinned Ruby oracle. Sequential old/new clients may
share these formats; simultaneous mutating clients are unsupported. Do not
introduce a lock and claim it coordinates older clients. No schema migration is
planned. A required format change needs its own version/rollback decision.

## Work order and completion gates

Each row is a work package, split into reviewable commits by command family.
Complete its tests and documentation before declaring its commands supported.

| Stage | Deliverable | Completion condition |
| --- | --- | --- |
| 1. Registry and current read-only surface | One authoritative typed command registry for all 29 leaves, their options/defaults/positionals and implementation status. Route builtin and extension parsing/help through it; generate help/man material from the same declarations. Port existing `ls` and status-none handlers without changing behavior. | Known parser/output fixtures still match; help performs no Nix/extension execution; unsupported handlers refuse before logs/processes/writes. Add focused uncovered parser/registry/collision tests. No frozen help text pretending an unimplemented handler works. |
| 2. Configuration and extension integration | `init`, `add`, `rename`, `rediscover`; finish the general extension registry/SDK contract below and wire rediscovery to actual operations. Move both site handlers to site ownership. | Disposable-tree tests cover templates, rename/nontransactional failures and rediscovery ordering; netboot hook sees the newly written inventory. Both site behaviors pass state/output/error fixtures through executable IPC. |
| 3. Inputs and other operator commands | All eight `inputs` leaves (root ls/update/set, channel ls/update/set, machine update/set), `test-connection`, `ssh`, `cssh`, and three `gen-data vpsadmin` leaves (all/containers/network). Implement in those subgroups; read paths precede mutations. | Disposable Git/lock tests include generated commits and failing hooks/editors; SSH covers serial/parallel/aggregate/interactive input; API adapters pass local recorded-schema tests. Existing per-host failure behavior and UI remain explicit. |
| 4. Build, comparison and generation state | Complete generation readers/selectors first, then `changelog`, `diff`, `build`, remaining `status` generation/default modes, `generation ls/rm/rotate`, `collect-garbage`. Comparisons precede build/writer/GC work. | Exact state/root fixtures, old/new reader compatibility, generation-selected comparisons and pager behavior, generation reuse/rejected records and interrupted partial writes/removals pass. Tiny isolated builds prove the unchanged Nix outputs; no host GC-root writes in fake-process tests. |
| 5. Deployment and health | `deploy`, `health-check`: validation/confirmation, prepare hooks, build or selected generation, current-target skip, bounded copy, activation/profile update, reboot and health checks. | Both bulk and one-by-one paths, all actions, copy-only, carried targets, dry-activation/interactive choices, keep-going, partial copy/activation and auto-rollback are covered. Connectivity confirmation and health checks remain separate, with correct failure recovery. |
| 6. Remove operational Ruby | Port confctl-owned helpers; switch package/dev shells/doc generation/CI/hooks as below. This can proceed alongside completed workflow families, but does not change their defaults. | Clean standard shells/packages execute help, ls, build/deploy workflows, inputs commits and hook installation without Ruby/Bundler/gem bootstrap. Old oracle/service checks are explicit separate tooling. New helper outputs need no Ruby. |
| 7. Configuration adoption | Pin reviewed Go confctl, SDK and site package together; migrate registry/shell/hooks and remove old auto-loaded scripts. | Every builtin leaf is implemented and verified or has an explicitly approved contract change; extensions/state/helper interoperability and rollback pass; complete branch/history review and required CI pass. Default cutover then requires explicit integration/deployment direction. |

**First implementable slice:** stage 1 inside the existing Go tree, keeping the
separately named package. Replace the scattered builtin map/parser/help fragments
with the registry and move only current handlers behind it. Keep existing process,
Nix, status and extension services unchanged. Deliver parser/help/unsupported-path
checks, retain the 41 reference files verbatim, and update the capability matrix.
Promote module/package paths with stage 2's SDK work; do not combine that move,
new mutation commands and deployment into the first slice.

## Supported extensions and the two site ports

Build on the [implemented experimental SDK][sdk], using the older
[extension design](extension-system.md) only where consistent with this plan.
Publish `github.com/vpsfreecz/confctl/extension` after its conformance tests; the
current `/experimental/extension` path is unpublished. Version the Go module
separately from protocol major/minor. Major mismatch or missing required services
fails before handler execution. No Ruby bridge, GLI emulation or runtime fallback.

Generalize static declarations beyond runtime-kernels: command groups, arguments,
typed options/defaults and the two hooks. Nix builds/pins executables and one
registry; no `go run`, runtime downloads or binary discovery on help. Bind the
registry to the intended live checkout and source digest through the shell,
allow clones deliberately, reject collisions/stale or unrelated bindings. The
core owns parsing/help and runs a fresh child per invocation. JSON-RPC over FD3/4
stays separate from interactive stdin and ordinary stdout/stderr; await result,
exit and outstanding services. Preserve ordered snapshots/custom attributes and
the existing small service set: settings.get, machines.select, exec.run,
ui.write/machines/table/confirm, format.nix. No daemon/general object RPC or
recursive confctl calls. No build/deploy RPC is needed for these handlers.

`rediscover.after-write` follows the core list write, including add/rename.
`deploy.prepare` follows confirmation, before build **or** generation lookup,
including copy-only; standalone build has no such hook. Subscribers complete
sequentially in declared order; failure stops later stages without undoing earlier
file writes. Refresh evaluation after the core write and each mutating hook;
build must see live `kernels.json` through PWD. Revalidate confirmed identities
before action rather than silently retargeting machines. Supplying parsed action
fixes the old `opts[:action]` payload discrepancy as an intentional new API choice.
The earlier proposal's timeouts, output/worker caps and new operation lock are
not adopted; preserve current successful behavior and define changes separately.

The site Go package retains `cluster/netbootable.nix` and
`configs/node/kernels.json`. Netboot output is inventory-ordered and excludes
carried entries. Manual runtime-kernels includes carried machines at their own
targets and allows zero matches; deploy hook excludes them. Preserve missing vs
corrupt state, unselected keys, first-three-component kernel parsing, successful
`error` sentinel handling, deletion of selected failed keys, inventory table order
and completion-ordered error details. Handled host failures still save and succeed;
invocation cancellation must not become a successful save. No silent file-format
or atomic-write policy change. Generic extension state, if needed, belongs to
the extension under `.confctl/extensions/<id>`, never core generation roots.

## API adapters, helpers and Ruby-free tooling

Gen-data's Ruby owner is [cli/gen_data.rb:7–112][gendata]. The local generated Go
client at `45a5170b7190a520c6cef3d4cd4ef86ca0fa43c1` already has VPS show with
`_meta[includes]`, network index, fixed-token options and TOTP callbacks
([client source][apiclient]). Its defaults are renewable_auto/300 seconds;
confctl requests fixed/60. Set these explicitly. Test endpoint/config discovery,
pagination, response envelopes, nested node/location/environment fields and
protected challenge prompts against a local adapter. Arbitrary auth challenges
are not supplied by its TOTP-only path; resolve that gap before gen-data is
complete. Preserve the two Nix output files and containers-before-network partial
success. Reuse safe literal serialization, with intentional escaping corrections
documented; no production credentials or live API fixtures.

Four confctl-owned Ruby helper implementations remain: `libexec/auto-rollback.rb`
and, under `nix/modules/confctl/`, `carrier/carrier-env.rb`,
`carrier/netboot/build-netboot-server.rb` and `kexec-netboot/kexec-netboot.rb`.
Port to Go helper commands and replace their
`replaceVarsWith`/Ruby dependencies in `nix/flake/mk-confctl-outputs.nix` and the
owning modules. Preserve helper argv, profile/on-change behavior, confirmation
file protocol, netboot JSON/menu/layout/atomic root switching, downloads and
kexec selection. Keep public Nix options/output attributes unchanged; helper
store paths/derivations will change. Build for each supported target system
without forcing existing per-machine Nixpkgs pins to change. Test old client/new
helper and new client/old helper contracts. Deploy replacements through ordinary new
generations; old generations may retain Ruby in their closures. Do not require a
synchronized fleet rewrite or remove those closures as workstation cleanup.

Replace Overcommit with Nix-pinned Lefthook in both repositories. Inventory exact
Overcommit 0.73.0 inherited checks before migration; preserve selected commit
identity/message/conflict checks, Nixfmt, failure and partial-staging behavior,
safe argv and generated `confctl --commit` exceptions. Add Go format/vet/tests.
Port Ruby-based documentation generators, including Rake/md2man and the
kexec-netboot Asciidoctor build; update confctl `nix/package.nix`,
`nix/flake/mk-{confctl,config}-devshell.nix`, `flake.nix`, Gemfile/tool entrypoints
and CI. Configuration's current tools shell adds Ruby/Bundler/bundler-audit;
`daily-update.yml` installs/signs Overcommit and updates bundles. Replace those
operational paths, not just the hook runner. Keep `configs/vpsadmin/api` Ruby
service hooks/mail tooling and remaining service checks in an explicitly selected
isolated Nix check shell/CI lane. Removing Ruby from those services is outside
this rewrite. The immutable Ruby oracle belongs only in optional compatibility
test tooling, never a Go CLI dependency or normal-shell fallback.

## Verification, adoption and remaining decisions

Use focused unit tests for selectors/parsing/serialization/state, differential
fixtures for each new family and adapter tests for process/API failures. Preserve
raw errors/signals/state; only existing declared ephemeral normalizers apply.
Use race checks for concurrent process/extension/state paths. After intended
commits and quick checks, mandatory independent affected review precedes bounded
isolated Nix/SSH/deploy/rollback tests. Use tiny cached systems and disposable
profiles/GC-root namespaces; stop unexpected kernel/toolchain builds. Long checks
belong to fresh watchers. No long benchmark campaign is a completion gate;
future expensive performance measurement requires separate user direction.

Before adoption, prove all 29 leaves, extension migration and new/old state/helper
matrix, clean Ruby-free shell/package/ordinary CI, hook semantics and whole-branch
history review. Inspect input ownership before pinning: use confctl's root-input
set command for the site's root `confctl` input, and channel set for inputs owned
by channel/role mappings. Preserve generated commit history. Prepare tool+registry+site-code
pins together on feature branches; no production/default switch follows merely
from passing checks. Rollback restores the previous tool **and matching
configuration/scripts revision**, preserving generated site/state files and
roots. This is release rollback, not a Ruby fallback inside the new CLI.

Resolve these bounded choices before their owning stage closes: acceptance of
fixes for catalogued quirks; complete auth-challenge/endpoint behavior; final
registry root binding and public SDK release versions; exact inherited hook
selection; and target-platform/helper interoperability evidence. Do not invent
a general cache, scheduler, protocol framework or new persisted schema to settle
them. Lead records explicit changes; unverified behavior remains a test obligation.

[catalogue]: ../../worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl/docs/compatibility/README.md
[commands]: ../../worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl/docs/compatibility/commands.md
[interfaces]: ../../worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl/docs/compatibility/interfaces.md
[prototype]: ../../worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl/experiments/confctl-go/README.md
[sdk]: ../../worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl/extension/README.md
[gendata]: https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/cli/gen_data.rb#L7
[apiclient]: https://github.com/vpsfreecz/vpsadmin-go-client/tree/45a5170b7190a520c6cef3d4cd4ef86ca0fa43c1/client
