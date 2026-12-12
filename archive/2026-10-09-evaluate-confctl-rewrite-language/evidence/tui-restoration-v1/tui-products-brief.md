# TUI products: preliminary packaging handoff

Preparation only. Same session/roster67, implementer4 Sol/xhigh/workspace_write.
Read the full accepted `tui-restoration-design.md` after DESIGN_READY appeared,
the current design/plan/state, requested workspace routes and both repository
AGENTS. No application source, index, ref, pin, cache or worktree was changed.
Root owns commits, review, execution and publication. NO MIGRATIONS; session OPEN.

`tui-products-selector.nix` requires `coreRevision`, an actual final committed,
reviewed core SHA supplied by root. It reads immutable local Git sources, never
the manually tested configuration checkout. `configurationRevision` defaults to
accepted394; after the pin root may supply the actual reviewed new config SHA.
The selector asserts the retained manifests, hashes, license texts and distinct
core8b8/Go1.26.5 and config26f/Go1.26.8/Ruby-overlay callers. It has not been
evaluated or built. Products include normal/prototype/docgen/docs, the existing
prototype fixture, its finite tools, and the existing guest-bound operationCLI.
No check is disabled. No VM, host, lifecycle or generic harness is introduced.

## Retained inputs and required new outputs

Inspection binds28 targeted core inputs and7 config inputs to actual9a/394
commits, including all10 dependency-license/NOTICE files. It does not repeat a
whole919-path census. `tui-products-inspection.json` holds hashes and receipt
links. These are baseline proofs; final reuse requires the stated final checks.

| Input/output | Prospective disposition and required binding |
| --- | --- |
| Core go.mod/go.sum | Keep exact9a: SHA256 f8718222f0369ccdff80a27bfa07a9e0944340237c5c5d8ca7a17476c258cd06 / 78087b7ad57a416074a513d21379f64a5c82590e9658f728b797149e6e378565. No get/tidy/acquisition is needed by this plan. |
| Core ordinary vendor/file proxy | Retain bLUJQ+… / pu1TW4l… hashes and actual immutable file proxy named in environment.json. Same graph, external import/vendor contents and producer bindings must be proved at final source; then realize/check the existing fixed outputs. Full-root source changes may change derivation identities while fixed-output content remains reusable. No hash discovery or literal change is selected. |
| Root GPL, dependency licenses and five source notices | Current producer copies and texts are exact9a. Preserve these inputs and recheck installed locations/digests/modes on new products; old output success does not certify new outputs. |
| Site SDK9a, manifests and vendor/proxy | Keep v1.0.1-0.20261016133431-9a66641eb45e and exact cd4ed84… / 3d373cd… manifests; ordinary oVS544… and proxy N6gR8g… hashes and both MIT/GPL installs remain byte-identical. Bind all five core extension files/root graph to9a before adoption; refer any API/graph deviation before changing scope. No new public SDK resolution is needed. |
| Normal/prototype/docgen/operationCLI/prototype fixture | Full-root producers compile changed core/UI source and run their enabled checks. Select new derivations and build after final review. The fixture retains declared real nativeCheckInputs and its exact replay substitutions/registry. |
| Documentation | Docgen depends on the full root and docs use its output plus revision metadata. Rebuild/rebind normal documentation even if individual rendered pages happen to match. |
| Compat tools | Separate stdlib module under tests/compat. Reuse is possible if that subtree/producer/caller remains identical; new barrier fixtures/tests may change it. Compare actual derivations, never infer a mandatory rebuild or pass from the core revision alone. |
| Four filtered helpers/checker | Their filters include their own commands/packages and real manifests, excluding internal/core and internal/ui. Pure TUI edits need not change their filtered inputs. Retain proxyVendor=true/vendorHash=null and stdlib closure; omitted goModules is the actual empty string. Rebind final filtered source/arguments/caller before reusing outputs. |
| Core tools/shell/hook bindings | Root hook module source is the new immutable core source. hook-go-tools validation scripts embed that source, even when manifest JSON/proxy bytes are unchanged. Re-evaluate resulting tools/shell identities and follow ordinary trust; checker binary itself may remain identical through its fixed-name filter. |
| Configuration site source/package/registry | flake.lock is one of ten bound paths. Pin-only lock changes alter filtered source and registry hashes; the site package can rebuild with identical Go source/vendor content. Rebuild/rebind the actual site package/registry and fixture template; never transplant stale bindings. |
| Configuration tools/shell/alert checks | Re-evaluate actual pin-derived package, default/alias shell, hook module/tool and affected check identities. Go module/source/hash bytes stay fixed; source-dependent validation/trust derivations can change. Preserve all channels/follows and unrelated nodes through the normal pin command. |

The prior four-product license receipt is9a only (enabled checks246.317s,
installed verification0/.821s). Config394 acceptance is238.699s, and installed
old719/final/rebuilt acceptance is24/24. None proves restored live UI.

## Root commands after committed review

Use the declared safe `tools.py` environment/receipt handling and a fresh
Luna/low watcher for long/uncertain execution. Do not invoke the obsolete
core-checkpoint-tools run/main or write-tree logger. The following commands
are prepared and were not executed. `TUI_CORE_HEAD` is root's real reviewed SHA.

```sh
TUI_PRODUCTS=/home/aither/workspace/ai/vpsfree.cz/work/2026-10-09-evaluate-confctl-rewrite-language/evidence/tui-restoration-v1/tui-products-selector.nix
nix eval --offline --impure --json --file "$TUI_PRODUCTS" \
  --argstr coreRevision "$TUI_CORE_HEAD" identities
nix build --offline --impure --no-link --json --print-build-logs \
  --file "$TUI_PRODUCTS" --argstr coreRevision "$TUI_CORE_HEAD" \
  normal prototype docgen fixture operationCLI tools
```

