# Final committed TUI restoration review

Session: 2026-10-09-evaluate-confctl-rewrite-language. Current/env verified;
both environment identity values absent, trusted thread binding matches.
Plan/state/design are at this tracking root. Authoritative accepted brief:
[tui-restoration-design.md](../../tui-restoration-design.md), with design.md entry.

## Exact scope and outcome

Core worktree:
/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl-dependencies-assembly
Branch: 2026-10-09-evaluate-confctl-rewrite-language-go-dependencies-assembly
Whole range: cc40679d267165aecfa569128438bb55fe910268..64095a280c1d5e9caf3a528d62c82b775877a424
Tree: 4636c22671300acea25360ab178999ec6e6bd568. Clean index/disk/untracked.
New TUI range: 9a66641eb45e5b518232b5b6c8eca1b67311eeb3..64095a280c1d5e9caf3a528d62c82b775877a424
43 paths, 4686 insertions/495 deletions; full binary/full-index patches and complete
24-commit messages/parents/trees/path sets in final-history-inventory-v1.json,
final-full-range-v1.diff and final-tui-range-v1.diff beside this packet.

User observed missing Ruby TUI and requested all live-log users, then explicitly
said “Implement the plan.” Preserve concepts, full operation/host visibility,
progress and existing controls; appearance may differ. Seven Ruby LogView sites
plus reboot are the acceptance scope: build/status/deployBuild, sequential and
bulk copy, activation/dry-repeat/rollback/profile/carried, standalone/deployment
health rounds, parallel SSH, direct/remove/rotate GC and reboot waiting.

This is FINAL source/history review after completed commits and quick checks,
before long integration. Inspect actual code/tests and all reached consumers;
return findings, affected lanes, history/consolidation and migration conclusions.
No test execution, source/evidence mutation, delegation or lifecycle action.

## Design boundaries

One compact shared UI/model/Linux owner using existing ansi/term/sys modules;
no new module/framework/SDK/protocol/format/option/parser/keybinding. Both original
stdout and stderr must be terminals and TTY not forced off. No stdin/termios
ownership. Existing commandInput/permissions/retry choices remain authoritative.
Raw log views tail checked Engine file offsets, not attachLog notifications.
Semantic copy/health/GC retain source order without duplicate raw tail.
Bound copied counters, unknown totals, truthful results, one painter, acknowledged
prompt barriers and cancellation-independent final drain/join. Each operation
retains its own body/output/capture/status/cleanup precedence and irreversible
effects. GC specifically retains task-local failure observers and ordered pool
joins; no blanket pool cancellation. Reboot observation adds no probes/timers.

Accepted private refinements: one optional deployment invocation coordinator in
private deps/process ops; one optional gcTaskView Begin/End(actual Result,error),
Err/Failed seam. Nil/test/text paths retain established behavior. No event bus,
registry, generic policy framework or copied terminal implementation.

## Commit/history inventory and provenance

Original18 coherent capabilities through9a remain unchanged (see complete JSON).
Exact9a is the public SDK pseudo-version source already acquired and pinned by
configuration394. These are concrete supported provider/consumer and recovery
inputs, not exemptions merely due to branch publication. No TUI dependency pin
is added; no same-SDK-head requirement. Please independently assess full history,
including retained boundaries and any superseded streams.

Six new reached capabilities, all ordinary hooks passed:
1. 2fc2071: shared model/session/ordered tail plus migrated parallel SSH, explicit
   CLI stream plumbing, lifecycle tests and common/public operator explanation.
2. c696184: shared health round plus standalone entry/callers/tests.
3. 0a937bf: build/status/deployBuild factory with all three reached callers/tests.
4. 28e3543: copy/activation/reboot and deployment health integration plus tests.
5. 059daf4: real GC presentation across direct/remove/rotate plus tests.
6. 64095a2: normal/prototype real installed liveness cases and guest bindings.

Shared cli.go/command_line_linux_test.go/deploy.go were staged with finite exact
hunks so call sites accompany owning capabilities. No unused framework prelude,
fake pin, shim, fixup/tidy tail or separate packaging repair is intended.
Common docs describe the full final series; each family owns semantics/tests.
All root go.mod/go.sum/lock/hashes, five extension files and protocol subtree
are byte-identical to9a (targeted proof in inventory). Dependency streams selected
in prior18 are unchanged by TUI; no repeated new update stream.

NO MIGRATIONS. No new persisted schema/state, database/server/fleet transition,
coordinated upgrade or supported interim format. No TUI revision is merged,
released, deployed or externally consumed. Existing provider/SDK/config pairs
remain recovery inputs. Software rollback never undoes completed operation effects.

## Consumers, compatibility and downstream

Owning interfaces are private core and ui. Real consumer entry points are Main,
Engine.Build/StatusCLI/Deploy/HealthCheck/SSH/CollectGarbage and generation mutation
GC callbacks; internal deployment/builder/health runners keep operation policy.
The normal and prototype packages compile that root; docgen compiles a separate
command from the root, operationCLI and prototype fixture retain replay tools.
Real product checks stay enabled; installed tests bind ordinary prototype too.

