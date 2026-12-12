# Committed affected-scope TUI acceptance review

Requested outcome: finish the accepted seven-live-view-plus-reboot restoration,
including the finite production PTY acceptance boundaries M1-M3 in architect0's
acceptance-plan-map-v1.md. Review the new test logic directly; it is not a
confirmation-only rerun of T-F1/T-F2/T-A1 fixes.

Session: 2026-10-09-evaluate-confctl-rewrite-language, tracking directory is this
packet's ../..; workspace /home/aither/workspace/ai/vpsfree.cz. Read plan.md,
current state.md, accepted tui-restoration-design.md and the acceptance map.
Core worktree: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl-dependencies-assembly.
Branch: 2026-10-09-evaluate-confctl-rewrite-language-go-dependencies-assembly.
Base cc40679d267165aecfa569128438bb55fe910268; final head 96957f2bdf52f50512eb799cdcb8054e14a86e94; tree 3aadf15b13d01e726731225fbdfa0bad66e720ae.
937 tracked disk mode/blob entries independently match index/HEAD; core clean.
Configuration394 remains untouched; no configuration deliverable in this review.

## Applicable lanes and boundary

General, Architecture/repetition, Scope/proportionality and Risk/compatibility.
Overall High retained: the tests drive deployment controls and process signals,
but use disposable local tools only. Read mandatory-change-review SKILL.md and
all four complete lane references. Retained reviewer0 Astra/xhigh/read_only;
no settings override. Remain read-only, no execution, nested agent or studied
program/test/build/Nix/Go/Ruby/network operation.

Original final all-four/history review at64095a2 is preserved in
final-review-report-v1.md. Root direct review-step9 corrections were accepted at
413d82f in final-review-disposition-v1.json. Full native and race at413 passed
3254 named events each,15 environment-gated skips each; whole-package vet0.
Production PTY0/15.472s42 named events includes helper/parent entries. Those
receipts are exact413 evidence, not execution of these new tests.

The only final-tree delta from413 is:
- internal/core/deploy_live_linux_test.go
- new internal/core/deploy_health_live_linux_test.go

Inspect acceptance-only-range-v2.diff and their actual consumers/fixtures.
M1 composes real Main health f/r/c/a choices, exact retry subset/request counts,
round teardown/prompt quiet/new admission, retained log and later-host effects.
M2 adds INT work/prompt cases, explicit final codes, production reaping before
fixture cleanup, sustained prompt resize quiet and SGR absence under NO_COLOR.
M3 covers one complete bulk frame and all-current/no-copy plus no-wait/local/
carried reboot presentation absence with confined tools and probe ledgers.
No production, public/private API, SDK/protocol, dependency, input loop or harness
contract change is selected. No family-by-signal Cartesian expansion. These
behavioral assertions have not run; parent owns post-review monitored execution.

The owner executed declared Go1.26.5 gofmt0, scoped whitespace0 and one
compile-only core check0/9.845s. Root checked actual owned hashes, committed with
ordinary hooks, folded into the deployment capability, confirmed tree equality
through folding, ran final core vet0/2.185s and empty scoped gofmt0. Compile-only
and these quicks do not establish test runtime acceptance. Receipts are
imp3-m123-*-v1, acceptance-{commit,fold-rebase,quick-vet,quick-format}-v2.

No new product prose is needed for test-only scope. Existing README discovery,
docs/live-operations.md and owning UI/terminal docs are unchanged from reviewed
413 and still describe the accepted interface; root checked them against the
implementation. Temporary acceptance state belongs here, not in product docs.

## History, repeated streams and migrations

Complete24 series, messages/parents/trees/path sets and full diff are in
final-history-inventory-v3.json, final-full-range-v3.diff and final-tui-range-v3.diff.
Census: final-source-census-v3.json. Source reuse proof (not runtime acceptance):
final-test-source-binding-v2.json. Both new test files are folded into the
single deployment capability; no fixup tail remains. First18 through9a are exact
unchanged ancestry. Check this update against prior whole-branch conclusions;
explicitly conclude on final history coherence, repeated streams and migrations.

The original dependency streams remain as previously independently reviewed:
Go minimum, term/sys with direct-use classification, ansi/transitives, final
public vpsAdmin client and separately exposed proxy. The six TUI capabilities
change no module/sum/lock/license/hash stream. SDK9a and configuration394 form
the existing provider/consumer boundary:394 actually requires published SDK9a;
retain9a exact source/ref. No new TUI revision is merged, released, deployed or
claimed externally consumed. NO MIGRATIONS in the complete range, and the new
scope adds only tests. Software rollback cannot reverse prior operational
writes/activations/deletions; no production operation is selected here.

- 24f4a07119c66cf5f2bfd6a120e96e6a6d44c3f5 tests: record CLI and compatibility behavior
- 338354f95245977dc44c14596d68dc6fb86c4a6c go: introduce the root CLI, SDK and configuration commands
- a6c4dc47b94183e064132bf5fac0404f68273819 inputs: implement channel, update and setter workflows
- 3548d227b386b7081bebc602f4071ec1032d9f9b core: add captured commands and generation readers
- 78d8b955d630ebb5bfdf98b1352325604ea7a86b comparison: add private paging and shared input ownership
- a8340c404537d9ac647e24764f6dac45c0157030 gen-data: compose provider, prompts and fixed-file workflows
- 94bf3a758d164168bc3fc2bcc25b5de8af5bf19d core: propagate checked output and process failures
- 55279e5a4c9b5e736c89ab1fe70e11c16693740c cli: expose comparison, health and data generation
- 460434f5b72b731e0088fdf9ca59065727482221 build: implement public builds and full status
- c93169d70cf3891dc1c4de3973c0d836e2b8d689 generation: implement retention and garbage collection
- f33734556cd6180f7489f70fea4791ed6d45b9cd deploy: implement public deployment
- 2bf6299ff15cc4ddbe99c7868928347728173ec4 core: cancel confirmation and retry input waits
- 1d9bf8359a6017eb0a14cdb07684525a9030bd16 docs: add shared Markdown and manual rendering
- 77e72064e710cd209b41504c0d95b8933b71b41e docs: generate references from command and option declarations
- b67745546d42ffcfca42ef6b4eac8082eec48e2c helpers: compose Go helpers and helper-stage acceptance
- 8b97913ff5a1c0a182c8528753a0d610191c6713 hooks: add explicit trust and worktree-local validation
- ac9934eaf31335ef9d64756d94d95a89dd6f6c14 tooling: compose normal Go packages, shells and CI
- 9a66641eb45e5b518232b5b6c8eca1b67311eeb3 tests: cover installed CLI and mixed-version contracts
- 2a344f27d5afedd6ac254e395c6f8397afad8e8d ui: share live operation rendering and ordered log views
- 940d1fe6092bd6b3f13bd1286f7313ec29acbefa health: present check rounds through the shared live view
- bee88bc5b361b27e3facbff806fdf82de8c1ff99 build: show live groups in build, status and deployment
- 1e218addc3b6db6d4381bea753e252bb0189fd2d deploy: restore live copy, activation and reboot context
- d33c864a5c439535ecce916303eb681efc744958 generation: show live garbage collection progress
- 96957f2bdf52f50512eb799cdcb8054e14a86e94 tests: observe installed live frames before builders finish

Return findings ordered by severity with actual file/line/commit evidence,
distinct lane conclusions, explicit history/repeated-stream/migration result,
actual native identity/settings and residual runtime gates. Do not certify
products/installed/platform/publication/default merge/readiness by source review.
Session remains OPEN; lead owns disposition and all subsequent verification.