Retain identities/raw streams/native status/duration and exact output mappings.
Check all three ordinary root GPL destinations and inherited fixture copy,
the existing dependency/source notices, docs/help, replay references and normal
Ruby-free closure. Do not run the ordinary production command against live hosts.
The operationCLI binds effects to the disposable guest; it is not a host test CLI.

Real normal/prototype command coverage is a separate required gate. Both prepend
their fixed real Nix/SSH tools; ambient fake PATH entries cannot intercept them.
Use the existing real-local N=1 `confctlMeasurement` runCommand source and its
127.0.0.1:2222 SSH configuration inside the disposable guest. Its old
compat-real path forces CONFCTL_TTY=0 and cached --max-jobs=0, so that old command
cannot demonstrate a frame. Root should select finite guest cases invoking each
actual installed binary with these existing command interfaces under the sole
PTY owner (stdout AND stderr attached, CONFCTL_TTY enabled):

```sh
"$TUI_NORMAL/bin/confctl" build --yes --max-jobs 1 lab/nodes/node0001
"$TUI_PROTOTYPE/bin/confctl-go-prototype" build --yes --max-jobs 1 lab/nodes/node0001
"$TUI_NORMAL/bin/confctl" ssh --yes --parallel 'lab/nodes/*' "$TUI_GUEST_BARRIER_CHILD"
"$TUI_PROTOTYPE/bin/confctl-go-prototype" ssh --yes --parallel 'lab/nodes/*' "$TUI_GUEST_BARRIER_CHILD"
```

These are guest-only recommendations, not shell commands to run here. The tiny
uncached build must emit its unique log/progress token before blocking on an
explicit guest-owned release barrier; a cached no-op is insufficient. Reuse
the existing private local store/loopback boundary, never a host daemon/store,
fleet configuration, system activation, reboot or host GC. Loopback SSH runs
only the finite guest barrier child. Do not start the old OCI/benchmark campaign.
Existing real-Git diff/changelog/SystemPager and normal help/syntax cases remain
useful product regressions, but do not establish the new operation frame.

The existing installed acceptance owner is tests/suite/delivery_installed.nix
and tests/delivery/installed_driver.rb. Root should update its retained
dependency-final-installed-adoption-v1 selection to actual final immutable
core/fixture/config identities in a NEW evidence selection. Keep original Ruby,
old719 and final/rebuilt pair assertions. Do not replay its obsolete driver,
stale9a assertions or removed temporary state. Its established invocation is:

```sh
nix build --offline --no-write-lock-file --print-build-logs \
  "path:$TUI_INSTALLED_SELECTION#tests.x86_64-linux.delivery_installed" \
  --out-link "$TUI_OWNED_VM_STATE/config.json"
nix run --offline --no-write-lock-file \
  "path:$TUI_INSTALLED_SELECTION#test-runner" -- test --system x86_64-linux \
  --jobs 1 --status-interval 30 --verbose --no-destructive \
  --state-dir "$TUI_OWNED_VM_STATE/s" delivery_installed
```

`TUI_INSTALLED_SELECTION` and owned disposable state are root-selected after
the new actual tests are committed/reviewed; this preliminary inspection creates
neither. Keep the no-shared-host-filesystem/extra-disk boundary and kernel guard.
Its present bindings include normal cli and operationCLI but no ordinary
prototype: the owning test change must explicitly retain the prototype output
in guest dependencies/bindings. The existing fixture_start/fixture_output/
fixture_until/fixture_cleanup helpers already own live PTY observation and joins;
fixture_run waits for exit and cannot by itself assert pre-completion liveness.
Use its executable override to select the actual normal/prototype products.

For fake remote effects, retain operationCLI and prototype fixture's fixed replay
references and real nativeCheckInputs. The current fixture-tool DelayMS occurs
BEFORE writing stdout/stderr and has no post-emission release barrier. A delay
alone cannot prove liveness. An explicitly assigned finite fixture/test addition
must supply emission-then-barrier behavior; this packet authorizes none.

## Installed TUI gate, not an old transcript comparison

The accepted design requires blocked local fixture children and observations
while the release barrier is CLOSED and the child is ALIVE. Cover build/status/
deployBuild, sequential/concurrent copy, activation/rollback and prompts,
standalone/deployment health, parallel SSH, direct/remove/rotate GC, and reboot.
Observe context, counters/unknown totals and raw partial output before completion,
then final statuses, logs, effects and joins. Existing 24 cases need these new
assertions; their old pass is insufficient. No new test names or flags are
invented in this packet because owners have not yet delivered those tests.

Use the existing PTY/installed fixture owners for resize/tiny dimensions, each
output independently redirected, CONFCTL_TTY=0, color-off, queued answers,
EOF/refusal, INT/TERM during children and prompts, final terminal state and no
leaks. Keep raw/capture/machine-output bytes and family error/permission policy.
Root also selects the design's native/race and x86/ARM gates. Product builds,
help output or post-exit captures cannot substitute for this live observation.

Before a downstream pin, compare final five extension files/root graph with9a
and preserve every extensions manifest/hash/license expression byte. Root then
uses normal confctl input generation, validates only core/required transitives,
commits/reviews the complete pin and changed source/registry/tool bindings, and
checks site commands/protocol, shell, offline hooks and installed pair. No manual
lock edit, trial SDK pin or migration is selected.

Pending dependencies: final implementation and exact test cases; final committed
review/head; root-monitored products/PTYs; actual normal config pin and review.
No source action is authorized to implementer4 by this evidence handoff.

https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