Configuration394 at sibling vpsfree-cz-configuration-dependencies remains clean
and unchanged. Its SDK9a/manifests/vendor/proxy/license producer remain fixed.
After core review/products/publication, root will generate only the final core
flake pin with the owning CLI, consolidate the direct pin stream, rebuild source-
bound site/registry/tools and use normal explicit trust. No manual stale registry,
SDK refresh, default integration, host deployment or lifecycle action is selected.

## Documentation and quick evidence

Changed docs: README.md, docs/live-operations.md, internal/core/terminal.md,
internal/ui/README.md. Root directly applied user-facing-writing/Humanizer review
of new guide/finite labels after technical facts settled. They explain all eight
families, progress meaning, controls, plain fallback, file-order tail/log retention,
final summaries, cancellation and already-completed effects. Design history and
individual test/review rollout evidence remain in this session's records.

All under evidence/tui-restoration-v1:
- quick-compile-v1: native0/10.115s, core+ui compilation.
- quick-ui-v1: native0/.728s, complete UI package tests.
- quick-core-v2: native0/3.315s, 227 named deterministic pass events; selector and
  actual argv retained in receipt. Includes new common/build/health/deploy/GC
  model, lifecycle, error, result/cancellation/join and existing effect tests.
- quick-vet-v1: native0/8.271s, core+ui.
- final-gofmt-v1: native0/.167s, empty full core/ui formatting list.
- final-rspec-v1: native0/22.485s, 66 examples/zero failures; legacy warnings kept.
- final-rubocop-v2: native0/3.441s,97 files/no offenses; extension suggestion kept.
- final-nixfmt-v1: native0/.618s, actual argv all87 committed Nix files.
- final-whitespace-v1: native0/.026s. Owning Nix parse and outer/extracted Ruby
  syntax/finite embedded-flake receipts are retained in installed-liveness-*.
- commit-{common,health,build,deploy,gc,installed}-v1: native0, normal Overcommit
  pre-commit/commit-msg output retained. No bypass/settings override.

Failures kept honestly: initial root-dot compile invocation selected an empty
root; corrected package admission passed. quick-core-v1 found missing legacy
.#confctl.inputs in a new test fixture; owner corrected matching deterministic
and PTY fixture responses, preserving assertions/production bytes. final-rubocop-v1
found two redundant new heredoc quotes; owner removed only quotes and scoped/full
checks passed. All originals/qualifications remain. No production failure hidden.

Actual new production PTY tests are authored but UNRUN. They must observe context,
progress/raw tokens while explicit barriers are closed and children alive, then
release and verify effects/results/joins. Installed two additional cases keep old
24 cases intact and expect26/26 zero skips; real Nix effects only in existing
VM guest. Do not infer acceptance from source, old9a products or old24-case pass.
Remaining gates: all new production PTYs/common matrix, native/race/amd64+ARM,
normal/prototype/docgen/docs/fixture/products/licenses/notices/closures, installed
26-case VM and final configuration pin/bindings/shell/offline-hook trust. No use
readiness, publication readiness, release, deployment or live API proof yet.

## Reviewer selection and required conclusions

Overall High: presentation integrates deployment/rollback/GC/cancellation and
must preserve host effects and data safety. All FOUR lanes: General,
Architecture/repetition, Scope/proportionality, Risk/compatibility. Read mandatory
skill and all four full lane references plus applicable workspace/core guidance.
Retained reviewer0 is the lowest-index eligible independent review member;
saved actual Astra/xhigh/read_only (honor saved settings, no overrides). Verify
same-session current/env/native/live access before source and before delivery.
Do not delegate. Provide precise Blocking/Important/Advisory findings or explicit
NO FINDINGS, residual test gaps, whole-history/repeated-stream and NO MIGRATIONS
conclusions. Root records/disposes findings and owns subsequent acceptance.

Binding supplement: protocol-owner-binding-v2.json explicitly checks the actual
internal/core/extension.go and extension_registry.go owners and their two existing
consumer test files against9a/HEAD/disk. The original generic internal/extension
prefix in the inventory was empty; no protocol subtree exists there. This
supplement corrects that evidence selection, with no source change.

Post-review direct corrections: final-history-inventory-v2.json and
final-review-disposition-v1.json bind final413d82f/tree2b76aea. T-F1/T-F2/T-A1
were fixed narrowly by their original source owners, inspected by root, and
verified with stable combined UI/core/vet/format checks. All six new capability
checkpoints compile independently. The exact final corrected health PTY blob
lands with deployment because it reaches that private adapter. This history
boundary change preserves the final tree. Original640 review/report remains
immutable evidence; no confirmation-only reviewer rerun. Production PTY batch
then passed native0/15.472s,42 named pass events/zero skips (including helper
entrypoints), with all eight operation-family adapters reached before release.
