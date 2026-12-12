# Stage 2 B final review packet

Review committed `719363dbce6d360db0eccbab6a694e026015d0c4` in `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl`, affected parent `da3dfea56bbe6e6306ae9d7a71659040ccda8da3`, complete branch base `cc40679d267165aecfa569128438bb55fe910268`. The worktree/index are clean. Same session `2026-10-09-evaluate-confctl-rewrite-language`; plan/state/design reside here. Independent retained reviewer0, Sol/xhigh/read_only, roster17; no overrides or nested reviewers.

Requested outcome: native init/add/rename/rediscover plus actual-origin rediscovery hooks within the separately packaged Go prototype. User selected Go, canceled further benchmarking and authorized proceeding. This is final source review before package/integration work, not full rewrite/cutover readiness.

Read [Stage2 brief](stage2-design.md), its B section/mode correction, [rewrite plan](go-rewrite-plan.md), [state](state.md), [B original edge receipt](evidence/stage2-b-ruby-edge-characterization.json), [21 original acceptance](evidence/stage2-b-original-acceptance.json), [quick checks](evidence/stage2-b-quick-checks.json) and repository AGENTS. Mandatory-change-review and all four references apply.

## Scope, ownership and acceptance

All58 changed paths match `/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage2-b-source-freeze-v2.json` SHA256 `25dd8cf225b2197a57301b63e1a5d5c6f8b4056cea73a712c2f68f6e98bd3183`. Eight tracked edits and50 new paths include configuration/template helpers, actual Main/filesystem/SDK subprocess tests, compact in-module source/help assets,21 separate fixtures,21 exact original references and provenance. [Affected diff](stage2-b-affected.diff) and [full diff](stage2-b-full-branch.diff) are exact Git output. Original41 fixtures/expected/provenance and normalizers are unchanged; B lives outside their default glob.

Core owns configuration mutation. CLI's existing copied registry owns availability/help; the narrow option-free ConfigurationHandler rendering preserves captured add/rename bytes. Main's normal bound loader and parse/availability gates still precede effects; handler arity preserves flake-before-arity and failure-log/help behavior. Ordinary Ruby package/defaults, public SDK/schema/protocol, finite-source loader, parser, Nix/process services, package/module/tool pins and site handlers are unchanged. Supervisor/Invoke remains unchanged; only origin rediscovery Action is empty.

Preserve exact template bytes/print/order; init allowlist excludes .git. Direct init mkdir respects umask, FileUtils-equivalent mkdir_p explicitly makes new directories0755. New files respect umask. Names and slash-count/import behavior stay lexical; rename moves without rewriting contents. Rediscovery follows directory links, includes hidden/nested paths, sorts discovered relative names, writes a fresh .new-sixhex file then renames. Failed filesystem mutation keeps partial files/temp/log; no transaction/undo/caps/sanitization. Cyclic directory links remain uncharacterized.

After successful inventory rename, caches clear before the first subscriber and between subscribers including failure. Actual compiled origin/options/raw argv, empty action, nil generation/no selection restriction; lazy Nix, sequential `(order, ID, handler)` children and existing service barrier. Native deploy remains unavailable. Source-derived mode/path/errors and actual supervised SDK helper tests cover these boundaries; generated help uses metadata, not runtime reference embeds.

## Verification and evidence

Focused CLI/core v1 exit0 in8.955s; full root module exit0 in11.789s and vet exit0 in0.714s. Full v1 race failed solely at the new warm-cache test's15s context; raw failure remains. v2 changed only that test's context/comment to60s and added exact Ruby references/provenance; production code, assertions and services stay fixed. Corrected full race exit0 in142.072s. Harness exit0 in3.106s; RuboCop96 files/no offenses; RSpec66 examples/0 failures; gofmt and whitespace exit0. Full raw per-stage hashes and unchanged before/after sources are in the linked receipt. No aggregate elapsed/empty Ruby stderr claim. Active hooks passed with retained nonblocking commit width warnings (body within80columns).

Original21 observe-only capture exit0 in27.832s uses exact x96 original Ruby wrapper, old is6 fixture dispatcher and accepted current y8 harness. Each accepted normalized file was copied verbatim into new expected; no reserialization/candidate-generated values/normalizer edits.20 no-call cases, netboot has exactly3 planned Nix events; raw streams/state and source identities retained. Random failed inventory-rename leftover is a separate filesystem/raw regression. No candidate B or retained41 comparison has yet run at this head. New immutable package snapshot/complete bounded dry-plan/realization remain later gates. A2's exact-head Tests CI still runs under its existing watcher; Ruby workflows passed. No readiness follows from uncompleted CI.

## Risk, compatibility and consumers

High overall risk for configuration writes/rename/partial state and executable hooks. Assign general, architecture/repetition, scope/proportionality and risk/compatibility lanes. Inspect actual errors/non-golden paths, source-backed outputs/modes/links, original-before-new record provenance, invalidation/order/failure/barrier ownership and unchanged authority boundary.

Supported operational Ruby and production defaults remain unchanged. B writes the existing configuration format; exact templates/rename behavior support sequential Ruby/Go readers without a new migration. No deployments, release, default switch, merge or consumer-pin changes are authorized. The public experimental SDK is consumed by bundled site handlers and core's executable conformance tests; protocol1.0/eight services/registryschema1 remain fixed. Site extraction and external SDK adoption belong to C. Broader generation/deploy behavior and platform/framework/cyclic-link coverage remain subsequent-stage obligations.

## Complete history and migration provenance

Eight distinct functional commits, newest B bundles commands with their direct tests/docs/references because they establish the same behavior. Existing seven deliverables remain independently reversible and were fully reviewed. Stage1 help/integer and A2 authority fixes are folded into owning commits. B's uncommittedv1/v2 test correction is included directly; no fixup commit, superseded tree/decoder, repeated pin stream or obsolete unapplied migration is intentionally retained. Inspect the complete series/final diff independently and explicitly conclude whether consolidation is sufficient.

```text
a57a9bd37827842e21c3e34693449d6eb57b8557 docs: catalogue confctl compatibility contracts
c2cc543a153fb524c2961a0df9f14acee0c5e2e1 tests: characterize installed confctl executables
25ddde9bbd238f2cbcf355b677dfe7725664a160 experiments: add a bounded Go confctl prototype
f11172130d246f47b88d2cdc013e729a8547a10d Add isolated real-tool measurement fixtures
a3198567b705e74cf72805440c4163f8768fecd9 cli: use one registry for experimental parsing and help
44740724fa6f0d49f0dd71b623d1a76bd4d7b87c go: promote the experimental module to the repository root
da3dfea56bbe6e6306ae9d7a71659040ccda8da3 go: bind and compile executable extension declarations
719363dbce6d360db0eccbab6a694e026015d0c4 go: implement native configuration commands
```

No migrations: no merged/released/deployed/externally consumed migration version or adopted predecessor requires intermediate lineage. No production adoption or externally pinned registry/SDK consumer was identified; C's concrete pin remains later work. Earlier reviews and F-I1/parser/numeric/A2 step9 closures remain applicable to unchanged components. This is the latest complete branch history assessment, with remaining rewrite/package/candidate/deployment gates kept explicit.

Deliver findings by severity with file/line/commit, separate lane conclusions and whole-history/migration conclusions. Read-only; no tests/Nix/build/capture/runtime/cleanup/application/tracking/index changes. Lead records/disposes findings; no gratuitous reruns of unchanged checks.
